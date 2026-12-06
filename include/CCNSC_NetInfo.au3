#include-once
; SPDX-License-Identifier: GPL-3.0-or-later
; Copyright (C) 2026 Markus Debus, CITRO Computer
;
; CCNetSpeedCheck – target (host name / IPv4 / IPv6), name resolution, UNC paths,
; local network adapter, TCP port test and ping for IPv4 and IPv6
;
; AutoIt's own TCP functions only support IPv4, so name resolution, the port test and the
; adapter lookup use Winsock/IP Helper directly (GetAddrInfoW, WSAStringToAddressW, connect/select,
; GetBestInterfaceEx).

#include <AutoItConstants.au3>
#include "CCNSC_Globals.au3"
#include "CCNSC_Util.au3"

Global Const $NET_AF_INET = 2, $NET_AF_INET6 = 23

; ===========================================================================
; Target input
; ===========================================================================
; Dotted IPv4 address?
Func _Net_IsIPv4($s)
    Return StringRegExp($s, '^(25[0-5]|2[0-4]\d|1?\d?\d)(\.(25[0-5]|2[0-4]\d|1?\d?\d)){3}$') = 1
EndFunc   ;==>_Net_IsIPv4

; IPv6 address (also with zone index like fe80::1%12); remove square brackets first with _Net_CleanTarget
Func _Net_IsIPv6($s)
    If Not StringInStr($s, ":") Then Return False
    Local $sAddr = StringRegExpReplace($s, '%[0-9A-Za-z_.\-]+$', '')
    If Not StringRegExp($sAddr, '^[0-9A-Fa-f:.]+$') Then Return False
    Local $sBuf = _Net_SockAddr($sAddr, $NET_AF_INET6)
    Return Not @error And IsDllStruct($sBuf)
EndFunc   ;==>_Net_IsIPv6

; Normalises the input: removes white space, a leading "\\", a path part and square brackets around IPv6 addresses
Func _Net_CleanTarget($s)
    $s = StringStripWS($s, 3)
    $s = StringRegExpReplace($s, '^\\\\', '')
    $s = StringRegExpReplace($s, '[\\/].*$', '')
    If StringLeft($s, 1) = "[" And StringRight($s, 1) = "]" Then $s = StringMid($s, 2, StringLen($s) - 2)
    Return $s
EndFunc   ;==>_Net_CleanTarget

; Kind of target: 4 = IPv4 address, 6 = IPv6 address, 0 = host name, -1 = empty
Func _Net_TargetKind($s)
    $s = _Net_CleanTarget($s)
    If $s = "" Then Return -1
    If _Net_IsIPv4($s) Then Return 4
    If _Net_IsIPv6($s) Then Return 6
    Return 0
EndFunc   ;==>_Net_TargetKind

; ===========================================================================
; Name resolution (IPv4 and IPv6)
; ===========================================================================
; Returns an array: [0] = first IPv4 address, [1] = first IPv6 address ("" if none),
; [2] = first address overall (the one Windows prefers). @error = 2 if nothing was found.
; Note: for names without IPv6 (AAAA) record this call can take a few seconds.
Func _Net_ResolveAll($sHost)
    Local $aRes[3] = ["", "", ""]
    $sHost = _Net_CleanTarget($sHost)
    If $sHost = "" Then Return SetError(1, 0, $aRes)
    Switch _Net_TargetKind($sHost)
        Case 4
            $aRes[0] = $sHost
            $aRes[2] = $sHost
            Return $aRes
        Case 6
            $aRes[1] = $sHost
            $aRes[2] = $sHost
            Return $aRes
    EndSwitch
    TCPStartup()
    Local $aCall = DllCall("ws2_32.dll", "int", "GetAddrInfoW", "wstr", $sHost, "ptr", 0, "ptr", 0, "ptr*", 0)
    If @error Or $aCall[0] <> 0 Then
        Local $iErr = @error ? -1 : $aCall[0]
        ; fallback: AutoIt resolution (IPv4 only) – must run before TCPShutdown
        Local $sIP = TCPNameToIP($sHost)
        TCPShutdown()
        If $sIP <> "" Then
            $aRes[0] = $sIP
            $aRes[2] = $sIP
            Return $aRes
        EndIf
        Return SetError(2, $iErr, $aRes)
    EndIf
    Local $pFirst = $aCall[4], $p = $pFirst
    While $p
        Local $tAI = DllStructCreate("int Flags;int Family;int SockType;int Protocol;ulong_ptr AddrLen;ptr CanonName;ptr Addr;ptr Next", $p)
        Local $iFam = DllStructGetData($tAI, "Family")
        If ($iFam = $NET_AF_INET And $aRes[0] = "") Or ($iFam = $NET_AF_INET6 And $aRes[1] = "") Then
            Local $s = _Net_AddrToString(DllStructGetData($tAI, "Addr"), DllStructGetData($tAI, "AddrLen"))
            If $s <> "" Then
                If $iFam = $NET_AF_INET Then
                    $aRes[0] = $s
                Else
                    $aRes[1] = $s
                EndIf
                If $aRes[2] = "" Then $aRes[2] = $s
            EndIf
        EndIf
        $p = DllStructGetData($tAI, "Next")
    WEnd
    DllCall("ws2_32.dll", "none", "FreeAddrInfoW", "ptr", $pFirst)
    TCPShutdown()
    If $aRes[0] = "" And $aRes[1] = "" Then Return SetError(2, 0, $aRes)
    Return $aRes
