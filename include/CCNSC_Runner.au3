#include-once
; SPDX-License-Identifier: GPL-3.0-or-later
; Copyright (C) 2026 Markus Debus, CITRO Computer
;
; CCNetSpeedCheck – run control of a measurement
;
; A measurement is a queue of steps. _Runner_Tick() is called from the GUI main loop and only
; does a small piece of work each time (start a process, read output, send one ping …). This
; keeps the user interface responsive and the measurement can be canceled at any time.
; Clean-up steps (delete test file, disconnect drive) are marked "always" and also run after
; a cancel.
;
; Phases of a step ($g_iPhase): 0 = announce (status/log), 1 = begin, 2 = poll a running
; process or the ping loop, 3 = finished -> next step.
; With "IPv4 and IPv6 in turn" the steps are queued once per address family ("pass").

#include <AutoItConstants.au3>
#include <FileConstants.au3>
#include <WinAPIProc.au3>
#include <WinAPIHObj.au3>
#include <WinAPIError.au3>
#include "CCNSC_Globals.au3"
#include "CCNSC_Util.au3"
#include "CCNSC_Settings.au3"
#include "CCNSC_NetInfo.au3"
#include "CCNSC_IPerf.au3"
#include "CCNSC_DiskSpd.au3"
#include "CCNSC_Rating.au3"
#include "CCNSC_Lang.au3"

Global Enum $STEP_NETINFO = 0, $STEP_PING, $STEP_IPERF, $STEP_MAP, $STEP_DISKSPD, $STEP_CLEANUP, $STEP_UNMAP
Global Enum $Q_TYPE = 0, $Q_LABEL, $Q_EST, $Q_P1, $Q_P2, $Q_ALWAYS, $Q_PASS, $Q_COUNT
Global $g_aQ[0][$Q_COUNT]

Global $g_bRunActive = False, $g_bRunCanceled = False, $g_bCancelReq = False
Global $g_iQPos = 0, $g_iPhase = 0
Global $g_iPid = 0, $g_hProc = 0
Global $g_sProcOut = "", $g_sProcErr = "", $g_sProcCmd = ""
Global $g_hStepTimer = 0, $g_hRunTimer = 0
Global $g_fEstTotal = 0, $g_fEstDone = 0, $g_fStepTimeout = 0
Global $g_sRunStatus = ""
Global $g_bResultsChanged = False, $g_bStepAnnounced = False
Global $g_mJob[]
Global $g_sTargetHost = ""
; Passes per address family: [n][0] label ("IPv4"/"IPv6"/""), [1] address for iperf3/share,
; [2] address for ping/adapter ("" = resolve in the first step, used for "automatic")
Global $g_aPass[0][3], $g_iPass = 0
; ping
Global $g_aPingRtt[1], $g_iPingSent = 0, $g_iPingOk = 0, $g_hPingTimer = 0
; DiskSpd
Global $g_sDiskDir = "", $g_sDiskFile = "", $g_sMappedDrive = "", $g_sConnRoot = ""
Global $g_bDiskReady = False, $g_sDiskErr = ""
; iperf3
Global $g_bIperfFailed = False, $g_sIperfErr = "", $g_iIperfSkip = $SKIP_NONE

Global Const $CCNSC_PROCESS_QUERY_LIMITED_INFORMATION = 0x1000

; ===========================================================================
; Public functions
; ===========================================================================

