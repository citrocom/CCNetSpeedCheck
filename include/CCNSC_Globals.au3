#include-once
; SPDX-License-Identifier: GPL-3.0-or-later
; Copyright (C) 2026 Markus Debus, CITRO Computer
;
; CCNetSpeedCheck – global constants and data structures
; This module only contains declarations, no logic.

Global Const $CCNSC_NAME = "CCNetSpeedCheck"
; Must match #AutoIt3Wrapper_Res_Fileversion in the main script. The compiled program reads its
; version from the file properties instead (see _App_Version()); _release.au3 checks both values.
Global Const $CCNSC_VERSION_SRC = "1.1.0"
Global Const $CCNSC_URL = "https://github.com/citrocom/CCNetSpeedCheck"
Global Const $CCNSC_URL_IPERF = "https://github.com/ar51an/iperf3-win-builds/releases"
Global Const $CCNSC_URL_DISKSPD = "https://github.com/microsoft/diskspd/releases"

; ---------------------------------------------------------------------------
; Results of a measurement
; ---------------------------------------------------------------------------
; Kind of result
Global Enum $KIND_PING = 0, $KIND_NET, $KIND_DISK
Global Const $g_aKindId[3] = ["PING", "NET", "DISK"]

; Fields of a result record ($g_aResults[n][$R_COUNT])
;   $R_NAME  long display name, $R_SHORT short name (chart labels)
;   $R_MBIT  throughput in Mbit/s (decimal, 1 Mbit = 1,000,000 bit)
;   $R_IOPS  I/O operations per second (DiskSpd only)
;   $R_LAT   average latency in ms (ping / DiskSpd)
;   $R_P1..4 kind-specific values:
;            PING: P1 = min ms, P2 = max ms, P3 = loss %, P4 = packets sent
;            NET : P1 = TCP retransmits (-1 = n/a), P2 = jitter ms (-1), P3 = loss % (-1), P4 = direction (0 = upload, 1 = download)
;            DISK: P1 = MiB/s, P2 = latency standard deviation ms, P3 = block size KB, P4 = test type ($DT_*)
;   $R_EXTRA details text, $R_OK success flag, $R_ERR error text, $R_CMD command line used
;   $R_SKIP  reason for "not measured" ($SKIP_*); 0 = measured or a real error.
;            A skipped result is shown as a note and does not count as an error.
Global Enum $R_KIND = 0, $R_NAME, $R_SHORT, $R_MBIT, $R_IOPS, $R_LAT, $R_P1, $R_P2, $R_P3, $R_P4, _
        $R_EXTRA, $R_OK, $R_ERR, $R_CMD, $R_SKIP, $R_COUNT
Global $g_aResults[0][$R_COUNT]
Global Enum $SKIP_NONE = 0, $SKIP_NOSERVER, $SKIP_NOTOOL

; Metadata of the run currently displayed (map, accessed via _RunGet/_RunSet)
Global $g_mRun[]

; ---------------------------------------------------------------------------
; DiskSpd test types
; ---------------------------------------------------------------------------
Global Enum $DT_SEQWRITE = 0, $DT_SEQREAD, $DT_RNDWRITE, $DT_RNDREAD
Global Const $g_aDiskTestKey[4] = ["DiskSpd.SeqWrite", "DiskSpd.SeqRead", "DiskSpd.RndWrite", "DiskSpd.RndRead"]
; Display names: language keys disk.name.<n> and disk.short.<n>

; ---------------------------------------------------------------------------
; Rating
; ---------------------------------------------------------------------------
Global Enum $RATE_NONE = 0, $RATE_WEAK, $RATE_OK, $RATE_GOOD, $RATE_EXCELLENT
; Level names: language keys rate.<n> (see _RateName())
Global Const $g_aRateColor[5] = [0xFF90A4AE, 0xFFE53935, 0xFFF9A825, 0xFF7CB342, 0xFF2E9E5B]
Global Const $g_aRateHtml[5] = ["#90A4AE", "#E53935", "#F9A825", "#7CB342", "#2E9E5B"]
; Colour for results that are not rated (e.g. random 4K access)
Global Const $CC_INFO = 0xFF5C8DB8
Global Const $CC_INFO_HTML = "#5C8DB8"

; Reference speeds: [nominal Mbit/s, standard ("" = intermediate level), multi-gig only (1)]
; Names: language keys ref.name.<Mbit>. The intermediate levels 2.5 / 5 / 7.5 Gbit/s can be
; switched off with "General.ShowMultiGig".
Global Const $g_aRef[8][3] = [ _
        [10, "10BASE-T", 0], _
        [100, "100BASE-TX", 0], _
        [1000, "1000BASE-T", 0], _
        [2500, "2.5GBASE-T", 1], _
        [5000, "5GBASE-T", 1], _
        [7500, "", 1], _
        [10000, "10GBASE-T / SFP+", 0], _
        [40000, "40GBASE-SR4 / QSFP+", 0]]

; Conversion MiB/s (DiskSpd) -> Mbit/s (decimal): 1,048,576 bytes * 8 / 1,000,000
Global Const $MIBPS_TO_MBIT = 8.388608
