#include-once
; SPDX-License-Identifier: GPL-3.0-or-later
; Copyright (C) 2026 Markus Debus, CITRO Computer
;
; CCNetSpeedCheck – Microsoft DiskSpd: builds the command line and evaluates the text output
;
; DiskSpd parameters used:
;   -c<n>M  create the test file (first test only)     -d<s>  duration
;   -W<s>   warm-up time (not counted)                  -b<n>K block size
;   -o<n>   outstanding I/Os per thread (queue depth)   -t<n>  threads per file
;   -si     sequential, threads share the offset        -r     random access
;           (with one thread plain -s is used: -si would only cause a warning)
;   -w<n>   write percentage                            -L     measure latencies
;   -Sh     no software cache, write-through            -Su    no software cache only
;   -Z<n>K  write buffer with random data (prevents effects of compression/deduplication)

#include "CCNSC_Globals.au3"
#include "CCNSC_Util.au3"
#include "CCNSC_Settings.au3"
#include "CCNSC_Lang.au3"

; Display names of the cache modes: language keys cache.<0|1|2>
Func _DiskSpd_CacheName($iMode)
    Return _T("cache." & _Clamp(Int($iMode), 0, 2))
EndFunc   ;==>_DiskSpd_CacheName

; Display names of the test types (long / short)
Func _DiskSpd_TestName($iTest)
    Return _T("disk.name." & $iTest)
EndFunc   ;==>_DiskSpd_TestName

Func _DiskSpd_TestShort($iTest)
    Return _T("disk.short." & $iTest)
EndFunc   ;==>_DiskSpd_TestShort

Func _DiskSpd_IsSeq($iTest)
    Return ($iTest = $DT_SEQWRITE Or $iTest = $DT_SEQREAD)
EndFunc   ;==>_DiskSpd_IsSeq

Func _DiskSpd_IsWrite($iTest)
    Return ($iTest = $DT_SEQWRITE Or $iTest = $DT_RNDWRITE)
EndFunc   ;==>_DiskSpd_IsWrite

; Block size in KB for a test type (sequential or random setting)
Func _DiskSpd_BlockKB($iTest)
    If _DiskSpd_IsSeq($iTest) Then Return _Clamp(_CfgInt("DiskSpd.SeqBlockKB"), 1, 65536)
    Return _Clamp(_CfgInt("DiskSpd.RndBlockKB"), 1, 65536)
EndFunc   ;==>_DiskSpd_BlockKB

; 1024 -> "1M", 4 -> "4K"
Func _DiskSpd_BlockLabel($iKB)
    If $iKB >= 1024 And Mod($iKB, 1024) = 0 Then Return ($iKB / 1024) & "M"
    Return $iKB & "K"
EndFunc   ;==>_DiskSpd_BlockLabel

; Arguments for one DiskSpd test (without program path). $bCreate = create the test file.
Func _DiskSpd_BuildArgs($sFile, $iTest, $bCreate)
    Local $bSeq = _DiskSpd_IsSeq($iTest)
    Local $bWrite = _DiskSpd_IsWrite($iTest)
    Local $iBlock = _DiskSpd_BlockKB($iTest)
    Local $iQueue, $iThreads
    If $bSeq Then
        $iQueue = _Clamp(_CfgInt("DiskSpd.SeqQueue"), 1, 256)
        $iThreads = _Clamp(_CfgInt("DiskSpd.SeqThreads"), 1, 64)
    Else
        $iQueue = _Clamp(_CfgInt("DiskSpd.RndQueue"), 1, 256)
        $iThreads = _Clamp(_CfgInt("DiskSpd.RndThreads"), 1, 64)
    EndIf
    Local $s = ""
    If $bCreate Then $s &= "-c" & _Clamp(_CfgEffInt("DiskSpd.FileSizeMB"), 16, 4194304) & "M "
    $s &= "-d" & _Clamp(_CfgEffInt("DiskSpd.Duration"), 1, 3600)
    $s &= " -W" & _Clamp(_CfgEffInt("DiskSpd.Warmup"), 0, 600)
    $s &= " -b" & $iBlock & "K -o" & $iQueue & " -t" & $iThreads
    If $bSeq Then
        $s &= ($iThreads > 1) ? " -si" : " -s"
    Else
        $s &= " -r"
    EndIf
    If $bWrite Then
        $s &= " -w100"
    Else
        $s &= " -w0"
    EndIf
    Switch _CfgInt("DiskSpd.CacheMode")
        Case 0
            $s &= " -Sh"
        Case 1
            $s &= " -Su"
    EndSwitch
    If $bWrite And _CfgBool("DiskSpd.RandomData") Then $s &= " -Z" & _Max(1024, $iBlock * 2) & "K"
    $s &= " -L"
    Local $sExtra = StringStripWS(_Cfg("DiskSpd.ExtraArgs"), 3)
    If $sExtra <> "" Then $s &= " " & $sExtra
    $s &= ' "' & $sFile & '"'
    Return $s
