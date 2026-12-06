#include-once
; SPDX-License-Identifier: GPL-3.0-or-later
; Copyright (C) 2026 Markus Debus, CITRO Computer
;
; CCNetSpeedCheck – settings (INI file), measurement profiles and tool paths
;
; Location:
;   * If CCNetSpeedCheck.ini exists next to the program, the program runs "portable"
;     (INI, history and log in the program folder).
;   * Otherwise: %APPDATA%\CITRO Computer\CCNetSpeedCheck\
;
; All values are kept as strings in $g_mCfg (key "Section.Name") and read with _Cfg/_CfgInt/_CfgBool.

#include <FileConstants.au3>
#include "CCNSC_Globals.au3"
#include "CCNSC_Util.au3"
#include "CCNSC_Lang.au3"

Global $g_sIniFile = "", $g_sDataDir = "", $g_bPortable = False
Global $g_mCfg[]

; [section, key, default value]
Global Const $g_aCfgDef[][3] = [ _
        ["General", "Profile", "standard"], _
        ["General", "CfgVersion", "5"], _
        ["General", "Language", "auto"], _
        ["General", "ExpectedLink", "1000"], _
        ["General", "DoPing", "1"], _
        ["General", "DoIperf", "0"], _
        ["General", "DoDisk", "1"], _
        ["General", "LastHost", ""], _
        ["General", "LastShare", ""], _
        ["General", "AddrFamily", "auto"], _
        ["General", "LastUser", ""], _
        ["General", "RecentHosts", ""], _
        ["General", "AutoHistory", "1"], _
        ["General", "OpenReport", "1"], _
        ["General", "ShowMultiGig", "1"], _
        ["General", "ScaleMax", "0"], _
        ["General", "CsvDecimalComma", "1"], _
        ["General", "LogRaw", "1"], _
        ["General", "LogToFile", "0"], _
        ["Tools", "IPerfPath", ""], _
        ["Tools", "DiskSpdPath", ""], _
        ["IPerf", "Port", "5201"], _
        ["IPerf", "Duration", "10"], _
        ["IPerf", "Omit", "2"], _
        ["IPerf", "Streams", "4"], _
        ["IPerf", "Upload", "1"], _
        ["IPerf", "Download", "1"], _
        ["IPerf", "Protocol", "TCP"], _
        ["IPerf", "UdpBandwidth", "1000"], _
        ["IPerf", "Window", ""], _
        ["IPerf", "ConnectTimeout", "3000"], _
        ["IPerf", "ExtraArgs", ""], _
        ["DiskSpd", "FileSizeMB", "4096"], _
        ["DiskSpd", "Duration", "20"], _
        ["DiskSpd", "Warmup", "5"], _
        ["DiskSpd", "SeqBlockKB", "1024"], _
        ["DiskSpd", "SeqQueue", "8"], _
        ["DiskSpd", "SeqThreads", "1"], _
        ["DiskSpd", "RndBlockKB", "4"], _
        ["DiskSpd", "RndQueue", "32"], _
        ["DiskSpd", "RndThreads", "4"], _
        ["DiskSpd", "SeqWrite", "1"], _
        ["DiskSpd", "SeqRead", "1"], _
        ["DiskSpd", "RndWrite", "0"], _
        ["DiskSpd", "RndRead", "1"], _
        ["DiskSpd", "CacheMode", "0"], _
        ["DiskSpd", "RandomData", "1"], _
        ["DiskSpd", "DeleteFile", "1"], _
        ["DiskSpd", "MapDrive", "0"], _
        ["DiskSpd", "ExtraArgs", ""], _
        ["Ping", "Count", "10"], _
        ["Ping", "TimeoutMs", "1000"], _
        ["Rating", "Excellent", "85"], _
        ["Rating", "Good", "60"], _
        ["Rating", "Ok", "35"], _
        ["Rating", "TcpEfficiency", "95"]]

; Keys that are NOT reset by "Defaults" (entries, recent targets, tool paths, language)
Global Const $g_sCfgKeepOnReset = "|General.LastHost|General.LastShare|General.LastUser|General.RecentHosts|Tools.IPerfPath|Tools.DiskSpdPath|General.Language|"