; Starts a measurement. Job map: Host (host name, IPv4 or IPv6), Family (auto|4|6|both),
; Share (share relative to the target or local path), User, Pass, DoPing, DoIperf, DoDisk.
; Returns False with @error = 1 (already running), 2 (no measurement steps) or
; 3 (selected address family not available, @extended = 4 or 6).
Func _Runner_Start(ByRef $mJob)
    If $g_bRunActive Then Return SetError(1, 0, False)
    $g_mJob = $mJob
    ReDim $g_aQ[0][$Q_COUNT]
    _Res_Clear()
    _RunReset()

    $g_sTargetHost = _Net_CleanTarget($mJob["Host"])
    If $g_sTargetHost = "" Then $g_sTargetHost = _Net_ServerFromPath($mJob["Share"])
    Local $sFamily = MapExists($mJob, "Family") ? String($mJob["Family"]) : "auto"
    If Not _Runner_BuildPasses($g_sTargetHost, $sFamily) Then Return SetError(3, 0, False)

    _RunSet("RunID", @YEAR & @MON & @MDAY & @HOUR & @MIN & @SEC)
    _RunSet("Time", _NowIso())
    _RunSet("Computer", @ComputerName)
    _RunSet("Host", $g_sTargetHost)
    _RunSet("IP", "")
    _RunSet("Share", "")
    If $mJob["DoDisk"] Then _RunSet("Share", _Net_SharePath($g_aPass[0][1], $mJob["Share"]))
    _RunSet("LinkMbit", 0)
    _RunSet("LinkName", "")
    _RunSet("ExpectedMbit", 0)
    _RunSet("ExpectedSrc", "")
    _RunSet("Profile", _Cfg("General.Profile"))
    _RunSet("Status", "running")
    _RunSet("Duration", 0)

    $g_bIperfFailed = False
    $g_sIperfErr = ""
    $g_iIperfSkip = $SKIP_NONE
    $g_bDiskReady = False
    $g_sDiskErr = ""
    $g_sDiskDir = ""
    $g_sDiskFile = ""
    $g_sMappedDrive = ""
    $g_sConnRoot = ""

    For $iP = 0 To UBound($g_aPass) - 1
        $g_iPass = $iP
        _Runner_AddStep($STEP_NETINFO, _T("step.netinfo"), 1)
        If $mJob["DoPing"] And $g_sTargetHost <> "" Then
            Local $iCnt = _Clamp(_CfgEffInt("Ping.Count"), 1, 1000)
            _Runner_AddStep($STEP_PING, _TF("step.ping", $iCnt), $iCnt * 0.25 + 0.5)
        EndIf
        If $mJob["DoIperf"] And $g_sTargetHost <> "" Then
            Local $fEst = _IPerf_EstimateSec()
            If _CfgBool("IPerf.Upload") Then _Runner_AddStep($STEP_IPERF, _T("step.iperf.up"), $fEst, 0)
            If _CfgBool("IPerf.Download") Then _Runner_AddStep($STEP_IPERF, _T("step.iperf.down"), $fEst, 1)
        EndIf
        ; measure a local drive only once (independent of the address family)
        If $mJob["DoDisk"] And Not ($iP > 0 And _Net_IsLocalPath($mJob["Share"])) Then
            Local $bFirst = True, $iDiskSteps = 0
            _Runner_AddStep($STEP_MAP, _T("step.map"), 2)
            For $t = 0 To 3
                If Not _CfgBool($g_aDiskTestKey[$t]) Then ContinueLoop
                _Runner_AddStep($STEP_DISKSPD, _TF("step.diskspd", _DiskSpd_TestName($t), _DiskSpd_BlockLabel(_DiskSpd_BlockKB($t))), _
                        _DiskSpd_EstimateSec($bFirst), $t, $bFirst)
                $bFirst = False
                $iDiskSteps += 1
            Next
            _Runner_AddStep($STEP_CLEANUP, _T("step.cleanup"), 1, "", "", True)
            _Runner_AddStep($STEP_UNMAP, _T("step.unmap"), 0.5, "", "", True)
            If $iDiskSteps = 0 And $iP = 0 Then _Log(_T("log.disk.notests"), 1)
        EndIf
    Next
    $g_iPass = 0

    Local $iMeasure = 0
    For $i = 0 To UBound($g_aQ) - 1
        If $g_aQ[$i][$Q_TYPE] = $STEP_PING Or $g_aQ[$i][$Q_TYPE] = $STEP_IPERF Or $g_aQ[$i][$Q_TYPE] = $STEP_DISKSPD Then $iMeasure += 1
    Next
    If $iMeasure = 0 Then
        ReDim $g_aQ[0][$Q_COUNT]
        Return SetError(2, 0, False)
    EndIf

    $g_fEstTotal = 0
    For $i = 0 To UBound($g_aQ) - 1
        $g_fEstTotal += $g_aQ[$i][$Q_EST]
    Next
    $g_fEstDone = 0
    $g_iQPos = 0
    $g_iPhase = 0
    $g_bCancelReq = False
    $g_bRunCanceled = False
    $g_bResultsChanged = True
    $g_hRunTimer = TimerInit()
    $g_bRunActive = True
    _Log("========== " & _TF("log.run.start", _FmtTime(_RunGet("Time"), True), $g_sTargetHost, _Profile_Name()) & " ==========")
    Return True
EndFunc   ;==>_Runner_Start

; Determines the passes. Returns False (@extended = missing family 4/6) if an explicitly
; selected address family is not available.
Func _Runner_BuildPasses($sTarget, $sFamily)
    ReDim $g_aPass[0][3]
    Local $iKind = _Net_TargetKind($sTarget)
    If $iKind = 4 Or $iKind = 6 Or $iKind = -1 Then
        ; IP address (family is fixed) or no target (local drive)
        _Runner_AddPass("", $sTarget, $sTarget)
        Return True
    EndIf
    ; automatic: resolve only in the first measurement step (can take a few seconds for names without
    ; IPv6 – the user interface then already shows the running step)
    If $sFamily <> "4" And $sFamily <> "6" And $sFamily <> "both" Then
        _Runner_AddPass("", $sTarget, "")
        Return True
    EndIf
    Local $aA = _Net_ResolveAll($sTarget)
    Switch $sFamily
        Case "4", "6"
            Local $sAddr = ($sFamily = "4") ? $aA[0] : $aA[1]
            If $sAddr = "" Then
                _Log(_TF("log.family.missing", $sTarget, "IPv" & $sFamily), 2)
                Return SetError(1, Int($sFamily), False)
            EndIf
            _Runner_AddPass("IPv" & $sFamily, $sAddr, $sAddr)
        Case "both"
            If $aA[0] <> "" Then _Runner_AddPass("IPv4", $aA[0], $aA[0])
            If $aA[1] <> "" Then _Runner_AddPass("IPv6", $aA[1], $aA[1])
            If UBound($g_aPass) = 1 Then
                _Log(_TF("log.family.single", $sTarget, $g_aPass[0][0]), 1)
                $g_aPass[0][0] = ""
            EndIf
            If UBound($g_aPass) = 0 Then _Runner_AddPass("", $sTarget, $sTarget)
    EndSwitch
    Return True
EndFunc   ;==>_Runner_BuildPasses

; Appends a pass (see $g_aPass)
Func _Runner_AddPass($sLabel, $sAddr, $sPingAddr)
    Local $n = UBound($g_aPass)
    ReDim $g_aPass[$n + 1][3]
    $g_aPass[$n][0] = $sLabel
    $g_aPass[$n][1] = $sAddr
    $g_aPass[$n][2] = $sPingAddr
