#include-once
; SPDX-License-Identifier: GPL-3.0-or-later
; Copyright (C) 2026 Markus Debus, CITRO Computer
;
; CCNetSpeedCheck – rating of the results and automatic notes
;
; Principle:
;   expected link (nominal, e.g. 1000 Mbit/s) × TCP net efficiency (default 95 %)
;   = realistically achievable throughput (≈ 950 Mbit/s). Each result is rated as a
;   percentage of this value. Random access is not rated against the link because it is
;   almost always limited by the IOPS/latency of the storage.

#include "CCNSC_Globals.au3"
#include "CCNSC_Util.au3"
#include "CCNSC_Settings.au3"
#include "CCNSC_Lang.au3"

; TCP net efficiency as factor (0.5 … 1.0)
Func _Rate_Eff()
    Return _Clamp(_CfgNum("Rating.TcpEfficiency"), 50, 100) / 100
EndFunc   ;==>_Rate_Eff

; Active reference speeds (Mbit/s) as array (multi-gig levels only if enabled)
Func _Rate_Refs()
    Local $bMulti = _CfgBool("General.ShowMultiGig")
    Local $aOut[0]
    For $i = 0 To UBound($g_aRef) - 1
        If $g_aRef[$i][2] = 1 And Not $bMulti Then ContinueLoop
        ReDim $aOut[UBound($aOut) + 1]
        $aOut[UBound($aOut) - 1] = $g_aRef[$i][0]
    Next
    Return $aOut
EndFunc   ;==>_Rate_Refs

; Label of a reference level ("1 Gbit/s", "2,5 Gbit/s" or "2.5 Gbit/s" depending on the language)
Func _Rate_RefLabel($fMbit)
    Return _FmtRate($fMbit)
EndFunc   ;==>_Rate_RefLabel

; Name of a reference level (language key ref.name.<Mbit>)
Func _Rate_RefName($fMbit)
    Local $s = _T("ref.name." & $fMbit)
    If $s = "ref.name." & $fMbit Then Return _FmtRate($fMbit)
    Return $s
EndFunc   ;==>_Rate_RefName

; Ethernet standard of a reference level (e.g. "1000BASE-T")
Func _Rate_RefStd($fMbit)
    For $i = 0 To UBound($g_aRef) - 1
        If $g_aRef[$i][0] = $fMbit Then
            If $g_aRef[$i][1] = "" Then Return _T("ref.std.intermediate")
            Return $g_aRef[$i][1]
        EndIf
    Next
    Return ""
EndFunc   ;==>_Rate_RefStd

; Name of a rating level in the active language
Func _RateName($iLevel)
    Return _T("rate." & $iLevel)
EndFunc   ;==>_RateName

; Display text of the run status (codes: running, done, canceled, history)
Func _Run_StatusText()
    Local $sCode = _RunGet("Status")
    Local $s = _T("runstatus." & $sCode)
    If $s = "runstatus." & $sCode Then Return $sCode
    Return $s
EndFunc   ;==>_Run_StatusText

; Display text of the profile (stored as id; older history data contains the name)
Func _Run_ProfileText()
    Local $sP = _RunGet("Profile")
    For $i = 0 To UBound($g_aProfileIds) - 1
        If $g_aProfileIds[$i] = $sP Then Return _Profile_Name($sP)
    Next
    Return $sP
EndFunc   ;==>_Run_ProfileText

; Display text of the source of the expectation (codes: manual, adapter, estimated, unknown)
Func _Rate_ExpSrcText($sCode = Default)
    If $sCode = Default Then $sCode = _RunGet("ExpectedSrc")
    If $sCode = "" Then Return ""
    Local $s = _T("expsrc." & $sCode)
    If $s = "expsrc." & $sCode Then Return $sCode ; unknown/old value
    Return $s
EndFunc   ;==>_Rate_ExpSrcText

; Expected link of the current run in Mbit/s (0 = unknown)
Func _Rate_Expected()
    Return Number(_RunGet("ExpectedMbit", 0))
EndFunc   ;==>_Rate_Expected

; Share of the net expectation in %, -1 = no expectation known
Func _Rate_Percent($fMbit)
    Local $fExp = _Rate_Expected()
    If $fExp <= 0 Then Return -1
    Local $fPct = $fMbit / ($fExp * _Rate_Eff()) * 100
    ; results slightly above the calculated net maximum (measurement tolerance, packet sizes) count as
    ; 100 %; only clearly above that the real value is shown (the expectation is then probably too low)
    If $fPct > 100 And $fPct <= 105 Then $fPct = 100
    Return $fPct
