; SPDX-License-Identifier: GPL-3.0-or-later
; Copyright (C) 2026 Markus Debus, CITRO Computer
;
; CCNetSpeedCheck – self test without network:
;   * parsing of iperf3 JSON (TCP, UDP, errors) and DiskSpd text (success, errors)
;   * number formatting, rating, command lines
;   * chart (PNG), HTML report, text summary, CSV export/import
;   * target/address family helpers, firewall helpers, all languages (complete and up to date)
; Usage: AutoIt3.exe tests\CCNSC_Tests.au3   – result in tests\output\test_result.txt

#include <FileConstants.au3>
#include "..\include\CCNSC_Globals.au3"
#include "..\include\CCNSC_Util.au3"
#include "..\include\CCNSC_Settings.au3"
#include "..\include\CCNSC_Rating.au3"
#include "..\include\CCNSC_IPerf.au3"
#include "..\include\CCNSC_DiskSpd.au3"
#include "..\include\CCNSC_Chart.au3"
#include "..\include\CCNSC_History.au3"
#include "..\include\CCNSC_Report.au3"
#include "..\include\CCNSC_Lang.au3"
#include "..\include\CCNSC_Runner.au3"
#include "..\include\CCNSC_Firewall.au3"

Opt("MustDeclareVars", 1)

Global $g_iTestOk = 0, $g_iFail = 0
Global $g_sOutDir = @ScriptDir & "\output"
Global $g_sResult = ""

DirCreate($g_sOutDir)
_Cfg_Init()
_Lang_Init("de")
_Cfg_Reset()
_CfgSet("General.Profile", "standard")
_Check("Standard-Erwartung 1 Gbit/s", _Cfg("General.ExpectedLink"), "1000")
_Check("Standard: kein temporärer Laufwerksbuchstabe", _Cfg("DiskSpd.MapDrive"), "0")
_Check("iperf3 standardmäßig aus", _CfgBool("General.DoIperf"), False)
_CfgSet("General.ExpectedLink", 0) ; the following tests check the automatic detection

; --- formatting ---------------------------------------------------------
_Check("FmtNum 1234567.891", _FmtNum(1234567.891, 2), "1.234.567,89")
_Check("FmtNum -5", _FmtNum(-5, 0), "-5")
_Check("FmtRate 940.26", _FmtRate(940.26), "940 Mbit/s")
_Check("FmtRate 9412", _FmtRate(9412), "9,41 Gbit/s")
_Check("FmtRate 45.67", _FmtRate(45.67), "45,7 Mbit/s")
_Check("FmtRate 10", _FmtRate(10), "10 Mbit/s")
_Check("FmtMBps 940", _FmtMBps(940), "118 MB/s")
_Check("FmtDuration 75", _FmtDuration(75), "1:15")
_Check("FmtTime", _FmtTime("2026-12-06 10:15:30"), "06.12.2026 10:15")
_Check("NumParse Komma", _NumParse("12,5"), 12.5)
_Check("SafeFileName", _SafeFileName("\\nas01\daten test"), "nas01_daten_test")

