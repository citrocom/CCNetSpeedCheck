# tools – place for the measuring tools

*Deutsche Fassung: [README.de.md](README.de.md)*

CCNetSpeedCheck runs two external programs. For licensing reasons they are **not included** in the release package – download them once from the sources below. There is a prepared subfolder for each; CCNetSpeedCheck looks there first:

```
tools\
  iperf3\     iperf3.exe + cygwin1.dll (+ any further DLLs from the archive)
  diskspd\    diskspd.exe  – or the extracted release with amd64\, x86\, ARM64\
```

## iperf3 (network throughput) → `tools\iperf3\`

The official iperf3 site only offers very old Windows builds (3.1.3 from 2016). Current Windows builds are available e.g. at <https://github.com/ar51an/iperf3-win-builds/releases>. Several archives are offered per version:

| Archive | OpenSSL / authentication | When to use? |
|---|---|---|
| `iperf-<version>-win64.zip` | no | **Recommended.** Suitable for CCNetSpeedCheck in practically all cases. |
| `iperf-<version>-win64-static-auth.zip` | yes, OpenSSL built into the EXE | Only if the iperf3 server requires a user logon (RSA key + user/password). |
| `iperf-<version>-win64-dynamic-auth.zip` | yes, OpenSSL as separate DLLs | Like *static-auth*. The OpenSSL DLLs from the archive must be copied as well. |
| `iperf-<version>-win7-64Bit.zip` | no | Only for Windows 7 / Server 2008 R2. |

**What do "auth", "static" and "dynamic" mean?**
- *auth*: the build supports the optional iperf3 authentication (`--username`, `--rsa-public-key-path`) and therefore needs the crypto library OpenSSL. CCNetSpeedCheck does not use authentication, and common iperf3 servers (NAS, Linux, `iperf3 -s`) do not require it. The *auth* builds bring no benefit.
- *static*: OpenSSL is compiled into `iperf3.exe`. The file is larger but needs no extra OpenSSL DLLs.
- *dynamic*: OpenSSL comes as separate DLLs. The EXE is smaller but only starts if these DLLs are next to it. The DLLs can be replaced independently, e.g. for security updates.

**Procedure:** extract the **entire content** of `iperf-<version>-win64.zip` to `tools\iperf3\` so that `iperf3.exe` and `cygwin1.dll` are there. Then test with *Settings → Programs → Check version*. Without `cygwin1.dll`, iperf3 does not start.

> The iperf3 version on the remote device does not have to be identical; iperf3 versions from 3.x usually work together. The option `--connect-timeout`, which CCNetSpeedCheck uses by default, exists only from iperf3 3.8. With older builds set the connect timeout in the settings to 0.

License of iperf3: BSD-3-Clause (ESnet / Lawrence Berkeley National Laboratory). `cygwin1.dll`: LGPL-3.0-or-later (Cygwin project).

## DiskSpd (share/drive test) → `tools\diskspd\`

- Source: <https://github.com/microsoft/diskspd/releases> (`DiskSpd.zip`)
- The archive contains the folders `amd64` (normal 64-bit PCs/servers, usually the right one), `x86` (32-bit Windows) and `ARM64` (Windows on ARM).
- Either copy only the matching `diskspd.exe` to `tools\diskspd\` or extract the whole archive there. In the second case CCNetSpeedCheck chooses the architecture subfolder automatically.

License of DiskSpd: source code MIT; the prebuilt binaries in `DiskSpd.zip` come with Microsoft license terms (file `EULA`) that do not allow redistribution – which is why they are not bundled.

## Search order

1. Path from *Settings → Programs* (file or folder; absolute, relative to the program folder or with `%VARIABLES%`)
2. **`tools\iperf3\iperf3.exe`** or **`tools\diskspd\diskspd.exe`** (preferred)
3. **`tools\diskspd\<amd64|x86|ARM64>\diskspd.exe`** (extracted DiskSpd release)
4. still supported: `tools\<program>.exe`, `tools\<architecture>\<program>.exe`, program folder, `..\tools\`, working folder
5. all folders in `PATH`
