# Messmethodik

🌐 [Deutsch](Messmethodik.md) · [English](Methodology.md) · [Français](Methodology.fr.md) · [Español](Methodology.es.md) · [Italiano](Methodology.it.md) · [Polski](Methodology.pl.md) · [Nederlands](Methodology.nl.md)

Dieses Dokument erklärt, **was** CCNetSpeedCheck misst, **wie** daraus die angezeigten Werte entstehen und **wo die Grenzen** der Messung liegen.

## 1. Einheiten

| Einheit | Definition | Verwendung |
|---|---|---|
| Mbit/s | 1.000.000 Bit pro Sekunde (dezimal) | Hauptwert, wie bei Netzwerkgeschwindigkeiten üblich |
| Gbit/s | 1.000 Mbit/s | ab 1.000 Mbit/s |
| MB/s | 1.000.000 Byte/s = Mbit/s ÷ 8 | Nebenwert, entspricht der Anzeige beim Kopieren |
| MiB/s | 1.048.576 Byte/s | Rohwert von DiskSpd; Umrechnung: MiB/s × 8,388608 = Mbit/s |
| IOPS | Ein-/Ausgabeoperationen pro Sekunde | Zufallszugriffe |

> Der Windows-Explorer zeigt „MB/s“ binär (MiB/s) an. Die Werte sind deshalb etwa 5 % kleiner als die MB/s in CCNetSpeedCheck.

## 2. Netzwerkdurchsatz (iperf3)

Aufruf (Beispiel, Profil *Standard*):

```
iperf3 -c <Ziel> -p 5201 -t 10 -O 2 -P 4 [-R] --connect-timeout 3000 -J
```

- `-t 10`: 10 Sekunden messen.
- `-O 2`: Die ersten 2 Sekunden werden verworfen. Während des TCP-Slow-Starts ist die Rate noch nicht eingeschwungen.
- `-P 4`: Vier parallele TCP-Verbindungen. Ein einzelner Stream erreicht ab etwa 1 Gbit/s oft nicht die Leitungsgrenze. Ursachen sind CPU-Last eines Kerns, die Fenstergröße oder die Latenz. Für die Frage „Wie schnell kopiert *eine* Datei?“ kann man auf 1 Stream stellen.
- `-R`: Umgekehrte Richtung. Der Server sendet, dieser PC empfängt (**Download**).
- `-J`: JSON-Ausgabe, die robust ausgewertet werden kann.

Bei der Adresswahl *nur IPv4*, *nur IPv6* oder *IPv4 und IPv6 nacheinander* erhält iperf3 direkt die jeweilige IP-Adresse; bei *Automatisch* wird der Hostname übergeben und Windows wählt die Adresse.

**Ausgewerteter Wert:** `end.sum_received.bits_per_second`, also die beim Empfänger angekommene Nutzdatenrate. Die Senderate (`sum_sent`) und die TCP-Retransmits werden zusätzlich gespeichert.

**UDP-Modus** (`-u -b <Rate>`): Der Sender schickt mit fester Rate ohne Flusskontrolle. Daraus ergeben sich:
- Empfangsrate
- **Jitter**: Schwankung der Paketlaufzeit
- **Paketverlust** in %

UDP eignet sich, um Verluste bei einer bestimmten Last nachzuweisen, z. B. für VoIP oder Video. Liegt die Zielrate über der Leitungskapazität, steigt der Verlust zwangsläufig. Die eingestellte Gesamtrate wird gleichmäßig auf die Streams verteilt, denn iperf3 interpretiert `-b` je Stream.

## 3. Freigabe- / Laufwerksdurchsatz (DiskSpd)

Vier Testarten:

| Test | Parameter (Standard) | Entspricht im Alltag |
|---|---|---|
| Sequenziell schreiben | `-b1024K -o8 -t1 -s -w100` | große Dateien kopieren, Backups schreiben |
| Sequenziell lesen | `-b1024K -o8 -t1 -s -w0` | große Dateien öffnen, Restore |
| Zufällig schreiben | `-b4K -o32 -t4 -r -w100` | Datenbanken, viele kleine Dateien |
| Zufällig lesen | `-b4K -o32 -t4 -r -w0` | Programmstarts vom Netz, Outlook-PST, Datenbanken |