; --- iperf3 -------------------------------------------------------------
Global $a = _IPerf_Parse(_ReadSample("iperf_tcp.json"), False)
_Check("iperf TCP ok", $a[0], True)
_Check("iperf TCP Mbit", Round($a[1], 2), 940.26)
_Check("iperf TCP Retransmits", $a[2], 3)
_Check("iperf TCP Sender", Round($a[6], 2), 942.01)
_Check("iperf Version", $a[7], "iperf 3.17.1")
$a = _IPerf_Parse(_ReadSample("iperf_udp.json"), True)
_Check("iperf UDP ok", $a[0], True)
_Check("iperf UDP Mbit", Round($a[1], 2), 99.99)
_Check("iperf UDP Jitter", $a[3], 0.0412)
_Check("iperf UDP Verlust", $a[4], 0.139)
$a = _IPerf_Parse(_ReadSample("iperf_error.json"), False)
_Check("iperf Fehler ok=False", $a[0], False)
_Check("iperf Fehlertext", StringLeft($a[5], 26), "unable to connect to serve")
_Check("iperf Verbindungsfehler erkannt", _IPerf_IsConnError($a[5]), True)
_Check("iperf FriendlyError", StringLeft(_IPerf_FriendlyError($a[5], "nas01", 5201), 46), "Gerät nas01 erreichbar, aber auf Port 5201 lau")
$a = _IPerf_Parse("", False)
_Check("iperf leer", $a[0], False)
_CfgSet("IPerf.Streams", 4)
_Check("iperf Args TCP", _IPerf_BuildArgs("nas01", True), "-c nas01 -p 5201 -t 10 -O 2 -P 4 -R --connect-timeout 3000 -J")
_CfgSet("IPerf.Protocol", "UDP")
_Check("iperf Args UDP", _IPerf_BuildArgs("nas01", False), "-c nas01 -p 5201 -t 10 -O 2 -P 4 -u -b 250M --connect-timeout 3000 -J")
_CfgSet("IPerf.Protocol", "TCP")

; --- DiskSpd ------------------------------------------------------------
$a = _DiskSpd_Parse(_ReadSample("diskspd_seqread.txt"))
_Check("DiskSpd ok", $a[0], True)
_Check("DiskSpd MiB/s", $a[1], 111.6)
_Check("DiskSpd IOPS", $a[2], 111.6)
_Check("DiskSpd Latenz", $a[3], 71.634)
_Check("DiskSpd StdAbw", $a[4], 10.217)
$a = _DiskSpd_Parse(_ReadSample("diskspd_error.txt"))
_Check("DiskSpd Fehler ok=False", $a[0], False)
_Check("DiskSpd Fehlertext", StringLeft($a[5], 19), "Error opening file:")
_Check("DiskSpd Args SeqWrite", _DiskSpd_BuildArgs("Z:\t.dat", $DT_SEQWRITE, True), '-c4096M -d20 -W5 -b1024K -o8 -t1 -s -w100 -Sh -Z2048K -L "Z:\t.dat"')
_Check("DiskSpd Args RndRead", _DiskSpd_BuildArgs("Z:\t.dat", $DT_RNDREAD, False), '-d20 -W5 -b4K -o32 -t4 -r -w0 -Sh -L "Z:\t.dat"')
_CfgSet("General.Profile", "quick")
_Check("Profil Schnell überschreibt Dauer", _CfgEffInt("DiskSpd.Duration"), 10)
_CfgSet("General.Profile", "standard")

; --- sample measurement ------------------------------------------------
_RunReset()
_RunSet("RunID", "20261206101530")
_RunSet("Time", "2026-12-06 10:15:30")
_RunSet("Computer", "PC01")
_RunSet("Host", "nas01")
_RunSet("IP", "192.168.10.5")
_RunSet("Share", "\\nas01\daten\test")
_RunSet("LinkMbit", 1000)
_RunSet("LinkName", "Intel(R) Ethernet Connection I219-V (Ethernet)")
_RunSet("Profile", "Standard")
_RunSet("Status", "done")
_RunSet("Duration", 187)
_Res_Clear()
_Res_Add($KIND_PING, "Ping / Latenz", "Ping", 0, 0, 0.6, 0, 2, 0, 10, "min < 1 ms / max 2,0 ms · Verlust 0 % (10/10)", True, "", "Ping 192.168.10.5")
_Res_Add($KIND_NET, "Netzwerk Upload (dieser PC → Gerät)", "Upload (iperf3)", 940.26, 0, 0, 3, -1, -1, 0, "Retransmits: 3 · 4 Stream(s) · 10 s", True, "", "iperf3 -c nas01 -J")
_Res_Add($KIND_NET, "Netzwerk Download (Gerät → dieser PC)", "Download (iperf3)", 611.4, 0, 0, 1520, -1, -1, 1, "Retransmits: 1.520 · 4 Stream(s) · 10 s", True, "", "iperf3 -c nas01 -R -J")
_Res_Add($KIND_DISK, "Freigabe: Sequenziell schreiben (1M-Blöcke)", "Seq. Schreiben (1M)", 102.5 * $MIBPS_TO_MBIT, 102.5, 77.9, 102.5, 9.1, 1024, $DT_SEQWRITE, "102 IOPS · Ø Latenz 77,9 ms", True, "", "diskspd -w100")
_Res_Add($KIND_DISK, "Freigabe: Sequenziell lesen (1M-Blöcke)", "Seq. Lesen (1M)", 111.6 * $MIBPS_TO_MBIT, 111.6, 71.6, 111.6, 10.2, 1024, $DT_SEQREAD, "112 IOPS · Ø Latenz 71,6 ms", True, "", "diskspd -w0")
_Res_Add($KIND_DISK, "Freigabe: Zufällig lesen (4K-Blöcke)", "Zufällig Lesen (4K)", 38.2 * $MIBPS_TO_MBIT, 9779, 13.1, 38.2, 4.4, 4, $DT_RNDREAD, "9.779 IOPS · Ø Latenz 13,1 ms", True, "", "diskspd -r")
_Res_Add($KIND_DISK, "Freigabe: Zufällig schreiben (4K-Blöcke)", "Zufällig Schreiben (4K)", 0, 0, -1, 0, -1, 4, $DT_RNDWRITE, "", False, "Zugriff verweigert – Schreibrechte auf dem Zielordner prüfen.", "diskspd -r -w100")
_Rate_ComputeExpected()