EndFunc   ;==>_Net_ResolveAll

; Host name -> first IPv4 address (compatibility; "" on error)
Func _Net_Resolve($sHost)
    Local $a = _Net_ResolveAll($sHost)
    If $a[0] = "" Then Return SetError(2, 0, "")
    Return $a[0]
EndFunc   ;==>_Net_Resolve

; sockaddr (pointer) -> text, e.g. "192.168.1.10" or "fe80::1%12"
Func _Net_AddrToString($pAddr, $iLen)
    Local $tBuf = DllStructCreate("wchar[128]")
    Local $aCall = DllCall("ws2_32.dll", "int", "WSAAddressToStringW", "ptr", $pAddr, "dword", $iLen, "ptr", 0, _
            "struct*", $tBuf, "dword*", 128)
    If @error Or $aCall[0] <> 0 Then Return ""
    Return DllStructGetData($tBuf, 1)
EndFunc   ;==>_Net_AddrToString

; Text -> sockaddr structure (IPv4 and IPv6); @extended = length
Func _Net_SockAddr($sAddr, $iFamily)
    Local $tSA = DllStructCreate("byte[28]")
    TCPStartup()
    Local $aCall = DllCall("ws2_32.dll", "int", "WSAStringToAddressW", "wstr", $sAddr, "int", $iFamily, "ptr", 0, _
            "struct*", $tSA, "int*", 28)
    Local $bErr = (@error Or Not IsArray($aCall))
    TCPShutdown()
    If $bErr Then Return SetError(1, 0, 0)
    If $aCall[0] <> 0 Then Return SetError(2, 0, 0)
    Return SetExtended($aCall[5], $tSA)
EndFunc   ;==>_Net_SockAddr

; Winsock address family of an address
Func _Net_Family($sAddr)
    If _Net_IsIPv4($sAddr) Then Return $NET_AF_INET
    Return $NET_AF_INET6
EndFunc   ;==>_Net_Family

; ===========================================================================
; Paths
; ===========================================================================
; Server name for UNC paths: IPv6 addresses are converted to the "…ipv6-literal.net" notation
; (":" -> "-", zone "%" -> "s"), which Windows understands in UNC paths
Func _Net_UncHost($sAddr)
    If _Net_TargetKind($sAddr) <> 6 Then Return _Net_CleanTarget($sAddr)
    Local $s = _Net_CleanTarget($sAddr)
    $s = StringReplace($s, ":", "-")
    $s = StringReplace($s, "%", "s")
    Return $s & ".ipv6-literal.net"
EndFunc   ;==>_Net_UncHost

; Local path like "D:\Test" or "D:"?
Func _Net_IsLocalPath($s)
    Return StringRegExp(StringStripWS($s, 3), '^[A-Za-z]:(\\.*)?$') = 1
EndFunc   ;==>_Net_IsLocalPath

