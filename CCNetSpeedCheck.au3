#NoTrayIcon
#Region ;**** Directives created by AutoIt3Wrapper_GUI ****
#AutoIt3Wrapper_Icon=resources\CCNetSpeedCheck.ico
#AutoIt3Wrapper_Outfile=CCNetSpeedCheck.exe
#AutoIt3Wrapper_Outfile_x64=CCNetSpeedCheck_x64.exe
#AutoIt3Wrapper_UseX64=n
#AutoIt3Wrapper_Res_Fileversion=1.1.0.0
#AutoIt3Wrapper_Res_ProductVersion=1.1.0.0
#AutoIt3Wrapper_Res_Description=CCNetSpeedCheck - Network and share speed test with iperf3 and DiskSpd
#AutoIt3Wrapper_Res_ProductName=CCNetSpeedCheck
#AutoIt3Wrapper_Res_CompanyName=CITRO Computer
#AutoIt3Wrapper_Res_LegalCopyright=(c) 2026 Markus Debus, CITRO Computer
#AutoIt3Wrapper_Res_Language=1033
#AutoIt3Wrapper_Res_Fileversion_AutoIncrement=n
#AutoIt3Wrapper_Run_Au3Check=y
#AutoIt3Wrapper_Au3Check_Parameters=-d -w 1 -w 2 -w 3 -w 4 -w 5 -w 6 -w 7
#EndRegion ;**** Directives created by AutoIt3Wrapper_GUI ****
; Notes on the directives:
;   * Always raise Res_Fileversion and Res_ProductVersion together and adjust $CCNSC_VERSION_SRC
;     in include\CCNSC_Globals.au3 (used when the script runs uncompiled).
;   * Res_Fileversion_AutoIncrement=y would only raise the file version – the product version
;     would then fall behind. Therefore deliberately "n" and maintained manually.
;   * Res_Language=1033 (primary language English, like the default README); the user interface is multilingual
;     (de, en, fr, es, it, pl, nl – embedded; further languages via lang\*.lng).

; SPDX-License-Identifier: GPL-3.0-or-later
; Copyright (C) 2026 Markus Debus, CITRO Computer
;
; CCNetSpeedCheck – checks the connection speed to a device (host name, IPv4 or IPv6, optionally
; both address families in turn):
;   * network throughput with iperf3 (upload and download, TCP or UDP)
;   * read/write speed on a share or a drive with Microsoft DiskSpd
;   * latency via ping
; and compares the results graphically with 10 Mbit/s, 100 Mbit/s, 1 Gbit/s, (2.5/5/7.5 Gbit/s,) 10 Gbit/s and 40 Gbit/s.
; It can also run an iperf3 server itself (hidden, output in the log, with Windows firewall check).
;
; This program is free software: you can redistribute it and/or modify it under the terms of the
; GNU General Public License version 3 or (at your option) any later version – with the additional
; term according to §7(b) regarding attribution (see LICENSE and NOTICE).

#include <GUIConstantsEx.au3>
#include <WindowsConstants.au3>
#include <StaticConstants.au3>
#include <EditConstants.au3>
#include <ButtonConstants.au3>
#include <ComboConstants.au3>
#include <ListViewConstants.au3>
#include <FontConstants.au3>
#include <StructureConstants.au3>
#include <WindowsNotifsConstants.au3>
#include <AutoItConstants.au3>
#include <FileConstants.au3>
#include <GuiComboBox.au3>
#include <GuiListView.au3>
#include <GuiEdit.au3>
#include <GDIPlus.au3>
#include <WinAPIHObj.au3>
#include <WinAPISysWin.au3>
#include <WinAPIGdi.au3>
#include <APIGdiConstants.au3>
#include <SendMessage.au3>
#include "include\CCNSC_Globals.au3"
#include "include\CCNSC_Util.au3"
#include "include\CCNSC_Settings.au3"
#include "include\CCNSC_Rating.au3"
#include "include\CCNSC_NetInfo.au3"
#include "include\CCNSC_IPerf.au3"
#include "include\CCNSC_DiskSpd.au3"
#include "include\CCNSC_Runner.au3"
#include "include\CCNSC_Chart.au3"
#include "include\CCNSC_History.au3"
#include "include\CCNSC_Report.au3"
#include "include\CCNSC_Lang.au3"
#include "include\CCNSC_Firewall.au3"

Opt("MustDeclareVars", 1)
Opt("GUICloseOnESC", 0)

; ---------------------------------------------------------------------------
; Layout
; ---------------------------------------------------------------------------
Global Const $GUI_W = 1060, $GUI_H = 730
Global Const $CHART_X = 410, $CHART_Y = 94, $CHART_W = 636, $CHART_H = 620
Global Const $COLOR_HEAD = 0x1F4E79
Global Const $COLOR_HINT = 0x6B7A89
; status text of the last finished measurement without the rating part (re-rated when the expectation changes)
Global $g_sStatusBase = "", $idLblExp
Global Const $g_sExpectedValues = "0|10|100|1000|2500|5000|7500|10000|40000"

; ---------------------------------------------------------------------------
; GUI controls
; ---------------------------------------------------------------------------
Global $g_hGui, $idTab, $idTabMeasure, $idTabSettings, $idTabHistory, $idTabLog, $idTabInfo
; Measurement page
Global $idCmbHost, $idCmbFamily, $g_sHostWatch = Chr(0), $idBtnHostCheck, $idChkIperf, $idInpPort, $idChkDisk, $idInpShare, $idBtnShare
Global $idInpUser, $idInpPass, $idChkPing, $idCmbProfile, $idCmbExpected, $idLblProfileInfo
Global $idBtnStart, $idBtnCancel, $idProgress, $idLblStatus, $idLblTime
Global $idBtnHtml, $idBtnPng, $idBtnCopy, $idBtnCsv, $idPicChart
; Settings page
Global $idInpIperfPath, $idBtnIperfBrowse, $idBtnIperfCheck, $idBtnIperfWeb
Global $idInpDskPath, $idBtnDskBrowse, $idBtnDskCheck, $idBtnDskWeb
Global $idSelectAll, $idCmbProto, $idCmbLang, $idBtnServer, $idBtnSave, $idBtnRevert, $idBtnDefaults, $idBtnDataDir
; History page
Global $idLvHist, $g_hLvHist, $idBtnHistShow, $idBtnHistRefresh, $idBtnHistOpen, $idBtnHistClear, $idLblHistCount
; Log page
Global $idEditLog, $idBtnLogClear, $idBtnLogSave, $idBtnLogOpen
; Info page
Global $idBtnInfoWeb, $idBtnInfoDocs, $idBtnInfoLicense, $idBtnInfoIperf, $idBtnInfoDiskSpd

; Control <-> setting: [control ID, key, type, values, min, max]
; Types: text, int, check, combomap (values "a|b|c" in the order of the items), combotext
Global $g_aBind[0][6]
; Controls that are disabled during a measurement
Global $g_aLockCtrls[0]

Global $g_aHist[0][$H_COUNT]
Global $g_bHistDblClick = False
Global $g_iServerPid = 0, $g_sSrvBuf = ""
Global $g_sVersion = ""
Global $g_sLastStatus = "", $g_sLastTime = "", $g_iLastPct = -1
Global $g_hUiTimer = 0, $g_hSrvTimer = 0
; Wait dialog
Global $g_hWaitDlg = 0, $g_idWaitText = 0, $g_idWaitProg = 0, $g_idWaitCancel = 0, $g_bWaitCancel = False
; Command line
Global $g_bCmdRun = False, $g_bCmdExit = False, $g_sCmdReport = "", $g_sCmdCsv = "", $g_sCmdPass = ""

_Main()

