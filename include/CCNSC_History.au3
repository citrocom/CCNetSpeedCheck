#include-once
; SPDX-License-Identifier: GPL-3.0-or-later
; Copyright (C) 2026 Markus Debus, CITRO Computer
;
; CCNetSpeedCheck – history (CSV file, one line per single result) and CSV export
;
; Format: UTF-8 with BOM, separator ";", decimal separator comma (e.g. German Excel) or point
; (setting "General.CsvDecimalComma"). Loading accepts both.

#include <FileConstants.au3>
#include "CCNSC_Globals.au3"
#include "CCNSC_Util.au3"
#include "CCNSC_Settings.au3"
#include "CCNSC_Rating.au3"
#include "CCNSC_Lang.au3"

Global Enum $H_RUNID = 0, $H_TIME, $H_COMPUTER, $H_HOST, $H_IP, $H_SHARE, $H_KIND, $H_NAME, $H_SHORT, _
        $H_MBIT, $H_MBS, $H_IOPS, $H_LAT, $H_P1, $H_P2, $H_P3, $H_P4, $H_EXTRA, $H_RATING, $H_PCT, _
        $H_LINK, $H_LINKNAME, $H_EXP, $H_EXPSRC, $H_PROFILE, $H_STATUS, $H_ERR, $H_CMD, $H_COUNT
; Header line: language key csv.header. The column order is fixed; the columns kind and status
; contain language-neutral codes (PING/NET/DISK, OK/FEHLER/NICHT_GEMESSEN – kept for compatibility).

; Number for CSV (no thousands separator, trailing zeros removed)
Func _Hist_Num($f, $iDec = 3)
    Local $s = StringFormat("%." & $iDec & "f", Number($f))
    If StringInStr($s, ".") Then $s = StringRegExpReplace(StringRegExpReplace($s, "0+$", ""), "\.$", "")
    If _CfgBool("General.CsvDecimalComma") Then $s = StringReplace($s, ".", ",")
    Return $s
EndFunc   ;==>_Hist_Num

; CSV lines for the current run
Func _Hist_LinesForCurrent()
    Local $aLines[0]
    For $i = 0 To UBound($g_aResults) - 1
        Local $iLvl = _Rate_ForResult($i)
        Local $fPct = -1
        If $g_aResults[$i][$R_KIND] <> $KIND_PING And $g_aResults[$i][$R_OK] Then $fPct = _Rate_Percent($g_aResults[$i][$R_MBIT])
        Local $sStatus = "OK"
        If Not $g_aResults[$i][$R_OK] Then $sStatus = "FEHLER"
        If $g_aResults[$i][$R_SKIP] <> $SKIP_NONE Then $sStatus = "NICHT_GEMESSEN"
        Local $s = _CsvClean(_RunGet("RunID")) & ";" & _CsvClean(_RunGet("Time")) & ";" & _CsvClean(_RunGet("Computer")) & ";" & _
                _CsvClean(_RunGet("Host")) & ";" & _CsvClean(_RunGet("IP")) & ";" & _CsvClean(_RunGet("Share")) & ";" & _
                $g_aKindId[$g_aResults[$i][$R_KIND]] & ";" & _CsvClean($g_aResults[$i][$R_NAME]) & ";" & _CsvClean($g_aResults[$i][$R_SHORT]) & ";" & _
                _Hist_Num($g_aResults[$i][$R_MBIT]) & ";" & _Hist_Num($g_aResults[$i][$R_MBIT] / 8) & ";" & _Hist_Num($g_aResults[$i][$R_IOPS], 1) & ";" & _
                _Hist_Num($g_aResults[$i][$R_LAT]) & ";" & _Hist_Num($g_aResults[$i][$R_P1]) & ";" & _Hist_Num($g_aResults[$i][$R_P2]) & ";" & _
                _Hist_Num($g_aResults[$i][$R_P3]) & ";" & _Hist_Num($g_aResults[$i][$R_P4], 0) & ";" & _CsvClean($g_aResults[$i][$R_EXTRA]) & ";" & _
                _RateName($iLvl) & ";" & _Hist_Num($fPct, 1) & ";" & _Hist_Num(_RunGet("LinkMbit", 0), 0) & ";" & _CsvClean(_RunGet("LinkName")) & ";" & _
                _Hist_Num(_RunGet("ExpectedMbit", 0), 0) & ";" & _CsvClean(_RunGet("ExpectedSrc")) & ";" & _CsvClean(_RunGet("Profile")) & ";" & _
                $sStatus & ";" & _CsvClean($g_aResults[$i][$R_ERR]) & ";" & _CsvClean($g_aResults[$i][$R_CMD])
        ReDim $aLines[UBound($aLines) + 1]
        $aLines[UBound($aLines) - 1] = $s
    Next
    Return $aLines
EndFunc   ;==>_Hist_LinesForCurrent

