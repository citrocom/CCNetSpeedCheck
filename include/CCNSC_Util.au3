#include-once
; SPDX-License-Identifier: GPL-3.0-or-later
; Copyright (C) 2026 Markus Debus, CITRO Computer
;
; CCNetSpeedCheck – helper functions: log, number formatting, paths, Base64, COM errors

#include <FileConstants.au3>
#include <GuiEdit.au3>
#include <WinAPIInternals.au3>
#include "CCNSC_Globals.au3"
#include "CCNSC_Lang.au3"

Global $g_hLogEdit = 0          ; handle of the log edit control (set by the GUI)
Global $g_sLogFile = ""         ; log file ("" = none)
Global $g_sLastComErr = ""      ; text of the last COM error (e.g. WMI), for log messages
Global $g_oCCNSC_ComErr = ObjEvent("AutoIt.Error", "_Util_ComError")

; ===========================================================================
; COM error handler (prevents the script from aborting on WMI/COM problems)
; ===========================================================================
Func _Util_ComError($oErr)
    Local $sDesc = StringStripWS($oErr.description, 3)
    If $sDesc = "" Then $sDesc = StringStripWS($oErr.windescription, 3)
    $g_sLastComErr = "COM 0x" & Hex($oErr.number, 8) & " (retcode 0x" & Hex($oErr.retcode, 8) & "): " & $sDesc
EndFunc   ;==>_Util_ComError

; ===========================================================================
; Log
; ===========================================================================
; Writes a line to the log window, the optional log file and the console.
; $iLevel: 0 = info, 1 = warning, 2 = error, 3 = raw output (no time stamp)
Func _Log($sMsg, $iLevel = 0)
    Local $aPfx[4] = ["", _T("log.warn") & " ", _T("log.error") & " ", ""]
    If $iLevel < 0 Or $iLevel > 3 Then $iLevel = 0
    Local $sLine
    If $iLevel = 3 Then
        $sLine = $sMsg
    Else
        $sLine = @HOUR & ":" & @MIN & ":" & @SEC & "  " & $aPfx[$iLevel] & $sMsg
    EndIf
    $sLine = StringRegExpReplace($sLine, "\r?\n", @CRLF) & @CRLF
    If $g_hLogEdit Then
        If _GUICtrlEdit_GetTextLen($g_hLogEdit) > 1500000 Then _GUICtrlEdit_SetText($g_hLogEdit, _T("log.truncated") & @CRLF)
        _GUICtrlEdit_AppendText($g_hLogEdit, $sLine)
    EndIf
    If $g_sLogFile <> "" Then
        Local $hF = FileOpen($g_sLogFile, $FO_APPEND + $FO_UTF8_NOBOM)
        If $hF <> -1 Then
            FileWrite($hF, $sLine)
            FileClose($hF)
        EndIf
    EndIf
    ConsoleWrite($sLine)
EndFunc   ;==>_Log

; ===========================================================================
; Numbers and units (separators depend on the language, see CCNSC_Lang.au3)
; ===========================================================================
; Formats a number with the thousands and decimal separators of the active language.
Func _FmtNum($fVal, $iDec = 1)
    Local $sNeg = ""
    $fVal = Number($fVal)
    If $fVal < 0 Then
        $sNeg = "-"
        $fVal = -$fVal
    EndIf
    Local $s = StringFormat("%." & $iDec & "f", $fVal)
    If Not StringRegExp($s, '[1-9]') Then $sNeg = "" ; no "-0,0" for values that round to zero
    Local $sInt = $s, $sFrac = ""
    Local $iDot = StringInStr($s, ".")
    If $iDot Then
        $sInt = StringLeft($s, $iDot - 1)
        $sFrac = $g_sDecSep & StringMid($s, $iDot + 1)
    EndIf
    Local $sGroups = ""
    While StringLen($sInt) > 3
        $sGroups = $g_sThouSep & StringRight($sInt, 3) & $sGroups
        $sInt = StringTrimRight($sInt, 3)
    WEnd
    Return $sNeg & $sInt & $sGroups & $sFrac
EndFunc   ;==>_FmtNum

; Data rate in Mbit/s as readable text (Gbit/s from 1000 Mbit/s).
Func _FmtRate($fMbit)
    $fMbit = Number($fMbit)
    ; remove superfluous zeros (1.00 -> 1 / 2.50 -> 2.5 / 10.0 -> 10)
    If $fMbit >= 1000 Then Return _FmtTrimZeros(_FmtNum($fMbit / 1000, 2)) & " Gbit/s"
    If $fMbit >= 100 Then Return _FmtNum($fMbit, 0) & " Mbit/s"
    If $fMbit >= 10 Then Return _FmtTrimZeros(_FmtNum($fMbit, 1)) & " Mbit/s"
    Return _FmtTrimZeros(_FmtNum($fMbit, 2)) & " Mbit/s"
