#include-once
; SPDX-License-Identifier: GPL-3.0-or-later
; Copyright (C) 2026 Markus Debus, CITRO Computer
;
; CCNetSpeedCheck – graphical result display with GDI+
;
; Layout of the chart:
;   ┌──────────────────────────── header: target, adapter, expectation ───────────────────────┐
;   ├── gauge (log. scale 1 Mbit/s … 10/100 Gbit/s) ┬── rating, level, ping, notes ──────────┤
;   └── bars with reference lines 10 M / 100 M / 1 G / (2.5 / 5 / 7.5 G) / 10 G / 40 G ──────┘
; _Chart_Render() returns a GDI+ bitmap that the GUI displays or that is exported as PNG/HTML.
; Requirement: _GDIPlus_Startup() has been called.
; All texts come from the language files; numbers use the separators of the active language.

#include <GDIPlus.au3>
#include "CCNSC_Globals.au3"
#include "CCNSC_Util.au3"
#include "CCNSC_Settings.au3"
#include "CCNSC_Rating.au3"
#include "CCNSC_Lang.au3"

Global $g_sChartFont = "Segoe UI"   ; first available of Segoe UI / Tahoma / Arial (see _Chart_Init)

; colours (ARGB)
Global Const $CC_BG = 0xFFEEF2F7
; width kept free at the top right of the header card for GUI controls (0 = none, e.g. exports)
Global $g_iChartCtrlW = 0
Global Const $CC_CARD = 0xFFFFFFFF
Global Const $CC_SHADOW = 0x14000000
Global Const $CC_TEXT = 0xFF1E2A36
Global Const $CC_MUTED = 0xFF6B7A89
Global Const $CC_PRIMARY = 0xFF1F4E79
Global Const $CC_GRID = 0xFFB8C4CE
Global Const $CC_TRACK = 0xFFE9EEF3

; colour bands of the gauge per decade: <10 M, 10–100 M, 100 M–1 G, 1–10 G, >10 G
Global Const $g_aGaugeBand[5] = [0xFFE57373, 0xFFFFB74D, 0xFFFFD54F, 0xFF81C784, 0xFF4DB6AC]
Global Const $g_aGaugeLbl[6] = ["1M", "10M", "100M", "1G", "10G", "100G"]

; ---------------------------------------------------------------------------
; Selects the chart font (Wine and older systems may lack Segoe UI)
Func _Chart_Init()
    Local $aFonts[3] = ["Segoe UI", "Tahoma", "Arial"]
    Local $hFam
    For $i = 0 To UBound($aFonts) - 1
        $hFam = _GDIPlus_FontFamilyCreate($aFonts[$i])
        If Not @error And $hFam Then
            _GDIPlus_FontFamilyDispose($hFam)
            $g_sChartFont = $aFonts[$i]
            Return
        EndIf
    Next
EndFunc   ;==>_Chart_Init

; Upper limit of the log. scale (4 = 10 Gbit/s, 5 = 100 Gbit/s).
; Setting General.ScaleMax: 0 = automatic, 4 = always up to 10 Gbit/s, 5 = always up to 100 Gbit/s (shows 40 Gbit/s)
Func _Chart_LogMax()
    Local $iCfg = _CfgInt("General.ScaleMax")
    If $iCfg = 4 Or $iCfg = 5 Then Return $iCfg
    Local $fMax = _Rate_Expected()
    For $i = 0 To UBound($g_aResults) - 1
        If $g_aResults[$i][$R_MBIT] > $fMax Then $fMax = $g_aResults[$i][$R_MBIT]
    Next
    If $fMax > 10000 Then Return 5
    Return 4
EndFunc   ;==>_Chart_LogMax

