#include-once
; SPDX-License-Identifier: GPL-3.0-or-later
; Copyright (C) 2026 Markus Debus, CITRO Computer
;
; CCNetSpeedCheck – multilingual user interface
;
; * All languages in lang\*.lng are embedded in the program (include\CCNSC_LangData.au3,
;   generated from the .lng files by _genlang.au3), so the EXE also works without a lang folder.
; * Additional languages or corrections: files lang\<code>.lng next to the program. They are
;   loaded after the embedded texts and override or extend them key by key.
; * "auto" selects the language from the Windows display language (GetUserDefaultUILanguage);
;   languages without a translation fall back to English.
;
; Format of a .lng file (UTF-8):
;   ; comment
;   @Code=en              language code (file name without .lng)
;   @Name=English         display name in the selection list
;   @LangIds=09           primary Windows language IDs (hex), several separated by commas
;   @Decimal=.            decimal separator
;   @Thousands=,          thousands separator (may be a non-breaking space)
;   @DateFormat=yyyy-MM-dd   date format (tokens dd, MM, yyyy)
;   key=Text              %1, %2 … = placeholders, \n = line break

#include <FileConstants.au3>
#include "CCNSC_LangData.au3"

Global $g_mLangs[]              ; code -> map (key -> text; metadata keys start with "@")
Global $g_sLang = "de"          ; active language
Global $g_sDecSep = ",", $g_sThouSep = ".", $g_sDateFmt = "dd.MM.yyyy"

; Loads all languages and sets the active one ("auto" or a language code).
; Returns the active language code.
Func _Lang_Init($sSetting = "auto")
    Local $mEmpty[]
    $g_mLangs = $mEmpty
    ; embedded languages (generated from lang\*.lng, see _genlang.au3)
    Local $aData = _LangData_All()
    For $i = 0 To UBound($aData) - 1
        _Lang_Parse($aData[$i])
    Next
    ; files next to the program override/extend the embedded texts
    Local $aFiles = _Lang_ExternalFiles()
    For $i = 0 To UBound($aFiles) - 1
        _Lang_Parse(_Lang_ReadFile($aFiles[$i]), StringRegExpReplace($aFiles[$i], '^.*\\|\.lng$', ''))
    Next
    Local $sCode = StringLower(StringStripWS($sSetting, 3))
    If $sCode = "" Or $sCode = "auto" Or Not MapExists($g_mLangs, $sCode) Then $sCode = _Lang_Detect()
    _Lang_Set($sCode)
    Return $g_sLang
EndFunc   ;==>_Lang_Init

; Activates a loaded language (unknown codes -> English) and takes over its number/date formats.
Func _Lang_Set($sCode)
    If Not MapExists($g_mLangs, $sCode) Then $sCode = "en"
    $g_sLang = $sCode
    $g_sDecSep = _Lang_Meta("Decimal", ".")
    $g_sThouSep = _Lang_Meta("Thousands", ",")
    $g_sDateFmt = _Lang_Meta("DateFormat", "yyyy-MM-dd")
EndFunc   ;==>_Lang_Set

; Language matching the Windows display language
Func _Lang_Detect()
    Local $iLangId = 0
    Local $aRet = DllCall("kernel32.dll", "word", "GetUserDefaultUILanguage")
    If Not @error Then $iLangId = $aRet[0]
    If $iLangId = 0 Then $iLangId = Dec(@OSLang)
    Return _Lang_FromLangId($iLangId)
EndFunc   ;==>_Lang_Detect

; Language code for a Windows language ID (LANGID). The primary language (lower 10 bits) is
; compared with @LangIds of the language files, e.g. 0x0807 (German/Switzerland) -> de.
; Without a match: en.
Func _Lang_FromLangId($iLangId)
    Local $sPrimary = Hex(BitAND($iLangId, 0x3FF), 2)
    For $sCode In MapKeys($g_mLangs)
        Local $mL = $g_mLangs[$sCode]
        If Not MapExists($mL, "@LangIds") Then ContinueLoop
        If StringInStr("," & StringReplace($mL["@LangIds"], " ", "") & ",", "," & $sPrimary & ",") Then Return $sCode
    Next
    Return "en"
EndFunc   ;==>_Lang_FromLangId