; unreachable iperf3 server = note, not an error
_Res_Add($KIND_NET, "Netzwerk Upload", "Upload (iperf3)", 0, 0, 0, -1, -1, -1, 0, "", False, "Kein iperf3-Server auf nas01:5201 erreichbar – Netzwerkdurchsatz nicht gemessen.", "", $SKIP_NOSERVER)
_Check("Skip ist kein Fehler", _Res_IsError(UBound($g_aResults) - 1), False)
Global $aNS = _Rate_Notes()
_Check("Skip-Hinweis vorhanden", StringLeft($aNS[0], 20), "Kein iperf3-Server a")
_Check("Fehlerzähler ohne Skip", StringLeft($aNS[1], 22), "1 Messung(en) fehlgesc")
_GDIPlus_Startup()
_Chart_Init()
_Check("PNG mit Skip", _Chart_SavePng($g_sOutDir & "\chart_skip.png", 636, 620), True)
_GDIPlus_Shutdown()
ReDim $g_aResults[UBound($g_aResults) - 1][$R_COUNT]

_Check("Erwartung = Adapter", _Rate_Expected(), 1000)
_Check("Quelle", _RunGet("ExpectedSrc"), "adapter")
_Check("Quelle Text", _Rate_ExpSrcText(), "lokaler Adapter")
_Check("Prozent Upload", Round(_Rate_Percent(940.26)), 99)
_Check("Prozent 949,5 (SMB über Gigabit) -> 100", Round(_Rate_Percent(949.5)), 100)
_Check("Prozent 990 (bis 105 %) -> 100", Round(_Rate_Percent(990)), 100)
_Check("Prozent 1050 -> echter Wert", Round(_Rate_Percent(1050)), 111)
_Check("Stufe Upload", _Rate_ForResult(1), $RATE_EXCELLENT)
_Check("Stufe Download (611 = 65 %)", _Rate_ForResult(2), $RATE_GOOD)
_Check("Stufe Seq. Lesen (936 = 100 %)", _Rate_ForResult(4), $RATE_EXCELLENT)
_Check("Random ohne Bewertung", _Rate_ForResult(5), $RATE_NONE)
_Check("Headline = Upload", _Rate_HeadlineIndex(), 1)
_Check("Niveau 940", _Rate_ClassText(940.26), "Gigabit-Ethernet erreicht – 40 % von 2,5 Gbit/s")
_Check("Niveau 45", _Rate_ClassText(45), "Ethernet erreicht – 47 % von 100 Mbit/s")
Global $aN = _Rate_Notes()
_Check("Hinweise vorhanden (Fehler, Asymmetrie, Retransmits)", UBound($aN) >= 3, True)
For $i = 0 To UBound($aN) - 1
    _Out("   Hinweis: " & $aN[$i])