EndFunc   ;==>_Runner_AddPass

; Suffix for result names if several address families are measured (" · IPv6")
; $bShort: short form for chart labels (" v6")
Func _Runner_Sfx($bShort = False)
    If UBound($g_aPass) < 2 Then Return ""
    If $bShort Then Return " " & StringReplace($g_aPass[$g_iPass][0], "IP", "")
    Return " · " & $g_aPass[$g_iPass][0]
EndFunc   ;==>_Runner_Sfx

; Address of the current pass for iperf3 and the share
Func _Runner_Addr()
    If UBound($g_aPass) = 0 Then Return $g_sTargetHost
    Return $g_aPass[$g_iPass][1]
EndFunc   ;==>_Runner_Addr

; Estimated total duration in seconds for the given selection ($iPasses = number of address families)
Func _Runner_Estimate($bPing, $bIperf, $bDisk, $iPasses = 1)
    Local $f = 1
    If $bPing Then $f += _CfgEffInt("Ping.Count") * 0.25 + 0.5
    If $bIperf Then
        Local $n = 0
        If _CfgBool("IPerf.Upload") Then $n += 1
        If _CfgBool("IPerf.Download") Then $n += 1
        $f += $n * _IPerf_EstimateSec()
    EndIf
    If $bDisk Then
        Local $bFirst = True
        $f += 3.5
        For $t = 0 To 3
            If Not _CfgBool($g_aDiskTestKey[$t]) Then ContinueLoop
            $f += _DiskSpd_EstimateSec($bFirst)
            $bFirst = False
        Next
    EndIf
    Return $f * _Max(1, $iPasses)
EndFunc   ;==>_Runner_Estimate

; Is a measurement running?
Func _Runner_IsRunning()
    Return $g_bRunActive
EndFunc   ;==>_Runner_IsRunning

; Requests a cancel; it takes effect in the next _Runner_Tick()
Func _Runner_Cancel()
    If $g_bRunActive Then $g_bCancelReq = True
EndFunc   ;==>_Runner_Cancel

; Progress 0..100 (based on the estimated duration of the steps)
Func _Runner_Progress()
    If $g_fEstTotal <= 0 Then Return 0
    Local $fCur = 0
    If $g_bRunActive And $g_iQPos < UBound($g_aQ) And $g_iPhase > 0 Then
        $fCur = _Min(TimerDiff($g_hStepTimer) / 1000, $g_aQ[$g_iQPos][$Q_EST])
    EndIf
    Return _Clamp(($g_fEstDone + $fCur) / $g_fEstTotal * 100, 0, 100)
EndFunc   ;==>_Runner_Progress

; Remaining time (estimate) in seconds
Func _Runner_Remaining()
    If Not $g_bRunActive Then Return 0
    Local $fCur = 0
    If $g_iQPos < UBound($g_aQ) And $g_iPhase > 0 Then $fCur = _Min(TimerDiff($g_hStepTimer) / 1000, $g_aQ[$g_iQPos][$Q_EST])
    Return _Max(0, $g_fEstTotal - $g_fEstDone - $fCur)
EndFunc   ;==>_Runner_Remaining

; Elapsed time of the current/last run in seconds
Func _Runner_Elapsed()
    If $g_hRunTimer = 0 Then Return 0
    Return TimerDiff($g_hRunTimer) / 1000
EndFunc   ;==>_Runner_Elapsed

; Status text of the current step
Func _Runner_Status()
    Return $g_sRunStatus
EndFunc   ;==>_Runner_Status

; Returns True if a new step was just announced (the GUI should repaint before the possibly blocking step)
Func _Runner_TakeAnnounced()
    Local $b = $g_bStepAnnounced
    $g_bStepAnnounced = False
    Return $b
EndFunc   ;==>_Runner_TakeAnnounced

; Returns True if new results were added since the last call
Func _Runner_TakeResultsChanged()
    Local $b = $g_bResultsChanged
    $g_bResultsChanged = False
    Return $b
EndFunc   ;==>_Runner_TakeResultsChanged

; One unit of work; returns 1 if the measurement has just finished
Func _Runner_Tick()
    If Not $g_bRunActive Then Return 0
    If $g_iQPos >= UBound($g_aQ) Then Return _Runner_Finish()

    If $g_bCancelReq And Not $g_bRunCanceled Then
        $g_bRunCanceled = True
        _Log(_T("log.cancel"), 1)
        If $g_iPid Then
            _Runner_KillProc()
            _Log(_T("log.proc.killed"), 1)
        EndIf
        If Not $g_aQ[$g_iQPos][$Q_ALWAYS] Then $g_iPhase = 3
    EndIf

    Switch $g_iPhase
        Case 0 ; announce the step (so that the GUI shows the status before a step may block)
            $g_iPass = $g_aQ[$g_iQPos][$Q_PASS]
            $g_sRunStatus = $g_aQ[$g_iQPos][$Q_LABEL]
            _Log("» " & $g_sRunStatus)
            $g_hStepTimer = TimerInit()
            $g_iPhase = 1
            $g_bStepAnnounced = True
        Case 1
            _Runner_StepBegin()
        Case 2
            _Runner_StepPoll()
        Case 3
            ; update the expectation continuously so that intermediate results are already rated
            _Rate_ComputeExpected()
            $g_fEstDone += $g_aQ[$g_iQPos][$Q_EST]
            $g_iQPos += 1
            If $g_bRunCanceled Then
                While $g_iQPos < UBound($g_aQ)
                    If $g_aQ[$g_iQPos][$Q_ALWAYS] Then ExitLoop
                    $g_fEstDone += $g_aQ[$g_iQPos][$Q_EST]
                    $g_iQPos += 1
                WEnd
            EndIf
            $g_iPhase = 0
            If $g_iQPos >= UBound($g_aQ) Then Return _Runner_Finish()
    EndSwitch
    Return 0
