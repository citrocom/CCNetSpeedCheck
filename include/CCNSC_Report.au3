#include-once
; SPDX-License-Identifier: GPL-3.0-or-later
; Copyright (C) 2026 Markus Debus, CITRO Computer
;
; CCNetSpeedCheck – HTML report and text summary (clipboard)

#include <FileConstants.au3>
#include <File.au3>
#include "CCNSC_Globals.au3"
#include "CCNSC_Util.au3"
#include "CCNSC_Settings.au3"
#include "CCNSC_Rating.au3"
#include "CCNSC_DiskSpd.au3"
#include "CCNSC_Chart.au3"
#include "CCNSC_Lang.au3"

; ---------------------------------------------------------------------------
; Text summary (plain text with fixed-width columns, e.g. for tickets)
; ---------------------------------------------------------------------------
Func _Report_SummaryText($sVersion)
    Local $s = $CCNSC_NAME & " " & $sVersion & " – " & _T("rep.title") & @CRLF
    $s &= _Rep_Lbl("rep.time") & _FmtTime(_RunGet("Time"), True) & @CRLF
    $s &= _Rep_Lbl("rep.computer") & _RunGet("Computer") & @CRLF
    Local $sTarget = _RunGet("Host")
    If _RunGet("IP") <> "" And _RunGet("IP") <> $sTarget Then $sTarget &= " (" & _RunGet("IP") & ")"
    $s &= _Rep_Lbl("rep.target") & $sTarget & @CRLF
    If _RunGet("Share") <> "" Then $s &= _Rep_Lbl("rep.share") & _RunGet("Share") & @CRLF
    If Number(_RunGet("LinkMbit", 0)) > 0 Then $s &= _Rep_Lbl("rep.adapter") & _FmtRate(_RunGet("LinkMbit")) & " – " & _RunGet("LinkName") & @CRLF
    If _Rate_Expected() > 0 Then $s &= _Rep_Lbl("rep.expected") & _FmtRate(_Rate_Expected()) & " (" & _Rate_ExpSrcText() & ")" & @CRLF
    $s &= _Rep_Lbl("rep.profile") & _Run_ProfileText() & "   " & _T("rep.status") & ": " & _Run_StatusText() & @CRLF
    $s &= StringFormat("%s", "-----------------------------------------------------------------") & @CRLF
    For $i = 0 To UBound($g_aResults) - 1
        Local $sLine = StringFormat("%-30s", $g_aResults[$i][$R_SHORT])
        If $g_aResults[$i][$R_SKIP] Then
            $sLine &= _T("rep.notmeasured") & ": " & $g_aResults[$i][$R_ERR]
        ElseIf Not $g_aResults[$i][$R_OK] Then
            $sLine &= _T("log.error") & " " & $g_aResults[$i][$R_ERR]
        ElseIf $g_aResults[$i][$R_KIND] = $KIND_PING Then
            $sLine &= _T("rep.avg") & " " & _FmtPingMs($g_aResults[$i][$R_LAT]) & " (" & $g_aResults[$i][$R_EXTRA] & ")"
        Else
            $sLine &= StringFormat("%14s", _FmtRate($g_aResults[$i][$R_MBIT])) & StringFormat("%12s", _FmtMBps($g_aResults[$i][$R_MBIT]))
            Local $fPct = _Rate_Percent($g_aResults[$i][$R_MBIT])
            If _Res_IsRandom($i) Then
                $sLine &= "   " & $g_aResults[$i][$R_EXTRA]
            ElseIf $fPct >= 0 Then
                $sLine &= "   " & _FmtNum($fPct, 0) & " % – " & _RateName(_Rate_ForResult($i))
            EndIf
        EndIf
        $s &= $sLine & @CRLF
    Next
    Local $iHead = _Rate_HeadlineIndex()
    If $iHead >= 0 Then $s &= @CRLF & _TF("chart.level", "") & _Rate_ClassText($g_aResults[$iHead][$R_MBIT]) & @CRLF
    Local $aN = _Rate_Notes()
    If UBound($aN) > 0 Then
        $s &= @CRLF & _T("rep.notes") & ":" & @CRLF
        For $i = 0 To UBound($aN) - 1
            $s &= " - " & $aN[$i] & @CRLF
        Next
    EndIf
    Return $s
EndFunc   ;==>_Report_SummaryText