EndFunc   ;==>_FmtRate

; Removes trailing zeros and a trailing decimal separator ("2,50" -> "2,5", "10,0" -> "10").
Func _FmtTrimZeros($s)
    If Not StringInStr($s, $g_sDecSep) Then Return $s
    Return StringRegExpReplace(StringRegExpReplace($s, '0+$', ''), '\Q' & $g_sDecSep & '\E$', '')
EndFunc   ;==>_FmtTrimZeros

; Data rate in megabytes/s (decimal, 1 MB = 1,000,000 bytes).
Func _FmtMBps($fMbit)
    Local $f = Number($fMbit) / 8
    If $f >= 100 Then Return _FmtNum($f, 0) & " MB/s"
    Return _FmtNum($f, 1) & " MB/s"
EndFunc   ;==>_FmtMBps

; Time in milliseconds with suitable precision.
Func _FmtMs($fMs)
    $fMs = Number($fMs)
    If $fMs < 0.1 Then Return _FmtNum($fMs, 3) & " ms"
    If $fMs < 10 Then Return _FmtNum($fMs, 2) & " ms"
    Return _FmtNum($fMs, 1) & " ms"
EndFunc   ;==>_FmtMs

; Ping round-trip time (ping returns whole milliseconds, 0 = below 1 ms).
Func _FmtPingMs($fMs)
    $fMs = Number($fMs)
    If $fMs < 1 Then Return "< 1 ms"
    Return _FmtNum($fMs, 1) & " ms"
EndFunc   ;==>_FmtPingMs

; Seconds as "m:ss" or "h:mm:ss".
Func _FmtDuration($iSec)
    $iSec = Int($iSec)
    If $iSec < 0 Then $iSec = 0
    Local $h = Int($iSec / 3600), $m = Int(Mod($iSec, 3600) / 60), $s = Mod($iSec, 60)
    If $h > 0 Then Return StringFormat("%d:%02d:%02d", $h, $m, $s)
    Return StringFormat("%d:%02d", $m, $s)
EndFunc   ;==>_FmtDuration

; Reads a number from text – accepts point or comma as decimal separator.
Func _NumParse($s)
    Return Number(StringReplace(StringStripWS(String($s), 8), ",", "."))
EndFunc   ;==>_NumParse

; Decimal logarithm (0 for values <= 0, used for logarithmic chart scales)
Func _Log10($f)
    If $f <= 0 Then Return 0
    Return Log($f) / Log(10)
EndFunc   ;==>_Log10

Func _Clamp($f, $fMin, $fMax)
    If $f < $fMin Then Return $fMin
    If $f > $fMax Then Return $fMax
    Return $f
EndFunc   ;==>_Clamp

Func _Max($a, $b)
    If $a > $b Then Return $a
    Return $b
EndFunc   ;==>_Max

Func _Min($a, $b)
    If $a < $b Then Return $a
    Return $b
EndFunc   ;==>_Min

; "2026-12-06 10:15:30" -> "06.12.2026 10:15" (date format of the active language)
Func _FmtTime($sIso, $bSeconds = False)
    Local $a = StringRegExp($sIso, '^(\d{4})-(\d{2})-(\d{2})\s+(\d{2}):(\d{2})(?::(\d{2}))?', 1)
    If @error Then Return $sIso
    Local $sDate = StringReplace(StringReplace(StringReplace($g_sDateFmt, "yyyy", $a[0]), "MM", $a[1]), "dd", $a[2])
    Local $s = $sDate & " " & $a[3] & ":" & $a[4]
    If $bSeconds And UBound($a) > 5 Then $s &= ":" & $a[5]
    Return $s
EndFunc   ;==>_FmtTime

; Current local time as "yyyy-MM-dd HH:mm:ss" (format used in history and run data)
Func _NowIso()
    Return @YEAR & "-" & @MON & "-" & @MDAY & " " & @HOUR & ":" & @MIN & ":" & @SEC
EndFunc   ;==>_NowIso

; ===========================================================================
; Text helpers
; ===========================================================================
Func _HtmlEsc($s)
    $s = StringReplace(String($s), "&", "&amp;")
    $s = StringReplace($s, "<", "&lt;")
    $s = StringReplace($s, ">", "&gt;")
    $s = StringReplace($s, '"', "&quot;")
    Return $s
EndFunc   ;==>_HtmlEsc

