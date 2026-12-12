# CCNetSpeedCheck – Handbuch

Version 1.1.0 · © 2026 Markus Debus, CITRO Computer

🌐 [Deutsch](Handbuch.md) · [English](Manual.md) · [Français](Manual.fr.md) · [Español](Manual.es.md) · [Italiano](Manual.it.md) · [Polski](Manual.pl.md) · [Nederlands](Manual.nl.md)

## Inhalt

1. [Überblick](#1-überblick)
2. [Installation](#2-installation)
3. [Gegenstelle einrichten (iperf3-Server)](#3-gegenstelle-einrichten-iperf3-server)
4. [Bedienung](#4-bedienung)
5. [Einstellungen im Detail](#5-einstellungen-im-detail)
6. [Ergebnisse verstehen](#6-ergebnisse-verstehen)
7. [Export, Verlauf und Protokoll](#7-export-verlauf-und-protokoll)
8. [Befehlszeile und Automatisierung](#8-befehlszeile-und-automatisierung)
9. [Dateien und Speicherorte](#9-dateien-und-speicherorte)
10. [Fehlersuche](#10-fehlersuche)
11. [Kompilieren und Testen](#11-kompilieren-und-testen)

---

## 1. Überblick

CCNetSpeedCheck beantwortet zwei typische Fragen aus dem IT-Alltag:

- **„Wie schnell ist das Netzwerk zwischen diesem PC und dem Gerät?“**
  Die Messung läuft mit iperf3 und ist unabhängig von Festplatten.
- **„Wie schnell kann ich auf die Freigabe schreiben und von ihr lesen?“**
  Hier misst DiskSpd das Zusammenspiel aus Netzwerk, SMB-Protokoll und Speichersystem des Servers.

Hinzu kommt eine Latenzmessung per Ping. Die Ergebnisse werden mit den üblichen Ethernet-Geschwindigkeiten verglichen. Die Bewertung richtet sich nach der Verbindung, die zu erwarten ist.

> **Tipp:** Erst beide Messungen zusammen zeigen, wo der Engpass liegt. Ist das Netzwerk schnell, die Freigabe aber langsam, liegt das Problem beim Server, bei der SMB-Konfiguration oder beim Virenscanner. Sind beide langsam, liegt es am Netzwerk.

## 2. Installation

CCNetSpeedCheck braucht keine Installation:

1. Release-Paket entpacken und den Ordner an einen beliebigen Ort kopieren, z. B. `C:\Tools\CCNetSpeedCheck\` oder einen USB-Stick. iperf3 und DiskSpd sind aus Lizenzgründen nicht enthalten.
2. Die Werkzeuge einmal herunterladen und in die vorbereiteten Unterordner legen:

   | Werkzeug | Ordner | Bezugsquelle | Benötigte Dateien |
   |---|---|---|---|
   | iperf3 | `tools\iperf3\` | <https://github.com/ar51an/iperf3-win-builds/releases> | gesamter Inhalt von `iperf-<Version>-win64.zip`: `iperf3.exe`, `cygwin1.dll` |
   | DiskSpd | `tools\diskspd\` | <https://github.com/microsoft/diskspd/releases> | `diskspd.exe` aus dem Ordner `amd64` (bzw. `x86`/`ARM64`) oder das ganze entpackte Archiv |

   **Welcher iperf3-Build?** Für CCNetSpeedCheck genügt immer die Variante **ohne „auth“** (`…-win64.zip`).
   - Die *auth*-Varianten bringen OpenSSL für die optionale iperf3-Benutzeranmeldung mit. CCNetSpeedCheck nutzt diese Anmeldung nicht.
   - Bei *static-auth* ist OpenSSL in die EXE eingebaut, bei *dynamic-auth* liegt es als zusätzliche DLLs bei, die mitkopiert werden müssen.
   - Die *win7*-Variante ist nur für Windows 7 / Server 2008 R2 gedacht.
   - Die Builds auf iperf.fr sind veraltet (3.1.3 von 2016) und kennen z. B. `--connect-timeout` nicht.

   Mehr dazu in [tools/README.de.md](../tools/README.de.md).

   **Suchreihenfolge:**
   1. Pfad aus *Einstellungen → Programme*
   2. **`tools\iperf3\iperf3.exe`** bzw. **`tools\diskspd\diskspd.exe`**
   3. `tools\diskspd\amd64\diskspd.exe` (Architektur passend gewählt)
   4. weiterhin unterstützt: `tools\`, `tools\amd64\`, Programmordner, `..\tools\`, Arbeitsordner
   5. alle Ordner im `PATH`
3. Optional **portabel**: Eine (auch leere) Datei `CCNetSpeedCheck.ini` neben das Programm legen. Dann landen Einstellungen, Verlauf und Protokoll im Programmordner statt unter `%APPDATA%`.

Mit *Einstellungen → Programme → Version prüfen* kannst du testen, ob das jeweilige Werkzeug gefunden wird und startet.

## 3. Gegenstelle einrichten (iperf3-Server)

Die iperf3-Messung ist **optional** und standardmäßig ausgeschaltet. Sie braucht auf dem Zielgerät einen iperf3-Server, der standardmäßig auf TCP/UDP-Port 5201 lauscht. Für einfache Tests einer Freigabe ist sie nicht nötig: Der DiskSpd-Test misst den Durchsatz über die gesamte Strecke. iperf3 lohnt sich, um Netzwerk und Speichersystem getrennt zu beurteilen.

Ist iperf3 angehakt, aber kein Server erreichbar, gilt das **nicht als Fehler**. Die Zeilen *Upload/Download* erscheinen grau als „nicht gemessen“, unter *Hinweise* steht der Grund, und Ping und Freigabe-Test laufen normal. Der Exitcode bleibt davon unberührt.

| Gerät | Vorgehen |
|---|---|
| **Windows-PC/-Server** | Ebenfalls CCNetSpeedCheck starten → Schaltfläche *Diesen PC als iperf3-Server starten* oben rechts in der Kopfzeile. Ein erneuter Klick beendet den Server. Alternativ an der Kommandozeile `iperf3.exe -s` ausführen. |
| **Linux** | `apt install iperf3` bzw. `dnf install iperf3`, dann `iperf3 -s`. Für Dauerbetrieb: `systemctl enable --now iperf3`, sofern die Distribution eine Unit mitliefert. |
| **Synology / QNAP** | Per SSH, sofern iperf3 vorhanden ist (Synology-Community-Paket, Entware), oder als Docker-Container, z. B. `networkstatic/iperf3 -s`. |
| **Router / Firewall** | Viele Systeme (OPNsense, pfSense, MikroTik mit Container) bieten iperf3 als Paket. |

**Firewall:** Eingehende Verbindungen auf Port 5201 müssen erlaubt sein. Beim Start des Servers über die Schaltfläche prüft CCNetSpeedCheck die Windows-Firewall. Blockiert sie, bietet das Programm an, passende Regeln anzulegen (TCP und UDP auf dem iperf3-Port, nur für `iperf3.exe`; Windows fragt per UAC nach Administratorrechten). Der Server läuft unsichtbar im Hintergrund; seine Meldungen (Verbindungen, Ergebnisse, Fehler) erscheinen auf der Seite *Protokoll*. Firewalls anderer Hersteller werden nicht geprüft. Von Hand geht es als Administrator so:

```bat
netsh advfirewall firewall add rule name="iperf3 TCP" dir=in action=allow protocol=TCP localport=5201
netsh advfirewall firewall add rule name="iperf3 UDP" dir=in action=allow protocol=UDP localport=5201
```

> Ein iperf3-Server bedient immer nur **einen** Test gleichzeitig. Läuft gerade eine andere Messung, meldet er „server is busy“.

## 4. Bedienung

### 4.1 Seite „Messung“

**Ziel**

| Feld | Bedeutung |
|---|---|
| *Ziel* | Hostname, IPv4- oder IPv6-Adresse des Geräts (z. B. `wnas`, `192.168.118.118`, `2001:db8::5`, auch `[fe80::1%12]`). **Ping, iperf3 und die Freigabe-Messung beziehen sich alle auf dieses Ziel.** Die zuletzt verwendeten Ziele stehen in der Liste. |
| *Adresse* | Nur bei Hostnamen wählbar (bei einer IP-Adresse liegt die Familie fest): **Automatisch** – Windows wählt die Adresse wie beim normalen Kopieren (Standard); **nur IPv4** bzw. **nur IPv6** – gemessen wird über die jeweilige IP-Adresse; **IPv4 und IPv6 nacheinander** – alle Messungen laufen einmal je Adressfamilie, die Ergebnisse erscheinen nebeneinander (Kennzeichnung „v4“/„v6“). Hat das Ziel nur eine Adressfamilie, wird nur diese gemessen. |
| *Prüfen* | Schnellprüfung ohne Messung: Namensauflösung, Ping, lokaler Adapter mit Verbindungsgeschwindigkeit, Erreichbarkeit des iperf3-Ports, Erreichbarkeit des Pfads. Ein Wartedialog zeigt den aktuellen Teilschritt. Bei nicht erreichbaren Zielen kann die Prüfung bis zu ca. 30 Sekunden dauern. *Abbrechen* greift nach dem laufenden Teilschritt. |
| *Netzwerkdurchsatz (iperf3, optional)* / *Port* | Aktiviert die iperf3-Messung. Der Port muss zum Server passen. |
| *Freigabe auf dem Ziel messen (DiskSpd)* | Aktiviert die DiskSpd-Messung. Eingetragen wird nur die **Freigabe** mit optionalem Unterordner, z. B. `daten\speedtest`; gemessen wird `\\<Ziel>\daten\speedtest` (bei IPv6 in der Schreibweise `…ipv6-literal.net`). Ein eingefügter Pfad `\\<Ziel>\…` wird automatisch zerlegt; zeigt er auf einen anderen Server, erscheint ein Hinweis. Ein lokaler Pfad wie `D:\Test` misst stattdessen ein Laufwerk dieses PCs. Im Zielordner wird Schreibrecht benötigt. |
| *Benutzer / Kennwort* | Optional für Freigaben mit eigener Anmeldung (z. B. `NAS\admin`). Leer = aktuelle Windows-Anmeldung. Das Kennwort wird **nicht** gespeichert. |

**Messumfang**

- *Ping / Latenz*: Ja oder Nein
- *Profil*:

  | Profil | iperf3 je Richtung | DiskSpd je Test | Testdatei | Pings |
  |---|---|---|---|---|
  | Schnell | 5 s (+1 s ausgeblendet) | 10 s (+2 s Aufwärmen) | 1 GB | 5 |
  | Standard | 10 s (+2 s) | 20 s (+5 s) | 4 GB | 10 |
  | Gründlich | 30 s (+3 s) | 60 s (+10 s) | 16 GB | 30 |
  | Benutzerdefiniert | Werte aus *Einstellungen* | | | |

  Alle anderen Parameter (Streams, Blockgrößen, Tests …) kommen immer aus den Einstellungen.

Unter dem Profil stehen der Umfang und die **geschätzte Dauer**.

**Ablauf**

*Messung starten* führt alle gewählten Schritte nacheinander aus. Die Schaltfläche wird sofort gesperrt. Fortschrittsbalken, aktueller Schritt sowie verstrichene und verbleibende Zeit werden angezeigt. Das Diagramm aktualisiert sich nach jedem Schritt. *Abbrechen* beendet den laufenden Test sofort. Die Testdatei wird trotzdem gelöscht und ein temporär verbundenes Laufwerk wieder getrennt.

Reihenfolge der Schritte (bei *IPv4 und IPv6 nacheinander* je Adressfamilie):
1. Ziel auflösen, lokalen Adapter ermitteln
2. Ping
3. iperf3 Upload, dann iperf3 Download
4. Freigabe vorbereiten:
   - ggf. Laufwerk verbinden
   - Ordner, freien Speicher und Schreibrecht prüfen
5. DiskSpd: sequenziell schreiben (legt die Testdatei an), sequenziell lesen, zufällig schreiben, zufällig lesen
6. Testdatei löschen, Laufwerk trennen

Schlägt die iperf3-Verbindung fehl, wird die zweite Richtung übersprungen. Kann die Testdatei nicht angelegt werden, entfallen auch die übrigen DiskSpd-Tests. So wird keine Zeit verschwendet.

### 4.2 Die Grafik

- **Erwartung (oben rechts im Kopf des Diagramms):** Bezugsgröße für die Bewertung, Standard **1 Gbit/s**. Wählbar sind 10 Mbit/s bis 40 Gbit/s oder *Automatisch*. *Automatisch* verwendet die Verbindungsgeschwindigkeit des lokalen Adapters, über den das Ziel erreicht wird. Ist sie nicht ermittelbar, wird geschätzt. Sie lässt sich jederzeit ändern – vor, während oder nach einer Messung, auch für eine aus dem Verlauf geladene Messung. Bewertung, Diagramm, Hinweise und Exporte werden sofort neu berechnet.
- **Kopf:** Ziel, IP-Adresse, Zeitpunkt, lokaler Adapter, erwartete Verbindung (mit Quelle) und Freigabe.
- **Tacho:** bester Durchsatz der Messung. Netzwerkwerte haben Vorrang, ersatzweise gilt der beste sequenzielle Freigabewert. Die Skala ist logarithmisch (1 M … 10 G). Das blaue Dreieck markiert die erwartete Verbindung. Ohne Messwert steht die Nadel ausgegraut am Skalenanfang.
- **Bewertung:**
  - Stufe und Anteil an der Erwartung
  - erreichtes Niveau (z. B. „Gigabit-Ethernet erreicht – 40 % von 2,5 Gbit/s“)
  - Upload/Download, Ping
  - automatische Hinweise
- **Vergleichsbalken:** alle Durchsätze auf logarithmischer Skala. Gestrichelte Linien markieren 10 Mbit/s, 100 Mbit/s, 1 Gbit/s, optional 2,5/5/7,5 Gbit/s, 10 Gbit/s und – sobald die Skala bis 100 Gbit/s reicht – 40 Gbit/s. Liegen Beschriftungen zu dicht beieinander, wandert eine in die zweite Zeile oder entfällt; die Linie bleibt. Die blaue Linie steht für die erwartete Verbindung. Rechts stehen Mbit/s, MB/s und Prozent; bei Zufallszugriffen IOPS und Latenz.

Die Balkenfarbe zeigt die Bewertung (siehe [Abschnitt 6](#6-ergebnisse-verstehen)). Zufallszugriffe sind neutral blau. DiskSpd-Ergebnisse heißen „Freigabe: …“ (bzw. „Laufwerk: …“ bei einem lokalen Pfad).

## 5. Einstellungen im Detail

Alle Änderungen gelten sofort für die nächste Messung. Beim Beenden werden sie automatisch gespeichert. *Einstellungen speichern* schreibt sie sofort, *Änderungen verwerfen* lädt den gespeicherten Stand, *Standardwerte* setzt alles außer Zielangaben, Programmpfaden und Sprache zurück.

### 5.1 iperf3

| Einstellung | Standard | Erläuterung |
|---|---|---|
| Messdauer je Richtung | 10 s | `-t`; nur im Profil *Benutzerdefiniert* wirksam |
| Einschwingzeit ausblenden | 2 s | `-O`; der TCP-Slow-Start verfälscht sonst kurze Messungen |
| Parallele Streams | 4 | `-P`; ab 1 Gbit/s schafft ein einzelner Stream die Leitung oft nicht (CPU, Fenstergröße). Für einen „Ein-Datei-Kopier“-Eindruck 1 Stream verwenden. |
| Richtungen | Upload + Download | Upload = dieser PC sendet; Download = Gerät sendet (`-R`) |
| Protokoll | TCP | UDP sendet mit fester Rate und liefert Jitter und Paketverlust |
| UDP Mbit/s | 1000 | Zielrate **gesamt**; wird auf die Streams verteilt (`-b` je Stream) |
| TCP-Fenstergröße | leer | `-w`, z. B. `1M` bei hohen Latenzen (WAN/VPN) |
| Verbindungs-Timeout | 3000 ms | `--connect-timeout` (ab iperf3 3.8); bei älteren Versionen 0 eintragen |
| Zusätzliche Parameter | – | werden unverändert angehängt, z. B. `-Z` (Zero-Copy), `-l 64K` |

Die IP-Version ergibt sich aus der Auswahl *Adresse* auf der Seite *Messung*.

### 5.2 DiskSpd

| Einstellung | Standard | Erläuterung |
|---|---|---|
| Testdateigröße | 4096 MB | Profil *Benutzerdefiniert*. Sollte deutlich **größer als der Arbeitsspeicher des Servers** sein. Sonst misst der Lesetest den RAM-Cache des Servers. |
| Messdauer je Test | 20 s | `-d` |
| Aufwärmzeit | 5 s | `-W`, wird nicht gewertet |
| Cache | Ohne Cache + Write-Through (`-Sh`) | `-Sh`: realistisch, jeder Schreibvorgang muss beim Server bestätigt werden. `-Su`: nur der lokale Windows-Cache ist aus. *Mit Cache*: liefert oft unrealistisch hohe Werte. |
| Sequenziell: Block / Queue / Threads | 1024 KB / 8 / 1 | typisches Kopieren großer Dateien (`-s`; bei mehr als einem Thread `-si`, damit sich die Threads einen sequenziellen Datenstrom teilen) |
| Zufällig: Block / Queue / Threads | 4 KB / 32 / 4 | viele kleine Zugriffe, z. B. Datenbank oder Outlook-PST (`-r`) |
| Tests | Seq. schreiben, Seq. lesen, Zufällig lesen | Zufällig schreiben ist optional, weil es Speichersysteme stark belastet |
| Zufallsdaten schreiben | an | `-Z`; verhindert geschönte Werte bei Kompression/Deduplizierung |
| Testdatei löschen | an | Ausschalten, wenn mehrere Messungen hintereinander laufen. Dann wird die Datei beim nächsten Mal erneut angelegt. |
| UNC-Pfad als Laufwerk verbinden | aus | Aus (Standard): DiskSpd misst direkt über den UNC-Pfad; mit Benutzer/Kennwort wird eine Verbindung ohne Laufwerksbuchstaben aufgebaut und danach getrennt. An: `\\server\freigabe` wird temporär mit einem freien Buchstaben verbunden und danach getrennt – normalerweise nicht nötig. |
| Zusätzliche Parameter | – | z. B. `-D500` (Statistik je 500 ms), `-g100M` (Drosselung) |

> **Sicherheitshinweis:** Die Testdatei heißt `CCNSC_<Computername>_test.dat`. Gelöscht wird nur diese eine Datei; andere Dateien im Zielordner werden nicht verändert. Trotzdem sollte der Zielordner für Tests gedacht sein (z. B. `\\server\daten\_speedtest`).

### 5.3 Ping und Allgemein

| Einstellung | Standard | Erläuterung |
|---|---|---|
| Ping-Anzahl | 10 | Profil *Benutzerdefiniert* |
| Ping-Timeout | 1000 ms | |
| Ergebnisse automatisch im Verlauf speichern | an | |
| HTML-Bericht nach dem Speichern öffnen | an | |
| 2,5-/5-/7,5-Gbit/s-Referenzlinien | an | Multi-Gig-Stufen im Diagramm, im Niveau-Text und in der Vergleichstabelle |
| Diagramm-Skala bis | Automatisch | *Automatisch*: bis 10 Gbit/s, bei höheren Werten oder höherer Erwartung bis 100 Gbit/s. *10 Gbit/s*: feste Skala. *100 Gbit/s*: 40-Gbit/s-Linie immer sichtbar, untere Bereiche etwas gestaucht. |
| CSV mit Dezimalkomma | an | für deutsches Excel; aus = Dezimalpunkt |
| Sprache | Automatisch | unten auf der Seite *Einstellungen*, siehe 5.5 |

### 5.4 Bewertung

| Einstellung | Standard |
|---|---|
| „Sehr gut“ ab | 85 % der Netto-Erwartung |
| „Gut“ ab | 60 % |
| „Mäßig“ ab | 35 %, darunter „Schwach“ |
| TCP-Netto-Effizienz | 95 % des Nennwerts |

### 5.5 Sprache

CCNetSpeedCheck ist mehrsprachig. Eingebaut sind **Deutsch, Englisch, Französisch, Spanisch, Italienisch, Polnisch** und **Niederländisch**.

- **Automatisch (Standard):** Es gilt die Anzeigesprache von Windows. Bei Sprachen ohne eigene Übersetzung erscheint die englische Oberfläche.
- **Fest einstellen:** *Einstellungen → Sprache / Language*. Die Änderung wird gespeichert und nach einem Neustart wirksam; CCNetSpeedCheck bietet den Neustart direkt an.
- **Befehlszeile:** `/lang=de|en|fr|es|it|pl|nl|auto` (wird ebenfalls gespeichert).
- **INI:** `[General] Language=auto|de|en|fr|es|it|pl|nl`

Die Sprache bestimmt auch Zahlen- und Datumsformat in Oberfläche, Bericht und Text-Zusammenfassung (Deutsch: `1.234,5` / `06.12.2026`, Englisch: `1,234.5` / `2026-12-06`). Das CSV-Dezimalzeichen wird weiterhin über *CSV mit Dezimalkomma* gesteuert. *Handbuch öffnen* zeigt das Handbuch in der Sprache der Oberfläche (Deutsch, Englisch, Französisch, Spanisch, Italienisch, Polnisch oder Niederländisch); fehlt die Datei neben dem Programm, wird die Fassung auf GitHub geöffnet.

**Weitere Sprache hinzufügen:** `lang\templates\en.lng` als `lang\<code>.lng` (z. B. `lang\pt.lng`) neben das Programm kopieren und anpassen:

```
@Code=pt
@Name=Português
@LangIds=16            primäre Windows-Sprach-ID (hex), mehrere durch Komma
@Decimal=,
@Thousands=.           (Leerzeichen sind erlaubt)
@DateFormat=dd/MM/yyyy
ui.tab.measure=Medição
…
```

`%1`, `%2` … sind Platzhalter, `\n` ist ein Zeilenumbruch. Fehlende Einträge erscheinen englisch. Eine `.lng`-Datei einer eingebauten Sprache in `lang\` überschreibt einzelne eingebaute Texte. Die Datei als UTF-8 speichern. Übersetzungen nehmen wir gern ins Projekt auf.

Bereits gespeicherte Verlaufseinträge behalten die Bezeichnungen der Sprache, in der sie gemessen wurden.

## 6. Ergebnisse verstehen

### 6.1 Netto statt Brutto

Eine Gigabit-Verbindung überträgt nie 1000 Mbit/s **Nutzdaten**. Ethernet-Rahmen, Präambel, Pausen zwischen den Rahmen sowie IP- und TCP-Header kosten bei MTU 1500 rund 5 %. Unter Windows (ohne TCP-Timestamps) sind daher höchstens etwa **950 Mbit/s ≈ 119 MB/s** möglich. CCNetSpeedCheck bewertet gegen diesen Netto-Wert (TCP-Netto-Effizienz 95 %). Erreicht eine Messung 950 Mbit/s, steht dort also „100 % – Sehr gut“. Werte bis 105 % gelten als Messtoleranz und werden als 100 % angezeigt; erst darüber erscheint der tatsächliche Anteil mit dem Hinweis, dass die Erwartung vermutlich zu niedrig ist.

| Nennwert | netto TCP ≈ | ≈ MB/s |
|---|---|---|
| 10 Mbit/s | 9,5 Mbit/s | 1,2 |
| 100 Mbit/s | 95 Mbit/s | 11,9 |
| 1 Gbit/s | 950 Mbit/s | 119 |
| 2,5 Gbit/s | 2,38 Gbit/s | 297 |
| 5 Gbit/s | 4,75 Gbit/s | 594 |
| 7,5 Gbit/s | 7,13 Gbit/s | 891 |
| 10 Gbit/s | 9,5 Gbit/s | 1.188 |
| 40 Gbit/s | 38 Gbit/s | 4.750 |

### 6.2 Bewertungsstufen

| Farbe | Stufe | Bedeutung |
|---|---|---|
| 🟢 grün | Sehr gut (≥ 85 %) | Die Verbindung wird praktisch ausgereizt. |
| 🟢 hellgrün | Gut (≥ 60 %) | in Ordnung, leichte Reserven |
| 🟡 gelb | Mäßig (≥ 35 %) | spürbar unter den Möglichkeiten |
| 🔴 rot | Schwach (< 35 %) | deutliches Problem |
| 🔵 blau | ohne Bewertung | Zufallszugriffe (IOPS) – sie hängen vom Speichersystem ab, nicht von der Leitung |

Ping wird gesondert bewertet:

| Ping Ø | Stufe |
|---|---|
| ≤ 1 ms ohne Verlust | sehr gut (LAN) |
| ≤ 5 ms | gut |
| ≤ 30 ms | mäßig (WAN/VPN) |
| darüber oder ≥ 5 % Verlust | schwach |

### 6.3 Typische Muster

| Beobachtung | Mögliche Ursache |
|---|---|
| ≈ 950 Mbit/s bei einem 10-Gbit/s-Adapter („Schwach“, Hinweis „entspricht ziemlich genau 1 Gbit/s“) | Ein Abschnitt der Strecke läuft nur mit 1 Gbit/s: Switch-Port/Uplink, Gegenstelle (NAS) oder deren Netzwerkkarte. Ist das so gewollt, unter *Erwartung* 1 Gbit/s wählen; dann wird gegen diese Strecke bewertet. |
| ≈ 95 Mbit/s statt 950 Mbit/s | Port oder Kabel nur mit 100 Mbit/s ausgehandelt (Adern defekt, alter Switch, Energiesparmodus) |
| Upload ≠ Download (> 30 %) | Duplex-Fehlanpassung, Treiber/Offloading, WLAN, CPU-Last auf einer Seite |
| Viele Retransmits | Paketverluste: Kabel, Switch-Puffer, MTU-Probleme, überlastete Strecke |
| Netzwerk schnell, Freigabe langsam | Speichersystem (HDD/RAID), SMB-Signierung/-Verschlüsselung, Virenscanner, ausgelasteter Server |
| Lesen schneller als möglich (z. B. 3 Gbit/s über 1 Gbit/s) | Testdatei kleiner als der Server-Cache – Testdatei vergrößern |
| Schreiben deutlich langsamer als Lesen | Write-Through (`-Sh`) bei Speicher ohne Schreibcache, Parity-RAID, SMR-Festplatten |
| Werte schwanken stark | WLAN, parallele Last, Energiesparfunktionen – mehrfach messen, Profil *Gründlich* |

Weitere Hintergründe: [Messmethodik](Messmethodik.md).

## 7. Export, Verlauf und Protokoll

- **HTML-Bericht:** Eine einzige Datei mit Eckdaten, Diagramm (eingebettet), Ergebnistabelle, Hinweisen, Vergleichstabelle und Messparametern (nur der tatsächlich verwendeten Werkzeuge) samt Befehlszeilen. Sie eignet sich zum Archivieren, Drucken und Versenden.
- **Grafik als PNG:** das Diagramm in 980 × 700 Pixeln
- **Text kopieren:** kompakte Zusammenfassung für Tickets/E-Mails
- **CSV exportieren:** alle Werte der aktuellen Messung
- **Verlauf:** Jede abgeschlossene Messung wird an `CCNetSpeedCheck_Verlauf.csv` angehängt.
  - *Messung anzeigen* (oder Doppelklick) lädt eine frühere Messung wieder ins Diagramm. Danach kann sie erneut exportiert werden.
  - *CSV öffnen* öffnet die Datei, z. B. in Excel für Vorher/Nachher-Vergleiche.
- **Protokoll:** jeder Schritt mit Uhrzeit, den exakten Befehlszeilen und optional den vollständigen Rohausgaben von iperf3/DiskSpd. Es kann zusätzlich in `CCNetSpeedCheck.log` geschrieben werden. **Strg+A** markiert das gesamte Protokoll, z. B. zum Kopieren in ein Ticket. Hier erscheinen auch die Meldungen eines laufenden iperf3-Servers.

## 8. Befehlszeile und Automatisierung

```
CCNetSpeedCheck.exe [Optionen]

/host=<Name|IP>       Ziel: Hostname, IPv4- oder IPv6-Adresse
/share=<Pfad>         Freigabe auf dem Ziel (z. B. daten\test) oder lokaler Pfad (aktiviert DiskSpd)
/ip=<auto|4|6|both>   Adresse bei Hostnamen (both = IPv4 und IPv6 nacheinander)
/user=<Benutzer>      Benutzer für die Freigabe
/pass=<Kennwort>      Kennwort (Achtung: in der Prozessliste sichtbar)
/port=<n>             iperf3-Port
/profile=<quick|standard|thorough|custom>   (auch: schnell, gründlich, benutzerdefiniert)
/expected=<Mbit/s>    Erwartete Verbindung (0 = automatisch)
/lang=<auto|de|en|fr|es|it|pl|nl>   Sprache der Oberfläche (wird gespeichert)
/ping /noping  /iperf /noiperf  /disk /nodisk  /tcp /udp
/run                  Messung sofort starten
/report=<Datei.html>  HTML-Bericht nach der Messung speichern
/csv=<Datei.csv>      Ergebnisse an CSV-Datei anhängen (wird bei Bedarf angelegt)
/exit                 Nach der Messung beenden (nur zusammen mit /run)
/?                    Hilfe anzeigen
```

**Exitcodes:**

| Code | Bedeutung |
|---|---|
| 0 | alles OK |
| 1 | mindestens eine Messung fehlgeschlagen (ein nicht erreichbarer iperf3-Server zählt nicht dazu) |
| 2 | abgebrochen |
| 3 | ungültige Eingabe |

Werte aus der Befehlszeile werden wie Eingaben in der Oberfläche als „zuletzt verwendet“ gespeichert.

Beispiel für eine Abnahmemessung mehrerer Standorte per Batch:

```bat
@echo off
setlocal enabledelayedexpansion
for %%H in (nas-zentrale nas-filiale1 nas-filiale2) do (
  start /wait "" CCNetSpeedCheck.exe /host=%%H /share=speedtest /profile=standard /run ^
        /report=C:\Abnahme\%%H.html /csv=C:\Abnahme\alle.csv /exit
  echo %%H: Exitcode !errorlevel!
)
```

## 9. Dateien und Speicherorte

| Datei | Ort (Standard) | Ort (portabel) |
|---|---|---|
| Einstellungen `CCNetSpeedCheck.ini` | `%APPDATA%\CITRO Computer\CCNetSpeedCheck\` | Programmordner |
| Verlauf `CCNetSpeedCheck_Verlauf.csv` | wie oben | Programmordner |
| Protokoll `CCNetSpeedCheck.log` (optional) | wie oben | Programmordner |
| Testdatei `CCNSC_<PC>_test.dat` | im gewählten Zielordner (nur während der Messung) | |
| Weitere Sprachen `lang\<code>.lng` | Programmordner | Programmordner |

`CCNetSpeedCheck.ini.example` zeigt alle Schlüssel mit Standardwerten.

## 10. Fehlersuche

| Meldung / Symptom | Lösung |
|---|---|
| *iperf3.exe wurde nicht gefunden* | Dateien nach `tools\iperf3\` (bzw. `diskspd.exe` nach `tools\diskspd\`) kopieren oder den Pfad in den Einstellungen eintragen; mit *Version prüfen* testen. |
| *Version prüfen* zeigt keine Ausgabe | Es fehlt eine DLL neben `iperf3.exe`: `cygwin1.dll`, bei *dynamic-auth* auch die OpenSSL-DLLs. Den gesamten Archivinhalt kopieren. |
| Hinweis *Kein iperf3-Server … erreichbar* | Kein Fehler: Auf dem Gerät läuft kein `iperf3 -s` (oder ein anderer Port bzw. eine Firewall blockiert ihn). Entweder iperf3 dort starten oder *Netzwerkdurchsatz (iperf3, optional)* abhaken. Details stehen im Protokoll. |
| iperf3-Server läuft, trotzdem keine Verbindung | Firewall auf dem Gerät oder dazwischen; Port 5201 TCP (bei UDP auch UDP) freigeben. Auf einem Windows-PC mit der Server-Schaltfläche bietet CCNetSpeedCheck an, die Regeln anzulegen. |
| *server is busy* | Am Server läuft schon ein Test – kurz warten. |
| *unrecognized option --connect-timeout* | iperf3 älter als 3.8: Verbindungs-Timeout auf 0 setzen oder iperf3 aktualisieren. |
| Freigabe über IP-Adresse verweigert (Adresse *nur IPv4/IPv6*) | Bei fester Adressfamilie wird über die IP-Adresse verbunden; dann ist keine Kerberos-Anmeldung möglich, Windows nutzt NTLM. Ist NTLM im Netz gesperrt, *Automatisch* wählen oder Benutzer/Kennwort angeben. |
| *Fehler 1219* beim Verbinden der Freigabe | Zum Server besteht bereits eine Verbindung mit anderem Benutzer. Ohne Benutzer messen oder bestehende Verbindung trennen (`net use \\server\freigabe /delete`). |
| *Fehler 1326 / Kennwort falsch* | Benutzername in der Form `SERVER\benutzer` oder `DOMÄNE\benutzer` angeben. |
| *Keine Schreibberechtigung* | Zielordner mit Schreibrecht wählen. |
| *Nicht genug freier Speicher* | Testdatei verkleinern (Profil *Schnell* oder *Benutzerdefiniert*). |
| Lokaler Adapter „unbekannt“ | WMI-Abfrage nicht möglich (z. B. eingeschränkte Rechte, VPN-Adapter). Die Erwartung wird dann geschätzt – oder unter *Erwartung* fest vorgeben. |
| Ping „keine Antwort“, iperf3 funktioniert | ICMP wird von der Firewall des Geräts blockiert – unkritisch. |
| WLAN: Erwartung z. B. „866 Mbit/s“ | Windows meldet die Funk-Bruttorate. Netto erreicht WLAN meist nur 50–70 % davon; besser eine feste Erwartung wählen. |

Bei allen Problemen hilft das **Protokoll** mit den exakten Befehlszeilen. Diese lassen sich zum Gegentest auch manuell in einer Eingabeaufforderung ausführen.

## 11. Kompilieren und Testen

- **Kompilieren:** `CCNetSpeedCheck.au3` in SciTE öffnen und mit F7 bauen (AutoIt3Wrapper). Die Directives setzen Dateiversion, Produktversion, Beschreibung, Copyright, Produktname, Firma und Sprache 1033 in den Dateieigenschaften.
  - Bei einer neuen Version `Res_Fileversion` und `Res_ProductVersion` **gemeinsam** hochzählen und `$CCNSC_VERSION_SRC` in `include\CCNSC_Globals.au3` anpassen.
  - `Res_Fileversion_AutoIncrement=y` würde nur die Dateiversion erhöhen; die Produktversion bliebe zurück.
- **Sprachtexte:** Quelle sind die Dateien `lang\*.lng`. Nach Änderungen `AutoIt3.exe _genlang.au3` ausführen; das erzeugt `include\CCNSC_LangData.au3`, mit dem alle Sprachen in die EXE eingebettet werden. Der Selbsttest prüft jede Sprache auf fehlende Schlüssel und Platzhalter und meldet, wenn die eingebetteten Daten älter als die `.lng`-Dateien sind (dann `_genlang.au3` erneut ausführen).
- **Release-Pakete:** `AutoIt3.exe _release.au3` erzeugt Sprachdaten, prüft (Au3Check, Selbsttest), kompiliert und packt nach `release\<Version>\`:
  - `CCNetSpeedCheck_<Version>.zip` – Programm (die Messwerkzeuge sind nicht enthalten)
  - `SHA256SUMS.txt`

  Optionen: `/nozip`, `/nocompile`, `/notests`, `/sign="<Befehl mit %1>"`, `/nosign`, `/out=<Ordner>`. Gepackt wird mit 7-Zip, sonst mit `tar.exe` von Windows, sonst mit PowerShell.
  Die EXE wird **vor** dem Packen signiert, damit ZIP und `SHA256SUMS.txt` die signierte Datei enthalten. Der Signierbefehl kommt aus `/sign=`, der Umgebungsvariablen `CCNSC_SIGN` oder `_release.local.ini` (`[Release]` `Sign=<Befehl mit %1>`, nicht im Repository). Ohne Befehl hält das Skript an, damit die EXE von Hand signiert werden kann; danach prüft es, ob eine Signatur vorhanden ist.
- **Syntaxprüfung:** `Au3Check.exe -d -w 1 -w 2 -w 3 -w 4 -w 5 -w 6 -w 7 CCNetSpeedCheck.au3`
- **Selbsttest:** `AutoIt3.exe tests\CCNSC_Tests.au3` prüft ohne Netzwerk:
  - Auswertung von iperf3 (TCP/UDP/Fehler) und DiskSpd (Erfolg/Fehler)
  - Formatierung, Bewertung und Befehlszeilen
  - Diagramm, HTML-Bericht und CSV
  - Ziel-/Adressfamilien- und Firewall-Hilfen
  - alle Sprachen (vollständig, Platzhalter, eingebettete Daten aktuell)

  Die Ergebnisse stehen danach in `tests\output\`.