; Draws the complete chart -> GDI+ bitmap (the caller frees it with _GDIPlus_BitmapDispose)
Func _Chart_Render($iW, $iH)
    Local $hBmp = _GDIPlus_BitmapCreateFromScan0($iW, $iH)
    Local $hG = _GDIPlus_ImageGetGraphicsContext($hBmp)
    _GDIPlus_GraphicsSetSmoothingMode($hG, $GDIP_SMOOTHINGMODE_HIGHQUALITY)
    _GDIPlus_GraphicsSetTextRenderingHint($hG, $GDIP_TEXTRENDERINGHINTANTIALIASGRIDFIT)
    _GDIPlus_GraphicsClear($hG, $CC_BG)

    Local $iPad = 10
    Local $iHeadH = 68
    Local $iMidY = $iPad * 2 + $iHeadH
    Local $iMidH = 220
    Local $iGaugeW = Int(($iW - 3 * $iPad) * 0.46)
    Local $iSumX = $iPad * 2 + $iGaugeW
    Local $iSumW = $iW - $iSumX - $iPad
    Local $iBarY = $iMidY + $iMidH + $iPad
    Local $iBarH = $iH - $iBarY - $iPad

    _CD_Card($hG, $iPad, $iPad, $iW - 2 * $iPad, $iHeadH)
    _CD_Header($hG, $iPad, $iPad, $iW - 2 * $iPad, $iHeadH)

    Local $iHead = _Rate_HeadlineIndex()
    _CD_Card($hG, $iPad, $iMidY, $iGaugeW, $iMidH)
    _CD_Gauge($hG, $iPad, $iMidY, $iGaugeW, $iMidH, $iHead)

    _CD_Card($hG, $iSumX, $iMidY, $iSumW, $iMidH)
    _CD_Summary($hG, $iSumX, $iMidY, $iSumW, $iMidH, $iHead)

    _CD_Card($hG, $iPad, $iBarY, $iW - 2 * $iPad, $iBarH)
    _CD_Bars($hG, $iPad, $iBarY, $iW - 2 * $iPad, $iBarH)

    _GDIPlus_GraphicsDispose($hG)
    Return $hBmp
EndFunc   ;==>_Chart_Render

; Renders the chart and saves it as PNG. Returns True on success.
Func _Chart_SavePng($sFile, $iW, $iH)
    Local $hBmp = _Chart_Render($iW, $iH)
    Local $bOk = _GDIPlus_ImageSaveToFile($hBmp, $sFile)
    _GDIPlus_BitmapDispose($hBmp)
    Return $bOk
EndFunc   ;==>_Chart_SavePng

; ===========================================================================
; Areas
; ===========================================================================
; Header card: target, IP, time, adapter, expectation, share
Func _CD_Header($hG, $x, $y, $w, $h)
    #forceref $h
    Local $sHost = _RunGet("Host")
    Local $sTime = _RunGet("Time")
    If $sTime = "" Then
        _CD_Text($hG, _T("chart.nodata.title"), $x + 16, $y + 8, $w - 32 - $g_iChartCtrlW, 26, 18, $CC_TEXT, 1)
        _CD_Text($hG, _T("chart.nodata.text"), _
                $x + 16, $y + 34, $w - 32, 30, 11, $CC_MUTED, 0, 0, 0, False)
        Return
    EndIf
    Local $sTitle = _TF("chart.target", $sHost)
    If $sHost = "" Then $sTitle = _T("chart.localtest")
    Local $sIP = _RunGet("IP")
    If $sIP <> "" And $sIP <> $sHost Then $sTitle &= "  (" & $sIP & ")"
    Local $sStatus = _RunGet("Status")
    Local $iStColor = $CC_MUTED
    If $sStatus = "canceled" Then $iStColor = $g_aRateColor[$RATE_WEAK]
    If $sStatus = "running" Then $iStColor = $CC_PRIMARY
    Local $sProf = _TF("chart.profile", _Run_ProfileText()) & " · " & _Run_StatusText()
    If $g_iChartCtrlW > 0 Then
        ; GUI controls at the top right: time, profile and status in one line below them
        _CD_Text($hG, $sTitle, $x + 16, $y + 6, $w - 32 - $g_iChartCtrlW, 26, 17, $CC_TEXT, 1)
        _CD_Text($hG, _FmtTime($sTime) & "  ·  " & $sProf, $x + $w - 336, $y + 33, 320, 16, 10, $iStColor, 0, 2)
    Else
        _CD_Text($hG, $sTitle, $x + 16, $y + 6, $w - 250, 26, 17, $CC_TEXT, 1)
        _CD_Text($hG, _FmtTime($sTime), $x + $w - 246, $y + 8, 230, 18, 12, $CC_MUTED, 0, 2)
        _CD_Text($hG, $sProf, $x + $w - 246, $y + 28, 230, 16, 10, $iStColor, 0, 2)
    EndIf

    Local $sLine = ""
    Local $fLink = Number(_RunGet("LinkMbit", 0))
    Local $sLinkName = _RunGet("LinkName")
    If $fLink > 0 Then
        $sLine = _TF("chart.adapter", _FmtRate($fLink))
        If $sLinkName <> "" Then $sLine &= " – " & $sLinkName
    ElseIf $sLinkName <> "" Then
        $sLine = _TF("chart.adapter.unknown", $sLinkName)
    EndIf
    _CD_Text($hG, $sLine, $x + 16, $y + 32, ($g_iChartCtrlW > 0) ? $w - 360 : $w - 270, 16, 11, $CC_MUTED)
    Local $sLine2 = ""
    Local $fExp = _Rate_Expected()
    If $fExp > 0 Then $sLine2 = _TF("chart.expected", _FmtRate($fExp), _Rate_ExpSrcText(), _FmtRate($fExp * _Rate_Eff()))
    Local $sShare = _RunGet("Share")
    If $sShare <> "" Then
        If $sLine2 <> "" Then $sLine2 &= "  ·  "
        $sLine2 &= _TF("chart.share", $sShare)
    EndIf
    _CD_Text($hG, $sLine2, $x + 16, $y + 48, $w - 32, 16, 11, $CC_MUTED)