EndFunc   ;==>_Rate_Percent

; Rating level for a percentage (thresholds from the settings)
Func _Rate_Level($fPct)
    If $fPct < 0 Then Return $RATE_NONE
    If $fPct >= _CfgNum("Rating.Excellent") Then Return $RATE_EXCELLENT
    If $fPct >= _CfgNum("Rating.Good") Then Return $RATE_GOOD
    If $fPct >= _CfgNum("Rating.Ok") Then Return $RATE_OK
    Return $RATE_WEAK
EndFunc   ;==>_Rate_Level

; Rating level for ping (fixed thresholds: LAN ≤ 1 ms, ≤ 5 ms, ≤ 30 ms, loss ≥ 5 % = poor)
Func _Rate_PingLevel($fAvg, $fLoss)
    If $fLoss >= 5 Then Return $RATE_WEAK
    If $fAvg <= 1 And $fLoss = 0 Then Return $RATE_EXCELLENT
    If $fAvg <= 5 Then Return $RATE_GOOD
    If $fAvg <= 30 Then Return $RATE_OK
    Return $RATE_WEAK
EndFunc   ;==>_Rate_PingLevel

; Rating level of a result
Func _Rate_ForResult($i)
    If Not $g_aResults[$i][$R_OK] Then Return $RATE_NONE
    Switch $g_aResults[$i][$R_KIND]
        Case $KIND_PING
            Return _Rate_PingLevel($g_aResults[$i][$R_LAT], $g_aResults[$i][$R_P3])
        Case $KIND_DISK
            If _Res_IsRandom($i) Then Return $RATE_NONE
    EndSwitch
    Return _Rate_Level(_Rate_Percent($g_aResults[$i][$R_MBIT]))
EndFunc   ;==>_Rate_ForResult

; Colour of a result (GDI+ ARGB / HTML); random access is shown in neutral blue
Func _Rate_ColorForResult($i)
    If $g_aResults[$i][$R_OK] And _Res_IsRandom($i) Then Return $CC_INFO
    Return $g_aRateColor[_Rate_ForResult($i)]
EndFunc   ;==>_Rate_ColorForResult

Func _Rate_HtmlColorForResult($i)
    If $g_aResults[$i][$R_OK] And _Res_IsRandom($i) Then Return $CC_INFO_HTML
    Return $g_aRateHtml[_Rate_ForResult($i)]
EndFunc   ;==>_Rate_HtmlColorForResult

; Text "level": which standard speed is reached (net)?
Func _Rate_ClassText($fMbit)
    If $fMbit <= 0 Then Return "–"
    Local $aRefs = _Rate_Refs()
    Local $fEff = _Rate_Eff()
    Local $iReached = -1
    For $i = 0 To UBound($aRefs) - 1
        ; a level counts as "reached" from 85 % of its net value
        If $fMbit >= $aRefs[$i] * $fEff * 0.85 Then $iReached = $i
    Next
    If $iReached = -1 Then Return _TF("class.below", _Rate_RefLabel($aRefs[0]), _FmtNum($fMbit / ($aRefs[0] * $fEff) * 100, 0))
    If $iReached = UBound($aRefs) - 1 Then Return _TF("class.top", _Rate_RefName($aRefs[$iReached]))
    Local $fNext = $aRefs[$iReached + 1]
    Return _TF("class.reached", _Rate_RefName($aRefs[$iReached]), _FmtNum($fMbit / ($fNext * $fEff) * 100, 0), _Rate_RefLabel($fNext))
EndFunc   ;==>_Rate_ClassText

; Highest valid throughput (without random tests), optionally only of one kind
Func _Rate_MaxThroughput($iKind = -1)
    Local $fMax = 0
    For $i = 0 To UBound($g_aResults) - 1
        If Not $g_aResults[$i][$R_OK] Then ContinueLoop
        If $g_aResults[$i][$R_KIND] = $KIND_PING Then ContinueLoop
        If _Res_IsRandom($i) Then ContinueLoop
        If $iKind <> -1 And $g_aResults[$i][$R_KIND] <> $iKind Then ContinueLoop
        If $g_aResults[$i][$R_MBIT] > $fMax Then $fMax = $g_aResults[$i][$R_MBIT]
    Next
    Return $fMax
