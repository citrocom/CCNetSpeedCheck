# tools – Ablage für die Messwerkzeuge

*English version: [README.md](README.md)*

CCNetSpeedCheck ruft zwei externe Programme auf. Aus Lizenzgründen sind sie **nicht im Release-Paket enthalten** – sie werden einmalig aus den unten genannten Quellen heruntergeladen. Für beide gibt es einen vorbereiteten Unterordner; dort sucht CCNetSpeedCheck zuerst:

```
tools\
  iperf3\     iperf3.exe + cygwin1.dll (+ ggf. weitere DLLs aus dem Archiv)
  diskspd\    diskspd.exe  – oder das entpackte Release mit amd64\, x86\, ARM64\
```

## iperf3 (Netzwerkdurchsatz) → `tools\iperf3\`

Die offizielle iperf3-Seite bietet für Windows nur sehr alte Builds an (3.1.3 von 2016). Aktuelle Windows-Builds gibt es z. B. unter <https://github.com/ar51an/iperf3-win-builds/releases>. Pro Version stehen dort mehrere Archive zur Auswahl:

| Archiv | OpenSSL / Anmeldung | Wann verwenden? |
|---|---|---|
| `iperf-<Version>-win64.zip` | nein | **Empfohlen.** Passt für CCNetSpeedCheck in praktisch allen Fällen. |
| `iperf-<Version>-win64-static-auth.zip` | ja, OpenSSL ist fest in die EXE eingebaut | Nur wenn der iperf3-Server eine Benutzeranmeldung (RSA-Schlüssel + Benutzer/Kennwort) verlangt. |
| `iperf-<Version>-win64-dynamic-auth.zip` | ja, OpenSSL als separate DLLs | Wie *static-auth*. Die OpenSSL-DLLs aus dem Archiv müssen mit in den Ordner. |
| `iperf-<Version>-win7-64Bit.zip` | nein | Nur für Windows 7 / Server 2008 R2. |

**Was bedeuten „auth“, „static“ und „dynamic“?**
- *auth*: Der Build unterstützt die optionale Anmeldung von iperf3 (`--username`, `--rsa-public-key-path`). Dafür braucht er die Krypto-Bibliothek OpenSSL. CCNetSpeedCheck verwendet keine Anmeldung, und übliche iperf3-Server (NAS, Linux, `iperf3 -s`) verlangen auch keine. Die *auth*-Builds bringen deshalb keinen Vorteil.
- *static*: OpenSSL ist in `iperf3.exe` einkompiliert. Die Datei ist größer, braucht aber keine zusätzlichen OpenSSL-DLLs.
- *dynamic*: OpenSSL liegt als eigene DLLs bei. Die EXE ist kleiner, startet aber nur, wenn diese DLLs daneben liegen. Die DLLs lassen sich unabhängig austauschen, etwa bei Sicherheitsupdates.

**Vorgehen:** Den **gesamten Inhalt** von `iperf-<Version>-win64.zip` nach `tools\iperf3\` entpacken, sodass dort `iperf3.exe` und `cygwin1.dll` liegen. Danach unter *Einstellungen → Programme → Version prüfen* testen. Fehlt `cygwin1.dll`, startet iperf3 nicht.

> Die iperf3-Version auf dem Gegengerät muss nicht identisch sein; iperf3-Versionen ab 3.x arbeiten in der Regel zusammen. Die Option `--connect-timeout`, die CCNetSpeedCheck standardmäßig nutzt, gibt es erst ab iperf3 3.8. Bei älteren Builds den Verbindungs-Timeout in den Einstellungen auf 0 setzen.

Lizenz von iperf3: BSD-3-Clause (ESnet / Lawrence Berkeley National Laboratory). `cygwin1.dll`: LGPL-3.0-or-later (Cygwin-Projekt).

## DiskSpd (Freigabe-/Laufwerkstest) → `tools\diskspd\`

- Quelle: <https://github.com/microsoft/diskspd/releases> (`DiskSpd.zip`)
- Das Archiv enthält die Ordner `amd64` (normale 64-Bit-PCs/Server, meist richtig), `x86` (32-Bit-Windows) und `ARM64` (Windows auf ARM).
- Entweder nur die passende `diskspd.exe` nach `tools\diskspd\` kopieren oder das ganze Archiv dorthin entpacken. Im zweiten Fall wählt CCNetSpeedCheck den Architektur-Unterordner automatisch.

Lizenz von DiskSpd: Quelltext MIT; die fertigen Programmdateien in `DiskSpd.zip` stehen unter Microsoft-Lizenzbedingungen (Datei `EULA`), die eine Weitergabe nicht erlauben – deshalb liegen sie nicht bei.

## Suchreihenfolge

1. Pfad aus *Einstellungen → Programme* (Datei oder Ordner; absolut, relativ zum Programmordner oder mit `%VARIABLEN%`)
2. **`tools\iperf3\iperf3.exe`** bzw. **`tools\diskspd\diskspd.exe`** (bevorzugt)
3. **`tools\diskspd\<amd64|x86|ARM64>\diskspd.exe`** (entpacktes DiskSpd-Release)
4. weiterhin unterstützt: `tools\<Programm>.exe`, `tools\<Architektur>\<Programm>.exe`, Programmordner, `..\tools\`, Arbeitsordner
5. alle Ordner im `PATH`