Gemeinsame Parameter:

- `-c<Größe>M` (nur beim ersten Test): Die Testdatei wird angelegt. Dabei schreibt DiskSpd die Datei einmal vollständig; das dauert bei großen Dateien über das Netz entsprechend.
- `-d` / `-W`: Messdauer und nicht gewertete Aufwärmzeit.
- `-Sh`: kein Windows-Dateicache und Write-Through. Jeder Schreibvorgang gilt erst als erledigt, wenn der Server ihn bestätigt. Das ist die ehrlichste Messung. Ohne diese Option misst man beim Lesen teils den RAM des Clients.
- `-Z<n>K`: Der Schreibpuffer wird mit Zufallsdaten gefüllt. Speicher mit Kompression oder Deduplizierung (z. B. ZFS, Windows-Deduplizierung, manche NAS) würde Nullen sonst kaum schreiben.
- `-s` / `-si`: sequenzieller Zugriff. Bei mehr als einem Thread wird `-si` verwendet (gemeinsamer Versatz), damit sich alle Threads einen sequenziellen Datenstrom teilen, statt die Datei jeweils getrennt von vorn zu lesen.
- `-L`: Latenzen erfassen (Ø und Standardabweichung).

**Ausgewertete Werte:** Ausgewertet wird die erste `total:`-Zeile der Tabelle „Total IO“:

- MiB/s (in Mbit/s umgerechnet)
- I/O pro Sekunde
- mittlere Latenz und Standardabweichung

### Was DiskSpd über eine Freigabe misst

Der Wert ist die **Ende-zu-Ende-Leistung** aus folgenden Gliedern:

1. Client: CPU, Netzwerkadapter, SMB-Client
2. Netzwerk: Kabel, Switches, Router, VPN
3. Server: SMB-Server inkl. Signierung/Verschlüsselung, Virenscanner
4. Speicher: Dateisystem, RAID, Festplatten/SSDs, Cache

Das langsamste Glied bestimmt das Ergebnis. Der Vergleich mit iperf3 zeigt, ob das Netzwerk (Glied 2) oder der Rest der Kette der Engpass ist.

Bei fester Adresswahl wird die Freigabe über die IP-Adresse angesprochen (bei IPv6 in der Schreibweise `…ipv6-literal.net`). Windows verwendet dann NTLM statt Kerberos.

### Grenzen