EndFunc   ;==>_Rate_MaxThroughput

; Determines the expected link for the current run: preset > adapter speed > estimate
Func _Rate_ComputeExpected()
    Local $iCfg = _CfgInt("General.ExpectedLink")
    Local $fLink = Number(_RunGet("LinkMbit", 0))
    If $iCfg > 0 Then
        _RunSet("ExpectedMbit", $iCfg)
        _RunSet("ExpectedSrc", "manual")
    ElseIf $fLink > 0 Then
        _RunSet("ExpectedMbit", $fLink)
        _RunSet("ExpectedSrc", "adapter")
    Else
        Local $fMax = _Rate_MaxThroughput()
        If $fMax <= 0 Then
            _RunSet("ExpectedMbit", 0)
            _RunSet("ExpectedSrc", "unknown")
            Return
        EndIf
        Local $fEff = _Rate_Eff()
        Local $fGuess = 0
        For $i = 0 To UBound($g_aRef) - 1
            If $g_aRef[$i][0] * $fEff >= $fMax * 0.95 Then
                $fGuess = $g_aRef[$i][0]
                ExitLoop
            EndIf
        Next
        If $fGuess = 0 Then $fGuess = $g_aRef[UBound($g_aRef) - 1][0]
        _RunSet("ExpectedMbit", $fGuess)
        _RunSet("ExpectedSrc", "estimated")
    EndIf
EndFunc   ;==>_Rate_ComputeExpected

; Headline value: best network value, otherwise best sequential DiskSpd value.
; Returns the index in $g_aResults or -1
Func _Rate_HeadlineIndex()
    Local $iBest = -1
    For $iPass = 1 To 2
        Local $iKind = $KIND_NET
        If $iPass = 2 Then $iKind = $KIND_DISK
        For $i = 0 To UBound($g_aResults) - 1
            If Not $g_aResults[$i][$R_OK] Or $g_aResults[$i][$R_KIND] <> $iKind Then ContinueLoop
            If _Res_IsRandom($i) Then ContinueLoop
            If $iBest = -1 Then
                $iBest = $i
            ElseIf $g_aResults[$i][$R_MBIT] > $g_aResults[$iBest][$R_MBIT] Then
                $iBest = $i
            EndIf
        Next
        If $iBest <> -1 Then Return $iBest
    Next
    Return -1
EndFunc   ;==>_Rate_HeadlineIndex

; First successful result of a kind with the given P4 value (e.g. direction), -1 if none
Func _Rate_FindResult($iKind, $iP4)
    For $i = 0 To UBound($g_aResults) - 1
        If $g_aResults[$i][$R_KIND] = $iKind And $g_aResults[$i][$R_P4] = $iP4 And $g_aResults[$i][$R_OK] Then Return $i
    Next
    Return -1
EndFunc   ;==>_Rate_FindResult