Next

; reference levels incl. 7.5 and 40 Gbit/s
Global $aRefsT = _Rate_Refs()
_Check("Referenzstufen mit Multi-Gig", UBound($aRefsT), 8)
_CfgSet("General.ShowMultiGig", 0)
$aRefsT = _Rate_Refs()
_Check("Referenzstufen ohne Multi-Gig", UBound($aRefsT), 5)
_CfgSet("General.ShowMultiGig", 1)
_Check("Niveau 5000", _Rate_ClassText(5000), "5-Gigabit-Ethernet erreicht – 70 % von 7,5 Gbit/s")
_Check("Niveau 9400", _Rate_ClassText(9400), "10-Gigabit-Ethernet erreicht – 25 % von 40 Gbit/s")
_Check("Niveau 38000", _Rate_ClassText(38000), "40-Gigabit-Ethernet erreicht")

; bottleneck detection: 10 Gbit/s adapter, measured 949 Mbit/s -> 1 Gbit/s segment
_RunSet("LinkMbit", 10000)
_Rate_ComputeExpected()
_Check("Engpass 1 Gbit/s erkannt", _Rate_Bottleneck(), 1000)
Global $aNB = _Rate_Notes()
_Check("Engpass-Hinweis zuerst", StringLeft($aNB[0], 49), "Die Messwerte entsprechen ziemlich genau 1 Gbit/s")
_RunSet("LinkMbit", 1000)
_Rate_ComputeExpected()
_Check("Kein Engpass bei passender Erwartung", _Rate_Bottleneck(), 0)

