#include-once
; SPDX-License-Identifier: GPL-3.0-or-later
; Copyright (C) 2026 Markus Debus, CITRO Computer
;
; CCNetSpeedCheck – iperf3: builds the command line and evaluates the JSON output (-J)
;
; Terms:
;   Upload   = this PC sends, the device receives  (iperf3 default direction)
;   Download = the device sends, this PC receives  (iperf3 -R)
; The measured value is the RECEIVER side (sum_received), i.e. the payload rate that
; actually arrived.

#include "CCNSC_Globals.au3"
#include "CCNSC_Util.au3"
#include "CCNSC_Settings.au3"
#include "CCNSC_Lang.au3"

; Arguments for iperf3 (without program path). $sHost is a host name or an IP address
; (IPv6 literals are passed as they are – the address family follows from the target).
Func _IPerf_BuildArgs($sHost, $bReverse)
    Local $iStreams = _Clamp(_CfgInt("IPerf.Streams"), 1, 128)
    Local $s = "-c " & $sHost & " -p " & _Clamp(_CfgInt("IPerf.Port"), 1, 65535)
    $s &= " -t " & _Clamp(_CfgEffInt("IPerf.Duration"), 1, 3600)
    Local $iOmit = _Clamp(_CfgEffInt("IPerf.Omit"), 0, 60)
    If $iOmit > 0 Then $s &= " -O " & $iOmit
    $s &= " -P " & $iStreams
    If $bReverse Then $s &= " -R"
    If _Cfg("IPerf.Protocol") = "UDP" Then
        ; -b applies per stream in iperf3 -> split the total rate across the streams
        Local $fTotal = _Clamp(_CfgNum("IPerf.UdpBandwidth"), 1, 400000)
        $s &= " -u -b " & Ceiling($fTotal / $iStreams) & "M"
    Else
        Local $sWin = StringStripWS(_Cfg("IPerf.Window"), 8)
        If $sWin <> "" Then $s &= " -w " & $sWin
    EndIf
    ; no -4/-6: the address family results from the target (see "Address" on the measurement page)
    Local $iCT = _CfgInt("IPerf.ConnectTimeout")
    If $iCT > 0 Then $s &= " --connect-timeout " & $iCT
    Local $sExtra = StringStripWS(_Cfg("IPerf.ExtraArgs"), 3)
    If $sExtra <> "" Then $s &= " " & $sExtra
    $s &= " -J"
    Return $s
EndFunc   ;==>_IPerf_BuildArgs

; Estimated duration of one iperf3 run in seconds
Func _IPerf_EstimateSec()
    Return _CfgEffInt("IPerf.Duration") + _CfgEffInt("IPerf.Omit") + 2
EndFunc   ;==>_IPerf_EstimateSec