; ---------------------------------------------------------------------------
; HTML report (single file, chart embedded as PNG). Returns False on write errors.
; ---------------------------------------------------------------------------
Func _Report_SaveHtml($sFile, $sVersion)
    Local $sTmp = _TempFile(@TempDir, "ccnsc_", ".png")
    Local $sImg = ""
    If _Chart_SavePng($sTmp, 980, 700) Then
        Local $hF = FileOpen($sTmp, $FO_BINARY)
        If $hF <> -1 Then
            $sImg = _Base64Encode(FileRead($hF))
            FileClose($hF)
        EndIf
    EndIf
    FileDelete($sTmp)

    Local $sHost = _RunGet("Host")
    If $sHost = "" Then $sHost = _T("rep.localdrive")
    Local $h = '<!DOCTYPE html>' & @CRLF & '<html lang="' & _HtmlEsc(_Lang_Code()) & '"><head><meta charset="utf-8">' & @CRLF
    $h &= '<meta name="viewport" content="width=device-width, initial-scale=1">' & @CRLF
    $h &= '<title>' & _HtmlEsc(_T("rep.title")) & ' ' & _HtmlEsc($sHost) & ' – ' & _HtmlEsc(_FmtTime(_RunGet("Time"))) & '</title>' & @CRLF
    $h &= '<style>' & _Report_Css() & '</style></head><body><main>' & @CRLF
    $h &= '<header><div><h1>' & _HtmlEsc(_T("rep.title")) & ': ' & _HtmlEsc($sHost) & '</h1>'
    $h &= '<p class="sub">' & _HtmlEsc(_FmtTime(_RunGet("Time"), True)) & ' · ' & _HtmlEsc(_T("rep.createdwith")) & ' ' & $CCNSC_NAME & ' ' & _HtmlEsc($sVersion) & '</p></div>'
    Local $iHead = _Rate_HeadlineIndex()
    If $iHead >= 0 Then
        Local $iLvl = _Rate_ForResult($iHead)
        $h &= '<div class="verdict" style="background:' & $g_aRateHtml[$iLvl] & '">' & _HtmlEsc(_RateName($iLvl)) & '<span>' & _HtmlEsc(_FmtRate($g_aResults[$iHead][$R_MBIT])) & '</span></div>'
    EndIf
    $h &= '</header>' & @CRLF

    ; key data
    $h &= '<section><h2>' & _HtmlEsc(_T("rep.facts")) & '</h2><table class="kv">'
    $h &= _Report_KV(_T("rep.computer"), _RunGet("Computer"))
    Local $sTarget = _RunGet("Host")
    If _RunGet("IP") <> "" And _RunGet("IP") <> $sTarget Then $sTarget &= " (" & _RunGet("IP") & ")"
    If $sTarget <> "" Then $h &= _Report_KV(_T("rep.target"), $sTarget)
    If _RunGet("Share") <> "" Then $h &= _Report_KV(_T("rep.sharedrive"), _RunGet("Share"))
    If Number(_RunGet("LinkMbit", 0)) > 0 Then
        $h &= _Report_KV(_T("rep.localadapter"), _FmtRate(_RunGet("LinkMbit")) & " – " & _RunGet("LinkName"))
    ElseIf _RunGet("LinkName") <> "" Then
        $h &= _Report_KV(_T("rep.localadapter"), _RunGet("LinkName") & " (" & _T("rep.speedunknown") & ")")
    EndIf
    If _Rate_Expected() > 0 Then $h &= _Report_KV(_T("rep.expectedlink"), _TF("rep.expectedval", _FmtRate(_Rate_Expected()), _Rate_ExpSrcText(), _FmtRate(_Rate_Expected() * _Rate_Eff())))
    If $iHead >= 0 Then $h &= _Report_KV(_T("rep.level"), _Rate_ClassText($g_aResults[$iHead][$R_MBIT]))
    $h &= _Report_KV(_T("rep.profilestatus"), _Run_ProfileText() & " / " & _Run_StatusText())
    If Number(_RunGet("Duration", 0)) > 0 Then $h &= _Report_KV(_T("rep.duration"), _FmtDuration(_RunGet("Duration")))
    $h &= '</table></section>' & @CRLF

    If $sImg <> "" Then $h &= '<section><img class="chart" alt="' & _HtmlEsc(_T("rep.chart")) & '" src="data:image/png;base64,' & $sImg & '"></section>' & @CRLF

    ; results
    $h &= '<section><h2>' & _HtmlEsc(_T("rep.results")) & '</h2><table class="res"><thead><tr><th>' & _HtmlEsc(_T("rep.col.test")) & '</th><th class="r">' & _HtmlEsc(_T("rep.col.throughput")) & _
            '</th><th class="r">MB/s</th><th class="r">' & _HtmlEsc(_T("rep.col.share")) & '</th><th>' & _HtmlEsc(_T("rep.col.rating")) & '</th><th>' & _HtmlEsc(_T("rep.col.details")) & '</th></tr></thead><tbody>'
    For $i = 0 To UBound($g_aResults) - 1
        $h &= '<tr><td>' & _HtmlEsc($g_aResults[$i][$R_NAME]) & '</td>'
        If $g_aResults[$i][$R_SKIP] Then
            $h &= '<td class="r">–</td><td class="r">–</td><td class="r">–</td><td><span class="badge" style="background:' & $g_aRateHtml[$RATE_NONE] & '">' & _HtmlEsc(_T("rep.notmeasured")) & '</span></td><td class="no">' & _HtmlEsc($g_aResults[$i][$R_ERR]) & '</td></tr>'
            ContinueLoop
        EndIf
        If Not $g_aResults[$i][$R_OK] Then
            $h &= '<td class="r">–</td><td class="r">–</td><td class="r">–</td><td><span class="badge" style="background:' & $g_aRateHtml[$RATE_WEAK] & '">' & _HtmlEsc(_T("rep.error")) & '</span></td><td class="err">' & _HtmlEsc($g_aResults[$i][$R_ERR]) & '</td></tr>'
            ContinueLoop
        EndIf
        If $g_aResults[$i][$R_KIND] = $KIND_PING Then
            Local $iPL = _Rate_ForResult($i)
            $h &= '<td class="r">' & _HtmlEsc(_T("rep.avg")) & ' ' & _HtmlEsc(_FmtPingMs($g_aResults[$i][$R_LAT])) & '</td><td class="r">–</td><td class="r">–</td>'
            $h &= '<td><span class="badge" style="background:' & $g_aRateHtml[$iPL] & '">' & _HtmlEsc(_RateName($iPL)) & '</span></td><td>' & _HtmlEsc($g_aResults[$i][$R_EXTRA]) & '</td></tr>'
            ContinueLoop
        EndIf
        Local $fV = $g_aResults[$i][$R_MBIT]
        Local $fPct = _Rate_Percent($fV)
        Local $sPct = "–", $sBadge = _T("rep.norating")
        If Not _Res_IsRandom($i) Then
            If $fPct >= 0 Then $sPct = _FmtNum($fPct, 0) & " %"
            $sBadge = _RateName(_Rate_ForResult($i))
        EndIf
        $h &= '<td class="r"><b>' & _HtmlEsc(_FmtRate($fV)) & '</b></td><td class="r">' & _HtmlEsc(_FmtMBps($fV)) & '</td><td class="r">' & $sPct & '</td>'
        $h &= '<td><span class="badge" style="background:' & _Rate_HtmlColorForResult($i) & '">' & _HtmlEsc($sBadge) & '</span></td><td>' & _HtmlEsc($g_aResults[$i][$R_EXTRA]) & '</td></tr>'
    Next
    $h &= '</tbody></table></section>' & @CRLF

    ; notes
    Local $aN = _Rate_Notes()
    If UBound($aN) > 0 Then
        $h &= '<section><h2>' & _HtmlEsc(_T("rep.notes")) & '</h2><ul class="notes">'
        For $i = 0 To UBound($aN) - 1
            $h &= '<li>' & _HtmlEsc($aN[$i]) & '</li>'
        Next
        $h &= '</ul></section>' & @CRLF
    EndIf

    ; comparison with the reference speeds
    $h &= '<section><h2>' & _HtmlEsc(_T("chart.compare")) & '</h2>'
    $h &= '<table class="res"><thead><tr><th>' & _HtmlEsc(_T("rep.col.standard")) & '</th><th class="r">' & _HtmlEsc(_T("rep.col.nominal")) & '</th><th class="r">' & _
            _HtmlEsc(_TF("rep.col.net", _FmtNum(_Rate_Eff() * 100, 0))) & '</th><th class="r">≈ MB/s</th><th>' & _HtmlEsc(_T("rep.col.best")) & '</th></tr></thead><tbody>'
    Local $fBest = _Rate_MaxThroughput()
    Local $aRefs = _Rate_Refs()
    For $k = 0 To UBound($aRefs) - 1
        Local $fNet = $aRefs[$k] * _Rate_Eff()
        Local $sCmp = "–"
        If $fBest > 0 Then
            If $fBest >= $fNet * 0.85 Then
                If $fBest / $fNet <= 2 Then
                    $sCmp = '<span class="ok">✔ ' & _HtmlEsc(_TF("rep.reached", _FmtNum($fBest / $fNet * 100, 0))) & '</span>'
                Else
                    $sCmp = '<span class="ok">✔ ' & _HtmlEsc(_T("rep.exceeded")) & '</span>'
                EndIf
            Else
                $sCmp = '<span class="no">' & _FmtNum($fBest / $fNet * 100, 0) & ' %</span>'
            EndIf
        EndIf
        Local $sCls = ""
        If $aRefs[$k] = _Rate_Expected() Then $sCls = ' class="exp"'
        $h &= '<tr' & $sCls & '><td>' & _HtmlEsc(_Rate_RefName($aRefs[$k])) & ' <span class="hint">(' & _HtmlEsc(_Rate_RefStd($aRefs[$k])) & ')</span></td><td class="r">' & _HtmlEsc(_Rate_RefLabel($aRefs[$k])) & '</td><td class="r">' & _HtmlEsc(_FmtRate($fNet)) & '</td><td class="r">' & _HtmlEsc(_FmtMBps($fNet)) & '</td><td>' & $sCmp & '</td></tr>'
    Next
    $h &= '</tbody></table><p class="hint">' & _HtmlEsc(_T("rep.nethint")) & '</p></section>' & @CRLF

    ; test parameters – only for the tools that were actually used in this run
    Local $bIperf = _Report_ToolUsed($KIND_NET), $bDisk = _Report_ToolUsed($KIND_DISK)
    Local $sKV = ""
    If $bIperf Then
        $sKV &= _Report_KV("iperf3", _TF("rep.param.iperf", _CfgEffInt("IPerf.Duration"), _CfgEffInt("IPerf.Omit"), _CfgInt("IPerf.Streams"), _Cfg("IPerf.Protocol"), _CfgInt("IPerf.Port")))
        If _RunGet("IPerfVersion") <> "" Then $sKV &= _Report_KV(_TF("rep.version", "iperf3"), _RunGet("IPerfVersion"))
    EndIf
    If $bDisk Then
        $sKV &= _Report_KV("DiskSpd", _TF("rep.param.disk1", _FmtNum(_CfgEffInt("DiskSpd.FileSizeMB"), 0), _CfgEffInt("DiskSpd.Duration"), _CfgEffInt("DiskSpd.Warmup")) & ", " & _
                _TF("rep.param.disk2", _CfgInt("DiskSpd.SeqBlockKB"), _CfgInt("DiskSpd.SeqQueue"), _CfgInt("DiskSpd.SeqThreads"), _
                _CfgInt("DiskSpd.RndBlockKB"), _CfgInt("DiskSpd.RndQueue"), _CfgInt("DiskSpd.RndThreads")) & ", " & _T("ui.lbl.cache") & " " & _DiskSpd_CacheName(_CfgInt("DiskSpd.CacheMode")))
        If _RunGet("DiskSpdVersion") <> "" Then $sKV &= _Report_KV(_TF("rep.version", "DiskSpd"), _RunGet("DiskSpdVersion"))
    EndIf
    $h &= '<section><h2>' & _HtmlEsc(_T("rep.params")) & '</h2>'
    If $sKV <> "" Then $h &= '<table class="kv">' & $sKV & '</table>'
    Local $sCmds = ""
    For $i = 0 To UBound($g_aResults) - 1
        If $g_aResults[$i][$R_CMD] <> "" Then $sCmds &= _HtmlEsc($g_aResults[$i][$R_CMD]) & @CRLF
    Next
    If $sCmds <> "" Then $h &= '<details><summary>' & _HtmlEsc(_T("rep.commands")) & '</summary><pre>' & $sCmds & '</pre></details>'
    $h &= '<p class="hint">' & _HtmlEsc(_T("rep.paramhint")) & '</p>'
    $h &= '</section>' & @CRLF

    $h &= '<footer>' & $CCNSC_NAME & ' ' & _HtmlEsc($sVersion) & ' · © ' & @YEAR & ' Markus Debus, CITRO Computer · <a href="' & $CCNSC_URL & '">' & $CCNSC_URL & '</a> · ' & _HtmlEsc(_T("rep.tools")) & ': iperf3 (ESnet), Microsoft DiskSpd</footer>'
    $h &= '</main></body></html>' & @CRLF

    Local $hOut = FileOpen($sFile, $FO_OVERWRITE + $FO_UTF8_NOBOM + $FO_CREATEPATH)
    If $hOut = -1 Then Return SetError(1, 0, False)
    FileWrite($hOut, $h)
    FileClose($hOut)
    Return True
