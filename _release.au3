; SPDX-License-Identifier: GPL-3.0-or-later
; Copyright (C) 2026 Markus Debus, CITRO Computer
;
; CCNetSpeedCheck – packaging script
; ===============================
; Creates the release archives:
;   release\<version>\CCNetSpeedCheck_<version>.zip   program package
;   release\<version>\SHA256SUMS.txt                  checksums
; The measuring tools (iperf3, DiskSpd) are NOT bundled: the DiskSpd binaries come with Microsoft
; license terms that do not allow redistribution, so users download both tools themselves.
;
; Procedure:
;   1. generate include\CCNSC_LangData.au3 from lang\*.lng (_genlang.au3)
;   2. Au3Check and tests (tests\CCNSC_Tests.au3)
;   3. compile – preferably with AutoIt3Wrapper (icon + version resources from the directives),
;      otherwise with Aut2exe (then without version resources, a warning is shown)
;   4. sign the EXE BEFORE packing, so that the ZIP and SHA256SUMS.txt contain the signed file:
;        - signing command from /sign=..., else from the environment variable CCNSC_SIGN,
;          else from _release.local.ini ([Release] Sign=...; not part of the repository)
;        - without a command the script pauses: sign the EXE manually, then click OK
;          (/nosign skips signing, e.g. for test builds)
;        - afterwards the script checks that the EXE carries an Authenticode signature
;   5. assemble the files
;   6. pack the ZIP archive (7-Zip, else tar.exe of Windows, else PowerShell) and write checksums
;
; Usage:  AutoIt3.exe _release.au3 [options]
;   /nozip          only assemble (folder release\<version>\staging\), do not pack
;   /nocompile      use an existing CCNetSpeedCheck.exe
;   /notests        skip Au3Check and tests
;   /sign="<command with %1>"   signing command, %1 = path of the EXE, e.g. /sign="AutoIt3.exe C:\Tools\SignFile.au3 %1"
;   /nosign         do not sign and do not pause (test builds; a warning is shown)
;   /out=<folder>   target folder instead of release\
;
; Exit codes: 0 = OK, 1 = error, 2 = warnings (packages created, but please check the output)
; The console output of this developer script is German.

#include <FileConstants.au3>
#include <MsgBoxConstants.au3>
#include <Crypt.au3>
#include <File.au3>
#include <Array.au3>
#include <WinAPIProc.au3>
#include <WinAPIHObj.au3>
#include <ProcessConstants.au3>

Opt("MustDeclareVars", 1)

Global Const $APP = "CCNetSpeedCheck"
Global Const $SRC = @ScriptDir & "\" & $APP & ".au3"
Global $g_iWarn = 0
Global $g_bZip = True, $g_bCompile = True, $g_bTests = True
Global $g_sSign = "", $g_bNoSign = False, $g_sOutRoot = @ScriptDir & "\release"

_ParseArgs()

; --- version from the directives -----------------------------------------------------------------
Global $g_sFileVer = _Directive("Res_Fileversion")
Global $g_sProdVer = _Directive("Res_ProductVersion")
If $g_sFileVer = "" Then _Fail("#AutoIt3Wrapper_Res_Fileversion nicht gefunden in " & $SRC)
If $g_sFileVer <> $g_sProdVer Then _Warn("Res_Fileversion (" & $g_sFileVer & ") und Res_ProductVersion (" & $g_sProdVer & ") unterscheiden sich.")
Global $g_sVer = _ShortVersion($g_sFileVer)
Global $g_sGlobVer = _ReadConst(@ScriptDir & "\include\CCNSC_Globals.au3", "CCNSC_VERSION_SRC")
If $g_sGlobVer <> "" And $g_sGlobVer <> $g_sVer Then _Warn("$CCNSC_VERSION_SRC (" & $g_sGlobVer & ") passt nicht zur Dateiversion (" & $g_sVer & ").")
If Not StringInStr(FileRead(@ScriptDir & "\CHANGELOG.md"), "[" & $g_sVer & "]") Then _Warn("CHANGELOG.md enthält keinen Abschnitt [" & $g_sVer & "].")

Global $g_sOut = $g_sOutRoot & "\" & $g_sVer
Global $g_sStage = $g_sOut & "\staging"
_Head($APP & " " & $g_sVer & " – Release nach " & $g_sOut)