EndFunc   ;==>_CD_Header

; Gauge card: best throughput on a logarithmic scale; $iIdx = index of the headline result or -1
Func _CD_Gauge($hG, $x, $y, $w, $h, $iIdx)
    Local $iLogMax = _Chart_LogMax()
    Local $r = _Min($w / 2 - 34, $h - 96)
    Local $cx = $x + $w / 2
    Local $cy = $y + 30 + $r
    Local $fPi = 3.14159265358979

    _CD_Text($hG, _T("chart.best"), $x + 14, $y + 8, $w - 28, 18, 12, $CC_MUTED, 1)

    ; colour bands per decade
    Local $hPen
    For $d = 0 To $iLogMax - 1
        $hPen = _GDIPlus_PenCreate($g_aGaugeBand[_Min($d, 4)], 16)
        Local $fStart = 180 + 180 * $d / $iLogMax
        _GDIPlus_GraphicsDrawArc($hG, $cx - $r, $cy - $r, 2 * $r, 2 * $r, $fStart + 0.6, 180 / $iLogMax - 1.2, $hPen)
        _GDIPlus_PenDispose($hPen)
    Next

    ; scale ticks and labels
    $hPen = _GDIPlus_PenCreate($CC_MUTED, 1.5)
    For $d = 0 To $iLogMax
        Local $fA = (180 + 180 * $d / $iLogMax) * $fPi / 180
        _GDIPlus_GraphicsDrawLine($hG, $cx + ($r + 10) * Cos($fA), $cy + ($r + 10) * Sin($fA), $cx + ($r + 4) * Cos($fA), $cy + ($r + 4) * Sin($fA), $hPen)
        Local $fLx = $cx + ($r - 30) * Cos($fA), $fLy = $cy + ($r - 30) * Sin($fA)
        _CD_Text($hG, $g_aGaugeLbl[$d], $fLx - 22, $fLy - 9, 44, 18, 11, $CC_MUTED, 1, 1)
    Next
    _GDIPlus_PenDispose($hPen)

    ; intermediate marks for all references that are no power of ten (2.5 / 5 / 7.5 / 40 Gbit/s)
    Local $aRefG = _Rate_Refs()
    $hPen = _GDIPlus_PenCreate($CC_MUTED, 1)
    For $k = 0 To UBound($aRefG) - 1
        Local $fLg = _Log10($aRefG[$k])
        If Abs($fLg - Round($fLg)) < 0.001 Or $fLg > $iLogMax + 0.001 Then ContinueLoop
        Local $fB = (180 + 180 * $fLg / $iLogMax) * $fPi / 180
        _GDIPlus_GraphicsDrawLine($hG, $cx + ($r + 9) * Cos($fB), $cy + ($r + 9) * Sin($fB), $cx + ($r + 4) * Cos($fB), $cy + ($r + 4) * Sin($fB), $hPen)
        If $aRefG[$k] = 40000 Then _CD_Text($hG, "40G", $cx + ($r - 30) * Cos($fB) - 22, $cy + ($r - 30) * Sin($fB) - 9, 44, 18, 10, $CC_MUTED, 0, 1)
    Next
    _GDIPlus_PenDispose($hPen)

    ; marker of the expected link (triangle outside the scale)
    Local $fExp = _Rate_Expected()
    If $fExp > 0 Then
        Local $fE = (180 + 180 * _Clamp(_Log10($fExp) / $iLogMax, 0, 1)) * $fPi / 180
        Local $aTri[4][2]
        $aTri[0][0] = 3
        $aTri[1][0] = $cx + ($r + 12) * Cos($fE)
        $aTri[1][1] = $cy + ($r + 12) * Sin($fE)
        $aTri[2][0] = $cx + ($r + 24) * Cos($fE - 0.06)
        $aTri[2][1] = $cy + ($r + 24) * Sin($fE - 0.06)
        $aTri[3][0] = $cx + ($r + 24) * Cos($fE + 0.06)
        $aTri[3][1] = $cy + ($r + 24) * Sin($fE + 0.06)
        Local $hBrE = _GDIPlus_BrushCreateSolid($CC_PRIMARY)
        _GDIPlus_GraphicsFillPolygon($hG, $aTri, $hBrE)
        _GDIPlus_BrushDispose($hBrE)
    EndIf

    ; needle and value
    If $iIdx >= 0 Then
        Local $fVal = $g_aResults[$iIdx][$R_MBIT]
        Local $fN = (180 + 180 * _Clamp(_Log10(_Max($fVal, 1)) / $iLogMax, 0, 1)) * $fPi / 180
        $hPen = _GDIPlus_PenCreate($CC_TEXT, 4)
        _GDIPlus_PenSetLineCap($hPen, 2, 2, 0) ; round ends
        ; the needle ends before the label ring so that it does not cover scale values
        _GDIPlus_GraphicsDrawLine($hG, $cx, $cy, $cx + ($r - 46) * Cos($fN), $cy + ($r - 46) * Sin($fN), $hPen)
        _GDIPlus_PenDispose($hPen)
        Local $hBr = _GDIPlus_BrushCreateSolid($CC_TEXT)
        _GDIPlus_GraphicsFillEllipse($hG, $cx - 8, $cy - 8, 16, 16, $hBr)
        _GDIPlus_BrushDispose($hBr)
        Local $iCol = _Rate_ColorForResult($iIdx)
        _CD_Text($hG, _FmtRate($fVal), $x + 8, $cy + 12, $w - 16, 32, 24, $iCol, 1, 1)
        _CD_Text($hG, $g_aResults[$iIdx][$R_SHORT] & " · " & _FmtMBps($fVal), $x + 8, $cy + 44, $w - 16, 18, 11, $CC_MUTED, 0, 1)
    Else
        ; no value yet: needle in rest position (start of the scale), greyed out
        Local $hPen0 = _GDIPlus_PenCreate($CC_MUTED, 4)
        _GDIPlus_PenSetLineCap($hPen0, 2, 2, 0)
        _GDIPlus_GraphicsDrawLine($hG, $cx, $cy, $cx - ($r - 46), $cy, $hPen0)
        _GDIPlus_PenDispose($hPen0)
        Local $hBr2 = _GDIPlus_BrushCreateSolid($CC_MUTED)
        _GDIPlus_GraphicsFillEllipse($hG, $cx - 8, $cy - 8, 16, 16, $hBr2)
        _GDIPlus_BrushDispose($hBr2)
        _CD_Text($hG, "–", $x + 8, $cy + 12, $w - 16, 32, 24, $CC_GRID, 1, 1)
        _CD_Text($hG, _T("chart.novalue"), $x + 8, $cy + 44, $w - 16, 18, 11, $CC_MUTED, 0, 1)
    EndIf