; ===========================================================================
Func _Main()
    $g_sVersion = _App_Version()
    _Cfg_Init()
    _Lang_Init(_Cfg("General.Language"))
    _ParseCmdLine()
    _GDIPlus_Startup()
    _Chart_Init()
    _Gui_Create()
    _Gui_CfgToControls()
    _Gui_EnableDeps()
    _Gui_UpdateProfileInfo()
    _Gui_RefreshChart()
    _Gui_HistRefresh()
    GUIRegisterMsg($WM_NOTIFY, "_WM_NOTIFY")
    ; Ctrl+A selects the whole text of the focused edit control (e.g. in the log)
    $idSelectAll = GUICtrlCreateDummy()
    Local $aAccel[1][2] = [["^a", $idSelectAll]]
    GUISetAccelerators($aAccel, $g_hGui)
    GUISetState(@SW_SHOW, $g_hGui)
    _Gui_RedrawExpected()
    _Log(_TF("log.app.start", $CCNSC_NAME & " " & $g_sVersion, $g_sDataDir & ($g_bPortable ? " (" & _T("log.portable") & ")" : "")) & " – " & _TF("log.language", _Lang_Meta("Name", _Lang_Code())))
    _Log("iperf3: " & _Tool_Display(_Tool_IPerf()) & "  |  DiskSpd: " & _Tool_Display(_Tool_DiskSpd()))
    If $g_bCmdRun Then _Measure_Start()

    $g_hUiTimer = TimerInit()
    $g_hSrvTimer = TimerInit()
    While 1
        Local $iMsg = GUIGetMsg()
        Switch $iMsg
            Case $GUI_EVENT_CLOSE
                _App_Exit()
            ; --- measurement ---
            Case $idBtnStart
                _Measure_Start()
            Case $idBtnCancel
                _Runner_Cancel()
                GUICtrlSetData($idLblStatus, _T("ui.status.cancelreq"))
            Case $idBtnHostCheck
                _Gui_HostCheck()
            Case $idBtnShare
                _Gui_BrowseShare()
            Case $idChkIperf, $idChkDisk, $idChkPing, $idCmbProfile
                _Gui_EnableDeps()
                _Gui_UpdateProfileInfo()
            Case $idCmbExpected
                _Gui_ExpectedChanged()
            Case $idBtnHtml
                _Export_Html()
            Case $idBtnPng
                _Export_Png()
            Case $idBtnCopy
                _Export_Copy()
            Case $idBtnCsv
                _Export_Csv()
            Case $idTab
                If GUICtrlRead($idTab) = 0 Then
                    _Gui_UpdateProfileInfo()
                    _Gui_RedrawExpected()
                EndIf
            ; --- settings ---
            Case $idBtnIperfBrowse
                _Gui_BrowseTool($idInpIperfPath, "iperf3.exe")
            Case $idBtnDskBrowse
                _Gui_BrowseTool($idInpDskPath, "diskspd.exe")
            Case $idBtnIperfCheck
                _Gui_ToolVersion(0)
            Case $idBtnDskCheck
                _Gui_ToolVersion(1)
            Case $idBtnIperfWeb, $idBtnInfoIperf
                ShellExecute($CCNSC_URL_IPERF)
            Case $idBtnDskWeb, $idBtnInfoDiskSpd
                ShellExecute($CCNSC_URL_DISKSPD)
            Case $idCmbProto
                _Gui_EnableDeps()
            Case $idBtnServer
                _Gui_ToggleServer()
            Case $idSelectAll
                _Gui_SelectAll()
            Case $idCmbLang
                _Gui_LanguageChanged()
            Case $idBtnSave
                _Gui_ControlsToCfg()
                If _Cfg_Save() Then MsgBox(64, $CCNSC_NAME, _T("ui.msg.saved") & @CRLF & $g_sIniFile, 0, $g_hGui)
            Case $idBtnRevert
                _Cfg_Load()
                _Gui_CfgToControls()
                _Gui_EnableDeps()
                _Gui_UpdateProfileInfo()
            Case $idBtnDefaults
                If MsgBox(36, $CCNSC_NAME, _T("ui.msg.reset"), 0, $g_hGui) = 6 Then
                    _Cfg_Reset()
                    _Gui_CfgToControls()
                    _Gui_EnableDeps()
                    _Gui_UpdateProfileInfo()
                    _Gui_RefreshChart()
                EndIf
            Case $idBtnDataDir
                ShellExecute($g_sDataDir)
            ; --- history ---
            Case $idBtnHistShow
                _Gui_HistShowSelected()
            Case $idBtnHistRefresh
                _Gui_HistRefresh()
            Case $idBtnHistOpen
                If FileExists(_History_File()) Then
                    ShellExecute(_History_File())
                Else
                    MsgBox(64, $CCNSC_NAME, _T("ui.msg.nohistory"), 0, $g_hGui)
                EndIf
            Case $idBtnHistClear
                _Gui_HistClear()
            ; --- log ---
            Case $idBtnLogClear
                _GUICtrlEdit_SetText($g_hLogEdit, "")
            Case $idBtnLogSave
                _Gui_LogSave()
            Case $idBtnLogOpen
                If FileExists($g_sDataDir & "\" & $CCNSC_NAME & ".log") Then
                    ShellExecute($g_sDataDir & "\" & $CCNSC_NAME & ".log")
                Else
                    MsgBox(64, $CCNSC_NAME, _T("ui.msg.nologfile"), 0, $g_hGui)
                EndIf
            ; --- info ---
            Case $idBtnInfoWeb
                ShellExecute($CCNSC_URL)
            Case $idBtnInfoDocs
                _Gui_OpenDoc(_T("ui.docfile"))
            Case $idBtnInfoLicense
                _Gui_OpenDoc("LICENSE")
        EndSwitch

        If $g_bHistDblClick Then
            $g_bHistDblClick = False
            _Gui_HistShowSelected()
        EndIf

        If _Runner_IsRunning() Then
            Local $iRes = _Runner_Tick()
            If _Runner_TakeAnnounced() Then
                ; new step: show the status at once, before the (possibly blocking) step begins
                _Gui_UpdateProgress()
                _Gui_PaintNow()
            EndIf
            If _Runner_TakeResultsChanged() Then _Gui_RefreshChart()
            If TimerDiff($g_hUiTimer) > 200 Or $iRes = 1 Then
                $g_hUiTimer = TimerInit()
                _Gui_UpdateProgress()
            EndIf
            If $iRes = 1 Then _OnRunFinished()
        EndIf

        If Not _Runner_IsRunning() And TimerDiff($g_hUiTimer) > 300 Then
            $g_hUiTimer = TimerInit()
            _Gui_HostWatch()
        EndIf

        If $g_iServerPid Then _Gui_ServerPoll()
        If $g_iServerPid And TimerDiff($g_hSrvTimer) > 1000 Then
            $g_hSrvTimer = TimerInit()
            If Not ProcessExists($g_iServerPid) Then
                _Gui_ServerPoll(True)
                $g_iServerPid = 0
                GUICtrlSetData($idBtnServer, _T("ui.server.start"))
                _Log(_T("log.server.ended"))
            EndIf
        EndIf
    WEnd
EndFunc   ;==>_Main

Func _App_Version()
    If @Compiled Then
        Local $s = FileGetVersion(@ScriptFullPath)
        If $s <> "" And $s <> "0.0.0.0" Then Return StringRegExpReplace($s, '\.0$', '')
    EndIf
    Return $CCNSC_VERSION_SRC
EndFunc   ;==>_App_Version

Func _App_Exit($iCode = 0)
    If _Runner_IsRunning() Then
        If Not $g_bCmdExit Then
            If MsgBox(36, $CCNSC_NAME, _T("ui.msg.exitrunning"), 0, $g_hGui) <> 6 Then Return
        EndIf
        _Runner_EmergencyCleanup()
    EndIf
    If $g_iServerPid And ProcessExists($g_iServerPid) Then ProcessClose($g_iServerPid)
    _Gui_ControlsToCfg()
    _Cfg_Save()
    Local $hOld = GUICtrlSendMsg($idPicChart, $STM_SETIMAGE, $IMAGE_BITMAP, 0)
    If $hOld Then _WinAPI_DeleteObject($hOld)
    GUIDelete($g_hGui)
    _GDIPlus_Shutdown()
    Exit $iCode
EndFunc   ;==>_App_Exit

Func _Tool_Display($sPath)
    If $sPath = "" Then Return _T("ui.notfound")
    Return $sPath
EndFunc   ;==>_Tool_Display

; ===========================================================================
; Builds the GUI
; ===========================================================================
Func _Gui_Create()
    $g_hGui = GUICreate($CCNSC_NAME & " " & $g_sVersion & " – " & _T("ui.wintitle"), $GUI_W, $GUI_H, -1, -1, BitOR($WS_CAPTION, $WS_SYSMENU, $WS_MINIMIZEBOX))
    GUISetFont(9, $FW_NORMAL, 0, "Segoe UI")
    If Not @Compiled And FileExists(@ScriptDir & "\resources\CCNetSpeedCheck.ico") Then GUISetIcon(@ScriptDir & "\resources\CCNetSpeedCheck.ico")

    ; header
    Local $id = GUICtrlCreateLabel("", 0, 0, $GUI_W, 58)
    GUICtrlSetBkColor($id, $COLOR_HEAD)
    GUICtrlSetState($id, $GUI_DISABLE)
    $id = GUICtrlCreateLabel($CCNSC_NAME, 18, 7, 400, 30)
    GUICtrlSetFont($id, 17, $FW_BOLD, 0, "Segoe UI")
    GUICtrlSetColor($id, 0xFFFFFF)
    GUICtrlSetBkColor($id, $GUI_BKCOLOR_TRANSPARENT)
    $id = GUICtrlCreateLabel(_T("ui.subtitle"), 20, 36, 620, 18)
    GUICtrlSetColor($id, 0xD6E4F0)
    GUICtrlSetBkColor($id, $GUI_BKCOLOR_TRANSPARENT)
    $id = GUICtrlCreateLabel(_TF("ui.info.version", $g_sVersion) & @CRLF & "CITRO Computer", $GUI_W - 130, 12, 112, 36, $SS_RIGHT)
    GUICtrlSetColor($id, 0xD6E4F0)
    GUICtrlSetBkColor($id, $GUI_BKCOLOR_TRANSPARENT)
    ; iperf3 server mode: in the header so that it is reachable from every page
    $idBtnServer = _UI_Button(_T("ui.server.start"), $GUI_W - 130 - 12 - 250, 14, 250, 30, _T("ui.server.tip"))

    $idTab = GUICtrlCreateTab(6, 64, $GUI_W - 12, $GUI_H - 70)
    _Gui_CreateMeasureTab()
    _Gui_CreateSettingsTab()
    _Gui_CreateHistoryTab()
    _Gui_CreateLogTab()
    _Gui_CreateInfoTab()
    GUICtrlCreateTabItem("")
    GUICtrlSetState($idTabMeasure, $GUI_SHOW)
EndFunc   ;==>_Gui_Create

Func _Gui_CreateMeasureTab()
    $idTabMeasure = GUICtrlCreateTabItem(" " & _T("ui.tab.measure") & " ")

    ; --- target ---
    GUICtrlCreateGroup(_T("ui.grp.target"), 16, 94, 384, 214)
    GUICtrlCreateLabel(_T("ui.lbl.host"), 28, 114, 300, 18)
    $idCmbHost = GUICtrlCreateCombo("", 28, 133, 270, 24, BitOR($CBS_DROPDOWN, $CBS_AUTOHSCROLL, $WS_VSCROLL))
    GUICtrlSetTip($idCmbHost, _T("ui.tip.host"))
    _Lock($idCmbHost)
    _Bind($idCmbHost, "General.LastHost", "combotext")
    $idBtnHostCheck = GUICtrlCreateButton(_T("ui.btn.check"), 304, 132, 84, 26)
    GUICtrlSetTip($idBtnHostCheck, _T("ui.tip.check"))
    _Lock($idBtnHostCheck)

    GUICtrlCreateLabel(_T("ui.lbl.addr"), 28, 167, 108, 18)
    $idCmbFamily = _UI_ComboMap(_T("ui.items.addr"), "auto|4|6|both", "General.AddrFamily", 140, 163, 248, _T("ui.tip.addr"))

    $idChkIperf = _UI_Check(_T("ui.chk.iperf"), "General.DoIperf", 28, 192, 238, _T("ui.tip.iperf"))
    GUICtrlCreateLabel(_T("ui.lbl.port"), 270, 195, 44, 18, $SS_RIGHT)
    $idInpPort = _UI_Int("IPerf.Port", 314, 191, 74, 1, 65535, _T("ui.tip.port"))

    $idChkDisk = _UI_Check(_T("ui.chk.disk"), "General.DoDisk", 28, 217, 360, _T("ui.tip.disk"))
    $idInpShare = GUICtrlCreateInput("", 28, 240, 326, 22)
    _GUICtrlEdit_SetCueBanner(GUICtrlGetHandle($idInpShare), _T("ui.cue.share"))
    GUICtrlSetTip($idInpShare, _T("ui.tip.share"))
    _Lock($idInpShare)
    _Bind($idInpShare, "General.LastShare", "text")
    $idBtnShare = GUICtrlCreateButton("…", 358, 239, 30, 24)
    GUICtrlSetTip($idBtnShare, _T("ui.tip.browse"))
    _Lock($idBtnShare)

    ; hints for user/password are shown as cue banners in the fields and in the tooltip
    GUICtrlCreateLabel(_T("ui.lbl.user"), 28, 275, 68, 18)
    $idInpUser = GUICtrlCreateInput("", 98, 272, 98, 22)
    _GUICtrlEdit_SetCueBanner(GUICtrlGetHandle($idInpUser), _T("ui.cue.optional"))
    GUICtrlSetTip($idInpUser, _T("ui.tip.user"))
    _Lock($idInpUser)
    _Bind($idInpUser, "General.LastUser", "text")
    GUICtrlCreateLabel(_T("ui.lbl.pass"), 202, 275, 80, 18)
    $idInpPass = GUICtrlCreateInput($g_sCmdPass, 282, 272, 106, 22, BitOR($ES_PASSWORD, $ES_AUTOHSCROLL))
    _GUICtrlEdit_SetCueBanner(GUICtrlGetHandle($idInpPass), _T("ui.cue.pass"))
    GUICtrlSetTip($idInpPass, _T("ui.tip.pass"))
    _Lock($idInpPass)

    ; --- scope ---
    GUICtrlCreateGroup(_T("ui.grp.scope"), 16, 314, 384, 152)
    GUICtrlCreateLabel(_T("ui.lbl.ping"), 28, 335, 110, 18)
    $idChkPing = _UI_ComboMap(_T("ui.items.yesno"), "1|0", "General.DoPing", 140, 331, 248, _T("ui.tip.ping"))
    GUICtrlCreateLabel(_T("ui.lbl.profile"), 28, 365, 110, 18)
    $idCmbProfile = _UI_ComboMap(_Gui_ProfileItems(), _ArrJoin($g_aProfileIds), "General.Profile", 140, 361, 248, _T("ui.tip.profile"))
    $idLblProfileInfo = GUICtrlCreateLabel("", 28, 394, 362, 66)
    GUICtrlSetColor($idLblProfileInfo, $COLOR_HINT)

    ; --- procedure ---
    GUICtrlCreateGroup(_T("ui.grp.run"), 16, 472, 384, 132)
    $idBtnStart = GUICtrlCreateButton(_T("ui.btn.start"), 28, 492, 236, 40)
    GUICtrlSetFont($idBtnStart, 11, $FW_BOLD)
    GUICtrlSetTip($idBtnStart, _T("ui.tip.start"))
    _Lock($idBtnStart)
    $idBtnCancel = GUICtrlCreateButton(_T("ui.btn.cancel"), 272, 492, 116, 40)
    GUICtrlSetState($idBtnCancel, $GUI_DISABLE)
    $idProgress = GUICtrlCreateProgress(28, 542, 360, 16)
    $idLblStatus = GUICtrlCreateLabel(_T("ui.status.ready"), 28, 562, 360, 18, $SS_LEFTNOWORDWRAP)
    $idLblTime = GUICtrlCreateLabel("", 28, 580, 360, 18)
    GUICtrlSetColor($idLblTime, $COLOR_HINT)

    ; --- Export ---
    GUICtrlCreateGroup(_T("ui.grp.export"), 16, 610, 384, 104)
    $idBtnHtml = GUICtrlCreateButton(_T("ui.btn.html"), 28, 630, 176, 32)
    GUICtrlSetTip($idBtnHtml, _T("ui.tip.html"))
    $idBtnPng = GUICtrlCreateButton(_T("ui.btn.png"), 212, 630, 176, 32)
    $idBtnCopy = GUICtrlCreateButton(_T("ui.btn.copy"), 28, 668, 176, 32)
    GUICtrlSetTip($idBtnCopy, _T("ui.tip.copy"))
    $idBtnCsv = GUICtrlCreateButton(_T("ui.btn.csv"), 212, 668, 176, 32)
    _Lock($idBtnHtml)
    _Lock($idBtnPng)
    _Lock($idBtnCopy)
    _Lock($idBtnCsv)
    GUICtrlCreateGroup("", -99, -99, 1, 1)

    ; --- chart ---
    $idPicChart = GUICtrlCreatePic("", $CHART_X, $CHART_Y, $CHART_W, $CHART_H)

    ; --- expectation: top right in the header card of the chart ---
    ; Not locked during a measurement: the expectation can be changed before, during and after a
    ; measurement (also for a run loaded from the history) – the rating is recalculated at once.
    ; The chart leaves this area free ($g_iChartCtrlW).
    Local $iCmbW = 170, $iCmbX = $CHART_X + $CHART_W - 22 - $iCmbW
    $idLblExp = GUICtrlCreateLabel(_T("ui.lbl.expected"), $iCmbX - 134, 116, 128, 18, $SS_RIGHT)
    GUICtrlSetBkColor($idLblExp, 0xFFFFFF)
    GUICtrlSetColor($idLblExp, 0x6B7A89)
    GUICtrlSetTip($idLblExp, _T("ui.tip.expected"))
    $idCmbExpected = GUICtrlCreateCombo("", $iCmbX, 112, $iCmbW, 24, BitOR($CBS_DROPDOWNLIST, $WS_VSCROLL))
    GUICtrlSetData($idCmbExpected, _Gui_ExpectedItems())
    GUICtrlSetTip($idCmbExpected, _T("ui.tip.expected"))
    _Bind($idCmbExpected, "General.ExpectedLink", "combomap", $g_sExpectedValues)
    ; on top of the chart picture (it is repainted over them in _Gui_RefreshChart)
    GUICtrlSetState($idLblExp, $GUI_ONTOP)
    GUICtrlSetState($idCmbExpected, $GUI_ONTOP)
EndFunc   ;==>_Gui_CreateMeasureTab

Func _Gui_CreateSettingsTab()
    $idTabSettings = GUICtrlCreateTabItem(" " & _T("ui.tab.settings") & " ")
    Local $id

    ; --- programs ---
    GUICtrlCreateGroup(_T("ui.grp.programs"), 16, 94, 1030, 92)
    GUICtrlCreateLabel("iperf3.exe:", 28, 119, 80, 18)
    $idInpIperfPath = GUICtrlCreateInput("", 110, 116, 600, 22)
    _GUICtrlEdit_SetCueBanner(GUICtrlGetHandle($idInpIperfPath), _T("ui.cue.iperfpath"))
    GUICtrlSetTip($idInpIperfPath, _T("ui.tip.iperfpath"))
    _Lock($idInpIperfPath)
    _Bind($idInpIperfPath, "Tools.IPerfPath", "text")
    $idBtnIperfBrowse = _UI_Button("…", 716, 115, 30, 24, _TF("ui.tip.choose", "iperf3.exe"))
    $idBtnIperfCheck = _UI_Button(_T("ui.btn.version"), 752, 115, 140, 24, _T("ui.tip.iperfversion"))
    $idBtnIperfWeb = _UI_Button(_T("ui.btn.download"), 898, 115, 136, 24, $CCNSC_URL_IPERF)
    GUICtrlCreateLabel("diskspd.exe:", 28, 151, 80, 18)
    $idInpDskPath = GUICtrlCreateInput("", 110, 148, 600, 22)
    _GUICtrlEdit_SetCueBanner(GUICtrlGetHandle($idInpDskPath), _T("ui.cue.diskpath"))
    GUICtrlSetTip($idInpDskPath, _T("ui.tip.diskpath"))
    _Lock($idInpDskPath)
    _Bind($idInpDskPath, "Tools.DiskSpdPath", "text")
    $idBtnDskBrowse = _UI_Button("…", 716, 147, 30, 24, _TF("ui.tip.choose", "diskspd.exe"))
    $idBtnDskCheck = _UI_Button(_T("ui.btn.version"), 752, 147, 140, 24, _T("ui.tip.diskversion"))
    $idBtnDskWeb = _UI_Button(_T("ui.btn.download"), 898, 147, 136, 24, $CCNSC_URL_DISKSPD)

    ; --- iperf3 ---
    GUICtrlCreateGroup(_T("ui.grp.iperf"), 16, 194, 508, 300)
    Local $iL = 28, $iC = 300, $iY = 216, $iS = 26
    _UI_RowInt(_T("ui.lbl.iperfdur"), "IPerf.Duration", $iL, $iC, $iY, 70, 1, 3600, _T("ui.tip.iperfdur"))
    $iY += $iS
    _UI_RowInt(_T("ui.lbl.omit"), "IPerf.Omit", $iL, $iC, $iY, 70, 0, 60, _T("ui.tip.omit"))
    $iY += $iS
    _UI_RowInt(_T("ui.lbl.streams"), "IPerf.Streams", $iL, $iC, $iY, 70, 1, 128, _T("ui.tip.streams"))
    $iY += $iS
    GUICtrlCreateLabel(_T("ui.lbl.directions"), $iL, $iY + 3, 260, 18)
    _UI_Check(_T("res.net.up.short"), "IPerf.Upload", $iC, $iY, 80, _T("ui.tip.up"))
    _UI_Check(_T("res.net.down.short"), "IPerf.Download", $iC + 90, $iY, 100, _T("ui.tip.down"))
    $iY += $iS
    GUICtrlCreateLabel(_T("ui.lbl.protocol"), $iL, $iY + 3, 260, 18)
    $idCmbProto = _UI_ComboMap("TCP|UDP", "TCP|UDP", "IPerf.Protocol", $iC, $iY, 70, _T("ui.tip.protocol"))
    GUICtrlCreateLabel(_T("ui.lbl.udp"), $iC + 80, $iY + 3, 68, 18)
    _UI_Int("IPerf.UdpBandwidth", $iC + 150, $iY, 62, 1, 400000, _T("ui.tip.udp"))
    $iY += $iS
    _UI_RowText(_T("ui.lbl.window"), "IPerf.Window", $iL, $iC, $iY, 70, _T("ui.tip.window"))
    $iY += $iS
    _UI_RowInt(_T("ui.lbl.ctimeout"), "IPerf.ConnectTimeout", $iL, $iC, $iY, 70, 0, 60000, _T("ui.tip.ctimeout"))
    $iY += $iS
    _UI_RowText(_T("ui.lbl.extra"), "IPerf.ExtraArgs", $iL, $iC, $iY, 212, _T("ui.tip.iperfextra"))
    $iY += $iS + 4
    Local $idHintSrv = GUICtrlCreateLabel(_T("ui.hint.server"), $iL, $iY, 480, 30)
    GUICtrlSetColor($idHintSrv, $COLOR_HINT)

    ; --- DiskSpd ---
    GUICtrlCreateGroup(_T("ui.grp.diskspd"), 532, 194, 514, 300)
    Local $iL2 = 544
    $iY = 216
    _UI_RowInt(_T("ui.lbl.filesize"), "DiskSpd.FileSizeMB", $iL2, 680, $iY, 70, 16, 4194304, _T("ui.tip.filesize"))
    _UI_RowInt(_T("ui.lbl.diskdur"), "DiskSpd.Duration", 790, 966, $iY, 70, 1, 3600, _T("ui.tip.diskdur"))
    $iY += $iS
    _UI_RowInt(_T("ui.lbl.warmup"), "DiskSpd.Warmup", $iL2, 680, $iY, 70, 0, 600, _T("ui.tip.warmup"))
    GUICtrlCreateLabel(_T("ui.lbl.cache"), 786, $iY + 3, 48, 18)
    _UI_ComboMap(_DiskSpd_CacheName(0) & "|" & _DiskSpd_CacheName(1) & "|" & _DiskSpd_CacheName(2), "0|1|2", "DiskSpd.CacheMode", 836, $iY, 200, _T("ui.tip.cache"))
    $iY += $iS + 4
    $id = GUICtrlCreateLabel(_T("ui.lbl.block"), 676, $iY, 78, 18, $SS_CENTER)
    GUICtrlSetColor($id, $COLOR_HINT)
    $id = GUICtrlCreateLabel(_T("ui.lbl.queue"), 756, $iY, 78, 18, $SS_CENTER)
    GUICtrlSetColor($id, $COLOR_HINT)
    $id = GUICtrlCreateLabel("Threads", 840, $iY, 70, 18, $SS_CENTER)
    GUICtrlSetColor($id, $COLOR_HINT)
    $iY += 18
    GUICtrlCreateLabel(_T("ui.lbl.seq"), $iL2, $iY + 3, 130, 18)
    _UI_Int("DiskSpd.SeqBlockKB", 680, $iY, 70, 1, 65536, _T("ui.tip.seqblock"))
    _UI_Int("DiskSpd.SeqQueue", 760, $iY, 70, 1, 256, _T("ui.tip.queue"))
    _UI_Int("DiskSpd.SeqThreads", 840, $iY, 70, 1, 64, "Threads (-t)")
    $iY += $iS
    GUICtrlCreateLabel(_T("ui.lbl.rnd"), $iL2, $iY + 3, 130, 18)
    _UI_Int("DiskSpd.RndBlockKB", 680, $iY, 70, 1, 65536, _T("ui.tip.rndblock"))
    _UI_Int("DiskSpd.RndQueue", 760, $iY, 70, 1, 256, _T("ui.tip.queue"))
    _UI_Int("DiskSpd.RndThreads", 840, $iY, 70, 1, 64, "Threads (-t)")
    $iY += $iS + 2
    GUICtrlCreateLabel(_T("ui.lbl.tests"), $iL2, $iY + 3, 40, 18)
    _UI_Check(_T("ui.chk.seqw"), "DiskSpd.SeqWrite", 590, $iY, 104, _T("ui.tip.seqw"))
    _UI_Check(_T("ui.chk.seqr"), "DiskSpd.SeqRead", 700, $iY, 86, _T("ui.tip.seqr"))
    _UI_Check(_T("ui.chk.rndw"), "DiskSpd.RndWrite", 792, $iY, 120, _T("ui.tip.rndw"))
    _UI_Check(_T("ui.chk.rndr"), "DiskSpd.RndRead", 918, $iY, 120, _T("ui.tip.rndr"))
    $iY += $iS
    _UI_Check(_T("ui.chk.random"), "DiskSpd.RandomData", $iL2, $iY, 490, _T("ui.tip.random"))
    $iY += 22
    _UI_Check(_T("ui.chk.delete"), "DiskSpd.DeleteFile", $iL2, $iY, 490, _T("ui.tip.delete"))
    $iY += 22
    _UI_Check(_T("ui.chk.map"), "DiskSpd.MapDrive", $iL2, $iY, 490, _T("ui.tip.map"))
    $iY += 26
    _UI_RowText(_T("ui.lbl.extra"), "DiskSpd.ExtraArgs", $iL2, 680, $iY, 354, _T("ui.tip.diskextra"))

    ; --- ping & general ---
    GUICtrlCreateGroup(_T("ui.grp.general"), 16, 500, 508, 190)
    $iY = 520
    _UI_RowInt(_T("ui.lbl.pingcount"), "Ping.Count", $iL, $iC, $iY, 70, 1, 1000, _T("ui.tip.custom"))
    $iY += $iS
    _UI_RowInt(_T("ui.lbl.pingtimeout"), "Ping.TimeoutMs", $iL, $iC, $iY, 70, 100, 10000, _T("ui.tip.pingtimeout"))
    $iY += $iS + 2
    _UI_Check(_T("ui.chk.autohist"), "General.AutoHistory", $iL, $iY, 480, _T("ui.tip.autohist"))
    $iY += 22
    _UI_Check(_T("ui.chk.openreport"), "General.OpenReport", $iL, $iY, 480, "")
    $iY += 22
    _UI_Check(_T("ui.chk.multigig"), "General.ShowMultiGig", $iL, $iY, 480, _T("ui.tip.multigig"))
    $iY += 22
    _UI_Check(_T("ui.chk.csvcomma"), "General.CsvDecimalComma", $iL, $iY, 480, _T("ui.tip.csvcomma"))
    $iY += 24
    GUICtrlCreateLabel(_T("ui.lbl.scale"), $iL, $iY + 3, 260, 18)
    _UI_ComboMap(_T("ui.items.scale"), "0|4|5", "General.ScaleMax", $iC, $iY, 212, _T("ui.tip.scale"))

    ; --- rating ---
    GUICtrlCreateGroup(_T("ui.grp.rating"), 532, 500, 514, 190)
    $iY = 520
    _UI_RowInt(_T("ui.lbl.rexc"), "Rating.Excellent", $iL2, 830, $iY, 60, 1, 200, "")
    $iY += $iS
    _UI_RowInt(_T("ui.lbl.rgood"), "Rating.Good", $iL2, 830, $iY, 60, 1, 200, "")
    $iY += $iS
    _UI_RowInt(_T("ui.lbl.rok"), "Rating.Ok", $iL2, 830, $iY, 60, 1, 200, "")
    $iY += $iS
    _UI_RowInt(_T("ui.lbl.eff"), "Rating.TcpEfficiency", $iL2, 830, $iY, 60, 50, 100, _T("ui.tip.eff"))
    $iY += $iS + 2
    $id = GUICtrlCreateLabel(_T("ui.hint.rating"), _
            $iL2, $iY, 490, 50)
    GUICtrlSetColor($id, $COLOR_HINT)
    GUICtrlCreateGroup("", -99, -99, 1, 1)

    ; --- buttons ---
    $idBtnSave = _UI_Button(_T("ui.btn.save"), 16, 694, 170, 26, _T("ui.tip.save"))
    $idBtnRevert = _UI_Button(_T("ui.btn.revert"), 192, 694, 170, 26, _T("ui.tip.revert"))
    $idBtnDefaults = _UI_Button(_T("ui.btn.defaults"), 368, 694, 130, 26, "")
    $idBtnDataDir = _UI_Button(_T("ui.btn.datadir"), 504, 694, 150, 26, _T("ui.tip.datadir"))
    ; language (takes effect after a restart)
    GUICtrlCreateLabel(_T("ui.lbl.language"), 670, 699, 160, 18, $SS_RIGHT)
    $idCmbLang = _UI_ComboMap(_Gui_LanguageItems(), _Gui_LanguageValues(), "General.Language", 836, 695, 210, _T("ui.tip.language"))
EndFunc   ;==>_Gui_CreateSettingsTab

Func _Gui_CreateHistoryTab()
    $idTabHistory = GUICtrlCreateTabItem(" " & _T("ui.tab.history") & " ")
    $idLvHist = GUICtrlCreateListView(_T("ui.hist.columns") & "|RunID", 16, 94, 1030, 590, _
            BitOR($LVS_REPORT, $LVS_SHOWSELALWAYS, $LVS_SINGLESEL))
    $g_hLvHist = GUICtrlGetHandle($idLvHist)
    _GUICtrlListView_SetExtendedListViewStyle($g_hLvHist, BitOR($LVS_EX_FULLROWSELECT, $LVS_EX_GRIDLINES, $LVS_EX_DOUBLEBUFFER))
    Local $aW[11] = [110, 120, 150, 150, 100, 70, 70, 70, 110, 300, 0]
    For $i = 0 To 10
        _GUICtrlListView_SetColumnWidth($g_hLvHist, $i, $aW[$i])
    Next
    _GUICtrlListView_JustifyColumn($g_hLvHist, 4, 1)
    _GUICtrlListView_JustifyColumn($g_hLvHist, 5, 1)
    _GUICtrlListView_JustifyColumn($g_hLvHist, 6, 1)
    _GUICtrlListView_JustifyColumn($g_hLvHist, 7, 1)
    $idBtnHistShow = _UI_Button(_T("ui.btn.histshow"), 16, 692, 150, 26, _T("ui.tip.histshow"))
    $idBtnHistRefresh = _UI_Button(_T("ui.btn.refresh"), 172, 692, 110, 26, "")
    $idBtnHistOpen = _UI_Button(_T("ui.btn.csvopen"), 288, 692, 110, 26, _T("ui.tip.csvopen"))
    $idBtnHistClear = _UI_Button(_T("ui.btn.histclear"), 404, 692, 130, 26, "")
    _Lock($idBtnHistShow)
    _Lock($idBtnHistClear)
    $idLblHistCount = GUICtrlCreateLabel("", 546, 697, 500, 18, $SS_RIGHT)
    GUICtrlSetColor($idLblHistCount, $COLOR_HINT)
EndFunc   ;==>_Gui_CreateHistoryTab

Func _Gui_CreateLogTab()
    $idTabLog = GUICtrlCreateTabItem(" " & _T("ui.tab.log") & " ")
    $idEditLog = GUICtrlCreateEdit("", 16, 94, 1030, 590, BitOR($ES_READONLY, $ES_AUTOVSCROLL, $WS_VSCROLL, $WS_HSCROLL))
    GUICtrlSetFont($idEditLog, 9, $FW_NORMAL, 0, "Consolas")
    GUICtrlSetBkColor($idEditLog, 0xFFFFFF)
    $g_hLogEdit = GUICtrlGetHandle($idEditLog)
    _GUICtrlEdit_SetLimitText($g_hLogEdit, 4000000)
    $idBtnLogClear = _UI_Button(_T("ui.btn.clear"), 16, 692, 100, 26, "")
    $idBtnLogSave = _UI_Button(_T("ui.btn.savelog"), 122, 692, 110, 26, _T("ui.tip.savelog"))
    $idBtnLogOpen = _UI_Button(_T("ui.btn.openlog"), 238, 692, 150, 26, "")
    _UI_Check(_T("ui.chk.lograw"), "General.LogRaw", 410, 695, 360, _T("ui.tip.lograw"))
    _UI_Check(_T("ui.chk.logfile"), "General.LogToFile", 780, 695, 260, _T("ui.tip.logfile"))
EndFunc   ;==>_Gui_CreateLogTab

Func _Gui_CreateInfoTab()
    $idTabInfo = GUICtrlCreateTabItem(" " & _T("ui.tab.info") & " ")
    Local $id = GUICtrlCreateLabel($CCNSC_NAME, 40, 110, 600, 34)
    GUICtrlSetFont($id, 18, $FW_BOLD)
    GUICtrlSetColor($id, $COLOR_HEAD)
    $id = GUICtrlCreateLabel(_TF("ui.info.version", $g_sVersion) & "  ·  © " & @YEAR & " Markus Debus, CITRO Computer", 42, 146, 600, 20)
    GUICtrlSetColor($id, $COLOR_HINT)
    Local $sTxt = _T("ui.info.text")
    GUICtrlCreateLabel($sTxt, 42, 182, 980, 380)
    $idBtnInfoWeb = _UI_Button(_T("ui.btn.web"), 42, 590, 180, 30, $CCNSC_URL)
    $idBtnInfoDocs = _UI_Button(_T("ui.btn.manual"), 230, 590, 160, 30, _T("ui.docfile"))
    $idBtnInfoLicense = _UI_Button(_T("ui.btn.license"), 398, 590, 160, 30, "")
    $idBtnInfoIperf = _UI_Button(_TF("ui.btn.dl", "iperf3"), 566, 590, 170, 30, $CCNSC_URL_IPERF)
    $idBtnInfoDiskSpd = _UI_Button(_TF("ui.btn.dl", "DiskSpd"), 744, 590, 170, 30, $CCNSC_URL_DISKSPD)
    $id = GUICtrlCreateLabel(_TF("ui.info.datadir", $g_sDataDir), 42, 640, 980, 18)
    GUICtrlSetColor($id, $COLOR_HINT)
EndFunc   ;==>_Gui_CreateInfoTab

; ---------------------------------------------------------------------------
; Building blocks
; ---------------------------------------------------------------------------
Func _Bind($id, $sKey, $sType, $sValues = "", $iMin = 0, $iMax = 0)
    Local $n = UBound($g_aBind)
    ReDim $g_aBind[$n + 1][6]
    $g_aBind[$n][0] = $id
    $g_aBind[$n][1] = $sKey
    $g_aBind[$n][2] = $sType
    $g_aBind[$n][3] = $sValues
    $g_aBind[$n][4] = $iMin
    $g_aBind[$n][5] = $iMax
EndFunc   ;==>_Bind

Func _Lock($id)
    ReDim $g_aLockCtrls[UBound($g_aLockCtrls) + 1]
    $g_aLockCtrls[UBound($g_aLockCtrls) - 1] = $id
EndFunc   ;==>_Lock

Func _UI_Button($sText, $x, $y, $w, $h, $sTip)
    Local $id = GUICtrlCreateButton($sText, $x, $y, $w, $h)
    If $sTip <> "" Then GUICtrlSetTip($id, $sTip)
    Return $id
EndFunc   ;==>_UI_Button

Func _UI_Check($sText, $sKey, $x, $y, $w, $sTip)
    Local $id = GUICtrlCreateCheckbox($sText, $x, $y, $w, 20)
    If $sTip <> "" Then GUICtrlSetTip($id, $sTip)
    _Bind($id, $sKey, "check")
    _Lock($id)
    Return $id
EndFunc   ;==>_UI_Check

Func _UI_Int($sKey, $x, $y, $w, $iMin, $iMax, $sTip)
    Local $id = GUICtrlCreateInput("", $x, $y, $w, 22, BitOR($ES_NUMBER, $ES_RIGHT))
    If $sTip <> "" Then GUICtrlSetTip($id, $sTip & @CRLF & _TF("ui.tip.range", $iMin, $iMax))
    _Bind($id, $sKey, "int", "", $iMin, $iMax)
    _Lock($id)
    Return $id
EndFunc   ;==>_UI_Int

Func _UI_RowInt($sLabel, $sKey, $xLabel, $xInput, $y, $w, $iMin, $iMax, $sTip)
    GUICtrlCreateLabel($sLabel, $xLabel, $y + 3, $xInput - $xLabel - 6, 18)
    Return _UI_Int($sKey, $xInput, $y, $w, $iMin, $iMax, $sTip)
EndFunc   ;==>_UI_RowInt

Func _UI_RowText($sLabel, $sKey, $xLabel, $xInput, $y, $w, $sTip)
    GUICtrlCreateLabel($sLabel, $xLabel, $y + 3, $xInput - $xLabel - 6, 18)
    Local $id = GUICtrlCreateInput("", $xInput, $y, $w, 22)
    If $sTip <> "" Then GUICtrlSetTip($id, $sTip)
    _Bind($id, $sKey, "text")
    _Lock($id)
    Return $id
EndFunc   ;==>_UI_RowText

Func _UI_ComboMap($sItems, $sValues, $sKey, $x, $y, $w, $sTip)
    Local $id = GUICtrlCreateCombo("", $x, $y, $w, 24, BitOR($CBS_DROPDOWNLIST, $WS_VSCROLL))
    GUICtrlSetData($id, $sItems)
    If $sTip <> "" Then GUICtrlSetTip($id, $sTip)
    _Bind($id, $sKey, "combomap", $sValues)
    _Lock($id)
    Return $id
EndFunc   ;==>_UI_ComboMap

Func _Gui_ProfileItems()
    Local $s = ""
    For $i = 0 To UBound($g_aProfileIds) - 1
        If $i > 0 Then $s &= "|"
        $s &= _Profile_Name($g_aProfileIds[$i])
    Next
    Return $s
EndFunc   ;==>_Gui_ProfileItems

Func _Gui_ExpectedItems()
    Local $aV[8] = [10, 100, 1000, 2500, 5000, 7500, 10000, 40000]
    Local $s = _T("ui.exp.auto")
    For $i = 0 To UBound($aV) - 1
        $s &= "|" & _FmtRate($aV[$i])
    Next
    Return $s
EndFunc   ;==>_Gui_ExpectedItems

; Language selection: "Automatic" + all available languages (embedded and lang\*.lng)
; Ctrl+A: selects the whole text of the focused edit control (log, input fields, combo boxes)
Func _Gui_SelectAll()
    Local $hFocus = _WinAPI_GetFocus()
    If $hFocus = 0 Then Return
    If StringLower(_WinAPI_GetClassName($hFocus)) <> "edit" Then Return
    _SendMessage($hFocus, 0xB1, 0, -1) ; EM_SETSEL
EndFunc   ;==>_Gui_SelectAll

Func _Gui_LanguageItems()
    Local $aL = _Lang_List()
    Local $s = _T("ui.lang.auto")
    For $i = 0 To UBound($aL) - 1
        $s &= "|" & $aL[$i][1]
    Next
    Return $s
EndFunc   ;==>_Gui_LanguageItems

Func _Gui_LanguageValues()
    Local $aL = _Lang_List()
    Local $s = "auto"
    For $i = 0 To UBound($aL) - 1
        $s &= "|" & $aL[$i][0]
    Next
    Return $s
EndFunc   ;==>_Gui_LanguageValues

; Language changed: save and offer a restart
Func _Gui_LanguageChanged()
    Local $sOld = _Cfg("General.Language")
    _Gui_ControlsToCfg()
    If _Cfg("General.Language") = $sOld Then Return
    _Cfg_Save()
    If MsgBox(36, $CCNSC_NAME, _T("ui.msg.restart"), 0, $g_hGui) <> 6 Then Return
    If @Compiled Then
        Run('"' & @ScriptFullPath & '"', @ScriptDir)
    Else
        Run('"' & @AutoItExe & '" "' & @ScriptFullPath & '"', @ScriptDir)
    EndIf
    _App_Exit(0)
EndFunc   ;==>_Gui_LanguageChanged

Func _ArrPush(ByRef $a, $v)
    ReDim $a[UBound($a) + 1]
    $a[UBound($a) - 1] = $v
EndFunc   ;==>_ArrPush

Func _ArrJoin(Const ByRef $a, $sSep = "|")
    Local $s = ""
    For $i = 0 To UBound($a) - 1
        If $i > 0 Then $s &= $sSep
        $s &= $a[$i]
    Next
    Return $s
EndFunc   ;==>_ArrJoin

; ---------------------------------------------------------------------------
; Settings <-> controls
; ---------------------------------------------------------------------------
Func _Gui_CfgToControls()
    For $i = 0 To UBound($g_aBind) - 1
        Local $id = $g_aBind[$i][0], $sVal = _Cfg($g_aBind[$i][1])
        Switch $g_aBind[$i][2]
            Case "text", "int"
                GUICtrlSetData($id, $sVal)
            Case "check"
                If Int($sVal) <> 0 Then
                    GUICtrlSetState($id, $GUI_CHECKED)
                Else
                    GUICtrlSetState($id, $GUI_UNCHECKED)
                EndIf
            Case "combomap"
                Local $aV = StringSplit($g_aBind[$i][3], "|", 2)
                Local $iSel = 0
                For $k = 0 To UBound($aV) - 1
                    If $aV[$k] = $sVal Then $iSel = $k
                Next
                _GUICtrlComboBox_SetCurSel(GUICtrlGetHandle($id), $iSel)
            Case "combotext"
                If $id = $idCmbHost Then
                    GUICtrlSetData($id, "|" & _Cfg("General.RecentHosts"), "")
                    _GUICtrlComboBox_SetEditText(GUICtrlGetHandle($id), $sVal)
                Else
                    GUICtrlSetData($id, $sVal)
                EndIf
        EndSwitch
    Next
EndFunc   ;==>_Gui_CfgToControls

Func _Gui_ControlsToCfg()
    For $i = 0 To UBound($g_aBind) - 1
        Local $id = $g_aBind[$i][0], $sKey = $g_aBind[$i][1]
        Switch $g_aBind[$i][2]
            Case "text", "combotext"
                _CfgSet($sKey, StringStripWS(GUICtrlRead($id), 3))
            Case "int"
                Local $sRaw = StringStripWS(GUICtrlRead($id), 8)
                Local $iVal = Int(_NumParse($sRaw))
                If $sRaw = "" Then $iVal = Int(_CfgDefault($sKey))
                $iVal = _Clamp($iVal, $g_aBind[$i][4], $g_aBind[$i][5])
                If String($iVal) <> $sRaw Then GUICtrlSetData($id, $iVal)
                _CfgSet($sKey, $iVal)
            Case "check"
                _CfgSet($sKey, BitAND(GUICtrlRead($id), $GUI_CHECKED) = $GUI_CHECKED ? 1 : 0)
            Case "combomap"
                Local $aV = StringSplit($g_aBind[$i][3], "|", 2)
                Local $iSel = _GUICtrlComboBox_GetCurSel(GUICtrlGetHandle($id))
                If $iSel >= 0 And $iSel < UBound($aV) Then _CfgSet($sKey, $aV[$iSel])
        EndSwitch
    Next
    ; bring the rating thresholds into a sensible order
    If _CfgNum("Rating.Good") > _CfgNum("Rating.Excellent") Then _CfgSet("Rating.Good", _CfgNum("Rating.Excellent"))
    If _CfgNum("Rating.Ok") > _CfgNum("Rating.Good") Then _CfgSet("Rating.Ok", _CfgNum("Rating.Good"))
    _Cfg_ApplyLogFile()
EndFunc   ;==>_Gui_ControlsToCfg

; Enables/disables dependent controls
Func _Gui_EnableDeps()
    If _Runner_IsRunning() Then Return
    Local $bDisk = BitAND(GUICtrlRead($idChkDisk), $GUI_CHECKED) = $GUI_CHECKED
    Local $bIperf = BitAND(GUICtrlRead($idChkIperf), $GUI_CHECKED) = $GUI_CHECKED
    Local $iD = $GUI_DISABLE, $iI = $GUI_DISABLE
    If $bDisk Then $iD = $GUI_ENABLE
    If $bIperf Then $iI = $GUI_ENABLE
    GUICtrlSetState($idInpShare, $iD)
    GUICtrlSetState($idBtnShare, $iD)
    GUICtrlSetState($idInpUser, $iD)
    GUICtrlSetState($idInpPass, $iD)
    GUICtrlSetState($idInpPort, $iI)
    ; the address family can only be selected for host names (it is fixed for an IP address)
    Local $iKind = _Net_TargetKind(GUICtrlRead($idCmbHost))
    GUICtrlSetState($idCmbFamily, ($iKind = 4 Or $iKind = 6) ? $GUI_DISABLE : $GUI_ENABLE)
EndFunc   ;==>_Gui_EnableDeps

; Executes pending paint operations at once (e.g. before a short blocking operation).
; Without RDW_INVALIDATE only the areas that have changed anyway are painted
; (e.g. the disabled button, the status line) – no flicker of the rest of the window.
Func _Gui_PaintNow()
    _WinAPI_RedrawWindow($g_hGui, 0, 0, BitOR($RDW_ALLCHILDREN, $RDW_UPDATENOW))
EndFunc   ;==>_Gui_PaintNow

; Watches changes of the target (enable/disable address family, estimated duration)
Func _Gui_HostWatch()
    Local $sHost = GUICtrlRead($idCmbHost)
    If $sHost == $g_sHostWatch Then Return
    $g_sHostWatch = $sHost
    _Gui_EnableDeps()
    _Gui_UpdateProfileInfo()
EndFunc   ;==>_Gui_HostWatch

; Number of passes (address families) for the current selection
Func _Gui_PassCount()
    If _Cfg("General.AddrFamily") <> "both" Then Return 1
    If _Net_TargetKind(GUICtrlRead($idCmbHost)) <> 0 Then Return 1
    Return 2
EndFunc   ;==>_Gui_PassCount

; Normalises target and share. "\\server\share" in the share field is split into target + share.
; Returns "" or an error message; $sHost/$sShare are adjusted
Func _Gui_NormalizeTarget(ByRef $sHost, ByRef $sShare)
    $sHost = _Net_CleanTarget($sHost)
    $sShare = StringStripWS($sShare, 3)
    If _Net_IsLocalPath($sShare) Then Return ""
    Local $sSrv = ""
    Local $sRel = _Net_ShareRel($sShare, $sSrv)
    If $sSrv <> "" Then
        If $sHost = "" Then
            $sHost = _Net_CleanTarget($sSrv)
        ElseIf $sSrv <> $sHost And $sSrv <> _Net_UncHost($sHost) Then
            Return _TF("ui.err.othershare", "\\" & $sSrv, $sHost)
        EndIf
    EndIf
    $sShare = $sRel
    Return ""
EndFunc   ;==>_Gui_NormalizeTarget

Func _Gui_SetRunning($bRun)
    Local $iState = $GUI_ENABLE
    If $bRun Then $iState = $GUI_DISABLE
    For $i = 0 To UBound($g_aLockCtrls) - 1
        GUICtrlSetState($g_aLockCtrls[$i], $iState)
    Next
    GUICtrlSetState($idBtnServer, $iState)
    GUICtrlSetState($idBtnSave, $iState)
    GUICtrlSetState($idBtnRevert, $iState)
    GUICtrlSetState($idBtnDefaults, $iState)
    If $bRun Then
        GUICtrlSetState($idBtnCancel, $GUI_ENABLE)
    Else
        GUICtrlSetState($idBtnCancel, $GUI_DISABLE)
        _Gui_EnableDeps()
    EndIf
EndFunc   ;==>_Gui_SetRunning

Func _Gui_UpdateProfileInfo()
    _Gui_ControlsToCfg()
    Local $bPing = _CfgBool("General.DoPing"), $bIperf = _CfgBool("General.DoIperf"), $bDisk = _CfgBool("General.DoDisk")
    Local $s = ""
    If $bIperf Then
        Local $n = 0
        If _CfgBool("IPerf.Upload") Then $n += 1
        If _CfgBool("IPerf.Download") Then $n += 1
        $s &= _TF("ui.pinfo.iperf", $n, _CfgEffInt("IPerf.Duration"))
    EndIf
    If $bDisk Then
        Local $m = 0
        For $t = 0 To 3
            If _CfgBool($g_aDiskTestKey[$t]) Then $m += 1
        Next
        If $s <> "" Then $s &= "  ·  "
        $s &= _TF("ui.pinfo.disk", $m, _CfgEffInt("DiskSpd.Duration"), _FmtSize(_CfgEffInt("DiskSpd.FileSizeMB")))
    EndIf
    If $bPing Then
        If $s <> "" Then $s &= "  ·  "
        $s &= _TF("ui.pinfo.ping", _CfgEffInt("Ping.Count"))
    EndIf
    If $s = "" Then
        $s = _T("ui.pinfo.none")
    Else
        $s &= @CRLF & _TF("ui.pinfo.duration", _FmtDuration(_Runner_Estimate($bPing, $bIperf, $bDisk, _Gui_PassCount())))
        If $bDisk Then $s &= " " & _T("ui.pinfo.withfile")
    EndIf
    GUICtrlSetData($idLblProfileInfo, $s)
EndFunc   ;==>_Gui_UpdateProfileInfo

Func _FmtSize($iMB)
    If $iMB >= 1024 Then Return _FmtNum($iMB / 1024, ($iMB / 1024 = Int($iMB / 1024)) ? 0 : 1) & " GB"
    Return $iMB & " MB"
EndFunc   ;==>_FmtSize

Func _Gui_UpdateProgress()
    Local $iPct = Int(_Runner_Progress())
    If $iPct <> $g_iLastPct Then
        GUICtrlSetData($idProgress, $iPct)
        $g_iLastPct = $iPct
    EndIf
    Local $sStatus = _Runner_Status()
    If $sStatus <> $g_sLastStatus Then
        GUICtrlSetData($idLblStatus, $sStatus)
        $g_sLastStatus = $sStatus
    EndIf
    Local $sTime = _TF("ui.time.elapsed", _FmtDuration(_Runner_Elapsed()))
    If _Runner_IsRunning() Then $sTime &= "  ·  " & _TF("ui.time.remaining", _FmtDuration(Ceiling(_Runner_Remaining())))
    If $sTime <> $g_sLastTime Then
        GUICtrlSetData($idLblTime, $sTime)
        $g_sLastTime = $sTime
    EndIf
EndFunc   ;==>_Gui_UpdateProgress

; Expectation changed (before, during or after a measurement): store it and re-rate the
; current results – including a measurement loaded from the history
; Status line after a measurement: "<status>  Best value: <rate> – <rating>"
Func _Gui_ShowBestStatus()
    Local $iHead = _Rate_HeadlineIndex()
    Local $sStatus = $g_sStatusBase
    If $iHead >= 0 Then $sStatus &= "  " & _TF("ui.status.best", _FmtRate($g_aResults[$iHead][$R_MBIT]), _RateName(_Rate_ForResult($iHead)))
    GUICtrlSetData($idLblStatus, $sStatus)
    $g_sLastStatus = $sStatus
EndFunc   ;==>_Gui_ShowBestStatus

Func _Gui_ExpectedChanged()
    Local $aV = StringSplit($g_sExpectedValues, "|", 2)
    Local $iSel = _GUICtrlComboBox_GetCurSel(GUICtrlGetHandle($idCmbExpected))
    If $iSel < 0 Or $iSel >= UBound($aV) Then Return
    _CfgSet("General.ExpectedLink", $aV[$iSel])
    _Rate_ComputeExpected()
    _Gui_RefreshChart()
    If Not _Runner_IsRunning() And $g_sStatusBase <> "" Then _Gui_ShowBestStatus()
    Local $sExp = _Rate_ExpSrcText()
    If _Rate_Expected() > 0 Then $sExp = _FmtRate(_Rate_Expected()) & " (" & $sExp & ")"
    _Log(_TF("log.expected.changed", $sExp))
EndFunc   ;==>_Gui_ExpectedChanged

Func _Gui_RefreshChart()
    ; keep the area of the expectation selection free (only in the window, not in exports)
    $g_iChartCtrlW = 300
    Local $hBmp = _Chart_Render($CHART_W, $CHART_H)
    $g_iChartCtrlW = 0
    Local $hHBmp = _GDIPlus_BitmapCreateHBITMAPFromBitmap($hBmp)
    _GDIPlus_BitmapDispose($hBmp)
    _WinAPI_DeleteObject(GUICtrlSendMsg($idPicChart, $STM_SETIMAGE, $IMAGE_BITMAP, $hHBmp))
    Local $hCur = GUICtrlSendMsg($idPicChart, $STM_GETIMAGE, $IMAGE_BITMAP, 0)
    If $hCur <> $hHBmp Then _WinAPI_DeleteObject($hHBmp)
    _Gui_RedrawExpected()
EndFunc   ;==>_Gui_RefreshChart

; The chart picture may have been painted over the expectation controls lying on it – repaint them
Func _Gui_RedrawExpected()
    _WinAPI_RedrawWindow(GUICtrlGetHandle($idLblExp), 0, 0, BitOR($RDW_INVALIDATE, $RDW_UPDATENOW))
    _WinAPI_RedrawWindow(GUICtrlGetHandle($idCmbExpected), 0, 0, BitOR($RDW_INVALIDATE, $RDW_UPDATENOW, $RDW_FRAME))
EndFunc   ;==>_Gui_RedrawExpected

Func _Gui_AddRecentHost($sHost)
    If $sHost = "" Then Return
    Local $aOld = StringSplit(_Cfg("General.RecentHosts"), "|", 2)
    Local $s = $sHost, $n = 1
    For $i = 0 To UBound($aOld) - 1
        If $aOld[$i] = "" Or $aOld[$i] = $sHost Then ContinueLoop
        $s &= "|" & $aOld[$i]
        $n += 1
        If $n >= 15 Then ExitLoop
    Next
    _CfgSet("General.RecentHosts", $s)
    GUICtrlSetData($idCmbHost, "|" & $s, "")
    _GUICtrlComboBox_SetEditText(GUICtrlGetHandle($idCmbHost), $sHost)
EndFunc   ;==>_Gui_AddRecentHost

; ===========================================================================
; Measurement
; ===========================================================================
; Disables the start button at once and gives feedback – the preparation (checks, locating the
; programs) can take a moment; on cancel/error the initial state is restored
Func _Measure_Start()
    If _Runner_IsRunning() Then Return
    GUICtrlSetState($idBtnStart, $GUI_DISABLE)
    GUICtrlSetData($idLblStatus, _T("ui.status.preparing"))
    GUISetCursor(15, 1, $g_hGui)
    ; paint at once – otherwise WM_PAINT would only arrive when the message queue is empty
    _Gui_PaintNow()
    _Measure_StartInner()
    GUISetCursor(2, 0, $g_hGui)
    If Not _Runner_IsRunning() Then
        GUICtrlSetState($idBtnStart, $GUI_ENABLE)
        GUICtrlSetData($idLblStatus, _T("ui.status.ready"))
    EndIf
EndFunc   ;==>_Measure_Start

Func _Measure_StartInner()
    $g_sStatusBase = ""
    _Gui_ControlsToCfg()
    Local $sHost = GUICtrlRead($idCmbHost)
    Local $sShare = GUICtrlRead($idInpShare)
    Local $bPing = _CfgBool("General.DoPing"), $bIperf = _CfgBool("General.DoIperf"), $bDisk = _CfgBool("General.DoDisk")

    If Not ($bPing Or $bIperf Or $bDisk) Then Return _Measure_Error(_T("ui.err.noselection"))
    Local $sNormErr = _Gui_NormalizeTarget($sHost, $sShare)
    If $sNormErr <> "" Then Return _Measure_Error($sNormErr)
    GUICtrlSetData($idCmbHost, $sHost)
    GUICtrlSetData($idInpShare, $sShare)
    _Gui_ControlsToCfg()
    If $bDisk And $sShare = "" Then Return _Measure_Error(_T("ui.err.noshare"))
    If $sHost = "" And ($bPing Or $bIperf Or ($bDisk And Not _Net_IsLocalPath($sShare))) Then Return _Measure_Error(_T("ui.err.nohost"))
    If $bIperf And Not (_CfgBool("IPerf.Upload") Or _CfgBool("IPerf.Download")) Then Return _Measure_Error(_T("ui.err.nodirection"))
    If $bIperf And _Tool_IPerf() = "" Then
        If $g_bCmdExit Then
            _Log(_T("ui.log.noiperf"), 1)
            $bIperf = False
        ElseIf MsgBox(52, $CCNSC_NAME, _T("ui.msg.noiperf"), 0, $g_hGui) = 6 Then
            $bIperf = False
        Else
            GUICtrlSetState($idTabSettings, $GUI_SHOW)
            Return
        EndIf
    EndIf
    If $bDisk And _Tool_DiskSpd() = "" Then
        If $g_bCmdExit Then
            _Log(_T("ui.log.nodiskspd"), 1)
            $bDisk = False
        ElseIf MsgBox(52, $CCNSC_NAME, _T("ui.msg.nodiskspd"), 0, $g_hGui) = 6 Then
            $bDisk = False
        Else
            GUICtrlSetState($idTabSettings, $GUI_SHOW)
            Return
        EndIf
    EndIf
    If Not ($bPing Or $bIperf Or $bDisk) Then Return _Measure_Error(_T("ui.err.nothingleft"))

    Local $mJob[]
    $mJob["Host"] = $sHost
    $mJob["Family"] = _Cfg("General.AddrFamily")
    $mJob["Share"] = $sShare
    $mJob["User"] = StringStripWS(GUICtrlRead($idInpUser), 3)
    $mJob["Pass"] = GUICtrlRead($idInpPass)
    $mJob["DoPing"] = $bPing
    $mJob["DoIperf"] = $bIperf
    $mJob["DoDisk"] = $bDisk
    If Not _Runner_Start($mJob) Then
        If @error = 3 Then Return _Measure_Error(_TF("ui.err.nofamily", $sHost, "IPv" & @extended))
        Return _Measure_Error(_T("ui.err.nosteps"))
    EndIf

    _Gui_AddRecentHost($sHost)
    $g_sLastStatus = ""
    $g_sLastTime = ""
    $g_iLastPct = -1
    GUICtrlSetData($idProgress, 0)
    _Gui_SetRunning(True)
    _Gui_PaintNow()
    GUICtrlSetState($idTabMeasure, $GUI_SHOW)
    _Gui_RefreshChart()
    _Gui_UpdateProgress()
EndFunc   ;==>_Measure_StartInner

Func _Measure_Error($sMsg)
    _Log($sMsg, 1)
    If $g_bCmdExit Then
        _App_Exit(3)
    Else
        MsgBox(48, $CCNSC_NAME, $sMsg, 0, $g_hGui)
    EndIf
    Return False
EndFunc   ;==>_Measure_Error

Func _OnRunFinished()
    _Gui_SetRunning(False)
    GUICtrlSetData($idProgress, 100)
    _Gui_UpdateProgress()
    _Gui_RefreshChart()
    If _CfgBool("General.AutoHistory") And UBound($g_aResults) > 0 Then
        _Hist_Append()
        _Gui_HistRefresh()
    EndIf
    Local $iFail = 0
    For $i = 0 To UBound($g_aResults) - 1
        If _Res_IsError($i) Then $iFail += 1
    Next
    $g_sStatusBase = _Runner_Status()
    _Gui_ShowBestStatus()

    ; command line mode
    If $g_sCmdReport <> "" Then
        If _Report_SaveHtml(_ExpandPath($g_sCmdReport), $g_sVersion) Then
            _Log(_TF("log.report.saved", _ExpandPath($g_sCmdReport)))
        Else
            _Log(_TF("log.report.failed", _ExpandPath($g_sCmdReport)), 2)
        EndIf
    EndIf
    If $g_sCmdCsv <> "" Then _Hist_WriteCsv(_ExpandPath($g_sCmdCsv), True)
    If $g_bCmdExit Then
        Local $iCode = 0
        If $iFail > 0 Then $iCode = 1
        If _RunGet("Status") = "canceled" Then $iCode = 2
        _App_Exit($iCode)
    EndIf
    If Not WinActive($g_hGui) Then WinFlash($g_hGui, "", 3, 400)
EndFunc   ;==>_OnRunFinished

; ===========================================================================
; Check / selection dialogs
; ===========================================================================
Func _Gui_HostCheck()
    _Gui_ControlsToCfg()
    Local $sHost = GUICtrlRead($idCmbHost)
    Local $sShare = GUICtrlRead($idInpShare)
    Local $sNormErr = _Gui_NormalizeTarget($sHost, $sShare)
    If $sNormErr <> "" Then
        MsgBox(48, $CCNSC_NAME, $sNormErr, 0, $g_hGui)
        Return
    EndIf
    If $sHost = "" Then
        MsgBox(48, $CCNSC_NAME, _T("ui.err.nohostcheck"), 0, $g_hGui)
        Return
    EndIf
    GUICtrlSetData($idCmbHost, $sHost)
    GUICtrlSetData($idInpShare, $sShare)
    GUICtrlSetData($idLblStatus, _TF("ui.check.title", $sHost) & " …")
    $g_sLastStatus = ""
    _WaitDlg_Show(_TF("ui.check.title", $sHost), _T("ui.check.hint"))
    Local $bCanceled = False
    Local $s = _TF("ui.check.device", $sHost) & @CRLF
    Local $sFamily = _Cfg("General.AddrFamily")
    Local $iKind = _Net_TargetKind($sHost)
    Do ; one-time block so that "Cancel" skips all further steps via ExitLoop
        If Not _WaitDlg_Step(_T("ui.check.resolve"), 10) Then
            $bCanceled = True
            ExitLoop
        EndIf
        Local $aA = _Net_ResolveAll($sHost)
        ; addresses to check depending on the selected address family
        Local $aChk[0]
        If $iKind = 0 Then
            If $aA[0] = "" And $aA[1] = "" Then
                $s &= "[!!]  " & _T("ui.check.noresolve") & @CRLF
            Else
                $s &= "[OK]  " & _TF("ui.check.resolved", "IPv4 " & ($aA[0] = "" ? "–" : $aA[0]) & "  ·  IPv6 " & ($aA[1] = "" ? "–" : $aA[1])) & @CRLF
            EndIf
            Switch $sFamily
                Case "4", "6"
                    Local $sA = ($sFamily = "4") ? $aA[0] : $aA[1]
                    If $sA = "" Then
                        $s &= "[!!]  " & _TF("ui.check.nofamily", "IPv" & $sFamily) & @CRLF
                    Else
                        _ArrPush($aChk, $sA)
                    EndIf
                Case "both"
                    For $k = 0 To 1
                        If $aA[$k] <> "" Then
                            _ArrPush($aChk, $aA[$k])
                        Else
                            $s &= "[i]   " & _TF("ui.check.nofamily", "IPv" & ($k = 0 ? 4 : 6)) & @CRLF
                        EndIf
                    Next
                Case Else
                    If $aA[2] <> "" Then _ArrPush($aChk, $aA[2])
            EndSwitch
        Else
            _ArrPush($aChk, $sHost)
        EndIf
        Local $iPort = _CfgInt("IPerf.Port")
        For $k = 0 To UBound($aChk) - 1
            Local $sIP = $aChk[$k]
            Local $sTag = (UBound($aChk) > 1) ? "(" & ((_Net_TargetKind($sIP) = 6) ? "IPv6" : "IPv4") & ") " : ""
            If Not _WaitDlg_Step(_TF("ui.check.ping", $sIP), 20 + $k * 30) Then
                $bCanceled = True
                ExitLoop 2
            EndIf
            Local $iMs = _Net_PingOnce($sIP, 1000)
            If $iMs < 0 Then
                $s &= "[!!]  " & $sTag & _T("ui.check.noping") & @CRLF
            Else
                $s &= "[OK]  " & $sTag & _TF("chart.pingerr", _FmtPingMs($iMs)) & "  (" & $sIP & ")" & @CRLF
            EndIf
            If $k = 0 Then
                If Not _WaitDlg_Step(_T("ui.check.adapter"), 30 + $k * 30) Then
                    $bCanceled = True
                    ExitLoop 2
                EndIf
                Local $aAd = _Net_AdapterInfo($sIP)
                If $aAd[1] <> "" Or $aAd[2] > 0 Then
                    $s &= "[i]   " & _TF("chart.adapter", $aAd[1])
                    If $aAd[3] <> "" Then $s &= " (" & $aAd[3] & ")"
                    If $aAd[2] > 0 Then $s &= " – " & _FmtRate($aAd[2])
                    $s &= @CRLF
                EndIf
            EndIf
            If _CfgBool("General.DoIperf") Then
                If Not _WaitDlg_Step(_TF("ui.check.port", $iPort), 40 + $k * 30) Then
                    $bCanceled = True
                    ExitLoop 2
                EndIf
                If _Net_TcpProbe($sIP, $iPort, 1500) Then
                    $s &= "[OK]  " & $sTag & _TF("ui.check.portok", $iPort) & @CRLF
                Else
                    $s &= "[i]   " & $sTag & _TF("ui.check.portfail", $iPort) & @CRLF
                EndIf
            EndIf
        Next
        If $sShare <> "" And _CfgBool("General.DoDisk") Then
            ; check the path as it will be measured (via the IP address with a fixed address family)
            Local $sAddr = $sHost
            If $iKind = 0 And ($sFamily = "4" Or $sFamily = "6") And UBound($aChk) > 0 Then $sAddr = $aChk[0]
            Local $sPath = _Net_SharePath($sAddr, $sShare)
            If Not _WaitDlg_Step(_TF("ui.check.path", $sPath), 90) Then
                $bCanceled = True
                ExitLoop
            EndIf
            If _DirExists($sPath) Then
                $s &= "[OK]  " & _TF("ui.check.pathok", $sPath) & @CRLF
            Else
                $s &= "[i]   " & _TF("ui.check.pathfail", $sPath) & @CRLF
            EndIf
        EndIf
        _WaitDlg_Step(_T("ui.check.done"), 100)
    Until True
    _WaitDlg_Close()
    GUICtrlSetData($idLblStatus, _T("ui.status.ready"))
    If $bCanceled Then
        _Log(_TF("log.check.canceled", $sHost))
        Return
    EndIf
    _Log(_T("log.check") & " " & StringReplace(StringStripWS($s, 2), @CRLF, " | "))
    MsgBox(64, $CCNSC_NAME & " – " & _T("ui.check.wintitle"), $s & @CRLF & _T("ui.check.note"), 0, $g_hGui)
EndFunc   ;==>_Gui_HostCheck

; ---------------------------------------------------------------------------
; Wait dialog for short blocking operations (check, check versions)
; AutoIt is single-threaded: during a blocking call (DNS, ping, WMI, network path) the
; dialog cannot repaint either. Therefore it shows the current step with progress;
; "Cancel" is evaluated between the steps. The main window is disabled meanwhile.
; ---------------------------------------------------------------------------
Func _WaitDlg_Show($sTitle, $sHint = "")
    Local $aPos = WinGetPos($g_hGui)
    Local $iW = 460, $iH = 188
    Local $iX = -1, $iY = -1
    If IsArray($aPos) Then
        $iX = $aPos[0] + ($aPos[2] - $iW) / 2
        $iY = $aPos[1] + ($aPos[3] - $iH) / 2
    EndIf
    GUISetState(@SW_DISABLE, $g_hGui)
    $g_hWaitDlg = GUICreate($CCNSC_NAME, $iW, $iH, $iX, $iY, BitOR($WS_POPUP, $WS_CAPTION), $WS_EX_TOOLWINDOW, $g_hGui)
    GUISetFont(9, $FW_NORMAL, 0, "Segoe UI", $g_hWaitDlg)
    Local $id = GUICtrlCreateLabel($sTitle, 16, 12, $iW - 32, 22, $SS_LEFTNOWORDWRAP)
    GUICtrlSetFont($id, 11, $FW_BOLD)
    GUICtrlSetColor($id, $COLOR_HEAD)
    $g_idWaitText = GUICtrlCreateLabel(_T("ui.wait"), 16, 40, $iW - 32, 18, $SS_LEFTNOWORDWRAP)
    $g_idWaitProg = GUICtrlCreateProgress(16, 62, $iW - 32, 16)
    $id = GUICtrlCreateLabel($sHint, 16, 88, $iW - 32, 54) ; room for 3 lines (Segoe UI)
    GUICtrlSetColor($id, $COLOR_HINT)
    $g_idWaitCancel = GUICtrlCreateButton(_T("ui.btn.cancel"), $iW - 116, $iH - 38, 100, 26)
    GUISetState(@SW_SHOW, $g_hWaitDlg)
    GUISetCursor(15, 1, $g_hWaitDlg)
    $g_bWaitCancel = False
EndFunc   ;==>_WaitDlg_Show

; Shows a step; returns False if "Cancel" was pressed
Func _WaitDlg_Step($sText, $iPct)
    If $g_hWaitDlg = 0 Then Return True
    GUICtrlSetData($g_idWaitText, $sText)
    GUICtrlSetData($g_idWaitProg, $iPct)
    ; process pending messages (repaint, click on Cancel)
    ; (short fixed time window: GUIGetMsg returns 0 now and then even while messages are pending)
    Local $hT = TimerInit()
    While TimerDiff($hT) < 120
        Local $aMsg = GUIGetMsg(1)
        If $aMsg[1] = $g_hWaitDlg And ($aMsg[0] = $g_idWaitCancel Or $aMsg[0] = $GUI_EVENT_CLOSE) Then $g_bWaitCancel = True
    WEnd
    Return Not $g_bWaitCancel
EndFunc   ;==>_WaitDlg_Step

Func _WaitDlg_Close()
    If $g_hWaitDlg = 0 Then Return
    GUISetState(@SW_ENABLE, $g_hGui)
    GUIDelete($g_hWaitDlg)
    $g_hWaitDlg = 0
    WinActivate($g_hGui)
EndFunc   ;==>_WaitDlg_Close

Func _Gui_BrowseShare()
    Local $sHost = _Net_CleanTarget(GUICtrlRead($idCmbHost))
    Local $sShare = StringStripWS(GUICtrlRead($idInpShare), 3)
    Local $sStart = $sShare
    If $sHost <> "" And Not _Net_IsLocalPath($sShare) Then $sStart = "\\" & _Net_UncHost($sHost) & ($sShare = "" ? "" : "\" & $sShare)
    Local $sSel = FileSelectFolder(_T("ui.dlg.sharefolder"), "", 7, $sStart, $g_hGui)
    If @error Or $sSel = "" Then Return
    Local $sErr = _Gui_NormalizeTarget($sHost, $sSel)
    If $sErr <> "" Then
        MsgBox(48, $CCNSC_NAME, $sErr, 0, $g_hGui)
        Return
    EndIf
    GUICtrlSetData($idCmbHost, $sHost)
    GUICtrlSetData($idInpShare, $sSel)
EndFunc   ;==>_Gui_BrowseShare

Func _Gui_BrowseTool($idInput, $sExe)
    Local $sCur = _ExpandPath(GUICtrlRead($idInput))
    Local $sDir = @ScriptDir
    If $sCur <> "" Then $sDir = _PathDir($sCur)
    Local $sSel = FileOpenDialog(_TF("ui.tip.choose", $sExe), $sDir, _T("ui.filter.exe"), 3, $sExe, $g_hGui)
    If @error Or $sSel = "" Then Return
    ; store relative to the program folder if inside it (portable)
    If StringLeft($sSel, StringLen(@ScriptDir) + 1) = @ScriptDir & "\" Then $sSel = StringTrimLeft($sSel, StringLen(@ScriptDir) + 1)
    GUICtrlSetData($idInput, $sSel)
EndFunc   ;==>_Gui_BrowseTool

Func _Gui_ToolVersion($iKind)
    _Gui_ControlsToCfg()
    Local $sExe, $sName, $sArgs, $sUrl
    If $iKind = 0 Then
        $sExe = _Tool_IPerf()
        $sName = "iperf3"
        $sArgs = "--version"
        $sUrl = $CCNSC_URL_IPERF
    Else
        $sExe = _Tool_DiskSpd()
        $sName = "DiskSpd"
        $sArgs = "-?"
        $sUrl = $CCNSC_URL_DISKSPD
    EndIf
    If $sExe = "" Then
        MsgBox(48, $CCNSC_NAME, _TF("ui.msg.toolnotfound", $sName, @ScriptDir & "\tools\" & StringLower($sName) & "\", $sUrl), 0, $g_hGui)
        Return
    EndIf
    _WaitDlg_Show(_TF("ui.check.title", $sName), $sExe)
    _WaitDlg_Step(_TF("ui.wait.starting", $sName), 50)
    Local $sOut = _RunCapture('"' & $sExe & '" ' & $sArgs, _PathDir($sExe), 10000)
    _WaitDlg_Close()
    Local $sInfo = ""
    If $iKind = 0 Then
        $sInfo = _FirstLines($sOut, 3)
    Else
        Local $aV = StringRegExp($sOut, '(?im)^.*version.*$', 1)
        If Not @error Then $sInfo = StringStripWS($aV[0], 3)
        If $sInfo = "" Then $sInfo = _FirstLines($sOut, 2)
    EndIf
    If $sInfo = "" Then $sInfo = _T("ui.msg.nooutput")
    _Log($sName & ": " & $sExe & " – " & $sInfo)
    MsgBox(64, $CCNSC_NAME, _TF("ui.msg.toolfound", $sName) & @CRLF & $sExe & @CRLF & @CRLF & StringReplace($sInfo, " | ", @CRLF), 0, $g_hGui)
EndFunc   ;==>_Gui_ToolVersion

; Starts a process and collects its complete output (without blocking the pipe)
Func _RunCapture($sCmd, $sDir, $iTimeoutMs)
    Local $iPid = Run($sCmd, $sDir, @SW_HIDE, $STDERR_MERGED)
    If @error Or $iPid = 0 Then Return ""
    Local $sOut = "", $hT = TimerInit()
    While 1
        Local $s = StdoutRead($iPid)
        If @error Then ExitLoop
        $sOut &= $s
        If TimerDiff($hT) > $iTimeoutMs Then
            ProcessClose($iPid)
            ExitLoop
        EndIf
        Sleep(20)
    WEnd
    Return $sOut
EndFunc   ;==>_RunCapture

Func _Gui_ServerRun($sExe, $iPort, $bFlush)
    Local $iPid = Run('"' & $sExe & '" -s -p ' & $iPort & ($bFlush ? " --forceflush" : ""), _PathDir($sExe), @SW_HIDE, _
            BitOR($STDOUT_CHILD, $STDERR_CHILD))
    If @error Then Return 0
    Return $iPid
EndFunc   ;==>_Gui_ServerRun

; Reads the output of the iperf3 server and adds it to the log.
; Without "log raw output" only the important lines (connections, results, errors).
Func _Gui_ServerPoll($bFinal = False)
    Local $s = StdoutRead($g_iServerPid)
    $s &= StderrRead($g_iServerPid)
    If $s = "" And Not $bFinal Then Return
    $g_sSrvBuf &= StringStripCR($s)
    Local $aL = StringSplit($g_sSrvBuf, @LF)
    Local $iLast = $aL[0] - 1
    If $bFinal Then $iLast = $aL[0]
    $g_sSrvBuf = $bFinal ? "" : $aL[$aL[0]]
    Local $bAll = _CfgBool("General.LogRaw")
    For $i = 1 To $iLast
        Local $sLine = StringStripWS($aL[$i], 3)
        If $sLine = "" Or StringRegExp($sLine, '^-+$') Then ContinueLoop
        If $bAll Or StringRegExp($sLine, '(?i)listening|accepted|connected|receiver|sender|error|unable|refused|denied') Then _
                _Log("iperf3-Server: " & $sLine)
    Next
EndFunc   ;==>_Gui_ServerPoll

Func _Gui_ToggleServer()
    If $g_iServerPid And ProcessExists($g_iServerPid) Then
        ProcessClose($g_iServerPid)
        $g_iServerPid = 0
        GUICtrlSetData($idBtnServer, _T("ui.server.start"))
        _Log(_T("log.server.stopped"))
        Return
    EndIf
    _Gui_ControlsToCfg()
    Local $sExe = _Tool_IPerf()
    If $sExe = "" Then
        MsgBox(48, $CCNSC_NAME, _T("ui.msg.noiperfshort"), 0, $g_hGui)
        Return
    EndIf
    Local $iPort = _CfgInt("IPerf.Port")

    ; check the Windows firewall and create rules if needed (before the start, so that Windows shows no dialog of its own)
    GUISetCursor(15, 1, $g_hGui)
    Local $iFw = _Fw_Check($sExe, $iPort)
    Local $iMask = @extended
    GUISetCursor(2, 0, $g_hGui)
    If $iFw = $FW_BLOCKED Then
        If MsgBox(36, $CCNSC_NAME, _TF("ui.fw.blocked", _Fw_ProfileNames($iMask), $iPort), 0, $g_hGui) = 6 Then
            If _Fw_AddRules($sExe, $iPort) Then
                _Log(_TF("ui.fw.created", $iPort))
                $iFw = _Fw_Check($sExe, $iPort)
            Else
                _Log(_T("ui.fw.failed"), 1)
                MsgBox(48, $CCNSC_NAME, _T("ui.fw.failed"), 0, $g_hGui)
            EndIf
        EndIf
    EndIf
    Local $sFwState = _T("fw.state." & $iFw)
    _Log($sFwState, ($iFw = $FW_BLOCKED) ? 1 : 0)

    ; start the server invisibly in the background; its output appears in the log.
    ; (A console window of its own would be brought to the foreground by Windows Terminal on Windows 11.)
    $g_sSrvBuf = ""
    $g_iServerPid = _Gui_ServerRun($sExe, $iPort, True)
    If $g_iServerPid Then
        ; older iperf3 versions do not know --forceflush and exit at once -> retry without the option
        Sleep(700)
        If Not ProcessExists($g_iServerPid) Then
            $g_sSrvBuf = ""
            $g_iServerPid = _Gui_ServerRun($sExe, $iPort, False)
            Sleep(500)
            If $g_iServerPid And Not ProcessExists($g_iServerPid) Then
                _Gui_ServerPoll(True)
                $g_iServerPid = 0
            EndIf
        EndIf
    EndIf
    If $g_iServerPid = 0 Then
        MsgBox(16, $CCNSC_NAME, _T("ui.msg.serverfail"), 0, $g_hGui)
        Return
    EndIf
    GUICtrlSetData($idBtnServer, _TF("ui.server.stop", $iPort))
    _Log(_TF("log.server.started", $g_iServerPid, $iPort))
    _Gui_ServerPoll()
    MsgBox(64, $CCNSC_NAME, _TF("ui.msg.serverinfo", $iPort, @ComputerName, @IPAddress1, $sFwState), 0, $g_hGui)
EndFunc   ;==>_Gui_ToggleServer

Func _Gui_OpenDoc($sRel)
    Local $sPath = @ScriptDir & "\" & $sRel
    If FileExists($sPath) Then
        ShellExecute($sPath)
    Else
        ; not present next to the program -> show the document on GitHub
        ShellExecute($CCNSC_URL & "/blob/main/" & StringReplace($sRel, "\", "/"))
    EndIf
EndFunc   ;==>_Gui_OpenDoc

; ===========================================================================
; Export
; ===========================================================================
Func _Export_Check()
    If UBound($g_aResults) = 0 Then
        MsgBox(64, $CCNSC_NAME, _T("ui.msg.noresult"), 0, $g_hGui)
        Return False
    EndIf
    Return True
EndFunc   ;==>_Export_Check

Func _Export_DefaultName($sExt)
    Local $sHost = _RunGet("Host")
    If $sHost = "" Then $sHost = "local"
    Return "CCNetSpeedCheck_" & _SafeFileName($sHost) & "_" & StringRegExpReplace(_RunGet("RunID"), '^(\d{8})(\d{4}).*', '$1_$2') & "." & $sExt
EndFunc   ;==>_Export_DefaultName

Func _Export_Ask($sTitle, $sFilter, $sExt)
    Local $sFile = FileSaveDialog($sTitle, @MyDocumentsDir, $sFilter, 2 + 16, _Export_DefaultName($sExt), $g_hGui)
    If @error Or $sFile = "" Then Return ""
    If StringRight($sFile, StringLen($sExt) + 1) <> "." & $sExt Then $sFile &= "." & $sExt
    Return $sFile
EndFunc   ;==>_Export_Ask

Func _Export_Html()
    If Not _Export_Check() Then Return
    Local $sFile = _Export_Ask(_T("ui.dlg.savehtml"), _T("ui.filter.html"), "html")
    If $sFile = "" Then Return
    If _Report_SaveHtml($sFile, $g_sVersion) Then
        _Log(_TF("log.report.saved", $sFile))
        If _CfgBool("General.OpenReport") Then ShellExecute($sFile)
    Else
        MsgBox(16, $CCNSC_NAME, _TF("log.report.failed", @CRLF & $sFile), 0, $g_hGui)
    EndIf
EndFunc   ;==>_Export_Html

Func _Export_Png()
    If Not _Export_Check() Then Return
    Local $sFile = _Export_Ask(_T("ui.dlg.savepng"), _T("ui.filter.png"), "png")
    If $sFile = "" Then Return
    If _Chart_SavePng($sFile, 980, 700) Then
        _Log(_TF("log.png.saved", $sFile))
    Else
        MsgBox(16, $CCNSC_NAME, _TF("log.png.failed", @CRLF & $sFile), 0, $g_hGui)
    EndIf
EndFunc   ;==>_Export_Png

Func _Export_Csv()
    If Not _Export_Check() Then Return
    Local $sFile = _Export_Ask(_T("ui.dlg.savecsv"), _T("ui.filter.csv"), "csv")
    If $sFile = "" Then Return
    If _Hist_WriteCsv($sFile, False) Then
        _Log(_TF("log.csv.saved", $sFile))
    Else
        MsgBox(16, $CCNSC_NAME, _TF("log.csv.failed", @CRLF & $sFile), 0, $g_hGui)
    EndIf
EndFunc   ;==>_Export_Csv

Func _Export_Copy()
    If Not _Export_Check() Then Return
    ClipPut(_Report_SummaryText($g_sVersion))
    GUICtrlSetData($idLblStatus, _T("ui.status.copied"))
    $g_sLastStatus = ""
EndFunc   ;==>_Export_Copy

; ===========================================================================
; History / log
; ===========================================================================
Func _Gui_HistRefresh()
    $g_aHist = _Hist_Load()
    Local $n = UBound($g_aHist)
    _GUICtrlListView_BeginUpdate($g_hLvHist)
    _GUICtrlListView_DeleteAllItems($g_hLvHist)
    Local $iShow = _Min($n, 3000)
    Local $sRuns = "|"
    For $i = 0 To $n - 1
        If Not StringInStr($sRuns, "|" & $g_aHist[$i][$H_RUNID] & "|") Then $sRuns &= $g_aHist[$i][$H_RUNID] & "|"
    Next
    If $iShow > 0 Then
        Local $aItems[$iShow][11]
        For $j = 0 To $iShow - 1
            Local $k = $n - 1 - $j ; newest first
            Local $bOk = ($g_aHist[$k][$H_STATUS] = "OK")
            Local $bSkip = ($g_aHist[$k][$H_STATUS] = "NICHT_GEMESSEN")
            Local $fMbit = _NumParse($g_aHist[$k][$H_MBIT])
            $aItems[$j][0] = _FmtTime($g_aHist[$k][$H_TIME])
            $aItems[$j][1] = $g_aHist[$k][$H_HOST]
            $aItems[$j][2] = $g_aHist[$k][$H_SHARE]
            $aItems[$j][3] = $g_aHist[$k][$H_SHORT]
            If $bSkip Then
                $aItems[$j][4] = _T("rep.notmeasured")
            ElseIf Not $bOk Then
                $aItems[$j][4] = _T("rep.error")
            ElseIf $g_aHist[$k][$H_KIND] = "PING" Then
                $aItems[$j][4] = _T("rep.avg") & " " & _FmtPingMs(_NumParse($g_aHist[$k][$H_LAT]))
            Else
                $aItems[$j][4] = _FmtRate($fMbit)
            EndIf
            $aItems[$j][5] = ""
            $aItems[$j][6] = ""
            $aItems[$j][7] = ""
            If $bOk And $g_aHist[$k][$H_KIND] <> "PING" Then $aItems[$j][5] = _FmtNum($fMbit / 8, 1)
            If $bOk And _NumParse($g_aHist[$k][$H_IOPS]) > 0 Then $aItems[$j][6] = _FmtNum(_NumParse($g_aHist[$k][$H_IOPS]), 0)
            If $bOk And $g_aHist[$k][$H_KIND] = "DISK" Then $aItems[$j][7] = _FmtMs(_NumParse($g_aHist[$k][$H_LAT]))
            $aItems[$j][8] = $g_aHist[$k][$H_RATING]
            If $bOk And _NumParse($g_aHist[$k][$H_PCT]) >= 0 And $g_aHist[$k][$H_KIND] <> "PING" And $g_aHist[$k][$H_RATING] <> "–" Then
                $aItems[$j][8] &= " (" & _FmtNum(_NumParse($g_aHist[$k][$H_PCT]), 0) & " %)"
            EndIf
            If $bOk Then
                $aItems[$j][9] = $g_aHist[$k][$H_EXTRA]
            Else
                $aItems[$j][9] = $g_aHist[$k][$H_ERR]
            EndIf
            $aItems[$j][10] = $g_aHist[$k][$H_RUNID]
        Next
        _GUICtrlListView_AddArray($g_hLvHist, $aItems)
    EndIf
    _GUICtrlListView_EndUpdate($g_hLvHist)
    Local $iRuns = UBound(StringSplit(StringTrimLeft(StringTrimRight($sRuns, 1), 1), "|", 2))
    If $n = 0 Then $iRuns = 0
    Local $sInfo = _TF("ui.hist.count", $n, $iRuns)
    If $iShow < $n Then $sInfo &= " – " & _TF("ui.hist.newest", $iShow)
    GUICtrlSetData($idLblHistCount, $sInfo)
EndFunc   ;==>_Gui_HistRefresh

Func _Gui_HistShowSelected()
    If _Runner_IsRunning() Then Return
    Local $aSel = _GUICtrlListView_GetSelectedIndices($g_hLvHist, True)
    If Not IsArray($aSel) Or $aSel[0] = 0 Then
        MsgBox(64, $CCNSC_NAME, _T("ui.msg.selectentry"), 0, $g_hGui)
        Return
    EndIf
    Local $sRunID = _GUICtrlListView_GetItemText($g_hLvHist, $aSel[1], 10)
    If Not _Hist_LoadRun($g_aHist, $sRunID) Then
        MsgBox(48, $CCNSC_NAME, _T("ui.msg.notinhistory"), 0, $g_hGui)
        Return
    EndIf
    ; rate with the expectation selected above the chart (it can be changed afterwards as well)
    _Rate_ComputeExpected()
    _Gui_RefreshChart()
    GUICtrlSetState($idTabMeasure, $GUI_SHOW)
    $g_sStatusBase = ""
    GUICtrlSetData($idLblStatus, _TF("ui.status.fromhist", _FmtTime(_RunGet("Time"))))
    $g_sLastStatus = ""
    GUICtrlSetData($idLblTime, "")
EndFunc   ;==>_Gui_HistShowSelected

Func _Gui_HistClear()
    If MsgBox(52, $CCNSC_NAME, _T("ui.msg.clearhist") & @CRLF & _History_File(), 0, $g_hGui) <> 6 Then Return
    If _Hist_Clear() Then
        _Log(_T("log.hist.cleared"))
    Else
        MsgBox(16, $CCNSC_NAME, _T("ui.msg.clearfail"), 0, $g_hGui)
    EndIf
    _Gui_HistRefresh()
EndFunc   ;==>_Gui_HistClear

Func _Gui_LogSave()
    Local $sFile = FileSaveDialog(_T("ui.dlg.savelog"), @MyDocumentsDir, _T("ui.filter.txt"), 2 + 16, "CCNetSpeedCheck_" & _T("ui.file.log") & "_" & @YEAR & @MON & @MDAY & "_" & @HOUR & @MIN & ".txt", $g_hGui)
    If @error Or $sFile = "" Then Return
    Local $hF = FileOpen($sFile, $FO_OVERWRITE + $FO_UTF8)
    If $hF = -1 Then
        MsgBox(16, $CCNSC_NAME, _T("ui.msg.writefail"), 0, $g_hGui)
        Return
    EndIf
    FileWrite($hF, GUICtrlRead($idEditLog))
    FileClose($hF)
EndFunc   ;==>_Gui_LogSave

Func _WM_NOTIFY($hWnd, $iMsg, $wParam, $lParam)
    #forceref $hWnd, $iMsg, $wParam
    Local $tNMHDR = DllStructCreate($tagNMHDR, $lParam)
    If DllStructGetData($tNMHDR, "hWndFrom") = $g_hLvHist And DllStructGetData($tNMHDR, "Code") = $NM_DBLCLK Then $g_bHistDblClick = True
    Return $GUI_RUNDEFMSG
EndFunc   ;==>_WM_NOTIFY

; ===========================================================================
; Command line
; ===========================================================================
Func _ParseCmdLine()
    For $i = 1 To $CmdLine[0]
        Local $a = StringRegExp($CmdLine[$i], '^[/-]{1,2}([A-Za-z?]+)(?:[=:](.*))?$', 1)
        If @error Then ContinueLoop
        Local $sKey = StringLower($a[0]), $sVal = ""
        If UBound($a) > 1 Then $sVal = StringStripWS($a[1], 3)
        Switch $sKey
            Case "host"
                _CfgSet("General.LastHost", $sVal)
            Case "share"
                _CfgSet("General.LastShare", $sVal)
                _CfgSet("General.DoDisk", 1)
            Case "user"
                _CfgSet("General.LastUser", $sVal)
            Case "pass", "password"
                $g_sCmdPass = $sVal
            Case "port"
                _CfgSet("IPerf.Port", Int($sVal))
            Case "ip", "family"
                Local $sF = StringLower($sVal)
                If $sF = "v4" Or $sF = "ipv4" Then $sF = "4"
                If $sF = "v6" Or $sF = "ipv6" Then $sF = "6"
                If $sF = "dual" Or $sF = "46" Or $sF = "beide" Then $sF = "both"
                If $sF <> "4" And $sF <> "6" And $sF <> "both" Then $sF = "auto"
                _CfgSet("General.AddrFamily", $sF)
            Case "lang", "language"
                _CfgSet("General.Language", StringLower($sVal))
                _Lang_Init(_Cfg("General.Language"))
            Case "profile"
                Local $sP = StringLower($sVal)
                If $sP = "schnell" Then $sP = "quick"
                If $sP = "gründlich" Or $sP = "gruendlich" Then $sP = "thorough"
                If $sP = "benutzerdefiniert" Then $sP = "custom"
                _CfgSet("General.Profile", $g_aProfileIds[_Profile_Index($sP)])
            Case "expected"
                _CfgSet("General.ExpectedLink", Int($sVal))
            Case "ping"
                _CfgSet("General.DoPing", 1)
            Case "noping"
                _CfgSet("General.DoPing", 0)
            Case "iperf"
                _CfgSet("General.DoIperf", 1)
            Case "noiperf"
                _CfgSet("General.DoIperf", 0)
            Case "disk"
                _CfgSet("General.DoDisk", 1)
            Case "nodisk"
                _CfgSet("General.DoDisk", 0)
            Case "udp"
                _CfgSet("IPerf.Protocol", "UDP")
            Case "tcp"
                _CfgSet("IPerf.Protocol", "TCP")
            Case "run"
                $g_bCmdRun = True
            Case "report"
                $g_sCmdReport = $sVal
            Case "csv"
                $g_sCmdCsv = $sVal
            Case "exit"
                $g_bCmdExit = True
            Case "?", "h", "help"
                MsgBox(64, $CCNSC_NAME & " – " & _T("ui.cmd.title"), _CmdLineHelp())
                Exit 0
        EndSwitch
    Next
    If $g_bCmdExit And Not $g_bCmdRun Then $g_bCmdExit = False
EndFunc   ;==>_ParseCmdLine

Func _CmdLineHelp()
    Return _T("ui.cmd.help")
EndFunc   ;==>_CmdLineHelp