EndFunc   ;==>_Runner_Tick

; Emergency clean-up (e.g. when the window is closed during a measurement)
Func _Runner_EmergencyCleanup()
    If $g_iPid Then _Runner_KillProc()
    _Runner_DoCleanupFile()
    _Runner_DoUnmap()
    $g_bRunActive = False
EndFunc   ;==>_Runner_EmergencyCleanup

; ===========================================================================
; Internal functions
; ===========================================================================
; Appends a step to the queue (label gets a "[IPv4]"/"[IPv6]" prefix with several passes)
Func _Runner_AddStep($iType, $sLabel, $fEst, $vP1 = "", $vP2 = "", $bAlways = False)
    Local $n = UBound($g_aQ)
    ReDim $g_aQ[$n + 1][$Q_COUNT]
    $g_aQ[$n][$Q_TYPE] = $iType
    $g_aQ[$n][$Q_LABEL] = $sLabel
    $g_aQ[$n][$Q_EST] = $fEst
    $g_aQ[$n][$Q_P1] = $vP1
    $g_aQ[$n][$Q_P2] = $vP2
    $g_aQ[$n][$Q_ALWAYS] = $bAlways
    $g_aQ[$n][$Q_PASS] = $g_iPass
    If UBound($g_aPass) > 1 Then $g_aQ[$n][$Q_LABEL] = "[" & $g_aPass[$g_iPass][0] & "] " & $sLabel
EndFunc   ;==>_Runner_AddStep

; Ends the run: status, duration, final expectation
Func _Runner_Finish()
    $g_bRunActive = False
    If $g_iPid Then _Runner_KillProc()
    _RunSet("Duration", Round(_Runner_Elapsed()))
    If $g_bRunCanceled Then
        _RunSet("Status", "canceled")
        $g_sRunStatus = _T("status.canceled")
    Else
        _RunSet("Status", "done")
        $g_sRunStatus = _T("status.done")
    EndIf
    _Rate_ComputeExpected()
    $g_bResultsChanged = True
    _Log("========== " & $g_sRunStatus & " " & _TF("log.duration", _FmtDuration(_RunGet("Duration"))) & " ==========")
    Return 1
EndFunc   ;==>_Runner_Finish

; Phase 1: begins the current step (quick steps finish immediately, processes go to phase 2)
Func _Runner_StepBegin()
    Switch $g_aQ[$g_iQPos][$Q_TYPE]
        Case $STEP_NETINFO
            _Runner_DoNetInfo()
            $g_iPhase = 3

        Case $STEP_PING
            Local $iCnt = _Clamp(_CfgEffInt("Ping.Count"), 1, 1000)
            ReDim $g_aPingRtt[$iCnt]
            $g_iPingSent = 0
            $g_iPingOk = 0
            $g_hPingTimer = 0
            $g_iPhase = 2

        Case $STEP_IPERF
            Local $iDir = $g_aQ[$g_iQPos][$Q_P1]
            If $g_bIperfFailed Then
                _Runner_AddNetResult($iDir, 0, -1, -1, -1, False, $g_sIperfErr, "", $g_iIperfSkip)
                $g_iPhase = 3
                Return
            EndIf
            Local $sExe = _Tool_IPerf()
            If $sExe = "" Then
                $g_bIperfFailed = True
                $g_iIperfSkip = $SKIP_NOTOOL
                $g_sIperfErr = _T("skip.notool")
                _Log(_T("log.hint") & " " & $g_sIperfErr)
                _Runner_AddNetResult($iDir, 0, -1, -1, -1, False, $g_sIperfErr, "", $g_iIperfSkip)
                $g_iPhase = 3
                Return
            EndIf
            Local $fTimeout = _IPerf_EstimateSec() * 2 + 30
            If Not _Runner_ProcStart($sExe, _IPerf_BuildArgs(_Runner_Addr(), $iDir = 1), $fTimeout) Then
                _Runner_AddNetResult($iDir, 0, -1, -1, -1, False, _T("err.iperf.start"), $g_sProcCmd)
                $g_iPhase = 3
            EndIf

        Case $STEP_MAP
            _Runner_DoMap()
            $g_iPhase = 3

        Case $STEP_DISKSPD
            Local $iTest = $g_aQ[$g_iQPos][$Q_P1]
            If Not $g_bDiskReady Then
                _Runner_AddDiskResult($iTest, 0, 0, -1, -1, False, _TF("err.skipped", $g_sDiskErr), "")
                $g_iPhase = 3
                Return
            EndIf
            Local $sDsk = _Tool_DiskSpd()
            If $sDsk = "" Then
                $g_bDiskReady = False
                $g_sDiskErr = _T("err.diskspd.notfound")
                _Log($g_sDiskErr, 2)
                _Runner_AddDiskResult($iTest, 0, 0, -1, -1, False, $g_sDiskErr, "")
                $g_iPhase = 3
                Return
            EndIf
            Local $bCreate = ($g_aQ[$g_iQPos][$Q_P2] = True)
            Local $fTo = _DiskSpd_EstimateSec($bCreate) * 3 + 60
            If $bCreate Then $fTo += _CfgEffInt("DiskSpd.FileSizeMB") / 10 ; generous for slow targets
            If Not _Runner_ProcStart($sDsk, _DiskSpd_BuildArgs($g_sDiskFile, $iTest, $bCreate), $fTo) Then
                _Runner_AddDiskResult($iTest, 0, 0, -1, -1, False, _T("err.diskspd.start"), $g_sProcCmd)
                $g_iPhase = 3
            ElseIf $bCreate Then
                $g_sRunStatus &= " – " & _T("status.creating")
            EndIf

        Case $STEP_CLEANUP
            _Runner_DoCleanupFile()
            $g_iPhase = 3

        Case $STEP_UNMAP
            _Runner_DoUnmap()
            $g_iPhase = 3
    EndSwitch