EndFunc   ;==>_CD_Gauge

; Rating card: verdict, share of the expectation, level, upload/download, ping and notes
Func _CD_Summary($hG, $x, $y, $w, $h, $iIdx)
    Local $iX = $x + 16, $iW = $w - 32
    Local $iY = $y + 8
    _CD_Text($hG, _T("chart.rating"), $iX, $iY, $iW, 18, 12, $CC_MUTED, 1)
    $iY += 24

    Local $iLevel = $RATE_NONE, $fPct = -1
    If $iIdx >= 0 Then
        $iLevel = _Rate_ForResult($iIdx)
        $fPct = _Rate_Percent($g_aResults[$iIdx][$R_MBIT])
    EndIf
    Local $sPill = _RateName($iLevel)
    If $iIdx < 0 Then $sPill = _T("chart.nodata")
    ; width of the badge depending on the text (longer translations)
    Local $iPillW = (StringLen($sPill) > 11) ? 150 : 120
    _CD_RoundRect($hG, $iX, $iY, $iPillW, 30, 15, $g_aRateColor[$iLevel])
    _CD_Text($hG, $sPill, $iX, $iY, $iPillW, 30, 14, 0xFFFFFFFF, 1, 1, 1)
    If $fPct >= 0 Then _CD_Text($hG, _TF("chart.pctexp", _FmtNum($fPct, 0)), $iX + $iPillW + 12, $iY, $iW - $iPillW - 12, 30, 13, $CC_TEXT, 1, 0, 1)
    $iY += 40

    If $iIdx >= 0 Then
        ; the level text may wrap (e.g. "Gigabit Ethernet reached – 40 % of 2.5 Gbit/s")
        Local $sNiv = _TF("chart.level", _Rate_ClassText($g_aResults[$iIdx][$R_MBIT]))
        Local $iNivH = _Min(_CD_TextHeight($hG, $sNiv, 12, $iW), 34)
        _CD_Text($hG, $sNiv, $iX, $iY, $iW, $iNivH, 12, $CC_TEXT, 0, 0, 0, False)
        $iY += $iNivH + 2
    EndIf

    ; upload / download in one line
    Local $iUp = _Rate_FindResult($KIND_NET, 0), $iDown = _Rate_FindResult($KIND_NET, 1)
    If $iUp <> -1 Or $iDown <> -1 Then
        Local $sUD = ""
        If $iUp <> -1 Then $sUD &= _TF("chart.upload", _FmtRate($g_aResults[$iUp][$R_MBIT]))
        If $iDown <> -1 Then
            If $sUD <> "" Then $sUD &= "  ·  "
            $sUD &= _TF("chart.download", _FmtRate($g_aResults[$iDown][$R_MBIT]))
        EndIf
        _CD_Text($hG, $sUD, $iX, $iY, $iW, 18, 12, $CC_TEXT)
        $iY += 20
    EndIf

    ; ping
    For $i = 0 To UBound($g_aResults) - 1
        If $g_aResults[$i][$R_KIND] <> $KIND_PING Then ContinueLoop
        Local $iPL = _Rate_ForResult($i)
        Local $hBr = _GDIPlus_BrushCreateSolid($g_aRateColor[$iPL])
        _GDIPlus_GraphicsFillEllipse($hG, $iX, $iY + 5, 9, 9, $hBr)
        _GDIPlus_BrushDispose($hBr)
        Local $sP
        If $g_aResults[$i][$R_OK] Then
            $sP = _TF("chart.ping", _FmtPingMs($g_aResults[$i][$R_LAT])) & " – " & $g_aResults[$i][$R_EXTRA]
        Else
            $sP = _TF("chart.pingerr", $g_aResults[$i][$R_ERR])
        EndIf
        _CD_Text($hG, $sP, $iX + 14, $iY, $iW - 14, 18, 11, $CC_TEXT)
        $iY += 22
        ExitLoop
    Next

    ; notes (wrapping, as many as fit)
    Local $aN = _Rate_Notes()
    If UBound($aN) > 0 Then
        $iY += 2
        Local $hPen = _GDIPlus_PenCreate($CC_TRACK, 1)
        _GDIPlus_GraphicsDrawLine($hG, $iX, $iY, $iX + $iW, $iY, $hPen)
        _GDIPlus_PenDispose($hPen)
        $iY += 6
        Local $iBottom = $y + $h - 8
        For $i = 0 To UBound($aN) - 1
            Local $iNeed = _CD_TextHeight($hG, "• " & $aN[$i], 11, $iW)
            If $iY + $iNeed > $iBottom Then
                If $iY + 14 <= $iBottom Then _CD_Text($hG, _T("chart.morenotes"), $iX, $iY, $iW, 14, 10, $CC_MUTED)
                ExitLoop
            EndIf
            _CD_Text($hG, "• " & $aN[$i], $iX, $iY, $iW, $iNeed, 11, $CC_MUTED, 0, 0, 0, False)
            $iY += $iNeed + 2
        Next
    ElseIf $iIdx >= 0 Then
        _CD_Text($hG, _T("chart.nonotes"), $iX, $iY + 4, $iW, 18, 11, $g_aRateColor[$RATE_EXCELLENT])
    EndIf