; ---------------------------------------------------------------------------
; Measurement profiles – override individual settings during a measurement
; ---------------------------------------------------------------------------
Global Const $g_aProfileIds[4] = ["quick", "standard", "thorough", "custom"]
; Display names: language keys profile.<id>. "custom" has no overrides.
Global Const $g_aProfileVals[3] = [ _
        "IPerf.Duration=5|IPerf.Omit=1|DiskSpd.FileSizeMB=1024|DiskSpd.Duration=10|DiskSpd.Warmup=2|Ping.Count=5", _
        "IPerf.Duration=10|IPerf.Omit=2|DiskSpd.FileSizeMB=4096|DiskSpd.Duration=20|DiskSpd.Warmup=5|Ping.Count=10", _
        "IPerf.Duration=30|IPerf.Omit=3|DiskSpd.FileSizeMB=16384|DiskSpd.Duration=60|DiskSpd.Warmup=10|Ping.Count=30"]

; ===========================================================================
; Determines the data folder (portable or %APPDATA%) and loads the settings.
Func _Cfg_Init()
    If FileExists(@ScriptDir & "\" & $CCNSC_NAME & ".ini") Then
        $g_bPortable = True
        $g_sDataDir = @ScriptDir
    Else
        $g_bPortable = False
        $g_sDataDir = @AppDataDir & "\CITRO Computer\" & $CCNSC_NAME
        If Not FileExists($g_sDataDir) Then DirCreate($g_sDataDir)
    EndIf
    $g_sIniFile = $g_sDataDir & "\" & $CCNSC_NAME & ".ini"
    _Cfg_Load()
EndFunc   ;==>_Cfg_Init

; Reads all known keys from the INI file (missing keys get their default value).
Func _Cfg_Load()
    For $i = 0 To UBound($g_aCfgDef) - 1
        $g_mCfg[$g_aCfgDef[$i][0] & "." & $g_aCfgDef[$i][1]] = IniRead($g_sIniFile, $g_aCfgDef[$i][0], $g_aCfgDef[$i][1], $g_aCfgDef[$i][2])
    Next
    _Cfg_Migrate()
    _Cfg_ApplyLogFile()
EndFunc   ;==>_Cfg_Load

; Adapts older INI files to changed defaults (only values that still have the old default)
Func _Cfg_Migrate()
    If Not FileExists($g_sIniFile) Then Return
    Local $iVer = Int(IniRead($g_sIniFile, "General", "CfgVersion", "1"))
    If $iVer < 2 Then
        ; version 1 -> 2: expectation 1 Gbit/s instead of automatic, iperf3 off by default, share test on
        If _Cfg("General.ExpectedLink") = "0" Then _CfgSet("General.ExpectedLink", 1000)
        If _Cfg("General.DoIperf") = "1" Then _CfgSet("General.DoIperf", 0)
        If _Cfg("General.DoDisk") = "0" Then _CfgSet("General.DoDisk", 1)
    EndIf
    If $iVer < 3 Then
        ; version 2 -> 3: TCP net efficiency 95 % instead of 94 % (Windows without TCP timestamps reaches ≈ 949 Mbit/s per Gbit/s)
        If _Cfg("Rating.TcpEfficiency") = "94" Then _CfgSet("Rating.TcpEfficiency", 95)
    EndIf
    If $iVer < 4 Then
        ; version 3 -> 4: one target only; "\\server\share\folder" becomes target "server" + share "share\folder"
        Local $a = StringRegExp(_Cfg("General.LastShare"), '^\\\\([^\\]+)\\?(.*)$', 1)
        If Not @error Then
            Local $sHost = _Cfg("General.LastHost")
            If $sHost = "" Or $sHost = $a[0] Then
                _CfgSet("General.LastHost", $a[0])
                _CfgSet("General.LastShare", $a[1])
            EndIf
        EndIf
    EndIf
    If $iVer < 5 Then
        ; version 4 -> 5: no temporary drive letter by default (DiskSpd measures the UNC path directly;
        ; credentials use a connection without drive letter)
        If _Cfg("DiskSpd.MapDrive") = "1" Then _CfgSet("DiskSpd.MapDrive", 0)
    EndIf
    _CfgSet("General.CfgVersion", 5)
EndFunc   ;==>_Cfg_Migrate

; Writes all settings to the INI file. Returns False if a value could not be written.
Func _Cfg_Save()
    Local $bOk = True
    For $i = 0 To UBound($g_aCfgDef) - 1
        If Not IniWrite($g_sIniFile, $g_aCfgDef[$i][0], $g_aCfgDef[$i][1], _Cfg($g_aCfgDef[$i][0] & "." & $g_aCfgDef[$i][1])) Then $bOk = False
    Next
    If Not $bOk Then _Log(_TF("log.cfg.failed", $g_sIniFile), 2)
    Return $bOk
EndFunc   ;==>_Cfg_Save

; Resets all settings to their defaults except $g_sCfgKeepOnReset.
Func _Cfg_Reset()
    For $i = 0 To UBound($g_aCfgDef) - 1
        Local $sKey = $g_aCfgDef[$i][0] & "." & $g_aCfgDef[$i][1]
        If StringInStr($g_sCfgKeepOnReset, "|" & $sKey & "|") Then ContinueLoop
        $g_mCfg[$sKey] = $g_aCfgDef[$i][2]
    Next
    _Cfg_ApplyLogFile()
EndFunc   ;==>_Cfg_Reset

; Enables/disables the additional log file according to "General.LogToFile".
Func _Cfg_ApplyLogFile()
    If _CfgBool("General.LogToFile") Then
        $g_sLogFile = $g_sDataDir & "\" & $CCNSC_NAME & ".log"
    Else
        $g_sLogFile = ""
    EndIf
EndFunc   ;==>_Cfg_ApplyLogFile

; Raw value of a setting ("" for unknown keys)
Func _Cfg($sKey)
    If MapExists($g_mCfg, $sKey) Then Return $g_mCfg[$sKey]
    Return ""
EndFunc   ;==>_Cfg

Func _CfgSet($sKey, $vVal)
    $g_mCfg[$sKey] = String($vVal)
EndFunc   ;==>_CfgSet

Func _CfgInt($sKey)
    Return Int(_NumParse(_Cfg($sKey)))
EndFunc   ;==>_CfgInt

Func _CfgNum($sKey)
    Return _NumParse(_Cfg($sKey))
EndFunc   ;==>_CfgNum

Func _CfgBool($sKey)
    Return _CfgInt($sKey) <> 0
EndFunc   ;==>_CfgBool

Func _CfgDefault($sKey)
    For $i = 0 To UBound($g_aCfgDef) - 1
        If $g_aCfgDef[$i][0] & "." & $g_aCfgDef[$i][1] = $sKey Then Return $g_aCfgDef[$i][2]
    Next
    Return ""
EndFunc   ;==>_CfgDefault

; ---------------------------------------------------------------------------
; Profiles
; ---------------------------------------------------------------------------
Func _Profile_Index($sId)
    For $i = 0 To UBound($g_aProfileIds) - 1
        If $g_aProfileIds[$i] = $sId Then Return $i
    Next
    Return 1 ; unknown id -> standard
EndFunc   ;==>_Profile_Index

Func _Profile_Name($sId = Default)
    If $sId = Default Then $sId = _Cfg("General.Profile")
    Return _T("profile." & $g_aProfileIds[_Profile_Index($sId)])
EndFunc   ;==>_Profile_Name

; Effective value: value of the active profile if it defines the key, otherwise the setting.
Func _CfgEff($sKey)
    Local $iIdx = _Profile_Index(_Cfg("General.Profile"))
    If $iIdx < UBound($g_aProfileVals) Then
        Local $aM = StringRegExp("|" & $g_aProfileVals[$iIdx] & "|", "\|\Q" & $sKey & "\E=([^|]*)\|", 1)
        If Not @error Then Return $aM[0]
    EndIf
    Return _Cfg($sKey)
EndFunc   ;==>_CfgEff

Func _CfgEffInt($sKey)
    Return Int(_NumParse(_CfgEff($sKey)))
EndFunc   ;==>_CfgEffInt

; ---------------------------------------------------------------------------
; Tools and files
; ---------------------------------------------------------------------------
Func _Tool_IPerf()
    Local $s = _FindTool(_Cfg("Tools.IPerfPath"), "iperf3.exe")
    Return SetError(@error, 0, $s)
EndFunc   ;==>_Tool_IPerf

Func _Tool_DiskSpd()
    Local $s = _FindTool(_Cfg("Tools.DiskSpdPath"), "diskspd.exe")
    Return SetError(@error, 0, $s)
EndFunc   ;==>_Tool_DiskSpd

; History file (the name is kept for compatibility with existing data)
Func _History_File()
    Return $g_sDataDir & "\" & $CCNSC_NAME & "_Verlauf.csv"
EndFunc   ;==>_History_File
