# CCNetSpeedCheck

🌐 [Deutsch](README.de.md) · [English](README.md) · [Français](README.fr.md) · [Español](README.es.md) · [Italiano](README.it.md) · [Polski](README.pl.md) · [Nederlands](README.nl.md)

**Hoe snel is de verbinding met een apparaat echt?**
CCNetSpeedCheck meet de netwerkdoorvoer met **iperf3** en de lees-/schrijfsnelheid op shares of stations met **Microsoft DiskSpd**. Daarnaast controleert het de latentie via ping. Alle resultaten worden grafisch vergeleken met de gangbare netwerksnelheden **10 Mbit/s, 100 Mbit/s, 1 Gbit/s, (2,5/5/7,5 Gbit/s), 10 Gbit/s en 40 Gbit/s** en beoordeeld.

![Gebruikersinterface](docs/images/gui_nl.png)

## Functies

- **Netwerkdoorvoer (iperf3, optioneel):** upload en download apart, TCP of UDP (met jitter en pakketverlies), meerdere parallelle streams. De aanloopfase wordt overgeslagen; de werkelijk ontvangen snelheid wordt geëvalueerd. De meting heeft een iperf3-server op het apparaat nodig en staat daarom standaard uit. Is er geen server bereikbaar, dan verschijnt alleen een opmerking, geen fout.
- **Eén doel voor alles:** hostnaam, IPv4- of IPv6-adres; ping, iperf3 en de sharetest hebben er allemaal betrekking op. Bij hostnamen naar keuze automatisch, alleen IPv4, alleen IPv6 of beide na elkaar voor een directe vergelijking.
- **Share-/stationstest (DiskSpd):** sequentieel schrijven/lezen (grote bestanden) en willekeurig schrijven/lezen (4K-IOPS). De test draait zonder Windows-cache en met willekeurige gegevens tegen compressie/deduplicatie. UNC-paden kunnen tijdelijk als station worden verbonden, indien nodig met gebruiker en wachtwoord. Het testbestand wordt daarna automatisch verwijderd.
- **Ping:** gemiddelde/min/max en pakketverlies.
- **Grafische evaluatie:**
  - snelheidsmeter met logaritmische schaal (1 Mbit/s tot 10 Gbit/s, indien nodig of via instelling tot 100 Gbit/s)
  - staafdiagram van alle resultaten met referentielijnen voor de gangbare snelheden
  - markering voor de verwachte verbinding
- **Beoordeling:** ten opzichte van de *verwachting*. Standaard 1 Gbit/s; anders een vaste waarde van 10 Mbit/s tot 40 Gbit/s of automatisch via de netwerkadapter waarmee het doel wordt bereikt. Nettowaarden gelden: 1 Gbit/s ≈ 950 Mbit/s TCP-nuttige gegevens. De verwachting kan op elk moment worden gewijzigd – ook tijdens of na de meting – en de beoordeling wordt direct bijgewerkt.
- **Automatische opmerkingen:** bijv. sterke asymmetrie upload/download, veel TCP-retransmissies, pakketverlies, share veel langzamer dan het netwerk, adapter langzamer dan verwacht, bottleneck bij een lagere standaardsnelheid.
- **Profielen:** Snel, Standaard, Grondig of Aangepast. De geschatte duur wordt vooraf getoond.
- **Export:** HTML-rapport (één bestand met ingesloten grafiek), PNG-grafiek, CSV en tekstsamenvatting voor tickets/e-mails.
- **Geschiedenis:** elke meting wordt in een CSV-bestand opgeslagen en kan op elk moment opnieuw worden getoond.
- **iperf3-servermodus:** met één klik wordt deze pc het tegenstation voor andere computers. De server draait onzichtbaar op de achtergrond, zijn meldingen verschijnen in het logboek. Eerst wordt de Windows Firewall gecontroleerd; blokkeert die, dan biedt CCNetSpeedCheck aan passende regels aan te maken.
- **Opdrachtregel:** automatiseerbaar, bijv. voor opleverings- of voor/na-metingen met rapport en afsluitcode.
- **Meertalig:** Duits, Engels, Frans, Spaans, Italiaans, Pools en Nederlands ingebouwd. De taal volgt automatisch Windows en kan worden ingesteld via *Instellingen → Taal* of met `/lang=`. Meer talen via `lang\<code>.lng`.
- Werkt **portable** (INI naast het programma) of met de gegevens onder `%APPDATA%`.