EndFunc   ;==>_DiskSpd_BuildArgs

; Estimated duration in seconds (first test incl. creating the test file, assuming ~110 MB/s)
Func _DiskSpd_EstimateSec($bCreate)
    Local $f = _CfgEffInt("DiskSpd.Duration") + _CfgEffInt("DiskSpd.Warmup") + 2
    If $bCreate Then $f += _CfgEffInt("DiskSpd.FileSizeMB") / 110
    Return $f
EndFunc   ;==>_DiskSpd_EstimateSec

; Evaluates the text output (first "total:" line = section "Total IO").
; Return array:
;   [0] success  [1] MiB/s  [2] IOPS  [3] average latency ms  [4] latency std. deviation ms
;   [5] error text  [6] bytes transferred  [7] DiskSpd version
Func _DiskSpd_Parse($sOut)
    Local $aR[8] = [False, 0, 0, -1, -1, "", 0, ""]
    Local $aV = StringRegExp($sOut, '(?i)DiskSpd\s+(?:version\s+)?v?(\d+\.\d+(?:\.\d+)?)', 1)
    If Not @error Then $aR[7] = $aV[0]
    Local $aT = StringRegExp($sOut, 'total:\s*(\d+)\s*\|\s*(\d+)\s*\|\s*([\d.,]+)\s*\|\s*([\d.,]+)(?:\s*\|\s*([\d.,]+|N/A)\s*\|\s*([\d.,]+|N/A))?', 1)
    If Not @error Then
        $aR[6] = Number($aT[0])
        $aR[1] = _NumParse($aT[2])
        $aR[2] = _NumParse($aT[3])
        If UBound($aT) > 4 And $aT[4] <> "N/A" And $aT[4] <> "" Then $aR[3] = _NumParse($aT[4])
        If UBound($aT) > 5 And $aT[5] <> "N/A" And $aT[5] <> "" Then $aR[4] = _NumParse($aT[5])
        If $aR[6] > 0 Then
            $aR[0] = True
            Return $aR
        EndIf
        $aR[5] = _T("disk.err.nodata")
    EndIf
    Local $aErr = StringRegExp($sOut, '(?im)^[^\r\n]*\b(?:error|fehler|failed|could not|unable)\b[^\r\n]*$', 3)
    If Not @error Then
        Local $sE = ""
        For $i = 0 To _Min(UBound($aErr), 3) - 1
            If $sE <> "" Then $sE &= " | "
            $sE &= StringStripWS($aErr[$i], 3)
        Next
        $aR[5] = $sE
    ElseIf $aR[5] = "" Then
        $aR[5] = _TF("disk.err.nooutput", _FirstLines($sOut, 2))
    EndIf
    Return $aR
EndFunc   ;==>_DiskSpd_Parse

; Understandable error message (English and German Windows messages)
Func _DiskSpd_FriendlyError($sErr)
    Local $s = StringStripWS($sErr, 3)
    If StringRegExp($s, '(?i)access is denied|zugriff verweigert|error 5\b') Then Return _TF("disk.err.access", $s)
    If StringRegExp($s, '(?i)not enough space|nicht genügend|disk full|error 112\b') Then Return _TF("disk.err.space", $s)
    If StringRegExp($s, '(?i)network (?:name|path)|error 5[39]\b|error 64\b') Then Return _TF("disk.err.network", $s)
    If $s = "" Then Return _T("disk.err.noresult")
    Return $s
EndFunc   ;==>_DiskSpd_FriendlyError