; Reduces the share input to the part after the server.
; "data\test" -> "data\test"; "\\nas\data\test" -> "data\test" (@extended = 1, server in $sServer)
Func _Net_ShareRel($sInput, ByRef $sServer)
    $sServer = ""
    Local $s = StringRegExpReplace(StringStripWS($sInput, 3), '[\\/]+$', '')
    $s = StringReplace($s, "/", "\")
    Local $a = StringRegExp($s, '^\\\\([^\\]+)\\?(.*)$', 1)
    If Not @error Then
        $sServer = $a[0]
        Return SetExtended(1, $a[1])
    EndIf
    Return StringRegExpReplace($s, '^\\+', '')
EndFunc   ;==>_Net_ShareRel

; Full path for DiskSpd: local path unchanged, otherwise \\<target>\<share>
Func _Net_SharePath($sTarget, $sShareRel)
    If _Net_IsLocalPath($sShareRel) Then Return StringRegExpReplace(StringStripWS($sShareRel, 3), '\\+$', '')
    Local $sSrv = ""
    Local $sRel = _Net_ShareRel($sShareRel, $sSrv)
    If $sRel = "" Then Return ""
    Return "\\" & _Net_UncHost($sTarget) & "\" & $sRel
EndFunc   ;==>_Net_SharePath

; "\\server\share\folder" -> "server"
Func _Net_ServerFromPath($sPath)
    Local $a = StringRegExp(StringStripWS($sPath, 3), '^\\\\([^\\]+)', 1)
    If @error Then Return ""
    Return $a[0]
EndFunc   ;==>_Net_ServerFromPath

; Splits a UNC path into share root and sub path.
; "\\srv\data\test" -> $sRoot = "\\srv\data", $sSub = "\test"
Func _Net_SplitUNC($sPath, ByRef $sRoot, ByRef $sSub)
    Local $a = StringRegExp(StringStripWS($sPath, 3), '^(\\\\[^\\]+\\[^\\]+)(.*)$', 1)
    If @error Then Return False
    $sRoot = $a[0]
    $sSub = StringRegExpReplace($a[1], '\\+$', '')
    Return True
EndFunc   ;==>_Net_SplitUNC

; ===========================================================================
; Local adapter
; ===========================================================================
; Determines the local adapter used to reach $sIP (IPv4 or IPv6) and its link speed.
; Returns: [0] interface index, [1] adapter name, [2] speed Mbit/s (0 = unknown), [3] connection name
Func _Net_AdapterInfo($sIP)
    Local $aInfo[4] = [0, "", 0, ""]
    Local $iKind = _Net_TargetKind($sIP)
    If $iKind <> 4 And $iKind <> 6 Then Return SetError(1, 0, $aInfo)
    Local $tSA = _Net_SockAddr(_Net_CleanTarget($sIP), _Net_Family($sIP))
    If @error Then Return SetError(2, 0, $aInfo)
    Local $aBest = DllCall("iphlpapi.dll", "dword", "GetBestInterfaceEx", "struct*", $tSA, "dword*", 0)
    If @error Then Return SetError(3, 0, $aInfo)
    If $aBest[0] <> 0 Then Return SetError(3, $aBest[0], $aInfo)
    $aInfo[0] = $aBest[2]
    $g_sLastComErr = ""
    Local $oWMI = ObjGet("winmgmts:{impersonationLevel=impersonate}!\\.\root\cimv2")
    If Not IsObj($oWMI) Then Return SetError(4, 0, $aInfo)
    Local $oItems = $oWMI.ExecQuery("SELECT Name, NetConnectionID, Speed FROM Win32_NetworkAdapter WHERE InterfaceIndex = " & $aBest[2])
    If Not IsObj($oItems) Then Return SetError(5, 0, $aInfo)
    Local $fSpeed = 0
    For $oItem In $oItems
        $aInfo[1] = String($oItem.Name)
        $aInfo[3] = String($oItem.NetConnectionID)
        $fSpeed = Number($oItem.Speed) / 1000000
        ExitLoop
    Next
    ; an unknown speed is reported by Windows as 2^63-1
    If $fSpeed > 0 And $fSpeed < 1000000 Then $aInfo[2] = $fSpeed
    Return $aInfo
EndFunc   ;==>_Net_AdapterInfo

; ===========================================================================
; TCP port test (IPv4 and IPv6, non-blocking connect with time limit). Host names are resolved first.
; ===========================================================================
Func _Net_TcpProbe($sIP, $iPort, $iTimeoutMs = 1500)
    $sIP = _Net_CleanTarget($sIP)
    If $sIP = "" Then Return False
    If _Net_TargetKind($sIP) = 0 Then
        Local $aR = _Net_ResolveAll($sIP)
        $sIP = ($aR[0] <> "") ? $aR[0] : $aR[1]
        If $sIP = "" Then Return False
    EndIf
    Local $iFam = _Net_Family($sIP)
    Local $tSA = _Net_SockAddr($sIP, $iFam)
    If @error Then Return False
    Local $iLen = @extended
    ; write the port into the sockaddr structure (network byte order, offset 2)
    Local $tPort = DllStructCreate("byte;byte", DllStructGetPtr($tSA) + 2)
    DllStructSetData($tPort, 1, BitAND(BitShift($iPort, 8), 0xFF))
    DllStructSetData($tPort, 2, BitAND($iPort, 0xFF))

    TCPStartup()
    Local $bOk = False
    Local $aSock = DllCall("ws2_32.dll", "int_ptr", "socket", "int", $iFam, "int", 1, "int", 6)
    If Not @error And $aSock[0] <> -1 Then
        Local $hSock = $aSock[0]
        DllCall("ws2_32.dll", "int", "ioctlsocket", "uint_ptr", $hSock, "ulong", 0x8004667E, "ulong*", 1) ; FIONBIO
        DllCall("ws2_32.dll", "int", "connect", "uint_ptr", $hSock, "struct*", $tSA, "int", $iLen)
        Local $tW = DllStructCreate("uint Count;uint_ptr Sock[1]")
        DllStructSetData($tW, "Count", 1)
        DllStructSetData($tW, "Sock", $hSock, 1)
        Local $tE = DllStructCreate("uint Count;uint_ptr Sock[1]")
        DllStructSetData($tE, "Count", 1)
        DllStructSetData($tE, "Sock", $hSock, 1)
        Local $tTV = DllStructCreate("long Sec;long USec")
        DllStructSetData($tTV, "Sec", Int($iTimeoutMs / 1000))
        DllStructSetData($tTV, "USec", Mod($iTimeoutMs, 1000) * 1000)
        Local $aSel = DllCall("ws2_32.dll", "int", "select", "int", 0, "ptr", 0, "struct*", $tW, "struct*", $tE, "struct*", $tTV)
        If Not @error And $aSel[0] > 0 And DllStructGetData($tW, "Count") > 0 Then
            Local $aOpt = DllCall("ws2_32.dll", "int", "getsockopt", "uint_ptr", $hSock, "int", 0xFFFF, "int", 0x1007, "int*", 0, "int*", 4) ; SO_ERROR
            $bOk = (Not @error And $aOpt[0] = 0 And $aOpt[4] = 0)
        EndIf
        DllCall("ws2_32.dll", "int", "closesocket", "uint_ptr", $hSock)
    EndIf
    TCPShutdown()
    Return $bOk
EndFunc   ;==>_Net_TcpProbe

; ===========================================================================
; Ping (IPv4 via AutoIt, IPv6 via ping.exe -6 because AutoIt's Ping() only supports IPv4)
; ===========================================================================
; Returns the round-trip time in ms (>= 0) or -1 if there is no reply
Func _Net_PingOnce($sAddr, $iTimeoutMs)
    $sAddr = _Net_CleanTarget($sAddr)
    If _Net_TargetKind($sAddr) <> 6 Then
        Local $iMs = Ping($sAddr, $iTimeoutMs)
        If @error Then Return -1
        Return $iMs
    EndIf
    ; IPv6: ping.exe (output depends on the Windows language – only "=<number>ms" or "<1ms" is evaluated)
    Local $iPid = Run(@SystemDir & '\ping.exe -6 -n 1 -w ' & $iTimeoutMs & ' ' & $sAddr, @SystemDir, @SW_HIDE, $STDOUT_CHILD)
    If $iPid = 0 Then Return -1
    If Not ProcessWaitClose($iPid, Int($iTimeoutMs / 1000) + 5) Then ProcessClose($iPid)
    Local $sOut = StdoutRead($iPid)
    Local $a = StringRegExp($sOut, '(?i)[=<]\s*(\d+)\s*ms', 1)
    If @error Then Return -1
    Return Int($a[0])
EndFunc   ;==>_Net_PingOnce