; Cleans text for a CSV cell (semicolon separated).
Func _CsvClean($s)
    $s = StringReplace(String($s), ";", ",")
    $s = StringRegExpReplace($s, "[\r\n\t]+", " ")
    Return StringStripWS($s, 3)
EndFunc   ;==>_CsvClean

; String usable as part of a file name.
Func _SafeFileName($s)
    $s = StringRegExpReplace($s, '[\\/:*?"<>|\s]+', "_")
    $s = StringRegExpReplace($s, '_+', "_")
    Return StringRegExpReplace($s, '^_|_$', "")
EndFunc   ;==>_SafeFileName

; First non-empty lines of a text, joined with " | " (for error messages).
Func _FirstLines($s, $iMax = 3)
    Local $a = StringSplit(StringStripCR($s), @LF)
    Local $sOut = "", $n = 0
    For $i = 1 To $a[0]
        Local $sL = StringStripWS($a[$i], 3)
        If $sL = "" Then ContinueLoop
        If $sOut <> "" Then $sOut &= " | "
        $sOut &= $sL
        $n += 1
        If $n >= $iMax Then ExitLoop
    Next
    Return $sOut
EndFunc   ;==>_FirstLines

; ===========================================================================
; Paths
; ===========================================================================
; Expands %VARIABLES% and makes relative paths relative to the program folder.
Func _ExpandPath($sPath)
    $sPath = StringStripWS($sPath, 3)
    If $sPath = "" Then Return ""
    Local $aVars = StringRegExp($sPath, '%([^%]+)%', 3)
    If Not @error Then
        For $i = 0 To UBound($aVars) - 1
            Local $sVal = EnvGet($aVars[$i])
            If $sVal <> "" Then $sPath = StringReplace($sPath, "%" & $aVars[$i] & "%", $sVal)
        Next
    EndIf
    ; absolute: "C:...", "\\server\..." or "\..." (root of the current drive)
    If Not StringRegExp($sPath, '^(?:[A-Za-z]:|\\)') Then $sPath = @ScriptDir & "\" & $sPath
    Return $sPath
EndFunc   ;==>_ExpandPath

; Folder part of a path (without trailing backslash)
Func _PathDir($sPath)
    Return StringRegExpReplace($sPath, '\\[^\\]*$', '')
EndFunc   ;==>_PathDir

; Does the folder exist? (also works for share roots such as \\server\share)
Func _DirExists($sPath)
    $sPath = StringRegExpReplace($sPath, '\\+$', '')
    If StringRegExp($sPath, '^[A-Za-z]:$') Then $sPath &= "\"
    If _WinAPI_PathIsDirectory($sPath) Then Return True
    Return StringInStr(FileGetAttrib($sPath), "D") > 0
EndFunc   ;==>_DirExists