; --- 1. language data -----------------------------------------------------------------------------
_Head("1. Sprachdaten erzeugen")
If _RunAu3(@ScriptDir & "\_genlang.au3") <> 0 Then _Fail("_genlang.au3 fehlgeschlagen.")

; --- 2. check ------------------------------------------------------------------------------------
If $g_bTests Then
    _Head("2. Au3Check und Tests")
    Global $sChk = _FindAutoItFile("Au3Check.exe")
    If $sChk = "" Then
        _Warn("Au3Check.exe nicht gefunden – Syntaxprüfung übersprungen.")
    Else
        Global $aChk[2] = [$SRC, @ScriptDir & "\tests\CCNSC_Tests.au3"]
        For $i = 0 To 1
            Global $sChkOut = _RunCapture('"' & $sChk & '" -q -d -w 1 -w 2 -w 3 -w 4 -w 5 -w 6 -w 7 "' & $aChk[$i] & '"')
            Global $iChk = @extended
            _Out("   " & StringRegExpReplace($aChk[$i], '^.*\\', '') & ": " & ($iChk = 0 ? "OK" : @CRLF & $sChkOut))
            If $iChk <> 0 Then _Fail("Au3Check meldet Fehler/Warnungen in " & $aChk[$i])
        Next
    EndIf
    If _RunAu3(@ScriptDir & "\tests\CCNSC_Tests.au3", "", "ERGEBNIS|FEHLER") <> 0 Then _Fail("Tests fehlgeschlagen – siehe tests\output\test_result.txt")
    _Out("   Tests bestanden.")
EndIf