EndFunc   ;==>_Runner_StepBegin

; Starts a tool hidden with redirected output (phase 2 polls it)
Func _Runner_ProcStart($sExe, $sArgs, $fTimeoutSec)
    $g_sProcOut = ""
    $g_sProcErr = ""
    $g_sProcCmd = '"' & $sExe & '" ' & $sArgs
    _Log(_T("log.command") & " " & $g_sProcCmd)
    $g_iPid = Run($g_sProcCmd, _PathDir($sExe), @SW_HIDE, BitOR($STDOUT_CHILD, $STDERR_CHILD))
    If @error Or $g_iPid = 0 Then
        _Log(_TF("log.proc.startfail", $sExe), 2)
        $g_iPid = 0
        Return False
    EndIf
    $g_hProc = _WinAPI_OpenProcess($CCNSC_PROCESS_QUERY_LIMITED_INFORMATION, False, $g_iPid)
    $g_fStepTimeout = $fTimeoutSec
    $g_iPhase = 2
    Return True
EndFunc   ;==>_Runner_ProcStart

; Terminates the running tool process
Func _Runner_KillProc()
    If $g_iPid Then
        ProcessClose($g_iPid)
        ProcessWaitClose($g_iPid, 5)
    EndIf
    If $g_hProc Then
        _WinAPI_CloseHandle($g_hProc)
        $g_hProc = 0
    EndIf
    $g_iPid = 0
EndFunc   ;==>_Runner_KillProc

; Phase 2: reads the output of the running process (or continues the ping loop) and evaluates
; it when the process has ended or the time limit is exceeded
Func _Runner_StepPoll()
    Local $iType = $g_aQ[$g_iQPos][$Q_TYPE]
    If $iType = $STEP_PING Then
        _Runner_PingTick()
        Return
    EndIf

    Local $sOut = StdoutRead($g_iPid)
    Local $iE1 = @error
    If $sOut <> "" Then $g_sProcOut &= $sOut
    Local $sErr = StderrRead($g_iPid)
    Local $iE2 = @error
    If $sErr <> "" Then $g_sProcErr &= $sErr

    Local $bDone = ($iE1 <> 0 And $iE2 <> 0)
    Local $bTimeout = False
    If Not $bDone And TimerDiff($g_hStepTimer) > $g_fStepTimeout * 1000 Then
        $bTimeout = True
        _Log(_TF("log.timeout", Round($g_fStepTimeout)), 2)
        ProcessClose($g_iPid)
        $bDone = True
    EndIf
    If Not $bDone Then Return

    Local $iExit = -1
    ProcessWaitClose($g_iPid, 3)
    If $g_hProc Then
        $iExit = _WinAPI_GetExitCodeProcess($g_hProc)
        _WinAPI_CloseHandle($g_hProc)
        $g_hProc = 0
    EndIf
    $g_iPid = 0

    If _CfgBool("General.LogRaw") Then
        If $g_sProcOut <> "" Then _Log("----- " & _T("log.stdout") & " -----" & @CRLF & StringStripWS($g_sProcOut, 2) & @CRLF & "----------------------------", 3)
        If $g_sProcErr <> "" Then _Log("----- " & _T("log.stderr") & " -----" & @CRLF & StringStripWS($g_sProcErr, 2) & @CRLF & "----------------------------", 3)
    EndIf
    If $iExit <> -1 And $iExit <> 0 Then _Log(_TF("log.exitcode", $iExit), 1)

    Switch $iType
        Case $STEP_IPERF
            _Runner_FinishIperf($bTimeout)
        Case $STEP_DISKSPD
            _Runner_FinishDisk($bTimeout)
    EndSwitch
    $g_iPhase = 3
EndFunc   ;==>_Runner_StepPoll

; ---------------------------------------------------------------------------
; Network information
; ---------------------------------------------------------------------------
Func _Runner_DoNetInfo()
    ; reset the state for each pass
    $g_bIperfFailed = False
    $g_sIperfErr = ""
    $g_iIperfSkip = $SKIP_NONE
    If $g_sTargetHost = "" Then
        _Log(_T("log.localtest"))
        Return
    EndIf
    If $g_aPass[$g_iPass][2] = "" Then
        ; automatic: Windows chooses the address; ping/adapter use the preferred address
        Local $aRes = _Net_ResolveAll($g_sTargetHost)
        $g_aPass[$g_iPass][2] = ($aRes[2] <> "") ? $aRes[2] : $g_sTargetHost
    EndIf
    Local $sIP = $g_aPass[$g_iPass][2]
    If _Net_TargetKind($sIP) = 0 Then
        _Log(_TF("log.resolvefail", $g_sTargetHost), 1)
        Return
    EndIf
    Local $sIPs = _RunGet("IP")
    If Not StringInStr(", " & $sIPs & ",", ", " & $sIP & ",") Then _RunSet("IP", ($sIPs = "") ? $sIP : $sIPs & ", " & $sIP)
    If $sIP <> $g_sTargetHost Then _Log(_TF("log.resolved", $g_sTargetHost, $sIP))
    Local $aA = _Net_AdapterInfo($sIP)
    Local $iErr = @error
    If $aA[2] > 0 And _RunGet("LinkMbit") = 0 Then _RunSet("LinkMbit", $aA[2])
    Local $sName = $aA[1]
    If $aA[3] <> "" Then $sName &= " (" & $aA[3] & ")"
    If _RunGet("LinkName") = "" Then _RunSet("LinkName", $sName)
    If $aA[2] > 0 Then
        _Log(_TF("log.adapter", $sName, _FmtRate($aA[2])))
    Else
        _Log(_TF("log.adapter.unknown", $iErr) & " " & $g_sLastComErr, 1)
    EndIf