EndFunc   ;==>_Report_SaveHtml

; Was a tool really used in this run? True if at least one result of the kind was measured or
; failed with a real error. "Not measured" (no iperf3 server / tool missing) does not count.
Func _Report_ToolUsed($iKind)
    For $i = 0 To UBound($g_aResults) - 1
        If $g_aResults[$i][$R_KIND] <> $iKind Then ContinueLoop
        If $g_aResults[$i][$R_OK] Or $g_aResults[$i][$R_SKIP] = $SKIP_NONE Then Return True
    Next
    Return False
EndFunc   ;==>_Report_ToolUsed

; Field label for the text summary (fixed width)
Func _Rep_Lbl($sKey)
    Return StringFormat("%-13s", _T($sKey) & ":")
EndFunc   ;==>_Rep_Lbl

; Table row "label | value" (both HTML-escaped)
Func _Report_KV($sKey, $sVal)
    Return '<tr><th>' & _HtmlEsc($sKey) & '</th><td>' & _HtmlEsc($sVal) & '</td></tr>'
EndFunc   ;==>_Report_KV

; Style sheet of the report (also used for printing)
Func _Report_Css()
    Local $c = "*{box-sizing:border-box}body{margin:0;background:#eef2f7;font-family:'Segoe UI',Tahoma,Arial,sans-serif;color:#1e2a36;font-size:14px}"
    $c &= "main{max-width:1020px;margin:24px auto;padding:0 16px}"
    $c &= "header{display:flex;justify-content:space-between;align-items:center;background:#1f4e79;color:#fff;border-radius:12px;padding:18px 22px;margin-bottom:16px}"
    $c &= "h1{margin:0;font-size:22px}.sub{margin:4px 0 0;color:#d6e4f0}"
    $c &= ".verdict{border-radius:24px;padding:8px 18px;font-weight:700;font-size:16px;text-align:center}.verdict span{display:block;font-size:13px;font-weight:400}"
    $c &= "section{background:#fff;border-radius:12px;padding:14px 18px;margin-bottom:14px;box-shadow:0 1px 3px rgba(0,0,0,.08)}"
    $c &= "h2{font-size:16px;margin:0 0 10px;color:#1f4e79}"
    $c &= "table{border-collapse:collapse;width:100%}th,td{padding:6px 8px;text-align:left;vertical-align:top;border-bottom:1px solid #e9eef3}"
    $c &= "table.kv th{width:220px;color:#6b7a89;font-weight:600}table.res thead th{background:#f3f6fa;color:#1f4e79}"
    $c &= ".r{text-align:right;white-space:nowrap}.badge{display:inline-block;color:#fff;border-radius:10px;padding:1px 9px;font-size:12px;white-space:nowrap}"
    $c &= ".err{color:#c62828}.ok{color:#2e9e5b;font-weight:600}.no{color:#6b7a89}tr.exp td{background:#f0f6fc;font-weight:600}"
    $c &= "img.chart{width:100%;height:auto;border-radius:8px}.notes li{margin:4px 0}.hint{color:#6b7a89;font-size:12px}"
    $c &= "pre{background:#f3f6fa;padding:8px;border-radius:6px;white-space:pre-wrap;font-size:12px}"
    $c &= "footer{color:#6b7a89;font-size:12px;text-align:center;margin:18px 0}a{color:#1f4e79}"
    $c &= "@media print{body{background:#fff}section,header{box-shadow:none;break-inside:avoid}}"
    Return $c
EndFunc   ;==>_Report_Css