EndFunc   ;==>_CD_Summary

; Comparison card: one bar per result on a logarithmic scale with reference lines
Func _CD_Bars($hG, $x, $y, $w, $h)
    _CD_Text($hG, _T("chart.compare"), $x + 16, $y + 8, $w - 130, 20, 13, $CC_TEXT, 1)
    _CD_Text($hG, _T("chart.logscale"), $x + $w - 116, $y + 10, 100, 18, 10, $CC_MUTED, 0, 2)

    Local $iLogMax = _Chart_LogMax()
    Local $iLabelW = 150, $iValueW = 132
    Local $x0 = $x + 16 + $iLabelW
    Local $x1 = $x + $w - 16 - $iValueW
    Local $iAxisY = $y + 34
    Local $iRowsTop = $iAxisY + 32
    Local $iLegendH = 22
    Local $iAvail = $y + $h - $iLegendH - 10 - $iRowsTop

    ; collect the rows
    Local $aRows[0]
    For $i = 0 To UBound($g_aResults) - 1
        If $g_aResults[$i][$R_KIND] = $KIND_PING Then ContinueLoop
        ReDim $aRows[UBound($aRows) + 1]
        $aRows[UBound($aRows) - 1] = $i
    Next
    Local $n = UBound($aRows)
    Local $iRowH = 38
    If $n > 0 Then $iRowH = _Min(40, Int($iAvail / $n))
    Local $iRowsBottom = $iRowsTop + _Max($n, 1) * $iRowH
    If $n = 0 Then $iRowsBottom = $iRowsTop + $iAvail

    ; reference lines
    Local $aRefs = _Rate_Refs()
    ; main levels in row 1, intermediate levels (and main levels if space is short) in row 2.
    ; Labels that would overlap are omitted – the line stays visible.
    Local $hPenRef = _GDIPlus_PenCreate($CC_GRID, 1)
    _GDIPlus_PenSetDashStyle($hPenRef, $GDIP_DASHSTYLEDASH)
    Local $fRight1 = -1000, $fRight2 = -1000
    For $k = 0 To UBound($aRefs) - 1
        If _Log10($aRefs[$k]) > $iLogMax + 0.001 Then ContinueLoop
        Local $fX = _CD_MapX($aRefs[$k], $x0, $x1, $iLogMax)
        Local $bMinor = (Abs(_Log10($aRefs[$k]) - Round(_Log10($aRefs[$k]))) > 0.001 And $aRefs[$k] < 10000)
        Local $sLbl = _Rate_RefLabel($aRefs[$k])
        Local $iRow = 0
        If Not $bMinor Then
            Local $iW1 = _CD_TextWidth($hG, $sLbl, 10, 1) + 6
            If $fX - $iW1 / 2 > $fRight1 Then
                $iRow = 1
                _CD_Text($hG, $sLbl, $fX - $iW1 / 2, $iAxisY, $iW1, 16, 10, $CC_MUTED, 1, 1)
                $fRight1 = $fX + $iW1 / 2
            EndIf
        EndIf
        If $iRow = 0 Then
            Local $sShort = StringReplace(StringReplace($sLbl, " Gbit/s", "G"), " Mbit/s", "M")
            Local $iW2 = _CD_TextWidth($hG, $sShort, 9) + 4
            If $fX - $iW2 / 2 > $fRight2 Then
                $iRow = 2
                _CD_Text($hG, $sShort, $fX - $iW2 / 2, $iAxisY + 14, $iW2, 14, 9, $CC_MUTED, 0, 1)
                $fRight2 = $fX + $iW2 / 2
            EndIf
        EndIf
        Local $iTop = $iAxisY + 16
        If $iRow <> 1 Then $iTop = $iAxisY + 28
        _GDIPlus_GraphicsDrawLine($hG, $fX, $iTop, $fX, $iRowsBottom, $hPenRef)
    Next
    _GDIPlus_PenDispose($hPenRef)

    ; expected link
    Local $fExp = _Rate_Expected()
    If $fExp > 0 Then
        Local $hPenE = _GDIPlus_PenCreate($CC_PRIMARY, 2)
        Local $fXE = _CD_MapX($fExp, $x0, $x1, $iLogMax)
        _GDIPlus_GraphicsDrawLine($hG, $fXE, $iAxisY + 16, $fXE, $iRowsBottom, $hPenE)
        _GDIPlus_PenDispose($hPenE)
    EndIf

    If $n = 0 Then
        _CD_Text($hG, _T("chart.novalues"), $x0, $iRowsTop, $x1 - $x0, $iAvail, 12, $CC_MUTED, 0, 1, 1)
    EndIf

    ; bars
    Local $iBarH = _Clamp($iRowH - 16, 8, 18)
    For $r = 0 To $n - 1
        Local $iR = $aRows[$r]
        Local $iRy = $iRowsTop + $r * $iRowH
        Local $iMid = $iRy + $iRowH / 2
        _CD_Text($hG, $g_aResults[$iR][$R_SHORT], $x + 16, $iRy, $iLabelW - 8, $iRowH, 12, $CC_TEXT, 0, 0, 1)
        _CD_RoundRect($hG, $x0, $iMid - $iBarH / 2, $x1 - $x0, $iBarH, $iBarH / 2, $CC_TRACK)
        If $g_aResults[$iR][$R_OK] Then
            Local $fVal = $g_aResults[$iR][$R_MBIT]
            Local $fXV = _Max(_CD_MapX($fVal, $x0, $x1, $iLogMax), $x0 + $iBarH)
            _CD_RoundRect($hG, $x0, $iMid - $iBarH / 2, $fXV - $x0, $iBarH, $iBarH / 2, _Rate_ColorForResult($iR))
            Local $sSub
            If _Res_IsRandom($iR) Then
                $sSub = _FmtNum($g_aResults[$iR][$R_IOPS], 0) & " IOPS · " & _FmtMs($g_aResults[$iR][$R_LAT])
            Else
                $sSub = _FmtMBps($fVal)
                Local $fPct = _Rate_Percent($fVal)
                If $fPct >= 0 Then $sSub &= " · " & _FmtNum($fPct, 0) & " %"
            EndIf
            If $iRowH >= 30 Then
                _CD_Text($hG, _FmtRate($fVal), $x1 + 10, $iRy + $iRowH / 2 - 16, $iValueW - 10, 17, 12, $CC_TEXT, 1, 0, 1)
                _CD_Text($hG, $sSub, $x1 + 10, $iRy + $iRowH / 2 + 1, $iValueW - 10, 15, 10, $CC_MUTED, 0, 0, 1)
            Else
                _CD_Text($hG, _FmtRate($fVal), $x1 + 10, $iRy, $iValueW - 10, $iRowH, 11, $CC_TEXT, 1, 0, 1)
            EndIf
        ElseIf $g_aResults[$iR][$R_SKIP] Then
            _CD_Text($hG, _T("chart.skip." & $g_aResults[$iR][$R_SKIP]), $x0 + 8, $iRy, $x1 - $x0 - 16, $iRowH, 10, $CC_MUTED, 0, 0, 1)
            _CD_Text($hG, "–", $x1 + 10, $iRy, $iValueW - 10, $iRowH, 12, $CC_MUTED, 1, 0, 1)
        Else
            _CD_Text($hG, _TF("chart.error", $g_aResults[$iR][$R_ERR]), $x0 + 8, $iRy, $x1 - $x0 - 16, $iRowH, 10, $g_aRateColor[$RATE_WEAK], 0, 0, 1)
            _CD_Text($hG, "–", $x1 + 10, $iRy, $iValueW - 10, $iRowH, 12, $CC_MUTED, 1, 0, 1)
        EndIf
    Next

    ; legend
    Local $iLy = $y + $h - $iLegendH - 4
    Local $iLx = $x + 16
    Local $aLeg[6][2] = [ _
            [$g_aRateColor[$RATE_EXCELLENT], _RateName($RATE_EXCELLENT) & " ≥ " & _CfgInt("Rating.Excellent") & " %"], _
            [$g_aRateColor[$RATE_GOOD], _RateName($RATE_GOOD) & " ≥ " & _CfgInt("Rating.Good") & " %"], _
            [$g_aRateColor[$RATE_OK], _RateName($RATE_OK) & " ≥ " & _CfgInt("Rating.Ok") & " %"], _
            [$g_aRateColor[$RATE_WEAK], _RateName($RATE_WEAK)], _
            [$CC_INFO, _T("chart.legend.random")], _
            [$CC_PRIMARY, _T("chart.legend.expected")]]
    Local $hBrL
    For $k = 0 To UBound($aLeg) - 1
        Local $sL = $aLeg[$k][1]
        Local $iTw = _CD_TextWidth($hG, $sL, 10) + 26
        If $iLx + $iTw > $x + $w - 10 Then ExitLoop
        $hBrL = _GDIPlus_BrushCreateSolid($aLeg[$k][0])
        If $k = UBound($aLeg) - 1 Then
            _GDIPlus_GraphicsFillRect($hG, $iLx + 4, $iLy + 4, 2, 14, $hBrL)
        Else
            _GDIPlus_GraphicsFillEllipse($hG, $iLx, $iLy + 6, 10, 10, $hBrL)
        EndIf
        _GDIPlus_BrushDispose($hBrL)
        _CD_Text($hG, $sL, $iLx + 14, $iLy, $iTw - 14, 22, 10, $CC_MUTED, 0, 0, 1)
        $iLx += $iTw
    Next