; --- 3. compile --------------------------------------------------------------------------------
Global $g_sExe = @ScriptDir & "\" & $APP & ".exe"
If $g_bCompile Then
    _Head("3. Kompilieren")
    FileDelete($g_sExe)
    Global $sWrapper = _FindAutoItFile("SciTE\AutoIt3Wrapper\AutoIt3Wrapper.au3")
    If $sWrapper <> "" Then
        _Out("   AutoIt3Wrapper: " & $sWrapper)
        _RunAu3($sWrapper, '/NoStatus /in "' & $SRC & '"')
    Else
        Global $sA2E = _FindAutoItFile("Aut2Exe\Aut2exe.exe")
        If $sA2E = "" Then _Fail("Weder AutoIt3Wrapper (SciTE4AutoIt3) noch Aut2exe.exe gefunden.")
        _Warn("AutoIt3Wrapper nicht gefunden – kompiliere mit Aut2exe OHNE Versionsressourcen (Dateieigenschaften unvollständig). Für das offizielle Release SciTE4AutoIt3 installieren.")
        RunWait('"' & $sA2E & '" /in "' & $SRC & '" /out "' & $g_sExe & '" /icon "' & @ScriptDir & '\resources\' & $APP & '.ico" /x86 /nopack', @ScriptDir, @SW_HIDE)
    EndIf
    If Not FileExists($g_sExe) Then _Fail("Kompilieren fehlgeschlagen – " & $g_sExe & " fehlt.")
    _Out("   " & $g_sExe & " (" & Round(FileGetSize($g_sExe) / 1024) & " KB, Version " & FileGetVersion($g_sExe) & ")")
Else
    If Not FileExists($g_sExe) Then _Fail("/nocompile: " & $g_sExe & " fehlt.")
    _Out("   Verwende vorhandene EXE: " & $g_sExe)
EndIf

; --- 4. sign ------------------------------------------------------------------------------------
_Head("4. Signieren")
If $g_bNoSign Then
    _Warn("/nosign – die EXE wird nicht signiert (nur für Testpakete).")
ElseIf _IsSigned($g_sExe) Then
    _Out("   EXE ist bereits signiert (z. B. durch #AutoIt3Wrapper_Run_After).")
Else
    If $g_sSign = "" Then $g_sSign = EnvGet("CCNSC_SIGN")
    If $g_sSign = "" Then $g_sSign = IniRead(@ScriptDir & "\_release.local.ini", "Release", "Sign", "")
    If $g_sSign <> "" Then
        _Out("   " & StringReplace($g_sSign, "%1", '"' & $g_sExe & '"'))
        Global $iSig = RunWait(StringReplace($g_sSign, "%1", '"' & $g_sExe & '"'), @ScriptDir)
        If $iSig <> 0 Then _Fail("Signierbefehl endete mit Code " & $iSig)
    ElseIf Not _IsSigned($g_sExe) Then
        ; no command configured: pause so that the EXE can be signed manually before it is packed
        Global $iAns = MsgBox(BitOR($MB_OKCANCEL, $MB_ICONINFORMATION, $MB_TOPMOST), $APP & " – Release", _
                "Bitte jetzt die EXE signieren:" & @CRLF & @CRLF & $g_sExe & @CRLF & @CRLF & _
                "Danach auf OK klicken – erst dann werden ZIP und Prüfsummen erstellt." & @CRLF & _
                "Abbrechen = Release abbrechen." & @CRLF & @CRLF & _
                "(Automatisch: /sign=""<Befehl mit %1>"", Umgebungsvariable CCNSC_SIGN oder" & @CRLF & _
                "_release.local.ini mit [Release] Sign=<Befehl mit %1>)")
        If $iAns <> $IDOK Then _Fail("Abgebrochen – EXE nicht signiert.")
    EndIf
    If Not _IsSigned($g_sExe) Then _Fail("Die EXE trägt keine Authenticode-Signatur: " & $g_sExe & @CRLF & "   (Testpaket ohne Signatur: /nosign)")
    _Out("   signiert: " & $g_sExe)
EndIf

; --- 5. assemble -------------------------------------------------------------------------------
_Head("5. Dateien zusammenstellen")
DirRemove($g_sStage, 1)
Global $g_sBase = $g_sStage & "\base\" & $APP
_Copy($g_sExe, $g_sBase & "\" & $APP & ".exe")
Global $aRootFiles[5] = ["CHANGELOG.md", "LICENSE", "NOTICE", "CCNetSpeedCheck.ini.example", "tools\README.md"]
For $f In $aRootFiles
    _Copy(@ScriptDir & "\" & $f, $g_sBase & "\" & $f)
Next
; README.md (English, default on GitHub) and README.<lang>.md for every further language
Global $aReadme = _FileListToArray(@ScriptDir, "README*.md", $FLTA_FILES)
If Not IsArray($aReadme) Then _Fail("README.md fehlt")
For $i = 1 To $aReadme[0]
    _Copy(@ScriptDir & "\" & $aReadme[$i], $g_sBase & "\" & $aReadme[$i])
Next
_CopyDir(@ScriptDir & "\docs", $g_sBase & "\docs")
_Copy(@ScriptDir & "\tools\README.de.md", $g_sBase & "\tools\README.de.md")
_Copy(@ScriptDir & "\tools\iperf3\README.txt", $g_sBase & "\tools\iperf3\README.txt")
_Copy(@ScriptDir & "\tools\diskspd\README.txt", $g_sBase & "\tools\diskspd\README.txt")
; Languages are embedded. The .lng files are only included as templates (the sub folder "templates" is not loaded),
; so that outdated copies do not override future corrections of the embedded texts.
Global $aLng = _FileListToArray(@ScriptDir & "\lang", "*.lng", $FLTA_FILES)
If Not IsArray($aLng) Then _Fail("Keine Sprachdateien in lang\")
For $i = 1 To $aLng[0]
    _Copy(@ScriptDir & "\lang\" & $aLng[$i], $g_sBase & "\lang\templates\" & $aLng[$i])
Next
_WriteText($g_sBase & "\lang\README.txt", _LangReadme())
_Out("   Programmpaket: " & _CountFiles($g_sBase) & " Dateien")

; --- 6. pack -------------------------------------------------------------------------------------
If $g_bZip Then
    _Head("6. ZIP-Archiv erstellen")
    Global $sZip1 = $g_sOut & "\" & $APP & "_" & $g_sVer & ".zip"
    _Zip($g_sStage & "\base", $APP, $sZip1)
    _WriteChecksums()
    DirRemove($g_sStage, 1)
Else
    _Out("   /nozip – zusammengestellte Dateien liegen in " & $g_sStage)
EndIf

_Head("Fertig" & ($g_iWarn ? " – " & $g_iWarn & " Warnung(en), bitte prüfen" : ""))
Global $aList = _FileListToArray($g_sOut, "*", $FLTA_FILES)
If IsArray($aList) Then
    For $i = 1 To $aList[0]
        _Out("   " & $aList[$i] & "  (" & Round(FileGetSize($g_sOut & "\" & $aList[$i]) / 1024) & " KB)")
    Next
EndIf
Exit ($g_iWarn ? 2 : 0)

Func _LangReadme()
    Return "Language files / Sprachdateien" & @CRLF & "==============================" & @CRLF & @CRLF & _
            "German, English, French, Spanish, Italian, Polish and Dutch are built into the program" & @CRLF & _
            "(templates in the subfolder templates\). The language follows Windows automatically and can be" & @CRLF & _
            "set under ""Settings -> Language"" or with /lang=<code>." & @CRLF & @CRLF & _
            "To add a language, copy templates\en.lng to THIS folder as <code>.lng (e.g. pt.lng), adjust the" & @CRLF & _
            "@ lines (@Code, @Name, @LangIds = primary Windows language ID in hex, number/date format) and" & @CRLF & _
            "translate the texts. Missing entries are shown in English. A .lng file of a built-in language in" & @CRLF & _
            "this folder overrides individual texts. Save files as UTF-8." & @CRLF & @CRLF & _
            "------------------------------------------------------------------------" & @CRLF & @CRLF & _
            "Deutsch, Englisch, Französisch, Spanisch, Italienisch, Polnisch und Niederländisch sind im Programm" & @CRLF & _
            "eingebettet (Vorlagen im Unterordner templates\). Die Sprache folgt automatisch Windows und" & @CRLF & _
            "lässt sich unter ""Einstellungen -> Sprache"" oder mit /lang=<code> festlegen." & @CRLF & @CRLF & _
            "Weitere Sprache hinzufügen: templates\en.lng als <code>.lng in DIESEN Ordner kopieren (z. B. pt.lng)," & @CRLF & _
            "die @-Zeilen anpassen und die Texte übersetzen. Fehlende Einträge werden englisch angezeigt." & @CRLF & _
            "Dateien als UTF-8 speichern." & @CRLF
EndFunc   ;==>_LangReadme

; =================================================================================================
; ZIP and checksums
; =================================================================================================
Func _Zip($sParent, $sFolder, $sZip)
    FileDelete($sZip)
    Local $s7z = ""
    Local $a7z[2] = [@ProgramFilesDir & "\7-Zip\7z.exe", EnvGet("ProgramW6432") & "\7-Zip\7z.exe"]
    For $p In $a7z
        If FileExists($p) Then $s7z = $p
    Next
    If $s7z <> "" Then
        RunWait('"' & $s7z & '" a -tzip -mx=9 "' & $sZip & '" "' & $sFolder & '"', $sParent, @SW_HIDE)
    ElseIf FileExists(@SystemDir & "\tar.exe") Then
        RunWait('"' & @SystemDir & '\tar.exe" -a -c -f "' & $sZip & '" "' & $sFolder & '"', $sParent, @SW_HIDE)
    Else
        RunWait('powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "Compress-Archive -Path ''' & $sParent & "\" & $sFolder & _
                ''' -DestinationPath ''' & $sZip & ''' -CompressionLevel Optimal -Force"', $sParent, @SW_HIDE)
    EndIf
    If Not FileExists($sZip) Then _Fail("ZIP konnte nicht erstellt werden: " & $sZip & @CRLF & "   (benötigt 7-Zip, tar.exe ab Windows 10 1803 oder PowerShell 5)")
    _Out("   " & StringRegExpReplace($sZip, '^.*\\', '') & "  (" & Round(FileGetSize($sZip) / 1024) & " KB)")
EndFunc   ;==>_Zip

Func _WriteChecksums()
    Local $aF = _FileListToArray($g_sOut, "*", $FLTA_FILES)
    If Not IsArray($aF) Then Return
    Local $s = ""
    _Crypt_Startup()
    For $i = 1 To $aF[0]
        If $aF[$i] = "SHA256SUMS.txt" Then ContinueLoop
        Local $h = _Crypt_HashFile($g_sOut & "\" & $aF[$i], $CALG_SHA_256)
        If @error Then
            _Warn("SHA-256 für " & $aF[$i] & " konnte nicht berechnet werden.")
            ContinueLoop
        EndIf
        $s &= StringLower(StringTrimLeft($h, 2)) & " *" & $aF[$i] & @LF
    Next
    _Crypt_Shutdown()
    If $s = "" Then Return
    Local $hF = FileOpen($g_sOut & "\SHA256SUMS.txt", $FO_OVERWRITE)
    FileWrite($hF, $s)
    FileClose($hF)
    _Out("   SHA256SUMS.txt")
EndFunc   ;==>_WriteChecksums

; =================================================================================================
; Helper functions
; =================================================================================================
Func _ParseArgs()
    For $i = 1 To $CmdLine[0]
        Local $sArg = $CmdLine[$i], $sVal = ""
        Local $iEq = StringInStr($sArg, "=")
        If $iEq Then
            $sVal = StringTrimLeft($sArg, $iEq)
            $sArg = StringLeft($sArg, $iEq - 1)
        EndIf
        Switch StringLower(StringRegExpReplace($sArg, '^[/-]+', ''))
            Case "nozip"
                $g_bZip = False
            Case "nocompile"
                $g_bCompile = False
            Case "notests"
                $g_bTests = False
            Case "sign"
                $g_sSign = $sVal
            Case "nosign"
                $g_bNoSign = True
            Case "out"
                $g_sOutRoot = StringRegExpReplace($sVal, '\\+$', '')
            Case Else
                _Fail("Unbekannte Option: " & $CmdLine[$i])
        EndSwitch
    Next
EndFunc   ;==>_ParseArgs

Func _Directive($sName)
    Local $a = StringRegExp(FileRead($SRC), '(?mi)^\s*#AutoIt3Wrapper_' & $sName & '\s*=\s*(\S+)\s*$', 1)
    If @error Then Return ""
    Return $a[0]
EndFunc   ;==>_Directive

Func _ReadConst($sFile, $sName)
    Local $a = StringRegExp(FileRead($sFile), '(?mi)\$' & $sName & '\s*=\s*"([^"]*)"', 1)
    If @error Then Return ""
    Return $a[0]
EndFunc   ;==>_ReadConst

; 1.2.0.0 -> 1.2.0 / 1.2.3.4 -> 1.2.3.4
Func _ShortVersion($s)
    Local $a = StringSplit($s, ".")
    If $a[0] = 4 And $a[4] = "0" Then Return $a[1] & "." & $a[2] & "." & $a[3]
    Return $s
EndFunc   ;==>_ShortVersion

; looks for a file relative to the AutoIt installation folder (registry, then folder of the interpreter)
Func _FindAutoItFile($sRel)
    Local $aDirs[3] = [RegRead("HKLM\SOFTWARE\Wow6432Node\AutoIt v3\AutoIt", "InstallDir"), _
            RegRead("HKLM\SOFTWARE\AutoIt v3\AutoIt", "InstallDir"), _
            StringRegExpReplace(@AutoItExe, '\\[^\\]+$', '')]
    For $d In $aDirs
        If $d <> "" And FileExists($d & "\" & $sRel) Then Return $d & "\" & $sRel
    Next
    Return ""
EndFunc   ;==>_FindAutoItFile

Func _RunAu3($sScript, $sArgs = "", $sKeep = "")
    Local $sExe = @AutoItExe
    If @Compiled Then $sExe = StringRegExpReplace(_FindAutoItFile("AutoIt3.exe"), '^$', 'AutoIt3.exe')
    Local $sOut = _RunCapture('"' & $sExe & '" /ErrorStdOut "' & $sScript & '" ' & $sArgs)
    Local $iRc = @extended
    ; optionally only print lines that match $sKeep (e.g. the result line of the tests)
    If $sKeep <> "" Then $sOut = _ArrayToString(StringRegExp($sOut, '(?m)^.*(?:' & $sKeep & ').*$', 3), @LF)
    $sOut = StringStripWS($sOut, 3)
    If $sOut <> "" Then _Out("   " & StringReplace($sOut, @LF, @LF & "   "))
    Return $iRc
EndFunc   ;==>_RunAu3

; Starts a process, reads stdout+stderr; @extended = exit code
Func _RunCapture($sCmd)
    Local $iPid = Run($sCmd, @ScriptDir, @SW_HIDE, $STDERR_MERGED)
    If $iPid = 0 Then Return SetExtended(-1, "")
    ; open the handle at once – after the process has ended ProcessWaitClose no longer returns a valid exit code
    Local $hProc = _WinAPI_OpenProcess($PROCESS_QUERY_LIMITED_INFORMATION, False, $iPid)
    Local $s = ""
    While 1
        $s &= StdoutRead($iPid)
        If @error Then ExitLoop
        Sleep(20)
    WEnd
    ProcessWaitClose($iPid)
    Local $iRc = -1
    If $hProc Then
        $iRc = _WinAPI_GetExitCodeProcess($hProc)
        _WinAPI_CloseHandle($hProc)
    EndIf
    Return SetExtended($iRc, StringStripCR($s))
EndFunc   ;==>_RunCapture

Func _Copy($sFrom, $sTo)
    If Not FileExists($sFrom) Then _Fail("Datei fehlt: " & $sFrom)
    If Not FileCopy($sFrom, $sTo, $FC_OVERWRITE + $FC_CREATEPATH) Then _Fail("Kopieren fehlgeschlagen: " & $sFrom & " -> " & $sTo)
EndFunc   ;==>_Copy

Func _CopyDir($sFrom, $sTo)
    If Not DirCopy($sFrom, $sTo, $FC_OVERWRITE) Then _Fail("Ordner kopieren fehlgeschlagen: " & $sFrom)
EndFunc   ;==>_CopyDir

Func _CountFiles($sDir)
    Local $a = _FileListToArrayRec($sDir, "*", $FLTAR_FILES, $FLTAR_RECUR)
    If Not IsArray($a) Then Return 0
    Return $a[0]
EndFunc   ;==>_CountFiles

Func _ReadText($sFile)
    Local $h = FileOpen($sFile, $FO_READ)
    Local $s = StringStripWS(FileRead($h), 2)
    FileClose($h)
    Return $s
EndFunc   ;==>_ReadText

Func _WriteText($sFile, $sText)
    Local $h = FileOpen($sFile, $FO_OVERWRITE + $FO_CREATEPATH + $FO_UTF8)
    If $h = -1 Then _Fail("Datei kann nicht geschrieben werden: " & $sFile)
    FileWrite($h, StringRegExpReplace($sText, '\r?\n', @CRLF))
    FileClose($h)
EndFunc   ;==>_WriteText

Func _Head($s)
    _Out("")
    _Out("== " & $s)
EndFunc   ;==>_Head

; True if the PE file contains an Authenticode signature (security directory of the optional header).
; Only checks the presence – Windows verifies validity when the file is used.
Func _IsSigned($sFile)
    Local $h = FileOpen($sFile, $FO_BINARY)
    If $h = -1 Then Return False
    Local $bHead = FileRead($h, 4096)
    FileClose($h)
    If BinaryLen($bHead) < 512 Then Return False
    Local $tBuf = DllStructCreate("byte[" & BinaryLen($bHead) & "]")
    DllStructSetData($tBuf, 1, $bHead)
    Local $pBase = DllStructGetPtr($tBuf)
    Local $iPE = DllStructGetData(DllStructCreate("dword", $pBase + 0x3C), 1)
    If $iPE <= 0 Or $iPE + 24 + 144 > BinaryLen($bHead) Then Return False
    If DllStructGetData(DllStructCreate("dword", $pBase + $iPE), 1) <> 0x4550 Then Return False ; "PE\0\0"
    Local $iOpt = $iPE + 24
    Local $iMagic = DllStructGetData(DllStructCreate("word", $pBase + $iOpt), 1)
    Local $iDirs = ($iMagic = 0x20B) ? $iOpt + 112 : $iOpt + 96 ; PE32+ : PE32
    ; data directory 4 = certificate table: [virtual address, size]
    Local $tSec = DllStructCreate("dword Addr;dword Size", $pBase + $iDirs + 4 * 8)
    Return DllStructGetData($tSec, "Size") > 0
EndFunc   ;==>_IsSigned

Func _Out($s)
    ConsoleWrite($s & @CRLF)
EndFunc   ;==>_Out

Func _Warn($s)
    $g_iWarn += 1
    ConsoleWrite("   WARNUNG: " & $s & @CRLF)
EndFunc   ;==>_Warn

Func _Fail($s)
    ConsoleWriteError(@CRLF & "FEHLER: " & $s & @CRLF)
    Exit 1
EndFunc   ;==>_Fail