; Searches a tool (iperf3.exe / diskspd.exe), preferably in its own subfolder:
;   1. configured path (file or folder)
;   2. tools\iperf3\iperf3.exe or tools\diskspd\diskspd.exe
;   3. tools\diskspd\<architecture>\diskspd.exe (extracted DiskSpd release)
;   4. older/alternative locations: tools\, tools\<architecture>\, program folder, ..\tools\, working folder
;   5. PATH
; Returns the full path or "" (@error = 1).
Func _FindTool($sCfgPath, $sExe)
    If $sCfgPath <> "" Then
        Local $sP = _ExpandPath($sCfgPath)
        If FileExists($sP) And Not _DirExists($sP) Then Return $sP
        If _DirExists($sP) And FileExists($sP & "\" & $sExe) Then Return $sP & "\" & $sExe
    EndIf
    Local $sArch = "amd64"
    If @OSArch = "X86" Then $sArch = "x86"
    If @OSArch = "ARM64" Then $sArch = "ARM64"
    Local $sBase = StringTrimRight($sExe, 4)
    Local $aCand[7] = [ _
            @ScriptDir & "\tools\" & $sBase & "\" & $sExe, _
            @ScriptDir & "\tools\" & $sBase & "\" & $sArch & "\" & $sExe, _
            @ScriptDir & "\tools\" & $sExe, _
            @ScriptDir & "\tools\" & $sArch & "\" & $sExe, _
            @ScriptDir & "\" & $sExe, _
            @ScriptDir & "\..\tools\" & $sExe, _
            @WorkingDir & "\" & $sExe]
    For $i = 0 To UBound($aCand) - 1
        If FileExists($aCand[$i]) Then Return $aCand[$i]
    Next
    Local $aPath = StringSplit(EnvGet("PATH"), ";")
    For $i = 1 To $aPath[0]
        Local $sDir = StringRegExpReplace(StringStripWS($aPath[$i], 3), '\\+$', '')
        If $sDir <> "" And FileExists($sDir & "\" & $sExe) Then Return $sDir & "\" & $sExe
    Next
    Return SetError(1, 0, "")
EndFunc   ;==>_FindTool

; ===========================================================================
; Base64 (for the chart embedded in the HTML report)
; ===========================================================================
Func _Base64Encode($bData)
    Local $iLen = BinaryLen($bData)
    If $iLen = 0 Then Return ""
    Local $tIn = DllStructCreate("byte[" & $iLen & "]")
    DllStructSetData($tIn, 1, $bData)
    ; CRYPT_STRING_BASE64 (0x1) | CRYPT_STRING_NOCRLF (0x40000000)
    Local $aRet = DllCall("crypt32.dll", "bool", "CryptBinaryToStringW", "struct*", $tIn, "dword", $iLen, _
            "dword", 0x40000001, "ptr", 0, "dword*", 0)
    If @error Or Not $aRet[0] Then Return SetError(1, 0, "")
    Local $iChars = $aRet[5]
    Local $tOut = DllStructCreate("wchar[" & $iChars & "]")
    $aRet = DllCall("crypt32.dll", "bool", "CryptBinaryToStringW", "struct*", $tIn, "dword", $iLen, _
            "dword", 0x40000001, "struct*", $tOut, "dword*", $iChars)
    If @error Or Not $aRet[0] Then Return SetError(2, 0, "")
    Return DllStructGetData($tOut, 1)
EndFunc   ;==>_Base64Encode

; ===========================================================================
; Access to the run data ($g_mRun) without errors for missing keys
; ===========================================================================
Func _RunGet($sKey, $vDefault = "")
    If MapExists($g_mRun, $sKey) Then Return $g_mRun[$sKey]
    Return $vDefault
EndFunc   ;==>_RunGet

Func _RunSet($sKey, $vVal)
    $g_mRun[$sKey] = $vVal
EndFunc   ;==>_RunSet

Func _RunReset()
    Local $mEmpty[]
    $g_mRun = $mEmpty
EndFunc   ;==>_RunReset

; ===========================================================================
; Result list
; ===========================================================================
Func _Res_Clear()
    ReDim $g_aResults[0][$R_COUNT]
EndFunc   ;==>_Res_Clear

; Appends a result record (fields see CCNSC_Globals.au3). $iSkip is only stored for failed results.
; Returns the index of the new record.
Func _Res_Add($iKind, $sName, $sShort, $fMbit, $fIops, $fLat, $vP1, $vP2, $vP3, $vP4, $sExtra, $bOk, $sErr, $sCmd, $iSkip = $SKIP_NONE)
    Local $n = UBound($g_aResults)
    ReDim $g_aResults[$n + 1][$R_COUNT]
    $g_aResults[$n][$R_KIND] = $iKind
    $g_aResults[$n][$R_NAME] = $sName
    $g_aResults[$n][$R_SHORT] = $sShort
    $g_aResults[$n][$R_MBIT] = Number($fMbit)
    $g_aResults[$n][$R_IOPS] = Number($fIops)
    $g_aResults[$n][$R_LAT] = Number($fLat)
    $g_aResults[$n][$R_P1] = Number($vP1)
    $g_aResults[$n][$R_P2] = Number($vP2)
    $g_aResults[$n][$R_P3] = Number($vP3)
    $g_aResults[$n][$R_P4] = Number($vP4)
    $g_aResults[$n][$R_EXTRA] = $sExtra
    $g_aResults[$n][$R_OK] = ($bOk = True)
    $g_aResults[$n][$R_ERR] = $sErr
    $g_aResults[$n][$R_CMD] = $sCmd
    $g_aResults[$n][$R_SKIP] = $SKIP_NONE
    If Not ($bOk = True) Then $g_aResults[$n][$R_SKIP] = Int($iSkip)
    Return $n
EndFunc   ;==>_Res_Add

; Real error? ("not measured" is a note and does not count)
Func _Res_IsError($i)
    Return Not $g_aResults[$i][$R_OK] And $g_aResults[$i][$R_SKIP] = $SKIP_NONE
EndFunc   ;==>_Res_IsError

; Is the result a random-access DiskSpd test?
Func _Res_IsRandom($i)
    If $g_aResults[$i][$R_KIND] <> $KIND_DISK Then Return False
    Return ($g_aResults[$i][$R_P4] = $DT_RNDWRITE Or $g_aResults[$i][$R_P4] = $DT_RNDREAD)
EndFunc   ;==>_Res_IsRandom