EndFunc   ;==>_CD_Bars

; ===========================================================================
; Drawing helpers
; ===========================================================================
; X coordinate of a value on the logarithmic scale between $x0 and $x1
Func _CD_MapX($fMbit, $x0, $x1, $iLogMax)
    If $fMbit <= 1 Then Return $x0
    Return $x0 + ($x1 - $x0) * _Clamp(_Log10($fMbit) / $iLogMax, 0, 1)
EndFunc   ;==>_CD_MapX

; White card with a light shadow
Func _CD_Card($hG, $x, $y, $w, $h)
    _CD_RoundRect($hG, $x + 1, $y + 2, $w, $h, 10, $CC_SHADOW)
    _CD_RoundRect($hG, $x, $y, $w, $h, 10, $CC_CARD)
EndFunc   ;==>_CD_Card

; Filled rectangle with rounded corners
Func _CD_RoundRect($hG, $x, $y, $w, $h, $r, $iColor)
    If $w <= 0 Or $h <= 0 Then Return
    $r = _Min($r, _Min($w, $h) / 2)
    Local $hBr = _GDIPlus_BrushCreateSolid($iColor)
    If $r < 1 Then
        _GDIPlus_GraphicsFillRect($hG, $x, $y, $w, $h, $hBr)
    Else
        Local $d = $r * 2
        Local $hPath = _GDIPlus_PathCreate()
        _GDIPlus_PathAddArc($hPath, $x, $y, $d, $d, 180, 90)
        _GDIPlus_PathAddArc($hPath, $x + $w - $d, $y, $d, $d, 270, 90)
        _GDIPlus_PathAddArc($hPath, $x + $w - $d, $y + $h - $d, $d, $d, 0, 90)
        _GDIPlus_PathAddArc($hPath, $x, $y + $h - $d, $d, $d, 90, 90)
        _GDIPlus_PathCloseFigure($hPath)
        _GDIPlus_GraphicsFillPath($hG, $hPath, $hBr)
        _GDIPlus_PathDispose($hPath)
    EndIf
    _GDIPlus_BrushDispose($hBr)
