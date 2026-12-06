#include-once
; SPDX-License-Identifier: GPL-3.0-or-later
; Copyright (C) 2026 Markus Debus, CITRO Computer
;
; CCNetSpeedCheck – checks the Windows firewall and creates rules for the iperf3 server
; (firewalls from other vendors are not detected). Uses the COM object HNetCfg.FwPolicy2;
; rules are created with netsh in an elevated command prompt (UAC).

#include <WinAPISys.au3>
#include "CCNSC_Util.au3"
#include "CCNSC_Lang.au3"

Global Const $FW_ALLOWED = 0, $FW_OFF = 1, $FW_BLOCKED = 2, $FW_UNKNOWN = 3
Global Const $FW_RULE_PREFIX = "CCNetSpeedCheck iperf3"

; Checks whether incoming connections to iperf3 on $iPort are allowed for the active profiles.
; Returns $FW_ALLOWED, $FW_OFF, $FW_BLOCKED or $FW_UNKNOWN; @extended = active profiles with firewall (bit mask:
; 1 = domain, 2 = private, 4 = public). Block rules are not evaluated (they are rare for this case).
Func _Fw_Check($sExe, $iPort)
    Local $oFw = ObjCreate("HNetCfg.FwPolicy2")
    If Not IsObj($oFw) Then Return $FW_UNKNOWN
    Local $iCur = $oFw.CurrentProfileTypes
    If @error Or Not IsNumber($iCur) Or $iCur = 0 Then Return $FW_UNKNOWN
    Local $iOn = 0, $iBlock = 0
    Local $aBits[3] = [1, 2, 4]
    For $iBit In $aBits
        If Not BitAND($iCur, $iBit) Then ContinueLoop
        If $oFw.FirewallEnabled($iBit) Then
            $iOn = BitOR($iOn, $iBit)
            ; DefaultInboundAction: 0 = block, 1 = allow
            If $oFw.DefaultInboundAction($iBit) = 0 Then $iBlock = BitOR($iBlock, $iBit)
        EndIf
    Next
    If $iOn = 0 Then Return $FW_OFF
    If $iBlock = 0 Then Return SetExtended($iOn, $FW_ALLOWED)

    Local $sExeL = StringLower($sExe)
    Local $oRules = $oFw.Rules
    If Not IsObj($oRules) Then Return SetExtended($iOn, $FW_UNKNOWN)
    For $oR In $oRules
        If Not $oR.Enabled Then ContinueLoop
        If $oR.Direction <> 1 Or $oR.Action <> 1 Then ContinueLoop ; inbound, allow
        If Not BitAND($oR.Profiles, $iBlock) Then ContinueLoop
        Local $iProto = $oR.Protocol
        If $iProto <> 6 And $iProto <> 256 Then ContinueLoop ; TCP or any protocol
        Local $sApp = StringLower(_WinAPI_ExpandEnvironmentStrings(String($oR.ApplicationName)))
        If $sApp <> "" And $sApp <> $sExeL Then ContinueLoop
        Local $sPorts = String($oR.LocalPorts)
        If $iProto = 256 Then $sPorts = "*"
        ; a rule without program and without port restriction does not count as a specific exception
        If $sApp = "" And ($sPorts = "*" Or $sPorts = "") Then ContinueLoop
        If _Fw_PortMatch($sPorts, $iPort) Then Return SetExtended($iOn, $FW_ALLOWED)
    Next
    Return SetExtended($iOn, $FW_BLOCKED)
EndFunc   ;==>_Fw_Check

; "5201", "5000-5300", "80,443,5201", "*" -> contains $iPort?
Func _Fw_PortMatch($sPorts, $iPort)
    $sPorts = StringStripWS($sPorts, 8)
    If $sPorts = "*" Or $sPorts = "" Then Return True
    Local $aParts = StringSplit($sPorts, ",", 2)
    For $sPart In $aParts
        Local $a = StringSplit($sPart, "-", 2)
        If UBound($a) = 2 Then
            If $iPort >= Int($a[0]) And $iPort <= Int($a[1]) Then Return True
        ElseIf Int($sPart) = $iPort Then
            Return True
        EndIf
    Next
    Return False
EndFunc   ;==>_Fw_PortMatch

; Names of the profiles in the bit mask (e.g. "Private, Public")
Func _Fw_ProfileNames($iMask)
    Local $s = ""
    Local $aBits[3] = [1, 2, 4]
    For $iBit In $aBits
        If BitAND($iMask, $iBit) Then $s &= ($s = "" ? "" : ", ") & _T("fw.profile." & $iBit)
    Next
    Return $s
EndFunc   ;==>_Fw_ProfileNames

; Creates inbound rules for iperf3 (TCP and UDP, only for this program and this port).
; Existing rules with the same name are replaced. Asks for administrator rights via UAC.
; Returns True if netsh succeeded.
Func _Fw_AddRules($sExe, $iPort)
    Local $sBase = $FW_RULE_PREFIX & " " & $iPort
    Local $sCmd = '/c netsh advfirewall firewall delete rule name="' & $sBase & ' TCP" >nul 2>&1 & ' & _
            'netsh advfirewall firewall delete rule name="' & $sBase & ' UDP" >nul 2>&1 & ' & _
            'netsh advfirewall firewall add rule name="' & $sBase & ' TCP" dir=in action=allow protocol=TCP localport=' & $iPort & _
            ' program="' & $sExe & '" profile=any enable=yes && ' & _
            'netsh advfirewall firewall add rule name="' & $sBase & ' UDP" dir=in action=allow protocol=UDP localport=' & $iPort & _
            ' program="' & $sExe & '" profile=any enable=yes'
    Local $iRc = ShellExecuteWait(@ComSpec, $sCmd, @SystemDir, "runas", @SW_HIDE)
    If @error Then Return SetError(1, 0, False) ; UAC declined
    Return $iRc = 0
EndFunc   ;==>_Fw_AddRules