- **Server-Cache:** Ist die Testdatei kleiner als der freie RAM des Servers, liest DiskSpd nach dem Schreiben teilweise aus dessen Cache. Der Lesewert fällt dann zu hoch aus. Abhilfe: Profil *Gründlich* (16 GB) oder eine eigene Testdateigröße.
- **Zufallszugriffe** messen das Speichersystem (IOPS, Latenz), nicht die Leitung. Sie werden daher nicht gegen die erwartete Verbindung bewertet und neutral blau dargestellt.
- **Lokale Laufwerke** (`D:\`) lassen sich ebenfalls messen. Der Vergleich mit Netzwerkgeschwindigkeiten ist dann nur eine Einordnung.

## 4. Ping

Für IPv4 sendet AutoIt ICMP-Echo-Anfragen mit 200 ms Abstand; für IPv6 wird je Anfrage `ping.exe -6` von Windows verwendet (der Ping von AutoIt kennt nur IPv4). Die Laufzeit wird in ganzen Millisekunden geliefert, daher erscheint „< 1 ms“ für typische LAN-Werte. Blockiert das Zielgerät ICMP, schlägt der Ping fehl, ohne dass die Verbindung gestört ist.

## 5. Erwartete Verbindung

Reihenfolge der Ermittlung:

1. **Vorgabe** auf der Seite *Messung* (10 Mbit/s … 40 Gbit/s), **Standard 1 Gbit/s**
2. **Lokaler Adapter** (nur bei *Automatisch*): Windows ermittelt mit `GetBestInterfaceEx` die Schnittstelle, über die die Zieladresse (IPv4 oder IPv6) geroutet wird. Deren ausgehandelte Geschwindigkeit kommt aus WMI (`Win32_NetworkAdapter.Speed`).
3. **Schätzung:** die kleinste Standardgeschwindigkeit, deren Netto-Wert den besten Messwert abdeckt

Der lokale Adapter sagt nur etwas über die **erste Strecke** aus. Hängt dahinter ein langsamerer Abschnitt (100-Mbit-Switch, WLAN-Bridge, VPN), ist die Bewertung „Schwach“ genau der gewünschte Hinweis.

## 6. Bewertung und Niveau

```
Netto-Erwartung = erwartete Verbindung × TCP-Effizienz (Standard 95 %)
Anteil          = Messwert ÷ Netto-Erwartung
```

| Anteil | Stufe |
|---|---|
| ≥ 85 % | Sehr gut |
| ≥ 60 % | Gut |
| ≥ 35 % | Mäßig |
| darunter | Schwach |

Die Schwellen sind einstellbar.

**Niveau:** Eine Standardgeschwindigkeit gilt als „erreicht“, wenn der Messwert mindestens 85 % ihres Netto-Werts beträgt. Zusätzlich wird angezeigt, wie viel Prozent der nächsthöheren Stufe erreicht sind, z. B. „Gigabit-Ethernet erreicht – 40 % von 2,5 Gbit/s“.

### Herleitung der 95 %

Bei MTU 1500 trägt ein Ethernet-Rahmen 1460 Byte TCP-Nutzdaten (1500 − 20 IP − 20 TCP). Windows verwendet standardmäßig keine TCP-Timestamps. Auf der Leitung belegt der Rahmen 1538 Byte:

- Präambel 8 Byte
- Header 14 Byte
- Nutzlast 1500 Byte
- FCS 4 Byte
- Interframe-Gap 12 Byte

1460 / 1538 ≈ 94,9 % – bei 1 Gbit/s also rund 949 Mbit/s. Das ist der höchste Wert, den eine Windows-Freigabe oder iperf3 unter Windows über Gigabit erreichen kann. Mit TCP-Timestamps (z. B. Linux ↔ Linux) sind es 1448 Byte, also ≈ 94,1 % bzw. 941 Mbit/s. Messwerte, die das rechnerische Maximum durch Messtoleranzen knapp überschreiten, werden bis 105 % als 100 % angezeigt. Mit Jumbo-Frames (MTU 9000) steigt der Wert auf etwa 99 %. Dann sollte die TCP-Effizienz in den Einstellungen angepasst werden.

## 7. Automatische Hinweise

| Hinweis | Auslöser |
|---|---|
| Engpass erkannt (wird zuerst angezeigt) | bester Wert < 85 % der Netto-Erwartung, liegt aber bei 85–108 % des Netto-Werts einer kleineren Standardstufe – z. B. 10-Gbit/s-Adapter, aber Switch-Port oder Gegenstelle mit 1 Gbit/s. „Deutlich unter Erwartung“ entfällt dann. |
| iperf3 nicht gemessen | kein iperf3-Server erreichbar oder iperf3.exe fehlt – Hinweis, kein Fehler |
| Messung fehlgeschlagen | mindestens ein Test ohne Ergebnis (ohne „nicht gemessen“) |
| Adapter langsamer als Vorgabe | feste Erwartung > ausgehandelte Adaptergeschwindigkeit |
| Deutlich unter Erwartung | bester Wert < Schwelle „Mäßig“ |
| Über der Erwartung | bester Wert > 110 % (Erwartung vermutlich zu niedrig) |
| Asymmetrie | Upload und Download weichen um > 30 % ab |
| Retransmits | > 1.000 TCP-Retransmits in einem Durchgang |
| UDP-Verlust | > 1 % |
| Ping-Verlust | > 0 % |
| Freigabe langsam | bester Freigabewert < 50 % des besten Netzwerkwerts |
