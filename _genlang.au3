; SPDX-License-Identifier: GPL-3.0-or-later
; Copyright (C) 2026 Markus Debus, CITRO Computer
;
; CCNetSpeedCheck – generates include\CCNSC_LangData.au3 from all files lang\*.lng
; (all languages are embedded in the program so that the EXE also runs without the lang\ folder).
; German and English are mandatory; every further .lng file in the folder lang\ is added automatically.
;
; The .lng files are the source of all texts – after changing one, run this script again
; (tests\CCNSC_Tests.au3 reports outdated embedded data).
;
; Usage: AutoIt3.exe _genlang.au3      (run automatically by _release.au3)
; Exit code 0 = OK, 1 = error

#include <FileConstants.au3>
#include <File.au3>

Opt("MustDeclareVars", 1)

Global $g_sDir = @ScriptDir & "\lang\"
Global $g_aFiles = _FileListToArray($g_sDir, "*.lng", $FLTA_FILES)
If Not IsArray($g_aFiles) Then
    ConsoleWriteError("Keine Sprachdateien in " & $g_sDir & @CRLF)
    Exit 1
EndIf

; order: de, en, then alphabetical
Global $g_aCodes[0]
_AddCode("de")
_AddCode("en")
_ArraySortSimple($g_aFiles)
For $i = 1 To $g_aFiles[0]
    _AddCode(StringTrimRight($g_aFiles[$i], 4))
Next

Global $g_sOut = "#include-once" & @CRLF & _
        "; SPDX-License-Identifier: GPL-3.0-or-later" & @CRLF & _
        "; Copyright (C) 2026 Markus Debus, CITRO Computer" & @CRLF & _
        ";" & @CRLF & _
        "; AUTOMATISCH ERZEUGT von _genlang.au3 aus lang\*.lng – nicht von Hand bearbeiten!" & @CRLF & @CRLF & _
        "; Liefert die Texte aller eingebetteten Sprachen (ein Eintrag je Sprache)" & @CRLF & _
        "Func _LangData_All()" & @CRLF & _
        "    Local $a[" & UBound($g_aCodes) & "]" & @CRLF
For $i = 0 To UBound($g_aCodes) - 1
    $g_sOut &= "    $a[" & $i & "] = _LangData_" & $g_aCodes[$i] & "()" & @CRLF
Next
$g_sOut &= "    Return $a" & @CRLF & "EndFunc   ;==>_LangData_All" & @CRLF & @CRLF

For $i = 0 To UBound($g_aCodes) - 1
    Global $sFile = $g_sDir & $g_aCodes[$i] & ".lng"
    Global $hF = FileOpen($sFile, $FO_READ + $FO_UTF8)
    If $hF = -1 Then
        ConsoleWriteError("Datei fehlt: " & $sFile & @CRLF)
        Exit 1
    EndIf
    Global $aL = StringSplit(StringStripCR(FileRead($hF)), @LF)
    FileClose($hF)
    Global $iCount = 0
    $g_sOut &= "Func _LangData_" & $g_aCodes[$i] & "()" & @CRLF & '    Local $s = ""' & @CRLF
    For $k = 1 To $aL[0]
        Global $sLine = $aL[$k]
        If StringStripWS($sLine, 3) = "" Or StringLeft(StringStripWS($sLine, 1), 1) = ";" Then ContinueLoop
        If Not StringInStr($sLine, "=") Then ContinueLoop
        $g_sOut &= '    $s &= "' & StringReplace($sLine, '"', '""') & '" & @LF' & @CRLF
        $iCount += 1
    Next
    $g_sOut &= "    Return $s" & @CRLF & "EndFunc   ;==>_LangData_" & $g_aCodes[$i] & @CRLF & @CRLF
    ConsoleWrite($g_aCodes[$i] & ": " & $iCount & " Einträge" & @CRLF)
Next

Global $hOut = FileOpen(@ScriptDir & "\include\CCNSC_LangData.au3", $FO_OVERWRITE + $FO_UTF8)
If $hOut = -1 Then
    ConsoleWriteError("include\CCNSC_LangData.au3 kann nicht geschrieben werden." & @CRLF)
    Exit 1
EndIf
FileWrite($hOut, $g_sOut)
FileClose($hOut)
ConsoleWrite("include\CCNSC_LangData.au3 erzeugt (" & UBound($g_aCodes) & " Sprachen)." & @CRLF)
Exit 0

; take the language code once (valid: e.g. de, fr, pt_br – it becomes part of a function name)
Func _AddCode($sCode)
    $sCode = StringLower($sCode)
    If Not StringRegExp($sCode, '^[a-z]{2,3}(_[a-z0-9]{2,8})?$') Then
        ConsoleWrite("Übersprungen (kein gültiger Sprachcode): " & $sCode & @CRLF)
        Return
    EndIf
    For $c In $g_aCodes
        If $c = $sCode Then Return
    Next
    ReDim $g_aCodes[UBound($g_aCodes) + 1]
    $g_aCodes[UBound($g_aCodes) - 1] = $sCode
EndFunc   ;==>_AddCode

; simple sort of a 1-based array (index 0 = count)
Func _ArraySortSimple(ByRef $a)
    For $i = 1 To $a[0] - 1
        For $j = $i + 1 To $a[0]
            If $a[$j] < $a[$i] Then
                Local $t = $a[$i]
                $a[$i] = $a[$j]
                $a[$j] = $t
            EndIf
        Next
    Next
EndFunc   ;==>_ArraySortSimple
