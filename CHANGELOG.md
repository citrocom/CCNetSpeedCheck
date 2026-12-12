# Changelog

Alle nennenswerten Änderungen an diesem Projekt werden hier dokumentiert.
Das Format orientiert sich an [Keep a Changelog](https://keepachangelog.com/de/1.1.0/), die Versionierung an [Semantic Versioning](https://semver.org/lang/de/).

## [1.1.0] – 2026-12-12

### Geändert
- Die Auswahl **Erwartung** sitzt jetzt oben rechts im Kopf des Diagramms (neben „Noch keine Messung“ bzw. dem Ziel) und lässt sich jederzeit ändern – vor, während und nach einer Messung sowie für eine aus dem Verlauf geladene Messung. Bewertung, Diagramm, Hinweise, Statuszeile und Exporte werden sofort neu berechnet; die Änderung wird im Protokoll vermerkt.
- Aus dem Verlauf geladene Messungen werden mit der aktuell gewählten Erwartung bewertet.
- Directive `Res_Comment` entfernt (der Explorer zeigt „Kommentare“ bei EXE-Dateien nicht an).
- Versionsinformationen der EXE auf Englisch (Beschreibung „Network and share speed test with iperf3 and DiskSpd“, Sprache 1033).
- Ausgaben von `_release.au3`, `_genlang.au3` und dem Selbsttest auf Englisch.

## [1.0.0] – 2026-12-06

### Neu
- Erste Version.
- Netzwerkdurchsatz mit iperf3:
  - Upload und Download, TCP oder UDP (Jitter, Paketverlust), parallele Streams
  - ausgeblendete Einschwingzeit, Verbindungs-Timeout
- Freigabe-/Laufwerkstest mit DiskSpd:
  - sequenziell und zufällig, lesen und schreiben
  - ohne Cache, mit Zufallsdaten
  - temporäres Verbinden von UNC-Pfaden mit optionaler Anmeldung
  - Prüfung von Speicherplatz und Schreibrecht, automatisches Aufräumen
- Ping mit Ø/min/max und Paketverlust.
- Ermittlung des lokalen Netzwerkadapters zum Ziel samt Verbindungsgeschwindigkeit als automatische Erwartung.
- GDI+-Diagramm:
  - Tacho mit logarithmischer Skala
  - Vergleichsbalken mit Referenzlinien für 10 M / 100 M / 1 G / 2,5 G / 5 G / 7,5 G / 10 G / 40 G
  - Skalenende einstellbar (automatisch, 10 Gbit/s, 100 Gbit/s)
  - Markierung der erwarteten Verbindung
- Bewertung gegen Netto-Erwartung (einstellbare Schwellen und TCP-Effizienz), erreichtes Niveau, automatische Hinweise.
- Profile *Schnell*, *Standard*, *Gründlich* und *Benutzerdefiniert* mit Anzeige der geschätzten Dauer.
- Nicht blockierende Ablaufsteuerung mit Fortschritt, Restzeit und sofortigem Abbruch inkl. Aufräumen.
- Export:
  - HTML-Bericht (eine Datei mit eingebettetem Diagramm)
  - PNG, CSV
  - Text-Zusammenfassung in die Zwischenablage
- Verlauf (CSV) mit Wiederanzeige früherer Messungen.
- Protokoll mit Befehlszeilen und optionalen Rohausgaben, optional als Datei.
- Engpass-Erkennung: Entsprechen die Messwerte einer kleineren Standardstufe (z. B. 1 Gbit/s bei 10-Gbit/s-Adapter), erscheint ein entsprechender Hinweis an erster Stelle.
- Standardwerte: Erwartung 1 Gbit/s, iperf3 optional und standardmäßig aus, Freigabe-Test an. Ältere INI-Dateien werden einmalig angepasst, sofern dort noch die alten Standardwerte stehen.
- Kein erreichbarer iperf3-Server (oder fehlende iperf3.exe) gilt als Hinweis („nicht gemessen“) statt als Fehler und beeinflusst den Exitcode nicht.
- Wartedialog mit Teilschritten, Fortschritt und Abbrechen für *Prüfen* und *Version prüfen*.
- iperf3-Server-Modus über die Schaltfläche „Diesen PC als iperf3-Server starten“ in der Kopfzeile.
- Befehlszeilenmodus mit Bericht, CSV und Exitcodes.
- Portabler Betrieb über `CCNetSpeedCheck.ini` im Programmordner.
- Vorbereitete Werkzeugordner `tools\iperf3\` und `tools\diskspd\` (werden bevorzugt durchsucht) mit Hinweisen zur passenden iperf3-/DiskSpd-Variante.
- Bewertung: TCP-Netto-Effizienz 95 % statt 94 % (Windows ohne TCP-Timestamps erreicht über Gigabit ≈ 949 Mbit/s); Messwerte bis 105 % der Netto-Erwartung werden als 100 % angezeigt. Bestehende Einstellungen mit 94 % werden automatisch umgestellt.
- Nur noch ein Ziel (Hostname, IPv4- oder IPv6-Adresse) für Ping, iperf3 und DiskSpd; die Freigabe wird relativ dazu angegeben (`daten\test`). Bei Hostnamen wählbar: Adresse automatisch, nur IPv4, nur IPv6 oder IPv4 und IPv6 nacheinander (`/ip=`). Ping, Port-Prüfung und Adaptererkennung funktionieren mit IPv6. Die Einstellung „IP-Version“ bei iperf3 entfällt. Bestehende Angaben `\\server\freigabe` werden übernommen.
- *Ping / Latenz* als Auswahlfeld (Ja/Nein) passend zu Profil und Erwartung; der Tachozeiger steht ohne Messwert ausgegraut am Skalenanfang.
- *Messung starten* wird sofort gesperrt (geänderte Bedienelemente werden unmittelbar gezeichnet, auch vor jedem Messschritt – ohne das ganze Fenster neu aufzubauen) und zeigt „Messung wird vorbereitet …“; die Namensauflösung bei *Adresse: Automatisch* läuft erst im ersten Messschritt (dort mit Statusanzeige).
- iperf3-Server: Vor dem Start wird die Windows-Firewall geprüft; blockiert sie, bietet das Programm an, Regeln für iperf3 anzulegen (UAC). Der Server läuft unsichtbar im Hintergrund (kein Konsolenfenster, das Windows-Terminal in den Vordergrund holen könnte); seine Meldungen erscheinen im Protokoll.
- Strg+A markiert im Protokoll und in Eingabefeldern den gesamten Text.
- Selbsttest (`tests\CCNSC_Tests.au3`) mit Beispielausgaben von iperf3 und DiskSpd.
- Mehrsprachige Oberfläche (Deutsch, Englisch, Französisch, Spanisch, Italienisch, Polnisch, Niederländisch): automatisch nach Windows-Anzeigesprache, manuell unter *Einstellungen → Sprache* oder per `/lang=`; Zahlen- und Datumsformate je Sprache; weitere Sprachen über `lang\<code>.lng`.
- Dokumentation (README, Handbuch, Messmethodik) in allen 7 Sprachen: `README.md` (Englisch, Standard auf GitHub), `README.<code>.md`, `docs/Manual.<code>.md`, `docs/Methodology.<code>.md` (Deutsch: `README.de.md`, `docs/Handbuch.md`, `docs/Messmethodik.md`). *Handbuch öffnen* zeigt das Handbuch in der Sprache der Oberfläche (fehlt die Datei, die Fassung auf GitHub).
- HTML-Bericht: Messparameter nur für die tatsächlich verwendeten Werkzeuge (iperf3-Parameter nur, wenn iperf3 gemessen hat).
- UNC-Pfade werden standardmäßig nicht mehr temporär als Laufwerk verbunden: DiskSpd misst direkt über `\\server\freigabe`, eine Anmeldung mit Benutzer/Kennwort erfolgt über eine Verbindung ohne Laufwerksbuchstaben. Die Option bleibt erhalten; bestehende Einstellungen mit dem alten Standardwert werden einmalig umgestellt.
- DiskSpd-Ergebnisse heißen „Freigabe: …“ bzw. bei lokalem Pfad „Laufwerk: …“.
- Sequenzielle DiskSpd-Tests mit einem Thread verwenden `-s`, erst ab zwei Threads `-si`.
- Selbsttest meldet, wenn die eingebetteten Sprachdaten nicht zu `lang\*.lng` passen (dann `_genlang.au3` ausführen).
- Quelltext-Kommentare durchgehend auf Englisch überarbeitet und ergänzt.
- Paketierungsskript `_release.au3`: Sprachdaten, Prüfung, Kompilieren, Signieren (vor dem Packen, damit ZIP und `SHA256SUMS.txt` die signierte EXE enthalten; Befehl per `/sign=`, `CCNSC_SIGN` oder `_release.local.ini`, sonst Pause zum manuellen Signieren, anschließend Prüfung der Signatur), Release-ZIP und Prüfsummen. Die Messwerkzeuge werden nicht mitgeliefert (die DiskSpd-Programmdateien stehen unter Microsoft-Lizenzbedingungen ohne Weitergaberecht); `tools\README.md` und die mehrsprachigen `README.txt` in `tools\iperf3\` und `tools\diskspd\` erklären den Download.
- Paket in englischer Ordnerstruktur: Sprachvorlagen in `lang\templates\`, Hinweisdateien `README.txt`.