## Snelstart

Download `CCNetSpeedCheck_<versie>.zip` van de [releasepagina](https://github.com/citrocom/CCNetSpeedCheck/releases) en pak het uit op een willekeurige plek, bijv. in `C:\Tools\CCNetSpeedCheck\` of op een USB-stick. iperf3 en DiskSpd zijn om licentieredenen **niet inbegrepen** – ze zijn gratis en hoeven maar één keer te worden gekopieerd (stap 1).

1. **Tools plaatsen**: de mappen zijn al voorbereid (details in [tools/README.md](tools/README.md)).
   - `tools\iperf3\`: inhoud van `iperf-<versie>-win64.zip` (`iperf3.exe` + `cygwin1.dll`) van <https://github.com/ar51an/iperf3-win-builds/releases>. De variant **zonder** „auth” volstaat.
   - `tools\diskspd\`: `diskspd.exe` uit `DiskSpd.zip` (map `amd64`) van <https://github.com/microsoft/diskspd/releases>
2. **Meten:** start CCNetSpeedCheck, voer het doel in (hostnaam, IPv4- of IPv6-adres) en de share daarop (bijv. `data\test`) en klik op *Meting starten*. Standaard worden ping en de sharetest uitgevoerd.
3. **Optioneel – zuivere netwerkdoorvoer:** start `iperf3 -s` op het apparaat (NAS, Linux-server of tweede pc; op een pc volstaat de knop *Deze pc als iperf3-server starten*) en vink in CCNetSpeedCheck *Netwerkdoorvoer (iperf3, optioneel)* aan.

De uitgebreide [handleiding](docs/Manual.nl.md) beschrijft alle instellingen, de opdrachtregel en het oplossen van problemen. Achtergronden bij meting en beoordeling staan in de [Meetmethodiek](docs/Methodology.nl.md).

## Opdrachtregel (voorbeeld)

```bat
CCNetSpeedCheck.exe /host=nas01 /share=data\test /profile=quick /run /report=C:\Rapporten\nas01.html /exit
```

Afsluitcodes: `0` = OK (ook als geen iperf3-server bereikbaar was), `1` = minstens één meting mislukt, `2` = geannuleerd, `3` = ongeldige invoer.

## Projectstructuur en compileren

Zie de [Engelse versie](README.md#project-structure) en hoofdstuk 11 van de [handleiding](docs/Manual.nl.md#11-compileren-en-testen).

## Vereisten

- Windows 10/11 of Windows Server 2016 of nieuwer
- Voor het meten: iperf3 (3.8 of nieuwer aanbevolen) en DiskSpd (2.0.21 of nieuwer)
- Voor het compileren: AutoIt 3.3.16 of nieuwer met SciTE4AutoIt3 (AutoIt3Wrapper)

## Licentie

Copyright © 2026 Markus Debus, CITRO Computer

Dit programma is vrije software onder de **GNU General Public License v3.0 of later** (`GPL-3.0-or-later`). Volgens §7(b) geldt een aanvullende voorwaarde: het project en de auteur moeten worden vermeld. Details in [LICENSE](LICENSE) en [NOTICE](NOTICE).

iperf3 (BSD-3-Clause, ESnet/LBNL), de Cygwin-DLL (LGPL-3.0-or-later) en DiskSpd (Microsoft; broncode MIT, binaire bestanden onder de Microsoft-licentievoorwaarden) zijn zelfstandige programma's. Ze maken geen deel uit van deze repository en worden alleen als afzonderlijke processen uitgevoerd. Ze zitten niet in het releasepakket en worden door de gebruiker van de officiële bronnen gedownload.