; tool search: tools\iperf3\ takes precedence over tools\
DirCreate(@ScriptDir & "\tools\iperf3")
FileWrite(@ScriptDir & "\tools\iperf3.exe", "x")
FileWrite(@ScriptDir & "\tools\iperf3\iperf3.exe", "x")
_Check("Suche bevorzugt tools\iperf3", _FindTool("", "iperf3.exe"), @ScriptDir & "\tools\iperf3\iperf3.exe")
FileDelete(@ScriptDir & "\tools\iperf3\iperf3.exe")
_Check("Suche Ausweichort tools\", _FindTool("", "iperf3.exe"), @ScriptDir & "\tools\iperf3.exe")
DirCreate(@ScriptDir & "\tools\diskspd\amd64")
FileWrite(@ScriptDir & "\tools\diskspd\amd64\diskspd.exe", "x")
_Check("Suche tools\diskspd\amd64", _FindTool("", "diskspd.exe"), @ScriptDir & "\tools\diskspd\amd64\diskspd.exe")
DirRemove(@ScriptDir & "\tools", 1)

; estimate without adapter
Global $fSaveLink = _RunGet("LinkMbit")
_RunSet("LinkMbit", 0)
_Rate_ComputeExpected()
_Check("Erwartung geschätzt", _Rate_Expected(), 1000)
_RunSet("LinkMbit", $fSaveLink)
_Rate_ComputeExpected()

; --- chart / reports ----------------------------------------------------
_GDIPlus_Startup()
_Chart_Init()
_Out("Schriftart Diagramm: " & $g_sChartFont)
_Check("PNG GUI-Größe", _Chart_SavePng($g_sOutDir & "\chart_gui.png", 636, 620), True)
_Check("PNG Exportgröße", _Chart_SavePng($g_sOutDir & "\chart_export.png", 980, 700), True)
_RunSet("LinkMbit", 10000)
_Rate_ComputeExpected()
_Check("PNG Engpass", _Chart_SavePng($g_sOutDir & "\chart_bottleneck.png", 636, 620), True)
_RunSet("LinkMbit", 1000)
_Rate_ComputeExpected()
_Check("HTML-Bericht", _Report_SaveHtml($g_sOutDir & "\bericht.html", "1.0.0-test"), True)
Global $hF = FileOpen($g_sOutDir & "\zusammenfassung.txt", $FO_OVERWRITE + $FO_UTF8)
FileWrite($hF, _Report_SummaryText("1.0.0-test"))
FileClose($hF)

; empty chart (initial state)
Global $aSaveRes = $g_aResults
Global $mSaveRun = $g_mRun
_Res_Clear()
_RunReset()
_Check("PNG leer", _Chart_SavePng($g_sOutDir & "\chart_empty.png", 636, 620), True)
$g_aResults = $aSaveRes
$g_mRun = $mSaveRun

; measurement above 10 Gbit/s (scale up to 100 G) and without multi-gig lines
_Res_Clear()
_RunSet("LinkMbit", 25000)
_Res_Add($KIND_NET, "Netzwerk Download (Gerät → dieser PC)", "Download (iperf3)", 21950, 0, 0, 0, -1, -1, 1, "Retransmits: 0", True, "", "")
_CfgSet("General.ShowMultiGig", 0)
_Rate_ComputeExpected()
_Check("PNG 25G", _Chart_SavePng($g_sOutDir & "\chart_25g.png", 636, 620), True)
_CfgSet("General.ShowMultiGig", 1)
_CfgSet("General.ScaleMax", 5)
$g_aResults = $aSaveRes
_RunSet("LinkMbit", 1000)
_Rate_ComputeExpected()
_Check("PNG Skala 100G", _Chart_SavePng($g_sOutDir & "\chart_scale100g.png", 636, 620), True)
_CfgSet("General.ScaleMax", 0)
_CfgSet("General.ShowMultiGig", 1)
$g_aResults = $aSaveRes
$g_mRun = $mSaveRun

; report parameters only for the tools used (no iperf3 parameters for a share-only measurement)
_Res_Clear()
_Res_Add($KIND_DISK, "Freigabe: Sequenziell lesen (1M-Blöcke)", "Seq. Lesen (1M)", 111.6 * $MIBPS_TO_MBIT, 111.6, 71.6, 111.6, 10.2, 1024, $DT_SEQREAD, "", True, "", "diskspd -w0")
Global $sRepDisk = $g_sOutDir & "\report_diskonly.html"
_Check("HTML nur Freigabe", _Report_SaveHtml($sRepDisk, "1.0.0-test"), True)
Global $sRepTxt = FileRead($sRepDisk)
_Check("Bericht ohne iperf3-Parameter", StringInStr($sRepTxt, _TF("rep.param.iperf", 10, 2, 4, "TCP", 5201)) = 0 And StringInStr($sRepTxt, ">iperf3<") = 0, True)
_Check("Bericht mit DiskSpd-Parametern", StringInStr($sRepTxt, ">DiskSpd<") > 0, True)
_Res_Clear()
_Res_Add($KIND_NET, "Netzwerk Download (Gerät → dieser PC)", "Download", 0, 0, 0, 0, -1, -1, 1, "", False, "kein Server", "", $SKIP_NOSERVER)
_Check("HTML iperf3 nicht gemessen", _Report_SaveHtml($sRepDisk, "1.0.0-test"), True)
$sRepTxt = FileRead($sRepDisk)
_Check("Bericht ohne Parameter bei nicht gemessenem iperf3", StringInStr($sRepTxt, ">iperf3<") = 0, True)
$g_aResults = $aSaveRes

; CSV export and re-import via the history
Global $sCsv = $g_sOutDir & "\export.csv"
FileDelete($sCsv)
_Check("CSV schreiben", _Hist_WriteCsv($sCsv, False), True)
Global $sHistBak = _History_File()
FileCopy($sCsv, $sHistBak, 1)
Global $aH = _Hist_Load()
_Check("CSV Zeilen", UBound($aH), UBound($aSaveRes))
_Check("CSV Mbit Upload", _NumParse($aH[1][$H_MBIT]), 940.26)
Global $bLoaded = _Hist_LoadRun($aH, "20261206101530")
_Check("Lauf geladen", $bLoaded, True)
_Check("Lauf Ergebnisse", UBound($g_aResults), UBound($aSaveRes))
_Check("Lauf Fehlerstatus", $g_aResults[6][$R_OK], False)
_Check("Lauf Erwartung", _Rate_Expected(), 1000)
FileDelete($sHistBak)

; --- target / address family----------------------------------------------
_Check("Ziel Hostname", _Net_TargetKind("wnas"), 0)
_Check("Ziel IPv4", _Net_TargetKind("192.168.118.118"), 4)
_Check("Ziel IPv6", _Net_TargetKind("2001:db8::5"), 6)
_Check("Ziel IPv6 Klammern+Zone", _Net_TargetKind("[fe80::1%12]"), 6)
_Check("Ziel leer", _Net_TargetKind("  "), -1)
_Check("Ziel aus UNC", _Net_CleanTarget("\\wnas\swap"), "wnas")
_Check("UNC-Host IPv6", _Net_UncHost("fe80::1%12"), "fe80--1s12.ipv6-literal.net")
_Check("Pfad Hostname", _Net_SharePath("wnas", "swap"), "\\wnas\swap")
_Check("Pfad IPv4", _Net_SharePath("192.168.118.118", "daten\test\"), "\\192.168.118.118\daten\test")
_Check("Pfad IPv6", _Net_SharePath("2001:db8::5", "daten"), "\\2001-db8--5.ipv6-literal.net\daten")
_Check("Pfad lokal", _Net_SharePath("wnas", "D:\Test\"), "D:\Test")
Global $sSrvT = ""
_Check("Freigabe aus UNC", _Net_ShareRel("\\wnas\swap\x", $sSrvT) & "|" & $sSrvT, "swap\x|wnas")
_Check("Freigabe relativ", _Net_ShareRel("\swap\", $sSrvT) & "|" & $sSrvT, "swap|")
_Check("Durchlauf IPv4-Adresse", _Runner_BuildPasses("10.1.2.3", "both") And UBound($g_aPass) = 1 And $g_aPass[0][1] = "10.1.2.3", True)
; IPv6 for localhost depends on the system (Windows: ::1, Wine/containers often without IPv6)
Global $aLoc = _Net_ResolveAll("localhost")
If $aLoc[1] = "" Then
    _Check("Durchlauf IPv6 fehlt", _Runner_BuildPasses("localhost", "6"), False)
Else
    _Check("Durchlauf IPv6 localhost", _Runner_BuildPasses("localhost", "6") And $g_aPass[0][1] = $aLoc[1] And $g_aPass[0][0] = "IPv6", True)
EndIf
_Check("Durchlauf IPv4 localhost", _Runner_BuildPasses("localhost", "4") And $g_aPass[0][1] = "127.0.0.1" And $g_aPass[0][0] = "IPv4", True)
_Check("Durchlauf automatisch", _Runner_BuildPasses("localhost", "auto") And $g_aPass[0][1] = "localhost" And $g_aPass[0][2] = "", True)
_Check("Dauer 2 Durchläufe", _Runner_Estimate(True, False, False, 2), 2 * _Runner_Estimate(True, False, False, 1))
ReDim $g_aPass[0][3]

; --- firewall helpers -----------------------------------------------------
_Check("FW Port Bereich", _Fw_PortMatch("80, 5000-5300", 5201), True)
_Check("FW Port Liste", _Fw_PortMatch("80,443", 5201), False)
_Check("FW Port alle", _Fw_PortMatch("*", 5201), True)
_Check("FW Profile", _Fw_ProfileNames(6), "Privat, Öffentlich")

; --- English ------------------------------------------------------------
$g_aResults = $aSaveRes
$g_mRun = $mSaveRun
_Lang_Init("en")
_Check("EN Sprache aktiv", _Lang_Code(), "en")
Global $aMiss = _Lang_MissingKeys("en", "de")
_Check("EN keine fehlenden Schlüssel", UBound($aMiss), 0)
For $i = 0 To UBound($aMiss) - 1
    _Out("   fehlt in en: " & $aMiss[$i])
Next
_Check("EN FmtNum", _FmtNum(1234567.891, 2), "1,234,567.89")
_Check("EN FmtRate 2500", _FmtRate(2500), "2.5 Gbit/s")
_Check("EN FmtTime", _FmtTime("2026-12-06 10:15:30"), "2026-12-06 10:15")
_Check("EN Niveau", _Rate_ClassText(940.26), "Gigabit Ethernet reached – 40 % of 2.5 Gbit/s")
_Check("EN Bewertung", _RateName($RATE_GOOD), "Good")
_Check("EN Profil", _Profile_Name("thorough"), "Thorough")
_Check("EN Quelle", _Rate_ExpSrcText(), "local adapter")
_Check("EN Platzhalter", _TF("chart.expected", "1 Gbit/s", "preset", "940 Mbit/s"), "Expected: 1 Gbit/s (preset, net ≈ 940 Mbit/s)")
_Check("EN PNG", _Chart_SavePng($g_sOutDir & "\chart_en.png", 636, 620), True)
_Check("EN HTML-Bericht", _Report_SaveHtml($g_sOutDir & "\report_en.html", "1.0.0-test"), True)
$hF = FileOpen($g_sOutDir & "\summary_en.txt", $FO_OVERWRITE + $FO_UTF8)
FileWrite($hF, _Report_SummaryText("1.0.0-test"))
FileClose($hF)
_Check("Unbekannter Schlüssel -> Schlüssel", _T("gibt.es.nicht"), "gibt.es.nicht")
; unknown code -> language of Windows (as with "auto"; English if Windows has no translation)
_Check("Unbekannte Sprache -> Windows-Sprache", _Lang_Init("xx"), _Lang_Detect())
_Lang_Init("de")
_Check("DE zurück", _FmtRate(2500), "2,5 Gbit/s")

; --- all embedded languages ---------------------------------------------
Global $aLangs = _Lang_List()
_Check("Anzahl Sprachen >= 7", UBound($aLangs) >= 7, True)
For $iL = 0 To UBound($aLangs) - 1
    Global $sLc = $aLangs[$iL][0]
    _Lang_Init($sLc)
    _Check($sLc & " aktiv", _Lang_Code(), $sLc)
    Global $aM = _Lang_MissingKeys($sLc, "de")
    _Check($sLc & " vollständig", UBound($aM), 0)
    For $j = 0 To UBound($aM) - 1
        _Out("   fehlt in " & $sLc & ": " & $aM[$j])
    Next
    Global $aP = _Lang_PlaceholderErrors($sLc, "de")
    _Check($sLc & " Platzhalter", UBound($aP), 0)
    For $j = 0 To UBound($aP) - 1
        _Out("   Platzhalter abweichend in " & $sLc & ": " & $aP[$j])
    Next
    If FileExists(@ScriptDir & "\..\lang\" & $sLc & ".lng") Then _
            _Check($sLc & " eingebettet = lang\" & $sLc & ".lng (sonst _genlang.au3 ausführen)", _Lang_EmbeddedDiff($sLc, @ScriptDir & "\..\lang\" & $sLc & ".lng"), 0)
    _Check($sLc & " Datumsformat", StringLen(_FmtTime("2026-12-06 10:15:30")), 16)
    _Check($sLc & " PNG", _Chart_SavePng($g_sOutDir & "\chart_" & $sLc & ".png", 636, 620), True)
    _Check($sLc & " HTML", _Report_SaveHtml($g_sOutDir & "\report_" & $sLc & ".html", "1.0.0-test"), True)
    _Out("   " & $sLc & ": " & _FmtNum(1234567.891, 2) & " · " & _FmtTime("2026-12-06 10:15:30") & " · " & _Rate_ClassText(940.26))
Next
_Lang_Init("fr")
_Check("FR Tausender", _FmtNum(1234567.891, 2), "1" & ChrW(160) & "234" & ChrW(160) & "567,89")
_Lang_Init("nl")
_Check("NL Datum", _FmtTime("2026-12-06 10:15:30"), "06-12-2026 10:15")
_Lang_Init("de")
Global $aIds[8][2] = [[0x0407, "de"], [0x0807, "de"], [0x0409, "en"], [0x040C, "fr"], [0x0C0A, "es"], [0x0410, "it"], [0x0415, "pl"], [0x0813, "nl"]]
For $j = 0 To UBound($aIds) - 1
    _Check("LANGID 0x" & Hex($aIds[$j][0], 4), _Lang_FromLangId($aIds[$j][0]), $aIds[$j][1])
Next
_Check("LANGID Russisch -> en", _Lang_FromLangId(0x0419), "en")
; --- changing the expectation afterwards re-rates the same results ---------
_Res_Clear()
_Res_Add($KIND_NET, "Netzwerk Upload (dieser PC → Gerät)", "Upload (iperf3)", 940.26, 0, 0, 3, -1, -1, 0, "", True, "", "iperf3")
_RunSet("LinkMbit", 10000)
_CfgSet("General.ExpectedLink", 1000)
_Rate_ComputeExpected()
_Check("Erwartung 1 Gbit/s -> 99 %", Round(_Rate_Percent(940.26)), 99)
_CfgSet("General.ExpectedLink", 10000)
_Rate_ComputeExpected()
_Check("Erwartung danach 10 Gbit/s -> 10 %", Round(_Rate_Percent(940.26)), 10)
_CfgSet("General.ExpectedLink", 0)
_Rate_ComputeExpected()
_Check("Erwartung danach automatisch = Adapter", _Rate_Expected() & "|" & _RunGet("ExpectedSrc"), "10000|adapter")
_CfgSet("General.ExpectedLink", 1000)

; --- settings migration of older INI files ------------------------------
Global $sIniSave = $g_sIniFile
$g_sIniFile = $g_sOutDir & "\migrate_v2.ini"
FileDelete($g_sIniFile)
IniWrite($g_sIniFile, "General", "CfgVersion", "2")
IniWrite($g_sIniFile, "General", "LastShare", "\\wnas\swap\test")
IniWrite($g_sIniFile, "Rating", "TcpEfficiency", "94")
IniWrite($g_sIniFile, "DiskSpd", "MapDrive", "1")
_Cfg_Load()
_Check("Migration TCP-Effizienz 95", _Cfg("Rating.TcpEfficiency"), "95")
_Check("Migration Ziel + Freigabe", _Cfg("General.LastHost") & "|" & _Cfg("General.LastShare"), "wnas|swap\test")
_Check("Migration kein Laufwerksbuchstabe", _Cfg("DiskSpd.MapDrive"), "0")
_Check("Migration Version", _Cfg("General.CfgVersion"), "5")
$g_sIniFile = $sIniSave

_GDIPlus_Shutdown()

_Out("")
_Out("ERGEBNIS: " & $g_iTestOk & " bestanden, " & $g_iFail & " fehlgeschlagen")
Global $hR = FileOpen($g_sOutDir & "\test_result.txt", $FO_OVERWRITE + $FO_UTF8)
FileWrite($hR, $g_sResult)
FileClose($hR)
Exit $g_iFail

; ---------------------------------------------------------------------------
Func _ReadSample($sName)
    Local $hS = FileOpen(@ScriptDir & "\samples\" & $sName, $FO_READ)
    Local $s = FileRead($hS)
    FileClose($hS)
    Return $s
EndFunc   ;==>_ReadSample

Func _Check($sName, $vGot, $vExp)
    If $vGot == $vExp Or (IsNumber($vGot) And IsNumber($vExp) And $vGot = $vExp) Or (IsBool($vExp) And $vGot = $vExp) Then
        $g_iTestOk += 1
        _Out("OK    " & $sName)
    Else
        $g_iFail += 1
        _Out("FEHLER " & $sName & @CRLF & "       erwartet: [" & $vExp & "]" & @CRLF & "       erhalten: [" & $vGot & "]")
    EndIf
EndFunc   ;==>_Check

Func _Out($s)
    $g_sResult &= $s & @CRLF
    ConsoleWrite($s & @CRLF)
EndFunc   ;==>_Out