; Parses the content of a language file and merges it into the loaded data.
; $sFallbackCode is used if the text has no @Code line. Returns the language code.
Func _Lang_Parse($sText, $sFallbackCode = "")
    Local $mNew = _Lang_ParseToMap($sText)
    Local $sCode = $sFallbackCode
    If MapExists($mNew, "@Code") Then $sCode = StringLower(StringStripWS($mNew["@Code"], 3))
    If $sCode = "" Then Return SetError(1, 0, "")
    Local $mTarget[]
    If MapExists($g_mLangs, $sCode) Then $mTarget = $g_mLangs[$sCode]
    For $sKey In MapKeys($mNew)
        $mTarget[$sKey] = $mNew[$sKey]
    Next
    $g_mLangs[$sCode] = $mTarget
    Return $sCode
EndFunc   ;==>_Lang_Parse

; Text of a language file -> map (key -> text). "\n" in texts becomes a line break.
Func _Lang_ParseToMap($sText)
    Local $aL = StringSplit(StringStripCR($sText), @LF)
    Local $mNew[]
    For $i = 1 To $aL[0]
        Local $sLine = $aL[$i]
        If StringStripWS($sLine, 3) = "" Or StringLeft(StringStripWS($sLine, 1), 1) = ";" Then ContinueLoop
        Local $iEq = StringInStr($sLine, "=")
        If $iEq < 2 Then ContinueLoop
        Local $sKey = StringStripWS(StringLeft($sLine, $iEq - 1), 3)
        Local $sVal = StringMid($sLine, $iEq + 1)
        If StringLeft($sKey, 1) <> "@" Then $sVal = StringReplace($sVal, "\n", @CRLF)
        $mNew[$sKey] = $sVal
    Next
    Return $mNew
EndFunc   ;==>_Lang_ParseToMap

Func _Lang_ReadFile($sFile)
    Local $hF = FileOpen($sFile, $FO_READ + $FO_UTF8)
    If $hF = -1 Then Return SetError(1, 0, "")
    Local $s = FileRead($hF)
    FileClose($hF)
    Return $s
EndFunc   ;==>_Lang_ReadFile

; Language files next to the program (lang\*.lng)
Func _Lang_ExternalFiles()
    Local $aOut[0]
    Local $sDir = @ScriptDir & "\lang"
    Local $hS = FileFindFirstFile($sDir & "\*.lng")
    If $hS = -1 Then Return $aOut
    While 1
        Local $sF = FileFindNextFile($hS)
        If @error Then ExitLoop
        ; FileFindFirstFile also matches 8.3 names (e.g. "de.lng.bak") – only take real *.lng files
        If StringRight($sF, 4) <> ".lng" Then ContinueLoop
        ReDim $aOut[UBound($aOut) + 1]
        $aOut[UBound($aOut) - 1] = $sDir & "\" & $sF
    WEnd
    FileClose($hS)
    Return $aOut
EndFunc   ;==>_Lang_ExternalFiles

; Text for a key (fallback: English, German, the key itself)
Func _T($sKey)
    Local $aTry[3] = [$g_sLang, "en", "de"]
    For $i = 0 To 2
        If Not MapExists($g_mLangs, $aTry[$i]) Then ContinueLoop
        Local $mL = $g_mLangs[$aTry[$i]]
        If MapExists($mL, $sKey) Then Return $mL[$sKey]
    Next
    Return $sKey
EndFunc   ;==>_T

; Text with placeholders %1 … %6. The placeholders are first replaced by markers, so a value
; that itself contains "%1" (e.g. a path with environment variables) is inserted unchanged.
Func _TF($sKey, $v1 = "", $v2 = "", $v3 = "", $v4 = "", $v5 = "", $v6 = "")
    Local $s = _T($sKey)
    Local $aV[6] = [$v1, $v2, $v3, $v4, $v5, $v6]
    For $i = 1 To 6
        $s = StringReplace($s, "%" & $i, Chr(1) & $i & Chr(2))
    Next
    For $i = 1 To 6
        $s = StringReplace($s, Chr(1) & $i & Chr(2), $aV[$i - 1])
    Next
    Return $s
EndFunc   ;==>_TF

; Metadata of the active language (@Name, @Decimal, …) without the "@"
Func _Lang_Meta($sName, $sDefault = "")
    If Not MapExists($g_mLangs, $g_sLang) Then Return $sDefault
    Local $mL = $g_mLangs[$g_sLang]
    If MapExists($mL, "@" & $sName) Then Return $mL["@" & $sName]
    Return $sDefault