EndFunc   ;==>_Runner_DoNetInfo

; ---------------------------------------------------------------------------
; Ping
; ---------------------------------------------------------------------------
Func _Runner_PingTick()
    Local $iCount = UBound($g_aPingRtt)
    Local $sAddr = $g_aPass[$g_iPass][2]
    If $g_iPingSent < $iCount Then
        If $g_hPingTimer <> 0 And TimerDiff($g_hPingTimer) < 200 Then Return
        $g_hPingTimer = TimerInit()
        Local $iMs = _Net_PingOnce($sAddr, _Clamp(_CfgInt("Ping.TimeoutMs"), 100, 10000))
        If $iMs >= 0 Then
            $g_aPingRtt[$g_iPingOk] = $iMs
            $g_iPingOk += 1
        EndIf
        $g_iPingSent += 1
        $g_sRunStatus = _TF("status.ping", $g_iPingSent, $iCount)
        Return
    EndIf

    Local $fMin = 0, $fMax = 0, $fSum = 0
    For $i = 0 To $g_iPingOk - 1
        If $i = 0 Or $g_aPingRtt[$i] < $fMin Then $fMin = $g_aPingRtt[$i]
        If $g_aPingRtt[$i] > $fMax Then $fMax = $g_aPingRtt[$i]
        $fSum += $g_aPingRtt[$i]
    Next
    Local $fAvg = 0
    If $g_iPingOk > 0 Then $fAvg = $fSum / $g_iPingOk
    Local $fLoss = ($g_iPingSent - $g_iPingOk) / $g_iPingSent * 100
    Local $bOk = ($g_iPingOk > 0)
    Local $sErr = ""
    If Not $bOk Then $sErr = _T("err.ping.noreply")
    Local $sExtra = _TF("extra.ping", _FmtPingMs($fMin), _FmtPingMs($fMax), _FmtNum($fLoss, 0))
    _Res_Add($KIND_PING, _T("res.ping.name") & _Runner_Sfx(), _T("res.ping.short") & _Runner_Sfx(True), 0, 0, $fAvg, $fMin, $fMax, $fLoss, $g_iPingSent, $sExtra, $bOk, $sErr, "Ping " & $sAddr)
    $g_bResultsChanged = True
    If $bOk Then
        _Log(_TF("log.ping", _FmtPingMs($fAvg), $sExtra))
    Else
        _Log("Ping: " & $sErr, 1)
    EndIf
    $g_iPhase = 3
EndFunc   ;==>_Runner_PingTick

; ---------------------------------------------------------------------------
; iperf3
; ---------------------------------------------------------------------------
Func _Runner_FinishIperf($bTimeout)
    Local $iDir = $g_aQ[$g_iQPos][$Q_P1]
    Local $bUdp = (_Cfg("IPerf.Protocol") = "UDP")
    Local $aP = _IPerf_Parse($g_sProcOut, $bUdp)
    If $bTimeout Then
        $aP[0] = False
        $aP[5] = _T("err.iperf.timeout")
    EndIf
    If $aP[7] <> "" Then _RunSet("IPerfVersion", $aP[7])
    If $aP[0] Then
        _Runner_AddNetResult($iDir, $aP[1], $aP[2], $aP[3], $aP[4], True, "", $g_sProcCmd)
        Local $sMsg = _TF("log.result", _FmtRate($aP[1]) & " (" & _FmtMBps($aP[1]) & ")")
        If $aP[2] >= 0 Then $sMsg &= ", Retransmits: " & $aP[2]
        If $aP[3] >= 0 Then $sMsg &= ", " & _TF("extra.udp", _FmtMs($aP[3]), _FmtNum($aP[4], 2))
        _Log($sMsg)
    Else
        Local $sRaw = $aP[5]
        If $sRaw = "" Then $sRaw = _FirstLines($g_sProcErr, 3)
        Local $sErr = _IPerf_FriendlyError($sRaw, _Runner_Addr(), _CfgInt("IPerf.Port"))
        If _IPerf_IsConnError($sRaw) Then
            ; no iperf3 server reachable: not an error but a note – the other measurements continue normally
            $g_bIperfFailed = True
            $g_iIperfSkip = $SKIP_NOSERVER
            $g_sIperfErr = _TF("skip.noserver", _Runner_Addr(), _CfgInt("IPerf.Port"))
            _Log(_T("log.hint") & " " & $sErr)
            _Runner_AddNetResult($iDir, 0, -1, -1, -1, False, $g_sIperfErr, $g_sProcCmd, $g_iIperfSkip)
        Else
            _Log($sErr, 2)
            _Runner_AddNetResult($iDir, 0, -1, -1, -1, False, $sErr, $g_sProcCmd)
        EndIf
    EndIf
