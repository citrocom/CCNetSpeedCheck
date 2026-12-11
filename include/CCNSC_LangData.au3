#include-once
; SPDX-License-Identifier: GPL-3.0-or-later
; Copyright (C) 2026 Markus Debus, CITRO Computer
;
; AUTOMATISCH ERZEUGT von _genlang.au3 aus lang\*.lng – nicht von Hand bearbeiten!

; Liefert die Texte aller eingebetteten Sprachen (ein Eintrag je Sprache)
Func _LangData_All()
    Local $a[7]
    $a[0] = _LangData_de()
    $a[1] = _LangData_en()
    $a[2] = _LangData_es()
    $a[3] = _LangData_fr()
    $a[4] = _LangData_it()
    $a[5] = _LangData_nl()
    $a[6] = _LangData_pl()
    Return $a
EndFunc   ;==>_LangData_All

Func _LangData_de()
    Local $s = ""
    $s &= "@Code=de" & @LF
    $s &= "@Name=Deutsch" & @LF
    $s &= "@LangIds=07" & @LF
    $s &= "@Decimal=," & @LF
    $s &= "@Thousands=." & @LF
    $s &= "@DateFormat=dd.MM.yyyy" & @LF
    $s &= "rate.0=–" & @LF
    $s &= "rate.1=Schwach" & @LF
    $s &= "rate.2=Mäßig" & @LF
    $s &= "rate.3=Gut" & @LF
    $s &= "rate.4=Sehr gut" & @LF
    $s &= "expsrc.manual=Vorgabe" & @LF
    $s &= "expsrc.adapter=lokaler Adapter" & @LF
    $s &= "expsrc.estimated=geschätzt" & @LF
    $s &= "expsrc.unknown=unbekannt" & @LF
    $s &= "ref.name.10=Ethernet" & @LF
    $s &= "ref.name.100=Fast Ethernet" & @LF
    $s &= "ref.name.1000=Gigabit-Ethernet" & @LF
    $s &= "ref.name.2500=2,5-Gigabit-Ethernet" & @LF
    $s &= "ref.name.5000=5-Gigabit-Ethernet" & @LF
    $s &= "ref.name.7500=7,5-Gbit/s-Stufe" & @LF
    $s &= "ref.name.10000=10-Gigabit-Ethernet" & @LF
    $s &= "ref.name.40000=40-Gigabit-Ethernet" & @LF
    $s &= "ref.std.intermediate=Zwischenstufe" & @LF
    $s &= "class.below=unter %1 – %2 % von %1" & @LF
    $s &= "class.top=%1 erreicht" & @LF
    $s &= "class.reached=%1 erreicht – %2 % von %3" & @LF
    $s &= "note.bottleneck=Die Messwerte entsprechen ziemlich genau %1 – vermutlich begrenzt ein %1-Abschnitt (Switch, Uplink, Gegenstelle). Ggf. „Erwartung“ auf %1 stellen." & @LF
    $s &= "note.iperf.noserver=Kein iperf3-Server auf %1:%2 erreichbar – Netzwerkdurchsatz nicht gemessen (optional – dafür auf dem Gerät „iperf3 -s“ starten)." & @LF
    $s &= "note.iperf.notool=iperf3.exe wurde nicht gefunden – Netzwerkdurchsatz nicht gemessen (optional, siehe Einstellungen → Programme)." & @LF
    $s &= "note.failed=%1 Messung(en) fehlgeschlagen – Ursache siehe Details bzw. Protokoll." & @LF
    $s &= "note.adapterslow=Der lokale Netzwerkadapter ist nur mit %1 verbunden – die Erwartung von %2 ist so nicht erreichbar." & @LF
    $s &= "note.below=Deutlich unter der Erwartung – Kabel, Switch-Port, Duplex/Aushandlung, WLAN-Qualität und Auslastung der Gegenstelle prüfen." & @LF
    $s &= "note.above=Messwert liegt über der erwarteten Verbindung – die Erwartung ist vermutlich zu niedrig eingestellt." & @LF
    $s &= "note.asymmetry=Upload und Download weichen um mehr als 30 % voneinander ab – mögliche Ursachen: Duplex-Fehlanpassung, Treiber/Offloading, WLAN oder Last auf einer Seite." & @LF
    $s &= "note.retransmits=%1: %2 TCP-Retransmits – Hinweis auf Paketverluste oder Überlast." & @LF
    $s &= "note.udploss=%1: %2 % UDP-Paketverlust – Zielrate zu hoch oder Verbindung überlastet." & @LF
    $s &= "note.pingloss=Paketverlust beim Ping: %1 %." & @LF
    $s &= "note.diskslow=Die Freigabe ist deutlich langsamer als das Netzwerk – Engpass vermutlich im Speichersystem, bei SMB-Signierung/-Verschlüsselung oder beim Virenscanner." & @LF
    $s &= "log.warn=WARNUNG:" & @LF
    $s &= "log.error=FEHLER:" & @LF
    $s &= "log.truncated=[Protokoll wurde gekürzt]" & @LF
    $s &= "profile.quick=Schnell" & @LF
    $s &= "profile.standard=Standard" & @LF
    $s &= "profile.thorough=Gründlich" & @LF
    $s &= "profile.custom=Benutzerdefiniert (Einstellungen)" & @LF
    $s &= "cache.0=Ohne Cache + Write-Through (-Sh)" & @LF
    $s &= "cache.1=Ohne Software-Cache (-Su)" & @LF
    $s &= "cache.2=Mit Windows-Cache (Standard)" & @LF
    $s &= "disk.name.0=Sequenziell schreiben" & @LF
    $s &= "disk.name.1=Sequenziell lesen" & @LF
    $s &= "disk.name.2=Zufällig schreiben" & @LF
    $s &= "disk.name.3=Zufällig lesen" & @LF
    $s &= "disk.short.0=Seq. Schreiben" & @LF
    $s &= "disk.short.1=Seq. Lesen" & @LF
    $s &= "disk.short.2=Zufällig Schreiben" & @LF
    $s &= "disk.short.3=Zufällig Lesen" & @LF
    $s &= "disk.err.nodata=DiskSpd hat keine Daten übertragen." & @LF
    $s &= "disk.err.nooutput=Keine auswertbare DiskSpd-Ausgabe: %1" & @LF
    $s &= "disk.err.access=Zugriff verweigert – Schreibrechte auf dem Zielordner prüfen. Original: %1" & @LF
    $s &= "disk.err.space=Nicht genügend Speicherplatz für die Testdatei. Original: %1" & @LF
    $s &= "disk.err.network=Netzwerkpfad nicht (mehr) erreichbar. Original: %1" & @LF
    $s &= "disk.err.noresult=DiskSpd lieferte kein Ergebnis." & @LF
    $s &= "iperf.err.nooutput=Keine auswertbare iperf3-Ausgabe erhalten." & @LF
    $s &= "iperf.err.nothroughput=Die iperf3-Ausgabe enthält keinen Durchsatzwert." & @LF
    $s &= "iperf.err.refused=Gerät %1 erreichbar, aber auf Port %2 lauscht kein iperf3-Server (dort 'iperf3 -s' starten). Original: %3" & @LF
    $s &= "iperf.err.noconnect=Keine Verbindung zum iperf3-Server %1:%2 – läuft dort 'iperf3 -s'? Firewall/Port-Freigabe prüfen. Original: %3" & @LF
    $s &= "iperf.err.resolve=Der Name '%1' konnte nicht aufgelöst werden. Original: %2" & @LF
    $s &= "iperf.err.busy=Der iperf3-Server ist gerade mit einem anderen Test beschäftigt – kurz warten und erneut messen." & @LF
    $s &= "iperf.err.option=Die iperf3-Version kennt eine Option nicht (z. B. --connect-timeout ab 3.8). Option in den Einstellungen deaktivieren oder iperf3 aktualisieren. Original: %1" & @LF
    $s &= "iperf.err.noresult=iperf3 lieferte kein Ergebnis." & @LF
    $s &= "step.netinfo=Ziel auflösen und lokalen Netzwerkadapter ermitteln" & @LF
    $s &= "step.ping=Ping / Latenz (%1 Pakete)" & @LF
    $s &= "step.iperf.up=iperf3 Upload (dieser PC → Gerät)" & @LF
    $s &= "step.iperf.down=iperf3 Download (Gerät → dieser PC)" & @LF
    $s &= "step.map=Freigabe / Laufwerk vorbereiten" & @LF
    $s &= "step.diskspd=DiskSpd: %1 (%2)" & @LF
    $s &= "step.cleanup=Testdatei entfernen" & @LF
    $s &= "step.unmap=Laufwerksverbindung trennen" & @LF
    $s &= "status.done=Messung abgeschlossen." & @LF
    $s &= "status.canceled=Messung abgebrochen." & @LF
    $s &= "status.creating=Testdatei wird angelegt" & @LF
    $s &= "status.ping=Ping %1 / %2" & @LF
    $s &= "runstatus.running=läuft" & @LF
    $s &= "runstatus.done=abgeschlossen" & @LF
    $s &= "runstatus.canceled=abgebrochen" & @LF
    $s &= "runstatus.history=aus Verlauf" & @LF
    $s &= "log.disk.notests=Für DiskSpd ist kein Test ausgewählt (Einstellungen → DiskSpd → Tests)." & @LF
    $s &= "log.run.start=Messung gestartet: %1 – Ziel: %2 – Profil: %3" & @LF
    $s &= "log.cancel=Messung wird abgebrochen …" & @LF
    $s &= "log.proc.killed=Laufender Prozess wurde beendet." & @LF
    $s &= "log.duration=Dauer: %1" & @LF
    $s &= "log.hint=Hinweis:" & @LF
    $s &= "log.command=Befehl:" & @LF
    $s &= "log.proc.startfail=Prozess konnte nicht gestartet werden: %1" & @LF
    $s &= "log.timeout=Zeitüberschreitung nach %1 s – Prozess wird beendet." & @LF
    $s &= "log.stdout=Ausgabe (stdout)" & @LF
    $s &= "log.stderr=Fehlerausgabe (stderr)" & @LF
    $s &= "log.exitcode=Exitcode: %1" & @LF
    $s &= "log.localtest=Kein Netzwerkziel – lokaler Test." & @LF
    $s &= "log.resolvefail=Der Name '%1' konnte nicht in eine IPv4-Adresse aufgelöst werden." & @LF
    $s &= "log.resolved=Aufgelöst: %1 → %2" & @LF
    $s &= "log.adapter=Lokaler Adapter: %1 – Verbindung %2" & @LF
    $s &= "log.adapter.unknown=Verbindungsgeschwindigkeit des lokalen Adapters unbekannt (Code %1)" & @LF
    $s &= "log.ping=Ping: Ø %1, %2" & @LF
    $s &= "log.result=Ergebnis: %1" & @LF
    $s &= "log.mapped=Freigabe %1 temporär als %2 verbunden." & @LF
    $s &= "log.connected=Verbindung zu %1 mit Benutzer %2 hergestellt." & @LF
    $s &= "log.freespace=Freier Speicher am Ziel: %1 GB" & @LF
    $s &= "log.testfile=Testdatei: %1 (%2 MB)" & @LF
    $s &= "log.testfile.kept=Testdatei bleibt erhalten: %1" & @LF
    $s &= "log.testfile.deleted=Testdatei gelöscht: %1" & @LF
    $s &= "log.testfile.delfail=Testdatei konnte nicht gelöscht werden: %1" & @LF
    $s &= "log.unmapped=Laufwerk %1 getrennt." & @LF
    $s &= "log.unmapfail=Laufwerk %1 konnte nicht getrennt werden." & @LF
    $s &= "log.disconnected=Verbindung zu %1 getrennt." & @LF
    $s &= "skip.notool=iperf3.exe wurde nicht gefunden (Einstellungen → Programme) – Netzwerkdurchsatz nicht gemessen." & @LF
    $s &= "skip.noserver=Kein iperf3-Server auf %1:%2 erreichbar – Netzwerkdurchsatz nicht gemessen." & @LF
    $s &= "err.iperf.start=iperf3 konnte nicht gestartet werden." & @LF
    $s &= "err.iperf.timeout=Zeitüberschreitung – iperf3 wurde beendet." & @LF
    $s &= "err.skipped=Übersprungen: %1" & @LF
    $s &= "err.diskspd.notfound=diskspd.exe wurde nicht gefunden (Einstellungen → Programme)." & @LF
    $s &= "err.diskspd.start=DiskSpd konnte nicht gestartet werden." & @LF
    $s &= "err.diskspd.timeout=Zeitüberschreitung – DiskSpd wurde beendet." & @LF
    $s &= "err.ping.noreply=Keine Antwort – Gerät offline oder ICMP (Ping) per Firewall blockiert." & @LF
    $s &= "err.disk.nopath=Kein Pfad für die Freigabe / das Laufwerk angegeben." & @LF
    $s &= "err.disk.map=Freigabe %1 konnte nicht verbunden werden: %2" & @LF
    $s &= "err.disk.login=Anmeldung an %1 fehlgeschlagen: %2" & @LF
    $s &= "err.disk.nodir=Der Zielordner '%1' ist nicht erreichbar oder existiert nicht." & @LF
    $s &= "err.disk.space=Nicht genug freier Speicher am Ziel (%1 MB frei, %2 MB benötigt). Kleinere Testdatei wählen." & @LF
    $s &= "err.disk.nowrite=Keine Schreibberechtigung im Zielordner '%1'." & @LF
    $s &= "err.disk.create=Testdatei konnte nicht angelegt werden (%1)" & @LF
    $s &= "map.err.2=Zugriff verweigert." & @LF
    $s &= "map.err.3=Laufwerksbuchstabe bereits belegt." & @LF
    $s &= "map.err.4=Ungültiger Laufwerksbuchstabe." & @LF
    $s &= "map.err.5=Freigabe nicht gefunden oder ungültig." & @LF
    $s &= "map.err.6=Kennwort falsch." & @LF
    $s &= "map.err.1219=Zu diesem Server besteht bereits eine Verbindung mit anderen Anmeldedaten (Fehler 1219). Ohne Benutzer/Kennwort messen oder bestehende Verbindung trennen (net use)." & @LF
    $s &= "map.err.53=Netzwerkpfad nicht gefunden (Fehler 53)." & @LF
    $s &= "map.err.67=Netzwerkname nicht gefunden (Fehler 67)." & @LF
    $s &= "map.err.1326=Anmeldung fehlgeschlagen – Benutzername oder Kennwort falsch (Fehler 1326)." & @LF
    $s &= "map.err.86=Kennwort falsch (Fehler 86)." & @LF
    $s &= "map.err.ext5=Zugriff verweigert (Fehler 5)." & @LF
    $s &= "map.err.win=Windows-Fehler %1: %2" & @LF
    $s &= "map.err.unknown=Unbekannter Fehler (%1)." & @LF
    $s &= "res.ping.name=Ping / Latenz" & @LF
    $s &= "res.ping.short=Ping" & @LF
    $s &= "res.net.up=Netzwerk Upload (dieser PC → Gerät)" & @LF
    $s &= "res.net.up.short=Upload" & @LF
    $s &= "res.net.down=Netzwerk Download (Gerät → dieser PC)" & @LF
    $s &= "res.net.down.short=Download" & @LF
    $s &= "res.disk.name=Freigabe: %1 (%2-Blöcke)" & @LF
    $s &= "res.drive.name=Laufwerk: %1 (%2-Blöcke)" & @LF
    $s &= "extra.ping=min %1 / max %2 · Verlust %3 %" & @LF
    $s &= "extra.udp=Jitter %1 · Verlust %2 %" & @LF
    $s &= "extra.streams=%1 Stream(s) · %2 s" & @LF
    $s &= "extra.disk=%1 IOPS · Ø Latenz %2" & @LF
    $s &= "csv.header=RunID;Zeit;Rechner;Ziel;IP;Freigabe;Art;Test;Kurzname;Mbit_s;MB_s;IOPS;Latenz_ms;P1;P2;P3;P4;Zusatz;Bewertung;Prozent;Link_Mbit;Adapter;Erwartet_Mbit;Erwartet_Quelle;Profil;Status;Fehler;Befehl" & @LF
    $s &= "chart.nodata.title=Noch keine Messung" & @LF
    $s &= "chart.nodata.text=Ziel eintragen, Umfang wählen und „Messung starten“ klicken. Die Werte werden mit 10 Mbit/s, 100 Mbit/s, 1 Gbit/s, 10 Gbit/s, 40 Gbit/s und den Multi-Gig-Stufen verglichen." & @LF
    $s &= "chart.target=Ziel: %1" & @LF
    $s &= "chart.localtest=Lokaler Laufwerkstest" & @LF
    $s &= "chart.profile=Profil: %1" & @LF
    $s &= "chart.adapter=Lokaler Adapter: %1" & @LF
    $s &= "chart.adapter.unknown=Lokaler Adapter: %1 (Geschwindigkeit unbekannt)" & @LF
    $s &= "chart.expected=Erwartet: %1 (%2, netto ≈ %3)" & @LF
    $s &= "log.expected.changed=Erwartung geändert: %1 – Bewertung neu berechnet." & @LF
    $s &= "chart.share=Freigabe: %1" & @LF
    $s &= "chart.best=Bester Durchsatz" & @LF
    $s &= "chart.novalue=noch kein Durchsatzwert" & @LF
    $s &= "chart.rating=Bewertung" & @LF
    $s &= "chart.nodata=Keine Daten" & @LF
    $s &= "chart.pctexp=%1 % der Erwartung" & @LF
    $s &= "chart.level=Niveau: %1" & @LF
    $s &= "chart.upload=Upload %1" & @LF
    $s &= "chart.download=Download %1" & @LF
    $s &= "chart.ping=Ping Ø %1" & @LF
    $s &= "chart.pingerr=Ping: %1" & @LF
    $s &= "chart.morenotes=… weitere Hinweise im Bericht" & @LF
    $s &= "chart.nonotes=Keine Auffälligkeiten erkannt." & @LF
    $s &= "chart.compare=Vergleich mit üblichen Netzwerkgeschwindigkeiten" & @LF
    $s &= "chart.logscale=log. Skala" & @LF
    $s &= "chart.novalues=Noch keine Durchsatzwerte vorhanden." & @LF
    $s &= "chart.skip.1=nicht gemessen – kein iperf3-Server erreichbar" & @LF
    $s &= "chart.skip.2=nicht gemessen – iperf3.exe nicht gefunden" & @LF
    $s &= "chart.error=Fehler: %1" & @LF
    $s &= "chart.legend.random=Zufallszugriffe" & @LF
    $s &= "chart.legend.expected=Erwartung" & @LF
    $s &= "rep.title=Verbindungstest" & @LF
    $s &= "rep.time=Zeitpunkt" & @LF
    $s &= "rep.computer=Rechner" & @LF
    $s &= "rep.target=Ziel" & @LF
    $s &= "rep.share=Freigabe" & @LF
    $s &= "rep.sharedrive=Freigabe / Laufwerk" & @LF
    $s &= "rep.adapter=Adapter" & @LF
    $s &= "rep.localadapter=Lokaler Adapter" & @LF
    $s &= "rep.speedunknown=Geschwindigkeit unbekannt" & @LF
    $s &= "rep.expected=Erwartet" & @LF
    $s &= "rep.expectedlink=Erwartete Verbindung" & @LF
    $s &= "rep.expectedval=%1 (%2) – netto TCP ≈ %3" & @LF
    $s &= "rep.profile=Profil" & @LF
    $s &= "rep.status=Status" & @LF
    $s &= "rep.profilestatus=Profil / Status" & @LF
    $s &= "rep.duration=Dauer" & @LF
    $s &= "rep.level=Niveau" & @LF
    $s &= "rep.notmeasured=nicht gemessen" & @LF
    $s &= "rep.error=Fehler" & @LF
    $s &= "rep.avg=Ø" & @LF
    $s &= "rep.notes=Hinweise" & @LF
    $s &= "rep.localdrive=lokales Laufwerk" & @LF
    $s &= "rep.createdwith=erstellt mit" & @LF
    $s &= "rep.facts=Eckdaten" & @LF
    $s &= "rep.chart=Diagramm" & @LF
    $s &= "rep.results=Ergebnisse" & @LF
    $s &= "rep.col.test=Messung" & @LF
    $s &= "rep.col.throughput=Durchsatz" & @LF
    $s &= "rep.col.share=Anteil" & @LF
    $s &= "rep.col.rating=Bewertung" & @LF
    $s &= "rep.col.details=Details" & @LF
    $s &= "rep.norating=ohne Bewertung" & @LF
    $s &= "rep.col.standard=Standard" & @LF
    $s &= "rep.col.nominal=Nennwert" & @LF
    $s &= "rep.col.net=netto TCP (≈ %1 %)" & @LF
    $s &= "rep.col.best=Bester Messwert" & @LF
    $s &= "rep.reached=erreicht (%1 %)" & @LF
    $s &= "rep.exceeded=deutlich übertroffen" & @LF
    $s &= "rep.nethint=Netto-Werte berücksichtigen Ethernet-, IP- und TCP-Overhead (MTU 1500). Der Vergleich nutzt den besten Durchsatzwert dieser Messung." & @LF
    $s &= "rep.params=Messparameter" & @LF
    $s &= "rep.param.iperf=Dauer %1 s, ausgeblendete Einschwingzeit %2 s, %3 parallele Stream(s), Protokoll %4, Port %5" & @LF
    $s &= "rep.param.disk1=Testdatei %1 MB, Dauer %2 s + %3 s Aufwärmen" & @LF
    $s &= "rep.param.disk2=sequenziell %1 KB × Queue %2 × %3 Thread(s), zufällig %4 KB × Queue %5 × %6 Thread(s)" & @LF
    $s &= "rep.version=%1-Version" & @LF
    $s &= "rep.commands=Verwendete Befehle" & @LF
    $s &= "rep.paramhint=Hinweis: Die Parameter beziehen sich auf die aktuellen Einstellungen. Bei aus dem Verlauf geladenen Messungen können sie abweichen – maßgeblich sind dann die Befehlszeilen." & @LF
    $s &= "rep.tools=Messwerkzeuge" & @LF
    $s &= "log.app.start=%1 gestartet. Datenordner: %2" & @LF
    $s &= "log.portable=portabel" & @LF
    $s &= "log.language=Sprache: %1" & @LF
    $s &= "ui.status.cancelreq=Abbruch angefordert …" & @LF
    $s &= "ui.msg.saved=Einstellungen gespeichert:" & @LF
    $s &= "ui.msg.reset=Alle Einstellungen auf Standardwerte zurücksetzen?\n(Eingaben auf der Seite „Messung“, Programmpfade und Sprache bleiben erhalten.)" & @LF
    $s &= "ui.msg.nohistory=Es ist noch kein Verlauf vorhanden." & @LF
    $s &= "ui.msg.nologfile=Es existiert noch keine Protokolldatei.\nOption „Protokoll zusätzlich in Datei schreiben“ aktivieren." & @LF
    $s &= "ui.docfile=docs\Handbuch.md" & @LF
    $s &= "log.server.ended=iperf3-Server wurde beendet." & @LF
    $s &= "ui.msg.exitrunning=Eine Messung läuft noch. Abbrechen und Programm beenden?" & @LF
    $s &= "ui.notfound=nicht gefunden" & @LF
    $s &= "ui.wintitle=Verbindungsgeschwindigkeit prüfen" & @LF
    $s &= "ui.subtitle=Netzwerk- und Freigabe-Geschwindigkeit messen und vergleichen" & @LF
    $s &= "ui.server.start=Diesen PC als iperf3-Server starten" & @LF
    $s &= "ui.server.tip=Startet 'iperf3 -s' in einem Konsolenfenster, damit andere Rechner (z. B. mit CCNetSpeedCheck) gegen diesen PC messen können.\nErneuter Klick beendet den Server." & @LF
    $s &= "ui.tab.measure=Messung" & @LF
    $s &= "ui.tab.settings=Einstellungen" & @LF
    $s &= "ui.tab.history=Verlauf" & @LF
    $s &= "ui.tab.log=Protokoll" & @LF
    $s &= "ui.tab.info=Info" & @LF
    $s &= "ui.grp.target=Ziel" & @LF
    $s &= "ui.lbl.host=Ziel (Hostname, IPv4- oder IPv6-Adresse):" & @LF
    $s &= "ui.tip.host=Gerät, das gemessen wird – z. B. NAS oder Server. Ping, iperf3 und die Freigabe-Messung beziehen sich alle auf dieses Ziel.\nIPv6-Adressen auch mit Zonenindex (fe80::1%12) oder in eckigen Klammern." & @LF
    $s &= "ui.btn.check=Prüfen" & @LF
    $s &= "ui.tip.check=Namensauflösung, Ping, lokalen Adapter, iperf3-Port und Freigabe kurz prüfen" & @LF
    $s &= "ui.chk.iperf=Netzwerkdurchsatz (iperf3, optional)" & @LF
    $s &= "ui.tip.iperf=Misst den reinen Netzwerkdurchsatz (Upload und Download) mit iperf3.\nOptional: Auf dem Gerät muss dafür ein iperf3-Server laufen ('iperf3 -s').\nIst keiner erreichbar, erscheint nur ein Hinweis – die übrigen Messungen laufen normal." & @LF
    $s &= "ui.lbl.port=Port:" & @LF
    $s &= "ui.tip.port=TCP/UDP-Port des iperf3-Servers (Standard 5201)" & @LF
    $s &= "ui.chk.disk=Freigabe auf dem Ziel messen (DiskSpd)" & @LF
    $s &= "ui.tip.disk=Misst Lese- und Schreibgeschwindigkeit auf einer Freigabe des Ziels (\\<Ziel>\<Freigabe>) – oder auf einem lokalen Laufwerk (D:\Test)." & @LF
    $s &= "ui.cue.share=Freigabe\Ordner, z. B. daten\test  (lokal: D:\Test)" & @LF
    $s &= "ui.tip.share=Freigabe und optional Unterordner auf dem Ziel, z. B. daten\speedtest – gemessen wird \\<Ziel>\daten\speedtest.\nEin eingefügter Pfad \\<Ziel>\… wird automatisch zerlegt. Ein lokaler Pfad wie D:\Test misst ein Laufwerk dieses PCs.\nEs wird Schreibrecht benötigt; die Testdatei wird nach der Messung gelöscht (einstellbar)." & @LF
    $s &= "ui.tip.browse=Ordner auswählen" & @LF
    $s &= "ui.lbl.user=Benutzer:" & @LF
    $s &= "ui.cue.optional=optional" & @LF
    $s &= "ui.tip.user=Optional: Benutzer für die Freigabe (z. B. NAS\admin oder DOMÄNE\benutzer).\nLeer = aktuelle Windows-Anmeldung." & @LF
    $s &= "ui.lbl.pass=Kennwort:" & @LF
    $s &= "ui.tip.pass=Kennwort für den angegebenen Benutzer. Es wird nicht gespeichert." & @LF
    $s &= "ui.grp.scope=Messumfang" & @LF
    $s &= "ui.lbl.ping=Ping / Latenz:" & @LF
    $s &= "ui.items.yesno=Ja|Nein" & @LF
    $s &= "ui.tip.ping=Sendet mehrere Pings und ermittelt Ø/min/max sowie den Paketverlust." & @LF
    $s &= "ui.lbl.profile=Profil:" & @LF
    $s &= "ui.tip.profile=Schnell / Standard / Gründlich legen Messdauer, Testdateigröße und Ping-Anzahl fest.\nBenutzerdefiniert verwendet die Werte von der Seite „Einstellungen“." & @LF
    $s &= "ui.lbl.expected=Erwartung:" & @LF
    $s &= "ui.hint.expected=Jederzeit änderbar – auch während oder nach der Messung; die Bewertung wird sofort neu berechnet." & @LF
    $s &= "ui.exp.auto=Automatisch (lokaler Adapter)" & @LF
    $s &= "ui.tip.expected=Bezugsgröße für die Bewertung (Standard: 1 Gbit/s).\nAutomatisch = Verbindungsgeschwindigkeit des Netzwerkadapters, über den das Ziel erreicht wird.\nKann jederzeit geändert werden – auch während oder nach einer Messung; die Bewertung wird sofort neu berechnet." & @LF
    $s &= "ui.grp.run=Ablauf" & @LF
    $s &= "ui.btn.start=Messung starten" & @LF
    $s &= "ui.tip.start=Startet alle ausgewählten Messungen nacheinander." & @LF
    $s &= "ui.btn.cancel=Abbrechen" & @LF
    $s &= "ui.status.preparing=Messung wird vorbereitet …" & @LF
    $s &= "ui.status.ready=Bereit." & @LF
    $s &= "ui.grp.export=Ergebnis exportieren" & @LF
    $s &= "ui.btn.html=HTML-Bericht …" & @LF
    $s &= "ui.tip.html=Bericht mit Diagramm, Ergebnistabelle, Hinweisen und Messparametern (eine Datei)" & @LF
    $s &= "ui.btn.png=Grafik als PNG …" & @LF
    $s &= "ui.btn.copy=Text kopieren" & @LF
    $s &= "ui.tip.copy=Zusammenfassung als Text in die Zwischenablage (z. B. für Tickets oder E-Mails)" & @LF
    $s &= "ui.btn.csv=CSV exportieren …" & @LF
    $s &= "ui.grp.programs=Programme" & @LF
    $s &= "ui.cue.iperfpath=leer = automatisch suchen (tools\iperf3\, tools\, Programmordner, PATH)" & @LF
    $s &= "ui.tip.iperfpath=Pfad zu iperf3.exe (absolut oder relativ zum Programmordner, %VARIABLEN% erlaubt).\nWindows-Builds benötigen meist cygwin1.dll im selben Ordner." & @LF
    $s &= "ui.tip.choose=%1 auswählen" & @LF
    $s &= "ui.btn.version=Version prüfen" & @LF
    $s &= "ui.tip.iperfversion=Findet und startet iperf3.exe mit --version" & @LF
    $s &= "ui.btn.download=Download-Seite" & @LF
    $s &= "ui.cue.diskpath=leer = automatisch suchen (tools\diskspd\, tools\diskspd\amd64\, tools\, Programmordner, PATH)" & @LF
    $s &= "ui.tip.diskpath=Pfad zu diskspd.exe (passend zur Windows-Architektur: amd64, x86 oder ARM64)." & @LF
    $s &= "ui.tip.diskversion=Findet diskspd.exe und zeigt die Version" & @LF
    $s &= "ui.grp.iperf=iperf3 – Netzwerkdurchsatz" & @LF
    $s &= "ui.lbl.iperfdur=Messdauer je Richtung (s):" & @LF
    $s &= "ui.tip.iperfdur=Gilt für das Profil „Benutzerdefiniert“ (-t)." & @LF
    $s &= "ui.lbl.omit=Einschwingzeit ausblenden (s):" & @LF
    $s &= "ui.tip.omit=Die ersten Sekunden (TCP Slow Start) werden nicht gewertet (-O). Profil „Benutzerdefiniert“." & @LF
    $s &= "ui.lbl.streams=Parallele Streams:" & @LF
    $s &= "ui.tip.streams=Anzahl paralleler Verbindungen (-P). Ab 1 Gbit/s sind 2–8 Streams realistischer als einer." & @LF
    $s &= "ui.lbl.directions=Richtungen:" & @LF
    $s &= "ui.tip.up=Dieser PC sendet, das Gerät empfängt." & @LF
    $s &= "ui.tip.down=Das Gerät sendet, dieser PC empfängt (-R)." & @LF
    $s &= "ui.lbl.protocol=Protokoll:" & @LF
    $s &= "ui.tip.protocol=TCP: realer Durchsatz mit Flusskontrolle.\nUDP: feste Senderate, liefert Jitter und Paketverlust." & @LF
    $s &= "ui.lbl.udp=UDP Mbit/s:" & @LF
    $s &= "ui.tip.udp=UDP-Zielrate gesamt in Mbit/s (wird auf die Streams verteilt)." & @LF
    $s &= "ui.lbl.window=TCP-Fenstergröße (-w):" & @LF
    $s &= "ui.tip.window=Leer = Standard des Betriebssystems. Beispiele: 256K, 1M, 4M" & @LF
    $s &= "ui.lbl.ctimeout=Verbindungs-Timeout (ms, 0 = aus):" & @LF
    $s &= "ui.tip.ctimeout=--connect-timeout (ab iperf3 3.8). Bei älteren Versionen auf 0 setzen." & @LF
    $s &= "ui.lbl.extra=Zusätzliche Parameter:" & @LF
    $s &= "ui.tip.iperfextra=Werden unverändert an iperf3 übergeben (z. B. -Z, --dont-fragment, -l 64K)." & @LF
    $s &= "ui.hint.server=Gegenmessungen: Mit der Schaltfläche „Diesen PC als iperf3-Server starten“ oben in der Kopfzeile wird dieser PC zur Gegenstelle für andere Rechner." & @LF
    $s &= "ui.grp.diskspd=DiskSpd – Freigabe / Laufwerk" & @LF
    $s &= "ui.lbl.filesize=Testdateigröße (MB):" & @LF
    $s &= "ui.tip.filesize=Profil „Benutzerdefiniert“. Für Freigaben deutlich größer als der Arbeitsspeicher des Servers wählen, sonst wird dessen Cache gemessen." & @LF
    $s &= "ui.lbl.diskdur=Messdauer je Test (s):" & @LF
    $s &= "ui.tip.diskdur=Profil „Benutzerdefiniert“ (-d)." & @LF
    $s &= "ui.lbl.warmup=Aufwärmzeit (s):" & @LF
    $s &= "ui.tip.warmup=Wird vor der Messung ausgeführt und nicht gewertet (-W). Profil „Benutzerdefiniert“." & @LF
    $s &= "ui.lbl.cache=Cache:" & @LF
    $s &= "ui.tip.cache=-Sh: weder Windows-Cache noch Schreibcache (realistisch, Standard).\n-Su: nur Windows-Cache aus.\nStandard: mit Cache (zeigt oft unrealistisch hohe Werte)." & @LF
    $s &= "ui.lbl.block=Block (KB)" & @LF
    $s &= "ui.lbl.queue=Queue-Tiefe" & @LF
    $s &= "ui.lbl.seq=Sequenziell:" & @LF
    $s &= "ui.tip.seqblock=Blockgröße für sequenzielle Tests (Standard 1024 KB = 1 MiB)" & @LF
    $s &= "ui.tip.queue=Ausstehende I/Os je Thread (-o)" & @LF
    $s &= "ui.lbl.rnd=Zufällig:" & @LF
    $s &= "ui.tip.rndblock=Blockgröße für zufällige Zugriffe (Standard 4 KB)" & @LF
    $s &= "ui.lbl.tests=Tests:" & @LF
    $s &= "ui.chk.seqw=Seq. schreiben" & @LF
    $s &= "ui.tip.seqw=Sequenzielles Schreiben – große Dateien kopieren/sichern" & @LF
    $s &= "ui.chk.seqr=Seq. lesen" & @LF
    $s &= "ui.tip.seqr=Sequenzielles Lesen – große Dateien öffnen/wiederherstellen" & @LF
    $s &= "ui.chk.rndw=Zufällig schreiben" & @LF
    $s &= "ui.tip.rndw=Zufällige kleine Schreibzugriffe – Datenbanken, viele kleine Dateien" & @LF
    $s &= "ui.chk.rndr=Zufällig lesen" & @LF
    $s &= "ui.tip.rndr=Zufällige kleine Lesezugriffe" & @LF
    $s &= "ui.chk.random=Zufallsdaten schreiben (-Z, gegen Kompression/Deduplizierung)" & @LF
    $s &= "ui.tip.random=Verhindert geschönte Werte bei Speichersystemen mit Kompression oder Deduplizierung." & @LF
    $s &= "ui.chk.delete=Testdatei nach der Messung löschen" & @LF
    $s &= "ui.tip.delete=Empfohlen. Deaktivieren, um bei Folgemessungen das erneute Anlegen zu vermeiden." & @LF
    $s &= "ui.chk.map=UNC-Pfad für die Messung temporär als Laufwerk verbinden" & @LF
    $s &= "ui.tip.map=Verbindet \\server\freigabe vorübergehend mit einem freien Laufwerksbuchstaben und trennt ihn danach wieder. Normalerweise nicht nötig: DiskSpd misst den UNC-Pfad direkt, und eine Anmeldung mit Benutzer/Kennwort funktioniert auch ohne Laufwerksbuchstaben." & @LF
    $s &= "ui.tip.diskextra=Werden unverändert an DiskSpd übergeben (z. B. -g500 zur Drosselung, -D für Statistik je Intervall)." & @LF
    $s &= "ui.grp.general=Ping und Allgemein" & @LF
    $s &= "ui.lbl.pingcount=Ping-Anzahl:" & @LF
    $s &= "ui.tip.custom=Profil „Benutzerdefiniert“." & @LF
    $s &= "ui.lbl.pingtimeout=Ping-Timeout (ms):" & @LF
    $s &= "ui.tip.pingtimeout=Wartezeit je Ping" & @LF
    $s &= "ui.chk.autohist=Ergebnisse automatisch im Verlauf speichern" & @LF
    $s &= "ui.tip.autohist=Speichert jede abgeschlossene Messung in der Verlaufsdatei (CSV)." & @LF
    $s &= "ui.chk.openreport=HTML-Bericht nach dem Speichern öffnen" & @LF
    $s &= "ui.chk.multigig=2,5-/5-/7,5-Gbit/s-Referenzlinien anzeigen (Multi-Gig)" & @LF
    $s &= "ui.tip.multigig=Zusätzliche Vergleichsstufen 2,5 Gbit/s, 5 Gbit/s und 7,5 Gbit/s in Diagramm, Niveau-Text und Bericht" & @LF
    $s &= "ui.chk.csvcomma=CSV mit Dezimalkomma (für deutsches Excel)" & @LF
    $s &= "ui.tip.csvcomma=Aus = Dezimalpunkt (international)" & @LF
    $s &= "ui.lbl.scale=Diagramm-Skala bis:" & @LF
    $s &= "ui.items.scale=Automatisch|10 Gbit/s|100 Gbit/s (zeigt 40 Gbit/s)" & @LF
    $s &= "ui.tip.scale=Automatisch: bis 10 Gbit/s, bei höheren Werten oder Erwartung bis 100 Gbit/s.\n100 Gbit/s: 40-Gbit/s-Linie immer sichtbar, untere Bereiche dafür etwas gestaucht." & @LF
    $s &= "ui.grp.rating=Bewertung" & @LF
    $s &= "ui.lbl.rexc=„Sehr gut“ ab (% der Netto-Erwartung):" & @LF
    $s &= "ui.lbl.rgood=„Gut“ ab (%):" & @LF
    $s &= "ui.lbl.rok=„Mäßig“ ab (%), darunter „Schwach“:" & @LF
    $s &= "ui.lbl.eff=TCP-Netto-Effizienz (% vom Nennwert):" & @LF
    $s &= "ui.tip.eff=Anteil des Nennwerts, der nach Ethernet-/IP-/TCP-Overhead als Nutzdaten übrig bleibt (MTU 1500: ca. 95 %)." & @LF
    $s &= "ui.hint.rating=Beispiel: 1 Gbit/s × 95 % ≈ 950 Mbit/s nutzbarer TCP-Durchsatz. Ein Messwert von 810 Mbit/s entspricht damit 85 % („Sehr gut“). Zufällige Zugriffe (IOPS) werden nicht gegen die Leitung bewertet." & @LF
    $s &= "ui.btn.save=Einstellungen speichern" & @LF
    $s &= "ui.tip.save=Schreibt alle Einstellungen in die INI-Datei (geschieht auch beim Beenden automatisch)." & @LF
    $s &= "ui.btn.revert=Änderungen verwerfen" & @LF
    $s &= "ui.tip.revert=Lädt die zuletzt gespeicherten Einstellungen" & @LF
    $s &= "ui.btn.defaults=Standardwerte" & @LF
    $s &= "ui.btn.datadir=Datenordner öffnen" & @LF
    $s &= "ui.tip.datadir=Ordner mit INI-Datei, Verlauf und Protokoll" & @LF
    $s &= "ui.lbl.language=Sprache / Language:" & @LF
    $s &= "ui.tip.language=Automatisch = Sprache von Windows. Die Änderung wird nach einem Neustart des Programms wirksam.\nWeitere Sprachen: Datei lang\<code>.lng neben dem Programm." & @LF
    $s &= "ui.lang.auto=Automatisch (Windows)" & @LF
    $s &= "ui.hist.columns=Zeitpunkt|Ziel|Freigabe|Messung|Ergebnis|MB/s|IOPS|Latenz|Bewertung|Details" & @LF
    $s &= "ui.btn.histshow=Messung anzeigen" & @LF
    $s &= "ui.tip.histshow=Lädt alle Werte der markierten Messung in das Diagramm (auch per Doppelklick)" & @LF
    $s &= "ui.btn.refresh=Aktualisieren" & @LF
    $s &= "ui.btn.csvopen=CSV öffnen" & @LF
    $s &= "ui.tip.csvopen=Öffnet die Verlaufsdatei, z. B. in Excel" & @LF
    $s &= "ui.btn.histclear=Verlauf löschen …" & @LF
    $s &= "ui.btn.clear=Leeren" & @LF
    $s &= "ui.btn.savelog=Speichern …" & @LF
    $s &= "ui.tip.savelog=Protokoll als Textdatei speichern" & @LF
    $s &= "ui.btn.openlog=Protokolldatei öffnen" & @LF
    $s &= "ui.chk.lograw=Rohausgaben (JSON/Text) von iperf3 und DiskSpd protokollieren" & @LF
    $s &= "ui.tip.lograw=Hilfreich bei der Fehlersuche" & @LF
    $s &= "ui.chk.logfile=Protokoll zusätzlich in Datei schreiben" & @LF
    $s &= "ui.tip.logfile=Datei CCNetSpeedCheck.log im Datenordner" & @LF
    $s &= "ui.info.version=Version %1" & @LF
    $s &= "ui.info.text=CCNetSpeedCheck prüft, wie schnell ein Gerät im Netzwerk tatsächlich erreichbar ist:\n\n•  Netzwerkdurchsatz mit iperf3 – Upload und Download, TCP oder UDP, mehrere parallele Streams (optional).\n•  Lese- und Schreibgeschwindigkeit auf einer Freigabe oder einem Laufwerk mit Microsoft DiskSpd –\n    sequenziell (große Dateien) und zufällig (IOPS, viele kleine Zugriffe).\n•  Latenz und Paketverlust per Ping.\n\nAlle Durchsätze werden grafisch mit den üblichen Netzwerkgeschwindigkeiten 10 Mbit/s, 100 Mbit/s, 1 Gbit/s,\noptional 2,5/5/7,5 Gbit/s, 10 Gbit/s und 40 Gbit/s verglichen und gegen die erwartete Verbindung bewertet.\n\nVoraussetzungen:\n•  diskspd.exe in „tools\diskspd“ und – optional – iperf3.exe (mit cygwin1.dll) in „tools\iperf3“ oder per Pfad in den Einstellungen.\n•  Für iperf3: Auf dem Gegengerät läuft ein iperf3-Server („iperf3 -s“, Port 5201) – NAS, Linux-Server oder ein zweiter PC\n    (dort genügt die Schaltfläche „Diesen PC als iperf3-Server starten“).\n\nBefehlszeile (Auszug):  CCNetSpeedCheck.exe /host=nas01 /share=daten /profile=quick /run /report=C:\Berichte\nas01.html /exit\nAlle Parameter: CCNetSpeedCheck.exe /? bzw. Handbuch.\n\nLizenz: GNU GPL v3 oder neuer mit Zusatzbedingung zur Namensnennung (§7 b) – siehe LICENSE und NOTICE.\niperf3 (BSD-Lizenz, ESnet/LBNL) und DiskSpd (MIT-Lizenz, Microsoft) sind eigenständige Programme und nicht Bestandteil dieses Projekts." & @LF
    $s &= "ui.btn.web=Projektseite (GitHub)" & @LF
    $s &= "ui.btn.manual=Handbuch öffnen" & @LF
    $s &= "ui.btn.license=Lizenz anzeigen" & @LF
    $s &= "ui.btn.dl=%1 herunterladen" & @LF
    $s &= "ui.info.datadir=Datenordner: %1" & @LF
    $s &= "ui.tip.range=Bereich: %1 – %2" & @LF
    $s &= "ui.pinfo.iperf=iperf3 %1 × %2 s" & @LF
    $s &= "ui.pinfo.disk=DiskSpd %1 × %2 s, %3" & @LF
    $s &= "ui.pinfo.ping=Ping %1×" & @LF
    $s &= "ui.pinfo.none=Keine Messung ausgewählt." & @LF
    $s &= "ui.pinfo.duration=Geschätzte Dauer: ca. %1 min" & @LF
    $s &= "ui.pinfo.withfile=(inkl. Anlegen der Testdatei)" & @LF
    $s &= "ui.time.elapsed=Verstrichen %1" & @LF
    $s &= "ui.time.remaining=verbleibend ca. %1" & @LF
    $s &= "ui.err.noselection=Bitte mindestens eine Messung auswählen (Ping, iperf3 oder DiskSpd)." & @LF
    $s &= "ui.err.nohost=Bitte das Ziel eintragen (Hostname, IPv4- oder IPv6-Adresse)." & @LF
    $s &= "ui.err.noshare=Bitte die Freigabe auf dem Ziel eintragen (z. B. daten\test) – oder einen lokalen Pfad wie D:\Test." & @LF
    $s &= "ui.err.nodirection=Für iperf3 ist keine Richtung ausgewählt (Einstellungen → iperf3 → Richtungen)." & @LF
    $s &= "ui.log.noiperf=iperf3.exe nicht gefunden – Netzwerkdurchsatz wird übersprungen." & @LF
    $s &= "ui.msg.noiperf=iperf3.exe wurde nicht gefunden.\n\nBitte iperf3 (inkl. cygwin1.dll) in den Unterordner „tools\iperf3“ kopieren oder den Pfad unter „Einstellungen → Programme“ angeben.\n\nOhne Netzwerkdurchsatz-Messung fortfahren?" & @LF
    $s &= "ui.log.nodiskspd=diskspd.exe nicht gefunden – Freigabe-Messung wird übersprungen." & @LF
    $s &= "ui.msg.nodiskspd=diskspd.exe wurde nicht gefunden.\n\nBitte diskspd.exe (bzw. den entpackten DiskSpd-Ordner) in den Unterordner „tools\diskspd“ kopieren oder den Pfad unter „Einstellungen → Programme“ angeben.\n\nOhne Freigabe-Messung fortfahren?" & @LF
    $s &= "ui.err.nothingleft=Es bleibt keine ausführbare Messung übrig." & @LF
    $s &= "ui.err.nosteps=Die Messung konnte nicht gestartet werden (keine Messschritte)." & @LF
    $s &= "ui.status.best=Bester Wert: %1 – %2" & @LF
    $s &= "log.report.saved=Bericht gespeichert: %1" & @LF
    $s &= "log.report.failed=Bericht konnte nicht gespeichert werden: %1" & @LF
    $s &= "ui.err.nohostcheck=Bitte zuerst ein Ziel (Hostname, IPv4- oder IPv6-Adresse) eintragen." & @LF
    $s &= "ui.check.title=Prüfe %1" & @LF
    $s &= "ui.check.hint=Die Prüfung dauert meist nur wenige Sekunden, bei nicht erreichbaren Geräten oder Freigaben bis zu ca. 30 Sekunden. „Abbrechen“ greift nach dem laufenden Teilschritt." & @LF
    $s &= "ui.check.device=Ziel: %1" & @LF
    $s &= "ui.check.resolve=Namen auflösen …" & @LF
    $s &= "ui.check.noresolve=Name konnte nicht aufgelöst werden (DNS/NetBIOS)." & @LF
    $s &= "ui.check.resolved=Aufgelöst zu %1" & @LF
    $s &= "ui.check.ping=Ping an %1 …" & @LF
    $s &= "ui.check.noping=Ping: keine Antwort (Gerät offline oder ICMP blockiert)" & @LF
    $s &= "ui.check.adapter=Lokalen Netzwerkadapter ermitteln …" & @LF
    $s &= "ui.check.port=iperf3-Port %1 prüfen …" & @LF
    $s &= "ui.check.portok=iperf3-Port %1: erreichbar" & @LF
    $s &= "ui.check.portfail=iperf3-Port %1: nicht erreichbar (optional – iperf3 -s nicht gestartet oder Firewall)" & @LF
    $s &= "ui.check.path=Pfad prüfen: %1 …" & @LF
    $s &= "ui.check.pathok=Pfad erreichbar: %1" & @LF
    $s &= "ui.check.pathfail=Pfad derzeit nicht erreichbar: %1\n        (ggf. ist eine Anmeldung nötig – diese erfolgt beim Messen mit Benutzer/Kennwort)" & @LF
    $s &= "ui.check.done=Fertig." & @LF
    $s &= "log.check.canceled=Prüfung von %1 abgebrochen." & @LF
    $s &= "log.check=Prüfung:" & @LF
    $s &= "ui.check.wintitle=Prüfung" & @LF
    $s &= "ui.check.note=Hinweis: Der iperf3-Server protokolliert die Port-Prüfung ggf. als abgebrochene Verbindung." & @LF
    $s &= "ui.wait=Bitte warten …" & @LF
    $s &= "ui.dlg.sharefolder=Freigabe bzw. Ordner auf dem Ziel auswählen:" & @LF
    $s &= "ui.filter.exe=Programme (*.exe)" & @LF
    $s &= "ui.msg.toolnotfound=%1 wurde nicht gefunden.\n\nGesucht in: konfiguriertem Pfad, %2 (bevorzugt), tools\ (inkl. Unterordner), Programmordner und PATH.\n\nDownload: %3" & @LF
    $s &= "ui.wait.starting=%1 wird gestartet …" & @LF
    $s &= "ui.msg.nooutput=(keine Ausgabe – bei iperf3 fehlt evtl. cygwin1.dll im selben Ordner)" & @LF
    $s &= "ui.msg.toolfound=%1 gefunden:" & @LF
    $s &= "log.server.stopped=iperf3-Server beendet." & @LF
    $s &= "ui.msg.noiperfshort=iperf3.exe wurde nicht gefunden (Einstellungen → Programme)." & @LF
    $s &= "ui.msg.serverfail=iperf3-Server konnte nicht gestartet werden." & @LF
    $s &= "ui.server.stop=iperf3-Server beenden (Port %1)" & @LF
    $s &= "log.server.started=iperf3-Server gestartet (PID %1, Port %2)." & @LF
    $s &= "ui.msg.serverinfo=Der iperf3-Server läuft unsichtbar im Hintergrund auf Port %1. Seine Meldungen erscheinen auf der Seite „Protokoll“; beendet wird er mit derselben Schaltfläche.\n\nAndere Rechner können jetzt gegen diesen PC messen (%2, %3).\n\n%4\nFirewalls anderer Hersteller werden nicht geprüft." & @LF
    $s &= "ui.msg.noresult=Es liegt noch kein Ergebnis vor.\nErst eine Messung durchführen oder eine Messung aus dem Verlauf anzeigen." & @LF
    $s &= "ui.dlg.savehtml=HTML-Bericht speichern" & @LF
    $s &= "ui.filter.html=HTML-Dateien (*.html)" & @LF
    $s &= "ui.dlg.savepng=Grafik speichern" & @LF
    $s &= "ui.filter.png=PNG-Bilder (*.png)" & @LF
    $s &= "log.png.saved=Grafik gespeichert: %1" & @LF
    $s &= "log.png.failed=Die Grafik konnte nicht gespeichert werden: %1" & @LF
    $s &= "ui.dlg.savecsv=CSV exportieren" & @LF
    $s &= "ui.filter.csv=CSV-Dateien (*.csv)" & @LF
    $s &= "log.csv.saved=CSV exportiert: %1" & @LF
    $s &= "log.csv.failed=Die CSV-Datei konnte nicht geschrieben werden: %1" & @LF
    $s &= "ui.status.copied=Zusammenfassung in die Zwischenablage kopiert." & @LF
    $s &= "ui.hist.count=%1 Einzelwerte aus %2 Messung(en)" & @LF
    $s &= "ui.hist.newest=angezeigt werden die neuesten %1" & @LF
    $s &= "ui.msg.selectentry=Bitte zuerst einen Eintrag markieren." & @LF
    $s &= "ui.msg.notinhistory=Die Messung wurde im Verlauf nicht gefunden." & @LF
    $s &= "ui.status.fromhist=Angezeigt: Messung vom %1 (aus dem Verlauf)" & @LF
    $s &= "ui.msg.clearhist=Den gesamten Verlauf unwiderruflich löschen?" & @LF
    $s &= "log.hist.cleared=Verlauf gelöscht." & @LF
    $s &= "ui.msg.clearfail=Der Verlauf konnte nicht gelöscht werden." & @LF
    $s &= "ui.dlg.savelog=Protokoll speichern" & @LF
    $s &= "ui.filter.txt=Textdateien (*.txt)" & @LF
    $s &= "ui.file.log=Protokoll" & @LF
    $s &= "ui.msg.writefail=Datei konnte nicht geschrieben werden." & @LF
    $s &= "ui.cmd.title=Befehlszeile" & @LF
    $s &= "ui.cmd.help=CCNetSpeedCheck.exe [Optionen]\n\n/host=<Name|IP>       Ziel (Hostname, IPv4 oder IPv6)\n/share=<Pfad>         Freigabe auf dem Ziel (z. B. daten\test) oder lokaler Pfad\n/user=<Benutzer>      Benutzer für die Freigabe\n/pass=<Kennwort>      Kennwort (Achtung: in der Prozessliste sichtbar)\n/port=<n>             iperf3-Port (Standard 5201)\n/profile=<quick|standard|thorough|custom>\n/expected=<Mbit/s>    Erwartete Verbindung (0 = automatisch)\n/ip=<auto|4|6|both>   Adresse bei Hostnamen\n/lang=<auto|de|en|fr|es|it|pl|nl>  Sprache der Oberfläche\n/ping /noping  /iperf /noiperf  /disk /nodisk  /tcp /udp\n/run                  Messung sofort starten\n/report=<Datei.html>  HTML-Bericht nach der Messung speichern\n/csv=<Datei.csv>      Ergebnisse an CSV-Datei anhängen\n/exit                 Nach der Messung beenden (nur mit /run)\n\nExitcodes: 0 = OK, 1 = mindestens eine Messung fehlgeschlagen, 2 = abgebrochen, 3 = ungültige Eingabe" & @LF
    $s &= "ui.msg.restart=Die neue Sprache wird nach einem Neustart des Programms verwendet.\n\nJetzt neu starten?" & @LF
    $s &= "log.hist.saved=Ergebnisse im Verlauf gespeichert: %1" & @LF
    $s &= "log.hist.failed=Verlauf konnte nicht geschrieben werden: %1" & @LF
    $s &= "log.cfg.failed=Einstellungen konnten nicht vollständig gespeichert werden: %1" & @LF
    $s &= "ui.lbl.addr=Adresse:" & @LF
    $s &= "ui.items.addr=Automatisch (Windows wählt)|nur IPv4|nur IPv6|IPv4 und IPv6 nacheinander" & @LF
    $s &= "ui.tip.addr=Nur bei Hostnamen: welche Adresse des Ziels verwendet wird.\nAutomatisch = wie Windows es auch beim Kopieren tut.\nBei fester Wahl wird über die IP-Adresse gemessen (Freigabe dann per NTLM-Anmeldung).\n„IPv4 und IPv6 nacheinander“ misst alles zweimal und stellt beide Ergebnisse nebeneinander." & @LF
    $s &= "ui.cue.pass=nicht gespeichert" & @LF
    $s &= "ui.err.othershare=Der Pfad %1 liegt auf einem anderen Server als das Ziel %2.\nBitte nur die Freigabe eintragen (z. B. daten\test) – sie wird automatisch auf das Ziel bezogen." & @LF
    $s &= "ui.err.nofamily=Für %1 wurde keine %2-Adresse gefunden.\nBitte unter „Adresse“ eine andere Auswahl treffen." & @LF
    $s &= "ui.check.nofamily=Keine %1-Adresse gefunden" & @LF
    $s &= "log.family.missing=Für %1 gibt es keine %2-Adresse." & @LF
    $s &= "log.family.single=%1 hat nur eine %2-Adresse – es wird nur diese gemessen." & @LF
    $s &= "ui.fw.blocked=Die Windows-Firewall ist aktiv (Profil: %1) und keine Regel erlaubt eingehende Verbindungen zu iperf3 auf Port %2. Andere Rechner könnten diesen PC dann nicht erreichen.\n\nJetzt Firewall-Regeln für iperf3 anlegen (TCP und UDP, Port %2, nur für iperf3.exe)?\nDafür sind Administratorrechte erforderlich." & @LF
    $s &= "ui.fw.created=Firewall-Regeln für iperf3 (Port %1) angelegt." & @LF
    $s &= "ui.fw.failed=Die Firewall-Regeln konnten nicht angelegt werden (abgebrochen oder keine Administratorrechte). Der Server wird trotzdem gestartet." & @LF
    $s &= "fw.profile.1=Domäne" & @LF
    $s &= "fw.profile.2=Privat" & @LF
    $s &= "fw.profile.4=Öffentlich" & @LF
    $s &= "fw.state.0=Windows-Firewall: eingehende Verbindungen zu iperf3 sind erlaubt." & @LF
    $s &= "fw.state.1=Windows-Firewall: für das aktive Netzwerkprofil ausgeschaltet." & @LF
    $s &= "fw.state.2=Windows-Firewall: eingehende Verbindungen zu iperf3 werden blockiert – andere Rechner erreichen den Server vermutlich nicht." & @LF
    $s &= "fw.state.3=Windows-Firewall: Status konnte nicht ermittelt werden." & @LF
    Return $s
EndFunc   ;==>_LangData_de

Func _LangData_en()
    Local $s = ""
    $s &= "@Code=en" & @LF
    $s &= "@Name=English" & @LF
    $s &= "@LangIds=09" & @LF
    $s &= "@Decimal=." & @LF
    $s &= "@Thousands=," & @LF
    $s &= "@DateFormat=yyyy-MM-dd" & @LF
    $s &= "rate.0=–" & @LF
    $s &= "rate.1=Poor" & @LF
    $s &= "rate.2=Fair" & @LF
    $s &= "rate.3=Good" & @LF
    $s &= "rate.4=Excellent" & @LF
    $s &= "expsrc.manual=preset" & @LF
    $s &= "expsrc.adapter=local adapter" & @LF
    $s &= "expsrc.estimated=estimated" & @LF
    $s &= "expsrc.unknown=unknown" & @LF
    $s &= "ref.name.10=Ethernet" & @LF
    $s &= "ref.name.100=Fast Ethernet" & @LF
    $s &= "ref.name.1000=Gigabit Ethernet" & @LF
    $s &= "ref.name.2500=2.5 Gigabit Ethernet" & @LF
    $s &= "ref.name.5000=5 Gigabit Ethernet" & @LF
    $s &= "ref.name.7500=7.5 Gbit/s level" & @LF
    $s &= "ref.name.10000=10 Gigabit Ethernet" & @LF
    $s &= "ref.name.40000=40 Gigabit Ethernet" & @LF
    $s &= "ref.std.intermediate=intermediate level" & @LF
    $s &= "class.below=below %1 – %2 % of %1" & @LF
    $s &= "class.top=%1 reached" & @LF
    $s &= "class.reached=%1 reached – %2 % of %3" & @LF
    $s &= "note.bottleneck=The results match %1 almost exactly – a %1 segment (switch, uplink, remote device) is probably the limit. If intended, set ""Expected link"" to %1." & @LF
    $s &= "note.iperf.noserver=No iperf3 server reachable at %1:%2 – network throughput not measured (optional – start ""iperf3 -s"" on the device)." & @LF
    $s &= "note.iperf.notool=iperf3.exe was not found – network throughput not measured (optional, see Settings → Programs)." & @LF
    $s &= "note.failed=%1 measurement(s) failed – see details or the log." & @LF
    $s &= "note.adapterslow=The local network adapter is only connected at %1 – the expected %2 cannot be reached this way." & @LF
    $s &= "note.below=Far below expectation – check cable, switch port, duplex/negotiation, Wi-Fi quality and load on the remote device." & @LF
    $s &= "note.above=The result exceeds the expected link – the expectation is probably set too low." & @LF
    $s &= "note.asymmetry=Upload and download differ by more than 30 % – possible causes: duplex mismatch, driver/offloading, Wi-Fi or load on one side." & @LF
    $s &= "note.retransmits=%1: %2 TCP retransmits – indicates packet loss or congestion." & @LF
    $s &= "note.udploss=%1: %2 % UDP packet loss – target rate too high or link congested." & @LF
    $s &= "note.pingloss=Ping packet loss: %1 %." & @LF
    $s &= "note.diskslow=The share is much slower than the network – the bottleneck is probably the storage system, SMB signing/encryption or the virus scanner." & @LF
    $s &= "log.warn=WARNING:" & @LF
    $s &= "log.error=ERROR:" & @LF
    $s &= "log.truncated=[log truncated]" & @LF
    $s &= "profile.quick=Quick" & @LF
    $s &= "profile.standard=Standard" & @LF
    $s &= "profile.thorough=Thorough" & @LF
    $s &= "profile.custom=Custom (settings)" & @LF
    $s &= "cache.0=No cache + write-through (-Sh)" & @LF
    $s &= "cache.1=No software cache (-Su)" & @LF
    $s &= "cache.2=With Windows cache (default)" & @LF
    $s &= "disk.name.0=Sequential write" & @LF
    $s &= "disk.name.1=Sequential read" & @LF
    $s &= "disk.name.2=Random write" & @LF
    $s &= "disk.name.3=Random read" & @LF
    $s &= "disk.short.0=Seq. write" & @LF
    $s &= "disk.short.1=Seq. read" & @LF
    $s &= "disk.short.2=Random write" & @LF
    $s &= "disk.short.3=Random read" & @LF
    $s &= "disk.err.nodata=DiskSpd did not transfer any data." & @LF
    $s &= "disk.err.nooutput=No usable DiskSpd output: %1" & @LF
    $s &= "disk.err.access=Access denied – check write permission on the target folder. Original: %1" & @LF
    $s &= "disk.err.space=Not enough free space for the test file. Original: %1" & @LF
    $s &= "disk.err.network=Network path not (or no longer) reachable. Original: %1" & @LF
    $s &= "disk.err.noresult=DiskSpd returned no result." & @LF
    $s &= "iperf.err.nooutput=No usable iperf3 output received." & @LF
    $s &= "iperf.err.nothroughput=The iperf3 output contains no throughput value." & @LF
    $s &= "iperf.err.refused=Device %1 is reachable, but no iperf3 server is listening on port %2 (start 'iperf3 -s' there). Original: %3" & @LF
    $s &= "iperf.err.noconnect=No connection to iperf3 server %1:%2 – is 'iperf3 -s' running there? Check firewall/port. Original: %3" & @LF
    $s &= "iperf.err.resolve=The name '%1' could not be resolved. Original: %2" & @LF
    $s &= "iperf.err.busy=The iperf3 server is busy with another test – wait a moment and measure again." & @LF
    $s &= "iperf.err.option=This iperf3 version does not know an option (e.g. --connect-timeout requires 3.8). Disable the option in the settings or update iperf3. Original: %1" & @LF
    $s &= "iperf.err.noresult=iperf3 returned no result." & @LF
    $s &= "step.netinfo=Resolving target and detecting the local network adapter" & @LF
    $s &= "step.ping=Ping / latency (%1 packets)" & @LF
    $s &= "step.iperf.up=iperf3 upload (this PC → device)" & @LF
    $s &= "step.iperf.down=iperf3 download (device → this PC)" & @LF
    $s &= "step.map=Preparing share / drive" & @LF
    $s &= "step.diskspd=DiskSpd: %1 (%2)" & @LF
    $s &= "step.cleanup=Removing test file" & @LF
    $s &= "step.unmap=Disconnecting drive" & @LF
    $s &= "status.done=Measurement finished." & @LF
    $s &= "status.canceled=Measurement canceled." & @LF
    $s &= "status.creating=creating test file" & @LF
    $s &= "status.ping=Ping %1 / %2" & @LF
    $s &= "runstatus.running=running" & @LF
    $s &= "runstatus.done=finished" & @LF
    $s &= "runstatus.canceled=canceled" & @LF
    $s &= "runstatus.history=from history" & @LF
    $s &= "log.disk.notests=No DiskSpd test selected (Settings → DiskSpd → Tests)." & @LF
    $s &= "log.run.start=Measurement started: %1 – target: %2 – profile: %3" & @LF
    $s &= "log.cancel=Canceling measurement …" & @LF
    $s &= "log.proc.killed=Running process was terminated." & @LF
    $s &= "log.duration=Duration: %1" & @LF
    $s &= "log.hint=Note:" & @LF
    $s &= "log.command=Command:" & @LF
    $s &= "log.proc.startfail=Process could not be started: %1" & @LF
    $s &= "log.timeout=Timeout after %1 s – terminating process." & @LF
    $s &= "log.stdout=Output (stdout)" & @LF
    $s &= "log.stderr=Error output (stderr)" & @LF
    $s &= "log.exitcode=Exit code: %1" & @LF
    $s &= "log.localtest=No network target – local test." & @LF
    $s &= "log.resolvefail=The name '%1' could not be resolved to an IPv4 address." & @LF
    $s &= "log.resolved=Resolved: %1 → %2" & @LF
    $s &= "log.adapter=Local adapter: %1 – link %2" & @LF
    $s &= "log.adapter.unknown=Link speed of the local adapter unknown (code %1)" & @LF
    $s &= "log.ping=Ping: avg %1, %2" & @LF
    $s &= "log.result=Result: %1" & @LF
    $s &= "log.mapped=Share %1 temporarily mapped as %2." & @LF
    $s &= "log.connected=Connected to %1 as user %2." & @LF
    $s &= "log.freespace=Free space on target: %1 GB" & @LF
    $s &= "log.testfile=Test file: %1 (%2 MB)" & @LF
    $s &= "log.testfile.kept=Test file kept: %1" & @LF
    $s &= "log.testfile.deleted=Test file deleted: %1" & @LF
    $s &= "log.testfile.delfail=Test file could not be deleted: %1" & @LF
    $s &= "log.unmapped=Drive %1 disconnected." & @LF
    $s &= "log.unmapfail=Drive %1 could not be disconnected." & @LF
    $s &= "log.disconnected=Connection to %1 closed." & @LF
    $s &= "skip.notool=iperf3.exe was not found (Settings → Programs) – network throughput not measured." & @LF
    $s &= "skip.noserver=No iperf3 server reachable at %1:%2 – network throughput not measured." & @LF
    $s &= "err.iperf.start=iperf3 could not be started." & @LF
    $s &= "err.iperf.timeout=Timeout – iperf3 was terminated." & @LF
    $s &= "err.skipped=Skipped: %1" & @LF
    $s &= "err.diskspd.notfound=diskspd.exe was not found (Settings → Programs)." & @LF
    $s &= "err.diskspd.start=DiskSpd could not be started." & @LF
    $s &= "err.diskspd.timeout=Timeout – DiskSpd was terminated." & @LF
    $s &= "err.ping.noreply=No reply – device offline or ICMP (ping) blocked by a firewall." & @LF
    $s &= "err.disk.nopath=No path for the share / drive specified." & @LF
    $s &= "err.disk.map=Share %1 could not be connected: %2" & @LF
    $s &= "err.disk.login=Logon to %1 failed: %2" & @LF
    $s &= "err.disk.nodir=The target folder '%1' is not reachable or does not exist." & @LF
    $s &= "err.disk.space=Not enough free space on the target (%1 MB free, %2 MB required). Choose a smaller test file." & @LF
    $s &= "err.disk.nowrite=No write permission in target folder '%1'." & @LF
    $s &= "err.disk.create=Test file could not be created (%1)" & @LF
    $s &= "map.err.2=Access denied." & @LF
    $s &= "map.err.3=Drive letter already in use." & @LF
    $s &= "map.err.4=Invalid drive letter." & @LF
    $s &= "map.err.5=Share not found or invalid." & @LF
    $s &= "map.err.6=Wrong password." & @LF
    $s &= "map.err.1219=A connection to this server with different credentials already exists (error 1219). Measure without user/password or disconnect the existing connection (net use)." & @LF
    $s &= "map.err.53=Network path not found (error 53)." & @LF
    $s &= "map.err.67=Network name not found (error 67)." & @LF
    $s &= "map.err.1326=Logon failed – wrong user name or password (error 1326)." & @LF
    $s &= "map.err.86=Wrong password (error 86)." & @LF
    $s &= "map.err.ext5=Access denied (error 5)." & @LF
    $s &= "map.err.win=Windows error %1: %2" & @LF
    $s &= "map.err.unknown=Unknown error (%1)." & @LF
    $s &= "res.ping.name=Ping / latency" & @LF
    $s &= "res.ping.short=Ping" & @LF
    $s &= "res.net.up=Network upload (this PC → device)" & @LF
    $s &= "res.net.up.short=Upload" & @LF
    $s &= "res.net.down=Network download (device → this PC)" & @LF
    $s &= "res.net.down.short=Download" & @LF
    $s &= "res.disk.name=Share: %1 (%2 blocks)" & @LF
    $s &= "res.drive.name=Drive: %1 (%2 blocks)" & @LF
    $s &= "extra.ping=min %1 / max %2 · loss %3 %" & @LF
    $s &= "extra.udp=Jitter %1 · loss %2 %" & @LF
    $s &= "extra.streams=%1 stream(s) · %2 s" & @LF
    $s &= "extra.disk=%1 IOPS · avg latency %2" & @LF
    $s &= "csv.header=RunID;Time;Computer;Target;IP;Share;Kind;Test;ShortName;Mbit_s;MB_s;IOPS;Latency_ms;P1;P2;P3;P4;Extra;Rating;Percent;Link_Mbit;Adapter;Expected_Mbit;Expected_Source;Profile;Status;Error;Command" & @LF
    $s &= "chart.nodata.title=No measurement yet" & @LF
    $s &= "chart.nodata.text=Enter a target, choose the scope and click ""Start measurement"". The results are compared with 10 Mbit/s, 100 Mbit/s, 1 Gbit/s, 10 Gbit/s, 40 Gbit/s and the multi-gig levels." & @LF
    $s &= "chart.target=Target: %1" & @LF
    $s &= "chart.localtest=Local drive test" & @LF
    $s &= "chart.profile=Profile: %1" & @LF
    $s &= "chart.adapter=Local adapter: %1" & @LF
    $s &= "chart.adapter.unknown=Local adapter: %1 (speed unknown)" & @LF
    $s &= "chart.expected=Expected: %1 (%2, net ≈ %3)" & @LF
    $s &= "log.expected.changed=Expected link changed: %1 – rating recalculated." & @LF
    $s &= "chart.share=Share: %1" & @LF
    $s &= "chart.best=Best throughput" & @LF
    $s &= "chart.novalue=no throughput value yet" & @LF
    $s &= "chart.rating=Rating" & @LF
    $s &= "chart.nodata=No data" & @LF
    $s &= "chart.pctexp=%1 % of expectation" & @LF
    $s &= "chart.level=Level: %1" & @LF
    $s &= "chart.upload=Upload %1" & @LF
    $s &= "chart.download=Download %1" & @LF
    $s &= "chart.ping=Ping avg %1" & @LF
    $s &= "chart.pingerr=Ping: %1" & @LF
    $s &= "chart.morenotes=… more notes in the report" & @LF
    $s &= "chart.nonotes=No issues detected." & @LF
    $s &= "chart.compare=Comparison with common network speeds" & @LF
    $s &= "chart.logscale=log. scale" & @LF
    $s &= "chart.novalues=No throughput values yet." & @LF
    $s &= "chart.skip.1=not measured – no iperf3 server reachable" & @LF
    $s &= "chart.skip.2=not measured – iperf3.exe not found" & @LF
    $s &= "chart.error=Error: %1" & @LF
    $s &= "chart.legend.random=Random access" & @LF
    $s &= "chart.legend.expected=Expected" & @LF
    $s &= "rep.title=Connection test" & @LF
    $s &= "rep.time=Time" & @LF
    $s &= "rep.computer=Computer" & @LF
    $s &= "rep.target=Target" & @LF
    $s &= "rep.share=Share" & @LF
    $s &= "rep.sharedrive=Share / drive" & @LF
    $s &= "rep.adapter=Adapter" & @LF
    $s &= "rep.localadapter=Local adapter" & @LF
    $s &= "rep.speedunknown=speed unknown" & @LF
    $s &= "rep.expected=Expected" & @LF
    $s &= "rep.expectedlink=Expected link" & @LF
    $s &= "rep.expectedval=%1 (%2) – net TCP ≈ %3" & @LF
    $s &= "rep.profile=Profile" & @LF
    $s &= "rep.status=Status" & @LF
    $s &= "rep.profilestatus=Profile / status" & @LF
    $s &= "rep.duration=Duration" & @LF
    $s &= "rep.level=Level" & @LF
    $s &= "rep.notmeasured=not measured" & @LF
    $s &= "rep.error=Error" & @LF
    $s &= "rep.avg=avg" & @LF
    $s &= "rep.notes=Notes" & @LF
    $s &= "rep.localdrive=local drive" & @LF
    $s &= "rep.createdwith=created with" & @LF
    $s &= "rep.facts=Key facts" & @LF
    $s &= "rep.chart=Chart" & @LF
    $s &= "rep.results=Results" & @LF
    $s &= "rep.col.test=Test" & @LF
    $s &= "rep.col.throughput=Throughput" & @LF
    $s &= "rep.col.share=Share of expectation" & @LF
    $s &= "rep.col.rating=Rating" & @LF
    $s &= "rep.col.details=Details" & @LF
    $s &= "rep.norating=not rated" & @LF
    $s &= "rep.col.standard=Standard" & @LF
    $s &= "rep.col.nominal=Nominal" & @LF
    $s &= "rep.col.net=net TCP (≈ %1 %)" & @LF
    $s &= "rep.col.best=Best result" & @LF
    $s &= "rep.reached=reached (%1 %)" & @LF
    $s &= "rep.exceeded=clearly exceeded" & @LF
    $s &= "rep.nethint=Net values account for Ethernet, IP and TCP overhead (MTU 1500). The comparison uses the best throughput of this measurement." & @LF
    $s &= "rep.params=Test parameters" & @LF
    $s &= "rep.param.iperf=Duration %1 s, omitted ramp-up %2 s, %3 parallel stream(s), protocol %4, port %5" & @LF
    $s &= "rep.param.disk1=Test file %1 MB, duration %2 s + %3 s warm-up" & @LF
    $s &= "rep.param.disk2=sequential %1 KB × queue %2 × %3 thread(s), random %4 KB × queue %5 × %6 thread(s)" & @LF
    $s &= "rep.version=%1 version" & @LF
    $s &= "rep.commands=Commands used" & @LF
    $s &= "rep.paramhint=Note: the parameters refer to the current settings. For measurements loaded from history they may differ – the command lines are authoritative." & @LF
    $s &= "rep.tools=Measurement tools" & @LF
    $s &= "log.app.start=%1 started. Data folder: %2" & @LF
    $s &= "log.portable=portable" & @LF
    $s &= "log.language=Language: %1" & @LF
    $s &= "ui.status.cancelreq=Cancel requested …" & @LF
    $s &= "ui.msg.saved=Settings saved:" & @LF
    $s &= "ui.msg.reset=Reset all settings to their defaults?\n(Entries on the “Measurement” page, program paths and language are kept.)" & @LF
    $s &= "ui.msg.nohistory=There is no history yet." & @LF
    $s &= "ui.msg.nologfile=No log file exists yet.\nEnable the option “Also write log to file”." & @LF
    $s &= "ui.docfile=docs\Manual.md" & @LF
    $s &= "log.server.ended=iperf3 server has ended." & @LF
    $s &= "ui.msg.exitrunning=A measurement is still running. Cancel it and exit?" & @LF
    $s &= "ui.notfound=not found" & @LF
    $s &= "ui.wintitle=check connection speed" & @LF
    $s &= "ui.subtitle=Measure and compare network and share speed" & @LF
    $s &= "ui.server.start=Start this PC as iperf3 server" & @LF
    $s &= "ui.server.tip=Starts 'iperf3 -s' in a console window so that other computers (e.g. with CCNetSpeedCheck) can measure against this PC.\nClick again to stop the server." & @LF
    $s &= "ui.tab.measure=Measurement" & @LF
    $s &= "ui.tab.settings=Settings" & @LF
    $s &= "ui.tab.history=History" & @LF
    $s &= "ui.tab.log=Log" & @LF
    $s &= "ui.tab.info=About" & @LF
    $s &= "ui.grp.target=Target" & @LF
    $s &= "ui.lbl.host=Target (host name, IPv4 or IPv6 address):" & @LF
    $s &= "ui.tip.host=Device to be measured – e.g. NAS or server. Ping, iperf3 and the share test all refer to this target.\nIPv6 addresses also with zone index (fe80::1%12) or in square brackets." & @LF
    $s &= "ui.btn.check=Check" & @LF
    $s &= "ui.tip.check=Quick check of name resolution, ping, local adapter, iperf3 port and share" & @LF
    $s &= "ui.chk.iperf=Network throughput (iperf3, optional)" & @LF
    $s &= "ui.tip.iperf=Measures pure network throughput (upload and download) with iperf3.\nOptional: an iperf3 server must run on the device ('iperf3 -s').\nIf none is reachable, only a note is shown – the other measurements run normally." & @LF
    $s &= "ui.lbl.port=Port:" & @LF
    $s &= "ui.tip.port=TCP/UDP port of the iperf3 server (default 5201)" & @LF
    $s &= "ui.chk.disk=Measure share on the target (DiskSpd)" & @LF
    $s &= "ui.tip.disk=Measures read and write speed on a share of the target (\\<target>\<share>) – or on a local drive (D:\Test)." & @LF
    $s &= "ui.cue.share=share\folder, e.g. data\test  (local: D:\Test)" & @LF
    $s &= "ui.tip.share=Share and optional subfolder on the target, e.g. data\speedtest – measured is \\<target>\data\speedtest.\nA pasted path \\<target>\… is split automatically. A local path like D:\Test measures a drive of this PC.\nWrite permission is required; the test file is deleted after the measurement (configurable)." & @LF
    $s &= "ui.tip.browse=Choose folder" & @LF
    $s &= "ui.lbl.user=User:" & @LF
    $s &= "ui.cue.optional=optional" & @LF
    $s &= "ui.tip.user=Optional: user for the share (e.g. NAS\admin or DOMAIN\user).\nEmpty = current Windows logon." & @LF
    $s &= "ui.lbl.pass=Password:" & @LF
    $s &= "ui.tip.pass=Password for the given user. It is not saved." & @LF
    $s &= "ui.grp.scope=Scope" & @LF
    $s &= "ui.lbl.ping=Ping / latency:" & @LF
    $s &= "ui.items.yesno=Yes|No" & @LF
    $s &= "ui.tip.ping=Sends several pings and determines avg/min/max and packet loss." & @LF
    $s &= "ui.lbl.profile=Profile:" & @LF
    $s &= "ui.tip.profile=Quick / Standard / Thorough set duration, test file size and ping count.\nCustom uses the values from the “Settings” page." & @LF
    $s &= "ui.lbl.expected=Expected link:" & @LF
    $s &= "ui.hint.expected=Can be changed at any time – also during or after the measurement; the rating is recalculated immediately." & @LF
    $s &= "ui.exp.auto=Automatic (local adapter)" & @LF
    $s &= "ui.tip.expected=Reference for the rating (default: 1 Gbit/s).\nAutomatic = link speed of the network adapter used to reach the target.\nCan be changed at any time – also during or after a measurement; the rating is recalculated immediately." & @LF
    $s &= "ui.grp.run=Run" & @LF
    $s &= "ui.btn.start=Start measurement" & @LF
    $s &= "ui.tip.start=Runs all selected measurements one after another." & @LF
    $s &= "ui.btn.cancel=Cancel" & @LF
    $s &= "ui.status.preparing=Preparing measurement …" & @LF
    $s &= "ui.status.ready=Ready." & @LF
    $s &= "ui.grp.export=Export result" & @LF
    $s &= "ui.btn.html=HTML report …" & @LF
    $s &= "ui.tip.html=Report with chart, result table, notes and test parameters (single file)" & @LF
    $s &= "ui.btn.png=Chart as PNG …" & @LF
    $s &= "ui.btn.copy=Copy text" & @LF
    $s &= "ui.tip.copy=Copy a text summary to the clipboard (e.g. for tickets or e-mails)" & @LF
    $s &= "ui.btn.csv=Export CSV …" & @LF
    $s &= "ui.grp.programs=Programs" & @LF
    $s &= "ui.cue.iperfpath=empty = search automatically (tools\iperf3\, tools\, program folder, PATH)" & @LF
    $s &= "ui.tip.iperfpath=Path to iperf3.exe (absolute or relative to the program folder, %VARIABLES% allowed).\nWindows builds usually need cygwin1.dll in the same folder." & @LF
    $s &= "ui.tip.choose=Choose %1" & @LF
    $s &= "ui.btn.version=Check version" & @LF
    $s &= "ui.tip.iperfversion=Finds iperf3.exe and runs it with --version" & @LF
    $s &= "ui.btn.download=Download page" & @LF
    $s &= "ui.cue.diskpath=empty = search automatically (tools\diskspd\, tools\diskspd\amd64\, tools\, program folder, PATH)" & @LF
    $s &= "ui.tip.diskpath=Path to diskspd.exe (matching the Windows architecture: amd64, x86 or ARM64)." & @LF
    $s &= "ui.tip.diskversion=Finds diskspd.exe and shows its version" & @LF
    $s &= "ui.grp.iperf=iperf3 – network throughput" & @LF
    $s &= "ui.lbl.iperfdur=Duration per direction (s):" & @LF
    $s &= "ui.tip.iperfdur=Applies to the “Custom” profile (-t)." & @LF
    $s &= "ui.lbl.omit=Omit ramp-up (s):" & @LF
    $s &= "ui.tip.omit=The first seconds (TCP slow start) are not counted (-O). “Custom” profile." & @LF
    $s &= "ui.lbl.streams=Parallel streams:" & @LF
    $s &= "ui.tip.streams=Number of parallel connections (-P). From 1 Gbit/s, 2–8 streams are more realistic than one." & @LF
    $s &= "ui.lbl.directions=Directions:" & @LF
    $s &= "ui.tip.up=This PC sends, the device receives." & @LF
    $s &= "ui.tip.down=The device sends, this PC receives (-R)." & @LF
    $s &= "ui.lbl.protocol=Protocol:" & @LF
    $s &= "ui.tip.protocol=TCP: real throughput with flow control.\nUDP: fixed send rate, yields jitter and packet loss." & @LF
    $s &= "ui.lbl.udp=UDP Mbit/s:" & @LF
    $s &= "ui.tip.udp=Total UDP target rate in Mbit/s (split across the streams)." & @LF
    $s &= "ui.lbl.window=TCP window size (-w):" & @LF
    $s &= "ui.tip.window=Empty = operating system default. Examples: 256K, 1M, 4M" & @LF
    $s &= "ui.lbl.ctimeout=Connect timeout (ms, 0 = off):" & @LF
    $s &= "ui.tip.ctimeout=--connect-timeout (iperf3 3.8 or newer). Set to 0 for older versions." & @LF
    $s &= "ui.lbl.extra=Additional parameters:" & @LF
    $s &= "ui.tip.iperfextra=Passed unchanged to iperf3 (e.g. -Z, --dont-fragment, -l 64K)." & @LF
    $s &= "ui.hint.server=Counter-measurements: the button “Start this PC as iperf3 server” in the header turns this PC into the remote end for other computers." & @LF
    $s &= "ui.grp.diskspd=DiskSpd – share / drive" & @LF
    $s &= "ui.lbl.filesize=Test file size (MB):" & @LF
    $s &= "ui.tip.filesize=“Custom” profile. For shares choose much larger than the server's RAM, otherwise its cache is measured." & @LF
    $s &= "ui.lbl.diskdur=Duration per test (s):" & @LF
    $s &= "ui.tip.diskdur=“Custom” profile (-d)." & @LF
    $s &= "ui.lbl.warmup=Warm-up (s):" & @LF
    $s &= "ui.tip.warmup=Runs before the measurement and is not counted (-W). “Custom” profile." & @LF
    $s &= "ui.lbl.cache=Cache:" & @LF
    $s &= "ui.tip.cache=-Sh: neither Windows cache nor write cache (realistic, default).\n-Su: only Windows cache off.\nDefault: with cache (often shows unrealistically high values)." & @LF
    $s &= "ui.lbl.block=Block (KB)" & @LF
    $s &= "ui.lbl.queue=Queue depth" & @LF
    $s &= "ui.lbl.seq=Sequential:" & @LF
    $s &= "ui.tip.seqblock=Block size for sequential tests (default 1024 KB = 1 MiB)" & @LF
    $s &= "ui.tip.queue=Outstanding I/Os per thread (-o)" & @LF
    $s &= "ui.lbl.rnd=Random:" & @LF
    $s &= "ui.tip.rndblock=Block size for random access (default 4 KB)" & @LF
    $s &= "ui.lbl.tests=Tests:" & @LF
    $s &= "ui.chk.seqw=Seq. write" & @LF
    $s &= "ui.tip.seqw=Sequential write – copying/backing up large files" & @LF
    $s &= "ui.chk.seqr=Seq. read" & @LF
    $s &= "ui.tip.seqr=Sequential read – opening/restoring large files" & @LF
    $s &= "ui.chk.rndw=Random write" & @LF
    $s &= "ui.tip.rndw=Random small writes – databases, many small files" & @LF
    $s &= "ui.chk.rndr=Random read" & @LF
    $s &= "ui.tip.rndr=Random small reads" & @LF
    $s &= "ui.chk.random=Write random data (-Z, against compression/deduplication)" & @LF
    $s &= "ui.tip.random=Prevents inflated results on storage with compression or deduplication." & @LF
    $s &= "ui.chk.delete=Delete test file after the measurement" & @LF
    $s &= "ui.tip.delete=Recommended. Disable to avoid re-creating it for follow-up measurements." & @LF
    $s &= "ui.chk.map=Temporarily map UNC path as a drive for the measurement" & @LF
    $s &= "ui.tip.map=Temporarily maps \\server\share to a free drive letter and disconnects it afterwards. Normally not needed: DiskSpd measures the UNC path directly, and a logon with user/password also works without a drive letter." & @LF
    $s &= "ui.tip.diskextra=Passed unchanged to DiskSpd (e.g. -g500 for throttling, -D for per-interval statistics)." & @LF
    $s &= "ui.grp.general=Ping and general" & @LF
    $s &= "ui.lbl.pingcount=Ping count:" & @LF
    $s &= "ui.tip.custom=“Custom” profile." & @LF
    $s &= "ui.lbl.pingtimeout=Ping timeout (ms):" & @LF
    $s &= "ui.tip.pingtimeout=Wait time per ping" & @LF
    $s &= "ui.chk.autohist=Save results to history automatically" & @LF
    $s &= "ui.tip.autohist=Saves every finished measurement to the history file (CSV)." & @LF
    $s &= "ui.chk.openreport=Open HTML report after saving" & @LF
    $s &= "ui.chk.multigig=Show 2.5/5/7.5 Gbit/s reference lines (multi-gig)" & @LF
    $s &= "ui.tip.multigig=Additional reference levels 2.5 Gbit/s, 5 Gbit/s and 7.5 Gbit/s in chart, level text and report" & @LF
    $s &= "ui.chk.csvcomma=CSV with decimal comma (for German Excel)" & @LF
    $s &= "ui.tip.csvcomma=Off = decimal point (international)" & @LF
    $s &= "ui.lbl.scale=Chart scale up to:" & @LF
    $s &= "ui.items.scale=Automatic|10 Gbit/s|100 Gbit/s (shows 40 Gbit/s)" & @LF
    $s &= "ui.tip.scale=Automatic: up to 10 Gbit/s, up to 100 Gbit/s for higher values or expectation.\n100 Gbit/s: 40 Gbit/s line always visible, lower ranges slightly compressed." & @LF
    $s &= "ui.grp.rating=Rating" & @LF
    $s &= "ui.lbl.rexc=“Excellent” from (% of net expectation):" & @LF
    $s &= "ui.lbl.rgood=“Good” from (%):" & @LF
    $s &= "ui.lbl.rok=“Fair” from (%), below “Poor”:" & @LF
    $s &= "ui.lbl.eff=TCP net efficiency (% of nominal):" & @LF
    $s &= "ui.tip.eff=Share of the nominal rate left as payload after Ethernet/IP/TCP overhead (MTU 1500: approx. 95 %)." & @LF
    $s &= "ui.hint.rating=Example: 1 Gbit/s × 95 % ≈ 950 Mbit/s usable TCP throughput. A result of 810 Mbit/s thus equals 85 % (“Excellent”). Random access (IOPS) is not rated against the link." & @LF
    $s &= "ui.btn.save=Save settings" & @LF
    $s &= "ui.tip.save=Writes all settings to the INI file (also done automatically on exit)." & @LF
    $s &= "ui.btn.revert=Discard changes" & @LF
    $s &= "ui.tip.revert=Reloads the last saved settings" & @LF
    $s &= "ui.btn.defaults=Defaults" & @LF
    $s &= "ui.btn.datadir=Open data folder" & @LF
    $s &= "ui.tip.datadir=Folder with INI file, history and log" & @LF
    $s &= "ui.lbl.language=Language / Sprache:" & @LF
    $s &= "ui.tip.language=Automatic = Windows display language. The change takes effect after restarting the program.\nMore languages: file lang\<code>.lng next to the program." & @LF
    $s &= "ui.lang.auto=Automatic (Windows)" & @LF
    $s &= "ui.hist.columns=Time|Target|Share|Test|Result|MB/s|IOPS|Latency|Rating|Details" & @LF
    $s &= "ui.btn.histshow=Show measurement" & @LF
    $s &= "ui.tip.histshow=Loads all values of the selected measurement into the chart (also by double-click)" & @LF
    $s &= "ui.btn.refresh=Refresh" & @LF
    $s &= "ui.btn.csvopen=Open CSV" & @LF
    $s &= "ui.tip.csvopen=Opens the history file, e.g. in Excel" & @LF
    $s &= "ui.btn.histclear=Clear history …" & @LF
    $s &= "ui.btn.clear=Clear" & @LF
    $s &= "ui.btn.savelog=Save …" & @LF
    $s &= "ui.tip.savelog=Save log as text file" & @LF
    $s &= "ui.btn.openlog=Open log file" & @LF
    $s &= "ui.chk.lograw=Log raw output (JSON/text) of iperf3 and DiskSpd" & @LF
    $s &= "ui.tip.lograw=Helpful for troubleshooting" & @LF
    $s &= "ui.chk.logfile=Also write log to file" & @LF
    $s &= "ui.tip.logfile=File CCNetSpeedCheck.log in the data folder" & @LF
    $s &= "ui.info.version=Version %1" & @LF
    $s &= "ui.info.text=CCNetSpeedCheck checks how fast a device in the network can really be reached:\n\n•  Network throughput with iperf3 – upload and download, TCP or UDP, several parallel streams (optional).\n•  Read and write speed on a share or drive with Microsoft DiskSpd –\n    sequential (large files) and random (IOPS, many small accesses).\n•  Latency and packet loss via ping.\n\nAll throughputs are compared graphically with the common network speeds 10 Mbit/s, 100 Mbit/s, 1 Gbit/s,\noptionally 2.5/5/7.5 Gbit/s, 10 Gbit/s and 40 Gbit/s, and rated against the expected link.\n\nRequirements:\n•  diskspd.exe in “tools\diskspd” and – optionally – iperf3.exe (with cygwin1.dll) in “tools\iperf3”, or a path in the settings.\n•  For iperf3: an iperf3 server runs on the remote device (“iperf3 -s”, port 5201) – NAS, Linux server or a second PC\n    (there the button “Start this PC as iperf3 server” is sufficient).\n\nCommand line (excerpt):  CCNetSpeedCheck.exe /host=nas01 /share=data /profile=quick /run /report=C:\Reports\nas01.html /exit\nAll parameters: CCNetSpeedCheck.exe /? or the manual.\n\nLicense: GNU GPL v3 or later with an additional attribution term (§7 b) – see LICENSE and NOTICE.\niperf3 (BSD license, ESnet/LBNL) and DiskSpd (MIT license, Microsoft) are separate programs and not part of this project." & @LF
    $s &= "ui.btn.web=Project page (GitHub)" & @LF
    $s &= "ui.btn.manual=Open manual" & @LF
    $s &= "ui.btn.license=Show license" & @LF
    $s &= "ui.btn.dl=Download %1" & @LF
    $s &= "ui.info.datadir=Data folder: %1" & @LF
    $s &= "ui.tip.range=Range: %1 – %2" & @LF
    $s &= "ui.pinfo.iperf=iperf3 %1 × %2 s" & @LF
    $s &= "ui.pinfo.disk=DiskSpd %1 × %2 s, %3" & @LF
    $s &= "ui.pinfo.ping=Ping %1×" & @LF
    $s &= "ui.pinfo.none=No measurement selected." & @LF
    $s &= "ui.pinfo.duration=Estimated duration: approx. %1 min" & @LF
    $s &= "ui.pinfo.withfile=(incl. creating the test file)" & @LF
    $s &= "ui.time.elapsed=Elapsed %1" & @LF
    $s &= "ui.time.remaining=approx. %1 remaining" & @LF
    $s &= "ui.err.noselection=Please select at least one measurement (ping, iperf3 or DiskSpd)." & @LF
    $s &= "ui.err.nohost=Please enter the target (host name, IPv4 or IPv6 address)." & @LF
    $s &= "ui.err.noshare=Please enter the share on the target (e.g. data\test) – or a local path like D:\Test." & @LF
    $s &= "ui.err.nodirection=No direction selected for iperf3 (Settings → iperf3 → Directions)." & @LF
    $s &= "ui.log.noiperf=iperf3.exe not found – network throughput is skipped." & @LF
    $s &= "ui.msg.noiperf=iperf3.exe was not found.\n\nPlease copy iperf3 (incl. cygwin1.dll) to the subfolder “tools\iperf3” or enter the path under “Settings → Programs”.\n\nContinue without the network throughput measurement?" & @LF
    $s &= "ui.log.nodiskspd=diskspd.exe not found – share measurement is skipped." & @LF
    $s &= "ui.msg.nodiskspd=diskspd.exe was not found.\n\nPlease copy diskspd.exe (or the extracted DiskSpd folder) to the subfolder “tools\diskspd” or enter the path under “Settings → Programs”.\n\nContinue without the share measurement?" & @LF
    $s &= "ui.err.nothingleft=No executable measurement remains." & @LF
    $s &= "ui.err.nosteps=The measurement could not be started (no steps)." & @LF
    $s &= "ui.status.best=Best value: %1 – %2" & @LF
    $s &= "log.report.saved=Report saved: %1" & @LF
    $s &= "log.report.failed=Report could not be saved: %1" & @LF
    $s &= "ui.err.nohostcheck=Please enter a target (host name, IPv4 or IPv6 address) first." & @LF
    $s &= "ui.check.title=Checking %1" & @LF
    $s &= "ui.check.hint=The check usually takes only a few seconds, for unreachable devices or shares up to about 30 seconds. “Cancel” takes effect after the current step." & @LF
    $s &= "ui.check.device=Target: %1" & @LF
    $s &= "ui.check.resolve=Resolving name …" & @LF
    $s &= "ui.check.noresolve=Name could not be resolved (DNS/NetBIOS)." & @LF
    $s &= "ui.check.resolved=Resolved to %1" & @LF
    $s &= "ui.check.ping=Ping to %1 …" & @LF
    $s &= "ui.check.noping=Ping: no reply (device offline or ICMP blocked)" & @LF
    $s &= "ui.check.adapter=Detecting local network adapter …" & @LF
    $s &= "ui.check.port=Checking iperf3 port %1 …" & @LF
    $s &= "ui.check.portok=iperf3 port %1: reachable" & @LF
    $s &= "ui.check.portfail=iperf3 port %1: not reachable (optional – iperf3 -s not running or firewall)" & @LF
    $s &= "ui.check.path=Checking path: %1 …" & @LF
    $s &= "ui.check.pathok=Path reachable: %1" & @LF
    $s &= "ui.check.pathfail=Path currently not reachable: %1\n        (a logon may be required – it happens during the measurement with user/password)" & @LF
    $s &= "ui.check.done=Done." & @LF
    $s &= "log.check.canceled=Check of %1 canceled." & @LF
    $s &= "log.check=Check:" & @LF
    $s &= "ui.check.wintitle=Check" & @LF
    $s &= "ui.check.note=Note: the iperf3 server may log the port check as an aborted connection." & @LF
    $s &= "ui.wait=Please wait …" & @LF
    $s &= "ui.dlg.sharefolder=Choose the share or folder on the target:" & @LF
    $s &= "ui.filter.exe=Programs (*.exe)" & @LF
    $s &= "ui.msg.toolnotfound=%1 was not found.\n\nSearched: configured path, %2 (preferred), tools\ (incl. subfolders), program folder and PATH.\n\nDownload: %3" & @LF
    $s &= "ui.wait.starting=Starting %1 …" & @LF
    $s &= "ui.msg.nooutput=(no output – for iperf3, cygwin1.dll may be missing in the same folder)" & @LF
    $s &= "ui.msg.toolfound=%1 found:" & @LF
    $s &= "log.server.stopped=iperf3 server stopped." & @LF
    $s &= "ui.msg.noiperfshort=iperf3.exe was not found (Settings → Programs)." & @LF
    $s &= "ui.msg.serverfail=The iperf3 server could not be started." & @LF
    $s &= "ui.server.stop=Stop iperf3 server (port %1)" & @LF
    $s &= "log.server.started=iperf3 server started (PID %1, port %2)." & @LF
    $s &= "ui.msg.serverinfo=The iperf3 server runs invisibly in the background on port %1. Its messages appear on the “Log” page; stop it with the same button.\n\nOther computers can now measure against this PC (%2, %3).\n\n%4\nFirewalls from other vendors are not checked." & @LF
    $s &= "ui.msg.noresult=There is no result yet.\nRun a measurement first or show one from the history." & @LF
    $s &= "ui.dlg.savehtml=Save HTML report" & @LF
    $s &= "ui.filter.html=HTML files (*.html)" & @LF
    $s &= "ui.dlg.savepng=Save chart" & @LF
    $s &= "ui.filter.png=PNG images (*.png)" & @LF
    $s &= "log.png.saved=Chart saved: %1" & @LF
    $s &= "log.png.failed=The chart could not be saved: %1" & @LF
    $s &= "ui.dlg.savecsv=Export CSV" & @LF
    $s &= "ui.filter.csv=CSV files (*.csv)" & @LF
    $s &= "log.csv.saved=CSV exported: %1" & @LF
    $s &= "log.csv.failed=The CSV file could not be written: %1" & @LF
    $s &= "ui.status.copied=Summary copied to the clipboard." & @LF
    $s &= "ui.hist.count=%1 values from %2 measurement(s)" & @LF
    $s &= "ui.hist.newest=showing the newest %1" & @LF
    $s &= "ui.msg.selectentry=Please select an entry first." & @LF
    $s &= "ui.msg.notinhistory=The measurement was not found in the history." & @LF
    $s &= "ui.status.fromhist=Showing: measurement of %1 (from history)" & @LF
    $s &= "ui.msg.clearhist=Permanently delete the entire history?" & @LF
    $s &= "log.hist.cleared=History cleared." & @LF
    $s &= "ui.msg.clearfail=The history could not be deleted." & @LF
    $s &= "ui.dlg.savelog=Save log" & @LF
    $s &= "ui.filter.txt=Text files (*.txt)" & @LF
    $s &= "ui.file.log=Log" & @LF
    $s &= "ui.msg.writefail=File could not be written." & @LF
    $s &= "ui.cmd.title=Command line" & @LF
    $s &= "ui.cmd.help=CCNetSpeedCheck.exe [options]\n\n/host=<name|IP>       Target (host name, IPv4 or IPv6)\n/share=<path>         Share on the target (e.g. data\test) or local path\n/user=<user>          User for the share\n/pass=<password>      Password (caution: visible in the process list)\n/port=<n>             iperf3 port (default 5201)\n/profile=<quick|standard|thorough|custom>\n/expected=<Mbit/s>    Expected link (0 = automatic)\n/ip=<auto|4|6|both>   Address for host names\n/lang=<auto|de|en|fr|es|it|pl|nl>  User interface language\n/ping /noping  /iperf /noiperf  /disk /nodisk  /tcp /udp\n/run                  Start measurement immediately\n/report=<file.html>   Save HTML report after the measurement\n/csv=<file.csv>       Append results to CSV file\n/exit                 Exit after the measurement (only with /run)\n\nExit codes: 0 = OK, 1 = at least one measurement failed, 2 = canceled, 3 = invalid input" & @LF
    $s &= "ui.msg.restart=The new language is used after restarting the program.\n\nRestart now?" & @LF
    $s &= "log.hist.saved=Results saved to history: %1" & @LF
    $s &= "log.hist.failed=History could not be written: %1" & @LF
    $s &= "log.cfg.failed=Settings could not be saved completely: %1" & @LF
    $s &= "ui.lbl.addr=Address:" & @LF
    $s &= "ui.items.addr=Automatic (Windows decides)|IPv4 only|IPv6 only|IPv4 and IPv6 in turn" & @LF
    $s &= "ui.tip.addr=Host names only: which address of the target is used.\nAutomatic = as Windows does when copying.\nWith a fixed choice the measurement uses the IP address (share then via NTLM logon).\n“IPv4 and IPv6 in turn” measures everything twice and shows both results side by side." & @LF
    $s &= "ui.cue.pass=not saved" & @LF
    $s &= "ui.err.othershare=The path %1 is on a different server than the target %2.\nPlease enter only the share (e.g. data\test) – it automatically refers to the target." & @LF
    $s &= "ui.err.nofamily=No %2 address was found for %1.\nPlease choose a different option under “Address”." & @LF
    $s &= "ui.check.nofamily=No %1 address found" & @LF
    $s &= "log.family.missing=There is no %2 address for %1." & @LF
    $s &= "log.family.single=%1 only has an %2 address – only this one is measured." & @LF
    $s &= "ui.fw.blocked=The Windows firewall is active (profile: %1) and no rule allows incoming connections to iperf3 on port %2. Other computers could then not reach this PC.\n\nCreate firewall rules for iperf3 now (TCP and UDP, port %2, only for iperf3.exe)?\nAdministrator rights are required." & @LF
    $s &= "ui.fw.created=Firewall rules for iperf3 (port %1) created." & @LF
    $s &= "ui.fw.failed=The firewall rules could not be created (canceled or no administrator rights). The server is started anyway." & @LF
    $s &= "fw.profile.1=Domain" & @LF
    $s &= "fw.profile.2=Private" & @LF
    $s &= "fw.profile.4=Public" & @LF
    $s &= "fw.state.0=Windows firewall: incoming connections to iperf3 are allowed." & @LF
    $s &= "fw.state.1=Windows firewall: turned off for the active network profile." & @LF
    $s &= "fw.state.2=Windows firewall: incoming connections to iperf3 are blocked – other computers will probably not reach the server." & @LF
    $s &= "fw.state.3=Windows firewall: status could not be determined." & @LF
    Return $s
EndFunc   ;==>_LangData_en

Func _LangData_es()
    Local $s = ""
    $s &= "@Code=es" & @LF
    $s &= "@Name=Español" & @LF
    $s &= "@LangIds=0A" & @LF
    $s &= "@Decimal=," & @LF
    $s &= "@Thousands=." & @LF
    $s &= "@DateFormat=dd/MM/yyyy" & @LF
    $s &= "rate.0=–" & @LF
    $s &= "rate.1=Bajo" & @LF
    $s &= "rate.2=Regular" & @LF
    $s &= "rate.3=Bueno" & @LF
    $s &= "rate.4=Muy bueno" & @LF
    $s &= "expsrc.manual=predefinido" & @LF
    $s &= "expsrc.adapter=adaptador local" & @LF
    $s &= "expsrc.estimated=estimado" & @LF
    $s &= "expsrc.unknown=desconocido" & @LF
    $s &= "ref.name.10=Ethernet" & @LF
    $s &= "ref.name.100=Fast Ethernet" & @LF
    $s &= "ref.name.1000=Gigabit Ethernet" & @LF
    $s &= "ref.name.2500=2,5 Gigabit Ethernet" & @LF
    $s &= "ref.name.5000=5 Gigabit Ethernet" & @LF
    $s &= "ref.name.7500=Nivel de 7,5 Gbit/s" & @LF
    $s &= "ref.name.10000=10 Gigabit Ethernet" & @LF
    $s &= "ref.name.40000=40 Gigabit Ethernet" & @LF
    $s &= "ref.std.intermediate=nivel intermedio" & @LF
    $s &= "class.below=por debajo de %1 – %2 % de %1" & @LF
    $s &= "class.top=%1 alcanzado" & @LF
    $s &= "class.reached=%1 alcanzado – %2 % de %3" & @LF
    $s &= "note.bottleneck=Los resultados corresponden casi exactamente a %1 – probablemente un tramo de %1 (switch, enlace ascendente, dispositivo remoto) es el límite. Si es intencionado, ajuste «Velocidad esperada» a %1." & @LF
    $s &= "note.iperf.noserver=No hay ningún servidor iperf3 accesible en %1:%2 – rendimiento de red no medido (opcional – inicie «iperf3 -s» en el dispositivo)." & @LF
    $s &= "note.iperf.notool=No se encontró iperf3.exe – rendimiento de red no medido (opcional, ver Ajustes → Programas)." & @LF
    $s &= "note.failed=%1 medición(es) fallida(s) – ver detalles o el registro." & @LF
    $s &= "note.adapterslow=El adaptador de red local solo está conectado a %1 – así no se pueden alcanzar los %2 esperados." & @LF
    $s &= "note.below=Muy por debajo de lo esperado – compruebe el cable, el puerto del switch, el dúplex/la negociación, la calidad del Wi-Fi y la carga del dispositivo remoto." & @LF
    $s &= "note.above=El resultado supera el enlace esperado – probablemente la expectativa es demasiado baja." & @LF
    $s &= "note.asymmetry=La subida y la bajada difieren en más de un 30 % – posibles causas: dúplex no coincidente, controlador/offloading, Wi-Fi o carga en un extremo." & @LF
    $s &= "note.retransmits=%1: %2 retransmisiones TCP – indica pérdida de paquetes o congestión." & @LF
    $s &= "note.udploss=%1: %2 % de pérdida de paquetes UDP – velocidad objetivo demasiado alta o enlace saturado." & @LF
    $s &= "note.pingloss=Pérdida de paquetes de ping: %1 %." & @LF
    $s &= "note.diskslow=El recurso compartido es mucho más lento que la red – el cuello de botella probablemente es el almacenamiento, la firma/el cifrado SMB o el antivirus." & @LF
    $s &= "log.warn=ADVERTENCIA:" & @LF
    $s &= "log.error=ERROR:" & @LF
    $s &= "log.truncated=[registro truncado]" & @LF
    $s &= "profile.quick=Rápido" & @LF
    $s &= "profile.standard=Estándar" & @LF
    $s &= "profile.thorough=Exhaustivo" & @LF
    $s &= "profile.custom=Personalizado (ajustes)" & @LF
    $s &= "cache.0=Sin caché + write-through (-Sh)" & @LF
    $s &= "cache.1=Sin caché de software (-Su)" & @LF
    $s &= "cache.2=Con caché de Windows (predeterminado)" & @LF
    $s &= "disk.name.0=Escritura secuencial" & @LF
    $s &= "disk.name.1=Lectura secuencial" & @LF
    $s &= "disk.name.2=Escritura aleatoria" & @LF
    $s &= "disk.name.3=Lectura aleatoria" & @LF
    $s &= "disk.short.0=Escr. sec." & @LF
    $s &= "disk.short.1=Lect. sec." & @LF
    $s &= "disk.short.2=Escr. aleatoria" & @LF
    $s &= "disk.short.3=Lect. aleatoria" & @LF
    $s &= "disk.err.nodata=DiskSpd no transfirió datos." & @LF
    $s &= "disk.err.nooutput=No hay salida utilizable de DiskSpd: %1" & @LF
    $s &= "disk.err.access=Acceso denegado – compruebe el permiso de escritura en la carpeta de destino. Original: %1" & @LF
    $s &= "disk.err.space=No hay espacio libre suficiente para el archivo de prueba. Original: %1" & @LF
    $s &= "disk.err.network=Ruta de red no accesible (o ya no). Original: %1" & @LF
    $s &= "disk.err.noresult=DiskSpd no devolvió ningún resultado." & @LF
    $s &= "iperf.err.nooutput=No se recibió ninguna salida utilizable de iperf3." & @LF
    $s &= "iperf.err.nothroughput=La salida de iperf3 no contiene ningún valor de rendimiento." & @LF
    $s &= "iperf.err.refused=El dispositivo %1 es accesible, pero ningún servidor iperf3 escucha en el puerto %2 (inicie allí 'iperf3 -s'). Original: %3" & @LF
    $s &= "iperf.err.noconnect=Sin conexión con el servidor iperf3 %1:%2 – ¿se está ejecutando allí 'iperf3 -s'? Compruebe cortafuegos/puerto. Original: %3" & @LF
    $s &= "iperf.err.resolve=No se pudo resolver el nombre '%1'. Original: %2" & @LF
    $s &= "iperf.err.busy=El servidor iperf3 está ocupado con otra prueba – espere un momento y vuelva a medir." & @LF
    $s &= "iperf.err.option=Esta versión de iperf3 no conoce una opción (p. ej. --connect-timeout requiere 3.8). Desactive la opción en los ajustes o actualice iperf3. Original: %1" & @LF
    $s &= "iperf.err.noresult=iperf3 no devolvió ningún resultado." & @LF
    $s &= "step.netinfo=Resolviendo el destino y detectando el adaptador de red local" & @LF
    $s &= "step.ping=Ping / latencia (%1 paquetes)" & @LF
    $s &= "step.iperf.up=iperf3 subida (este PC → dispositivo)" & @LF
    $s &= "step.iperf.down=iperf3 bajada (dispositivo → este PC)" & @LF
    $s &= "step.map=Preparando recurso compartido / unidad" & @LF
    $s &= "step.diskspd=DiskSpd: %1 (%2)" & @LF
    $s &= "step.cleanup=Eliminando archivo de prueba" & @LF
    $s &= "step.unmap=Desconectando unidad" & @LF
    $s &= "status.done=Medición finalizada." & @LF
    $s &= "status.canceled=Medición cancelada." & @LF
    $s &= "status.creating=creando archivo de prueba" & @LF
    $s &= "status.ping=Ping %1 / %2" & @LF
    $s &= "runstatus.running=en curso" & @LF
    $s &= "runstatus.done=finalizado" & @LF
    $s &= "runstatus.canceled=cancelado" & @LF
    $s &= "runstatus.history=del historial" & @LF
    $s &= "log.disk.notests=No hay ninguna prueba DiskSpd seleccionada (Ajustes → DiskSpd → Pruebas)." & @LF
    $s &= "log.run.start=Medición iniciada: %1 – destino: %2 – perfil: %3" & @LF
    $s &= "log.cancel=Cancelando medición …" & @LF
    $s &= "log.proc.killed=Se terminó el proceso en curso." & @LF
    $s &= "log.duration=Duración: %1" & @LF
    $s &= "log.hint=Nota:" & @LF
    $s &= "log.command=Comando:" & @LF
    $s &= "log.proc.startfail=No se pudo iniciar el proceso: %1" & @LF
    $s &= "log.timeout=Tiempo agotado tras %1 s – terminando el proceso." & @LF
    $s &= "log.stdout=Salida (stdout)" & @LF
    $s &= "log.stderr=Salida de errores (stderr)" & @LF
    $s &= "log.exitcode=Código de salida: %1" & @LF
    $s &= "log.localtest=Sin destino de red – prueba local." & @LF
    $s &= "log.resolvefail=No se pudo resolver el nombre '%1' a una dirección IPv4." & @LF
    $s &= "log.resolved=Resuelto: %1 → %2" & @LF
    $s &= "log.adapter=Adaptador local: %1 – enlace %2" & @LF
    $s &= "log.adapter.unknown=Velocidad de enlace del adaptador local desconocida (código %1)" & @LF
    $s &= "log.ping=Ping: media %1, %2" & @LF
    $s &= "log.result=Resultado: %1" & @LF
    $s &= "log.mapped=Recurso compartido %1 conectado temporalmente como %2." & @LF
    $s &= "log.connected=Conectado a %1 como usuario %2." & @LF
    $s &= "log.freespace=Espacio libre en el destino: %1 GB" & @LF
    $s &= "log.testfile=Archivo de prueba: %1 (%2 MB)" & @LF
    $s &= "log.testfile.kept=Archivo de prueba conservado: %1" & @LF
    $s &= "log.testfile.deleted=Archivo de prueba eliminado: %1" & @LF
    $s &= "log.testfile.delfail=No se pudo eliminar el archivo de prueba: %1" & @LF
    $s &= "log.unmapped=Unidad %1 desconectada." & @LF
    $s &= "log.unmapfail=No se pudo desconectar la unidad %1." & @LF
    $s &= "log.disconnected=Conexión con %1 cerrada." & @LF
    $s &= "skip.notool=No se encontró iperf3.exe (Ajustes → Programas) – rendimiento de red no medido." & @LF
    $s &= "skip.noserver=No hay ningún servidor iperf3 accesible en %1:%2 – rendimiento de red no medido." & @LF
    $s &= "err.iperf.start=No se pudo iniciar iperf3." & @LF
    $s &= "err.iperf.timeout=Tiempo agotado – se terminó iperf3." & @LF
    $s &= "err.skipped=Omitido: %1" & @LF
    $s &= "err.diskspd.notfound=No se encontró diskspd.exe (Ajustes → Programas)." & @LF
    $s &= "err.diskspd.start=No se pudo iniciar DiskSpd." & @LF
    $s &= "err.diskspd.timeout=Tiempo agotado – se terminó DiskSpd." & @LF
    $s &= "err.ping.noreply=Sin respuesta – dispositivo desconectado o ICMP (ping) bloqueado por un cortafuegos." & @LF
    $s &= "err.disk.nopath=No se indicó ninguna ruta para el recurso compartido / la unidad." & @LF
    $s &= "err.disk.map=No se pudo conectar el recurso compartido %1: %2" & @LF
    $s &= "err.disk.login=Error al iniciar sesión en %1: %2" & @LF
    $s &= "err.disk.nodir=La carpeta de destino '%1' no es accesible o no existe." & @LF
    $s &= "err.disk.space=No hay espacio libre suficiente en el destino (%1 MB libres, %2 MB necesarios). Elija un archivo de prueba más pequeño." & @LF
    $s &= "err.disk.nowrite=Sin permiso de escritura en la carpeta de destino '%1'." & @LF
    $s &= "err.disk.create=No se pudo crear el archivo de prueba (%1)" & @LF
    $s &= "map.err.2=Acceso denegado." & @LF
    $s &= "map.err.3=La letra de unidad ya está en uso." & @LF
    $s &= "map.err.4=Letra de unidad no válida." & @LF
    $s &= "map.err.5=Recurso compartido no encontrado o no válido." & @LF
    $s &= "map.err.6=Contraseña incorrecta." & @LF
    $s &= "map.err.1219=Ya existe una conexión con este servidor con otras credenciales (error 1219). Mida sin usuario/contraseña o desconecte la conexión existente (net use)." & @LF
    $s &= "map.err.53=No se encontró la ruta de red (error 53)." & @LF
    $s &= "map.err.67=No se encontró el nombre de red (error 67)." & @LF
    $s &= "map.err.1326=Error de inicio de sesión – nombre de usuario o contraseña incorrectos (error 1326)." & @LF
    $s &= "map.err.86=Contraseña incorrecta (error 86)." & @LF
    $s &= "map.err.ext5=Acceso denegado (error 5)." & @LF
    $s &= "map.err.win=Error de Windows %1: %2" & @LF
    $s &= "map.err.unknown=Error desconocido (%1)." & @LF
    $s &= "res.ping.name=Ping / latencia" & @LF
    $s &= "res.ping.short=Ping" & @LF
    $s &= "res.net.up=Red subida (este PC → dispositivo)" & @LF
    $s &= "res.net.up.short=Subida" & @LF
    $s &= "res.net.down=Red bajada (dispositivo → este PC)" & @LF
    $s &= "res.net.down.short=Bajada" & @LF
    $s &= "res.disk.name=Recurso compartido: %1 (bloques de %2)" & @LF
    $s &= "res.drive.name=Unidad: %1 (bloques de %2)" & @LF
    $s &= "extra.ping=mín %1 / máx %2 · pérdida %3 %" & @LF
    $s &= "extra.udp=Jitter %1 · pérdida %2 %" & @LF
    $s &= "extra.streams=%1 flujo(s) · %2 s" & @LF
    $s &= "extra.disk=%1 IOPS · latencia media %2" & @LF
    $s &= "csv.header=RunID;Time;Computer;Target;IP;Share;Kind;Test;ShortName;Mbit_s;MB_s;IOPS;Latency_ms;P1;P2;P3;P4;Extra;Rating;Percent;Link_Mbit;Adapter;Expected_Mbit;Expected_Source;Profile;Status;Error;Command" & @LF
    $s &= "chart.nodata.title=Todavía no hay mediciones" & @LF
    $s &= "chart.nodata.text=Introduzca un destino, elija el alcance y haga clic en «Iniciar medición». Los resultados se comparan con 10 Mbit/s, 100 Mbit/s, 1 Gbit/s, 10 Gbit/s, 40 Gbit/s y los niveles multi-gig." & @LF
    $s &= "chart.target=Destino: %1" & @LF
    $s &= "chart.localtest=Prueba de unidad local" & @LF
    $s &= "chart.profile=Perfil: %1" & @LF
    $s &= "chart.adapter=Adaptador local: %1" & @LF
    $s &= "chart.adapter.unknown=Adaptador local: %1 (velocidad desconocida)" & @LF
    $s &= "chart.expected=Esperado: %1 (%2, neto ≈ %3)" & @LF
    $s &= "log.expected.changed=Conexión esperada cambiada: %1 – valoración recalculada." & @LF
    $s &= "chart.share=Recurso compartido: %1" & @LF
    $s &= "chart.best=Mejor rendimiento" & @LF
    $s &= "chart.novalue=todavía no hay valor de rendimiento" & @LF
    $s &= "chart.rating=Valoración" & @LF
    $s &= "chart.nodata=Sin datos" & @LF
    $s &= "chart.pctexp=%1 % de lo esperado" & @LF
    $s &= "chart.level=Nivel: %1" & @LF
    $s &= "chart.upload=Subida %1" & @LF
    $s &= "chart.download=Bajada %1" & @LF
    $s &= "chart.ping=Ping medio %1" & @LF
    $s &= "chart.pingerr=Ping: %1" & @LF
    $s &= "chart.morenotes=… más notas en el informe" & @LF
    $s &= "chart.nonotes=No se detectaron problemas." & @LF
    $s &= "chart.compare=Comparación con velocidades de red habituales" & @LF
    $s &= "chart.logscale=escala log." & @LF
    $s &= "chart.novalues=Todavía no hay valores de rendimiento." & @LF
    $s &= "chart.skip.1=no medido – ningún servidor iperf3 accesible" & @LF
    $s &= "chart.skip.2=no medido – iperf3.exe no encontrado" & @LF
    $s &= "chart.error=Error: %1" & @LF
    $s &= "chart.legend.random=Acceso aleatorio" & @LF
    $s &= "chart.legend.expected=Esperado" & @LF
    $s &= "rep.title=Prueba de conexión" & @LF
    $s &= "rep.time=Fecha" & @LF
    $s &= "rep.computer=Equipo" & @LF
    $s &= "rep.target=Destino" & @LF
    $s &= "rep.share=Recurso" & @LF
    $s &= "rep.sharedrive=Recurso / unidad" & @LF
    $s &= "rep.adapter=Adaptador" & @LF
    $s &= "rep.localadapter=Adaptador local" & @LF
    $s &= "rep.speedunknown=velocidad desconocida" & @LF
    $s &= "rep.expected=Esperado" & @LF
    $s &= "rep.expectedlink=Enlace esperado" & @LF
    $s &= "rep.expectedval=%1 (%2) – TCP neto ≈ %3" & @LF
    $s &= "rep.profile=Perfil" & @LF
    $s &= "rep.status=Estado" & @LF
    $s &= "rep.profilestatus=Perfil / estado" & @LF
    $s &= "rep.duration=Duración" & @LF
    $s &= "rep.level=Nivel" & @LF
    $s &= "rep.notmeasured=no medido" & @LF
    $s &= "rep.error=Error" & @LF
    $s &= "rep.avg=media" & @LF
    $s &= "rep.notes=Notas" & @LF
    $s &= "rep.localdrive=unidad local" & @LF
    $s &= "rep.createdwith=creado con" & @LF
    $s &= "rep.facts=Datos clave" & @LF
    $s &= "rep.chart=Gráfico" & @LF
    $s &= "rep.results=Resultados" & @LF
    $s &= "rep.col.test=Prueba" & @LF
    $s &= "rep.col.throughput=Rendimiento" & @LF
    $s &= "rep.col.share=Parte de lo esperado" & @LF
    $s &= "rep.col.rating=Valoración" & @LF
    $s &= "rep.col.details=Detalles" & @LF
    $s &= "rep.norating=sin valorar" & @LF
    $s &= "rep.col.standard=Estándar" & @LF
    $s &= "rep.col.nominal=Nominal" & @LF
    $s &= "rep.col.net=TCP neto (≈ %1 %)" & @LF
    $s &= "rep.col.best=Mejor resultado" & @LF
    $s &= "rep.reached=alcanzado (%1 %)" & @LF
    $s &= "rep.exceeded=claramente superado" & @LF
    $s &= "rep.nethint=Los valores netos tienen en cuenta la sobrecarga de Ethernet, IP y TCP (MTU 1500). La comparación usa el mejor rendimiento de esta medición." & @LF
    $s &= "rep.params=Parámetros de medición" & @LF
    $s &= "rep.param.iperf=Duración %1 s, arranque omitido %2 s, %3 flujo(s) paralelo(s), protocolo %4, puerto %5" & @LF
    $s &= "rep.param.disk1=Archivo de prueba %1 MB, duración %2 s + %3 s de calentamiento" & @LF
    $s &= "rep.param.disk2=secuencial %1 KB × cola %2 × %3 hilo(s), aleatorio %4 KB × cola %5 × %6 hilo(s)" & @LF
    $s &= "rep.version=Versión de %1" & @LF
    $s &= "rep.commands=Comandos utilizados" & @LF
    $s &= "rep.paramhint=Nota: los parámetros se refieren a los ajustes actuales. En las mediciones cargadas del historial pueden diferir – las líneas de comando son las válidas." & @LF
    $s &= "rep.tools=Herramientas de medición" & @LF
    $s &= "log.app.start=%1 iniciado. Carpeta de datos: %2" & @LF
    $s &= "log.portable=portátil" & @LF
    $s &= "log.language=Idioma: %1" & @LF
    $s &= "ui.status.cancelreq=Cancelación solicitada …" & @LF
    $s &= "ui.msg.saved=Ajustes guardados:" & @LF
    $s &= "ui.msg.reset=¿Restablecer todos los ajustes a los valores predeterminados?\n(Se conservan las entradas de la página «Medición», las rutas de los programas y el idioma.)" & @LF
    $s &= "ui.msg.nohistory=Todavía no hay historial." & @LF
    $s &= "ui.msg.nologfile=Todavía no existe ningún archivo de registro.\nActive la opción «Escribir también el registro en un archivo»." & @LF
    $s &= "ui.docfile=docs\Manual.es.md" & @LF
    $s &= "log.server.ended=El servidor iperf3 ha terminado." & @LF
    $s &= "ui.msg.exitrunning=Hay una medición en curso. ¿Cancelarla y salir?" & @LF
    $s &= "ui.notfound=no encontrado" & @LF
    $s &= "ui.wintitle=comprobar la velocidad de conexión" & @LF
    $s &= "ui.subtitle=Medir y comparar la velocidad de la red y de los recursos compartidos" & @LF
    $s &= "ui.server.start=Iniciar este PC como servidor iperf3" & @LF
    $s &= "ui.server.tip=Inicia 'iperf3 -s' en una ventana de consola para que otros equipos (p. ej. con CCNetSpeedCheck) puedan medir contra este PC.\nUn nuevo clic detiene el servidor." & @LF
    $s &= "ui.tab.measure=Medición" & @LF
    $s &= "ui.tab.settings=Ajustes" & @LF
    $s &= "ui.tab.history=Historial" & @LF
    $s &= "ui.tab.log=Registro" & @LF
    $s &= "ui.tab.info=Acerca de" & @LF
    $s &= "ui.grp.target=Destino" & @LF
    $s &= "ui.lbl.host=Destino (nombre de host, dirección IPv4 o IPv6):" & @LF
    $s &= "ui.tip.host=Dispositivo que se mide – p. ej. NAS o servidor. El ping, iperf3 y la medición del recurso compartido se refieren a este destino.\nDirecciones IPv6 también con índice de zona (fe80::1%12) o entre corchetes." & @LF
    $s &= "ui.btn.check=Comprobar" & @LF
    $s &= "ui.tip.check=Comprobación rápida de resolución de nombres, ping, adaptador local, puerto iperf3 y recurso compartido" & @LF
    $s &= "ui.chk.iperf=Rendimiento de red (iperf3, opcional)" & @LF
    $s &= "ui.tip.iperf=Mide el rendimiento puro de la red (subida y bajada) con iperf3.\nOpcional: en el dispositivo debe ejecutarse un servidor iperf3 ('iperf3 -s').\nSi no está accesible, solo se muestra una nota – las demás mediciones se ejecutan normalmente." & @LF
    $s &= "ui.lbl.port=Puerto:" & @LF
    $s &= "ui.tip.port=Puerto TCP/UDP del servidor iperf3 (predeterminado 5201)" & @LF
    $s &= "ui.chk.disk=Medir recurso compartido del destino (DiskSpd)" & @LF
    $s &= "ui.tip.disk=Mide la velocidad de lectura y escritura en un recurso compartido del destino (\\<destino>\<recurso>) – o en una unidad local (D:\Test)." & @LF
    $s &= "ui.cue.share=recurso\carpeta, p. ej. datos\test  (local: D:\Test)" & @LF
    $s &= "ui.tip.share=Recurso compartido y subcarpeta opcional en el destino, p. ej. datos\speedtest – se mide \\<destino>\datos\speedtest.\nUna ruta pegada \\<destino>\… se divide automáticamente. Una ruta local como D:\Test mide una unidad de este PC.\nSe necesita permiso de escritura; el archivo de prueba se elimina tras la medición (configurable)." & @LF
    $s &= "ui.tip.browse=Elegir carpeta" & @LF
    $s &= "ui.lbl.user=Usuario:" & @LF
    $s &= "ui.cue.optional=opcional" & @LF
    $s &= "ui.tip.user=Opcional: usuario para el recurso compartido (p. ej. NAS\admin o DOMINIO\usuario).\nVacío = sesión actual de Windows." & @LF
    $s &= "ui.lbl.pass=Contraseña:" & @LF
    $s &= "ui.tip.pass=Contraseña del usuario indicado. No se guarda." & @LF
    $s &= "ui.grp.scope=Alcance" & @LF
    $s &= "ui.lbl.ping=Ping / latencia:" & @LF
    $s &= "ui.items.yesno=Sí|No" & @LF
    $s &= "ui.tip.ping=Envía varios pings y determina media/mín/máx y la pérdida de paquetes." & @LF
    $s &= "ui.lbl.profile=Perfil:" & @LF
    $s &= "ui.tip.profile=Rápido / Estándar / Exhaustivo definen la duración, el tamaño del archivo de prueba y el número de pings.\nPersonalizado usa los valores de la página «Ajustes»." & @LF
    $s &= "ui.lbl.expected=Esperado:" & @LF
    $s &= "ui.hint.expected=Se puede cambiar en cualquier momento, también durante o después de la medición; la valoración se recalcula al instante." & @LF
    $s &= "ui.exp.auto=Automático (adaptador local)" & @LF
    $s &= "ui.tip.expected=Referencia para la valoración (predeterminado: 1 Gbit/s).\nAutomático = velocidad de enlace del adaptador de red usado para llegar al destino.\nSe puede cambiar en cualquier momento, también durante o después de una medición; la valoración se recalcula al instante." & @LF
    $s &= "ui.grp.run=Ejecución" & @LF
    $s &= "ui.btn.start=Iniciar medición" & @LF
    $s &= "ui.tip.start=Ejecuta todas las mediciones seleccionadas una tras otra." & @LF
    $s &= "ui.btn.cancel=Cancelar" & @LF
    $s &= "ui.status.preparing=Preparando la medición …" & @LF
    $s &= "ui.status.ready=Listo." & @LF
    $s &= "ui.grp.export=Exportar resultado" & @LF
    $s &= "ui.btn.html=Informe HTML …" & @LF
    $s &= "ui.tip.html=Informe con gráfico, tabla de resultados, notas y parámetros (un solo archivo)" & @LF
    $s &= "ui.btn.png=Gráfico como PNG …" & @LF
    $s &= "ui.btn.copy=Copiar texto" & @LF
    $s &= "ui.tip.copy=Copiar un resumen de texto al portapapeles (p. ej. para tickets o correos)" & @LF
    $s &= "ui.btn.csv=Exportar CSV …" & @LF
    $s &= "ui.grp.programs=Programas" & @LF
    $s &= "ui.cue.iperfpath=vacío = búsqueda automática (tools\iperf3\, tools\, carpeta del programa, PATH)" & @LF
    $s &= "ui.tip.iperfpath=Ruta de iperf3.exe (absoluta o relativa a la carpeta del programa, se permiten %VARIABLES%).\nLas versiones para Windows suelen necesitar cygwin1.dll en la misma carpeta." & @LF
    $s &= "ui.tip.choose=Elegir %1" & @LF
    $s &= "ui.btn.version=Comprobar versión" & @LF
    $s &= "ui.tip.iperfversion=Busca iperf3.exe y lo ejecuta con --version" & @LF
    $s &= "ui.btn.download=Página de descarga" & @LF
    $s &= "ui.cue.diskpath=vacío = búsqueda automática (tools\diskspd\, tools\diskspd\amd64\, tools\, carpeta del programa, PATH)" & @LF
    $s &= "ui.tip.diskpath=Ruta de diskspd.exe (según la arquitectura de Windows: amd64, x86 o ARM64)." & @LF
    $s &= "ui.tip.diskversion=Busca diskspd.exe y muestra su versión" & @LF
    $s &= "ui.grp.iperf=iperf3 – rendimiento de red" & @LF
    $s &= "ui.lbl.iperfdur=Duración por sentido (s):" & @LF
    $s &= "ui.tip.iperfdur=Se aplica al perfil «Personalizado» (-t)." & @LF
    $s &= "ui.lbl.omit=Omitir arranque (s):" & @LF
    $s &= "ui.tip.omit=Los primeros segundos (TCP slow start) no se cuentan (-O). Perfil «Personalizado»." & @LF
    $s &= "ui.lbl.streams=Flujos paralelos:" & @LF
    $s &= "ui.tip.streams=Número de conexiones paralelas (-P). A partir de 1 Gbit/s, de 2 a 8 flujos son más realistas que uno." & @LF
    $s &= "ui.lbl.directions=Sentidos:" & @LF
    $s &= "ui.tip.up=Este PC envía, el dispositivo recibe." & @LF
    $s &= "ui.tip.down=El dispositivo envía, este PC recibe (-R)." & @LF
    $s &= "ui.lbl.protocol=Protocolo:" & @LF
    $s &= "ui.tip.protocol=TCP: rendimiento real con control de flujo.\nUDP: velocidad de envío fija, proporciona jitter y pérdida de paquetes." & @LF
    $s &= "ui.lbl.udp=UDP Mbit/s:" & @LF
    $s &= "ui.tip.udp=Velocidad objetivo UDP total en Mbit/s (repartida entre los flujos)." & @LF
    $s &= "ui.lbl.window=Tamaño de ventana TCP (-w):" & @LF
    $s &= "ui.tip.window=Vacío = valor predeterminado del sistema. Ejemplos: 256K, 1M, 4M" & @LF
    $s &= "ui.lbl.ctimeout=Tiempo de conexión (ms, 0 = desactivado):" & @LF
    $s &= "ui.tip.ctimeout=--connect-timeout (iperf3 3.8 o posterior). Ponga 0 en versiones anteriores." & @LF
    $s &= "ui.lbl.extra=Parámetros extra:" & @LF
    $s &= "ui.tip.iperfextra=Se pasan sin cambios a iperf3 (p. ej. -Z, --dont-fragment, -l 64K)." & @LF
    $s &= "ui.hint.server=Mediciones inversas: el botón «Iniciar este PC como servidor iperf3» de la cabecera convierte este PC en el extremo remoto para otros equipos." & @LF
    $s &= "ui.grp.diskspd=DiskSpd – recurso compartido / unidad" & @LF
    $s &= "ui.lbl.filesize=Archivo prueba (MB):" & @LF
    $s &= "ui.tip.filesize=Perfil «Personalizado». Para recursos compartidos, elija mucho más que la RAM del servidor; de lo contrario se mide su caché." & @LF
    $s &= "ui.lbl.diskdur=Duración por prueba (s):" & @LF
    $s &= "ui.tip.diskdur=Perfil «Personalizado» (-d)." & @LF
    $s &= "ui.lbl.warmup=Calentamiento (s):" & @LF
    $s &= "ui.tip.warmup=Se ejecuta antes de la medición y no se cuenta (-W). Perfil «Personalizado»." & @LF
    $s &= "ui.lbl.cache=Caché:" & @LF
    $s &= "ui.tip.cache=-Sh: ni caché de Windows ni caché de escritura (realista, predeterminado).\n-Su: solo se desactiva la caché de Windows.\nPredeterminado: con caché (valores a menudo poco realistas)." & @LF
    $s &= "ui.lbl.block=Bloque (KB)" & @LF
    $s &= "ui.lbl.queue=Cola" & @LF
    $s &= "ui.lbl.seq=Secuencial:" & @LF
    $s &= "ui.tip.seqblock=Tamaño de bloque de las pruebas secuenciales (predeterminado 1024 KB = 1 MiB)" & @LF
    $s &= "ui.tip.queue=E/S pendientes por hilo (-o)" & @LF
    $s &= "ui.lbl.rnd=Aleatorio:" & @LF
    $s &= "ui.tip.rndblock=Tamaño de bloque de los accesos aleatorios (predeterminado 4 KB)" & @LF
    $s &= "ui.lbl.tests=Test:" & @LF
    $s &= "ui.chk.seqw=Escr. sec." & @LF
    $s &= "ui.tip.seqw=Escritura secuencial – copiar/respaldar archivos grandes" & @LF
    $s &= "ui.chk.seqr=Lect. sec." & @LF
    $s &= "ui.tip.seqr=Lectura secuencial – abrir/restaurar archivos grandes" & @LF
    $s &= "ui.chk.rndw=Escr. aleatoria" & @LF
    $s &= "ui.tip.rndw=Escrituras pequeñas aleatorias – bases de datos, muchos archivos pequeños" & @LF
    $s &= "ui.chk.rndr=Lect. aleatoria" & @LF
    $s &= "ui.tip.rndr=Lecturas pequeñas aleatorias" & @LF
    $s &= "ui.chk.random=Escribir datos aleatorios (-Z, contra compresión/deduplicación)" & @LF
    $s &= "ui.tip.random=Evita resultados inflados en almacenamientos con compresión o deduplicación." & @LF
    $s &= "ui.chk.delete=Eliminar el archivo de prueba tras la medición" & @LF
    $s &= "ui.tip.delete=Recomendado. Desactívelo para no volver a crearlo en mediciones posteriores." & @LF
    $s &= "ui.chk.map=Conectar temporalmente la ruta UNC como unidad para la medición" & @LF
    $s &= "ui.tip.map=Conecta temporalmente \\servidor\recurso a una letra de unidad libre y después la desconecta. Normalmente no es necesario: DiskSpd mide la ruta UNC directamente y el inicio de sesión con usuario/contraseña también funciona sin letra de unidad." & @LF
    $s &= "ui.tip.diskextra=Se pasan sin cambios a DiskSpd (p. ej. -g500 para limitar, -D para estadísticas por intervalo)." & @LF
    $s &= "ui.grp.general=Ping y general" & @LF
    $s &= "ui.lbl.pingcount=Número de pings:" & @LF
    $s &= "ui.tip.custom=Perfil «Personalizado»." & @LF
    $s &= "ui.lbl.pingtimeout=Tiempo de espera del ping (ms):" & @LF
    $s &= "ui.tip.pingtimeout=Tiempo de espera por ping" & @LF
    $s &= "ui.chk.autohist=Guardar los resultados en el historial automáticamente" & @LF
    $s &= "ui.tip.autohist=Guarda cada medición finalizada en el archivo de historial (CSV)." & @LF
    $s &= "ui.chk.openreport=Abrir el informe HTML tras guardarlo" & @LF
    $s &= "ui.chk.multigig=Mostrar líneas de referencia de 2,5/5/7,5 Gbit/s (multi-gig)" & @LF
    $s &= "ui.tip.multigig=Niveles de referencia adicionales de 2,5 Gbit/s, 5 Gbit/s y 7,5 Gbit/s en el gráfico, el nivel y el informe" & @LF
    $s &= "ui.chk.csvcomma=CSV con coma decimal (Excel en español/alemán)" & @LF
    $s &= "ui.tip.csvcomma=Desactivado = punto decimal (internacional)" & @LF
    $s &= "ui.lbl.scale=Escala del gráfico hasta:" & @LF
    $s &= "ui.items.scale=Automático|10 Gbit/s|100 Gbit/s (muestra 40 Gbit/s)" & @LF
    $s &= "ui.tip.scale=Automático: hasta 10 Gbit/s, hasta 100 Gbit/s con valores o expectativas más altos.\n100 Gbit/s: línea de 40 Gbit/s siempre visible, rangos inferiores algo comprimidos." & @LF
    $s &= "ui.grp.rating=Valoración" & @LF
    $s &= "ui.lbl.rexc=«Muy bueno» desde (% de lo esperado neto):" & @LF
    $s &= "ui.lbl.rgood=«Bueno» desde (%):" & @LF
    $s &= "ui.lbl.rok=«Regular» desde (%), por debajo «Bajo»:" & @LF
    $s &= "ui.lbl.eff=Eficiencia TCP neta (% del nominal):" & @LF
    $s &= "ui.tip.eff=Parte de la velocidad nominal que queda como datos útiles tras la sobrecarga Ethernet/IP/TCP (MTU 1500: aprox. 95 %)." & @LF
    $s &= "ui.hint.rating=Ejemplo: 1 Gbit/s × 95 % ≈ 950 Mbit/s de rendimiento TCP útil. Un resultado de 810 Mbit/s equivale por tanto al 85 % («Muy bueno»). Los accesos aleatorios (IOPS) no se valoran frente al enlace." & @LF
    $s &= "ui.btn.save=Guardar ajustes" & @LF
    $s &= "ui.tip.save=Escribe todos los ajustes en el archivo INI (también automáticamente al salir)." & @LF
    $s &= "ui.btn.revert=Descartar cambios" & @LF
    $s &= "ui.tip.revert=Vuelve a cargar los últimos ajustes guardados" & @LF
    $s &= "ui.btn.defaults=Predeterminados" & @LF
    $s &= "ui.btn.datadir=Carpeta de datos" & @LF
    $s &= "ui.tip.datadir=Carpeta con el archivo INI, el historial y el registro" & @LF
    $s &= "ui.lbl.language=Idioma / Language:" & @LF
    $s &= "ui.tip.language=Automático = idioma de visualización de Windows. El cambio se aplica tras reiniciar el programa.\nMás idiomas: archivo lang\<código>.lng junto al programa." & @LF
    $s &= "ui.lang.auto=Automático (Windows)" & @LF
    $s &= "ui.hist.columns=Fecha|Destino|Recurso|Prueba|Resultado|MB/s|IOPS|Latencia|Valoración|Detalles" & @LF
    $s &= "ui.btn.histshow=Mostrar medición" & @LF
    $s &= "ui.tip.histshow=Carga todos los valores de la medición seleccionada en el gráfico (también con doble clic)" & @LF
    $s &= "ui.btn.refresh=Actualizar" & @LF
    $s &= "ui.btn.csvopen=Abrir CSV" & @LF
    $s &= "ui.tip.csvopen=Abre el archivo de historial, p. ej. en Excel" & @LF
    $s &= "ui.btn.histclear=Borrar historial …" & @LF
    $s &= "ui.btn.clear=Borrar" & @LF
    $s &= "ui.btn.savelog=Guardar …" & @LF
    $s &= "ui.tip.savelog=Guardar el registro como archivo de texto" & @LF
    $s &= "ui.btn.openlog=Abrir archivo de registro" & @LF
    $s &= "ui.chk.lograw=Registrar la salida en bruto (JSON/texto) de iperf3 y DiskSpd" & @LF
    $s &= "ui.tip.lograw=Útil para la resolución de problemas" & @LF
    $s &= "ui.chk.logfile=Escribir también el registro en un archivo" & @LF
    $s &= "ui.tip.logfile=Archivo CCNetSpeedCheck.log en la carpeta de datos" & @LF
    $s &= "ui.info.version=Versión %1" & @LF
    $s &= "ui.info.text=CCNetSpeedCheck comprueba a qué velocidad se puede acceder realmente a un dispositivo de la red:\n\n•  Rendimiento de red con iperf3 – subida y bajada, TCP o UDP, varios flujos paralelos (opcional).\n•  Velocidad de lectura y escritura en un recurso compartido o unidad con Microsoft DiskSpd –\n    secuencial (archivos grandes) y aleatoria (IOPS, muchos accesos pequeños).\n•  Latencia y pérdida de paquetes mediante ping.\n\nTodos los rendimientos se comparan gráficamente con las velocidades de red habituales 10 Mbit/s, 100 Mbit/s, 1 Gbit/s,\nopcionalmente 2,5/5/7,5 Gbit/s, 10 Gbit/s y 40 Gbit/s, y se valoran frente al enlace esperado.\n\nRequisitos:\n•  diskspd.exe en «tools\diskspd» y – opcionalmente – iperf3.exe (con cygwin1.dll) en «tools\iperf3», o una ruta en los ajustes.\n•  Para iperf3: en el dispositivo remoto se ejecuta un servidor iperf3 («iperf3 -s», puerto 5201) – NAS, servidor Linux o un segundo PC\n    (allí basta el botón «Iniciar este PC como servidor iperf3»).\n\nLínea de comandos (extracto):  CCNetSpeedCheck.exe /host=nas01 /share=datos /profile=quick /run /report=C:\Informes\nas01.html /exit\nTodos los parámetros: CCNetSpeedCheck.exe /? o el manual.\n\nLicencia: GNU GPL v3 o posterior con una condición adicional de atribución (§7 b) – ver LICENSE y NOTICE.\niperf3 (licencia BSD, ESnet/LBNL) y DiskSpd (licencia MIT, Microsoft) son programas independientes y no forman parte de este proyecto." & @LF
    $s &= "ui.btn.web=Página del proyecto (GitHub)" & @LF
    $s &= "ui.btn.manual=Abrir manual" & @LF
    $s &= "ui.btn.license=Mostrar licencia" & @LF
    $s &= "ui.btn.dl=Descargar %1" & @LF
    $s &= "ui.info.datadir=Carpeta de datos: %1" & @LF
    $s &= "ui.tip.range=Rango: %1 – %2" & @LF
    $s &= "ui.pinfo.iperf=iperf3 %1 × %2 s" & @LF
    $s &= "ui.pinfo.disk=DiskSpd %1 × %2 s, %3" & @LF
    $s &= "ui.pinfo.ping=Ping %1×" & @LF
    $s &= "ui.pinfo.none=Ninguna medición seleccionada." & @LF
    $s &= "ui.pinfo.duration=Duración estimada: aprox. %1 min" & @LF
    $s &= "ui.pinfo.withfile=(incl. creación del archivo de prueba)" & @LF
    $s &= "ui.time.elapsed=Transcurrido %1" & @LF
    $s &= "ui.time.remaining=quedan aprox. %1" & @LF
    $s &= "ui.err.noselection=Seleccione al menos una medición (ping, iperf3 o DiskSpd)." & @LF
    $s &= "ui.err.nohost=Introduzca el destino (nombre de host, dirección IPv4 o IPv6)." & @LF
    $s &= "ui.err.noshare=Introduzca el recurso compartido del destino (p. ej. datos\test) – o una ruta local como D:\Test." & @LF
    $s &= "ui.err.nodirection=No hay ningún sentido seleccionado para iperf3 (Ajustes → iperf3 → Sentidos)." & @LF
    $s &= "ui.log.noiperf=No se encontró iperf3.exe – se omite el rendimiento de red." & @LF
    $s &= "ui.msg.noiperf=No se encontró iperf3.exe.\n\nCopie iperf3 (con cygwin1.dll) en la subcarpeta «tools\iperf3» o indique la ruta en «Ajustes → Programas».\n\n¿Continuar sin la medición del rendimiento de red?" & @LF
    $s &= "ui.log.nodiskspd=No se encontró diskspd.exe – se omite la medición del recurso compartido." & @LF
    $s &= "ui.msg.nodiskspd=No se encontró diskspd.exe.\n\nCopie diskspd.exe (o la carpeta DiskSpd extraída) en la subcarpeta «tools\diskspd» o indique la ruta en «Ajustes → Programas».\n\n¿Continuar sin la medición del recurso compartido?" & @LF
    $s &= "ui.err.nothingleft=No queda ninguna medición ejecutable." & @LF
    $s &= "ui.err.nosteps=No se pudo iniciar la medición (sin pasos)." & @LF
    $s &= "ui.status.best=Mejor valor: %1 – %2" & @LF
    $s &= "log.report.saved=Informe guardado: %1" & @LF
    $s &= "log.report.failed=No se pudo guardar el informe: %1" & @LF
    $s &= "ui.err.nohostcheck=Introduzca primero un destino (nombre de host, dirección IPv4 o IPv6)." & @LF
    $s &= "ui.check.title=Comprobando %1" & @LF
    $s &= "ui.check.hint=La comprobación suele tardar solo unos segundos; con dispositivos o recursos no accesibles, hasta unos 30 segundos. «Cancelar» se aplica tras el paso en curso." & @LF
    $s &= "ui.check.device=Destino: %1" & @LF
    $s &= "ui.check.resolve=Resolviendo el nombre …" & @LF
    $s &= "ui.check.noresolve=No se pudo resolver el nombre (DNS/NetBIOS)." & @LF
    $s &= "ui.check.resolved=Resuelto a %1" & @LF
    $s &= "ui.check.ping=Ping a %1 …" & @LF
    $s &= "ui.check.noping=Ping: sin respuesta (dispositivo desconectado o ICMP bloqueado)" & @LF
    $s &= "ui.check.adapter=Detectando el adaptador de red local …" & @LF
    $s &= "ui.check.port=Comprobando el puerto iperf3 %1 …" & @LF
    $s &= "ui.check.portok=Puerto iperf3 %1: accesible" & @LF
    $s &= "ui.check.portfail=Puerto iperf3 %1: no accesible (opcional – iperf3 -s no iniciado o cortafuegos)" & @LF
    $s &= "ui.check.path=Comprobando la ruta: %1 …" & @LF
    $s &= "ui.check.pathok=Ruta accesible: %1" & @LF
    $s &= "ui.check.pathfail=Ruta no accesible en este momento: %1\n        (puede requerir inicio de sesión – se realiza durante la medición con usuario/contraseña)" & @LF
    $s &= "ui.check.done=Hecho." & @LF
    $s &= "log.check.canceled=Comprobación de %1 cancelada." & @LF
    $s &= "log.check=Comprobación:" & @LF
    $s &= "ui.check.wintitle=Comprobación" & @LF
    $s &= "ui.check.note=Nota: el servidor iperf3 puede registrar la comprobación del puerto como una conexión interrumpida." & @LF
    $s &= "ui.wait=Espere, por favor …" & @LF
    $s &= "ui.dlg.sharefolder=Elija el recurso compartido o la carpeta del destino:" & @LF
    $s &= "ui.filter.exe=Programas (*.exe)" & @LF
    $s &= "ui.msg.toolnotfound=No se encontró %1.\n\nBuscado en: ruta configurada, %2 (preferida), tools\ (incl. subcarpetas), carpeta del programa y PATH.\n\nDescarga: %3" & @LF
    $s &= "ui.wait.starting=Iniciando %1 …" & @LF
    $s &= "ui.msg.nooutput=(sin salida – en iperf3 puede faltar cygwin1.dll en la misma carpeta)" & @LF
    $s &= "ui.msg.toolfound=%1 encontrado:" & @LF
    $s &= "log.server.stopped=Servidor iperf3 detenido." & @LF
    $s &= "ui.msg.noiperfshort=No se encontró iperf3.exe (Ajustes → Programas)." & @LF
    $s &= "ui.msg.serverfail=No se pudo iniciar el servidor iperf3." & @LF
    $s &= "ui.server.stop=Detener servidor iperf3 (puerto %1)" & @LF
    $s &= "log.server.started=Servidor iperf3 iniciado (PID %1, puerto %2)." & @LF
    $s &= "ui.msg.serverinfo=El servidor iperf3 se ejecuta de forma invisible en segundo plano en el puerto %1. Sus mensajes aparecen en la página «Registro»; se detiene con el mismo botón.\n\nAhora otros equipos pueden medir contra este PC (%2, %3).\n\n%4\nNo se comprueban firewalls de otros fabricantes." & @LF
    $s &= "ui.msg.noresult=Todavía no hay ningún resultado.\nRealice primero una medición o muestre una del historial." & @LF
    $s &= "ui.dlg.savehtml=Guardar informe HTML" & @LF
    $s &= "ui.filter.html=Archivos HTML (*.html)" & @LF
    $s &= "ui.dlg.savepng=Guardar gráfico" & @LF
    $s &= "ui.filter.png=Imágenes PNG (*.png)" & @LF
    $s &= "log.png.saved=Gráfico guardado: %1" & @LF
    $s &= "log.png.failed=No se pudo guardar el gráfico: %1" & @LF
    $s &= "ui.dlg.savecsv=Exportar CSV" & @LF
    $s &= "ui.filter.csv=Archivos CSV (*.csv)" & @LF
    $s &= "log.csv.saved=CSV exportado: %1" & @LF
    $s &= "log.csv.failed=No se pudo escribir el archivo CSV: %1" & @LF
    $s &= "ui.status.copied=Resumen copiado al portapapeles." & @LF
    $s &= "ui.hist.count=%1 valores de %2 medición(es)" & @LF
    $s &= "ui.hist.newest=se muestran los %1 más recientes" & @LF
    $s &= "ui.msg.selectentry=Seleccione primero una entrada." & @LF
    $s &= "ui.msg.notinhistory=No se encontró la medición en el historial." & @LF
    $s &= "ui.status.fromhist=Mostrando: medición del %1 (del historial)" & @LF
    $s &= "ui.msg.clearhist=¿Eliminar definitivamente todo el historial?" & @LF
    $s &= "log.hist.cleared=Historial borrado." & @LF
    $s &= "ui.msg.clearfail=No se pudo eliminar el historial." & @LF
    $s &= "ui.dlg.savelog=Guardar registro" & @LF
    $s &= "ui.filter.txt=Archivos de texto (*.txt)" & @LF
    $s &= "ui.file.log=Registro" & @LF
    $s &= "ui.msg.writefail=No se pudo escribir el archivo." & @LF
    $s &= "ui.cmd.title=Línea de comandos" & @LF
    $s &= "ui.cmd.help=CCNetSpeedCheck.exe [opciones]\n\n/host=<nombre|IP>     Destino (nombre de host, IPv4 o IPv6)\n/share=<ruta>         Recurso del destino (p. ej. datos\test) o ruta local\n/user=<usuario>       Usuario para el recurso compartido\n/pass=<contraseña>    Contraseña (atención: visible en la lista de procesos)\n/port=<n>             Puerto iperf3 (predeterminado 5201)\n/profile=<quick|standard|thorough|custom>\n/expected=<Mbit/s>    Enlace esperado (0 = automático)\n/ip=<auto|4|6|both>   Dirección (nombre de host)\n/lang=<auto|de|en|fr|es|it|pl|nl>  Idioma de la interfaz\n/ping /noping  /iperf /noiperf  /disk /nodisk  /tcp /udp\n/run                  Iniciar la medición inmediatamente\n/report=<archivo.html>  Guardar el informe HTML tras la medición\n/csv=<archivo.csv>    Añadir los resultados al archivo CSV\n/exit                 Salir tras la medición (solo con /run)\n\nCódigos de salida: 0 = OK, 1 = al menos una medición fallida, 2 = cancelado, 3 = entrada no válida" & @LF
    $s &= "ui.msg.restart=El nuevo idioma se usará tras reiniciar el programa.\n\n¿Reiniciar ahora?" & @LF
    $s &= "log.hist.saved=Resultados guardados en el historial: %1" & @LF
    $s &= "log.hist.failed=No se pudo escribir el historial: %1" & @LF
    $s &= "log.cfg.failed=No se pudieron guardar todos los ajustes: %1" & @LF
    $s &= "ui.lbl.addr=Dirección:" & @LF
    $s &= "ui.items.addr=Automático (decide Windows)|Solo IPv4|Solo IPv6|IPv4 e IPv6 sucesivamente" & @LF
    $s &= "ui.tip.addr=Solo con nombre de host: qué dirección del destino se usa.\nAutomático = como hace Windows al copiar.\nCon una elección fija se mide a través de la dirección IP (recurso compartido entonces con inicio de sesión NTLM).\n«IPv4 e IPv6 sucesivamente» mide todo dos veces y muestra ambos resultados juntos." & @LF
    $s &= "ui.cue.pass=no se guarda" & @LF
    $s &= "ui.err.othershare=La ruta %1 está en un servidor distinto del destino %2.\nIntroduzca solo el recurso compartido (p. ej. datos\test) – se refiere automáticamente al destino." & @LF
    $s &= "ui.err.nofamily=No se encontró ninguna dirección %2 para %1.\nElija otra opción en «Dirección»." & @LF
    $s &= "ui.check.nofamily=No se encontró ninguna dirección %1" & @LF
    $s &= "log.family.missing=No existe ninguna dirección %2 para %1." & @LF
    $s &= "log.family.single=%1 solo tiene una dirección %2 – solo se mide esta." & @LF
    $s &= "ui.fw.blocked=El Firewall de Windows está activo (perfil: %1) y ninguna regla permite conexiones entrantes a iperf3 en el puerto %2. Otros equipos no podrían acceder a este PC.\n\n¿Crear ahora reglas de firewall para iperf3 (TCP y UDP, puerto %2, solo para iperf3.exe)?\nSe requieren derechos de administrador." & @LF
    $s &= "ui.fw.created=Reglas de firewall para iperf3 (puerto %1) creadas." & @LF
    $s &= "ui.fw.failed=No se pudieron crear las reglas de firewall (cancelado o sin derechos de administrador). El servidor se inicia de todos modos." & @LF
    $s &= "fw.profile.1=Dominio" & @LF
    $s &= "fw.profile.2=Privado" & @LF
    $s &= "fw.profile.4=Público" & @LF
    $s &= "fw.state.0=Firewall de Windows: se permiten las conexiones entrantes a iperf3." & @LF
    $s &= "fw.state.1=Firewall de Windows: desactivado para el perfil de red activo." & @LF
    $s &= "fw.state.2=Firewall de Windows: las conexiones entrantes a iperf3 están bloqueadas – probablemente otros equipos no lleguen al servidor." & @LF
    $s &= "fw.state.3=Firewall de Windows: no se pudo determinar el estado." & @LF
    Return $s
EndFunc   ;==>_LangData_es

Func _LangData_fr()
    Local $s = ""
    $s &= "@Code=fr" & @LF
    $s &= "@Name=Français" & @LF
    $s &= "@LangIds=0C" & @LF
    $s &= "@Decimal=," & @LF
    $s &= "@Thousands= " & @LF
    $s &= "@DateFormat=dd/MM/yyyy" & @LF
    $s &= "rate.0=–" & @LF
    $s &= "rate.1=Faible" & @LF
    $s &= "rate.2=Moyen" & @LF
    $s &= "rate.3=Bon" & @LF
    $s &= "rate.4=Très bon" & @LF
    $s &= "expsrc.manual=prédéfini" & @LF
    $s &= "expsrc.adapter=carte réseau locale" & @LF
    $s &= "expsrc.estimated=estimé" & @LF
    $s &= "expsrc.unknown=inconnu" & @LF
    $s &= "ref.name.10=Ethernet" & @LF
    $s &= "ref.name.100=Fast Ethernet" & @LF
    $s &= "ref.name.1000=Gigabit Ethernet" & @LF
    $s &= "ref.name.2500=2,5 Gigabit Ethernet" & @LF
    $s &= "ref.name.5000=5 Gigabit Ethernet" & @LF
    $s &= "ref.name.7500=Niveau 7,5 Gbit/s" & @LF
    $s &= "ref.name.10000=10 Gigabit Ethernet" & @LF
    $s &= "ref.name.40000=40 Gigabit Ethernet" & @LF
    $s &= "ref.std.intermediate=niveau intermédiaire" & @LF
    $s &= "class.below=sous %1 – %2 % de %1" & @LF
    $s &= "class.top=%1 atteint" & @LF
    $s &= "class.reached=%1 atteint – %2 % de %3" & @LF
    $s &= "note.bottleneck=Les mesures correspondent presque exactement à %1 – un tronçon à %1 (switch, liaison montante, appareil distant) est probablement la limite. Si c'est voulu, réglez « Débit attendu » sur %1." & @LF
    $s &= "note.iperf.noserver=Aucun serveur iperf3 joignable sur %1:%2 – débit réseau non mesuré (facultatif – démarrez « iperf3 -s » sur l'appareil)." & @LF
    $s &= "note.iperf.notool=iperf3.exe introuvable – débit réseau non mesuré (facultatif, voir Paramètres → Programmes)." & @LF
    $s &= "note.failed=%1 mesure(s) en échec – voir les détails ou le journal." & @LF
    $s &= "note.adapterslow=La carte réseau locale n'est connectée qu'à %1 – les %2 attendus ne peuvent pas être atteints ainsi." & @LF
    $s &= "note.below=Nettement en dessous des attentes – vérifiez le câble, le port du switch, le duplex/la négociation, la qualité du Wi-Fi et la charge de l'appareil distant." & @LF
    $s &= "note.above=La mesure dépasse la liaison attendue – l'attente est probablement réglée trop bas." & @LF
    $s &= "note.asymmetry=L'envoi et la réception diffèrent de plus de 30 % – causes possibles : duplex incohérent, pilote/offloading, Wi-Fi ou charge d'un côté." & @LF
    $s &= "note.retransmits=%1 : %2 retransmissions TCP – signe de pertes de paquets ou de congestion." & @LF
    $s &= "note.udploss=%1 : %2 % de pertes de paquets UDP – débit cible trop élevé ou liaison saturée." & @LF
    $s &= "note.pingloss=Pertes de paquets ping : %1 %." & @LF
    $s &= "note.diskslow=Le partage est nettement plus lent que le réseau – le goulet d'étranglement est probablement le stockage, la signature/le chiffrement SMB ou l'antivirus." & @LF
    $s &= "log.warn=AVERTISSEMENT :" & @LF
    $s &= "log.error=ERREUR :" & @LF
    $s &= "log.truncated=[journal tronqué]" & @LF
    $s &= "profile.quick=Rapide" & @LF
    $s &= "profile.standard=Standard" & @LF
    $s &= "profile.thorough=Approfondi" & @LF
    $s &= "profile.custom=Personnalisé (paramètres)" & @LF
    $s &= "cache.0=Sans cache+write-through (-Sh)" & @LF
    $s &= "cache.1=Sans cache logiciel (-Su)" & @LF
    $s &= "cache.2=Avec cache Windows (par défaut)" & @LF
    $s &= "disk.name.0=Écriture séquentielle" & @LF
    $s &= "disk.name.1=Lecture séquentielle" & @LF
    $s &= "disk.name.2=Écriture aléatoire" & @LF
    $s &= "disk.name.3=Lecture aléatoire" & @LF
    $s &= "disk.short.0=Écr. séq." & @LF
    $s &= "disk.short.1=Lect. séq." & @LF
    $s &= "disk.short.2=Écr. aléatoire" & @LF
    $s &= "disk.short.3=Lect. aléatoire" & @LF
    $s &= "disk.err.nodata=DiskSpd n'a transféré aucune donnée." & @LF
    $s &= "disk.err.nooutput=Aucune sortie DiskSpd exploitable : %1" & @LF
    $s &= "disk.err.access=Accès refusé – vérifiez le droit d'écriture sur le dossier cible. Original : %1" & @LF
    $s &= "disk.err.space=Espace libre insuffisant pour le fichier de test. Original : %1" & @LF
    $s &= "disk.err.network=Chemin réseau non (ou plus) joignable. Original : %1" & @LF
    $s &= "disk.err.noresult=DiskSpd n'a renvoyé aucun résultat." & @LF
    $s &= "iperf.err.nooutput=Aucune sortie iperf3 exploitable reçue." & @LF
    $s &= "iperf.err.nothroughput=La sortie d'iperf3 ne contient aucune valeur de débit." & @LF
    $s &= "iperf.err.refused=L'appareil %1 est joignable, mais aucun serveur iperf3 n'écoute sur le port %2 (y démarrer 'iperf3 -s'). Original : %3" & @LF
    $s &= "iperf.err.noconnect=Pas de connexion au serveur iperf3 %1:%2 – 'iperf3 -s' y tourne-t-il ? Vérifiez pare-feu/port. Original : %3" & @LF
    $s &= "iperf.err.resolve=Le nom '%1' n'a pas pu être résolu. Original : %2" & @LF
    $s &= "iperf.err.busy=Le serveur iperf3 est occupé par un autre test – patientez un instant et mesurez à nouveau." & @LF
    $s &= "iperf.err.option=Cette version d'iperf3 ne connaît pas une option (p. ex. --connect-timeout nécessite 3.8). Désactivez l'option dans les paramètres ou mettez iperf3 à jour. Original : %1" & @LF
    $s &= "iperf.err.noresult=iperf3 n'a renvoyé aucun résultat." & @LF
    $s &= "step.netinfo=Résolution de la cible et détection de la carte réseau locale" & @LF
    $s &= "step.ping=Ping / latence (%1 paquets)" & @LF
    $s &= "step.iperf.up=iperf3 envoi (ce PC → appareil)" & @LF
    $s &= "step.iperf.down=iperf3 réception (appareil → ce PC)" & @LF
    $s &= "step.map=Préparation du partage / lecteur" & @LF
    $s &= "step.diskspd=DiskSpd : %1 (%2)" & @LF
    $s &= "step.cleanup=Suppression du fichier de test" & @LF
    $s &= "step.unmap=Déconnexion du lecteur" & @LF
    $s &= "status.done=Mesure terminée." & @LF
    $s &= "status.canceled=Mesure annulée." & @LF
    $s &= "status.creating=création du fichier de test" & @LF
    $s &= "status.ping=Ping %1 / %2" & @LF
    $s &= "runstatus.running=en cours" & @LF
    $s &= "runstatus.done=terminé" & @LF
    $s &= "runstatus.canceled=annulé" & @LF
    $s &= "runstatus.history=depuis l'historique" & @LF
    $s &= "log.disk.notests=Aucun test DiskSpd sélectionné (Paramètres → DiskSpd → Tests)." & @LF
    $s &= "log.run.start=Mesure démarrée : %1 – cible : %2 – profil : %3" & @LF
    $s &= "log.cancel=Annulation de la mesure …" & @LF
    $s &= "log.proc.killed=Le processus en cours a été arrêté." & @LF
    $s &= "log.duration=Durée : %1" & @LF
    $s &= "log.hint=Remarque :" & @LF
    $s &= "log.command=Commande :" & @LF
    $s &= "log.proc.startfail=Le processus n'a pas pu être démarré : %1" & @LF
    $s &= "log.timeout=Délai dépassé après %1 s – arrêt du processus." & @LF
    $s &= "log.stdout=Sortie (stdout)" & @LF
    $s &= "log.stderr=Sortie d'erreur (stderr)" & @LF
    $s &= "log.exitcode=Code de sortie : %1" & @LF
    $s &= "log.localtest=Pas de cible réseau – test local." & @LF
    $s &= "log.resolvefail=Le nom '%1' n'a pas pu être résolu en adresse IPv4." & @LF
    $s &= "log.resolved=Résolu : %1 → %2" & @LF
    $s &= "log.adapter=Carte locale : %1 – liaison %2" & @LF
    $s &= "log.adapter.unknown=Vitesse de liaison de la carte locale inconnue (code %1)" & @LF
    $s &= "log.ping=Ping : moy. %1, %2" & @LF
    $s &= "log.result=Résultat : %1" & @LF
    $s &= "log.mapped=Partage %1 connecté temporairement en tant que %2." & @LF
    $s &= "log.connected=Connecté à %1 en tant qu'utilisateur %2." & @LF
    $s &= "log.freespace=Espace libre sur la cible : %1 Go" & @LF
    $s &= "log.testfile=Fichier de test : %1 (%2 Mo)" & @LF
    $s &= "log.testfile.kept=Fichier de test conservé : %1" & @LF
    $s &= "log.testfile.deleted=Fichier de test supprimé : %1" & @LF
    $s &= "log.testfile.delfail=Le fichier de test n'a pas pu être supprimé : %1" & @LF
    $s &= "log.unmapped=Lecteur %1 déconnecté." & @LF
    $s &= "log.unmapfail=Le lecteur %1 n'a pas pu être déconnecté." & @LF
    $s &= "log.disconnected=Connexion à %1 fermée." & @LF
    $s &= "skip.notool=iperf3.exe introuvable (Paramètres → Programmes) – débit réseau non mesuré." & @LF
    $s &= "skip.noserver=Aucun serveur iperf3 joignable sur %1:%2 – débit réseau non mesuré." & @LF
    $s &= "err.iperf.start=iperf3 n'a pas pu être démarré." & @LF
    $s &= "err.iperf.timeout=Délai dépassé – iperf3 a été arrêté." & @LF
    $s &= "err.skipped=Ignoré : %1" & @LF
    $s &= "err.diskspd.notfound=diskspd.exe introuvable (Paramètres → Programmes)." & @LF
    $s &= "err.diskspd.start=DiskSpd n'a pas pu être démarré." & @LF
    $s &= "err.diskspd.timeout=Délai dépassé – DiskSpd a été arrêté." & @LF
    $s &= "err.ping.noreply=Pas de réponse – appareil hors ligne ou ICMP (ping) bloqué par un pare-feu." & @LF
    $s &= "err.disk.nopath=Aucun chemin indiqué pour le partage / lecteur." & @LF
    $s &= "err.disk.map=Le partage %1 n'a pas pu être connecté : %2" & @LF
    $s &= "err.disk.login=Échec de l'authentification sur %1 : %2" & @LF
    $s &= "err.disk.nodir=Le dossier cible '%1' n'est pas joignable ou n'existe pas." & @LF
    $s &= "err.disk.space=Espace libre insuffisant sur la cible (%1 Mo libres, %2 Mo requis). Choisissez un fichier de test plus petit." & @LF
    $s &= "err.disk.nowrite=Pas de droit d'écriture dans le dossier cible '%1'." & @LF
    $s &= "err.disk.create=Le fichier de test n'a pas pu être créé (%1)" & @LF
    $s &= "map.err.2=Accès refusé." & @LF
    $s &= "map.err.3=Lettre de lecteur déjà utilisée." & @LF
    $s &= "map.err.4=Lettre de lecteur non valide." & @LF
    $s &= "map.err.5=Partage introuvable ou non valide." & @LF
    $s &= "map.err.6=Mot de passe incorrect." & @LF
    $s &= "map.err.1219=Une connexion à ce serveur avec d'autres identifiants existe déjà (erreur 1219). Mesurez sans utilisateur/mot de passe ou fermez la connexion existante (net use)." & @LF
    $s &= "map.err.53=Chemin réseau introuvable (erreur 53)." & @LF
    $s &= "map.err.67=Nom de réseau introuvable (erreur 67)." & @LF
    $s &= "map.err.1326=Échec de l'authentification – nom d'utilisateur ou mot de passe incorrect (erreur 1326)." & @LF
    $s &= "map.err.86=Mot de passe incorrect (erreur 86)." & @LF
    $s &= "map.err.ext5=Accès refusé (erreur 5)." & @LF
    $s &= "map.err.win=Erreur Windows %1 : %2" & @LF
    $s &= "map.err.unknown=Erreur inconnue (%1)." & @LF
    $s &= "res.ping.name=Ping / latence" & @LF
    $s &= "res.ping.short=Ping" & @LF
    $s &= "res.net.up=Réseau envoi (ce PC → appareil)" & @LF
    $s &= "res.net.up.short=Envoi" & @LF
    $s &= "res.net.down=Réseau réception (appareil → ce PC)" & @LF
    $s &= "res.net.down.short=Réception" & @LF
    $s &= "res.disk.name=Partage : %1 (blocs de %2)" & @LF
    $s &= "res.drive.name=Lecteur : %1 (blocs de %2)" & @LF
    $s &= "extra.ping=min %1 / max %2 · pertes %3 %" & @LF
    $s &= "extra.udp=Gigue %1 · pertes %2 %" & @LF
    $s &= "extra.streams=%1 flux · %2 s" & @LF
    $s &= "extra.disk=%1 IOPS · latence moy. %2" & @LF
    $s &= "csv.header=RunID;Time;Computer;Target;IP;Share;Kind;Test;ShortName;Mbit_s;MB_s;IOPS;Latency_ms;P1;P2;P3;P4;Extra;Rating;Percent;Link_Mbit;Adapter;Expected_Mbit;Expected_Source;Profile;Status;Error;Command" & @LF
    $s &= "chart.nodata.title=Aucune mesure pour l'instant" & @LF
    $s &= "chart.nodata.text=Saisissez une cible, choisissez l'étendue et cliquez sur « Démarrer la mesure ». Les résultats sont comparés à 10 Mbit/s, 100 Mbit/s, 1 Gbit/s, 10 Gbit/s, 40 Gbit/s et aux niveaux multi-gig." & @LF
    $s &= "chart.target=Cible : %1" & @LF
    $s &= "chart.localtest=Test de lecteur local" & @LF
    $s &= "chart.profile=Profil : %1" & @LF
    $s &= "chart.adapter=Carte locale : %1" & @LF
    $s &= "chart.adapter.unknown=Carte locale : %1 (vitesse inconnue)" & @LF
    $s &= "chart.expected=Attendu : %1 (%2, net ≈ %3)" & @LF
    $s &= "log.expected.changed=Débit attendu modifié : %1 – évaluation recalculée." & @LF
    $s &= "chart.share=Partage : %1" & @LF
    $s &= "chart.best=Meilleur débit" & @LF
    $s &= "chart.novalue=pas encore de valeur de débit" & @LF
    $s &= "chart.rating=Évaluation" & @LF
    $s &= "chart.nodata=Aucune donnée" & @LF
    $s &= "chart.pctexp=%1 % de l'attente" & @LF
    $s &= "chart.level=Niveau : %1" & @LF
    $s &= "chart.upload=Envoi %1" & @LF
    $s &= "chart.download=Réception %1" & @LF
    $s &= "chart.ping=Ping moy. %1" & @LF
    $s &= "chart.pingerr=Ping : %1" & @LF
    $s &= "chart.morenotes=… autres remarques dans le rapport" & @LF
    $s &= "chart.nonotes=Aucun problème détecté." & @LF
    $s &= "chart.compare=Comparaison avec les débits réseau courants" & @LF
    $s &= "chart.logscale=échelle log." & @LF
    $s &= "chart.novalues=Pas encore de valeurs de débit." & @LF
    $s &= "chart.skip.1=non mesuré – aucun serveur iperf3 joignable" & @LF
    $s &= "chart.skip.2=non mesuré – iperf3.exe introuvable" & @LF
    $s &= "chart.error=Erreur : %1" & @LF
    $s &= "chart.legend.random=Accès aléatoire" & @LF
    $s &= "chart.legend.expected=Attendu" & @LF
    $s &= "rep.title=Test de connexion" & @LF
    $s &= "rep.time=Date" & @LF
    $s &= "rep.computer=Ordinateur" & @LF
    $s &= "rep.target=Cible" & @LF
    $s &= "rep.share=Partage" & @LF
    $s &= "rep.sharedrive=Partage / lecteur" & @LF
    $s &= "rep.adapter=Carte réseau" & @LF
    $s &= "rep.localadapter=Carte locale" & @LF
    $s &= "rep.speedunknown=vitesse inconnue" & @LF
    $s &= "rep.expected=Attendu" & @LF
    $s &= "rep.expectedlink=Liaison attendue" & @LF
    $s &= "rep.expectedval=%1 (%2) – TCP net ≈ %3" & @LF
    $s &= "rep.profile=Profil" & @LF
    $s &= "rep.status=Statut" & @LF
    $s &= "rep.profilestatus=Profil / statut" & @LF
    $s &= "rep.duration=Durée" & @LF
    $s &= "rep.level=Niveau" & @LF
    $s &= "rep.notmeasured=non mesuré" & @LF
    $s &= "rep.error=Erreur" & @LF
    $s &= "rep.avg=moy." & @LF
    $s &= "rep.notes=Remarques" & @LF
    $s &= "rep.localdrive=lecteur local" & @LF
    $s &= "rep.createdwith=créé avec" & @LF
    $s &= "rep.facts=Informations clés" & @LF
    $s &= "rep.chart=Diagramme" & @LF
    $s &= "rep.results=Résultats" & @LF
    $s &= "rep.col.test=Test" & @LF
    $s &= "rep.col.throughput=Débit" & @LF
    $s &= "rep.col.share=Part de l'attente" & @LF
    $s &= "rep.col.rating=Évaluation" & @LF
    $s &= "rep.col.details=Détails" & @LF
    $s &= "rep.norating=non évalué" & @LF
    $s &= "rep.col.standard=Norme" & @LF
    $s &= "rep.col.nominal=Nominal" & @LF
    $s &= "rep.col.net=TCP net (≈ %1 %)" & @LF
    $s &= "rep.col.best=Meilleur résultat" & @LF
    $s &= "rep.reached=atteint (%1 %)" & @LF
    $s &= "rep.exceeded=nettement dépassé" & @LF
    $s &= "rep.nethint=Les valeurs nettes tiennent compte du surcoût Ethernet, IP et TCP (MTU 1500). La comparaison utilise le meilleur débit de cette mesure." & @LF
    $s &= "rep.params=Paramètres de mesure" & @LF
    $s &= "rep.param.iperf=Durée %1 s, montée en charge ignorée %2 s, %3 flux parallèle(s), protocole %4, port %5" & @LF
    $s &= "rep.param.disk1=Fichier de test %1 Mo, durée %2 s + %3 s de préchauffage" & @LF
    $s &= "rep.param.disk2=séquentiel %1 Ko × file %2 × %3 thread(s), aléatoire %4 Ko × file %5 × %6 thread(s)" & @LF
    $s &= "rep.version=Version de %1" & @LF
    $s &= "rep.commands=Commandes utilisées" & @LF
    $s &= "rep.paramhint=Remarque : les paramètres correspondent aux réglages actuels. Pour les mesures chargées depuis l'historique, ils peuvent différer – les lignes de commande font foi." & @LF
    $s &= "rep.tools=Outils de mesure" & @LF
    $s &= "log.app.start=%1 démarré. Dossier de données : %2" & @LF
    $s &= "log.portable=portable" & @LF
    $s &= "log.language=Langue : %1" & @LF
    $s &= "ui.status.cancelreq=Annulation demandée …" & @LF
    $s &= "ui.msg.saved=Paramètres enregistrés :" & @LF
    $s &= "ui.msg.reset=Rétablir tous les paramètres par défaut ?\n(Les saisies de la page « Mesure », les chemins des programmes et la langue sont conservés.)" & @LF
    $s &= "ui.msg.nohistory=Il n'y a pas encore d'historique." & @LF
    $s &= "ui.msg.nologfile=Aucun fichier journal n'existe encore.\nActivez l'option « Écrire aussi le journal dans un fichier »." & @LF
    $s &= "ui.docfile=docs\Manual.fr.md" & @LF
    $s &= "log.server.ended=Le serveur iperf3 s'est arrêté." & @LF
    $s &= "ui.msg.exitrunning=Une mesure est en cours. L'annuler et quitter ?" & @LF
    $s &= "ui.notfound=introuvable" & @LF
    $s &= "ui.wintitle=vérifier la vitesse de connexion" & @LF
    $s &= "ui.subtitle=Mesurer et comparer la vitesse du réseau et des partages" & @LF
    $s &= "ui.server.start=Démarrer ce PC comme serveur iperf3" & @LF
    $s &= "ui.server.tip=Démarre 'iperf3 -s' dans une fenêtre de console pour que d'autres ordinateurs (p. ex. avec CCNetSpeedCheck) puissent mesurer vers ce PC.\nUn nouveau clic arrête le serveur." & @LF
    $s &= "ui.tab.measure=Mesure" & @LF
    $s &= "ui.tab.settings=Paramètres" & @LF
    $s &= "ui.tab.history=Historique" & @LF
    $s &= "ui.tab.log=Journal" & @LF
    $s &= "ui.tab.info=À propos" & @LF
    $s &= "ui.grp.target=Cible" & @LF
    $s &= "ui.lbl.host=Cible (nom d'hôte, adresse IPv4 ou IPv6) :" & @LF
    $s &= "ui.tip.host=Appareil à mesurer – p. ex. NAS ou serveur. Ping, iperf3 et la mesure du partage portent tous sur cette cible.\nAdresses IPv6 aussi avec index de zone (fe80::1%12) ou entre crochets." & @LF
    $s &= "ui.btn.check=Vérifier" & @LF
    $s &= "ui.tip.check=Vérification rapide de la résolution de nom, du ping, de la carte locale, du port iperf3 et du partage" & @LF
    $s &= "ui.chk.iperf=Débit réseau (iperf3, facultatif)" & @LF
    $s &= "ui.tip.iperf=Mesure le débit réseau pur (envoi et réception) avec iperf3.\nFacultatif : un serveur iperf3 doit tourner sur l'appareil ('iperf3 -s').\nS'il n'est pas joignable, seule une remarque s'affiche – les autres mesures s'exécutent normalement." & @LF
    $s &= "ui.lbl.port=Port :" & @LF
    $s &= "ui.tip.port=Port TCP/UDP du serveur iperf3 (par défaut 5201)" & @LF
    $s &= "ui.chk.disk=Mesurer le partage sur la cible (DiskSpd)" & @LF
    $s &= "ui.tip.disk=Mesure la vitesse de lecture et d'écriture sur un partage de la cible (\\<cible>\<partage>) – ou sur un lecteur local (D:\Test)." & @LF
    $s &= "ui.cue.share=partage\dossier, p. ex. donnees\test  (local : D:\Test)" & @LF
    $s &= "ui.tip.share=Partage et sous-dossier facultatif sur la cible, p. ex. donnees\speedtest – mesuré : \\<cible>\donnees\speedtest.\nUn chemin collé \\<cible>\… est découpé automatiquement. Un chemin local comme D:\Test mesure un lecteur de ce PC.\nLe droit d'écriture est nécessaire ; le fichier de test est supprimé après la mesure (configurable)." & @LF
    $s &= "ui.tip.browse=Choisir un dossier" & @LF
    $s &= "ui.lbl.user=Utilisateur :" & @LF
    $s &= "ui.cue.optional=facultatif" & @LF
    $s &= "ui.tip.user=Facultatif : utilisateur pour le partage (p. ex. NAS\admin ou DOMAINE\utilisateur).\nVide = session Windows actuelle." & @LF
    $s &= "ui.lbl.pass=Mot de passe :" & @LF
    $s &= "ui.tip.pass=Mot de passe de l'utilisateur indiqué. Il n'est pas enregistré." & @LF
    $s &= "ui.grp.scope=Étendue" & @LF
    $s &= "ui.lbl.ping=Ping / latence :" & @LF
    $s &= "ui.items.yesno=Oui|Non" & @LF
    $s &= "ui.tip.ping=Envoie plusieurs pings et détermine moy./min/max ainsi que les pertes de paquets." & @LF
    $s &= "ui.lbl.profile=Profil :" & @LF
    $s &= "ui.tip.profile=Rapide / Standard / Approfondi définissent la durée, la taille du fichier de test et le nombre de pings.\nPersonnalisé utilise les valeurs de la page « Paramètres »." & @LF
    $s &= "ui.lbl.expected=Débit attendu :" & @LF
    $s &= "ui.hint.expected=Modifiable à tout moment – aussi pendant ou après la mesure ; l'évaluation est recalculée immédiatement." & @LF
    $s &= "ui.exp.auto=Automatique (carte locale)" & @LF
    $s &= "ui.tip.expected=Référence pour l'évaluation (par défaut : 1 Gbit/s).\nAutomatique = vitesse de liaison de la carte réseau utilisée pour joindre la cible.\nModifiable à tout moment – aussi pendant ou après une mesure ; l'évaluation est recalculée immédiatement." & @LF
    $s &= "ui.grp.run=Exécution" & @LF
    $s &= "ui.btn.start=Démarrer la mesure" & @LF
    $s &= "ui.tip.start=Exécute toutes les mesures sélectionnées l'une après l'autre." & @LF
    $s &= "ui.btn.cancel=Annuler" & @LF
    $s &= "ui.status.preparing=Préparation de la mesure …" & @LF
    $s &= "ui.status.ready=Prêt." & @LF
    $s &= "ui.grp.export=Exporter le résultat" & @LF
    $s &= "ui.btn.html=Rapport HTML …" & @LF
    $s &= "ui.tip.html=Rapport avec diagramme, tableau des résultats, remarques et paramètres (un seul fichier)" & @LF
    $s &= "ui.btn.png=Diagramme en PNG …" & @LF
    $s &= "ui.btn.copy=Copier le texte" & @LF
    $s &= "ui.tip.copy=Copier un résumé texte dans le presse-papiers (p. ex. pour tickets ou e-mails)" & @LF
    $s &= "ui.btn.csv=Exporter en CSV …" & @LF
    $s &= "ui.grp.programs=Programmes" & @LF
    $s &= "ui.cue.iperfpath=vide = recherche automatique (tools\iperf3\, tools\, dossier du programme, PATH)" & @LF
    $s &= "ui.tip.iperfpath=Chemin d'iperf3.exe (absolu ou relatif au dossier du programme, %VARIABLES% autorisées).\nLes versions Windows nécessitent généralement cygwin1.dll dans le même dossier." & @LF
    $s &= "ui.tip.choose=Choisir %1" & @LF
    $s &= "ui.btn.version=Vérifier la version" & @LF
    $s &= "ui.tip.iperfversion=Recherche iperf3.exe et l'exécute avec --version" & @LF
    $s &= "ui.btn.download=Téléchargement" & @LF
    $s &= "ui.cue.diskpath=vide = recherche automatique (tools\diskspd\, tools\diskspd\amd64\, tools\, dossier du programme, PATH)" & @LF
    $s &= "ui.tip.diskpath=Chemin de diskspd.exe (adapté à l'architecture Windows : amd64, x86 ou ARM64)." & @LF
    $s &= "ui.tip.diskversion=Recherche diskspd.exe et affiche sa version" & @LF
    $s &= "ui.grp.iperf=iperf3 – débit réseau" & @LF
    $s &= "ui.lbl.iperfdur=Durée par sens (s) :" & @LF
    $s &= "ui.tip.iperfdur=S'applique au profil « Personnalisé » (-t)." & @LF
    $s &= "ui.lbl.omit=Ignorer la montée en charge (s) :" & @LF
    $s &= "ui.tip.omit=Les premières secondes (TCP slow start) ne sont pas comptées (-O). Profil « Personnalisé »." & @LF
    $s &= "ui.lbl.streams=Flux parallèles :" & @LF
    $s &= "ui.tip.streams=Nombre de connexions parallèles (-P). À partir de 1 Gbit/s, 2 à 8 flux sont plus réalistes qu'un seul." & @LF
    $s &= "ui.lbl.directions=Sens :" & @LF
    $s &= "ui.tip.up=Ce PC envoie, l'appareil reçoit." & @LF
    $s &= "ui.tip.down=L'appareil envoie, ce PC reçoit (-R)." & @LF
    $s &= "ui.lbl.protocol=Protocole :" & @LF
    $s &= "ui.tip.protocol=TCP : débit réel avec contrôle de flux.\nUDP : débit d'envoi fixe, fournit gigue et pertes de paquets." & @LF
    $s &= "ui.lbl.udp=UDP Mbit/s :" & @LF
    $s &= "ui.tip.udp=Débit cible UDP total en Mbit/s (réparti sur les flux)." & @LF
    $s &= "ui.lbl.window=Taille de fenêtre TCP (-w) :" & @LF
    $s &= "ui.tip.window=Vide = valeur par défaut du système. Exemples : 256K, 1M, 4M" & @LF
    $s &= "ui.lbl.ctimeout=Délai de connexion (ms, 0 = désactivé) :" & @LF
    $s &= "ui.tip.ctimeout=--connect-timeout (iperf3 3.8 ou plus récent). Mettre 0 pour les versions plus anciennes." & @LF
    $s &= "ui.lbl.extra=Autres paramètres :" & @LF
    $s &= "ui.tip.iperfextra=Transmis tels quels à iperf3 (p. ex. -Z, --dont-fragment, -l 64K)." & @LF
    $s &= "ui.hint.server=Mesures inverses : le bouton « Démarrer ce PC comme serveur iperf3 » dans l'en-tête fait de ce PC le correspondant d'autres ordinateurs." & @LF
    $s &= "ui.grp.diskspd=DiskSpd – partage / lecteur" & @LF
    $s &= "ui.lbl.filesize=Fichier test (Mo) :" & @LF
    $s &= "ui.tip.filesize=Profil « Personnalisé ». Pour les partages, choisir nettement plus grand que la RAM du serveur, sinon c'est son cache qui est mesuré." & @LF
    $s &= "ui.lbl.diskdur=Durée par test (s) :" & @LF
    $s &= "ui.tip.diskdur=Profil « Personnalisé » (-d)." & @LF
    $s &= "ui.lbl.warmup=Préchauffage (s) :" & @LF
    $s &= "ui.tip.warmup=Exécuté avant la mesure et non compté (-W). Profil « Personnalisé »." & @LF
    $s &= "ui.lbl.cache=Cache :" & @LF
    $s &= "ui.tip.cache=-Sh : ni cache Windows ni cache d'écriture (réaliste, par défaut).\n-Su : seul le cache Windows est désactivé.\nPar défaut : avec cache (valeurs souvent irréalistes)." & @LF
    $s &= "ui.lbl.block=Bloc (Ko)" & @LF
    $s &= "ui.lbl.queue=File d'attente" & @LF
    $s &= "ui.lbl.seq=Séquentiel :" & @LF
    $s &= "ui.tip.seqblock=Taille de bloc des tests séquentiels (par défaut 1024 Ko = 1 Mio)" & @LF
    $s &= "ui.tip.queue=E/S en attente par thread (-o)" & @LF
    $s &= "ui.lbl.rnd=Aléatoire :" & @LF
    $s &= "ui.tip.rndblock=Taille de bloc des accès aléatoires (par défaut 4 Ko)" & @LF
    $s &= "ui.lbl.tests=Tests :" & @LF
    $s &= "ui.chk.seqw=Écr. séq." & @LF
    $s &= "ui.tip.seqw=Écriture séquentielle – copie/sauvegarde de gros fichiers" & @LF
    $s &= "ui.chk.seqr=Lect. séq." & @LF
    $s &= "ui.tip.seqr=Lecture séquentielle – ouverture/restauration de gros fichiers" & @LF
    $s &= "ui.chk.rndw=Écr. aléatoire" & @LF
    $s &= "ui.tip.rndw=Petites écritures aléatoires – bases de données, nombreux petits fichiers" & @LF
    $s &= "ui.chk.rndr=Lect. aléatoire" & @LF
    $s &= "ui.tip.rndr=Petites lectures aléatoires" & @LF
    $s &= "ui.chk.random=Écrire des données aléatoires (-Z, contre compression/déduplication)" & @LF
    $s &= "ui.tip.random=Évite des résultats embellis sur les stockages avec compression ou déduplication." & @LF
    $s &= "ui.chk.delete=Supprimer le fichier de test après la mesure" & @LF
    $s &= "ui.tip.delete=Recommandé. Désactiver pour éviter de le recréer lors des mesures suivantes." & @LF
    $s &= "ui.chk.map=Connecter temporairement le chemin UNC comme lecteur pour la mesure" & @LF
    $s &= "ui.tip.map=Connecte temporairement \\serveur\partage à une lettre de lecteur libre et le déconnecte ensuite. Normalement inutile : DiskSpd mesure directement le chemin UNC, et une connexion avec utilisateur/mot de passe fonctionne aussi sans lettre de lecteur." & @LF
    $s &= "ui.tip.diskextra=Transmis tels quels à DiskSpd (p. ex. -g500 pour limiter, -D pour des statistiques par intervalle)." & @LF
    $s &= "ui.grp.general=Ping et général" & @LF
    $s &= "ui.lbl.pingcount=Nombre de pings :" & @LF
    $s &= "ui.tip.custom=Profil « Personnalisé »." & @LF
    $s &= "ui.lbl.pingtimeout=Délai du ping (ms) :" & @LF
    $s &= "ui.tip.pingtimeout=Temps d'attente par ping" & @LF
    $s &= "ui.chk.autohist=Enregistrer automatiquement les résultats dans l'historique" & @LF
    $s &= "ui.tip.autohist=Enregistre chaque mesure terminée dans le fichier d'historique (CSV)." & @LF
    $s &= "ui.chk.openreport=Ouvrir le rapport HTML après l'enregistrement" & @LF
    $s &= "ui.chk.multigig=Afficher les lignes de référence 2,5/5/7,5 Gbit/s (multi-gig)" & @LF
    $s &= "ui.tip.multigig=Niveaux de référence supplémentaires 2,5 Gbit/s, 5 Gbit/s et 7,5 Gbit/s dans le diagramme, le niveau et le rapport" & @LF
    $s &= "ui.chk.csvcomma=CSV avec virgule décimale (Excel français/allemand)" & @LF
    $s &= "ui.tip.csvcomma=Désactivé = point décimal (international)" & @LF
    $s &= "ui.lbl.scale=Échelle du diagramme jusqu'à :" & @LF
    $s &= "ui.items.scale=Automatique|10 Gbit/s|100 Gbit/s (affiche 40 Gbit/s)" & @LF
    $s &= "ui.tip.scale=Automatique : jusqu'à 10 Gbit/s, jusqu'à 100 Gbit/s pour des valeurs ou une attente plus élevées.\n100 Gbit/s : ligne 40 Gbit/s toujours visible, plages inférieures légèrement compressées." & @LF
    $s &= "ui.grp.rating=Évaluation" & @LF
    $s &= "ui.lbl.rexc=« Très bon » à partir de (% de l'attente nette) :" & @LF
    $s &= "ui.lbl.rgood=« Bon » à partir de (%) :" & @LF
    $s &= "ui.lbl.rok=« Moyen » à partir de (%), en dessous « Faible » :" & @LF
    $s &= "ui.lbl.eff=Efficacité TCP nette (% du nominal) :" & @LF
    $s &= "ui.tip.eff=Part du débit nominal restant comme données utiles après le surcoût Ethernet/IP/TCP (MTU 1500 : env. 95 %)." & @LF
    $s &= "ui.hint.rating=Exemple : 1 Gbit/s × 95 % ≈ 950 Mbit/s de débit TCP utile. Une mesure de 810 Mbit/s correspond donc à 85 % (« Très bon »). Les accès aléatoires (IOPS) ne sont pas évalués par rapport à la liaison." & @LF
    $s &= "ui.btn.save=Enregistrer les paramètres" & @LF
    $s &= "ui.tip.save=Écrit tous les paramètres dans le fichier INI (également automatique à la fermeture)." & @LF
    $s &= "ui.btn.revert=Annuler les modifications" & @LF
    $s &= "ui.tip.revert=Recharge les derniers paramètres enregistrés" & @LF
    $s &= "ui.btn.defaults=Par défaut" & @LF
    $s &= "ui.btn.datadir=Dossier de données" & @LF
    $s &= "ui.tip.datadir=Dossier contenant le fichier INI, l'historique et le journal" & @LF
    $s &= "ui.lbl.language=Langue / Language :" & @LF
    $s &= "ui.tip.language=Automatique = langue d'affichage de Windows. Le changement prend effet après le redémarrage du programme.\nAutres langues : fichier lang\<code>.lng à côté du programme." & @LF
    $s &= "ui.lang.auto=Automatique (Windows)" & @LF
    $s &= "ui.hist.columns=Date|Cible|Partage|Test|Résultat|Mo/s|IOPS|Latence|Évaluation|Détails" & @LF
    $s &= "ui.btn.histshow=Afficher la mesure" & @LF
    $s &= "ui.tip.histshow=Charge toutes les valeurs de la mesure sélectionnée dans le diagramme (aussi par double-clic)" & @LF
    $s &= "ui.btn.refresh=Actualiser" & @LF
    $s &= "ui.btn.csvopen=Ouvrir le CSV" & @LF
    $s &= "ui.tip.csvopen=Ouvre le fichier d'historique, p. ex. dans Excel" & @LF
    $s &= "ui.btn.histclear=Effacer l'historique …" & @LF
    $s &= "ui.btn.clear=Effacer" & @LF
    $s &= "ui.btn.savelog=Enregistrer …" & @LF
    $s &= "ui.tip.savelog=Enregistrer le journal comme fichier texte" & @LF
    $s &= "ui.btn.openlog=Ouvrir le fichier journal" & @LF
    $s &= "ui.chk.lograw=Journaliser les sorties brutes (JSON/texte) d'iperf3 et DiskSpd" & @LF
    $s &= "ui.tip.lograw=Utile pour le dépannage" & @LF
    $s &= "ui.chk.logfile=Écrire aussi le journal dans un fichier" & @LF
    $s &= "ui.tip.logfile=Fichier CCNetSpeedCheck.log dans le dossier de données" & @LF
    $s &= "ui.info.version=Version %1" & @LF
    $s &= "ui.info.text=CCNetSpeedCheck vérifie à quelle vitesse un appareil du réseau est réellement joignable :\n\n•  Débit réseau avec iperf3 – envoi et réception, TCP ou UDP, plusieurs flux parallèles (facultatif).\n•  Vitesse de lecture et d'écriture sur un partage ou un lecteur avec Microsoft DiskSpd –\n    séquentielle (gros fichiers) et aléatoire (IOPS, nombreux petits accès).\n•  Latence et pertes de paquets par ping.\n\nTous les débits sont comparés graphiquement aux débits réseau courants 10 Mbit/s, 100 Mbit/s, 1 Gbit/s,\nen option 2,5/5/7,5 Gbit/s, 10 Gbit/s et 40 Gbit/s, et évalués par rapport à la liaison attendue.\n\nPrérequis :\n•  diskspd.exe dans « tools\diskspd » et – en option – iperf3.exe (avec cygwin1.dll) dans « tools\iperf3 », ou un chemin dans les paramètres.\n•  Pour iperf3 : un serveur iperf3 tourne sur l'appareil distant (« iperf3 -s », port 5201) – NAS, serveur Linux ou second PC\n    (le bouton « Démarrer ce PC comme serveur iperf3 » suffit sur celui-ci).\n\nLigne de commande (extrait) :  CCNetSpeedCheck.exe /host=nas01 /share=donnees /profile=quick /run /report=C:\Rapports\nas01.html /exit\nTous les paramètres : CCNetSpeedCheck.exe /? ou le manuel.\n\nLicence : GNU GPL v3 ou ultérieure avec une condition supplémentaire de mention de l'auteur (§7 b) – voir LICENSE et NOTICE.\niperf3 (licence BSD, ESnet/LBNL) et DiskSpd (licence MIT, Microsoft) sont des programmes distincts et ne font pas partie de ce projet." & @LF
    $s &= "ui.btn.web=Page du projet (GitHub)" & @LF
    $s &= "ui.btn.manual=Ouvrir le manuel" & @LF
    $s &= "ui.btn.license=Afficher la licence" & @LF
    $s &= "ui.btn.dl=Télécharger %1" & @LF
    $s &= "ui.info.datadir=Dossier de données : %1" & @LF
    $s &= "ui.tip.range=Plage : %1 – %2" & @LF
    $s &= "ui.pinfo.iperf=iperf3 %1 × %2 s" & @LF
    $s &= "ui.pinfo.disk=DiskSpd %1 × %2 s, %3" & @LF
    $s &= "ui.pinfo.ping=Ping %1×" & @LF
    $s &= "ui.pinfo.none=Aucune mesure sélectionnée." & @LF
    $s &= "ui.pinfo.duration=Durée estimée : env. %1 min" & @LF
    $s &= "ui.pinfo.withfile=(création du fichier de test incluse)" & @LF
    $s &= "ui.time.elapsed=Écoulé %1" & @LF
    $s &= "ui.time.remaining=env. %1 restant" & @LF
    $s &= "ui.err.noselection=Veuillez sélectionner au moins une mesure (ping, iperf3 ou DiskSpd)." & @LF
    $s &= "ui.err.nohost=Veuillez saisir la cible (nom d'hôte, adresse IPv4 ou IPv6)." & @LF
    $s &= "ui.err.noshare=Veuillez saisir le partage sur la cible (p. ex. donnees\test) – ou un chemin local comme D:\Test." & @LF
    $s &= "ui.err.nodirection=Aucun sens sélectionné pour iperf3 (Paramètres → iperf3 → Sens)." & @LF
    $s &= "ui.log.noiperf=iperf3.exe introuvable – le débit réseau est ignoré." & @LF
    $s &= "ui.msg.noiperf=iperf3.exe est introuvable.\n\nCopiez iperf3 (avec cygwin1.dll) dans le sous-dossier « tools\iperf3 » ou indiquez le chemin sous « Paramètres → Programmes ».\n\nContinuer sans la mesure du débit réseau ?" & @LF
    $s &= "ui.log.nodiskspd=diskspd.exe introuvable – la mesure du partage est ignorée." & @LF
    $s &= "ui.msg.nodiskspd=diskspd.exe est introuvable.\n\nCopiez diskspd.exe (ou le dossier DiskSpd extrait) dans le sous-dossier « tools\diskspd » ou indiquez le chemin sous « Paramètres → Programmes ».\n\nContinuer sans la mesure du partage ?" & @LF
    $s &= "ui.err.nothingleft=Il ne reste aucune mesure exécutable." & @LF
    $s &= "ui.err.nosteps=La mesure n'a pas pu être démarrée (aucune étape)." & @LF
    $s &= "ui.status.best=Meilleure valeur : %1 – %2" & @LF
    $s &= "log.report.saved=Rapport enregistré : %1" & @LF
    $s &= "log.report.failed=Le rapport n'a pas pu être enregistré : %1" & @LF
    $s &= "ui.err.nohostcheck=Veuillez d'abord saisir une cible (nom d'hôte, adresse IPv4 ou IPv6)." & @LF
    $s &= "ui.check.title=Vérification de %1" & @LF
    $s &= "ui.check.hint=La vérification ne prend généralement que quelques secondes, jusqu'à environ 30 secondes pour des appareils ou partages injoignables. « Annuler » prend effet après l'étape en cours." & @LF
    $s &= "ui.check.device=Cible : %1" & @LF
    $s &= "ui.check.resolve=Résolution du nom …" & @LF
    $s &= "ui.check.noresolve=Le nom n'a pas pu être résolu (DNS/NetBIOS)." & @LF
    $s &= "ui.check.resolved=Résolu en %1" & @LF
    $s &= "ui.check.ping=Ping vers %1 …" & @LF
    $s &= "ui.check.noping=Ping : pas de réponse (appareil hors ligne ou ICMP bloqué)" & @LF
    $s &= "ui.check.adapter=Détection de la carte réseau locale …" & @LF
    $s &= "ui.check.port=Vérification du port iperf3 %1 …" & @LF
    $s &= "ui.check.portok=Port iperf3 %1 : joignable" & @LF
    $s &= "ui.check.portfail=Port iperf3 %1 : non joignable (facultatif – iperf3 -s non démarré ou pare-feu)" & @LF
    $s &= "ui.check.path=Vérification du chemin : %1 …" & @LF
    $s &= "ui.check.pathok=Chemin joignable : %1" & @LF
    $s &= "ui.check.pathfail=Chemin actuellement non joignable : %1\n        (une authentification peut être nécessaire – elle a lieu lors de la mesure avec utilisateur/mot de passe)" & @LF
    $s &= "ui.check.done=Terminé." & @LF
    $s &= "log.check.canceled=Vérification de %1 annulée." & @LF
    $s &= "log.check=Vérification :" & @LF
    $s &= "ui.check.wintitle=Vérification" & @LF
    $s &= "ui.check.note=Remarque : le serveur iperf3 peut journaliser la vérification du port comme une connexion interrompue." & @LF
    $s &= "ui.wait=Veuillez patienter …" & @LF
    $s &= "ui.dlg.sharefolder=Choisissez le partage ou le dossier sur la cible :" & @LF
    $s &= "ui.filter.exe=Programmes (*.exe)" & @LF
    $s &= "ui.msg.toolnotfound=%1 est introuvable.\n\nRecherché dans : chemin configuré, %2 (préféré), tools\ (sous-dossiers inclus), dossier du programme et PATH.\n\nTéléchargement : %3" & @LF
    $s &= "ui.wait.starting=Démarrage de %1 …" & @LF
    $s &= "ui.msg.nooutput=(aucune sortie – pour iperf3, cygwin1.dll manque peut-être dans le même dossier)" & @LF
    $s &= "ui.msg.toolfound=%1 trouvé :" & @LF
    $s &= "log.server.stopped=Serveur iperf3 arrêté." & @LF
    $s &= "ui.msg.noiperfshort=iperf3.exe est introuvable (Paramètres → Programmes)." & @LF
    $s &= "ui.msg.serverfail=Le serveur iperf3 n'a pas pu être démarré." & @LF
    $s &= "ui.server.stop=Arrêter le serveur iperf3 (port %1)" & @LF
    $s &= "log.server.started=Serveur iperf3 démarré (PID %1, port %2)." & @LF
    $s &= "ui.msg.serverinfo=Le serveur iperf3 tourne de manière invisible en arrière-plan sur le port %1. Ses messages apparaissent sur la page « Journal » ; il s'arrête avec le même bouton.\n\nD'autres ordinateurs peuvent maintenant mesurer vers ce PC (%2, %3).\n\n%4\nLes pare-feu d'autres éditeurs ne sont pas vérifiés." & @LF
    $s &= "ui.msg.noresult=Il n'y a pas encore de résultat.\nEffectuez d'abord une mesure ou affichez-en une depuis l'historique." & @LF
    $s &= "ui.dlg.savehtml=Enregistrer le rapport HTML" & @LF
    $s &= "ui.filter.html=Fichiers HTML (*.html)" & @LF
    $s &= "ui.dlg.savepng=Enregistrer le diagramme" & @LF
    $s &= "ui.filter.png=Images PNG (*.png)" & @LF
    $s &= "log.png.saved=Diagramme enregistré : %1" & @LF
    $s &= "log.png.failed=Le diagramme n'a pas pu être enregistré : %1" & @LF
    $s &= "ui.dlg.savecsv=Exporter en CSV" & @LF
    $s &= "ui.filter.csv=Fichiers CSV (*.csv)" & @LF
    $s &= "log.csv.saved=CSV exporté : %1" & @LF
    $s &= "log.csv.failed=Le fichier CSV n'a pas pu être écrit : %1" & @LF
    $s &= "ui.status.copied=Résumé copié dans le presse-papiers." & @LF
    $s &= "ui.hist.count=%1 valeurs de %2 mesure(s)" & @LF
    $s &= "ui.hist.newest=affichage des %1 plus récentes" & @LF
    $s &= "ui.msg.selectentry=Veuillez d'abord sélectionner une entrée." & @LF
    $s &= "ui.msg.notinhistory=La mesure est introuvable dans l'historique." & @LF
    $s &= "ui.status.fromhist=Affiché : mesure du %1 (depuis l'historique)" & @LF
    $s &= "ui.msg.clearhist=Supprimer définitivement tout l'historique ?" & @LF
    $s &= "log.hist.cleared=Historique effacé." & @LF
    $s &= "ui.msg.clearfail=L'historique n'a pas pu être supprimé." & @LF
    $s &= "ui.dlg.savelog=Enregistrer le journal" & @LF
    $s &= "ui.filter.txt=Fichiers texte (*.txt)" & @LF
    $s &= "ui.file.log=Journal" & @LF
    $s &= "ui.msg.writefail=Le fichier n'a pas pu être écrit." & @LF
    $s &= "ui.cmd.title=Ligne de commande" & @LF
    $s &= "ui.cmd.help=CCNetSpeedCheck.exe [options]\n\n/host=<nom|IP>        Cible (nom d'hôte, IPv4 ou IPv6)\n/share=<chemin>       Partage sur la cible (p. ex. donnees\test) ou chemin local\n/user=<utilisateur>   Utilisateur pour le partage\n/pass=<mot de passe>  Mot de passe (attention : visible dans la liste des processus)\n/port=<n>             Port iperf3 (par défaut 5201)\n/profile=<quick|standard|thorough|custom>\n/expected=<Mbit/s>    Liaison attendue (0 = automatique)\n/ip=<auto|4|6|both>   Adresse (nom d'hôte)\n/lang=<auto|de|en|fr|es|it|pl|nl>  Langue de l'interface\n/ping /noping  /iperf /noiperf  /disk /nodisk  /tcp /udp\n/run                  Démarrer la mesure immédiatement\n/report=<fichier.html>  Enregistrer le rapport HTML après la mesure\n/csv=<fichier.csv>    Ajouter les résultats au fichier CSV\n/exit                 Quitter après la mesure (seulement avec /run)\n\nCodes de sortie : 0 = OK, 1 = au moins une mesure en échec, 2 = annulé, 3 = saisie non valide" & @LF
    $s &= "ui.msg.restart=La nouvelle langue sera utilisée après le redémarrage du programme.\n\nRedémarrer maintenant ?" & @LF
    $s &= "log.hist.saved=Résultats enregistrés dans l'historique : %1" & @LF
    $s &= "log.hist.failed=L'historique n'a pas pu être écrit : %1" & @LF
    $s &= "log.cfg.failed=Les paramètres n'ont pas pu être entièrement enregistrés : %1" & @LF
    $s &= "ui.lbl.addr=Adresse :" & @LF
    $s &= "ui.items.addr=Automatique (Windows choisit)|IPv4 uniquement|IPv6 uniquement|IPv4 puis IPv6" & @LF
    $s &= "ui.tip.addr=Uniquement pour un nom d'hôte : quelle adresse de la cible est utilisée.\nAutomatique = comme Windows lors d'une copie.\nAvec un choix fixe, la mesure passe par l'adresse IP (partage alors via authentification NTLM).\n« IPv4 puis IPv6 » mesure tout deux fois et affiche les deux résultats côte à côte." & @LF
    $s &= "ui.cue.pass=non enregistré" & @LF
    $s &= "ui.err.othershare=Le chemin %1 se trouve sur un autre serveur que la cible %2.\nVeuillez saisir uniquement le partage (p. ex. donnees\test) – il est automatiquement rattaché à la cible." & @LF
    $s &= "ui.err.nofamily=Aucune adresse %2 trouvée pour %1.\nVeuillez faire un autre choix sous « Adresse »." & @LF
    $s &= "ui.check.nofamily=Aucune adresse %1 trouvée" & @LF
    $s &= "log.family.missing=Il n'existe aucune adresse %2 pour %1." & @LF
    $s &= "log.family.single=%1 n'a qu'une adresse %2 – seule celle-ci est mesurée." & @LF
    $s &= "ui.fw.blocked=Le pare-feu Windows est actif (profil : %1) et aucune règle n'autorise les connexions entrantes vers iperf3 sur le port %2. Les autres ordinateurs ne pourraient alors pas joindre ce PC.\n\nCréer maintenant des règles de pare-feu pour iperf3 (TCP et UDP, port %2, uniquement pour iperf3.exe) ?\nDes droits d'administrateur sont nécessaires." & @LF
    $s &= "ui.fw.created=Règles de pare-feu pour iperf3 (port %1) créées." & @LF
    $s &= "ui.fw.failed=Les règles de pare-feu n'ont pas pu être créées (annulé ou pas de droits d'administrateur). Le serveur est tout de même démarré." & @LF
    $s &= "fw.profile.1=Domaine" & @LF
    $s &= "fw.profile.2=Privé" & @LF
    $s &= "fw.profile.4=Public" & @LF
    $s &= "fw.state.0=Pare-feu Windows : les connexions entrantes vers iperf3 sont autorisées." & @LF
    $s &= "fw.state.1=Pare-feu Windows : désactivé pour le profil réseau actif." & @LF
    $s &= "fw.state.2=Pare-feu Windows : les connexions entrantes vers iperf3 sont bloquées – les autres ordinateurs ne joindront probablement pas le serveur." & @LF
    $s &= "fw.state.3=Pare-feu Windows : l'état n'a pas pu être déterminé." & @LF
    Return $s
EndFunc   ;==>_LangData_fr

Func _LangData_it()
    Local $s = ""
    $s &= "@Code=it" & @LF
    $s &= "@Name=Italiano" & @LF
    $s &= "@LangIds=10" & @LF
    $s &= "@Decimal=," & @LF
    $s &= "@Thousands=." & @LF
    $s &= "@DateFormat=dd/MM/yyyy" & @LF
    $s &= "rate.0=–" & @LF
    $s &= "rate.1=Scarso" & @LF
    $s &= "rate.2=Sufficiente" & @LF
    $s &= "rate.3=Buono" & @LF
    $s &= "rate.4=Ottimo" & @LF
    $s &= "expsrc.manual=preimpostato" & @LF
    $s &= "expsrc.adapter=scheda locale" & @LF
    $s &= "expsrc.estimated=stimato" & @LF
    $s &= "expsrc.unknown=sconosciuto" & @LF
    $s &= "ref.name.10=Ethernet" & @LF
    $s &= "ref.name.100=Fast Ethernet" & @LF
    $s &= "ref.name.1000=Gigabit Ethernet" & @LF
    $s &= "ref.name.2500=2,5 Gigabit Ethernet" & @LF
    $s &= "ref.name.5000=5 Gigabit Ethernet" & @LF
    $s &= "ref.name.7500=Livello 7,5 Gbit/s" & @LF
    $s &= "ref.name.10000=10 Gigabit Ethernet" & @LF
    $s &= "ref.name.40000=40 Gigabit Ethernet" & @LF
    $s &= "ref.std.intermediate=livello intermedio" & @LF
    $s &= "class.below=sotto %1 – %2 % di %1" & @LF
    $s &= "class.top=%1 raggiunto" & @LF
    $s &= "class.reached=%1 raggiunto – %2 % di %3" & @LF
    $s &= "note.bottleneck=I risultati corrispondono quasi esattamente a %1 – probabilmente un tratto a %1 (switch, uplink, dispositivo remoto) è il limite. Se voluto, impostare «Velocità attesa» su %1." & @LF
    $s &= "note.iperf.noserver=Nessun server iperf3 raggiungibile su %1:%2 – throughput di rete non misurato (facoltativo – avviare «iperf3 -s» sul dispositivo)." & @LF
    $s &= "note.iperf.notool=iperf3.exe non trovato – throughput di rete non misurato (facoltativo, vedere Impostazioni → Programmi)." & @LF
    $s &= "note.failed=%1 misurazione/i non riuscita/e – vedere i dettagli o il registro." & @LF
    $s &= "note.adapterslow=La scheda di rete locale è connessa solo a %1 – così non è possibile raggiungere i %2 attesi." & @LF
    $s &= "note.below=Molto al di sotto delle attese – controllare cavo, porta dello switch, duplex/negoziazione, qualità del Wi-Fi e carico del dispositivo remoto." & @LF
    $s &= "note.above=Il risultato supera il collegamento atteso – probabilmente l'attesa è impostata troppo bassa." & @LF
    $s &= "note.asymmetry=Upload e download differiscono di oltre il 30 % – possibili cause: duplex non corrispondente, driver/offloading, Wi-Fi o carico su un lato." & @LF
    $s &= "note.retransmits=%1: %2 ritrasmissioni TCP – indica perdita di pacchetti o congestione." & @LF
    $s &= "note.udploss=%1: %2 % di pacchetti UDP persi – velocità obiettivo troppo alta o collegamento saturo." & @LF
    $s &= "note.pingloss=Perdita di pacchetti ping: %1 %." & @LF
    $s &= "note.diskslow=La condivisione è molto più lenta della rete – il collo di bottiglia è probabilmente lo storage, la firma/crittografia SMB o l'antivirus." & @LF
    $s &= "log.warn=AVVISO:" & @LF
    $s &= "log.error=ERRORE:" & @LF
    $s &= "log.truncated=[registro troncato]" & @LF
    $s &= "profile.quick=Rapido" & @LF
    $s &= "profile.standard=Standard" & @LF
    $s &= "profile.thorough=Approfondito" & @LF
    $s &= "profile.custom=Personalizzato (impostazioni)" & @LF
    $s &= "cache.0=No cache + write-through (-Sh)" & @LF
    $s &= "cache.1=Senza cache software (-Su)" & @LF
    $s &= "cache.2=Con cache di Windows (predefinito)" & @LF
    $s &= "disk.name.0=Scrittura sequenziale" & @LF
    $s &= "disk.name.1=Lettura sequenziale" & @LF
    $s &= "disk.name.2=Scrittura casuale" & @LF
    $s &= "disk.name.3=Lettura casuale" & @LF
    $s &= "disk.short.0=Scritt. seq." & @LF
    $s &= "disk.short.1=Lett. seq." & @LF
    $s &= "disk.short.2=Scritt. casuale" & @LF
    $s &= "disk.short.3=Lett. casuale" & @LF
    $s &= "disk.err.nodata=DiskSpd non ha trasferito dati." & @LF
    $s &= "disk.err.nooutput=Nessun output DiskSpd utilizzabile: %1" & @LF
    $s &= "disk.err.access=Accesso negato – verificare il permesso di scrittura sulla cartella di destinazione. Originale: %1" & @LF
    $s &= "disk.err.space=Spazio libero insufficiente per il file di test. Originale: %1" & @LF
    $s &= "disk.err.network=Percorso di rete non (più) raggiungibile. Originale: %1" & @LF
    $s &= "disk.err.noresult=DiskSpd non ha restituito alcun risultato." & @LF
    $s &= "iperf.err.nooutput=Nessun output iperf3 utilizzabile ricevuto." & @LF
    $s &= "iperf.err.nothroughput=L'output di iperf3 non contiene alcun valore di throughput." & @LF
    $s &= "iperf.err.refused=Il dispositivo %1 è raggiungibile, ma nessun server iperf3 è in ascolto sulla porta %2 (avviare lì 'iperf3 -s'). Originale: %3" & @LF
    $s &= "iperf.err.noconnect=Nessuna connessione al server iperf3 %1:%2 – 'iperf3 -s' è in esecuzione? Controllare firewall/porta. Originale: %3" & @LF
    $s &= "iperf.err.resolve=Impossibile risolvere il nome '%1'. Originale: %2" & @LF
    $s &= "iperf.err.busy=Il server iperf3 è occupato con un altro test – attendere un momento e misurare di nuovo." & @LF
    $s &= "iperf.err.option=Questa versione di iperf3 non conosce un'opzione (ad es. --connect-timeout richiede 3.8). Disattivare l'opzione nelle impostazioni o aggiornare iperf3. Originale: %1" & @LF
    $s &= "iperf.err.noresult=iperf3 non ha restituito alcun risultato." & @LF
    $s &= "step.netinfo=Risoluzione della destinazione e rilevamento della scheda di rete locale" & @LF
    $s &= "step.ping=Ping / latenza (%1 pacchetti)" & @LF
    $s &= "step.iperf.up=iperf3 upload (questo PC → dispositivo)" & @LF
    $s &= "step.iperf.down=iperf3 download (dispositivo → questo PC)" & @LF
    $s &= "step.map=Preparazione condivisione / unità" & @LF
    $s &= "step.diskspd=DiskSpd: %1 (%2)" & @LF
    $s &= "step.cleanup=Eliminazione del file di test" & @LF
    $s &= "step.unmap=Disconnessione dell'unità" & @LF
    $s &= "status.done=Misurazione completata." & @LF
    $s &= "status.canceled=Misurazione annullata." & @LF
    $s &= "status.creating=creazione del file di test" & @LF
    $s &= "status.ping=Ping %1 / %2" & @LF
    $s &= "runstatus.running=in corso" & @LF
    $s &= "runstatus.done=completata" & @LF
    $s &= "runstatus.canceled=annullata" & @LF
    $s &= "runstatus.history=dalla cronologia" & @LF
    $s &= "log.disk.notests=Nessun test DiskSpd selezionato (Impostazioni → DiskSpd → Test)." & @LF
    $s &= "log.run.start=Misurazione avviata: %1 – destinazione: %2 – profilo: %3" & @LF
    $s &= "log.cancel=Annullamento della misurazione …" & @LF
    $s &= "log.proc.killed=Il processo in esecuzione è stato terminato." & @LF
    $s &= "log.duration=Durata: %1" & @LF
    $s &= "log.hint=Nota:" & @LF
    $s &= "log.command=Comando:" & @LF
    $s &= "log.proc.startfail=Impossibile avviare il processo: %1" & @LF
    $s &= "log.timeout=Timeout dopo %1 s – terminazione del processo." & @LF
    $s &= "log.stdout=Output (stdout)" & @LF
    $s &= "log.stderr=Output di errore (stderr)" & @LF
    $s &= "log.exitcode=Codice di uscita: %1" & @LF
    $s &= "log.localtest=Nessuna destinazione di rete – test locale." & @LF
    $s &= "log.resolvefail=Impossibile risolvere il nome '%1' in un indirizzo IPv4." & @LF
    $s &= "log.resolved=Risolto: %1 → %2" & @LF
    $s &= "log.adapter=Scheda locale: %1 – collegamento %2" & @LF
    $s &= "log.adapter.unknown=Velocità di collegamento della scheda locale sconosciuta (codice %1)" & @LF
    $s &= "log.ping=Ping: media %1, %2" & @LF
    $s &= "log.result=Risultato: %1" & @LF
    $s &= "log.mapped=Condivisione %1 connessa temporaneamente come %2." & @LF
    $s &= "log.connected=Connesso a %1 come utente %2." & @LF
    $s &= "log.freespace=Spazio libero sulla destinazione: %1 GB" & @LF
    $s &= "log.testfile=File di test: %1 (%2 MB)" & @LF
    $s &= "log.testfile.kept=File di test mantenuto: %1" & @LF
    $s &= "log.testfile.deleted=File di test eliminato: %1" & @LF
    $s &= "log.testfile.delfail=Impossibile eliminare il file di test: %1" & @LF
    $s &= "log.unmapped=Unità %1 disconnessa." & @LF
    $s &= "log.unmapfail=Impossibile disconnettere l'unità %1." & @LF
    $s &= "log.disconnected=Connessione a %1 chiusa." & @LF
    $s &= "skip.notool=iperf3.exe non trovato (Impostazioni → Programmi) – throughput di rete non misurato." & @LF
    $s &= "skip.noserver=Nessun server iperf3 raggiungibile su %1:%2 – throughput di rete non misurato." & @LF
    $s &= "err.iperf.start=Impossibile avviare iperf3." & @LF
    $s &= "err.iperf.timeout=Timeout – iperf3 è stato terminato." & @LF
    $s &= "err.skipped=Saltato: %1" & @LF
    $s &= "err.diskspd.notfound=diskspd.exe non trovato (Impostazioni → Programmi)." & @LF
    $s &= "err.diskspd.start=Impossibile avviare DiskSpd." & @LF
    $s &= "err.diskspd.timeout=Timeout – DiskSpd è stato terminato." & @LF
    $s &= "err.ping.noreply=Nessuna risposta – dispositivo offline o ICMP (ping) bloccato da un firewall." & @LF
    $s &= "err.disk.nopath=Nessun percorso indicato per la condivisione / l'unità." & @LF
    $s &= "err.disk.map=Impossibile connettere la condivisione %1: %2" & @LF
    $s &= "err.disk.login=Accesso a %1 non riuscito: %2" & @LF
    $s &= "err.disk.nodir=La cartella di destinazione '%1' non è raggiungibile o non esiste." & @LF
    $s &= "err.disk.space=Spazio libero insufficiente sulla destinazione (%1 MB liberi, %2 MB necessari). Scegliere un file di test più piccolo." & @LF
    $s &= "err.disk.nowrite=Nessun permesso di scrittura nella cartella di destinazione '%1'." & @LF
    $s &= "err.disk.create=Impossibile creare il file di test (%1)" & @LF
    $s &= "map.err.2=Accesso negato." & @LF
    $s &= "map.err.3=Lettera di unità già in uso." & @LF
    $s &= "map.err.4=Lettera di unità non valida." & @LF
    $s &= "map.err.5=Condivisione non trovata o non valida." & @LF
    $s &= "map.err.6=Password errata." & @LF
    $s &= "map.err.1219=Esiste già una connessione a questo server con credenziali diverse (errore 1219). Misurare senza utente/password o chiudere la connessione esistente (net use)." & @LF
    $s &= "map.err.53=Percorso di rete non trovato (errore 53)." & @LF
    $s &= "map.err.67=Nome di rete non trovato (errore 67)." & @LF
    $s &= "map.err.1326=Accesso non riuscito – nome utente o password errati (errore 1326)." & @LF
    $s &= "map.err.86=Password errata (errore 86)." & @LF
    $s &= "map.err.ext5=Accesso negato (errore 5)." & @LF
    $s &= "map.err.win=Errore di Windows %1: %2" & @LF
    $s &= "map.err.unknown=Errore sconosciuto (%1)." & @LF
    $s &= "res.ping.name=Ping / latenza" & @LF
    $s &= "res.ping.short=Ping" & @LF
    $s &= "res.net.up=Rete upload (questo PC → dispositivo)" & @LF
    $s &= "res.net.up.short=Upload" & @LF
    $s &= "res.net.down=Rete download (dispositivo → questo PC)" & @LF
    $s &= "res.net.down.short=Download" & @LF
    $s &= "res.disk.name=Condivisione: %1 (blocchi da %2)" & @LF
    $s &= "res.drive.name=Unità: %1 (blocchi da %2)" & @LF
    $s &= "extra.ping=min %1 / max %2 · persi %3 %" & @LF
    $s &= "extra.udp=Jitter %1 · persi %2 %" & @LF
    $s &= "extra.streams=%1 flusso/i · %2 s" & @LF
    $s &= "extra.disk=%1 IOPS · latenza media %2" & @LF
    $s &= "csv.header=RunID;Time;Computer;Target;IP;Share;Kind;Test;ShortName;Mbit_s;MB_s;IOPS;Latency_ms;P1;P2;P3;P4;Extra;Rating;Percent;Link_Mbit;Adapter;Expected_Mbit;Expected_Source;Profile;Status;Error;Command" & @LF
    $s &= "chart.nodata.title=Nessuna misurazione" & @LF
    $s &= "chart.nodata.text=Inserire una destinazione, scegliere l'ambito e fare clic su «Avvia misurazione». I risultati vengono confrontati con 10 Mbit/s, 100 Mbit/s, 1 Gbit/s, 10 Gbit/s, 40 Gbit/s e i livelli multi-gig." & @LF
    $s &= "chart.target=Destinazione: %1" & @LF
    $s &= "chart.localtest=Test di unità locale" & @LF
    $s &= "chart.profile=Profilo: %1" & @LF
    $s &= "chart.adapter=Scheda locale: %1" & @LF
    $s &= "chart.adapter.unknown=Scheda locale: %1 (velocità sconosciuta)" & @LF
    $s &= "chart.expected=Atteso: %1 (%2, netto ≈ %3)" & @LF
    $s &= "log.expected.changed=Velocità attesa modificata: %1 – valutazione ricalcolata." & @LF
    $s &= "chart.share=Condivisione: %1" & @LF
    $s &= "chart.best=Miglior throughput" & @LF
    $s &= "chart.novalue=ancora nessun valore di throughput" & @LF
    $s &= "chart.rating=Valutazione" & @LF
    $s &= "chart.nodata=Nessun dato" & @LF
    $s &= "chart.pctexp=%1 % dell'atteso" & @LF
    $s &= "chart.level=Livello: %1" & @LF
    $s &= "chart.upload=Upload %1" & @LF
    $s &= "chart.download=Download %1" & @LF
    $s &= "chart.ping=Ping medio %1" & @LF
    $s &= "chart.pingerr=Ping: %1" & @LF
    $s &= "chart.morenotes=… altre note nel report" & @LF
    $s &= "chart.nonotes=Nessun problema rilevato." & @LF
    $s &= "chart.compare=Confronto con le velocità di rete comuni" & @LF
    $s &= "chart.logscale=scala log." & @LF
    $s &= "chart.novalues=Ancora nessun valore di throughput." & @LF
    $s &= "chart.skip.1=non misurato – nessun server iperf3 raggiungibile" & @LF
    $s &= "chart.skip.2=non misurato – iperf3.exe non trovato" & @LF
    $s &= "chart.error=Errore: %1" & @LF
    $s &= "chart.legend.random=Accesso casuale" & @LF
    $s &= "chart.legend.expected=Atteso" & @LF
    $s &= "rep.title=Test di connessione" & @LF
    $s &= "rep.time=Data" & @LF
    $s &= "rep.computer=Computer" & @LF
    $s &= "rep.target=Destinazione" & @LF
    $s &= "rep.share=Condivisione" & @LF
    $s &= "rep.sharedrive=Condivisione / unità" & @LF
    $s &= "rep.adapter=Scheda" & @LF
    $s &= "rep.localadapter=Scheda locale" & @LF
    $s &= "rep.speedunknown=velocità sconosciuta" & @LF
    $s &= "rep.expected=Atteso" & @LF
    $s &= "rep.expectedlink=Collegamento atteso" & @LF
    $s &= "rep.expectedval=%1 (%2) – TCP netto ≈ %3" & @LF
    $s &= "rep.profile=Profilo" & @LF
    $s &= "rep.status=Stato" & @LF
    $s &= "rep.profilestatus=Profilo / stato" & @LF
    $s &= "rep.duration=Durata" & @LF
    $s &= "rep.level=Livello" & @LF
    $s &= "rep.notmeasured=non misurato" & @LF
    $s &= "rep.error=Errore" & @LF
    $s &= "rep.avg=media" & @LF
    $s &= "rep.notes=Note" & @LF
    $s &= "rep.localdrive=unità locale" & @LF
    $s &= "rep.createdwith=creato con" & @LF
    $s &= "rep.facts=Dati principali" & @LF
    $s &= "rep.chart=Grafico" & @LF
    $s &= "rep.results=Risultati" & @LF
    $s &= "rep.col.test=Test" & @LF
    $s &= "rep.col.throughput=Throughput" & @LF
    $s &= "rep.col.share=Quota dell'atteso" & @LF
    $s &= "rep.col.rating=Valutazione" & @LF
    $s &= "rep.col.details=Dettagli" & @LF
    $s &= "rep.norating=non valutato" & @LF
    $s &= "rep.col.standard=Standard" & @LF
    $s &= "rep.col.nominal=Nominale" & @LF
    $s &= "rep.col.net=TCP netto (≈ %1 %)" & @LF
    $s &= "rep.col.best=Miglior risultato" & @LF
    $s &= "rep.reached=raggiunto (%1 %)" & @LF
    $s &= "rep.exceeded=nettamente superato" & @LF
    $s &= "rep.nethint=I valori netti tengono conto dell'overhead Ethernet, IP e TCP (MTU 1500). Il confronto usa il miglior throughput di questa misurazione." & @LF
    $s &= "rep.params=Parametri di misura" & @LF
    $s &= "rep.param.iperf=Durata %1 s, avvio ignorato %2 s, %3 flusso/i parallelo/i, protocollo %4, porta %5" & @LF
    $s &= "rep.param.disk1=File di test %1 MB, durata %2 s + %3 s di riscaldamento" & @LF
    $s &= "rep.param.disk2=sequenziale %1 KB × coda %2 × %3 thread, casuale %4 KB × coda %5 × %6 thread" & @LF
    $s &= "rep.version=Versione di %1" & @LF
    $s &= "rep.commands=Comandi utilizzati" & @LF
    $s &= "rep.paramhint=Nota: i parametri si riferiscono alle impostazioni attuali. Per le misurazioni caricate dalla cronologia possono essere diversi – fanno fede le righe di comando." & @LF
    $s &= "rep.tools=Strumenti di misura" & @LF
    $s &= "log.app.start=%1 avviato. Cartella dati: %2" & @LF
    $s &= "log.portable=portatile" & @LF
    $s &= "log.language=Lingua: %1" & @LF
    $s &= "ui.status.cancelreq=Annullamento richiesto …" & @LF
    $s &= "ui.msg.saved=Impostazioni salvate:" & @LF
    $s &= "ui.msg.reset=Ripristinare tutte le impostazioni ai valori predefiniti?\n(Le voci della pagina «Misurazione», i percorsi dei programmi e la lingua vengono mantenuti.)" & @LF
    $s &= "ui.msg.nohistory=Non esiste ancora una cronologia." & @LF
    $s &= "ui.msg.nologfile=Non esiste ancora un file di registro.\nAttivare l'opzione «Scrivi il registro anche su file»." & @LF
    $s &= "ui.docfile=docs\Manual.it.md" & @LF
    $s &= "log.server.ended=Il server iperf3 è terminato." & @LF
    $s &= "ui.msg.exitrunning=È in corso una misurazione. Annullarla e uscire?" & @LF
    $s &= "ui.notfound=non trovato" & @LF
    $s &= "ui.wintitle=verifica della velocità di connessione" & @LF
    $s &= "ui.subtitle=Misurare e confrontare la velocità di rete e delle condivisioni" & @LF
    $s &= "ui.server.start=Avvia questo PC come server iperf3" & @LF
    $s &= "ui.server.tip=Avvia 'iperf3 -s' in una finestra della console, così altri computer (ad es. con CCNetSpeedCheck) possono misurare verso questo PC.\nUn nuovo clic arresta il server." & @LF
    $s &= "ui.tab.measure=Misurazione" & @LF
    $s &= "ui.tab.settings=Impostazioni" & @LF
    $s &= "ui.tab.history=Cronologia" & @LF
    $s &= "ui.tab.log=Registro" & @LF
    $s &= "ui.tab.info=Informazioni" & @LF
    $s &= "ui.grp.target=Destinazione" & @LF
    $s &= "ui.lbl.host=Destinazione (nome host, indirizzo IPv4 o IPv6):" & @LF
    $s &= "ui.tip.host=Dispositivo da misurare – ad es. NAS o server. Ping, iperf3 e la misurazione della condivisione si riferiscono tutti a questa destinazione.\nIndirizzi IPv6 anche con indice di zona (fe80::1%12) o tra parentesi quadre." & @LF
    $s &= "ui.btn.check=Verifica" & @LF
    $s &= "ui.tip.check=Verifica rapida di risoluzione dei nomi, ping, scheda locale, porta iperf3 e condivisione" & @LF
    $s &= "ui.chk.iperf=Throughput di rete (iperf3, facoltativo)" & @LF
    $s &= "ui.tip.iperf=Misura il throughput di rete puro (upload e download) con iperf3.\nFacoltativo: sul dispositivo deve essere in esecuzione un server iperf3 ('iperf3 -s').\nSe non è raggiungibile, viene mostrata solo una nota – le altre misurazioni proseguono normalmente." & @LF
    $s &= "ui.lbl.port=Porta:" & @LF
    $s &= "ui.tip.port=Porta TCP/UDP del server iperf3 (predefinita 5201)" & @LF
    $s &= "ui.chk.disk=Misura condivisione sulla destinazione (DiskSpd)" & @LF
    $s &= "ui.tip.disk=Misura la velocità di lettura e scrittura su una condivisione della destinazione (\\<destinazione>\<condivisione>) – o su un'unità locale (D:\Test)." & @LF
    $s &= "ui.cue.share=condivisione\cartella, ad es. dati\test  (locale: D:\Test)" & @LF
    $s &= "ui.tip.share=Condivisione e sottocartella facoltativa sulla destinazione, ad es. dati\speedtest – viene misurato \\<destinazione>\dati\speedtest.\nUn percorso incollato \\<destinazione>\… viene suddiviso automaticamente. Un percorso locale come D:\Test misura un'unità di questo PC.\nÈ necessario il permesso di scrittura; il file di test viene eliminato dopo la misurazione (configurabile)." & @LF
    $s &= "ui.tip.browse=Scegli cartella" & @LF
    $s &= "ui.lbl.user=Utente:" & @LF
    $s &= "ui.cue.optional=facoltativo" & @LF
    $s &= "ui.tip.user=Facoltativo: utente per la condivisione (ad es. NAS\admin o DOMINIO\utente).\nVuoto = accesso Windows attuale." & @LF
    $s &= "ui.lbl.pass=Password:" & @LF
    $s &= "ui.tip.pass=Password dell'utente indicato. Non viene salvata." & @LF
    $s &= "ui.grp.scope=Ambito" & @LF
    $s &= "ui.lbl.ping=Ping / latenza:" & @LF
    $s &= "ui.items.yesno=Sì|No" & @LF
    $s &= "ui.tip.ping=Invia diversi ping e determina media/min/max e la perdita di pacchetti." & @LF
    $s &= "ui.lbl.profile=Profilo:" & @LF
    $s &= "ui.tip.profile=Rapido / Standard / Approfondito definiscono durata, dimensione del file di test e numero di ping.\nPersonalizzato usa i valori della pagina «Impostazioni»." & @LF
    $s &= "ui.lbl.expected=Velocità attesa:" & @LF
    $s &= "ui.hint.expected=Modificabile in qualsiasi momento – anche durante o dopo la misurazione; la valutazione viene ricalcolata subito." & @LF
    $s &= "ui.exp.auto=Automatica (scheda locale)" & @LF
    $s &= "ui.tip.expected=Riferimento per la valutazione (predefinito: 1 Gbit/s).\nAutomatica = velocità di collegamento della scheda di rete usata per raggiungere la destinazione.\nModificabile in qualsiasi momento – anche durante o dopo una misurazione; la valutazione viene ricalcolata subito." & @LF
    $s &= "ui.grp.run=Esecuzione" & @LF
    $s &= "ui.btn.start=Avvia misurazione" & @LF
    $s &= "ui.tip.start=Esegue tutte le misurazioni selezionate una dopo l'altra." & @LF
    $s &= "ui.btn.cancel=Annulla" & @LF
    $s &= "ui.status.preparing=Preparazione della misurazione …" & @LF
    $s &= "ui.status.ready=Pronto." & @LF
    $s &= "ui.grp.export=Esporta risultato" & @LF
    $s &= "ui.btn.html=Report HTML …" & @LF
    $s &= "ui.tip.html=Report con grafico, tabella dei risultati, note e parametri (un unico file)" & @LF
    $s &= "ui.btn.png=Grafico come PNG …" & @LF
    $s &= "ui.btn.copy=Copia testo" & @LF
    $s &= "ui.tip.copy=Copia un riepilogo testuale negli appunti (ad es. per ticket o e-mail)" & @LF
    $s &= "ui.btn.csv=Esporta CSV …" & @LF
    $s &= "ui.grp.programs=Programmi" & @LF
    $s &= "ui.cue.iperfpath=vuoto = ricerca automatica (tools\iperf3\, tools\, cartella del programma, PATH)" & @LF
    $s &= "ui.tip.iperfpath=Percorso di iperf3.exe (assoluto o relativo alla cartella del programma, %VARIABILI% consentite).\nLe build per Windows richiedono di solito cygwin1.dll nella stessa cartella." & @LF
    $s &= "ui.tip.choose=Scegli %1" & @LF
    $s &= "ui.btn.version=Verifica versione" & @LF
    $s &= "ui.tip.iperfversion=Trova iperf3.exe e lo esegue con --version" & @LF
    $s &= "ui.btn.download=Pagina di download" & @LF
    $s &= "ui.cue.diskpath=vuoto = ricerca automatica (tools\diskspd\, tools\diskspd\amd64\, tools\, cartella del programma, PATH)" & @LF
    $s &= "ui.tip.diskpath=Percorso di diskspd.exe (adatto all'architettura di Windows: amd64, x86 o ARM64)." & @LF
    $s &= "ui.tip.diskversion=Trova diskspd.exe e ne mostra la versione" & @LF
    $s &= "ui.grp.iperf=iperf3 – throughput di rete" & @LF
    $s &= "ui.lbl.iperfdur=Durata per direzione (s):" & @LF
    $s &= "ui.tip.iperfdur=Vale per il profilo «Personalizzato» (-t)." & @LF
    $s &= "ui.lbl.omit=Ignora l'avvio (s):" & @LF
    $s &= "ui.tip.omit=I primi secondi (TCP slow start) non vengono conteggiati (-O). Profilo «Personalizzato»." & @LF
    $s &= "ui.lbl.streams=Flussi paralleli:" & @LF
    $s &= "ui.tip.streams=Numero di connessioni parallele (-P). Da 1 Gbit/s, 2–8 flussi sono più realistici di uno." & @LF
    $s &= "ui.lbl.directions=Direzioni:" & @LF
    $s &= "ui.tip.up=Questo PC invia, il dispositivo riceve." & @LF
    $s &= "ui.tip.down=Il dispositivo invia, questo PC riceve (-R)." & @LF
    $s &= "ui.lbl.protocol=Protocollo:" & @LF
    $s &= "ui.tip.protocol=TCP: throughput reale con controllo di flusso.\nUDP: velocità di invio fissa, fornisce jitter e perdita di pacchetti." & @LF
    $s &= "ui.lbl.udp=UDP Mbit/s:" & @LF
    $s &= "ui.tip.udp=Velocità obiettivo UDP totale in Mbit/s (ripartita tra i flussi)." & @LF
    $s &= "ui.lbl.window=Dimensione finestra TCP (-w):" & @LF
    $s &= "ui.tip.window=Vuoto = predefinito del sistema operativo. Esempi: 256K, 1M, 4M" & @LF
    $s &= "ui.lbl.ctimeout=Timeout connessione (ms, 0 = off):" & @LF
    $s &= "ui.tip.ctimeout=--connect-timeout (iperf3 3.8 o successivo). Impostare 0 per versioni precedenti." & @LF
    $s &= "ui.lbl.extra=Parametri extra:" & @LF
    $s &= "ui.tip.iperfextra=Passati invariati a iperf3 (ad es. -Z, --dont-fragment, -l 64K)." & @LF
    $s &= "ui.hint.server=Misurazioni inverse: il pulsante «Avvia questo PC come server iperf3» nell'intestazione rende questo PC il punto remoto per altri computer." & @LF
    $s &= "ui.grp.diskspd=DiskSpd – condivisione / unità" & @LF
    $s &= "ui.lbl.filesize=File di test (MB):" & @LF
    $s &= "ui.tip.filesize=Profilo «Personalizzato». Per le condivisioni scegliere molto più della RAM del server, altrimenti si misura la sua cache." & @LF
    $s &= "ui.lbl.diskdur=Durata per test (s):" & @LF
    $s &= "ui.tip.diskdur=Profilo «Personalizzato» (-d)." & @LF
    $s &= "ui.lbl.warmup=Riscaldamento (s):" & @LF
    $s &= "ui.tip.warmup=Eseguito prima della misurazione e non conteggiato (-W). Profilo «Personalizzato»." & @LF
    $s &= "ui.lbl.cache=Cache:" & @LF
    $s &= "ui.tip.cache=-Sh: né cache di Windows né cache di scrittura (realistico, predefinito).\n-Su: solo la cache di Windows disattivata.\nPredefinito: con cache (spesso valori irrealistici)." & @LF
    $s &= "ui.lbl.block=Blocco (KB)" & @LF
    $s &= "ui.lbl.queue=Coda" & @LF
    $s &= "ui.lbl.seq=Sequenziale:" & @LF
    $s &= "ui.tip.seqblock=Dimensione del blocco per i test sequenziali (predefinita 1024 KB = 1 MiB)" & @LF
    $s &= "ui.tip.queue=I/O in sospeso per thread (-o)" & @LF
    $s &= "ui.lbl.rnd=Casuale:" & @LF
    $s &= "ui.tip.rndblock=Dimensione del blocco per gli accessi casuali (predefinita 4 KB)" & @LF
    $s &= "ui.lbl.tests=Test:" & @LF
    $s &= "ui.chk.seqw=Scritt. seq." & @LF
    $s &= "ui.tip.seqw=Scrittura sequenziale – copia/backup di file grandi" & @LF
    $s &= "ui.chk.seqr=Lett. seq." & @LF
    $s &= "ui.tip.seqr=Lettura sequenziale – apertura/ripristino di file grandi" & @LF
    $s &= "ui.chk.rndw=Scritt. casuale" & @LF
    $s &= "ui.tip.rndw=Piccole scritture casuali – database, molti file piccoli" & @LF
    $s &= "ui.chk.rndr=Lett. casuale" & @LF
    $s &= "ui.tip.rndr=Piccole letture casuali" & @LF
    $s &= "ui.chk.random=Scrivi dati casuali (-Z, contro compressione/deduplicazione)" & @LF
    $s &= "ui.tip.random=Evita risultati gonfiati su storage con compressione o deduplicazione." & @LF
    $s &= "ui.chk.delete=Elimina il file di test dopo la misurazione" & @LF
    $s &= "ui.tip.delete=Consigliato. Disattivare per evitare di ricrearlo nelle misurazioni successive." & @LF
    $s &= "ui.chk.map=Connetti temporaneamente il percorso UNC come unità per la misurazione" & @LF
    $s &= "ui.tip.map=Connette temporaneamente \\server\condivisione a una lettera di unità libera e poi la disconnette. Di norma non necessario: DiskSpd misura direttamente il percorso UNC e l'accesso con utente/password funziona anche senza lettera di unità." & @LF
    $s &= "ui.tip.diskextra=Passati invariati a DiskSpd (ad es. -g500 per limitare, -D per statistiche per intervallo)." & @LF
    $s &= "ui.grp.general=Ping e generale" & @LF
    $s &= "ui.lbl.pingcount=Numero di ping:" & @LF
    $s &= "ui.tip.custom=Profilo «Personalizzato»." & @LF
    $s &= "ui.lbl.pingtimeout=Timeout ping (ms):" & @LF
    $s &= "ui.tip.pingtimeout=Tempo di attesa per ping" & @LF
    $s &= "ui.chk.autohist=Salva automaticamente i risultati nella cronologia" & @LF
    $s &= "ui.tip.autohist=Salva ogni misurazione completata nel file di cronologia (CSV)." & @LF
    $s &= "ui.chk.openreport=Apri il report HTML dopo il salvataggio" & @LF
    $s &= "ui.chk.multigig=Mostra le linee di riferimento 2,5/5/7,5 Gbit/s (multi-gig)" & @LF
    $s &= "ui.tip.multigig=Livelli di riferimento aggiuntivi 2,5 Gbit/s, 5 Gbit/s e 7,5 Gbit/s nel grafico, nel livello e nel report" & @LF
    $s &= "ui.chk.csvcomma=CSV con virgola decimale (Excel italiano/tedesco)" & @LF
    $s &= "ui.tip.csvcomma=Off = punto decimale (internazionale)" & @LF
    $s &= "ui.lbl.scale=Scala del grafico fino a:" & @LF
    $s &= "ui.items.scale=Automatica|10 Gbit/s|100 Gbit/s (mostra 40 Gbit/s)" & @LF
    $s &= "ui.tip.scale=Automatica: fino a 10 Gbit/s, fino a 100 Gbit/s con valori o attese più alti.\n100 Gbit/s: linea 40 Gbit/s sempre visibile, intervalli inferiori leggermente compressi." & @LF
    $s &= "ui.grp.rating=Valutazione" & @LF
    $s &= "ui.lbl.rexc=«Ottimo» da (% dell'atteso netto):" & @LF
    $s &= "ui.lbl.rgood=«Buono» da (%):" & @LF
    $s &= "ui.lbl.rok=«Sufficiente» da (%), sotto «Scarso»:" & @LF
    $s &= "ui.lbl.eff=Efficienza TCP netta (% del nominale):" & @LF
    $s &= "ui.tip.eff=Quota della velocità nominale che resta come dati utili dopo l'overhead Ethernet/IP/TCP (MTU 1500: circa 95 %)." & @LF
    $s &= "ui.hint.rating=Esempio: 1 Gbit/s × 95 % ≈ 950 Mbit/s di throughput TCP utile. Un risultato di 810 Mbit/s corrisponde quindi all'85 % («Ottimo»). Gli accessi casuali (IOPS) non vengono valutati rispetto al collegamento." & @LF
    $s &= "ui.btn.save=Salva impostazioni" & @LF
    $s &= "ui.tip.save=Scrive tutte le impostazioni nel file INI (avviene anche automaticamente all'uscita)." & @LF
    $s &= "ui.btn.revert=Annulla modifiche" & @LF
    $s &= "ui.tip.revert=Ricarica le ultime impostazioni salvate" & @LF
    $s &= "ui.btn.defaults=Predefiniti" & @LF
    $s &= "ui.btn.datadir=Apri cartella dati" & @LF
    $s &= "ui.tip.datadir=Cartella con file INI, cronologia e registro" & @LF
    $s &= "ui.lbl.language=Lingua / Language:" & @LF
    $s &= "ui.tip.language=Automatica = lingua di visualizzazione di Windows. La modifica ha effetto dopo il riavvio del programma.\nAltre lingue: file lang\<codice>.lng accanto al programma." & @LF
    $s &= "ui.lang.auto=Automatica (Windows)" & @LF
    $s &= "ui.hist.columns=Data|Destinazione|Condivisione|Test|Risultato|MB/s|IOPS|Latenza|Valutazione|Dettagli" & @LF
    $s &= "ui.btn.histshow=Mostra misurazione" & @LF
    $s &= "ui.tip.histshow=Carica tutti i valori della misurazione selezionata nel grafico (anche con doppio clic)" & @LF
    $s &= "ui.btn.refresh=Aggiorna" & @LF
    $s &= "ui.btn.csvopen=Apri CSV" & @LF
    $s &= "ui.tip.csvopen=Apre il file di cronologia, ad es. in Excel" & @LF
    $s &= "ui.btn.histclear=Cancella cronologia …" & @LF
    $s &= "ui.btn.clear=Svuota" & @LF
    $s &= "ui.btn.savelog=Salva …" & @LF
    $s &= "ui.tip.savelog=Salva il registro come file di testo" & @LF
    $s &= "ui.btn.openlog=Apri file di registro" & @LF
    $s &= "ui.chk.lograw=Registra l'output grezzo (JSON/testo) di iperf3 e DiskSpd" & @LF
    $s &= "ui.tip.lograw=Utile per la risoluzione dei problemi" & @LF
    $s &= "ui.chk.logfile=Scrivi il registro anche su file" & @LF
    $s &= "ui.tip.logfile=File CCNetSpeedCheck.log nella cartella dati" & @LF
    $s &= "ui.info.version=Versione %1" & @LF
    $s &= "ui.info.text=CCNetSpeedCheck verifica quanto velocemente un dispositivo in rete sia realmente raggiungibile:\n\n•  Throughput di rete con iperf3 – upload e download, TCP o UDP, più flussi paralleli (facoltativo).\n•  Velocità di lettura e scrittura su una condivisione o un'unità con Microsoft DiskSpd –\n    sequenziale (file grandi) e casuale (IOPS, molti piccoli accessi).\n•  Latenza e perdita di pacchetti tramite ping.\n\nTutti i throughput vengono confrontati graficamente con le velocità di rete comuni 10 Mbit/s, 100 Mbit/s, 1 Gbit/s,\nfacoltativamente 2,5/5/7,5 Gbit/s, 10 Gbit/s e 40 Gbit/s, e valutati rispetto al collegamento atteso.\n\nRequisiti:\n•  diskspd.exe in «tools\diskspd» e – facoltativamente – iperf3.exe (con cygwin1.dll) in «tools\iperf3», oppure un percorso nelle impostazioni.\n•  Per iperf3: sul dispositivo remoto è in esecuzione un server iperf3 («iperf3 -s», porta 5201) – NAS, server Linux o un secondo PC\n    (lì basta il pulsante «Avvia questo PC come server iperf3»).\n\nRiga di comando (estratto):  CCNetSpeedCheck.exe /host=nas01 /share=dati /profile=quick /run /report=C:\Report\nas01.html /exit\nTutti i parametri: CCNetSpeedCheck.exe /? o il manuale.\n\nLicenza: GNU GPL v3 o successiva con una condizione aggiuntiva di attribuzione (§7 b) – vedere LICENSE e NOTICE.\niperf3 (licenza BSD, ESnet/LBNL) e DiskSpd (licenza MIT, Microsoft) sono programmi separati e non fanno parte di questo progetto." & @LF
    $s &= "ui.btn.web=Pagina del progetto (GitHub)" & @LF
    $s &= "ui.btn.manual=Apri manuale" & @LF
    $s &= "ui.btn.license=Mostra licenza" & @LF
    $s &= "ui.btn.dl=Scarica %1" & @LF
    $s &= "ui.info.datadir=Cartella dati: %1" & @LF
    $s &= "ui.tip.range=Intervallo: %1 – %2" & @LF
    $s &= "ui.pinfo.iperf=iperf3 %1 × %2 s" & @LF
    $s &= "ui.pinfo.disk=DiskSpd %1 × %2 s, %3" & @LF
    $s &= "ui.pinfo.ping=Ping %1×" & @LF
    $s &= "ui.pinfo.none=Nessuna misurazione selezionata." & @LF
    $s &= "ui.pinfo.duration=Durata stimata: circa %1 min" & @LF
    $s &= "ui.pinfo.withfile=(inclusa la creazione del file di test)" & @LF
    $s &= "ui.time.elapsed=Trascorso %1" & @LF
    $s &= "ui.time.remaining=circa %1 rimanenti" & @LF
    $s &= "ui.err.noselection=Selezionare almeno una misurazione (ping, iperf3 o DiskSpd)." & @LF
    $s &= "ui.err.nohost=Inserire la destinazione (nome host, indirizzo IPv4 o IPv6)." & @LF
    $s &= "ui.err.noshare=Inserire la condivisione sulla destinazione (ad es. dati\test) – oppure un percorso locale come D:\Test." & @LF
    $s &= "ui.err.nodirection=Nessuna direzione selezionata per iperf3 (Impostazioni → iperf3 → Direzioni)." & @LF
    $s &= "ui.log.noiperf=iperf3.exe non trovato – il throughput di rete viene saltato." & @LF
    $s &= "ui.msg.noiperf=iperf3.exe non è stato trovato.\n\nCopiare iperf3 (con cygwin1.dll) nella sottocartella «tools\iperf3» o indicare il percorso in «Impostazioni → Programmi».\n\nContinuare senza la misurazione del throughput di rete?" & @LF
    $s &= "ui.log.nodiskspd=diskspd.exe non trovato – la misurazione della condivisione viene saltata." & @LF
    $s &= "ui.msg.nodiskspd=diskspd.exe non è stato trovato.\n\nCopiare diskspd.exe (o la cartella DiskSpd estratta) nella sottocartella «tools\diskspd» o indicare il percorso in «Impostazioni → Programmi».\n\nContinuare senza la misurazione della condivisione?" & @LF
    $s &= "ui.err.nothingleft=Non rimane alcuna misurazione eseguibile." & @LF
    $s &= "ui.err.nosteps=Impossibile avviare la misurazione (nessun passaggio)." & @LF
    $s &= "ui.status.best=Valore migliore: %1 – %2" & @LF
    $s &= "log.report.saved=Report salvato: %1" & @LF
    $s &= "log.report.failed=Impossibile salvare il report: %1" & @LF
    $s &= "ui.err.nohostcheck=Inserire prima una destinazione (nome host, indirizzo IPv4 o IPv6)." & @LF
    $s &= "ui.check.title=Verifica di %1" & @LF
    $s &= "ui.check.hint=La verifica richiede di solito pochi secondi, per dispositivi o condivisioni non raggiungibili fino a circa 30 secondi. «Annulla» ha effetto dopo il passaggio in corso." & @LF
    $s &= "ui.check.device=Destinazione: %1" & @LF
    $s &= "ui.check.resolve=Risoluzione del nome …" & @LF
    $s &= "ui.check.noresolve=Impossibile risolvere il nome (DNS/NetBIOS)." & @LF
    $s &= "ui.check.resolved=Risolto in %1" & @LF
    $s &= "ui.check.ping=Ping verso %1 …" & @LF
    $s &= "ui.check.noping=Ping: nessuna risposta (dispositivo offline o ICMP bloccato)" & @LF
    $s &= "ui.check.adapter=Rilevamento della scheda di rete locale …" & @LF
    $s &= "ui.check.port=Verifica della porta iperf3 %1 …" & @LF
    $s &= "ui.check.portok=Porta iperf3 %1: raggiungibile" & @LF
    $s &= "ui.check.portfail=Porta iperf3 %1: non raggiungibile (facoltativo – iperf3 -s non avviato o firewall)" & @LF
    $s &= "ui.check.path=Verifica del percorso: %1 …" & @LF
    $s &= "ui.check.pathok=Percorso raggiungibile: %1" & @LF
    $s &= "ui.check.pathfail=Percorso attualmente non raggiungibile: %1\n        (potrebbe essere necessario un accesso – avviene durante la misurazione con utente/password)" & @LF
    $s &= "ui.check.done=Fatto." & @LF
    $s &= "log.check.canceled=Verifica di %1 annullata." & @LF
    $s &= "log.check=Verifica:" & @LF
    $s &= "ui.check.wintitle=Verifica" & @LF
    $s &= "ui.check.note=Nota: il server iperf3 potrebbe registrare la verifica della porta come connessione interrotta." & @LF
    $s &= "ui.wait=Attendere …" & @LF
    $s &= "ui.dlg.sharefolder=Scegliere la condivisione o la cartella sulla destinazione:" & @LF
    $s &= "ui.filter.exe=Programmi (*.exe)" & @LF
    $s &= "ui.msg.toolnotfound=%1 non è stato trovato.\n\nCercato in: percorso configurato, %2 (preferito), tools\ (incluse sottocartelle), cartella del programma e PATH.\n\nDownload: %3" & @LF
    $s &= "ui.wait.starting=Avvio di %1 …" & @LF
    $s &= "ui.msg.nooutput=(nessun output – per iperf3 potrebbe mancare cygwin1.dll nella stessa cartella)" & @LF
    $s &= "ui.msg.toolfound=%1 trovato:" & @LF
    $s &= "log.server.stopped=Server iperf3 arrestato." & @LF
    $s &= "ui.msg.noiperfshort=iperf3.exe non è stato trovato (Impostazioni → Programmi)." & @LF
    $s &= "ui.msg.serverfail=Impossibile avviare il server iperf3." & @LF
    $s &= "ui.server.stop=Arresta server iperf3 (porta %1)" & @LF
    $s &= "log.server.started=Server iperf3 avviato (PID %1, porta %2)." & @LF
    $s &= "ui.msg.serverinfo=Il server iperf3 è in esecuzione invisibile in background sulla porta %1. I suoi messaggi compaiono nella pagina «Registro»; si arresta con lo stesso pulsante.\n\nOra altri computer possono misurare verso questo PC (%2, %3).\n\n%4\nI firewall di altri produttori non vengono verificati." & @LF
    $s &= "ui.msg.noresult=Non è ancora disponibile alcun risultato.\nEseguire prima una misurazione o mostrarne una dalla cronologia." & @LF
    $s &= "ui.dlg.savehtml=Salva report HTML" & @LF
    $s &= "ui.filter.html=File HTML (*.html)" & @LF
    $s &= "ui.dlg.savepng=Salva grafico" & @LF
    $s &= "ui.filter.png=Immagini PNG (*.png)" & @LF
    $s &= "log.png.saved=Grafico salvato: %1" & @LF
    $s &= "log.png.failed=Impossibile salvare il grafico: %1" & @LF
    $s &= "ui.dlg.savecsv=Esporta CSV" & @LF
    $s &= "ui.filter.csv=File CSV (*.csv)" & @LF
    $s &= "log.csv.saved=CSV esportato: %1" & @LF
    $s &= "log.csv.failed=Impossibile scrivere il file CSV: %1" & @LF
    $s &= "ui.status.copied=Riepilogo copiato negli appunti." & @LF
    $s &= "ui.hist.count=%1 valori da %2 misurazione/i" & @LF
    $s &= "ui.hist.newest=vengono mostrati i %1 più recenti" & @LF
    $s &= "ui.msg.selectentry=Selezionare prima una voce." & @LF
    $s &= "ui.msg.notinhistory=La misurazione non è stata trovata nella cronologia." & @LF
    $s &= "ui.status.fromhist=Visualizzata: misurazione del %1 (dalla cronologia)" & @LF
    $s &= "ui.msg.clearhist=Eliminare definitivamente l'intera cronologia?" & @LF
    $s &= "log.hist.cleared=Cronologia cancellata." & @LF
    $s &= "ui.msg.clearfail=Impossibile eliminare la cronologia." & @LF
    $s &= "ui.dlg.savelog=Salva registro" & @LF
    $s &= "ui.filter.txt=File di testo (*.txt)" & @LF
    $s &= "ui.file.log=Registro" & @LF
    $s &= "ui.msg.writefail=Impossibile scrivere il file." & @LF
    $s &= "ui.cmd.title=Riga di comando" & @LF
    $s &= "ui.cmd.help=CCNetSpeedCheck.exe [opzioni]\n\n/host=<nome|IP>       Destinazione (nome host, IPv4 o IPv6)\n/share=<percorso>     Condivisione sulla destinazione (ad es. dati\test) o percorso locale\n/user=<utente>        Utente per la condivisione\n/pass=<password>      Password (attenzione: visibile nell'elenco dei processi)\n/port=<n>             Porta iperf3 (predefinita 5201)\n/profile=<quick|standard|thorough|custom>\n/expected=<Mbit/s>    Collegamento atteso (0 = automatico)\n/ip=<auto|4|6|both>   Indirizzo (nome host)\n/lang=<auto|de|en|fr|es|it|pl|nl>  Lingua dell'interfaccia\n/ping /noping  /iperf /noiperf  /disk /nodisk  /tcp /udp\n/run                  Avvia subito la misurazione\n/report=<file.html>   Salva il report HTML dopo la misurazione\n/csv=<file.csv>       Aggiungi i risultati al file CSV\n/exit                 Esci dopo la misurazione (solo con /run)\n\nCodici di uscita: 0 = OK, 1 = almeno una misurazione non riuscita, 2 = annullato, 3 = input non valido" & @LF
    $s &= "ui.msg.restart=La nuova lingua verrà usata dopo il riavvio del programma.\n\nRiavviare ora?" & @LF
    $s &= "log.hist.saved=Risultati salvati nella cronologia: %1" & @LF
    $s &= "log.hist.failed=Impossibile scrivere la cronologia: %1" & @LF
    $s &= "log.cfg.failed=Impossibile salvare completamente le impostazioni: %1" & @LF
    $s &= "ui.lbl.addr=Indirizzo:" & @LF
    $s &= "ui.items.addr=Automatico (sceglie Windows)|Solo IPv4|Solo IPv6|IPv4 e IPv6 in sequenza" & @LF
    $s &= "ui.tip.addr=Solo per nomi host: quale indirizzo della destinazione viene usato.\nAutomatico = come fa Windows durante la copia.\nCon una scelta fissa si misura tramite l'indirizzo IP (condivisione quindi con accesso NTLM).\n«IPv4 e IPv6 in sequenza» misura tutto due volte e mostra entrambi i risultati affiancati." & @LF
    $s &= "ui.cue.pass=non viene salvata" & @LF
    $s &= "ui.err.othershare=Il percorso %1 si trova su un server diverso dalla destinazione %2.\nInserire solo la condivisione (ad es. dati\test) – si riferisce automaticamente alla destinazione." & @LF
    $s &= "ui.err.nofamily=Nessun indirizzo %2 trovato per %1.\nScegliere un'altra opzione in «Indirizzo»." & @LF
    $s &= "ui.check.nofamily=Nessun indirizzo %1 trovato" & @LF
    $s &= "log.family.missing=Non esiste alcun indirizzo %2 per %1." & @LF
    $s &= "log.family.single=%1 ha solo un indirizzo %2 – viene misurato solo questo." & @LF
    $s &= "ui.fw.blocked=Windows Firewall è attivo (profilo: %1) e nessuna regola consente connessioni in ingresso a iperf3 sulla porta %2. Altri computer non potrebbero raggiungere questo PC.\n\nCreare ora le regole firewall per iperf3 (TCP e UDP, porta %2, solo per iperf3.exe)?\nSono necessari i diritti di amministratore." & @LF
    $s &= "ui.fw.created=Regole firewall per iperf3 (porta %1) create." & @LF
    $s &= "ui.fw.failed=Impossibile creare le regole firewall (annullato o mancano i diritti di amministratore). Il server viene avviato comunque." & @LF
    $s &= "fw.profile.1=Dominio" & @LF
    $s &= "fw.profile.2=Privato" & @LF
    $s &= "fw.profile.4=Pubblico" & @LF
    $s &= "fw.state.0=Windows Firewall: le connessioni in ingresso a iperf3 sono consentite." & @LF
    $s &= "fw.state.1=Windows Firewall: disattivato per il profilo di rete attivo." & @LF
    $s &= "fw.state.2=Windows Firewall: le connessioni in ingresso a iperf3 sono bloccate – probabilmente altri computer non raggiungono il server." & @LF
    $s &= "fw.state.3=Windows Firewall: impossibile determinare lo stato." & @LF
    Return $s
EndFunc   ;==>_LangData_it

Func _LangData_nl()
    Local $s = ""
    $s &= "@Code=nl" & @LF
    $s &= "@Name=Nederlands" & @LF
    $s &= "@LangIds=13" & @LF
    $s &= "@Decimal=," & @LF
    $s &= "@Thousands=." & @LF
    $s &= "@DateFormat=dd-MM-yyyy" & @LF
    $s &= "rate.0=–" & @LF
    $s &= "rate.1=Zwak" & @LF
    $s &= "rate.2=Matig" & @LF
    $s &= "rate.3=Goed" & @LF
    $s &= "rate.4=Zeer goed" & @LF
    $s &= "expsrc.manual=vooraf ingesteld" & @LF
    $s &= "expsrc.adapter=lokale adapter" & @LF
    $s &= "expsrc.estimated=geschat" & @LF
    $s &= "expsrc.unknown=onbekend" & @LF
    $s &= "ref.name.10=Ethernet" & @LF
    $s &= "ref.name.100=Fast Ethernet" & @LF
    $s &= "ref.name.1000=Gigabit Ethernet" & @LF
    $s &= "ref.name.2500=2,5 Gigabit Ethernet" & @LF
    $s &= "ref.name.5000=5 Gigabit Ethernet" & @LF
    $s &= "ref.name.7500=7,5 Gbit/s-niveau" & @LF
    $s &= "ref.name.10000=10 Gigabit Ethernet" & @LF
    $s &= "ref.name.40000=40 Gigabit Ethernet" & @LF
    $s &= "ref.std.intermediate=tussenniveau" & @LF
    $s &= "class.below=onder %1 – %2 % van %1" & @LF
    $s &= "class.top=%1 bereikt" & @LF
    $s &= "class.reached=%1 bereikt – %2 % van %3" & @LF
    $s &= "note.bottleneck=De meetwaarden komen vrijwel exact overeen met %1 – waarschijnlijk is een traject van %1 (switch, uplink, extern apparaat) de beperking. Als dat zo bedoeld is, stel „Verwachte verbinding” in op %1." & @LF
    $s &= "note.iperf.noserver=Geen iperf3-server bereikbaar op %1:%2 – netwerkdoorvoer niet gemeten (optioneel – start „iperf3 -s” op het apparaat)." & @LF
    $s &= "note.iperf.notool=iperf3.exe niet gevonden – netwerkdoorvoer niet gemeten (optioneel, zie Instellingen → Programma's)." & @LF
    $s &= "note.failed=%1 meting(en) mislukt – zie details of het logboek." & @LF
    $s &= "note.adapterslow=De lokale netwerkadapter is slechts met %1 verbonden – de verwachte %2 kunnen zo niet worden bereikt." & @LF
    $s &= "note.below=Ver onder de verwachting – controleer kabel, switchpoort, duplex/onderhandeling, wifi-kwaliteit en belasting van het externe apparaat." & @LF
    $s &= "note.above=De meetwaarde overschrijdt de verwachte verbinding – de verwachting is waarschijnlijk te laag ingesteld." & @LF
    $s &= "note.asymmetry=Upload en download wijken meer dan 30 % af – mogelijke oorzaken: duplex-mismatch, driver/offloading, wifi of belasting aan één kant." & @LF
    $s &= "note.retransmits=%1: %2 TCP-hertransmissies – wijst op pakketverlies of overbelasting." & @LF
    $s &= "note.udploss=%1: %2 % UDP-pakketverlies – doelsnelheid te hoog of verbinding overbelast." & @LF
    $s &= "note.pingloss=Ping-pakketverlies: %1 %." & @LF
    $s &= "note.diskslow=De share is veel trager dan het netwerk – de bottleneck is waarschijnlijk de opslag, SMB-ondertekening/-versleuteling of de virusscanner." & @LF
    $s &= "log.warn=WAARSCHUWING:" & @LF
    $s &= "log.error=FOUT:" & @LF
    $s &= "log.truncated=[logboek ingekort]" & @LF
    $s &= "profile.quick=Snel" & @LF
    $s &= "profile.standard=Standaard" & @LF
    $s &= "profile.thorough=Grondig" & @LF
    $s &= "profile.custom=Aangepast (instellingen)" & @LF
    $s &= "cache.0=Geen cache+write-through (-Sh)" & @LF
    $s &= "cache.1=Zonder softwarecache (-Su)" & @LF
    $s &= "cache.2=Met Windows-cache (standaard)" & @LF
    $s &= "disk.name.0=Sequentieel schrijven" & @LF
    $s &= "disk.name.1=Sequentieel lezen" & @LF
    $s &= "disk.name.2=Willekeurig schrijven" & @LF
    $s &= "disk.name.3=Willekeurig lezen" & @LF
    $s &= "disk.short.0=Seq. schrijven" & @LF
    $s &= "disk.short.1=Seq. lezen" & @LF
    $s &= "disk.short.2=Willek. schrijven" & @LF
    $s &= "disk.short.3=Willek. lezen" & @LF
    $s &= "disk.err.nodata=DiskSpd heeft geen gegevens overgedragen." & @LF
    $s &= "disk.err.nooutput=Geen bruikbare DiskSpd-uitvoer: %1" & @LF
    $s &= "disk.err.access=Toegang geweigerd – controleer de schrijfrechten op de doelmap. Origineel: %1" & @LF
    $s &= "disk.err.space=Onvoldoende vrije ruimte voor het testbestand. Origineel: %1" & @LF
    $s &= "disk.err.network=Netwerkpad niet (meer) bereikbaar. Origineel: %1" & @LF
    $s &= "disk.err.noresult=DiskSpd heeft geen resultaat geleverd." & @LF
    $s &= "iperf.err.nooutput=Geen bruikbare iperf3-uitvoer ontvangen." & @LF
    $s &= "iperf.err.nothroughput=De iperf3-uitvoer bevat geen doorvoerwaarde." & @LF
    $s &= "iperf.err.refused=Apparaat %1 is bereikbaar, maar op poort %2 luistert geen iperf3-server (start daar 'iperf3 -s'). Origineel: %3" & @LF
    $s &= "iperf.err.noconnect=Geen verbinding met iperf3-server %1:%2 – draait daar 'iperf3 -s'? Controleer firewall/poort. Origineel: %3" & @LF
    $s &= "iperf.err.resolve=De naam '%1' kon niet worden omgezet. Origineel: %2" & @LF
    $s &= "iperf.err.busy=De iperf3-server is bezig met een andere test – wacht even en meet opnieuw." & @LF
    $s &= "iperf.err.option=Deze iperf3-versie kent een optie niet (bijv. --connect-timeout vereist 3.8). Schakel de optie uit in de instellingen of werk iperf3 bij. Origineel: %1" & @LF
    $s &= "iperf.err.noresult=iperf3 heeft geen resultaat geleverd." & @LF
    $s &= "step.netinfo=Doel omzetten en lokale netwerkadapter bepalen" & @LF
    $s &= "step.ping=Ping / latentie (%1 pakketten)" & @LF
    $s &= "step.iperf.up=iperf3 upload (deze pc → apparaat)" & @LF
    $s &= "step.iperf.down=iperf3 download (apparaat → deze pc)" & @LF
    $s &= "step.map=Share / station voorbereiden" & @LF
    $s &= "step.diskspd=DiskSpd: %1 (%2)" & @LF
    $s &= "step.cleanup=Testbestand verwijderen" & @LF
    $s &= "step.unmap=Station loskoppelen" & @LF
    $s &= "status.done=Meting voltooid." & @LF
    $s &= "status.canceled=Meting geannuleerd." & @LF
    $s &= "status.creating=testbestand wordt aangemaakt" & @LF
    $s &= "status.ping=Ping %1 / %2" & @LF
    $s &= "runstatus.running=bezig" & @LF
    $s &= "runstatus.done=voltooid" & @LF
    $s &= "runstatus.canceled=geannuleerd" & @LF
    $s &= "runstatus.history=uit de geschiedenis" & @LF
    $s &= "log.disk.notests=Geen DiskSpd-test geselecteerd (Instellingen → DiskSpd → Tests)." & @LF
    $s &= "log.run.start=Meting gestart: %1 – doel: %2 – profiel: %3" & @LF
    $s &= "log.cancel=Meting wordt geannuleerd …" & @LF
    $s &= "log.proc.killed=Het lopende proces is beëindigd." & @LF
    $s &= "log.duration=Duur: %1" & @LF
    $s &= "log.hint=Opmerking:" & @LF
    $s &= "log.command=Opdracht:" & @LF
    $s &= "log.proc.startfail=Proces kon niet worden gestart: %1" & @LF
    $s &= "log.timeout=Time-out na %1 s – proces wordt beëindigd." & @LF
    $s &= "log.stdout=Uitvoer (stdout)" & @LF
    $s &= "log.stderr=Foutuitvoer (stderr)" & @LF
    $s &= "log.exitcode=Afsluitcode: %1" & @LF
    $s &= "log.localtest=Geen netwerkdoel – lokale test." & @LF
    $s &= "log.resolvefail=De naam '%1' kon niet worden omgezet in een IPv4-adres." & @LF
    $s &= "log.resolved=Omgezet: %1 → %2" & @LF
    $s &= "log.adapter=Lokale adapter: %1 – verbinding %2" & @LF
    $s &= "log.adapter.unknown=Verbindingssnelheid van de lokale adapter onbekend (code %1)" & @LF
    $s &= "log.ping=Ping: gem. %1, %2" & @LF
    $s &= "log.result=Resultaat: %1" & @LF
    $s &= "log.mapped=Share %1 tijdelijk verbonden als %2." & @LF
    $s &= "log.connected=Verbonden met %1 als gebruiker %2." & @LF
    $s &= "log.freespace=Vrije ruimte op het doel: %1 GB" & @LF
    $s &= "log.testfile=Testbestand: %1 (%2 MB)" & @LF
    $s &= "log.testfile.kept=Testbestand behouden: %1" & @LF
    $s &= "log.testfile.deleted=Testbestand verwijderd: %1" & @LF
    $s &= "log.testfile.delfail=Testbestand kon niet worden verwijderd: %1" & @LF
    $s &= "log.unmapped=Station %1 losgekoppeld." & @LF
    $s &= "log.unmapfail=Station %1 kon niet worden losgekoppeld." & @LF
    $s &= "log.disconnected=Verbinding met %1 verbroken." & @LF
    $s &= "skip.notool=iperf3.exe niet gevonden (Instellingen → Programma's) – netwerkdoorvoer niet gemeten." & @LF
    $s &= "skip.noserver=Geen iperf3-server bereikbaar op %1:%2 – netwerkdoorvoer niet gemeten." & @LF
    $s &= "err.iperf.start=iperf3 kon niet worden gestart." & @LF
    $s &= "err.iperf.timeout=Time-out – iperf3 is beëindigd." & @LF
    $s &= "err.skipped=Overgeslagen: %1" & @LF
    $s &= "err.diskspd.notfound=diskspd.exe niet gevonden (Instellingen → Programma's)." & @LF
    $s &= "err.diskspd.start=DiskSpd kon niet worden gestart." & @LF
    $s &= "err.diskspd.timeout=Time-out – DiskSpd is beëindigd." & @LF
    $s &= "err.ping.noreply=Geen antwoord – apparaat offline of ICMP (ping) geblokkeerd door een firewall." & @LF
    $s &= "err.disk.nopath=Geen pad voor de share / het station opgegeven." & @LF
    $s &= "err.disk.map=Share %1 kon niet worden verbonden: %2" & @LF
    $s &= "err.disk.login=Aanmelden bij %1 mislukt: %2" & @LF
    $s &= "err.disk.nodir=De doelmap '%1' is niet bereikbaar of bestaat niet." & @LF
    $s &= "err.disk.space=Onvoldoende vrije ruimte op het doel (%1 MB vrij, %2 MB nodig). Kies een kleiner testbestand." & @LF
    $s &= "err.disk.nowrite=Geen schrijfrechten in doelmap '%1'." & @LF
    $s &= "err.disk.create=Testbestand kon niet worden aangemaakt (%1)" & @LF
    $s &= "map.err.2=Toegang geweigerd." & @LF
    $s &= "map.err.3=Stationsletter al in gebruik." & @LF
    $s &= "map.err.4=Ongeldige stationsletter." & @LF
    $s &= "map.err.5=Share niet gevonden of ongeldig." & @LF
    $s &= "map.err.6=Onjuist wachtwoord." & @LF
    $s &= "map.err.1219=Er bestaat al een verbinding met deze server met andere aanmeldgegevens (fout 1219). Meet zonder gebruiker/wachtwoord of verbreek de bestaande verbinding (net use)." & @LF
    $s &= "map.err.53=Netwerkpad niet gevonden (fout 53)." & @LF
    $s &= "map.err.67=Netwerknaam niet gevonden (fout 67)." & @LF
    $s &= "map.err.1326=Aanmelden mislukt – onjuiste gebruikersnaam of onjuist wachtwoord (fout 1326)." & @LF
    $s &= "map.err.86=Onjuist wachtwoord (fout 86)." & @LF
    $s &= "map.err.ext5=Toegang geweigerd (fout 5)." & @LF
    $s &= "map.err.win=Windows-fout %1: %2" & @LF
    $s &= "map.err.unknown=Onbekende fout (%1)." & @LF
    $s &= "res.ping.name=Ping / latentie" & @LF
    $s &= "res.ping.short=Ping" & @LF
    $s &= "res.net.up=Netwerk upload (deze pc → apparaat)" & @LF
    $s &= "res.net.up.short=Upload" & @LF
    $s &= "res.net.down=Netwerk download (apparaat → deze pc)" & @LF
    $s &= "res.net.down.short=Download" & @LF
    $s &= "res.disk.name=Share: %1 (blokken van %2)" & @LF
    $s &= "res.drive.name=Station: %1 (blokken van %2)" & @LF
    $s &= "extra.ping=min %1 / max %2 · verlies %3 %" & @LF
    $s &= "extra.udp=Jitter %1 · verlies %2 %" & @LF
    $s &= "extra.streams=%1 stream(s) · %2 s" & @LF
    $s &= "extra.disk=%1 IOPS · gem. latentie %2" & @LF
    $s &= "csv.header=RunID;Time;Computer;Target;IP;Share;Kind;Test;ShortName;Mbit_s;MB_s;IOPS;Latency_ms;P1;P2;P3;P4;Extra;Rating;Percent;Link_Mbit;Adapter;Expected_Mbit;Expected_Source;Profile;Status;Error;Command" & @LF
    $s &= "chart.nodata.title=Nog geen meting" & @LF
    $s &= "chart.nodata.text=Voer een doel in, kies de omvang en klik op „Meting starten”. De resultaten worden vergeleken met 10 Mbit/s, 100 Mbit/s, 1 Gbit/s, 10 Gbit/s, 40 Gbit/s en de multi-gig-niveaus." & @LF
    $s &= "chart.target=Doel: %1" & @LF
    $s &= "chart.localtest=Test van lokaal station" & @LF
    $s &= "chart.profile=Profiel: %1" & @LF
    $s &= "chart.adapter=Lokale adapter: %1" & @LF
    $s &= "chart.adapter.unknown=Lokale adapter: %1 (snelheid onbekend)" & @LF
    $s &= "chart.expected=Verwacht: %1 (%2, netto ≈ %3)" & @LF
    $s &= "log.expected.changed=Verwachting gewijzigd: %1 – beoordeling opnieuw berekend." & @LF
    $s &= "chart.share=Share: %1" & @LF
    $s &= "chart.best=Beste doorvoer" & @LF
    $s &= "chart.novalue=nog geen doorvoerwaarde" & @LF
    $s &= "chart.rating=Beoordeling" & @LF
    $s &= "chart.nodata=Geen gegevens" & @LF
    $s &= "chart.pctexp=%1 % van verwacht" & @LF
    $s &= "chart.level=Niveau: %1" & @LF
    $s &= "chart.upload=Upload %1" & @LF
    $s &= "chart.download=Download %1" & @LF
    $s &= "chart.ping=Ping gem. %1" & @LF
    $s &= "chart.pingerr=Ping: %1" & @LF
    $s &= "chart.morenotes=… meer opmerkingen in het rapport" & @LF
    $s &= "chart.nonotes=Geen problemen gevonden." & @LF
    $s &= "chart.compare=Vergelijking met gangbare netwerksnelheden" & @LF
    $s &= "chart.logscale=log. schaal" & @LF
    $s &= "chart.novalues=Nog geen doorvoerwaarden." & @LF
    $s &= "chart.skip.1=niet gemeten – geen iperf3-server bereikbaar" & @LF
    $s &= "chart.skip.2=niet gemeten – iperf3.exe niet gevonden" & @LF
    $s &= "chart.error=Fout: %1" & @LF
    $s &= "chart.legend.random=Willekeurige toegang" & @LF
    $s &= "chart.legend.expected=Verwacht" & @LF
    $s &= "rep.title=Verbindingstest" & @LF
    $s &= "rep.time=Tijdstip" & @LF
    $s &= "rep.computer=Computer" & @LF
    $s &= "rep.target=Doel" & @LF
    $s &= "rep.share=Share" & @LF
    $s &= "rep.sharedrive=Share / station" & @LF
    $s &= "rep.adapter=Adapter" & @LF
    $s &= "rep.localadapter=Lokale adapter" & @LF
    $s &= "rep.speedunknown=snelheid onbekend" & @LF
    $s &= "rep.expected=Verwacht" & @LF
    $s &= "rep.expectedlink=Verwachte verbinding" & @LF
    $s &= "rep.expectedval=%1 (%2) – netto TCP ≈ %3" & @LF
    $s &= "rep.profile=Profiel" & @LF
    $s &= "rep.status=Status" & @LF
    $s &= "rep.profilestatus=Profiel / status" & @LF
    $s &= "rep.duration=Duur" & @LF
    $s &= "rep.level=Niveau" & @LF
    $s &= "rep.notmeasured=niet gemeten" & @LF
    $s &= "rep.error=Fout" & @LF
    $s &= "rep.avg=gem." & @LF
    $s &= "rep.notes=Opmerkingen" & @LF
    $s &= "rep.localdrive=lokaal station" & @LF
    $s &= "rep.createdwith=gemaakt met" & @LF
    $s &= "rep.facts=Kerngegevens" & @LF
    $s &= "rep.chart=Grafiek" & @LF
    $s &= "rep.results=Resultaten" & @LF
    $s &= "rep.col.test=Test" & @LF
    $s &= "rep.col.throughput=Doorvoer" & @LF
    $s &= "rep.col.share=Aandeel van verwachting" & @LF
    $s &= "rep.col.rating=Beoordeling" & @LF
    $s &= "rep.col.details=Details" & @LF
    $s &= "rep.norating=niet beoordeeld" & @LF
    $s &= "rep.col.standard=Standaard" & @LF
    $s &= "rep.col.nominal=Nominaal" & @LF
    $s &= "rep.col.net=netto TCP (≈ %1 %)" & @LF
    $s &= "rep.col.best=Beste resultaat" & @LF
    $s &= "rep.reached=bereikt (%1 %)" & @LF
    $s &= "rep.exceeded=duidelijk overschreden" & @LF
    $s &= "rep.nethint=Nettowaarden houden rekening met de overhead van Ethernet, IP en TCP (MTU 1500). De vergelijking gebruikt de beste doorvoer van deze meting." & @LF
    $s &= "rep.params=Meetparameters" & @LF
    $s &= "rep.param.iperf=Duur %1 s, aanloop overgeslagen %2 s, %3 parallelle stream(s), protocol %4, poort %5" & @LF
    $s &= "rep.param.disk1=Testbestand %1 MB, duur %2 s + %3 s opwarmen" & @LF
    $s &= "rep.param.disk2=sequentieel %1 KB × wachtrij %2 × %3 thread(s), willekeurig %4 KB × wachtrij %5 × %6 thread(s)" & @LF
    $s &= "rep.version=Versie van %1" & @LF
    $s &= "rep.commands=Gebruikte opdrachten" & @LF
    $s &= "rep.paramhint=Let op: de parameters verwijzen naar de huidige instellingen. Bij metingen uit de geschiedenis kunnen ze afwijken – de opdrachtregels zijn bepalend." & @LF
    $s &= "rep.tools=Meethulpmiddelen" & @LF
    $s &= "log.app.start=%1 gestart. Gegevensmap: %2" & @LF
    $s &= "log.portable=portable" & @LF
    $s &= "log.language=Taal: %1" & @LF
    $s &= "ui.status.cancelreq=Annuleren aangevraagd …" & @LF
    $s &= "ui.msg.saved=Instellingen opgeslagen:" & @LF
    $s &= "ui.msg.reset=Alle instellingen terugzetten naar de standaardwaarden?\n(Invoer op de pagina „Meting”, programmapaden en taal blijven behouden.)" & @LF
    $s &= "ui.msg.nohistory=Er is nog geen geschiedenis." & @LF
    $s &= "ui.msg.nologfile=Er bestaat nog geen logbestand.\nSchakel de optie „Logboek ook naar bestand schrijven” in." & @LF
    $s &= "ui.docfile=docs\Manual.nl.md" & @LF
    $s &= "log.server.ended=De iperf3-server is beëindigd." & @LF
    $s &= "ui.msg.exitrunning=Er loopt nog een meting. Annuleren en afsluiten?" & @LF
    $s &= "ui.notfound=niet gevonden" & @LF
    $s &= "ui.wintitle=verbindingssnelheid controleren" & @LF
    $s &= "ui.subtitle=Snelheid van netwerk en shares meten en vergelijken" & @LF
    $s &= "ui.server.start=Deze pc als iperf3-server starten" & @LF
    $s &= "ui.server.tip=Start 'iperf3 -s' in een consolevenster, zodat andere computers (bijv. met CCNetSpeedCheck) naar deze pc kunnen meten.\nOpnieuw klikken stopt de server." & @LF
    $s &= "ui.tab.measure=Meting" & @LF
    $s &= "ui.tab.settings=Instellingen" & @LF
    $s &= "ui.tab.history=Geschiedenis" & @LF
    $s &= "ui.tab.log=Logboek" & @LF
    $s &= "ui.tab.info=Info" & @LF
    $s &= "ui.grp.target=Doel" & @LF
    $s &= "ui.lbl.host=Doel (hostnaam, IPv4- of IPv6-adres):" & @LF
    $s &= "ui.tip.host=Apparaat dat wordt gemeten – bijv. NAS of server. Ping, iperf3 en de sharemeting hebben allemaal betrekking op dit doel.\nIPv6-adressen ook met zone-index (fe80::1%12) of tussen vierkante haken." & @LF
    $s &= "ui.btn.check=Controleren" & @LF
    $s &= "ui.tip.check=Snelle controle van naamomzetting, ping, lokale adapter, iperf3-poort en share" & @LF
    $s &= "ui.chk.iperf=Netwerkdoorvoer (iperf3, optioneel)" & @LF
    $s &= "ui.tip.iperf=Meet de pure netwerkdoorvoer (upload en download) met iperf3.\nOptioneel: op het apparaat moet een iperf3-server draaien ('iperf3 -s').\nIs er geen bereikbaar, dan verschijnt alleen een opmerking – de overige metingen lopen normaal." & @LF
    $s &= "ui.lbl.port=Poort:" & @LF
    $s &= "ui.tip.port=TCP/UDP-poort van de iperf3-server (standaard 5201)" & @LF
    $s &= "ui.chk.disk=Share op het doel meten (DiskSpd)" & @LF
    $s &= "ui.tip.disk=Meet de lees- en schrijfsnelheid op een share van het doel (\\<doel>\<share>) – of op een lokaal station (D:\Test)." & @LF
    $s &= "ui.cue.share=share\map, bijv. data\test  (lokaal: D:\Test)" & @LF
    $s &= "ui.tip.share=Share en optionele submap op het doel, bijv. data\speedtest – gemeten wordt \\<doel>\data\speedtest.\nEen geplakt pad \\<doel>\… wordt automatisch opgesplitst. Een lokaal pad zoals D:\Test meet een station van deze pc.\nSchrijfrechten zijn vereist; het testbestand wordt na de meting verwijderd (instelbaar)." & @LF
    $s &= "ui.tip.browse=Map kiezen" & @LF
    $s &= "ui.lbl.user=Gebruiker:" & @LF
    $s &= "ui.cue.optional=optioneel" & @LF
    $s &= "ui.tip.user=Optioneel: gebruiker voor de share (bijv. NAS\admin of DOMEIN\gebruiker).\nLeeg = huidige Windows-aanmelding." & @LF
    $s &= "ui.lbl.pass=Wachtwoord:" & @LF
    $s &= "ui.tip.pass=Wachtwoord van de opgegeven gebruiker. Het wordt niet opgeslagen." & @LF
    $s &= "ui.grp.scope=Omvang" & @LF
    $s &= "ui.lbl.ping=Ping / latentie:" & @LF
    $s &= "ui.items.yesno=Ja|Nee" & @LF
    $s &= "ui.tip.ping=Verstuurt meerdere pings en bepaalt gem./min/max en het pakketverlies." & @LF
    $s &= "ui.lbl.profile=Profiel:" & @LF
    $s &= "ui.tip.profile=Snel / Standaard / Grondig bepalen duur, grootte van het testbestand en aantal pings.\nAangepast gebruikt de waarden van de pagina „Instellingen”." & @LF
    $s &= "ui.lbl.expected=Verwachting:" & @LF
    $s &= "ui.hint.expected=Altijd te wijzigen – ook tijdens of na de meting; de beoordeling wordt direct opnieuw berekend." & @LF
    $s &= "ui.exp.auto=Automatisch (lokale adapter)" & @LF
    $s &= "ui.tip.expected=Referentie voor de beoordeling (standaard: 1 Gbit/s).\nAutomatisch = verbindingssnelheid van de netwerkadapter waarmee het doel wordt bereikt.\nAltijd te wijzigen – ook tijdens of na een meting; de beoordeling wordt direct opnieuw berekend." & @LF
    $s &= "ui.grp.run=Uitvoering" & @LF
    $s &= "ui.btn.start=Meting starten" & @LF
    $s &= "ui.tip.start=Voert alle geselecteerde metingen na elkaar uit." & @LF
    $s &= "ui.btn.cancel=Annuleren" & @LF
    $s &= "ui.status.preparing=Meting wordt voorbereid …" & @LF
    $s &= "ui.status.ready=Gereed." & @LF
    $s &= "ui.grp.export=Resultaat exporteren" & @LF
    $s &= "ui.btn.html=HTML-rapport …" & @LF
    $s &= "ui.tip.html=Rapport met grafiek, resultatentabel, opmerkingen en meetparameters (één bestand)" & @LF
    $s &= "ui.btn.png=Grafiek als PNG …" & @LF
    $s &= "ui.btn.copy=Tekst kopiëren" & @LF
    $s &= "ui.tip.copy=Tekstsamenvatting naar het klembord kopiëren (bijv. voor tickets of e-mails)" & @LF
    $s &= "ui.btn.csv=CSV exporteren …" & @LF
    $s &= "ui.grp.programs=Programma's" & @LF
    $s &= "ui.cue.iperfpath=leeg = automatisch zoeken (tools\iperf3\, tools\, programmamap, PATH)" & @LF
    $s &= "ui.tip.iperfpath=Pad naar iperf3.exe (absoluut of relatief ten opzichte van de programmamap, %VARIABELEN% toegestaan).\nWindows-builds hebben meestal cygwin1.dll in dezelfde map nodig." & @LF
    $s &= "ui.tip.choose=%1 kiezen" & @LF
    $s &= "ui.btn.version=Versie controleren" & @LF
    $s &= "ui.tip.iperfversion=Zoekt iperf3.exe en start het met --version" & @LF
    $s &= "ui.btn.download=Downloadpagina" & @LF
    $s &= "ui.cue.diskpath=leeg = automatisch zoeken (tools\diskspd\, tools\diskspd\amd64\, tools\, programmamap, PATH)" & @LF
    $s &= "ui.tip.diskpath=Pad naar diskspd.exe (passend bij de Windows-architectuur: amd64, x86 of ARM64)." & @LF
    $s &= "ui.tip.diskversion=Zoekt diskspd.exe en toont de versie" & @LF
    $s &= "ui.grp.iperf=iperf3 – netwerkdoorvoer" & @LF
    $s &= "ui.lbl.iperfdur=Duur per richting (s):" & @LF
    $s &= "ui.tip.iperfdur=Geldt voor het profiel „Aangepast” (-t)." & @LF
    $s &= "ui.lbl.omit=Aanloop overslaan (s):" & @LF
    $s &= "ui.tip.omit=De eerste seconden (TCP slow start) tellen niet mee (-O). Profiel „Aangepast”." & @LF
    $s &= "ui.lbl.streams=Parallelle streams:" & @LF
    $s &= "ui.tip.streams=Aantal parallelle verbindingen (-P). Vanaf 1 Gbit/s zijn 2–8 streams realistischer dan één." & @LF
    $s &= "ui.lbl.directions=Richtingen:" & @LF
    $s &= "ui.tip.up=Deze pc verzendt, het apparaat ontvangt." & @LF
    $s &= "ui.tip.down=Het apparaat verzendt, deze pc ontvangt (-R)." & @LF
    $s &= "ui.lbl.protocol=Protocol:" & @LF
    $s &= "ui.tip.protocol=TCP: werkelijke doorvoer met flow control.\nUDP: vaste verzendsnelheid, levert jitter en pakketverlies." & @LF
    $s &= "ui.lbl.udp=UDP Mbit/s:" & @LF
    $s &= "ui.tip.udp=Totale UDP-doelsnelheid in Mbit/s (verdeeld over de streams)." & @LF
    $s &= "ui.lbl.window=TCP-venstergrootte (-w):" & @LF
    $s &= "ui.tip.window=Leeg = standaard van het besturingssysteem. Voorbeelden: 256K, 1M, 4M" & @LF
    $s &= "ui.lbl.ctimeout=Verbindingstime-out (ms, 0 = uit):" & @LF
    $s &= "ui.tip.ctimeout=--connect-timeout (iperf3 3.8 of nieuwer). Bij oudere versies op 0 zetten." & @LF
    $s &= "ui.lbl.extra=Extra parameters:" & @LF
    $s &= "ui.tip.iperfextra=Worden ongewijzigd aan iperf3 doorgegeven (bijv. -Z, --dont-fragment, -l 64K)." & @LF
    $s &= "ui.hint.server=Tegenmetingen: de knop „Deze pc als iperf3-server starten” in de koptekst maakt deze pc tot tegenpartij voor andere computers." & @LF
    $s &= "ui.grp.diskspd=DiskSpd – share / station" & @LF
    $s &= "ui.lbl.filesize=Testbestand (MB):" & @LF
    $s &= "ui.tip.filesize=Profiel „Aangepast”. Kies voor shares veel groter dan het RAM van de server, anders wordt de cache ervan gemeten." & @LF
    $s &= "ui.lbl.diskdur=Duur per test (s):" & @LF
    $s &= "ui.tip.diskdur=Profiel „Aangepast” (-d)." & @LF
    $s &= "ui.lbl.warmup=Opwarmen (s):" & @LF
    $s &= "ui.tip.warmup=Wordt vóór de meting uitgevoerd en telt niet mee (-W). Profiel „Aangepast”." & @LF
    $s &= "ui.lbl.cache=Cache:" & @LF
    $s &= "ui.tip.cache=-Sh: geen Windows-cache en geen schrijfcache (realistisch, standaard).\n-Su: alleen Windows-cache uit.\nStandaard: met cache (vaak onrealistisch hoge waarden)." & @LF
    $s &= "ui.lbl.block=Blok (KB)" & @LF
    $s &= "ui.lbl.queue=Wachtrij" & @LF
    $s &= "ui.lbl.seq=Sequentieel:" & @LF
    $s &= "ui.tip.seqblock=Blokgrootte voor sequentiële tests (standaard 1024 KB = 1 MiB)" & @LF
    $s &= "ui.tip.queue=Openstaande I/O's per thread (-o)" & @LF
    $s &= "ui.lbl.rnd=Willekeurig:" & @LF
    $s &= "ui.tip.rndblock=Blokgrootte voor willekeurige toegang (standaard 4 KB)" & @LF
    $s &= "ui.lbl.tests=Tests:" & @LF
    $s &= "ui.chk.seqw=Seq. schrijven" & @LF
    $s &= "ui.tip.seqw=Sequentieel schrijven – grote bestanden kopiëren/back-uppen" & @LF
    $s &= "ui.chk.seqr=Seq. lezen" & @LF
    $s &= "ui.tip.seqr=Sequentieel lezen – grote bestanden openen/herstellen" & @LF
    $s &= "ui.chk.rndw=Willek. schrijven" & @LF
    $s &= "ui.tip.rndw=Willekeurige kleine schrijfbewerkingen – databases, veel kleine bestanden" & @LF
    $s &= "ui.chk.rndr=Willek. lezen" & @LF
    $s &= "ui.tip.rndr=Willekeurige kleine leesbewerkingen" & @LF
    $s &= "ui.chk.random=Willekeurige gegevens schrijven (-Z, tegen compressie/deduplicatie)" & @LF
    $s &= "ui.tip.random=Voorkomt opgesmukte waarden bij opslag met compressie of deduplicatie." & @LF
    $s &= "ui.chk.delete=Testbestand na de meting verwijderen" & @LF
    $s &= "ui.tip.delete=Aanbevolen. Uitschakelen om opnieuw aanmaken bij vervolgmetingen te vermijden." & @LF
    $s &= "ui.chk.map=UNC-pad voor de meting tijdelijk als station verbinden" & @LF
    $s &= "ui.tip.map=Verbindt \\server\share tijdelijk met een vrije stationsletter en koppelt deze daarna weer los. Normaal niet nodig: DiskSpd meet het UNC-pad direct, en aanmelden met gebruiker/wachtwoord werkt ook zonder stationsletter." & @LF
    $s &= "ui.tip.diskextra=Worden ongewijzigd aan DiskSpd doorgegeven (bijv. -g500 om te begrenzen, -D voor statistieken per interval)." & @LF
    $s &= "ui.grp.general=Ping en algemeen" & @LF
    $s &= "ui.lbl.pingcount=Aantal pings:" & @LF
    $s &= "ui.tip.custom=Profiel „Aangepast”." & @LF
    $s &= "ui.lbl.pingtimeout=Ping-time-out (ms):" & @LF
    $s &= "ui.tip.pingtimeout=Wachttijd per ping" & @LF
    $s &= "ui.chk.autohist=Resultaten automatisch in de geschiedenis opslaan" & @LF
    $s &= "ui.tip.autohist=Slaat elke voltooide meting op in het geschiedenisbestand (CSV)." & @LF
    $s &= "ui.chk.openreport=HTML-rapport na het opslaan openen" & @LF
    $s &= "ui.chk.multigig=Referentielijnen 2,5/5/7,5 Gbit/s tonen (multi-gig)" & @LF
    $s &= "ui.tip.multigig=Extra referentieniveaus 2,5 Gbit/s, 5 Gbit/s en 7,5 Gbit/s in grafiek, niveautekst en rapport" & @LF
    $s &= "ui.chk.csvcomma=CSV met decimale komma (Nederlandse/Duitse Excel)" & @LF
    $s &= "ui.tip.csvcomma=Uit = decimale punt (internationaal)" & @LF
    $s &= "ui.lbl.scale=Grafiekschaal tot:" & @LF
    $s &= "ui.items.scale=Automatisch|10 Gbit/s|100 Gbit/s (toont 40 Gbit/s)" & @LF
    $s &= "ui.tip.scale=Automatisch: tot 10 Gbit/s, tot 100 Gbit/s bij hogere waarden of verwachting.\n100 Gbit/s: 40 Gbit/s-lijn altijd zichtbaar, lagere bereiken iets samengedrukt." & @LF
    $s &= "ui.grp.rating=Beoordeling" & @LF
    $s &= "ui.lbl.rexc=„Zeer goed” vanaf (% van netto verwachting):" & @LF
    $s &= "ui.lbl.rgood=„Goed” vanaf (%):" & @LF
    $s &= "ui.lbl.rok=„Matig” vanaf (%), daaronder „Zwak”:" & @LF
    $s &= "ui.lbl.eff=Netto TCP-efficiëntie (% van nominaal):" & @LF
    $s &= "ui.tip.eff=Aandeel van de nominale snelheid dat na Ethernet/IP/TCP-overhead als nuttige data overblijft (MTU 1500: ca. 95 %)." & @LF
    $s &= "ui.hint.rating=Voorbeeld: 1 Gbit/s × 95 % ≈ 950 Mbit/s bruikbare TCP-doorvoer. Een meetwaarde van 810 Mbit/s komt dus overeen met 85 % („Zeer goed”). Willekeurige toegang (IOPS) wordt niet tegen de verbinding beoordeeld." & @LF
    $s &= "ui.btn.save=Instellingen opslaan" & @LF
    $s &= "ui.tip.save=Schrijft alle instellingen naar het INI-bestand (gebeurt ook automatisch bij afsluiten)." & @LF
    $s &= "ui.btn.revert=Wijzigingen negeren" & @LF
    $s &= "ui.tip.revert=Laadt de laatst opgeslagen instellingen" & @LF
    $s &= "ui.btn.defaults=Standaardwaarden" & @LF
    $s &= "ui.btn.datadir=Gegevensmap openen" & @LF
    $s &= "ui.tip.datadir=Map met INI-bestand, geschiedenis en logboek" & @LF
    $s &= "ui.lbl.language=Taal / Language:" & @LF
    $s &= "ui.tip.language=Automatisch = weergavetaal van Windows. De wijziging wordt actief na een herstart van het programma.\nMeer talen: bestand lang\<code>.lng naast het programma." & @LF
    $s &= "ui.lang.auto=Automatisch (Windows)" & @LF
    $s &= "ui.hist.columns=Tijdstip|Doel|Share|Meting|Resultaat|MB/s|IOPS|Latentie|Beoordeling|Details" & @LF
    $s &= "ui.btn.histshow=Meting tonen" & @LF
    $s &= "ui.tip.histshow=Laadt alle waarden van de geselecteerde meting in de grafiek (ook met dubbelklik)" & @LF
    $s &= "ui.btn.refresh=Vernieuwen" & @LF
    $s &= "ui.btn.csvopen=CSV openen" & @LF
    $s &= "ui.tip.csvopen=Opent het geschiedenisbestand, bijv. in Excel" & @LF
    $s &= "ui.btn.histclear=Geschiedenis wissen …" & @LF
    $s &= "ui.btn.clear=Wissen" & @LF
    $s &= "ui.btn.savelog=Opslaan …" & @LF
    $s &= "ui.tip.savelog=Logboek als tekstbestand opslaan" & @LF
    $s &= "ui.btn.openlog=Logbestand openen" & @LF
    $s &= "ui.chk.lograw=Ruwe uitvoer (JSON/tekst) van iperf3 en DiskSpd loggen" & @LF
    $s &= "ui.tip.lograw=Handig bij het oplossen van problemen" & @LF
    $s &= "ui.chk.logfile=Logboek ook naar bestand schrijven" & @LF
    $s &= "ui.tip.logfile=Bestand CCNetSpeedCheck.log in de gegevensmap" & @LF
    $s &= "ui.info.version=Versie %1" & @LF
    $s &= "ui.info.text=CCNetSpeedCheck controleert hoe snel een apparaat in het netwerk werkelijk bereikbaar is:\n\n•  Netwerkdoorvoer met iperf3 – upload en download, TCP of UDP, meerdere parallelle streams (optioneel).\n•  Lees- en schrijfsnelheid op een share of station met Microsoft DiskSpd –\n    sequentieel (grote bestanden) en willekeurig (IOPS, veel kleine bewerkingen).\n•  Latentie en pakketverlies via ping.\n\nAlle doorvoerwaarden worden grafisch vergeleken met de gangbare netwerksnelheden 10 Mbit/s, 100 Mbit/s, 1 Gbit/s,\noptioneel 2,5/5/7,5 Gbit/s, 10 Gbit/s en 40 Gbit/s, en beoordeeld ten opzichte van de verwachte verbinding.\n\nVereisten:\n•  diskspd.exe in „tools\diskspd” en – optioneel – iperf3.exe (met cygwin1.dll) in „tools\iperf3”, of een pad in de instellingen.\n•  Voor iperf3: op het externe apparaat draait een iperf3-server („iperf3 -s”, poort 5201) – NAS, Linux-server of een tweede pc\n    (daar volstaat de knop „Deze pc als iperf3-server starten”).\n\nOpdrachtregel (uittreksel):  CCNetSpeedCheck.exe /host=nas01 /share=data /profile=quick /run /report=C:\Rapporten\nas01.html /exit\nAlle parameters: CCNetSpeedCheck.exe /? of de handleiding.\n\nLicentie: GNU GPL v3 of later met een aanvullende voorwaarde voor naamsvermelding (§7 b) – zie LICENSE en NOTICE.\niperf3 (BSD-licentie, ESnet/LBNL) en DiskSpd (MIT-licentie, Microsoft) zijn afzonderlijke programma's en geen onderdeel van dit project." & @LF
    $s &= "ui.btn.web=Projectpagina (GitHub)" & @LF
    $s &= "ui.btn.manual=Handleiding openen" & @LF
    $s &= "ui.btn.license=Licentie tonen" & @LF
    $s &= "ui.btn.dl=%1 downloaden" & @LF
    $s &= "ui.info.datadir=Gegevensmap: %1" & @LF
    $s &= "ui.tip.range=Bereik: %1 – %2" & @LF
    $s &= "ui.pinfo.iperf=iperf3 %1 × %2 s" & @LF
    $s &= "ui.pinfo.disk=DiskSpd %1 × %2 s, %3" & @LF
    $s &= "ui.pinfo.ping=Ping %1×" & @LF
    $s &= "ui.pinfo.none=Geen meting geselecteerd." & @LF
    $s &= "ui.pinfo.duration=Geschatte duur: ca. %1 min" & @LF
    $s &= "ui.pinfo.withfile=(incl. aanmaken van het testbestand)" & @LF
    $s &= "ui.time.elapsed=Verstreken %1" & @LF
    $s &= "ui.time.remaining=nog ca. %1" & @LF
    $s &= "ui.err.noselection=Selecteer ten minste één meting (ping, iperf3 of DiskSpd)." & @LF
    $s &= "ui.err.nohost=Voer het doel in (hostnaam, IPv4- of IPv6-adres)." & @LF
    $s &= "ui.err.noshare=Voer de share op het doel in (bijv. data\test) – of een lokaal pad zoals D:\Test." & @LF
    $s &= "ui.err.nodirection=Geen richting geselecteerd voor iperf3 (Instellingen → iperf3 → Richtingen)." & @LF
    $s &= "ui.log.noiperf=iperf3.exe niet gevonden – netwerkdoorvoer wordt overgeslagen." & @LF
    $s &= "ui.msg.noiperf=iperf3.exe is niet gevonden.\n\nKopieer iperf3 (incl. cygwin1.dll) naar de submap „tools\iperf3” of geef het pad op onder „Instellingen → Programma's”.\n\nDoorgaan zonder meting van de netwerkdoorvoer?" & @LF
    $s &= "ui.log.nodiskspd=diskspd.exe niet gevonden – sharemeting wordt overgeslagen." & @LF
    $s &= "ui.msg.nodiskspd=diskspd.exe is niet gevonden.\n\nKopieer diskspd.exe (of de uitgepakte DiskSpd-map) naar de submap „tools\diskspd” of geef het pad op onder „Instellingen → Programma's”.\n\nDoorgaan zonder sharemeting?" & @LF
    $s &= "ui.err.nothingleft=Er blijft geen uitvoerbare meting over." & @LF
    $s &= "ui.err.nosteps=De meting kon niet worden gestart (geen stappen)." & @LF
    $s &= "ui.status.best=Beste waarde: %1 – %2" & @LF
    $s &= "log.report.saved=Rapport opgeslagen: %1" & @LF
    $s &= "log.report.failed=Rapport kon niet worden opgeslagen: %1" & @LF
    $s &= "ui.err.nohostcheck=Voer eerst een doel in (hostnaam, IPv4- of IPv6-adres)." & @LF
    $s &= "ui.check.title=%1 controleren" & @LF
    $s &= "ui.check.hint=De controle duurt meestal maar enkele seconden, bij onbereikbare apparaten of shares tot ca. 30 seconden. „Annuleren” werkt na de lopende stap." & @LF
    $s &= "ui.check.device=Doel: %1" & @LF
    $s &= "ui.check.resolve=Naam omzetten …" & @LF
    $s &= "ui.check.noresolve=Naam kon niet worden omgezet (DNS/NetBIOS)." & @LF
    $s &= "ui.check.resolved=Omgezet naar %1" & @LF
    $s &= "ui.check.ping=Ping naar %1 …" & @LF
    $s &= "ui.check.noping=Ping: geen antwoord (apparaat offline of ICMP geblokkeerd)" & @LF
    $s &= "ui.check.adapter=Lokale netwerkadapter bepalen …" & @LF
    $s &= "ui.check.port=iperf3-poort %1 controleren …" & @LF
    $s &= "ui.check.portok=iperf3-poort %1: bereikbaar" & @LF
    $s &= "ui.check.portfail=iperf3-poort %1: niet bereikbaar (optioneel – iperf3 -s niet gestart of firewall)" & @LF
    $s &= "ui.check.path=Pad controleren: %1 …" & @LF
    $s &= "ui.check.pathok=Pad bereikbaar: %1" & @LF
    $s &= "ui.check.pathfail=Pad momenteel niet bereikbaar: %1\n        (mogelijk is aanmelden nodig – dat gebeurt tijdens de meting met gebruiker/wachtwoord)" & @LF
    $s &= "ui.check.done=Klaar." & @LF
    $s &= "log.check.canceled=Controle van %1 geannuleerd." & @LF
    $s &= "log.check=Controle:" & @LF
    $s &= "ui.check.wintitle=Controle" & @LF
    $s &= "ui.check.note=Let op: de iperf3-server kan de poortcontrole als afgebroken verbinding loggen." & @LF
    $s &= "ui.wait=Even geduld …" & @LF
    $s &= "ui.dlg.sharefolder=Kies de share of map op het doel:" & @LF
    $s &= "ui.filter.exe=Programma's (*.exe)" & @LF
    $s &= "ui.msg.toolnotfound=%1 is niet gevonden.\n\nGezocht in: geconfigureerd pad, %2 (voorkeur), tools\ (incl. submappen), programmamap en PATH.\n\nDownload: %3" & @LF
    $s &= "ui.wait.starting=%1 wordt gestart …" & @LF
    $s &= "ui.msg.nooutput=(geen uitvoer – bij iperf3 ontbreekt mogelijk cygwin1.dll in dezelfde map)" & @LF
    $s &= "ui.msg.toolfound=%1 gevonden:" & @LF
    $s &= "log.server.stopped=iperf3-server gestopt." & @LF
    $s &= "ui.msg.noiperfshort=iperf3.exe is niet gevonden (Instellingen → Programma's)." & @LF
    $s &= "ui.msg.serverfail=De iperf3-server kon niet worden gestart." & @LF
    $s &= "ui.server.stop=iperf3-server stoppen (poort %1)" & @LF
    $s &= "log.server.started=iperf3-server gestart (PID %1, poort %2)." & @LF
    $s &= "ui.msg.serverinfo=De iperf3-server draait onzichtbaar op de achtergrond op poort %1. Zijn meldingen verschijnen op de pagina „Logboek”; stoppen met dezelfde knop.\n\nAndere computers kunnen nu naar deze pc meten (%2, %3).\n\n%4\nFirewalls van andere fabrikanten worden niet gecontroleerd." & @LF
    $s &= "ui.msg.noresult=Er is nog geen resultaat.\nVoer eerst een meting uit of toon er een uit de geschiedenis." & @LF
    $s &= "ui.dlg.savehtml=HTML-rapport opslaan" & @LF
    $s &= "ui.filter.html=HTML-bestanden (*.html)" & @LF
    $s &= "ui.dlg.savepng=Grafiek opslaan" & @LF
    $s &= "ui.filter.png=PNG-afbeeldingen (*.png)" & @LF
    $s &= "log.png.saved=Grafiek opgeslagen: %1" & @LF
    $s &= "log.png.failed=De grafiek kon niet worden opgeslagen: %1" & @LF
    $s &= "ui.dlg.savecsv=CSV exporteren" & @LF
    $s &= "ui.filter.csv=CSV-bestanden (*.csv)" & @LF
    $s &= "log.csv.saved=CSV geëxporteerd: %1" & @LF
    $s &= "log.csv.failed=Het CSV-bestand kon niet worden geschreven: %1" & @LF
    $s &= "ui.status.copied=Samenvatting naar het klembord gekopieerd." & @LF
    $s &= "ui.hist.count=%1 waarden uit %2 meting(en)" & @LF
    $s &= "ui.hist.newest=de nieuwste %1 worden getoond" & @LF
    $s &= "ui.msg.selectentry=Selecteer eerst een item." & @LF
    $s &= "ui.msg.notinhistory=De meting is niet gevonden in de geschiedenis." & @LF
    $s &= "ui.status.fromhist=Weergegeven: meting van %1 (uit de geschiedenis)" & @LF
    $s &= "ui.msg.clearhist=De volledige geschiedenis definitief verwijderen?" & @LF
    $s &= "log.hist.cleared=Geschiedenis gewist." & @LF
    $s &= "ui.msg.clearfail=De geschiedenis kon niet worden verwijderd." & @LF
    $s &= "ui.dlg.savelog=Logboek opslaan" & @LF
    $s &= "ui.filter.txt=Tekstbestanden (*.txt)" & @LF
    $s &= "ui.file.log=Logboek" & @LF
    $s &= "ui.msg.writefail=Bestand kon niet worden geschreven." & @LF
    $s &= "ui.cmd.title=Opdrachtregel" & @LF
    $s &= "ui.cmd.help=CCNetSpeedCheck.exe [opties]\n\n/host=<naam|IP>       Doel (hostnaam, IPv4 of IPv6)\n/share=<pad>          Share op het doel (bijv. data\test) of lokaal pad\n/user=<gebruiker>     Gebruiker voor de share\n/pass=<wachtwoord>    Wachtwoord (let op: zichtbaar in de proceslijst)\n/port=<n>             iperf3-poort (standaard 5201)\n/profile=<quick|standard|thorough|custom>\n/expected=<Mbit/s>    Verwachte verbinding (0 = automatisch)\n/ip=<auto|4|6|both>   Adres bij hostnamen\n/lang=<auto|de|en|fr|es|it|pl|nl>  Taal van de interface\n/ping /noping  /iperf /noiperf  /disk /nodisk  /tcp /udp\n/run                  Meting direct starten\n/report=<bestand.html>  HTML-rapport na de meting opslaan\n/csv=<bestand.csv>    Resultaten aan CSV-bestand toevoegen\n/exit                 Na de meting afsluiten (alleen met /run)\n\nAfsluitcodes: 0 = OK, 1 = ten minste één meting mislukt, 2 = geannuleerd, 3 = ongeldige invoer" & @LF
    $s &= "ui.msg.restart=De nieuwe taal wordt gebruikt na een herstart van het programma.\n\nNu herstarten?" & @LF
    $s &= "log.hist.saved=Resultaten opgeslagen in de geschiedenis: %1" & @LF
    $s &= "log.hist.failed=Geschiedenis kon niet worden geschreven: %1" & @LF
    $s &= "log.cfg.failed=Instellingen konden niet volledig worden opgeslagen: %1" & @LF
    $s &= "ui.lbl.addr=Adres:" & @LF
    $s &= "ui.items.addr=Automatisch (Windows kiest)|Alleen IPv4|Alleen IPv6|IPv4 en IPv6 na elkaar" & @LF
    $s &= "ui.tip.addr=Alleen bij hostnamen: welk adres van het doel wordt gebruikt.\nAutomatisch = zoals Windows bij het kopiëren.\nBij een vaste keuze wordt via het IP-adres gemeten (share dan via NTLM-aanmelding).\n„IPv4 en IPv6 na elkaar” meet alles twee keer en toont beide resultaten naast elkaar." & @LF
    $s &= "ui.cue.pass=niet opgeslagen" & @LF
    $s &= "ui.err.othershare=Het pad %1 staat op een andere server dan het doel %2.\nVoer alleen de share in (bijv. data\test) – die wordt automatisch op het doel betrokken." & @LF
    $s &= "ui.err.nofamily=Voor %1 is geen %2-adres gevonden.\nKies onder „Adres” een andere optie." & @LF
    $s &= "ui.check.nofamily=Geen %1-adres gevonden" & @LF
    $s &= "log.family.missing=Er is geen %2-adres voor %1." & @LF
    $s &= "log.family.single=%1 heeft alleen een %2-adres – alleen dit wordt gemeten." & @LF
    $s &= "ui.fw.blocked=Windows Firewall is actief (profiel: %1) en geen enkele regel staat inkomende verbindingen naar iperf3 op poort %2 toe. Andere computers kunnen deze pc dan niet bereiken.\n\nNu firewallregels voor iperf3 aanmaken (TCP en UDP, poort %2, alleen voor iperf3.exe)?\nHiervoor zijn beheerdersrechten nodig." & @LF
    $s &= "ui.fw.created=Firewallregels voor iperf3 (poort %1) aangemaakt." & @LF
    $s &= "ui.fw.failed=De firewallregels konden niet worden aangemaakt (geannuleerd of geen beheerdersrechten). De server wordt toch gestart." & @LF
    $s &= "fw.profile.1=Domein" & @LF
    $s &= "fw.profile.2=Privé" & @LF
    $s &= "fw.profile.4=Openbaar" & @LF
    $s &= "fw.state.0=Windows Firewall: inkomende verbindingen naar iperf3 zijn toegestaan." & @LF
    $s &= "fw.state.1=Windows Firewall: uitgeschakeld voor het actieve netwerkprofiel." & @LF
    $s &= "fw.state.2=Windows Firewall: inkomende verbindingen naar iperf3 worden geblokkeerd – andere computers bereiken de server waarschijnlijk niet." & @LF
    $s &= "fw.state.3=Windows Firewall: status kon niet worden bepaald." & @LF
    Return $s
EndFunc   ;==>_LangData_nl

Func _LangData_pl()
    Local $s = ""
    $s &= "@Code=pl" & @LF
    $s &= "@Name=Polski" & @LF
    $s &= "@LangIds=15" & @LF
    $s &= "@Decimal=," & @LF
    $s &= "@Thousands= " & @LF
    $s &= "@DateFormat=dd.MM.yyyy" & @LF
    $s &= "rate.0=–" & @LF
    $s &= "rate.1=Słabo" & @LF
    $s &= "rate.2=Przeciętnie" & @LF
    $s &= "rate.3=Dobrze" & @LF
    $s &= "rate.4=Bardzo dobrze" & @LF
    $s &= "expsrc.manual=ustawione" & @LF
    $s &= "expsrc.adapter=karta lokalna" & @LF
    $s &= "expsrc.estimated=oszacowane" & @LF
    $s &= "expsrc.unknown=nieznane" & @LF
    $s &= "ref.name.10=Ethernet" & @LF
    $s &= "ref.name.100=Fast Ethernet" & @LF
    $s &= "ref.name.1000=Gigabit Ethernet" & @LF
    $s &= "ref.name.2500=2,5 Gigabit Ethernet" & @LF
    $s &= "ref.name.5000=5 Gigabit Ethernet" & @LF
    $s &= "ref.name.7500=Poziom 7,5 Gbit/s" & @LF
    $s &= "ref.name.10000=10 Gigabit Ethernet" & @LF
    $s &= "ref.name.40000=40 Gigabit Ethernet" & @LF
    $s &= "ref.std.intermediate=poziom pośredni" & @LF
    $s &= "class.below=poniżej %1 – %2 % z %1" & @LF
    $s &= "class.top=osiągnięto %1" & @LF
    $s &= "class.reached=osiągnięto %1 – %2 % z %3" & @LF
    $s &= "note.bottleneck=Wyniki niemal dokładnie odpowiadają %1 – ograniczeniem jest prawdopodobnie odcinek %1 (przełącznik, uplink, urządzenie zdalne). Jeśli to zamierzone, ustaw „Oczekiwane łącze” na %1." & @LF
    $s &= "note.iperf.noserver=Brak dostępnego serwera iperf3 pod %1:%2 – przepustowość sieci nie została zmierzona (opcjonalnie – uruchom „iperf3 -s” na urządzeniu)." & @LF
    $s &= "note.iperf.notool=Nie znaleziono iperf3.exe – przepustowość sieci nie została zmierzona (opcjonalnie, zob. Ustawienia → Programy)." & @LF
    $s &= "note.failed=Nieudane pomiary: %1 – zob. szczegóły lub dziennik." & @LF
    $s &= "note.adapterslow=Lokalna karta sieciowa jest połączona tylko z prędkością %1 – w ten sposób nie da się osiągnąć oczekiwanych %2." & @LF
    $s &= "note.below=Znacznie poniżej oczekiwań – sprawdź kabel, port przełącznika, dupleks/negocjację, jakość Wi-Fi i obciążenie urządzenia zdalnego." & @LF
    $s &= "note.above=Wynik przekracza oczekiwane łącze – oczekiwanie jest prawdopodobnie ustawione za nisko." & @LF
    $s &= "note.asymmetry=Wysyłanie i pobieranie różnią się o ponad 30 % – możliwe przyczyny: niezgodność dupleksu, sterownik/offloading, Wi-Fi lub obciążenie po jednej stronie." & @LF
    $s &= "note.retransmits=%1: %2 retransmisji TCP – wskazuje na utratę pakietów lub przeciążenie." & @LF
    $s &= "note.udploss=%1: %2 % utraconych pakietów UDP – zbyt wysoka prędkość docelowa lub przeciążone łącze." & @LF
    $s &= "note.pingloss=Utrata pakietów ping: %1 %." & @LF
    $s &= "note.diskslow=Udział jest znacznie wolniejszy niż sieć – wąskim gardłem jest prawdopodobnie pamięć masowa, podpisywanie/szyfrowanie SMB lub program antywirusowy." & @LF
    $s &= "log.warn=OSTRZEŻENIE:" & @LF
    $s &= "log.error=BŁĄD:" & @LF
    $s &= "log.truncated=[dziennik obcięty]" & @LF
    $s &= "profile.quick=Szybki" & @LF
    $s &= "profile.standard=Standardowy" & @LF
    $s &= "profile.thorough=Dokładny" & @LF
    $s &= "profile.custom=Własny (ustawienia)" & @LF
    $s &= "cache.0=Bez cache + write-through (-Sh)" & @LF
    $s &= "cache.1=Bez cache programowego (-Su)" & @LF
    $s &= "cache.2=Z cache Windows (domyślnie)" & @LF
    $s &= "disk.name.0=Zapis sekwencyjny" & @LF
    $s &= "disk.name.1=Odczyt sekwencyjny" & @LF
    $s &= "disk.name.2=Zapis losowy" & @LF
    $s &= "disk.name.3=Odczyt losowy" & @LF
    $s &= "disk.short.0=Zapis sekw." & @LF
    $s &= "disk.short.1=Odczyt sekw." & @LF
    $s &= "disk.short.2=Zapis losowy" & @LF
    $s &= "disk.short.3=Odczyt losowy" & @LF
    $s &= "disk.err.nodata=DiskSpd nie przesłał żadnych danych." & @LF
    $s &= "disk.err.nooutput=Brak użytecznych danych wyjściowych DiskSpd: %1" & @LF
    $s &= "disk.err.access=Odmowa dostępu – sprawdź prawo zapisu w folderze docelowym. Oryginał: %1" & @LF
    $s &= "disk.err.space=Za mało wolnego miejsca na plik testowy. Oryginał: %1" & @LF
    $s &= "disk.err.network=Ścieżka sieciowa niedostępna (lub już niedostępna). Oryginał: %1" & @LF
    $s &= "disk.err.noresult=DiskSpd nie zwrócił wyniku." & @LF
    $s &= "iperf.err.nooutput=Nie otrzymano użytecznych danych wyjściowych iperf3." & @LF
    $s &= "iperf.err.nothroughput=Dane wyjściowe iperf3 nie zawierają wartości przepustowości." & @LF
    $s &= "iperf.err.refused=Urządzenie %1 jest osiągalne, ale na porcie %2 nie nasłuchuje serwer iperf3 (uruchom tam 'iperf3 -s'). Oryginał: %3" & @LF
    $s &= "iperf.err.noconnect=Brak połączenia z serwerem iperf3 %1:%2 – czy działa tam 'iperf3 -s'? Sprawdź zaporę/port. Oryginał: %3" & @LF
    $s &= "iperf.err.resolve=Nie można rozpoznać nazwy '%1'. Oryginał: %2" & @LF
    $s &= "iperf.err.busy=Serwer iperf3 jest zajęty innym testem – poczekaj chwilę i zmierz ponownie." & @LF
    $s &= "iperf.err.option=Ta wersja iperf3 nie zna jednej z opcji (np. --connect-timeout wymaga 3.8). Wyłącz opcję w ustawieniach lub zaktualizuj iperf3. Oryginał: %1" & @LF
    $s &= "iperf.err.noresult=iperf3 nie zwrócił wyniku." & @LF
    $s &= "step.netinfo=Rozpoznawanie celu i wykrywanie lokalnej karty sieciowej" & @LF
    $s &= "step.ping=Ping / opóźnienie (%1 pakietów)" & @LF
    $s &= "step.iperf.up=iperf3 wysyłanie (ten PC → urządzenie)" & @LF
    $s &= "step.iperf.down=iperf3 pobieranie (urządzenie → ten PC)" & @LF
    $s &= "step.map=Przygotowanie udziału / dysku" & @LF
    $s &= "step.diskspd=DiskSpd: %1 (%2)" & @LF
    $s &= "step.cleanup=Usuwanie pliku testowego" & @LF
    $s &= "step.unmap=Odłączanie dysku" & @LF
    $s &= "status.done=Pomiar zakończony." & @LF
    $s &= "status.canceled=Pomiar anulowany." & @LF
    $s &= "status.creating=tworzenie pliku testowego" & @LF
    $s &= "status.ping=Ping %1 / %2" & @LF
    $s &= "runstatus.running=w toku" & @LF
    $s &= "runstatus.done=zakończony" & @LF
    $s &= "runstatus.canceled=anulowany" & @LF
    $s &= "runstatus.history=z historii" & @LF
    $s &= "log.disk.notests=Nie wybrano testu DiskSpd (Ustawienia → DiskSpd → Testy)." & @LF
    $s &= "log.run.start=Pomiar rozpoczęty: %1 – cel: %2 – profil: %3" & @LF
    $s &= "log.cancel=Anulowanie pomiaru …" & @LF
    $s &= "log.proc.killed=Uruchomiony proces został zakończony." & @LF
    $s &= "log.duration=Czas trwania: %1" & @LF
    $s &= "log.hint=Uwaga:" & @LF
    $s &= "log.command=Polecenie:" & @LF
    $s &= "log.proc.startfail=Nie można uruchomić procesu: %1" & @LF
    $s &= "log.timeout=Przekroczono limit czasu po %1 s – kończenie procesu." & @LF
    $s &= "log.stdout=Wyjście (stdout)" & @LF
    $s &= "log.stderr=Wyjście błędów (stderr)" & @LF
    $s &= "log.exitcode=Kod wyjścia: %1" & @LF
    $s &= "log.localtest=Brak celu sieciowego – test lokalny." & @LF
    $s &= "log.resolvefail=Nie można rozpoznać nazwy '%1' jako adresu IPv4." & @LF
    $s &= "log.resolved=Rozpoznano: %1 → %2" & @LF
    $s &= "log.adapter=Karta lokalna: %1 – łącze %2" & @LF
    $s &= "log.adapter.unknown=Prędkość łącza lokalnej karty nieznana (kod %1)" & @LF
    $s &= "log.ping=Ping: śr. %1, %2" & @LF
    $s &= "log.result=Wynik: %1" & @LF
    $s &= "log.mapped=Udział %1 tymczasowo podłączony jako %2." & @LF
    $s &= "log.connected=Połączono z %1 jako użytkownik %2." & @LF
    $s &= "log.freespace=Wolne miejsce w celu: %1 GB" & @LF
    $s &= "log.testfile=Plik testowy: %1 (%2 MB)" & @LF
    $s &= "log.testfile.kept=Plik testowy zachowany: %1" & @LF
    $s &= "log.testfile.deleted=Plik testowy usunięty: %1" & @LF
    $s &= "log.testfile.delfail=Nie można usunąć pliku testowego: %1" & @LF
    $s &= "log.unmapped=Dysk %1 odłączony." & @LF
    $s &= "log.unmapfail=Nie można odłączyć dysku %1." & @LF
    $s &= "log.disconnected=Połączenie z %1 zamknięte." & @LF
    $s &= "skip.notool=Nie znaleziono iperf3.exe (Ustawienia → Programy) – przepustowość sieci nie została zmierzona." & @LF
    $s &= "skip.noserver=Brak dostępnego serwera iperf3 pod %1:%2 – przepustowość sieci nie została zmierzona." & @LF
    $s &= "err.iperf.start=Nie można uruchomić iperf3." & @LF
    $s &= "err.iperf.timeout=Przekroczono limit czasu – iperf3 został zakończony." & @LF
    $s &= "err.skipped=Pominięto: %1" & @LF
    $s &= "err.diskspd.notfound=Nie znaleziono diskspd.exe (Ustawienia → Programy)." & @LF
    $s &= "err.diskspd.start=Nie można uruchomić DiskSpd." & @LF
    $s &= "err.diskspd.timeout=Przekroczono limit czasu – DiskSpd został zakończony." & @LF
    $s &= "err.ping.noreply=Brak odpowiedzi – urządzenie offline lub ICMP (ping) zablokowany przez zaporę." & @LF
    $s &= "err.disk.nopath=Nie podano ścieżki do udziału / dysku." & @LF
    $s &= "err.disk.map=Nie można podłączyć udziału %1: %2" & @LF
    $s &= "err.disk.login=Logowanie do %1 nie powiodło się: %2" & @LF
    $s &= "err.disk.nodir=Folder docelowy '%1' jest niedostępny lub nie istnieje." & @LF
    $s &= "err.disk.space=Za mało wolnego miejsca w celu (wolne %1 MB, wymagane %2 MB). Wybierz mniejszy plik testowy." & @LF
    $s &= "err.disk.nowrite=Brak prawa zapisu w folderze docelowym '%1'." & @LF
    $s &= "err.disk.create=Nie można utworzyć pliku testowego (%1)" & @LF
    $s &= "map.err.2=Odmowa dostępu." & @LF
    $s &= "map.err.3=Litera dysku jest już używana." & @LF
    $s &= "map.err.4=Nieprawidłowa litera dysku." & @LF
    $s &= "map.err.5=Udział nie istnieje lub jest nieprawidłowy." & @LF
    $s &= "map.err.6=Nieprawidłowe hasło." & @LF
    $s &= "map.err.1219=Istnieje już połączenie z tym serwerem z innymi poświadczeniami (błąd 1219). Mierz bez użytkownika/hasła lub rozłącz istniejące połączenie (net use)." & @LF
    $s &= "map.err.53=Nie znaleziono ścieżki sieciowej (błąd 53)." & @LF
    $s &= "map.err.67=Nie znaleziono nazwy sieciowej (błąd 67)." & @LF
    $s &= "map.err.1326=Logowanie nie powiodło się – nieprawidłowa nazwa użytkownika lub hasło (błąd 1326)." & @LF
    $s &= "map.err.86=Nieprawidłowe hasło (błąd 86)." & @LF
    $s &= "map.err.ext5=Odmowa dostępu (błąd 5)." & @LF
    $s &= "map.err.win=Błąd systemu Windows %1: %2" & @LF
    $s &= "map.err.unknown=Nieznany błąd (%1)." & @LF
    $s &= "res.ping.name=Ping / opóźnienie" & @LF
    $s &= "res.ping.short=Ping" & @LF
    $s &= "res.net.up=Sieć wysyłanie (ten PC → urządzenie)" & @LF
    $s &= "res.net.up.short=Wysyłanie" & @LF
    $s &= "res.net.down=Sieć pobieranie (urządzenie → ten PC)" & @LF
    $s &= "res.net.down.short=Pobieranie" & @LF
    $s &= "res.disk.name=Udział: %1 (bloki %2)" & @LF
    $s &= "res.drive.name=Dysk: %1 (bloki %2)" & @LF
    $s &= "extra.ping=min %1 / maks %2 · utrata %3 %" & @LF
    $s &= "extra.udp=Jitter %1 · utrata %2 %" & @LF
    $s &= "extra.streams=strumienie: %1 · %2 s" & @LF
    $s &= "extra.disk=%1 IOPS · śr. opóźnienie %2" & @LF
    $s &= "csv.header=RunID;Time;Computer;Target;IP;Share;Kind;Test;ShortName;Mbit_s;MB_s;IOPS;Latency_ms;P1;P2;P3;P4;Extra;Rating;Percent;Link_Mbit;Adapter;Expected_Mbit;Expected_Source;Profile;Status;Error;Command" & @LF
    $s &= "chart.nodata.title=Brak pomiarów" & @LF
    $s &= "chart.nodata.text=Wprowadź cel, wybierz zakres i kliknij „Rozpocznij pomiar”. Wyniki są porównywane z 10 Mbit/s, 100 Mbit/s, 1 Gbit/s, 10 Gbit/s, 40 Gbit/s i poziomami multi-gig." & @LF
    $s &= "chart.target=Cel: %1" & @LF
    $s &= "chart.localtest=Test dysku lokalnego" & @LF
    $s &= "chart.profile=Profil: %1" & @LF
    $s &= "chart.adapter=Karta lokalna: %1" & @LF
    $s &= "chart.adapter.unknown=Karta lokalna: %1 (prędkość nieznana)" & @LF
    $s &= "chart.expected=Oczekiwane: %1 (%2, netto ≈ %3)" & @LF
    $s &= "log.expected.changed=Zmieniono oczekiwane łącze: %1 – ocena przeliczona." & @LF
    $s &= "chart.share=Udział: %1" & @LF
    $s &= "chart.best=Najlepsza przepustowość" & @LF
    $s &= "chart.novalue=brak wartości przepustowości" & @LF
    $s &= "chart.rating=Ocena" & @LF
    $s &= "chart.nodata=Brak danych" & @LF
    $s &= "chart.pctexp=%1 % oczekiwań" & @LF
    $s &= "chart.level=Poziom: %1" & @LF
    $s &= "chart.upload=Wysyłanie %1" & @LF
    $s &= "chart.download=Pobieranie %1" & @LF
    $s &= "chart.ping=Ping śr. %1" & @LF
    $s &= "chart.pingerr=Ping: %1" & @LF
    $s &= "chart.morenotes=… więcej uwag w raporcie" & @LF
    $s &= "chart.nonotes=Nie wykryto problemów." & @LF
    $s &= "chart.compare=Porównanie z typowymi prędkościami sieci" & @LF
    $s &= "chart.logscale=skala log." & @LF
    $s &= "chart.novalues=Brak wartości przepustowości." & @LF
    $s &= "chart.skip.1=nie zmierzono – brak dostępnego serwera iperf3" & @LF
    $s &= "chart.skip.2=nie zmierzono – nie znaleziono iperf3.exe" & @LF
    $s &= "chart.error=Błąd: %1" & @LF
    $s &= "chart.legend.random=Dostęp losowy" & @LF
    $s &= "chart.legend.expected=Oczekiwane" & @LF
    $s &= "rep.title=Test połączenia" & @LF
    $s &= "rep.time=Data" & @LF
    $s &= "rep.computer=Komputer" & @LF
    $s &= "rep.target=Cel" & @LF
    $s &= "rep.share=Udział" & @LF
    $s &= "rep.sharedrive=Udział / dysk" & @LF
    $s &= "rep.adapter=Karta" & @LF
    $s &= "rep.localadapter=Karta lokalna" & @LF
    $s &= "rep.speedunknown=prędkość nieznana" & @LF
    $s &= "rep.expected=Oczekiwane" & @LF
    $s &= "rep.expectedlink=Oczekiwane łącze" & @LF
    $s &= "rep.expectedval=%1 (%2) – TCP netto ≈ %3" & @LF
    $s &= "rep.profile=Profil" & @LF
    $s &= "rep.status=Stan" & @LF
    $s &= "rep.profilestatus=Profil / stan" & @LF
    $s &= "rep.duration=Czas trwania" & @LF
    $s &= "rep.level=Poziom" & @LF
    $s &= "rep.notmeasured=nie zmierzono" & @LF
    $s &= "rep.error=Błąd" & @LF
    $s &= "rep.avg=śr." & @LF
    $s &= "rep.notes=Uwagi" & @LF
    $s &= "rep.localdrive=dysk lokalny" & @LF
    $s &= "rep.createdwith=utworzono za pomocą" & @LF
    $s &= "rep.facts=Najważniejsze dane" & @LF
    $s &= "rep.chart=Wykres" & @LF
    $s &= "rep.results=Wyniki" & @LF
    $s &= "rep.col.test=Test" & @LF
    $s &= "rep.col.throughput=Przepustowość" & @LF
    $s &= "rep.col.share=Udział w oczekiwaniu" & @LF
    $s &= "rep.col.rating=Ocena" & @LF
    $s &= "rep.col.details=Szczegóły" & @LF
    $s &= "rep.norating=bez oceny" & @LF
    $s &= "rep.col.standard=Standard" & @LF
    $s &= "rep.col.nominal=Nominalnie" & @LF
    $s &= "rep.col.net=TCP netto (≈ %1 %)" & @LF
    $s &= "rep.col.best=Najlepszy wynik" & @LF
    $s &= "rep.reached=osiągnięto (%1 %)" & @LF
    $s &= "rep.exceeded=wyraźnie przekroczono" & @LF
    $s &= "rep.nethint=Wartości netto uwzględniają narzut Ethernet, IP i TCP (MTU 1500). Porównanie wykorzystuje najlepszą przepustowość tego pomiaru." & @LF
    $s &= "rep.params=Parametry pomiaru" & @LF
    $s &= "rep.param.iperf=Czas %1 s, pominięty rozruch %2 s, strumienie równoległe: %3, protokół %4, port %5" & @LF
    $s &= "rep.param.disk1=Plik testowy %1 MB, czas %2 s + %3 s rozgrzewki" & @LF
    $s &= "rep.param.disk2=sekwencyjnie %1 KB × kolejka %2 × wątki: %3, losowo %4 KB × kolejka %5 × wątki: %6" & @LF
    $s &= "rep.version=Wersja %1" & @LF
    $s &= "rep.commands=Użyte polecenia" & @LF
    $s &= "rep.paramhint=Uwaga: parametry odnoszą się do bieżących ustawień. Dla pomiarów wczytanych z historii mogą się różnić – rozstrzygające są wiersze poleceń." & @LF
    $s &= "rep.tools=Narzędzia pomiarowe" & @LF
    $s &= "log.app.start=Uruchomiono %1. Folder danych: %2" & @LF
    $s &= "log.portable=przenośny" & @LF
    $s &= "log.language=Język: %1" & @LF
    $s &= "ui.status.cancelreq=Zażądano anulowania …" & @LF
    $s &= "ui.msg.saved=Zapisano ustawienia:" & @LF
    $s &= "ui.msg.reset=Przywrócić wszystkie ustawienia domyślne?\n(Wpisy na stronie „Pomiar”, ścieżki programów i język zostaną zachowane.)" & @LF
    $s &= "ui.msg.nohistory=Historia jest jeszcze pusta." & @LF
    $s &= "ui.msg.nologfile=Plik dziennika jeszcze nie istnieje.\nWłącz opcję „Zapisuj dziennik również do pliku”." & @LF
    $s &= "ui.docfile=docs\Manual.pl.md" & @LF
    $s &= "log.server.ended=Serwer iperf3 zakończył działanie." & @LF
    $s &= "ui.msg.exitrunning=Pomiar jest w toku. Anulować go i zakończyć?" & @LF
    $s &= "ui.notfound=nie znaleziono" & @LF
    $s &= "ui.wintitle=sprawdzanie prędkości połączenia" & @LF
    $s &= "ui.subtitle=Mierz i porównuj prędkość sieci i udziałów" & @LF
    $s &= "ui.server.start=Uruchom ten PC jako serwer iperf3" & @LF
    $s &= "ui.server.tip=Uruchamia 'iperf3 -s' w oknie konsoli, aby inne komputery (np. z CCNetSpeedCheck) mogły mierzyć połączenie z tym PC.\nPonowne kliknięcie zatrzymuje serwer." & @LF
    $s &= "ui.tab.measure=Pomiar" & @LF
    $s &= "ui.tab.settings=Ustawienia" & @LF
    $s &= "ui.tab.history=Historia" & @LF
    $s &= "ui.tab.log=Dziennik" & @LF
    $s &= "ui.tab.info=Informacje" & @LF
    $s &= "ui.grp.target=Cel" & @LF
    $s &= "ui.lbl.host=Cel (nazwa hosta, adres IPv4 lub IPv6):" & @LF
    $s &= "ui.tip.host=Mierzone urządzenie – np. NAS lub serwer. Ping, iperf3 i pomiar udziału dotyczą tego celu.\nAdresy IPv6 także z indeksem strefy (fe80::1%12) lub w nawiasach kwadratowych." & @LF
    $s &= "ui.btn.check=Sprawdź" & @LF
    $s &= "ui.tip.check=Szybkie sprawdzenie rozpoznawania nazwy, pingu, karty lokalnej, portu iperf3 i udziału" & @LF
    $s &= "ui.chk.iperf=Przepustowość sieci (iperf3, opcja)" & @LF
    $s &= "ui.tip.iperf=Mierzy czystą przepustowość sieci (wysyłanie i pobieranie) za pomocą iperf3.\nOpcjonalnie: na urządzeniu musi działać serwer iperf3 ('iperf3 -s').\nJeśli jest niedostępny, wyświetlana jest tylko uwaga – pozostałe pomiary działają normalnie." & @LF
    $s &= "ui.lbl.port=Port:" & @LF
    $s &= "ui.tip.port=Port TCP/UDP serwera iperf3 (domyślnie 5201)" & @LF
    $s &= "ui.chk.disk=Mierz udział na celu (DiskSpd)" & @LF
    $s &= "ui.tip.disk=Mierzy prędkość odczytu i zapisu na udziale celu (\\<cel>\<udział>) – lub na dysku lokalnym (D:\Test)." & @LF
    $s &= "ui.cue.share=udział\folder, np. dane\test  (lokalnie: D:\Test)" & @LF
    $s &= "ui.tip.share=Udział i opcjonalny podfolder na celu, np. dane\speedtest – mierzone jest \\<cel>\dane\speedtest.\nWklejona ścieżka \\<cel>\… jest dzielona automatycznie. Ścieżka lokalna jak D:\Test mierzy dysk tego PC.\nWymagane jest prawo zapisu; plik testowy jest usuwany po pomiarze (konfigurowalne)." & @LF
    $s &= "ui.tip.browse=Wybierz folder" & @LF
    $s &= "ui.lbl.user=Użytkownik:" & @LF
    $s &= "ui.cue.optional=opcjonalnie" & @LF
    $s &= "ui.tip.user=Opcjonalnie: użytkownik udziału (np. NAS\admin lub DOMENA\użytkownik).\nPuste = bieżące logowanie Windows." & @LF
    $s &= "ui.lbl.pass=Hasło:" & @LF
    $s &= "ui.tip.pass=Hasło podanego użytkownika. Nie jest zapisywane." & @LF
    $s &= "ui.grp.scope=Zakres" & @LF
    $s &= "ui.lbl.ping=Ping / opóźnienie:" & @LF
    $s &= "ui.items.yesno=Tak|Nie" & @LF
    $s &= "ui.tip.ping=Wysyła kilka pingów i wyznacza śr./min/maks oraz utratę pakietów." & @LF
    $s &= "ui.lbl.profile=Profil:" & @LF
    $s &= "ui.tip.profile=Szybki / Standardowy / Dokładny określają czas, rozmiar pliku testowego i liczbę pingów.\nWłasny używa wartości ze strony „Ustawienia”." & @LF
    $s &= "ui.lbl.expected=Oczekiwane łącze:" & @LF
    $s &= "ui.hint.expected=Można zmienić w dowolnej chwili – także w trakcie lub po pomiarze; ocena jest od razu przeliczana." & @LF
    $s &= "ui.exp.auto=Automatycznie (karta lokalna)" & @LF
    $s &= "ui.tip.expected=Odniesienie dla oceny (domyślnie: 1 Gbit/s).\nAutomatycznie = prędkość łącza karty sieciowej, przez którą osiągany jest cel.\nMożna zmienić w dowolnej chwili – także w trakcie lub po pomiarze; ocena jest od razu przeliczana." & @LF
    $s &= "ui.grp.run=Przebieg" & @LF
    $s &= "ui.btn.start=Rozpocznij pomiar" & @LF
    $s &= "ui.tip.start=Wykonuje kolejno wszystkie wybrane pomiary." & @LF
    $s &= "ui.btn.cancel=Anuluj" & @LF
    $s &= "ui.status.preparing=Przygotowywanie pomiaru …" & @LF
    $s &= "ui.status.ready=Gotowe." & @LF
    $s &= "ui.grp.export=Eksport wyniku" & @LF
    $s &= "ui.btn.html=Raport HTML …" & @LF
    $s &= "ui.tip.html=Raport z wykresem, tabelą wyników, uwagami i parametrami (jeden plik)" & @LF
    $s &= "ui.btn.png=Wykres jako PNG …" & @LF
    $s &= "ui.btn.copy=Kopiuj tekst" & @LF
    $s &= "ui.tip.copy=Kopiuje podsumowanie tekstowe do schowka (np. do zgłoszeń lub e-maili)" & @LF
    $s &= "ui.btn.csv=Eksportuj CSV …" & @LF
    $s &= "ui.grp.programs=Programy" & @LF
    $s &= "ui.cue.iperfpath=puste = wyszukiwanie automatyczne (tools\iperf3\, tools\, folder programu, PATH)" & @LF
    $s &= "ui.tip.iperfpath=Ścieżka do iperf3.exe (bezwzględna lub względna wobec folderu programu, dozwolone %ZMIENNE%).\nKompilacje dla Windows zwykle wymagają cygwin1.dll w tym samym folderze." & @LF
    $s &= "ui.tip.choose=Wybierz %1" & @LF
    $s &= "ui.btn.version=Sprawdź wersję" & @LF
    $s &= "ui.tip.iperfversion=Wyszukuje iperf3.exe i uruchamia go z --version" & @LF
    $s &= "ui.btn.download=Strona pobierania" & @LF
    $s &= "ui.cue.diskpath=puste = wyszukiwanie automatyczne (tools\diskspd\, tools\diskspd\amd64\, tools\, folder programu, PATH)" & @LF
    $s &= "ui.tip.diskpath=Ścieżka do diskspd.exe (zgodnie z architekturą Windows: amd64, x86 lub ARM64)." & @LF
    $s &= "ui.tip.diskversion=Wyszukuje diskspd.exe i pokazuje jego wersję" & @LF
    $s &= "ui.grp.iperf=iperf3 – przepustowość sieci" & @LF
    $s &= "ui.lbl.iperfdur=Czas na kierunek (s):" & @LF
    $s &= "ui.tip.iperfdur=Dotyczy profilu „Własny” (-t)." & @LF
    $s &= "ui.lbl.omit=Pomiń rozruch (s):" & @LF
    $s &= "ui.tip.omit=Pierwsze sekundy (TCP slow start) nie są liczone (-O). Profil „Własny”." & @LF
    $s &= "ui.lbl.streams=Strumienie równoległe:" & @LF
    $s &= "ui.tip.streams=Liczba równoległych połączeń (-P). Od 1 Gbit/s 2–8 strumieni jest bardziej realistycznych niż jeden." & @LF
    $s &= "ui.lbl.directions=Kierunki:" & @LF
    $s &= "ui.tip.up=Ten PC wysyła, urządzenie odbiera." & @LF
    $s &= "ui.tip.down=Urządzenie wysyła, ten PC odbiera (-R)." & @LF
    $s &= "ui.lbl.protocol=Protokół:" & @LF
    $s &= "ui.tip.protocol=TCP: rzeczywista przepustowość z kontrolą przepływu.\nUDP: stała prędkość wysyłania, daje jitter i utratę pakietów." & @LF
    $s &= "ui.lbl.udp=UDP Mbit/s:" & @LF
    $s &= "ui.tip.udp=Łączna docelowa prędkość UDP w Mbit/s (dzielona między strumienie)." & @LF
    $s &= "ui.lbl.window=Rozmiar okna TCP (-w):" & @LF
    $s &= "ui.tip.window=Puste = domyślne ustawienie systemu. Przykłady: 256K, 1M, 4M" & @LF
    $s &= "ui.lbl.ctimeout=Limit czasu połączenia (ms, 0 = wył.):" & @LF
    $s &= "ui.tip.ctimeout=--connect-timeout (iperf3 3.8 lub nowszy). Dla starszych wersji ustaw 0." & @LF
    $s &= "ui.lbl.extra=Dodatkowe parametry:" & @LF
    $s &= "ui.tip.iperfextra=Przekazywane bez zmian do iperf3 (np. -Z, --dont-fragment, -l 64K)." & @LF
    $s &= "ui.hint.server=Pomiary odwrotne: przycisk „Uruchom ten PC jako serwer iperf3” w nagłówku czyni ten PC punktem zdalnym dla innych komputerów." & @LF
    $s &= "ui.grp.diskspd=DiskSpd – udział / dysk" & @LF
    $s &= "ui.lbl.filesize=Plik testowy (MB):" & @LF
    $s &= "ui.tip.filesize=Profil „Własny”. Dla udziałów wybierz znacznie więcej niż pamięć RAM serwera, w przeciwnym razie mierzona jest jego pamięć podręczna." & @LF
    $s &= "ui.lbl.diskdur=Czas na test (s):" & @LF
    $s &= "ui.tip.diskdur=Profil „Własny” (-d)." & @LF
    $s &= "ui.lbl.warmup=Rozgrzewka (s):" & @LF
    $s &= "ui.tip.warmup=Wykonywana przed pomiarem i nieliczona (-W). Profil „Własny”." & @LF
    $s &= "ui.lbl.cache=Cache:" & @LF
    $s &= "ui.tip.cache=-Sh: bez pamięci podręcznej Windows i bez pamięci zapisu (realistycznie, domyślnie).\n-Su: wyłączona tylko pamięć podręczna Windows.\nDomyślnie: z pamięcią podręczną (często nierealistycznie wysokie wartości)." & @LF
    $s &= "ui.lbl.block=Blok (KB)" & @LF
    $s &= "ui.lbl.queue=Kolejka" & @LF
    $s &= "ui.lbl.seq=Sekwencyjnie:" & @LF
    $s &= "ui.tip.seqblock=Rozmiar bloku dla testów sekwencyjnych (domyślnie 1024 KB = 1 MiB)" & @LF
    $s &= "ui.tip.queue=Oczekujące operacje we/wy na wątek (-o)" & @LF
    $s &= "ui.lbl.rnd=Losowo:" & @LF
    $s &= "ui.tip.rndblock=Rozmiar bloku dla dostępu losowego (domyślnie 4 KB)" & @LF
    $s &= "ui.lbl.tests=Testy:" & @LF
    $s &= "ui.chk.seqw=Zapis sekw." & @LF
    $s &= "ui.tip.seqw=Zapis sekwencyjny – kopiowanie/kopie zapasowe dużych plików" & @LF
    $s &= "ui.chk.seqr=Odczyt sekw." & @LF
    $s &= "ui.tip.seqr=Odczyt sekwencyjny – otwieranie/przywracanie dużych plików" & @LF
    $s &= "ui.chk.rndw=Zapis losowy" & @LF
    $s &= "ui.tip.rndw=Małe losowe zapisy – bazy danych, wiele małych plików" & @LF
    $s &= "ui.chk.rndr=Odczyt losowy" & @LF
    $s &= "ui.tip.rndr=Małe losowe odczyty" & @LF
    $s &= "ui.chk.random=Zapisuj dane losowe (-Z, przeciw kompresji/deduplikacji)" & @LF
    $s &= "ui.tip.random=Zapobiega zawyżonym wynikom na pamięciach z kompresją lub deduplikacją." & @LF
    $s &= "ui.chk.delete=Usuń plik testowy po pomiarze" & @LF
    $s &= "ui.tip.delete=Zalecane. Wyłącz, aby nie tworzyć go ponownie przy kolejnych pomiarach." & @LF
    $s &= "ui.chk.map=Tymczasowo podłącz ścieżkę UNC jako dysk na czas pomiaru" & @LF
    $s &= "ui.tip.map=Tymczasowo podłącza \\serwer\udział do wolnej litery dysku, a następnie go odłącza. Zwykle niepotrzebne: DiskSpd mierzy ścieżkę UNC bezpośrednio, a logowanie użytkownikiem/hasłem działa także bez litery dysku." & @LF
    $s &= "ui.tip.diskextra=Przekazywane bez zmian do DiskSpd (np. -g500 do ograniczania, -D dla statystyk w interwałach)." & @LF
    $s &= "ui.grp.general=Ping i ogólne" & @LF
    $s &= "ui.lbl.pingcount=Liczba pingów:" & @LF
    $s &= "ui.tip.custom=Profil „Własny”." & @LF
    $s &= "ui.lbl.pingtimeout=Limit czasu pingu (ms):" & @LF
    $s &= "ui.tip.pingtimeout=Czas oczekiwania na ping" & @LF
    $s &= "ui.chk.autohist=Automatycznie zapisuj wyniki w historii" & @LF
    $s &= "ui.tip.autohist=Zapisuje każdy zakończony pomiar w pliku historii (CSV)." & @LF
    $s &= "ui.chk.openreport=Otwórz raport HTML po zapisaniu" & @LF
    $s &= "ui.chk.multigig=Pokaż linie odniesienia 2,5/5/7,5 Gbit/s (multi-gig)" & @LF
    $s &= "ui.tip.multigig=Dodatkowe poziomy odniesienia 2,5 Gbit/s, 5 Gbit/s i 7,5 Gbit/s na wykresie, w poziomie i raporcie" & @LF
    $s &= "ui.chk.csvcomma=CSV z przecinkiem dziesiętnym (Excel polski/niemiecki)" & @LF
    $s &= "ui.tip.csvcomma=Wył. = kropka dziesiętna (międzynarodowo)" & @LF
    $s &= "ui.lbl.scale=Skala wykresu do:" & @LF
    $s &= "ui.items.scale=Automatycznie|10 Gbit/s|100 Gbit/s (pokazuje 40 Gbit/s)" & @LF
    $s &= "ui.tip.scale=Automatycznie: do 10 Gbit/s, do 100 Gbit/s przy wyższych wartościach lub oczekiwaniu.\n100 Gbit/s: linia 40 Gbit/s zawsze widoczna, niższe zakresy nieco ściśnięte." & @LF
    $s &= "ui.grp.rating=Ocena" & @LF
    $s &= "ui.lbl.rexc=„Bardzo dobrze” od (% oczekiwania netto):" & @LF
    $s &= "ui.lbl.rgood=„Dobrze” od (%):" & @LF
    $s &= "ui.lbl.rok=„Przeciętnie” od (%), poniżej „Słabo”:" & @LF
    $s &= "ui.lbl.eff=Wydajność TCP netto (% wartości nominalnej):" & @LF
    $s &= "ui.tip.eff=Część prędkości nominalnej pozostająca jako dane użytkowe po narzucie Ethernet/IP/TCP (MTU 1500: ok. 95 %)." & @LF
    $s &= "ui.hint.rating=Przykład: 1 Gbit/s × 95 % ≈ 950 Mbit/s użytecznej przepustowości TCP. Wynik 810 Mbit/s odpowiada więc 85 % („Bardzo dobrze”). Dostęp losowy (IOPS) nie jest oceniany względem łącza." & @LF
    $s &= "ui.btn.save=Zapisz ustawienia" & @LF
    $s &= "ui.tip.save=Zapisuje wszystkie ustawienia w pliku INI (dzieje się to też automatycznie przy zamykaniu)." & @LF
    $s &= "ui.btn.revert=Odrzuć zmiany" & @LF
    $s &= "ui.tip.revert=Wczytuje ostatnio zapisane ustawienia" & @LF
    $s &= "ui.btn.defaults=Domyślne" & @LF
    $s &= "ui.btn.datadir=Otwórz folder danych" & @LF
    $s &= "ui.tip.datadir=Folder z plikiem INI, historią i dziennikiem" & @LF
    $s &= "ui.lbl.language=Język / Language:" & @LF
    $s &= "ui.tip.language=Automatycznie = język wyświetlania Windows. Zmiana zacznie obowiązywać po ponownym uruchomieniu programu.\nInne języki: plik lang\<kod>.lng obok programu." & @LF
    $s &= "ui.lang.auto=Automatycznie (Windows)" & @LF
    $s &= "ui.hist.columns=Data|Cel|Udział|Test|Wynik|MB/s|IOPS|Opóźnienie|Ocena|Szczegóły" & @LF
    $s &= "ui.btn.histshow=Pokaż pomiar" & @LF
    $s &= "ui.tip.histshow=Wczytuje wszystkie wartości zaznaczonego pomiaru na wykres (także dwukrotnym kliknięciem)" & @LF
    $s &= "ui.btn.refresh=Odśwież" & @LF
    $s &= "ui.btn.csvopen=Otwórz CSV" & @LF
    $s &= "ui.tip.csvopen=Otwiera plik historii, np. w Excelu" & @LF
    $s &= "ui.btn.histclear=Wyczyść historię …" & @LF
    $s &= "ui.btn.clear=Wyczyść" & @LF
    $s &= "ui.btn.savelog=Zapisz …" & @LF
    $s &= "ui.tip.savelog=Zapisz dziennik jako plik tekstowy" & @LF
    $s &= "ui.btn.openlog=Otwórz plik dziennika" & @LF
    $s &= "ui.chk.lograw=Zapisuj w dzienniku surowe dane (JSON/tekst) z iperf3 i DiskSpd" & @LF
    $s &= "ui.tip.lograw=Przydatne przy rozwiązywaniu problemów" & @LF
    $s &= "ui.chk.logfile=Zapisuj dziennik również do pliku" & @LF
    $s &= "ui.tip.logfile=Plik CCNetSpeedCheck.log w folderze danych" & @LF
    $s &= "ui.info.version=Wersja %1" & @LF
    $s &= "ui.info.text=CCNetSpeedCheck sprawdza, jak szybko urządzenie w sieci jest naprawdę osiągalne:\n\n•  Przepustowość sieci z iperf3 – wysyłanie i pobieranie, TCP lub UDP, kilka równoległych strumieni (opcjonalnie).\n•  Prędkość odczytu i zapisu na udziale lub dysku z Microsoft DiskSpd –\n    sekwencyjnie (duże pliki) i losowo (IOPS, wiele małych operacji).\n•  Opóźnienie i utrata pakietów przez ping.\n\nWszystkie przepustowości są graficznie porównywane z typowymi prędkościami sieci 10 Mbit/s, 100 Mbit/s, 1 Gbit/s,\nopcjonalnie 2,5/5/7,5 Gbit/s, 10 Gbit/s i 40 Gbit/s, oraz oceniane względem oczekiwanego łącza.\n\nWymagania:\n•  diskspd.exe w „tools\diskspd” i – opcjonalnie – iperf3.exe (z cygwin1.dll) w „tools\iperf3” lub ścieżka w ustawieniach.\n•  Dla iperf3: na urządzeniu zdalnym działa serwer iperf3 („iperf3 -s”, port 5201) – NAS, serwer Linux lub drugi PC\n    (tam wystarczy przycisk „Uruchom ten PC jako serwer iperf3”).\n\nWiersz poleceń (fragment):  CCNetSpeedCheck.exe /host=nas01 /share=dane /profile=quick /run /report=C:\Raporty\nas01.html /exit\nWszystkie parametry: CCNetSpeedCheck.exe /? lub podręcznik.\n\nLicencja: GNU GPL v3 lub nowsza z dodatkowym warunkiem uznania autorstwa (§7 b) – zob. LICENSE i NOTICE.\niperf3 (licencja BSD, ESnet/LBNL) i DiskSpd (licencja MIT, Microsoft) to osobne programy i nie są częścią tego projektu." & @LF
    $s &= "ui.btn.web=Strona projektu (GitHub)" & @LF
    $s &= "ui.btn.manual=Otwórz podręcznik" & @LF
    $s &= "ui.btn.license=Pokaż licencję" & @LF
    $s &= "ui.btn.dl=Pobierz %1" & @LF
    $s &= "ui.info.datadir=Folder danych: %1" & @LF
    $s &= "ui.tip.range=Zakres: %1 – %2" & @LF
    $s &= "ui.pinfo.iperf=iperf3 %1 × %2 s" & @LF
    $s &= "ui.pinfo.disk=DiskSpd %1 × %2 s, %3" & @LF
    $s &= "ui.pinfo.ping=Ping %1×" & @LF
    $s &= "ui.pinfo.none=Nie wybrano pomiaru." & @LF
    $s &= "ui.pinfo.duration=Szacowany czas: ok. %1 min" & @LF
    $s &= "ui.pinfo.withfile=(wraz z tworzeniem pliku testowego)" & @LF
    $s &= "ui.time.elapsed=Upłynęło %1" & @LF
    $s &= "ui.time.remaining=pozostało ok. %1" & @LF
    $s &= "ui.err.noselection=Wybierz co najmniej jeden pomiar (ping, iperf3 lub DiskSpd)." & @LF
    $s &= "ui.err.nohost=Wprowadź cel (nazwę hosta, adres IPv4 lub IPv6)." & @LF
    $s &= "ui.err.noshare=Wprowadź udział na celu (np. dane\test) – lub ścieżkę lokalną, np. D:\Test." & @LF
    $s &= "ui.err.nodirection=Nie wybrano kierunku dla iperf3 (Ustawienia → iperf3 → Kierunki)." & @LF
    $s &= "ui.log.noiperf=Nie znaleziono iperf3.exe – pomiar przepustowości sieci zostaje pominięty." & @LF
    $s &= "ui.msg.noiperf=Nie znaleziono iperf3.exe.\n\nSkopiuj iperf3 (wraz z cygwin1.dll) do podfolderu „tools\iperf3” lub podaj ścieżkę w „Ustawienia → Programy”.\n\nKontynuować bez pomiaru przepustowości sieci?" & @LF
    $s &= "ui.log.nodiskspd=Nie znaleziono diskspd.exe – pomiar udziału zostaje pominięty." & @LF
    $s &= "ui.msg.nodiskspd=Nie znaleziono diskspd.exe.\n\nSkopiuj diskspd.exe (lub rozpakowany folder DiskSpd) do podfolderu „tools\diskspd” lub podaj ścieżkę w „Ustawienia → Programy”.\n\nKontynuować bez pomiaru udziału?" & @LF
    $s &= "ui.err.nothingleft=Nie pozostał żaden wykonalny pomiar." & @LF
    $s &= "ui.err.nosteps=Nie można rozpocząć pomiaru (brak kroków)." & @LF
    $s &= "ui.status.best=Najlepsza wartość: %1 – %2" & @LF
    $s &= "log.report.saved=Zapisano raport: %1" & @LF
    $s &= "log.report.failed=Nie można zapisać raportu: %1" & @LF
    $s &= "ui.err.nohostcheck=Najpierw wprowadź cel (nazwę hosta, adres IPv4 lub IPv6)." & @LF
    $s &= "ui.check.title=Sprawdzanie %1" & @LF
    $s &= "ui.check.hint=Sprawdzenie trwa zwykle kilka sekund, w przypadku niedostępnych urządzeń lub udziałów do ok. 30 sekund. „Anuluj” działa po zakończeniu bieżącego kroku." & @LF
    $s &= "ui.check.device=Cel: %1" & @LF
    $s &= "ui.check.resolve=Rozpoznawanie nazwy …" & @LF
    $s &= "ui.check.noresolve=Nie można rozpoznać nazwy (DNS/NetBIOS)." & @LF
    $s &= "ui.check.resolved=Rozpoznano jako %1" & @LF
    $s &= "ui.check.ping=Ping do %1 …" & @LF
    $s &= "ui.check.noping=Ping: brak odpowiedzi (urządzenie offline lub ICMP zablokowany)" & @LF
    $s &= "ui.check.adapter=Wykrywanie lokalnej karty sieciowej …" & @LF
    $s &= "ui.check.port=Sprawdzanie portu iperf3 %1 …" & @LF
    $s &= "ui.check.portok=Port iperf3 %1: osiągalny" & @LF
    $s &= "ui.check.portfail=Port iperf3 %1: nieosiągalny (opcjonalnie – iperf3 -s nie uruchomiony lub zapora)" & @LF
    $s &= "ui.check.path=Sprawdzanie ścieżki: %1 …" & @LF
    $s &= "ui.check.pathok=Ścieżka osiągalna: %1" & @LF
    $s &= "ui.check.pathfail=Ścieżka obecnie nieosiągalna: %1\n        (może być wymagane logowanie – następuje ono podczas pomiaru z użytkownikiem/hasłem)" & @LF
    $s &= "ui.check.done=Gotowe." & @LF
    $s &= "log.check.canceled=Anulowano sprawdzanie %1." & @LF
    $s &= "log.check=Sprawdzenie:" & @LF
    $s &= "ui.check.wintitle=Sprawdzenie" & @LF
    $s &= "ui.check.note=Uwaga: serwer iperf3 może zapisać sprawdzenie portu jako przerwane połączenie." & @LF
    $s &= "ui.wait=Proszę czekać …" & @LF
    $s &= "ui.dlg.sharefolder=Wybierz udział lub folder na celu:" & @LF
    $s &= "ui.filter.exe=Programy (*.exe)" & @LF
    $s &= "ui.msg.toolnotfound=Nie znaleziono %1.\n\nPrzeszukano: skonfigurowaną ścieżkę, %2 (preferowane), tools\ (z podfolderami), folder programu i PATH.\n\nPobieranie: %3" & @LF
    $s &= "ui.wait.starting=Uruchamianie %1 …" & @LF
    $s &= "ui.msg.nooutput=(brak danych wyjściowych – w przypadku iperf3 może brakować cygwin1.dll w tym samym folderze)" & @LF
    $s &= "ui.msg.toolfound=Znaleziono %1:" & @LF
    $s &= "log.server.stopped=Serwer iperf3 zatrzymany." & @LF
    $s &= "ui.msg.noiperfshort=Nie znaleziono iperf3.exe (Ustawienia → Programy)." & @LF
    $s &= "ui.msg.serverfail=Nie można uruchomić serwera iperf3." & @LF
    $s &= "ui.server.stop=Zatrzymaj serwer iperf3 (port %1)" & @LF
    $s &= "log.server.started=Uruchomiono serwer iperf3 (PID %1, port %2)." & @LF
    $s &= "ui.msg.serverinfo=Serwer iperf3 działa niewidocznie w tle na porcie %1. Jego komunikaty pojawiają się na stronie „Dziennik”; zatrzymuje się go tym samym przyciskiem.\n\nInne komputery mogą teraz mierzyć połączenie z tym PC (%2, %3).\n\n%4\nZapory innych producentów nie są sprawdzane." & @LF
    $s &= "ui.msg.noresult=Brak wyniku.\nNajpierw wykonaj pomiar lub wyświetl pomiar z historii." & @LF
    $s &= "ui.dlg.savehtml=Zapisz raport HTML" & @LF
    $s &= "ui.filter.html=Pliki HTML (*.html)" & @LF
    $s &= "ui.dlg.savepng=Zapisz wykres" & @LF
    $s &= "ui.filter.png=Obrazy PNG (*.png)" & @LF
    $s &= "log.png.saved=Zapisano wykres: %1" & @LF
    $s &= "log.png.failed=Nie można zapisać wykresu: %1" & @LF
    $s &= "ui.dlg.savecsv=Eksportuj CSV" & @LF
    $s &= "ui.filter.csv=Pliki CSV (*.csv)" & @LF
    $s &= "log.csv.saved=Wyeksportowano CSV: %1" & @LF
    $s &= "log.csv.failed=Nie można zapisać pliku CSV: %1" & @LF
    $s &= "ui.status.copied=Podsumowanie skopiowano do schowka." & @LF
    $s &= "ui.hist.count=Wartości: %1 z pomiarów: %2" & @LF
    $s &= "ui.hist.newest=pokazano najnowsze: %1" & @LF
    $s &= "ui.msg.selectentry=Najpierw zaznacz wpis." & @LF
    $s &= "ui.msg.notinhistory=Nie znaleziono pomiaru w historii." & @LF
    $s &= "ui.status.fromhist=Wyświetlono: pomiar z %1 (z historii)" & @LF
    $s &= "ui.msg.clearhist=Trwale usunąć całą historię?" & @LF
    $s &= "log.hist.cleared=Historia wyczyszczona." & @LF
    $s &= "ui.msg.clearfail=Nie można usunąć historii." & @LF
    $s &= "ui.dlg.savelog=Zapisz dziennik" & @LF
    $s &= "ui.filter.txt=Pliki tekstowe (*.txt)" & @LF
    $s &= "ui.file.log=Dziennik" & @LF
    $s &= "ui.msg.writefail=Nie można zapisać pliku." & @LF
    $s &= "ui.cmd.title=Wiersz poleceń" & @LF
    $s &= "ui.cmd.help=CCNetSpeedCheck.exe [opcje]\n\n/host=<nazwa|IP>      Cel (nazwa hosta, IPv4 lub IPv6)\n/share=<ścieżka>      Udział na celu (np. dane\test) lub ścieżka lokalna\n/user=<użytkownik>    Użytkownik udziału\n/pass=<hasło>         Hasło (uwaga: widoczne na liście procesów)\n/port=<n>             Port iperf3 (domyślnie 5201)\n/profile=<quick|standard|thorough|custom>\n/expected=<Mbit/s>    Oczekiwane łącze (0 = automatycznie)\n/ip=<auto|4|6|both>   Adres (nazwa hosta)\n/lang=<auto|de|en|fr|es|it|pl|nl>  Język interfejsu\n/ping /noping  /iperf /noiperf  /disk /nodisk  /tcp /udp\n/run                  Natychmiast rozpocznij pomiar\n/report=<plik.html>   Zapisz raport HTML po pomiarze\n/csv=<plik.csv>       Dopisz wyniki do pliku CSV\n/exit                 Zakończ po pomiarze (tylko z /run)\n\nKody wyjścia: 0 = OK, 1 = co najmniej jeden pomiar nieudany, 2 = anulowano, 3 = nieprawidłowe dane" & @LF
    $s &= "ui.msg.restart=Nowy język zostanie użyty po ponownym uruchomieniu programu.\n\nUruchomić ponownie teraz?" & @LF
    $s &= "log.hist.saved=Zapisano wyniki w historii: %1" & @LF
    $s &= "log.hist.failed=Nie można zapisać historii: %1" & @LF
    $s &= "log.cfg.failed=Nie można w pełni zapisać ustawień: %1" & @LF
    $s &= "ui.lbl.addr=Adres:" & @LF
    $s &= "ui.items.addr=Automatycznie (wybiera Windows)|Tylko IPv4|Tylko IPv6|IPv4 i IPv6 kolejno" & @LF
    $s &= "ui.tip.addr=Tylko dla nazw hostów: który adres celu jest używany.\nAutomatycznie = tak jak Windows przy kopiowaniu.\nPrzy stałym wyborze pomiar odbywa się przez adres IP (udział wtedy z logowaniem NTLM).\n„IPv4 i IPv6 kolejno” mierzy wszystko dwa razy i pokazuje oba wyniki obok siebie." & @LF
    $s &= "ui.cue.pass=nie zapisywane" & @LF
    $s &= "ui.err.othershare=Ścieżka %1 znajduje się na innym serwerze niż cel %2.\nWprowadź tylko udział (np. dane\test) – zostanie automatycznie odniesiony do celu." & @LF
    $s &= "ui.err.nofamily=Nie znaleziono adresu %2 dla %1.\nWybierz inną opcję w polu „Adres”." & @LF
    $s &= "ui.check.nofamily=Nie znaleziono adresu %1" & @LF
    $s &= "log.family.missing=Brak adresu %2 dla %1." & @LF
    $s &= "log.family.single=%1 ma tylko adres %2 – mierzony jest tylko ten." & @LF
    $s &= "ui.fw.blocked=Zapora systemu Windows jest aktywna (profil: %1) i żadna reguła nie zezwala na połączenia przychodzące do iperf3 na porcie %2. Inne komputery nie mogłyby wtedy połączyć się z tym PC.\n\nUtworzyć teraz reguły zapory dla iperf3 (TCP i UDP, port %2, tylko dla iperf3.exe)?\nWymagane są uprawnienia administratora." & @LF
    $s &= "ui.fw.created=Utworzono reguły zapory dla iperf3 (port %1)." & @LF
    $s &= "ui.fw.failed=Nie można utworzyć reguł zapory (anulowano lub brak uprawnień administratora). Serwer zostanie mimo to uruchomiony." & @LF
    $s &= "fw.profile.1=Domena" & @LF
    $s &= "fw.profile.2=Prywatny" & @LF
    $s &= "fw.profile.4=Publiczny" & @LF
    $s &= "fw.state.0=Zapora Windows: połączenia przychodzące do iperf3 są dozwolone." & @LF
    $s &= "fw.state.1=Zapora Windows: wyłączona dla aktywnego profilu sieci." & @LF
    $s &= "fw.state.2=Zapora Windows: połączenia przychodzące do iperf3 są blokowane – inne komputery prawdopodobnie nie połączą się z serwerem." & @LF
    $s &= "fw.state.3=Zapora Windows: nie można ustalić stanu." & @LF
    Return $s
EndFunc   ;==>_LangData_pl