; Evaluates the JSON output. The parser uses regular expressions instead of a full JSON parser;
; this is sufficient for the flat summary objects iperf3 writes in "end".
; Return array:
;   [0] success (True/False)
;   [1] receiver throughput in Mbit/s
;   [2] TCP retransmits (-1 = not available)
;   [3] UDP jitter in ms (-1)
;   [4] UDP loss in % (-1)
;   [5] error text
;   [6] sender throughput in Mbit/s
;   [7] iperf3 version
Func _IPerf_Parse($sJson, $bUdp)
    Local $aR[8] = [False, 0, -1, -1, -1, "", 0, ""]
    Local $aTmp = StringRegExp($sJson, '"version"\s*:\s*"([^"]*)"', 1)
    If Not @error Then $aR[7] = $aTmp[0]
    $aTmp = StringRegExp($sJson, '"error"\s*:\s*"((?:[^"\\]|\\.)*)"', 1)
    If Not @error Then $aR[5] = StringReplace($aTmp[0], '\"', '"')

    ; section "end": { ... } – the first key "end" followed by an object
    ; (inside the intervals "end" is a number).
    Local $aEnd = StringRegExp($sJson, '(?s)"end"\s*:\s*\{(.*)$', 1)
    If @error Then
        If $aR[5] = "" Then $aR[5] = _T("iperf.err.nooutput")
        Return $aR
    EndIf
    Local $sEnd = $aEnd[0]
    Local $sRecv = _IPerf_Obj($sEnd, "sum_received")
    Local $sSent = _IPerf_Obj($sEnd, "sum_sent")
    Local $sSum = _IPerf_Obj($sEnd, "sum")

    Local $fBps = -1
    If $bUdp Then
        ; newer iperf3 versions also report sum_received for UDP, older ones only "sum"
        Local $sUdp = $sRecv
        If $sUdp = "" Then $sUdp = $sSum
        If $sUdp <> "" Then
            $fBps = _IPerf_Num($sUdp, "bits_per_second")
            $aR[3] = _IPerf_Num($sUdp, "jitter_ms")
            $aR[4] = _IPerf_Num($sUdp, "lost_percent")
            If $aR[3] < 0 And $sSum <> "" Then $aR[3] = _IPerf_Num($sSum, "jitter_ms")
            If $aR[4] < 0 And $sSum <> "" Then $aR[4] = _IPerf_Num($sSum, "lost_percent")
        EndIf
        If $sSent <> "" Then $aR[6] = _IPerf_Num($sSent, "bits_per_second") / 1000000
    Else
        If $sRecv <> "" Then $fBps = _IPerf_Num($sRecv, "bits_per_second")
        If $sSent <> "" Then
            $aR[2] = _IPerf_Num($sSent, "retransmits")
            $aR[6] = _IPerf_Num($sSent, "bits_per_second") / 1000000
        EndIf
    EndIf

    If $fBps > 0 Then
        $aR[1] = $fBps / 1000000
        $aR[0] = True
    ElseIf $aR[5] = "" Then
        $aR[5] = _T("iperf.err.nothroughput")
    EndIf
    Return $aR
EndFunc   ;==>_IPerf_Parse

; Content of a flat JSON object "key": { ... } (without nested objects)
Func _IPerf_Obj($sJson, $sKey)
    Local $a = StringRegExp($sJson, '"' & $sKey & '"\s*:\s*\{([^{}]*)\}', 1)
    If @error Then Return ""
    Return $a[0]
EndFunc   ;==>_IPerf_Obj

; Number for a key inside an object (-1 if missing)
Func _IPerf_Num($sObj, $sKey)
    Local $a = StringRegExp($sObj, '"' & $sKey & '"\s*:\s*(-?[0-9.]+(?:[eE][-+]?[0-9]+)?)', 1)
    If @error Then Return -1
    Return Number($a[0])
EndFunc   ;==>_IPerf_Num

; Understandable error message from an iperf3 error text
Func _IPerf_FriendlyError($sErr, $sHost, $iPort)
    Local $s = StringStripWS($sErr, 3)
    If StringRegExp($s, '(?i)connection refused') Then _
            Return _TF("iperf.err.refused", $sHost, $iPort, $s)
    If StringRegExp($s, '(?i)unable to connect|timed out|no route|network is unreachable|host is unreachable') Then _
            Return _TF("iperf.err.noconnect", $sHost, $iPort, $s)
    If StringRegExp($s, '(?i)resolve|unknown host|name or service') Then _
            Return _TF("iperf.err.resolve", $sHost, $s)
    If StringRegExp($s, '(?i)server is busy') Then _
            Return _T("iperf.err.busy")
    If StringRegExp($s, '(?i)unrecognized option|invalid option') Then _
            Return _TF("iperf.err.option", $s)
    If $s = "" Then Return _T("iperf.err.noresult")
    Return $s
EndFunc   ;==>_IPerf_FriendlyError

; Is the error a connection problem (further runs are pointless; treated as "no server")?
Func _IPerf_IsConnError($sErr)
    Return StringRegExp($sErr, '(?i)unable to connect|connection refused|timed out|no route|unreachable|resolve|unknown host') = 1
EndFunc   ;==>_IPerf_IsConnError