EndFunc   ;==>_Lang_Meta

Func _Lang_Code()
    Return $g_sLang
EndFunc   ;==>_Lang_Code

; Available languages: 2D array [code, name], sorted by name
Func _Lang_List()
    Local $aKeys = MapKeys($g_mLangs)
    Local $aOut[UBound($aKeys)][2]
    For $i = 0 To UBound($aKeys) - 1
        Local $mL = $g_mLangs[$aKeys[$i]]
        $aOut[$i][0] = $aKeys[$i]
        $aOut[$i][1] = $aKeys[$i]
        If MapExists($mL, "@Name") Then $aOut[$i][1] = $mL["@Name"]
    Next
    ; simple sort by display name (only a handful of entries)
    For $i = 0 To UBound($aOut) - 2
        For $j = $i + 1 To UBound($aOut) - 1
            If $aOut[$j][1] < $aOut[$i][1] Then
                Local $t0 = $aOut[$i][0], $t1 = $aOut[$i][1]
                $aOut[$i][0] = $aOut[$j][0]
                $aOut[$i][1] = $aOut[$j][1]
                $aOut[$j][0] = $t0
                $aOut[$j][1] = $t1
            EndIf
        Next
    Next
    Return $aOut
EndFunc   ;==>_Lang_List

; Keys missing in a language compared with the reference language (for tests/translators)
Func _Lang_MissingKeys($sCode, $sRef = "de")
    Local $aOut[0]
    If Not MapExists($g_mLangs, $sCode) Or Not MapExists($g_mLangs, $sRef) Then Return $aOut
    Local $mL = $g_mLangs[$sCode], $mR = $g_mLangs[$sRef]
    For $sKey In MapKeys($mR)
        If StringLeft($sKey, 1) = "@" Then ContinueLoop
        If Not MapExists($mL, $sKey) Then
            ReDim $aOut[UBound($aOut) + 1]
            $aOut[UBound($aOut) - 1] = $sKey
        EndIf
    Next
    Return $aOut
EndFunc   ;==>_Lang_MissingKeys

; Keys whose placeholders (%1 … %9) differ from the reference language (for the self-test)
Func _Lang_PlaceholderErrors($sCode, $sRef = "de")
    Local $aOut[0]
    If Not MapExists($g_mLangs, $sCode) Or Not MapExists($g_mLangs, $sRef) Then Return $aOut
    Local $mL = $g_mLangs[$sCode], $mR = $g_mLangs[$sRef]
    For $sKey In MapKeys($mR)
        If StringLeft($sKey, 1) = "@" Or Not MapExists($mL, $sKey) Then ContinueLoop
        For $n = 1 To 9
            If (StringInStr($mR[$sKey], "%" & $n) > 0) <> (StringInStr($mL[$sKey], "%" & $n) > 0) Then
                ReDim $aOut[UBound($aOut) + 1]
                $aOut[UBound($aOut) - 1] = $sKey
                ExitLoop
            EndIf
        Next
    Next
    Return $aOut
EndFunc   ;==>_Lang_PlaceholderErrors

; Self-test helper: number of keys whose embedded text differs from the given .lng file
; (> 0 means include\CCNSC_LangData.au3 is outdated – run _genlang.au3).
Func _Lang_EmbeddedDiff($sCode, $sFile)
    Local $aData = _LangData_All()
    Local $mEmb[]
    For $i = 0 To UBound($aData) - 1
        Local $mTry = _Lang_ParseToMap($aData[$i])
        If MapExists($mTry, "@Code") And $mTry["@Code"] = $sCode Then
            $mEmb = $mTry
            ExitLoop
        EndIf
    Next
    Local $mFile = _Lang_ParseToMap(_Lang_ReadFile($sFile))
    If UBound(MapKeys($mEmb)) = 0 Then Return UBound(MapKeys($mFile))
    Local $iDiff = 0
    For $sKey In MapKeys($mFile)
        If Not MapExists($mEmb, $sKey) Then
            $iDiff += 1
        ElseIf Not ($mEmb[$sKey] == $mFile[$sKey]) Then
            $iDiff += 1
        EndIf
    Next
    Return $iDiff + _Max0(UBound(MapKeys($mEmb)) - UBound(MapKeys($mFile)))
EndFunc   ;==>_Lang_EmbeddedDiff

Func _Max0($i)
    Return ($i > 0) ? $i : 0
EndFunc   ;==>_Max0