EndFunc   ;==>_CD_RoundRect

; Draws text.
;   $fPx      font size in pixels
;   $iStyle   0 = normal, 1 = bold
;   $iAlign   0 = left, 1 = centred, 2 = right
;   $iVAlign  0 = top, 1 = middle, 2 = bottom
;   $bNoWrap  True = single line with "…" at the end, False = word wrap
Func _CD_Text($hG, $sText, $x, $y, $w, $h, $fPx, $iColor, $iStyle = 0, $iAlign = 0, $iVAlign = 0, $bNoWrap = True)
    If $w <= 0 Or $h <= 0 Then Return
    Local $hFam = _GDIPlus_FontFamilyCreate($g_sChartFont)
    Local $hFont = _GDIPlus_FontCreate($hFam, $fPx, $iStyle, 2)
    Local $hFmt = _GDIPlus_StringFormatCreate()
    _GDIPlus_StringFormatSetAlign($hFmt, $iAlign)
    _GDIPlus_StringFormatSetLineAlign($hFmt, $iVAlign)
    If $bNoWrap Then DllCall($__g_hGDIPDll, "int", "GdipSetStringFormatFlags", "handle", $hFmt, "int", 0x1000) ; StringFormatFlagsNoWrap
    DllCall($__g_hGDIPDll, "int", "GdipSetStringFormatTrimming", "handle", $hFmt, "int", 3) ; EllipsisCharacter
    Local $hBr = _GDIPlus_BrushCreateSolid($iColor)
    Local $tRect = _GDIPlus_RectFCreate($x, $y, $w, $h)
    _GDIPlus_GraphicsDrawStringEx($hG, $sText, $hFont, $tRect, $hFmt, $hBr)
    _GDIPlus_BrushDispose($hBr)
    _GDIPlus_StringFormatDispose($hFmt)
    _GDIPlus_FontDispose($hFont)
    _GDIPlus_FontFamilyDispose($hFam)