; Writes the current run to a CSV file (append or new). A new file gets BOM and header line.
Func _Hist_WriteCsv($sFile, $bAppend)
    Local $aLines = _Hist_LinesForCurrent()
    If UBound($aLines) = 0 Then Return SetError(1, 0, False)
    Local $bNew = (Not $bAppend) Or (Not FileExists($sFile)) Or (FileGetSize($sFile) = 0)
    Local $hF
    If $bNew Then
        $hF = FileOpen($sFile, $FO_OVERWRITE + $FO_UTF8 + $FO_CREATEPATH)
    Else
        $hF = FileOpen($sFile, $FO_APPEND + $FO_UTF8_NOBOM)
    EndIf
    If $hF = -1 Then Return SetError(2, 0, False)
    If $bNew Then FileWriteLine($hF, _T("csv.header"))
    For $i = 0 To UBound($aLines) - 1
        FileWriteLine($hF, $aLines[$i])
    Next
    FileClose($hF)
    Return True
EndFunc   ;==>_Hist_WriteCsv

; Appends the current run to the history file and logs the result
Func _Hist_Append()
    Local $b = _Hist_WriteCsv(_History_File(), True)
    Local $iErr = @error
    If $b Then
        _Log(_TF("log.hist.saved", _History_File()))
    ElseIf $iErr = 2 Then
        _Log(_TF("log.hist.failed", _History_File()), 2)
    EndIf
    Return $b
EndFunc   ;==>_Hist_Append

; Loads the history -> 2D array [n][$H_COUNT] (oldest first)
Func _Hist_Load()
    Local $aOut[0][$H_COUNT]
    Local $sFile = _History_File()
    If Not FileExists($sFile) Then Return $aOut
    Local $hF = FileOpen($sFile, $FO_READ)
    If $hF = -1 Then Return $aOut
    Local $sAll = FileRead($hF)
    FileClose($hF)
    Local $aL = StringSplit(StringStripCR($sAll), @LF)
    Local $n = 0
    ReDim $aOut[$aL[0]][$H_COUNT]
    For $i = 2 To $aL[0]
        If StringStripWS($aL[$i], 8) = "" Then ContinueLoop
        Local $aF = StringSplit($aL[$i], ";", 2)
        For $k = 0 To _Min(UBound($aF), $H_COUNT) - 1
            $aOut[$n][$k] = $aF[$k]
        Next
        $n += 1
    Next
    ReDim $aOut[$n][$H_COUNT]
    Return $aOut
EndFunc   ;==>_Hist_Load

; Loads a saved run as the current result again (chart, report, export)
Func _Hist_LoadRun(ByRef $aHist, $sRunID)
    Local $bFound = False
    _Res_Clear()
    _RunReset()
    For $i = 0 To UBound($aHist) - 1
        If $aHist[$i][$H_RUNID] <> $sRunID Then ContinueLoop
        If Not $bFound Then
            $bFound = True
            _RunSet("RunID", $sRunID)
            _RunSet("Time", $aHist[$i][$H_TIME])
            _RunSet("Computer", $aHist[$i][$H_COMPUTER])
            _RunSet("Host", $aHist[$i][$H_HOST])
            _RunSet("IP", $aHist[$i][$H_IP])
            _RunSet("Share", $aHist[$i][$H_SHARE])
            _RunSet("LinkMbit", _NumParse($aHist[$i][$H_LINK]))
            _RunSet("LinkName", $aHist[$i][$H_LINKNAME])
            _RunSet("ExpectedMbit", _NumParse($aHist[$i][$H_EXP]))
            _RunSet("ExpectedSrc", _Hist_LegacyExpSrc($aHist[$i][$H_EXPSRC]))
            _RunSet("Profile", $aHist[$i][$H_PROFILE])
            _RunSet("Status", "history")
            _RunSet("Duration", 0)
        EndIf
        Local $iKind = $KIND_NET
        If $aHist[$i][$H_KIND] = "PING" Then $iKind = $KIND_PING
        If $aHist[$i][$H_KIND] = "DISK" Then $iKind = $KIND_DISK
        Local $iSkip = $SKIP_NONE
        If $aHist[$i][$H_STATUS] = "NICHT_GEMESSEN" Then
            $iSkip = $SKIP_NOSERVER
            If StringInStr($aHist[$i][$H_ERR], "iperf3.exe") Then $iSkip = $SKIP_NOTOOL
        EndIf
        _Res_Add($iKind, $aHist[$i][$H_NAME], $aHist[$i][$H_SHORT], _NumParse($aHist[$i][$H_MBIT]), _NumParse($aHist[$i][$H_IOPS]), _
                _NumParse($aHist[$i][$H_LAT]), _NumParse($aHist[$i][$H_P1]), _NumParse($aHist[$i][$H_P2]), _NumParse($aHist[$i][$H_P3]), _
                _NumParse($aHist[$i][$H_P4]), $aHist[$i][$H_EXTRA], $aHist[$i][$H_STATUS] = "OK", $aHist[$i][$H_ERR], $aHist[$i][$H_CMD], _
                $iSkip)
    Next
    Return $bFound
EndFunc   ;==>_Hist_LoadRun

; Older history files contain the source of the expectation as German text
Func _Hist_LegacyExpSrc($s)
    Switch $s
        Case "Vorgabe"
            Return "manual"
        Case "lokaler Adapter"
            Return "adapter"
        Case "geschätzt"
            Return "estimated"
        Case "unbekannt"
            Return "unknown"
    EndSwitch
    Return $s
EndFunc   ;==>_Hist_LegacyExpSrc

; Deletes the history file
Func _Hist_Clear()
    If Not FileExists(_History_File()) Then Return True
    Return FileDelete(_History_File()) = 1
EndFunc   ;==>_Hist_Clear
