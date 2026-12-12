# CCNetSpeedCheck – Manual

Version 1.1.0 · © 2026 Markus Debus, CITRO Computer

🌐 [Deutsch](Handbuch.md) · [English](Manual.md) · [Français](Manual.fr.md) · [Español](Manual.es.md) · [Italiano](Manual.it.md) · [Polski](Manual.pl.md) · [Nederlands](Manual.nl.md)

## Contents

1. [Overview](#1-overview)
2. [Installation](#2-installation)
3. [Setting up the remote end (iperf3 server)](#3-setting-up-the-remote-end-iperf3-server)
4. [Operation](#4-operation)
5. [Settings in detail](#5-settings-in-detail)
6. [Understanding the results](#6-understanding-the-results)
7. [Export, history and log](#7-export-history-and-log)
8. [Command line and automation](#8-command-line-and-automation)
9. [Files and locations](#9-files-and-locations)
10. [Troubleshooting](#10-troubleshooting)
11. [Building and testing](#11-building-and-testing)

---

## 1. Overview

CCNetSpeedCheck answers two typical questions from everyday IT work:

- **"How fast is the network between this PC and the device?"**
  This is measured with iperf3 and does not depend on any disks.
- **"How fast can I write to and read from the share?"**
  Here DiskSpd measures the combination of network, SMB protocol and the server's storage.

In addition, latency is measured with ping. The results are compared with the common Ethernet speeds and rated against the link you can expect.

> **Tip:** Only both measurements together show where the bottleneck is. If the network is fast but the share is slow, the problem lies with the server, the SMB configuration or the virus scanner. If both are slow, it is the network.

## 2. Installation

CCNetSpeedCheck needs no installation:

1. Extract the release package and copy the folder anywhere, e.g. `C:\Tools\CCNetSpeedCheck\` or a USB stick. iperf3 and DiskSpd are not included for licensing reasons.
2. Download the tools once and put them into the prepared subfolders:

   | Tool | Folder | Source | Required files |
   |---|---|---|---|
   | iperf3 | `tools\iperf3\` | <https://github.com/ar51an/iperf3-win-builds/releases> | the entire content of `iperf-<version>-win64.zip`: `iperf3.exe`, `cygwin1.dll` |
   | DiskSpd | `tools\diskspd\` | <https://github.com/microsoft/diskspd/releases> | `diskspd.exe` from the `amd64` folder (or `x86`/`ARM64`) or the whole extracted archive |

   **Which iperf3 build?** For CCNetSpeedCheck the variant **without "auth"** (`…-win64.zip`) is always sufficient.
   - The *auth* variants include OpenSSL for the optional iperf3 user authentication. CCNetSpeedCheck does not use it.
   - With *static-auth*, OpenSSL is built into the EXE; with *dynamic-auth* it comes as additional DLLs that must be copied as well.
   - The *win7* variant is only intended for Windows 7 / Server 2008 R2.
   - The builds on iperf.fr are outdated (3.1.3 from 2016) and do not know e.g. `--connect-timeout`.

   More in [tools/README.md](../tools/README.md).

   **Search order:**
   1. Path from *Settings → Programs*
   2. **`tools\iperf3\iperf3.exe`** or **`tools\diskspd\diskspd.exe`**
   3. `tools\diskspd\amd64\diskspd.exe` (matching architecture is chosen)
   4. still supported: `tools\`, `tools\amd64\`, program folder, `..\tools\`, working folder
   5. all folders in `PATH`
3. Optionally **portable**: put a (possibly empty) file `CCNetSpeedCheck.ini` next to the program. Settings, history and log are then stored in the program folder instead of under `%APPDATA%`.

With *Settings → Programs → Check version* you can test whether each tool is found and starts.

## 3. Setting up the remote end (iperf3 server)

The iperf3 measurement is **optional** and off by default. It needs an iperf3 server on the target device, which listens on TCP/UDP port 5201 by default. For simple share tests it is not required: the DiskSpd test measures the throughput over the entire path. iperf3 is worthwhile to assess network and storage separately.

If iperf3 is ticked but no server is reachable, this is **not an error**. The *Upload/Download* rows are shown in grey as "not measured", the reason is listed under *Notes*, and ping and share tests run normally. The exit code is not affected.

| Device | Procedure |
|---|---|
| **Windows PC/server** | Start CCNetSpeedCheck there as well → button *Start this PC as iperf3 server* at the top right of the header. Clicking again stops the server. Alternatively run `iperf3.exe -s` on the command line. |
| **Linux** | `apt install iperf3` or `dnf install iperf3`, then `iperf3 -s`. For permanent operation: `systemctl enable --now iperf3`, if the distribution ships a unit. |
| **Synology / QNAP** | Via SSH, if iperf3 is available (Synology community package, Entware), or as a Docker container, e.g. `networkstatic/iperf3 -s`. |
| **Router / firewall** | Many systems (OPNsense, pfSense, MikroTik with containers) offer iperf3 as a package. |

**Firewall:** incoming connections on port 5201 must be allowed. When the server is started via the button, CCNetSpeedCheck checks the Windows firewall. If it blocks, the program offers to create matching rules (TCP and UDP on the iperf3 port, only for `iperf3.exe`; Windows asks for administrator rights via UAC). The server runs invisibly in the background; its messages (connections, results, errors) appear on the *Log* page. Firewalls from other vendors are not checked. Manually, as administrator:

```bat
netsh advfirewall firewall add rule name="iperf3 TCP" dir=in action=allow protocol=TCP localport=5201
netsh advfirewall firewall add rule name="iperf3 UDP" dir=in action=allow protocol=UDP localport=5201
```

> An iperf3 server only serves **one** test at a time. If another measurement is running, it reports "server is busy".

## 4. Operation

### 4.1 "Measurement" page

**Target**

| Field | Meaning |
|---|---|
| *Target* | Host name, IPv4 or IPv6 address of the device (e.g. `wnas`, `192.168.118.118`, `2001:db8::5`, also `[fe80::1%12]`). **Ping, iperf3 and the share test all refer to this target.** Recently used targets are in the list. |
| *Address* | Only selectable for host names (for an IP address the family is fixed): **Automatic** – Windows chooses the address as for normal copying (default); **IPv4 only** or **IPv6 only** – the measurement uses that IP address; **IPv4 and IPv6 in turn** – all measurements run once per address family, the results appear side by side (marked "v4"/"v6"). If the target has only one address family, only that one is measured. |
| *Check* | Quick check without measuring: name resolution, ping, local adapter with link speed, reachability of the iperf3 port, reachability of the path. A wait dialog shows the current step. For unreachable targets the check can take up to about 30 seconds. *Cancel* takes effect after the current step. |
| *Network throughput (iperf3, optional)* / *Port* | Enables the iperf3 measurement. The port must match the server. |
| *Measure share on the target (DiskSpd)* | Enables the DiskSpd measurement. Enter only the **share** with an optional subfolder, e.g. `data\speedtest`; measured is `\\<target>\data\speedtest` (for IPv6 in the `…ipv6-literal.net` notation). A pasted path `\\<target>\…` is split automatically; if it points to another server, a message appears. A local path like `D:\Test` measures a drive of this PC instead. Write permission is required in the target folder. |
| *User / Password* | Optional for shares with their own logon (e.g. `NAS\admin`). Empty = current Windows logon. The password is **not** saved. |

**Scope**

- *Ping / latency*: Yes or No
- *Profile*:

  | Profile | iperf3 per direction | DiskSpd per test | Test file | Pings |
  |---|---|---|---|---|
  | Quick | 5 s (+1 s omitted) | 10 s (+2 s warm-up) | 1 GB | 5 |
  | Standard | 10 s (+2 s) | 20 s (+5 s) | 4 GB | 10 |
  | Thorough | 30 s (+3 s) | 60 s (+10 s) | 16 GB | 30 |
  | Custom | values from *Settings* | | | |

  All other parameters (streams, block sizes, tests …) always come from the settings.

Below the profile, the scope and the **estimated duration** are shown.

**Run**

*Start measurement* runs all selected steps one after another. The button is disabled immediately. Progress bar, current step, elapsed and remaining time are displayed. The chart updates after every step. *Cancel* stops the running test immediately. The test file is still deleted and a temporarily mapped drive is disconnected again.

Order of the steps (with *IPv4 and IPv6 in turn* once per address family):
1. Resolve target, determine local adapter
2. Ping
3. iperf3 upload, then iperf3 download
4. Prepare share:
   - map drive if needed
   - check folder, free space and write permission
5. DiskSpd: sequential write (creates the test file), sequential read, random write, random read
6. Delete test file, disconnect drive

If the iperf3 connection fails, the second direction is skipped. If the test file cannot be created, the remaining DiskSpd tests are dropped as well. This way no time is wasted.

### 4.2 The chart

- **Expected link (top right in the chart header):** reference for the rating, default **1 Gbit/s**. You can choose 10 Mbit/s to 40 Gbit/s or *Automatic*. *Automatic* uses the link speed of the local adapter through which the target is reached. If it cannot be determined, it is estimated. It can be changed at any time – before, during or after a measurement, also for a measurement loaded from the history. Rating, chart, notes and exports are recalculated immediately.
- **Header:** target, IP address, time, local adapter, expected link (with source) and share.
- **Gauge:** best throughput of the measurement. Network values take precedence, otherwise the best sequential share value is used. The scale is logarithmic (1 M … 10 G). The blue triangle marks the expected link. Without a value the needle rests greyed out at the start of the scale.
- **Rating:**
  - level and share of the expectation
  - level reached (e.g. "Gigabit Ethernet reached – 40 % of 2.5 Gbit/s")
  - upload/download, ping
  - automatic notes
- **Comparison bars:** all throughputs on a logarithmic scale. Dashed lines mark 10 Mbit/s, 100 Mbit/s, 1 Gbit/s, optionally 2.5/5/7.5 Gbit/s, 10 Gbit/s and – as soon as the scale reaches 100 Gbit/s – 40 Gbit/s. If labels are too close together, one moves to the second row or is omitted; the line remains. The blue line represents the expected link. On the right are Mbit/s, MB/s and percent; for random access IOPS and latency.

The bar colour shows the rating (see [section 6](#6-understanding-the-results)). Random access is neutral blue. DiskSpd results are labelled "Share: …" (or "Drive: …" for a local path).

## 5. Settings in detail

All changes apply immediately to the next measurement. They are saved automatically on exit. *Save settings* writes them immediately, *Discard changes* reloads the saved state, *Defaults* resets everything except targets, program paths and language.

### 5.1 iperf3

| Setting | Default | Explanation |
|---|---|---|
| Duration per direction | 10 s | `-t`; only effective in the *Custom* profile |
| Omit ramp-up | 2 s | `-O`; otherwise TCP slow start distorts short measurements |
| Parallel streams | 4 | `-P`; from 1 Gbit/s a single stream often cannot fill the link (CPU, window size). Use 1 stream for a "copy one file" impression. |
| Directions | Upload + Download | Upload = this PC sends; Download = device sends (`-R`) |
| Protocol | TCP | UDP sends at a fixed rate and yields jitter and packet loss |
| UDP Mbit/s | 1000 | **total** target rate; split across the streams (`-b` per stream) |
| TCP window size | empty | `-w`, e.g. `1M` for high latencies (WAN/VPN) |
| Connect timeout | 3000 ms | `--connect-timeout` (iperf3 3.8 or newer); enter 0 for older versions |
| Additional parameters | – | appended unchanged, e.g. `-Z` (zero copy), `-l 64K` |

The IP version results from the *Address* choice on the *Measurement* page.

### 5.2 DiskSpd

| Setting | Default | Explanation |
|---|---|---|
| Test file size | 4096 MB | *Custom* profile. Should be much **larger than the server's RAM**. Otherwise the read test measures the server's RAM cache. |
| Duration per test | 20 s | `-d` |
| Warm-up | 5 s | `-W`, not counted |
| Cache | No cache + write-through (`-Sh`) | `-Sh`: realistic, every write must be confirmed by the server. `-Su`: only the local Windows cache is off. *With cache*: often yields unrealistically high values. |
| Sequential: block / queue / threads | 1024 KB / 8 / 1 | typical copying of large files (`-s`; with more than one thread `-si`, so that the threads share one sequential stream) |
| Random: block / queue / threads | 4 KB / 32 / 4 | many small accesses, e.g. database or Outlook PST (`-r`) |
| Tests | Seq. write, seq. read, random read | Random write is optional because it puts a heavy load on storage |
| Write random data | on | `-Z`; prevents inflated values with compression/deduplication |
| Delete test file | on | Turn off when several measurements run in a row. The file is then re-created next time. |
| Map UNC path as drive | off | Off (default): DiskSpd measures directly via the UNC path; with user/password a connection without drive letter is made and removed afterwards. On: `\\server\share` is temporarily mapped to a free letter and disconnected afterwards – normally not needed. |
| Additional parameters | – | e.g. `-D500` (statistics every 500 ms), `-g100M` (throttling) |

> **Safety note:** The test file is named `CCNSC_<computer name>_test.dat`. Only this one file is deleted; other files in the target folder are not changed. Still, the target folder should be intended for tests (e.g. `\\server\data\_speedtest`).

### 5.3 Ping and general

| Setting | Default | Explanation |
|---|---|---|
| Ping count | 10 | *Custom* profile |
| Ping timeout | 1000 ms | |
| Save results to history automatically | on | |
| Open HTML report after saving | on | |
| 2.5/5/7.5 Gbit/s reference lines | on | multi-gig levels in the chart, the level text and the comparison table |
| Chart scale up to | Automatic | *Automatic*: up to 10 Gbit/s, up to 100 Gbit/s for higher values or a higher expectation. *10 Gbit/s*: fixed scale. *100 Gbit/s*: 40 Gbit/s line always visible, lower ranges slightly compressed. |
| CSV with decimal comma | on | for German Excel; off = decimal point |
| Language | Automatic | at the bottom of the *Settings* page, see 5.5 |

### 5.4 Rating

| Setting | Default |
|---|---|
| "Excellent" from | 85 % of the net expectation |
| "Good" from | 60 % |
| "Fair" from | 35 %, below "Poor" |
| TCP net efficiency | 95 % of nominal |

### 5.5 Language

CCNetSpeedCheck is multilingual. Built in are **German, English, French, Spanish, Italian, Polish** and **Dutch**.

- **Automatic (default):** the Windows display language is used. For languages without a translation the English interface appears.
- **Set manually:** *Settings → Language / Sprache*. The change is saved and takes effect after a restart; CCNetSpeedCheck offers the restart right away.
- **Command line:** `/lang=de|en|fr|es|it|pl|nl|auto` (also saved).
- **INI:** `[General] Language=auto|de|en|fr|es|it|pl|nl`

The language also determines the number and date format in the interface, report and text summary (e.g. English `1,234.5` / `2026-12-06`, German `1.234,5` / `06.12.2026`). The CSV decimal separator is still controlled by *CSV with decimal comma*. *Open manual* shows the manual in the interface language (German, English, French, Spanish, Italian, Polish or Dutch); if the file is missing next to the program, the version on GitHub is opened.

**Adding another language:** copy `lang\templates\en.lng` as `lang\<code>.lng` (e.g. `lang\pt.lng`) next to the program and adapt it:

```
@Code=pt
@Name=Português
@LangIds=16            primary Windows language ID (hex), several separated by commas
@Decimal=,
@Thousands=.           (spaces are allowed)
@DateFormat=dd/MM/yyyy
ui.tab.measure=Medição
…
```

`%1`, `%2` … are placeholders, `\n` is a line break. Missing entries are shown in English. A `.lng` file of a built-in language in `lang\` overrides individual built-in texts. Save the file as UTF-8. Translations are welcome in the project.

History entries already saved keep the labels of the language in which they were measured.

## 6. Understanding the results

### 6.1 Net instead of gross

A gigabit link never transfers 1000 Mbit/s of **payload**. Ethernet frames, preamble, inter-frame gaps as well as IP and TCP headers cost around 5 % at MTU 1500. On Windows (without TCP timestamps) at most about **950 Mbit/s ≈ 119 MB/s** are therefore possible. CCNetSpeedCheck rates against this net value (TCP net efficiency 95 %). If a measurement reaches 950 Mbit/s, it shows "100 % – Excellent". Values up to 105 % count as measurement tolerance and are shown as 100 %; only above that the actual share appears, with the note that the expectation is probably too low.

| Nominal | net TCP ≈ | ≈ MB/s |
|---|---|---|
| 10 Mbit/s | 9.5 Mbit/s | 1.2 |
| 100 Mbit/s | 95 Mbit/s | 11.9 |
| 1 Gbit/s | 950 Mbit/s | 119 |
| 2.5 Gbit/s | 2.38 Gbit/s | 297 |
| 5 Gbit/s | 4.75 Gbit/s | 594 |
| 7.5 Gbit/s | 7.13 Gbit/s | 891 |
| 10 Gbit/s | 9.5 Gbit/s | 1,188 |
| 40 Gbit/s | 38 Gbit/s | 4,750 |

### 6.2 Rating levels

| Colour | Level | Meaning |
|---|---|---|
| 🟢 green | Excellent (≥ 85 %) | The link is practically fully used. |
| 🟢 light green | Good (≥ 60 %) | fine, slight reserves |
| 🟡 yellow | Fair (≥ 35 %) | noticeably below its capabilities |
| 🔴 red | Poor (< 35 %) | clear problem |
| 🔵 blue | not rated | random access (IOPS) – depends on the storage, not on the link |

Ping is rated separately:

| Ping avg | Level |
|---|---|
| ≤ 1 ms without loss | excellent (LAN) |
| ≤ 5 ms | good |
| ≤ 30 ms | fair (WAN/VPN) |
| above or ≥ 5 % loss | poor |

### 6.3 Typical patterns

| Observation | Possible cause |
|---|---|
| ≈ 950 Mbit/s with a 10 Gbit/s adapter ("Poor", note "matches 1 Gbit/s quite exactly") | A section of the path only runs at 1 Gbit/s: switch port/uplink, the remote end (NAS) or its network card. If this is intended, choose 1 Gbit/s as *Expected link*; the rating is then against this path. |
| ≈ 95 Mbit/s instead of 950 Mbit/s | Port or cable negotiated only 100 Mbit/s (broken wires, old switch, power saving) |
| Upload ≠ download (> 30 %) | Duplex mismatch, driver/offloading, Wi-Fi, CPU load on one side |
| Many retransmits | Packet loss: cable, switch buffers, MTU problems, congested path |
| Network fast, share slow | Storage (HDD/RAID), SMB signing/encryption, virus scanner, busy server |
| Reading faster than possible (e.g. 3 Gbit/s over 1 Gbit/s) | Test file smaller than the server cache – enlarge the test file |
| Writing much slower than reading | Write-through (`-Sh`) on storage without write cache, parity RAID, SMR disks |
| Values vary a lot | Wi-Fi, parallel load, power saving – measure several times, *Thorough* profile |

More background: [Methodology](Methodology.md).

## 7. Export, history and log

- **HTML report:** a single file with key data, chart (embedded), result table, notes, comparison table and test parameters (only for the tools actually used) including command lines. Suitable for archiving, printing and sending.
- **Chart as PNG:** the chart at 980 × 700 pixels
- **Copy text:** compact summary for tickets/e-mails
- **Export CSV:** all values of the current measurement
- **History:** every finished measurement is appended to `CCNetSpeedCheck_Verlauf.csv`.
  - *Show measurement* (or double-click) loads an earlier measurement back into the chart. It can then be exported again.
  - *Open CSV* opens the file, e.g. in Excel for before/after comparisons.
- **Log:** every step with time, the exact command lines and optionally the complete raw output of iperf3/DiskSpd. It can additionally be written to `CCNetSpeedCheck.log`. **Ctrl+A** selects the whole log, e.g. for copying into a ticket. The output of a running iperf3 server also appears here.

## 8. Command line and automation

```
CCNetSpeedCheck.exe [options]

/host=<name|IP>       Target: host name, IPv4 or IPv6 address
/share=<path>         Share on the target (e.g. data\test) or local path (enables DiskSpd)
/ip=<auto|4|6|both>   Address for host names (both = IPv4 and IPv6 in turn)
/user=<user>          User for the share
/pass=<password>      Password (caution: visible in the process list)
/port=<n>             iperf3 port
/profile=<quick|standard|thorough|custom>
/expected=<Mbit/s>    Expected link (0 = automatic)
/lang=<auto|de|en|fr|es|it|pl|nl>   User interface language (saved)
/ping /noping  /iperf /noiperf  /disk /nodisk  /tcp /udp
/run                  Start measurement immediately
/report=<file.html>   Save HTML report after the measurement
/csv=<file.csv>       Append results to CSV file (created if needed)
/exit                 Exit after the measurement (only together with /run)
/?                    Show help
```

**Exit codes:**

| Code | Meaning |
|---|---|
| 0 | all OK |
| 1 | at least one measurement failed (an unreachable iperf3 server does not count) |
| 2 | canceled |
| 3 | invalid input |

Values from the command line are saved as "recently used", like entries in the interface.

Example of an acceptance measurement of several sites via batch:

```bat
@echo off
setlocal enabledelayedexpansion
for %%H in (nas-hq nas-branch1 nas-branch2) do (
  start /wait "" CCNetSpeedCheck.exe /host=%%H /share=speedtest /profile=standard /run ^
        /report=C:\Acceptance\%%H.html /csv=C:\Acceptance\all.csv /exit
  echo %%H: exit code !errorlevel!
)
```

## 9. Files and locations

| File | Location (default) | Location (portable) |
|---|---|---|
| Settings `CCNetSpeedCheck.ini` | `%APPDATA%\CITRO Computer\CCNetSpeedCheck\` | program folder |
| History `CCNetSpeedCheck_Verlauf.csv` | as above | program folder |
| Log `CCNetSpeedCheck.log` (optional) | as above | program folder |
| Test file `CCNSC_<PC>_test.dat` | in the chosen target folder (only during the measurement) | |
| Additional languages `lang\<code>.lng` | program folder | program folder |

`CCNetSpeedCheck.ini.example` shows all keys with default values.

## 10. Troubleshooting

| Message / symptom | Solution |
|---|---|
| *iperf3.exe was not found* | Copy the files to `tools\iperf3\` (or `diskspd.exe` to `tools\diskspd\`) or enter the path in the settings; test with *Check version*. |
| *Check version* shows no output | A DLL is missing next to `iperf3.exe`: `cygwin1.dll`, with *dynamic-auth* also the OpenSSL DLLs. Copy the entire archive content. |
| Note *No iperf3 server … reachable* | Not an error: no `iperf3 -s` is running on the device (or another port, or a firewall blocks it). Either start iperf3 there or untick *Network throughput (iperf3, optional)*. Details are in the log. |
| iperf3 server runs, still no connection | Firewall on the device or in between; allow port 5201 TCP (for UDP also UDP). On a Windows PC with the server button, CCNetSpeedCheck offers to create the rules. |
| *server is busy* | A test is already running on the server – wait a moment. |
| *unrecognized option --connect-timeout* | iperf3 older than 3.8: set the connect timeout to 0 or update iperf3. |
| Share access via IP address refused (address *IPv4/IPv6 only*) | With a fixed address family the connection uses the IP address; Kerberos is then not possible and Windows uses NTLM. If NTLM is blocked in the network, choose *Automatic* or enter user/password. |
| *Error 1219* when mapping the share | A connection to the server with a different user already exists. Measure without a user or disconnect the existing connection (`net use \\server\share /delete`). |
| *Error 1326 / wrong password* | Enter the user name as `SERVER\user` or `DOMAIN\user`. |
| *No write permission* | Choose a target folder with write permission. |
| *Not enough free space* | Reduce the test file (profile *Quick* or *Custom*). |
| Local adapter "unknown" | WMI query not possible (e.g. restricted rights, VPN adapter). The expectation is then estimated – or set it explicitly under *Expected link*. |
| Ping "no reply", iperf3 works | ICMP is blocked by the device's firewall – not critical. |
| Wi-Fi: expectation e.g. "866 Mbit/s" | Windows reports the gross radio rate. Wi-Fi usually reaches only 50–70 % of it net; better choose a fixed expectation. |

For all problems the **log** with the exact command lines helps. They can also be run manually in a command prompt for cross-checking.

## 11. Building and testing

- **Compiling:** open `CCNetSpeedCheck.au3` in SciTE and build with F7 (AutoIt3Wrapper). The directives set file version, product version, description, copyright, product name, company and language 1033 in the file properties.
  - For a new version, increase `Res_Fileversion` and `Res_ProductVersion` **together** and adjust `$CCNSC_VERSION_SRC` in `include\CCNSC_Globals.au3`.
  - `Res_Fileversion_AutoIncrement=y` would only increase the file version; the product version would lag behind.
- **Language texts:** the sources are the files `lang\*.lng`. After changes run `AutoIt3.exe _genlang.au3`; it generates `include\CCNSC_LangData.au3`, which embeds all languages in the EXE. The self-test checks every language for missing keys and placeholders and reports if the embedded data is older than the `.lng` files (then run `_genlang.au3` again).
- **Release packages:** `AutoIt3.exe _release.au3` generates the language data, checks (Au3Check, self-test), compiles and packs into `release\<version>\`:
  - `CCNetSpeedCheck_<version>.zip` – program (the measuring tools are not included)
  - `SHA256SUMS.txt`

  Options: `/nozip`, `/nocompile`, `/notests`, `/sign="<command with %1>"`, `/nosign`, `/out=<folder>`. Packing uses 7-Zip, otherwise Windows' `tar.exe`, otherwise PowerShell.
  The EXE is signed **before** packing so that the ZIP and `SHA256SUMS.txt` contain the signed file. The signing command comes from `/sign=`, the environment variable `CCNSC_SIGN` or `_release.local.ini` (`[Release]` `Sign=<command with %1>`, not part of the repository). Without a command the script pauses so that the EXE can be signed manually; afterwards it checks that a signature is present.
- **Syntax check:** `Au3Check.exe -d -w 1 -w 2 -w 3 -w 4 -w 5 -w 6 -w 7 CCNetSpeedCheck.au3`
- **Self-test:** `AutoIt3.exe tests\CCNSC_Tests.au3` checks without a network:
  - parsing of iperf3 (TCP/UDP/errors) and DiskSpd (success/errors)
  - formatting, rating and command lines
  - chart, HTML report and CSV
  - target/address family and firewall helpers
  - all languages (complete, placeholders, embedded data up to date)

  The results are then in `tests\output\`.