EndFunc   ;==>_CD_Text

; Height needed by a wrapping text for the given width
Func _CD_TextHeight($hG, $sText, $fPx, $iWidth)
    Local $hFam = _GDIPlus_FontFamilyCreate($g_sChartFont)
    Local $hFont = _GDIPlus_FontCreate($hFam, $fPx, 0, 2)
    Local $hFmt = _GDIPlus_StringFormatCreate()
    Local $tLayout = _GDIPlus_RectFCreate(0, 0, $iWidth, 2000)
    Local $aInfo = _GDIPlus_GraphicsMeasureString($hG, $sText, $hFont, $tLayout, $hFmt)
    Local $fH = $fPx * 1.3 * 3
    If IsArray($aInfo) Then $fH = DllStructGetData($aInfo[0], "Height")
    _GDIPlus_StringFormatDispose($hFmt)
    _GDIPlus_FontDispose($hFont)
    _GDIPlus_FontFamilyDispose($hFam)
    Return Ceiling($fH) + 1
EndFunc   ;==>_CD_TextHeight

; Width of a single-line text
Func _CD_TextWidth($hG, $sText, $fPx, $iStyle = 0)
    Local $hFam = _GDIPlus_FontFamilyCreate($g_sChartFont)
    Local $hFont = _GDIPlus_FontCreate($hFam, $fPx, $iStyle, 2)
    Local $hFmt = _GDIPlus_StringFormatCreate()
    Local $tLayout = _GDIPlus_RectFCreate(0, 0, 2000, 100)
    Local $aInfo = _GDIPlus_GraphicsMeasureString($hG, $sText, $hFont, $tLayout, $hFmt)
    Local $fW = 8 * StringLen($sText)
    If IsArray($aInfo) Then $fW = DllStructGetData($aInfo[0], "Width")
    _GDIPlus_StringFormatDispose($hFmt)
    _GDIPlus_FontDispose($hFont)
    _GDIPlus_FontFamilyDispose($hFam)
    Return Ceiling($fW)
EndFunc   ;==>_CD_TextWidth