EndFunc   ;==>_Runner_FinishIperf

; Adds an iperf3 result ($iDir 0 = upload, 1 = download)
Func _Runner_AddNetResult($iDir, $fMbit, $iRetr, $fJitter, $fLoss, $bOk, $sErr, $sCmd, $iSkip = $SKIP_NONE)
    Local $bUdp = (_Cfg("IPerf.Protocol") = "UDP")
    Local $sName, $sShort
    If $iDir = 1 Then
        $sName = _T("res.net.down")
        $sShort = _T("res.net.down.short")
    Else
        $sName = _T("res.net.up")
        $sShort = _T("res.net.up.short")
    EndIf
    If $bUdp Then
        $sName &= " – UDP"
        $sShort &= " (UDP)"
    Else
        $sShort &= " (iperf3)"
    EndIf
    $sName &= _Runner_Sfx()
    $sShort &= _Runner_Sfx(True)
    Local $sExtra = ""
    If $bOk Then
        If $bUdp Then
            $sExtra = _TF("extra.udp", _FmtMs(_Max(0, $fJitter)), _FmtNum(_Max(0, $fLoss), 2))
        Else
            $sExtra = "Retransmits: " & _FmtNum(_Max(0, $iRetr), 0)
        EndIf
        $sExtra &= " · " & _TF("extra.streams", _Clamp(_CfgInt("IPerf.Streams"), 1, 128), _CfgEffInt("IPerf.Duration"))
    EndIf
    _Res_Add($KIND_NET, $sName, $sShort, $fMbit, 0, 0, $iRetr, $fJitter, $fLoss, $iDir, $sExtra, $bOk, $sErr, $sCmd, $iSkip)
    $g_bResultsChanged = True
EndFunc   ;==>_Runner_AddNetResult

; ---------------------------------------------------------------------------
; Share / drive
; ---------------------------------------------------------------------------
; Prepares the share: maps a drive (or connects with credentials), checks folder, free space and
; write permission. On failure all DiskSpd steps of this pass are skipped.
Func _Runner_DoMap()
    $g_bDiskReady = False
    $g_sDiskErr = ""
    Local $sPath = _Net_SharePath(_Runner_Addr(), $g_mJob["Share"])
    If $sPath = "" Then
        _Runner_DiskFail(_T("err.disk.nopath"))
        Return
    EndIf

    Local $sRoot = "", $sSub = ""
    If _Net_SplitUNC($sPath, $sRoot, $sSub) Then
        Local $sUser = $g_mJob["User"], $sPass = $g_mJob["Pass"]
        If _CfgBool("DiskSpd.MapDrive") Then
            Local $sDrv
            If $sUser <> "" Then
                $sDrv = DriveMapAdd("*", $sRoot, 0, $sUser, $sPass)
            Else
                $sDrv = DriveMapAdd("*", $sRoot)
            EndIf
            Local $iErr = @error, $iExt = @extended
            If $iErr Then
                _Runner_DiskFail(_TF("err.disk.map", $sRoot, _Runner_MapError($iErr, $iExt)))
                Return
            EndIf
            $g_sMappedDrive = $sDrv
            $g_sDiskDir = $sDrv & $sSub
            _Log(_TF("log.mapped", $sRoot, $sDrv))
        Else
            If $sUser <> "" Then
                DriveMapAdd("", $sRoot, 0, $sUser, $sPass)
                Local $iErr2 = @error, $iExt2 = @extended
                If $iErr2 Then
                    _Runner_DiskFail(_TF("err.disk.login", $sRoot, _Runner_MapError($iErr2, $iExt2)))
                    Return
                EndIf
                $g_sConnRoot = $sRoot
                _Log(_TF("log.connected", $sRoot, $sUser))
            EndIf
            $g_sDiskDir = $sPath
        EndIf
    Else
        $g_sDiskDir = $sPath
    EndIf

    If Not _DirExists($g_sDiskDir) Then
        _Runner_DiskFail(_TF("err.disk.nodir", $g_sDiskDir))
        Return
    EndIf

    Local $iNeedMB = _CfgEffInt("DiskSpd.FileSizeMB")
    Local $sRootForSpace = $g_sDiskDir & "\"
    Local $fFree = DriveSpaceFree($sRootForSpace)
    If Not @error Then
        _Log(_TF("log.freespace", _FmtNum($fFree / 1024, 1)))
        If $fFree < $iNeedMB + 64 Then
            _Runner_DiskFail(_TF("err.disk.space", _FmtNum($fFree, 0), _FmtNum($iNeedMB + 64, 0)))
            Return
        EndIf
    EndIf

    $g_sDiskFile = $g_sDiskDir & "\CCNSC_" & _SafeFileName(@ComputerName) & "_test.dat"
    ; check write permission
    Local $sProbe = $g_sDiskDir & "\CCNSC_" & _SafeFileName(@ComputerName) & "_probe.tmp"
    Local $hF = FileOpen($sProbe, $FO_OVERWRITE)
    If $hF = -1 Then
        _Runner_DiskFail(_TF("err.disk.nowrite", $g_sDiskDir))
        Return
    EndIf
    FileWrite($hF, "CCNetSpeedCheck")
    FileClose($hF)
    FileDelete($sProbe)

    $g_bDiskReady = True
    _Log(_TF("log.testfile", $g_sDiskFile, _FmtNum($iNeedMB, 0)))
EndFunc   ;==>_Runner_DoMap