; Automatic notes for the interpretation (array of texts)
Func _Rate_Notes()
    Local $aN[0]
    Local $fExp = _Rate_Expected()
    Local $fLink = Number(_RunGet("LinkMbit", 0))
    Local $iUp = _Rate_FindResult($KIND_NET, 0), $iDown = _Rate_FindResult($KIND_NET, 1)

    ; bottleneck detection (most important note, therefore first): the best value is clearly below the
    ; expectation but matches the net value of a smaller standard speed quite exactly.
    ; Typical: local 10 Gbit/s adapter, but switch port, uplink or remote end with only 1 Gbit/s.
    Local $fBottleneck = _Rate_Bottleneck()
    If $fBottleneck > 0 Then
        _Rate_AddNote($aN, _TF("note.bottleneck", _Rate_RefLabel($fBottleneck)))
    EndIf

    ; failed and skipped measurements
    Local $iFail = 0, $iSkip = 0
    For $i = 0 To UBound($g_aResults) - 1
        If _Res_IsError($i) Then $iFail += 1
        If $g_aResults[$i][$R_SKIP] And $iSkip = 0 Then $iSkip = $g_aResults[$i][$R_SKIP]
    Next
    If $iSkip = $SKIP_NOSERVER Then _Rate_AddNote($aN, _TF("note.iperf.noserver", _RunGet("Host"), _CfgInt("IPerf.Port")))
    If $iSkip = $SKIP_NOTOOL Then _Rate_AddNote($aN, _T("note.iperf.notool"))
    If $iFail > 0 Then _Rate_AddNote($aN, _TF("note.failed", $iFail))

    ; local adapter slower than the preset expectation
    If _RunGet("ExpectedSrc") = "manual" And $fLink > 0 And $fLink < $fExp Then
        _Rate_AddNote($aN, _TF("note.adapterslow", _FmtRate($fLink), _FmtRate($fExp)))
    EndIf

    ; overall impression
    Local $iHead = _Rate_HeadlineIndex()
    If $iHead <> -1 And $fExp > 0 Then
        Local $fPct = _Rate_Percent($g_aResults[$iHead][$R_MBIT])
        If $fPct < _CfgNum("Rating.Ok") And $fBottleneck = 0 Then
            _Rate_AddNote($aN, _T("note.below"))
        ElseIf $fPct > 110 And _RunGet("ExpectedSrc") <> "estimated" Then
            _Rate_AddNote($aN, _T("note.above"))
        EndIf
    EndIf

    ; upload/download asymmetry
    If $iUp <> -1 And $iDown <> -1 Then
        Local $fA = $g_aResults[$iUp][$R_MBIT], $fB = $g_aResults[$iDown][$R_MBIT]
        If _Max($fA, $fB) > 0 And Abs($fA - $fB) / _Max($fA, $fB) > 0.3 Then
            _Rate_AddNote($aN, _T("note.asymmetry"))
        EndIf
    EndIf

    ; retransmits / UDP loss
    For $i = 0 To UBound($g_aResults) - 1
        If Not $g_aResults[$i][$R_OK] Or $g_aResults[$i][$R_KIND] <> $KIND_NET Then ContinueLoop
        If $g_aResults[$i][$R_P1] > 1000 Then
            _Rate_AddNote($aN, _TF("note.retransmits", $g_aResults[$i][$R_SHORT], _FmtNum($g_aResults[$i][$R_P1], 0)))
        EndIf
        If $g_aResults[$i][$R_P3] > 1 Then
            _Rate_AddNote($aN, _TF("note.udploss", $g_aResults[$i][$R_SHORT], _FmtNum($g_aResults[$i][$R_P3], 2)))
        EndIf
    Next

    ; ping loss
    For $i = 0 To UBound($g_aResults) - 1
        If $g_aResults[$i][$R_KIND] = $KIND_PING And $g_aResults[$i][$R_OK] And $g_aResults[$i][$R_P3] > 0 Then
            _Rate_AddNote($aN, _TF("note.pingloss", _FmtNum($g_aResults[$i][$R_P3], 0)))
        EndIf
    Next

    ; share clearly slower than the network
    Local $fDisk = _Rate_MaxThroughput($KIND_DISK), $fNet = _Rate_MaxThroughput($KIND_NET)
    If $fDisk > 0 And $fNet > 0 And $fDisk < $fNet * 0.5 Then
        _Rate_AddNote($aN, _T("note.diskslow"))
    EndIf
    Return $aN
EndFunc   ;==>_Rate_Notes

; Returns the reference speed (Mbit/s) that probably limits the path, otherwise 0.
; Condition: best throughput < 85 % of the net expectation and between 85 % and 108 % of the
; net value of a smaller reference level.
Func _Rate_Bottleneck()
    Local $fExp = _Rate_Expected()
    Local $fBest = _Rate_MaxThroughput()
    If $fExp <= 0 Or $fBest <= 0 Then Return 0
    If _RunGet("ExpectedSrc") = "estimated" Then Return 0
    Local $fEff = _Rate_Eff()
    If $fBest >= $fExp * $fEff * 0.85 Then Return 0
    Local $aRefs = _Rate_Refs()
    For $i = UBound($aRefs) - 1 To 0 Step -1
        If $aRefs[$i] >= $fExp Then ContinueLoop
        Local $fNet = $aRefs[$i] * $fEff
        If $fBest >= $fNet * 0.85 And $fBest <= $fNet * 1.08 Then Return $aRefs[$i]
    Next
    Return 0
EndFunc   ;==>_Rate_Bottleneck

; Appends a note to the array
Func _Rate_AddNote(ByRef $aN, $sText)
    ReDim $aN[UBound($aN) + 1]
    $aN[UBound($aN) - 1] = $sText
EndFunc   ;==>_Rate_AddNote