; Marks the share as not ready and logs the reason
Func _Runner_DiskFail($sMsg)
    $g_bDiskReady = False
    $g_sDiskErr = $sMsg
    _Log($sMsg, 2)
EndFunc   ;==>_Runner_DiskFail

; Understandable text for DriveMapAdd errors
Func _Runner_MapError($iErr, $iExt)
    Switch $iErr
        Case 2
            Return _T("map.err.2")
        Case 3
            Return _T("map.err.3")
        Case 4
            Return _T("map.err.4")
        Case 5
            Return _T("map.err.5")
        Case 6
            Return _T("map.err.6")
    EndSwitch
    Switch $iExt
        Case 1219
            Return _T("map.err.1219")
        Case 53
            Return _T("map.err.53")
        Case 67
            Return _T("map.err.67")
        Case 1326
            Return _T("map.err.1326")
        Case 86
            Return _T("map.err.86")
        Case 5
            Return _T("map.err.ext5")
    EndSwitch
    If $iExt <> 0 Then Return _TF("map.err.win", $iExt, StringStripWS(_WinAPI_GetErrorMessage($iExt), 3))
    Return _TF("map.err.unknown", $iErr)
EndFunc   ;==>_Runner_MapError

; Evaluates a finished DiskSpd run
Func _Runner_FinishDisk($bTimeout)
    Local $iTest = $g_aQ[$g_iQPos][$Q_P1]
    Local $bCreate = ($g_aQ[$g_iQPos][$Q_P2] = True)
    Local $aD = _DiskSpd_Parse($g_sProcOut & @CRLF & $g_sProcErr)
    If $bTimeout Then
        $aD[0] = False
        $aD[5] = _T("err.diskspd.timeout")
    EndIf
    If $aD[7] <> "" Then _RunSet("DiskSpdVersion", $aD[7])
    If $aD[0] Then
        _Runner_AddDiskResult($iTest, $aD[1], $aD[2], $aD[3], $aD[4], True, "", $g_sProcCmd)
        _Log(_TF("log.result", _FmtNum($aD[1], 1) & " MiB/s = " & _FmtRate($aD[1] * $MIBPS_TO_MBIT) & ", " & _TF("extra.disk", _FmtNum($aD[2], 0), _FmtMs($aD[3]))))
    Else
        Local $sErr = _DiskSpd_FriendlyError($aD[5])
        _Log($sErr, 2)
        _Runner_AddDiskResult($iTest, 0, 0, -1, -1, False, $sErr, $g_sProcCmd)
        If $bCreate Then
            ; without a test file all further DiskSpd tests are pointless
            $g_bDiskReady = False
            $g_sDiskErr = _TF("err.disk.create", $sErr)
        EndIf
    EndIf
EndFunc   ;==>_Runner_FinishDisk

; Adds a DiskSpd result
Func _Runner_AddDiskResult($iTest, $fMiBps, $fIops, $fLat, $fLatStd, $bOk, $sErr, $sCmd)
    Local $iKB = _DiskSpd_BlockKB($iTest)
    ; "Share: …" for \\<target>\<share>, "Drive: …" for a local path
    Local $sName = _TF(_Net_IsLocalPath($g_mJob["Share"]) ? "res.drive.name" : "res.disk.name", _DiskSpd_TestName($iTest), _DiskSpd_BlockLabel($iKB))
    Local $sShort = _DiskSpd_TestShort($iTest) & " (" & _DiskSpd_BlockLabel($iKB) & ")" & _Runner_Sfx(True)
    $sName &= _Runner_Sfx()
    Local $sExtra = ""
    If $bOk Then
        $sExtra = _TF("extra.disk", _FmtNum($fIops, 0), _FmtMs($fLat))
        If $fLatStd >= 0 Then $sExtra &= " (σ " & _FmtMs($fLatStd) & ")"
    EndIf
    _Res_Add($KIND_DISK, $sName, $sShort, $fMiBps * $MIBPS_TO_MBIT, $fIops, $fLat, $fMiBps, $fLatStd, $iKB, $iTest, $sExtra, $bOk, $sErr, $sCmd)
    $g_bResultsChanged = True
EndFunc   ;==>_Runner_AddDiskResult

; Deletes the test file (unless disabled in the settings)
Func _Runner_DoCleanupFile()
    If $g_sDiskFile = "" Then Return
    If Not FileExists($g_sDiskFile) Then Return
    If Not _CfgBool("DiskSpd.DeleteFile") Then
        _Log(_TF("log.testfile.kept", $g_sDiskFile))
        Return
    EndIf
    If FileDelete($g_sDiskFile) Then
        _Log(_TF("log.testfile.deleted", $g_sDiskFile))
    Else
        _Log(_TF("log.testfile.delfail", $g_sDiskFile), 1)
    EndIf
EndFunc   ;==>_Runner_DoCleanupFile

; Disconnects a temporarily mapped drive or connection
Func _Runner_DoUnmap()
    If $g_sMappedDrive <> "" Then
        If DriveMapDel($g_sMappedDrive) Then
            _Log(_TF("log.unmapped", $g_sMappedDrive))
        Else
            _Log(_TF("log.unmapfail", $g_sMappedDrive), 1)
        EndIf
        $g_sMappedDrive = ""
    EndIf
    If $g_sConnRoot <> "" Then
        DriveMapDel($g_sConnRoot)
        _Log(_TF("log.disconnected", $g_sConnRoot))
        $g_sConnRoot = ""
    EndIf
EndFunc   ;==>_Runner_DoUnmap
