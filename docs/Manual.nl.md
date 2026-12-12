# CCNetSpeedCheck – Handleiding

Versie 1.1.0 · © 2026 Markus Debus, CITRO Computer

🌐 [Deutsch](Handbuch.md) · [English](Manual.md) · [Français](Manual.fr.md) · [Español](Manual.es.md) · [Italiano](Manual.it.md) · [Polski](Manual.pl.md) · [Nederlands](Manual.nl.md)

## Inhoud

1. [Overzicht](#1-overzicht)
2. [Installatie](#2-installatie)
3. [Tegenstation inrichten (iperf3-server)](#3-tegenstation-inrichten-iperf3-server)
4. [Bediening](#4-bediening)
5. [Instellingen in detail](#5-instellingen-in-detail)
6. [Resultaten begrijpen](#6-resultaten-begrijpen)
7. [Export, geschiedenis en logboek](#7-export-geschiedenis-en-logboek)
8. [Opdrachtregel en automatisering](#8-opdrachtregel-en-automatisering)
9. [Bestanden en locaties](#9-bestanden-en-locaties)
10. [Problemen oplossen](#10-problemen-oplossen)
11. [Compileren en testen](#11-compileren-en-testen)

---

## 1. Overzicht

CCNetSpeedCheck beantwoordt twee typische vragen uit de dagelijkse IT-praktijk:

- **„Hoe snel is het netwerk tussen deze pc en het apparaat?”**
  Dit wordt gemeten met iperf3 en is onafhankelijk van schijven.
- **„Hoe snel kan ik naar de share schrijven en ervan lezen?”**
  Hier meet DiskSpd het geheel van netwerk, SMB-protocol en opslag van de server.

Daarnaast wordt de latentie met ping gemeten. De resultaten worden vergeleken met de gangbare Ethernet-snelheden en beoordeeld ten opzichte van de verwachte verbinding.

> **Tip:** pas beide metingen samen laten zien waar de bottleneck zit. Is het netwerk snel maar de share traag, dan ligt het probleem bij de server, de SMB-configuratie of de virusscanner. Zijn beide traag, dan is het het netwerk.

## 2. Installatie

CCNetSpeedCheck hoeft niet te worden geïnstalleerd:

1. Pak het pakket uit en kopieer de map naar een willekeurige plek, bijv. `C:\Tools\CCNetSpeedCheck\` of een USB-stick. iperf3 en DiskSpd zijn om licentieredenen niet inbegrepen.
2. Download de tools één keer en plaats ze in de voorbereide submappen:

   | Tool | Map | Bron | Benodigde bestanden |
   |---|---|---|---|
   | iperf3 | `tools\iperf3\` | <https://github.com/ar51an/iperf3-win-builds/releases> | de volledige inhoud van `iperf-<versie>-win64.zip`: `iperf3.exe`, `cygwin1.dll` |
   | DiskSpd | `tools\diskspd\` | <https://github.com/microsoft/diskspd/releases> | `diskspd.exe` uit de map `amd64` (of `x86`/`ARM64`) of het volledige uitgepakte archief |

   **Welke iperf3-build?** Voor CCNetSpeedCheck volstaat altijd de variant **zonder „auth”** (`…-win64.zip`).
   - De *auth*-varianten bevatten OpenSSL voor de optionele iperf3-gebruikersauthenticatie. CCNetSpeedCheck gebruikt die niet.
   - Bij *static-auth* is OpenSSL in de EXE ingebouwd; bij *dynamic-auth* komt het als extra DLL's die ook moeten worden gekopieerd.
   - De variant *win7* is alleen bedoeld voor Windows 7 / Server 2008 R2.
   - De builds op iperf.fr zijn verouderd (3.1.3 uit 2016) en kennen bijv. `--connect-timeout` niet.

   Meer in [tools/README.md](../tools/README.md).

   **Zoekvolgorde:**
   1. pad uit *Instellingen → Programma's*
   2. **`tools\iperf3\iperf3.exe`** of **`tools\diskspd\diskspd.exe`**
   3. `tools\diskspd\amd64\diskspd.exe` (de passende architectuur wordt gekozen)
   4. nog ondersteund: `tools\`, `tools\amd64\`, programmamap, `..\tools\`, werkmap
   5. alle mappen in `PATH`
3. Optioneel **portable**: plaats een (eventueel leeg) bestand `CCNetSpeedCheck.ini` naast het programma. Instellingen, geschiedenis en logboek worden dan in de programmamap opgeslagen in plaats van onder `%APPDATA%`.

Met *Instellingen → Programma's → Versie controleren* kunt u testen of elke tool wordt gevonden en start.

## 3. Tegenstation inrichten (iperf3-server)

De iperf3-meting is **optioneel** en staat standaard uit. Ze heeft een iperf3-server op het doelapparaat nodig, die standaard luistert op TCP/UDP-poort 5201. Voor eenvoudige sharetests is die niet nodig: de DiskSpd-test meet de doorvoer over het hele pad. iperf3 is zinvol om netwerk en opslag apart te beoordelen.

Is iperf3 aangevinkt maar geen server bereikbaar, dan is dat **geen fout**. De regels *Upload/Download* worden grijs als „niet gemeten” getoond, de reden staat onder *Opmerkingen*, en ping en sharetests lopen normaal. De afsluitcode wordt niet beïnvloed.

| Apparaat | Werkwijze |
|---|---|
| **Windows-pc/-server** | Start daar ook CCNetSpeedCheck → knop *Deze pc als iperf3-server starten* rechtsboven in de koptekst. Opnieuw klikken stopt de server. Of voer `iperf3.exe -s` uit op de opdrachtregel. |
| **Linux** | `apt install iperf3` of `dnf install iperf3`, daarna `iperf3 -s`. Voor permanent gebruik: `systemctl enable --now iperf3`, als de distributie een unit meelevert. |
| **Synology / QNAP** | Via SSH, als iperf3 beschikbaar is (Synology-communitypakket, Entware), of als Docker-container, bijv. `networkstatic/iperf3 -s`. |
| **Router / firewall** | Veel systemen (OPNsense, pfSense, MikroTik met containers) bieden iperf3 als pakket aan. |

**Firewall:** inkomende verbindingen op poort 5201 moeten zijn toegestaan. Wordt de server via de knop gestart, dan controleert CCNetSpeedCheck de Windows Firewall. Blokkeert die, dan biedt het programma aan passende regels aan te maken (TCP en UDP op de iperf3-poort, alleen voor `iperf3.exe`; Windows vraagt via UAC om beheerdersrechten). De server draait onzichtbaar op de achtergrond; zijn meldingen (verbindingen, resultaten, fouten) verschijnen op de pagina *Logboek*. Firewalls van andere fabrikanten worden niet gecontroleerd. Handmatig, als beheerder:

```bat
netsh advfirewall firewall add rule name="iperf3 TCP" dir=in action=allow protocol=TCP localport=5201
netsh advfirewall firewall add rule name="iperf3 UDP" dir=in action=allow protocol=UDP localport=5201
```

> Een iperf3-server bedient telkens maar **één** test. Loopt er al een andere meting, dan meldt hij „server is busy”.

## 4. Bediening

### 4.1 Pagina „Meting”

**Doel**

| Veld | Betekenis |
|---|---|
| *Doel* | Hostnaam, IPv4- of IPv6-adres van het apparaat (bijv. `wnas`, `192.168.118.118`, `2001:db8::5`, ook `[fe80::1%12]`). **Ping, iperf3 en de sharetest hebben allemaal betrekking op dit doel.** Recent gebruikte doelen staan in de lijst. |
| *Adres* | Alleen te kiezen bij hostnamen (bij een IP-adres ligt de familie vast): **Automatisch** – Windows kiest het adres zoals bij normaal kopiëren (standaard); **Alleen IPv4** of **Alleen IPv6** – de meting gebruikt dat IP-adres; **IPv4 en IPv6 na elkaar** – alle metingen lopen één keer per adresfamilie, de resultaten verschijnen naast elkaar (gemarkeerd „v4”/„v6”). Heeft het doel maar één adresfamilie, dan wordt alleen die gemeten. |
| *Controleren* | Snelle controle zonder meting: naamomzetting, ping, lokale adapter met verbindingssnelheid, bereikbaarheid van de iperf3-poort en van het pad. Een wachtvenster toont de huidige stap. Bij onbereikbare doelen kan de controle tot ongeveer 30 seconden duren. *Annuleren* werkt na de huidige stap. |
| *Netwerkdoorvoer (iperf3, optioneel)* / *Poort* | Schakelt de iperf3-meting in. De poort moet overeenkomen met de server. |
| *Share op het doel meten (DiskSpd)* | Schakelt de DiskSpd-meting in. Geef alleen de **share** met een optionele submap op, bijv. `data\speedtest`; gemeten wordt `\\<doel>\data\speedtest` (bij IPv6 in de notatie `…ipv6-literal.net`). Een geplakt pad `\\<doel>\…` wordt automatisch opgesplitst; verwijst het naar een andere server, dan verschijnt een melding. Een lokaal pad zoals `D:\Test` meet in plaats daarvan een station van deze pc. In de doelmap is schrijfrecht nodig. |
| *Gebruiker / Wachtwoord* | Optioneel voor shares met een eigen aanmelding (bijv. `NAS\admin`). Leeg = huidige Windows-aanmelding. Het wachtwoord wordt **niet** opgeslagen. |

**Omvang**

- *Ping / latentie*: Ja of Nee
- *Profiel*:

  | Profiel | iperf3 per richting | DiskSpd per test | Testbestand | Pings |
  |---|---|---|---|---|
  | Snel | 5 s (+1 s overgeslagen) | 10 s (+2 s opwarmen) | 1 GB | 5 |
  | Standaard | 10 s (+2 s) | 20 s (+5 s) | 4 GB | 10 |
  | Grondig | 30 s (+3 s) | 60 s (+10 s) | 16 GB | 30 |
  | Aangepast | waarden uit *Instellingen* | | | |

  Alle overige parameters (streams, blokgroottes, tests …) komen altijd uit de instellingen.

Onder het profiel worden de omvang en de **geschatte duur** getoond.

**Uitvoering**

*Meting starten* voert alle gekozen stappen na elkaar uit. De knop wordt direct uitgeschakeld. Voortgangsbalk, huidige stap en verstreken en resterende tijd worden getoond. De grafiek wordt na elke stap bijgewerkt. *Annuleren* stopt de lopende test direct. Het testbestand wordt toch verwijderd en een tijdelijk verbonden station weer losgekoppeld.

Volgorde van de stappen (bij *IPv4 en IPv6 na elkaar* per adresfamilie):
1. Doel omzetten, lokale adapter bepalen
2. Ping
3. iperf3-upload, daarna iperf3-download
4. Share voorbereiden:
   - zo nodig station verbinden
   - map, vrije ruimte en schrijfrecht controleren
5. DiskSpd: sequentieel schrijven (maakt het testbestand aan), sequentieel lezen, willekeurig schrijven, willekeurig lezen
6. Testbestand verwijderen, station loskoppelen

Mislukt de iperf3-verbinding, dan wordt de tweede richting overgeslagen. Kan het testbestand niet worden aangemaakt, dan vervallen ook de overige DiskSpd-tests. Zo gaat er geen tijd verloren.

### 4.2 De grafiek

- **Verwachting (rechtsboven in de koptekst van de grafiek):** referentie voor de beoordeling, standaard **1 Gbit/s**. U kunt 10 Mbit/s tot 40 Gbit/s of *Automatisch* kiezen. *Automatisch* gebruikt de verbindingssnelheid van de lokale adapter waarmee het doel wordt bereikt. Kan die niet worden bepaald, dan wordt ze geschat. Ze kan op elk moment worden gewijzigd – voor, tijdens of na een meting, ook voor een meting uit de geschiedenis. Beoordeling, grafiek, opmerkingen en exports worden direct opnieuw berekend.
- **Koptekst:** doel, IP-adres, tijd, lokale adapter, verwachte verbinding (met bron) en share.
- **Snelheidsmeter:** beste doorvoer van de meting. Netwerkwaarden hebben voorrang, anders geldt de beste sequentiële sharewaarde. De schaal is logaritmisch (1 M … 10 G). De blauwe driehoek markeert de verwachte verbinding. Zonder waarde staat de naald grijs aan het begin van de schaal.
- **Beoordeling:**
  - niveau en aandeel van de verwachting
  - bereikt niveau (bijv. „Gigabit Ethernet bereikt – 40 % van 2,5 Gbit/s”)
  - upload/download, ping
  - automatische opmerkingen
- **Vergelijkingsbalken:** alle doorvoerwaarden op een logaritmische schaal. Stippellijnen markeren 10 Mbit/s, 100 Mbit/s, 1 Gbit/s, optioneel 2,5/5/7,5 Gbit/s, 10 Gbit/s en – zodra de schaal 100 Gbit/s bereikt – 40 Gbit/s. Staan labels te dicht bij elkaar, dan gaat er één naar de tweede regel of vervalt; de lijn blijft. De blauwe lijn staat voor de verwachte verbinding. Rechts staan Mbit/s, MB/s en procent; bij willekeurige toegang IOPS en latentie.

De balkkleur toont de beoordeling (zie [hoofdstuk 6](#6-resultaten-begrijpen)). Willekeurige toegang is neutraal blauw. DiskSpd-resultaten heten „Share: …” (of „Station: …” bij een lokaal pad).

## 5. Instellingen in detail

Alle wijzigingen gelden direct voor de volgende meting. Ze worden bij het afsluiten automatisch opgeslagen. *Instellingen opslaan* schrijft ze direct weg, *Wijzigingen negeren* laadt de opgeslagen toestand opnieuw, *Standaardwaarden* zet alles terug behalve doelen, programmapaden en taal.

### 5.1 iperf3

| Instelling | Standaard | Toelichting |
|---|---|---|
| Duur per richting | 10 s | `-t`; alleen actief in het profiel *Aangepast* |
| Aanloop overslaan | 2 s | `-O`; anders vertekent de TCP-„slow start” korte metingen |
| Parallelle streams | 4 | `-P`; vanaf 1 Gbit/s vult één stream de verbinding vaak niet (CPU, venstergrootte). Met 1 stream krijgt u de indruk van „één bestand kopiëren”. |
| Richtingen | Upload + download | Upload = deze pc verzendt; download = apparaat verzendt (`-R`) |
| Protocol | TCP | UDP verzendt met vaste snelheid en levert jitter en pakketverlies |
| UDP Mbit/s | 1000 | **totale** doelsnelheid; verdeeld over de streams (`-b` per stream) |
| TCP-venstergrootte | leeg | `-w`, bijv. `1M` bij hoge latenties (WAN/VPN) |
| Verbindingstime-out | 3000 ms | `--connect-timeout` (iperf3 3.8 of nieuwer); 0 voor oudere versies |
| Extra parameters | – | ongewijzigd toegevoegd, bijv. `-Z` (zero copy), `-l 64K` |

De IP-versie volgt uit de keuze *Adres* op de pagina *Meting*.

### 5.2 DiskSpd

| Instelling | Standaard | Toelichting |
|---|---|---|
| Grootte testbestand | 4096 MB | profiel *Aangepast*. Moet duidelijk **groter zijn dan het RAM van de server**. Anders meet de leestest de RAM-cache van de server. |
| Duur per test | 20 s | `-d` |
| Opwarmen | 5 s | `-W`, telt niet mee |
| Cache | Geen cache + write-through (`-Sh`) | `-Sh`: realistisch, elke schrijfactie moet door de server worden bevestigd. `-Su`: alleen de lokale Windows-cache is uit. *Met cache*: levert vaak onrealistisch hoge waarden. |
| Sequentieel: blok / wachtrij / threads | 1024 KB / 8 / 1 | typisch kopiëren van grote bestanden (`-s`; bij meer dan één thread `-si`, zodat de threads één sequentiële stroom delen) |
| Willekeurig: blok / wachtrij / threads | 4 KB / 32 / 4 | veel kleine toegangen, bijv. database of Outlook-PST (`-r`) |
| Tests | Seq. schrijven, seq. lezen, willekeurig lezen | Willekeurig schrijven is optioneel, omdat het de opslag zwaar belast |
| Willekeurige gegevens schrijven | aan | `-Z`; voorkomt opgeblazen waarden bij compressie/deduplicatie |
| Testbestand verwijderen | aan | Uitzetten als meerdere metingen na elkaar lopen. Het bestand wordt dan de volgende keer opnieuw aangemaakt. |
| UNC-pad als station verbinden | uit | Uit (standaard): DiskSpd meet direct via het UNC-pad; met gebruiker/wachtwoord wordt een verbinding zonder stationsletter gemaakt en daarna verwijderd. Aan: `\\server\share` wordt tijdelijk met een vrije letter verbonden en daarna losgekoppeld – normaal niet nodig. |
| Extra parameters | – | bijv. `-D500` (statistiek elke 500 ms), `-g100M` (begrenzing) |

> **Veiligheidsopmerking:** het testbestand heet `CCNSC_<computernaam>_test.dat`. Alleen dit ene bestand wordt verwijderd; andere bestanden in de doelmap worden niet gewijzigd. Toch zou de doelmap voor tests bedoeld moeten zijn (bijv. `\\server\data\_speedtest`).

### 5.3 Ping en algemeen

| Instelling | Standaard | Toelichting |
|---|---|---|
| Aantal pings | 10 | profiel *Aangepast* |
| Ping-time-out | 1000 ms | |
| Resultaten automatisch in de geschiedenis opslaan | aan | |
| HTML-rapport na het opslaan openen | aan | |
| Referentielijnen 2,5/5/7,5 Gbit/s | aan | multi-gig-niveaus in de grafiek, de niveautekst en de vergelijkingstabel |
| Grafiekschaal tot | Automatisch | *Automatisch*: tot 10 Gbit/s, tot 100 Gbit/s bij hogere waarden of verwachting. *10 Gbit/s*: vaste schaal. *100 Gbit/s*: 40-Gbit/s-lijn altijd zichtbaar, lagere bereiken iets samengedrukt. |
| CSV met decimale komma | aan | voor Nederlandse/Duitse Excel; uit = decimale punt |
| Taal | Automatisch | onderaan de pagina *Instellingen*, zie 5.5 |

### 5.4 Beoordeling

| Instelling | Standaard |
|---|---|
| „Zeer goed” vanaf | 85 % van de netto verwachting |
| „Goed” vanaf | 60 % |
| „Matig” vanaf | 35 %, daaronder „Zwak” |
| Netto TCP-efficiëntie | 95 % van nominaal |

### 5.5 Taal

CCNetSpeedCheck is meertalig. Ingebouwd zijn **Duits, Engels, Frans, Spaans, Italiaans, Pools** en **Nederlands**.

- **Automatisch (standaard):** de weergavetaal van Windows wordt gebruikt. Voor talen zonder vertaling verschijnt de Engelse interface.
- **Vast instellen:** *Instellingen → Taal / Language*. De wijziging wordt opgeslagen en werkt na een herstart; CCNetSpeedCheck biedt de herstart direct aan.
- **Opdrachtregel:** `/lang=de|en|fr|es|it|pl|nl|auto` (wordt ook opgeslagen).
- **INI:** `[General] Language=auto|de|en|fr|es|it|pl|nl`

De taal bepaalt ook de getal- en datumnotatie in interface, rapport en tekstsamenvatting (bijv. Nederlands `1.234,5` / `06-12-2026`, Engels `1,234.5` / `2026-12-06`). Het decimaalteken van de CSV wordt nog steeds via *CSV met decimale komma* geregeld. *Handleiding openen* toont de handleiding in de taal van de interface; ontbreekt het bestand naast het programma, dan wordt de versie op GitHub geopend.

**Een andere taal toevoegen:** kopieer `lang\templates\en.lng` als `lang\<code>.lng` (bijv. `lang\pt.lng`) naast het programma en pas het aan:

```
@Code=pt
@Name=Português
@LangIds=16            primaire Windows-taal-ID (hex), meerdere gescheiden door komma's
@Decimal=,
@Thousands=.           (spaties zijn toegestaan)
@DateFormat=dd/MM/yyyy
ui.tab.measure=Medição
…
```

`%1`, `%2` … zijn plaatsaanduidingen, `\n` is een regeleinde. Ontbrekende vermeldingen worden in het Engels getoond. Een `.lng`-bestand van een ingebouwde taal in `lang\` vervangt afzonderlijke ingebouwde teksten. Sla het bestand op als UTF-8. Vertalingen zijn welkom in het project.

Reeds opgeslagen geschiedenisvermeldingen behouden de labels van de taal waarin ze zijn gemeten.

## 6. Resultaten begrijpen

### 6.1 Netto in plaats van bruto

Een gigabitverbinding draagt nooit 1000 Mbit/s **nuttige gegevens** over. Ethernet-frames, preamble, interframe gaps en IP- en TCP-headers kosten bij MTU 1500 ongeveer 5 %. Onder Windows (zonder TCP-tijdstempels) is daarom maximaal ongeveer **950 Mbit/s ≈ 119 MB/s** mogelijk. CCNetSpeedCheck beoordeelt ten opzichte van deze nettowaarde (netto TCP-efficiëntie 95 %). Haalt een meting 950 Mbit/s, dan toont ze „100 % – Zeer goed”. Waarden tot 105 % gelden als meettolerantie en worden als 100 % getoond; pas daarboven verschijnt het werkelijke aandeel, met de opmerking dat de verwachting waarschijnlijk te laag is.

| Nominaal | netto TCP ≈ | ≈ MB/s |
|---|---|---|
| 10 Mbit/s | 9,5 Mbit/s | 1,2 |
| 100 Mbit/s | 95 Mbit/s | 11,9 |
| 1 Gbit/s | 950 Mbit/s | 119 |
| 2,5 Gbit/s | 2,38 Gbit/s | 297 |
| 5 Gbit/s | 4,75 Gbit/s | 594 |
| 7,5 Gbit/s | 7,13 Gbit/s | 891 |
| 10 Gbit/s | 9,5 Gbit/s | 1.188 |
| 40 Gbit/s | 38 Gbit/s | 4.750 |

### 6.2 Beoordelingsniveaus

| Kleur | Niveau | Betekenis |
|---|---|---|
| 🟢 groen | Zeer goed (≥ 85 %) | De verbinding wordt praktisch volledig benut. |
| 🟢 lichtgroen | Goed (≥ 60 %) | in orde, lichte reserves |
| 🟡 geel | Matig (≥ 35 %) | duidelijk onder de mogelijkheden |
| 🔴 rood | Zwak (< 35 %) | duidelijk probleem |
| 🔵 blauw | niet beoordeeld | willekeurige toegang (IOPS) – hangt af van de opslag, niet van de verbinding |

Ping wordt apart beoordeeld:

| Gem. ping | Niveau |
|---|---|
| ≤ 1 ms zonder verlies | zeer goed (LAN) |
| ≤ 5 ms | goed |
| ≤ 30 ms | matig (WAN/VPN) |
| daarboven of ≥ 5 % verlies | zwak |

### 6.3 Typische patronen

| Waarneming | Mogelijke oorzaak |
|---|---|
| ≈ 950 Mbit/s bij een 10-Gbit/s-adapter („Zwak”, opmerking „komt vrijwel exact overeen met 1 Gbit/s”) | Een deel van het pad werkt maar met 1 Gbit/s: switchpoort/uplink, het tegenstation (NAS) of diens netwerkkaart. Is dat zo bedoeld, kies dan 1 Gbit/s als *Verwachting*; de beoordeling gebeurt dan ten opzichte van dit pad. |
| ≈ 95 Mbit/s in plaats van 950 Mbit/s | Poort of kabel heeft maar 100 Mbit/s onderhandeld (gebroken aders, oude switch, energiebesparing) |
| Upload ≠ download (> 30 %) | Duplex-mismatch, driver/offloading, wifi, CPU-belasting aan één kant |
| Veel retransmissies | Pakketverlies: kabel, switchbuffers, MTU-problemen, overbelast pad |
| Netwerk snel, share traag | Opslag (HDD/RAID), SMB-ondertekening/-versleuteling, virusscanner, drukke server |
| Lezen sneller dan mogelijk (bijv. 3 Gbit/s via 1 Gbit/s) | Testbestand kleiner dan de servercache – testbestand vergroten |
| Schrijven veel trager dan lezen | Write-through (`-Sh`) op opslag zonder schrijfcache, pariteits-RAID, SMR-schijven |
| Waarden schommelen sterk | Wifi, parallelle belasting, energiebesparing – meerdere keren meten, profiel *Grondig* |

Meer achtergrond: [Meetmethodiek](Methodology.nl.md).

## 7. Export, geschiedenis en logboek

- **HTML-rapport:** één bestand met kerngegevens, grafiek (ingesloten), resultaattabel, opmerkingen, vergelijkingstabel en meetparameters (alleen van de daadwerkelijk gebruikte tools) inclusief opdrachtregels. Geschikt voor archiveren, afdrukken en versturen.
- **Grafiek als PNG:** de grafiek in 980 × 700 pixels
- **Tekst kopiëren:** compacte samenvatting voor tickets/e-mails
- **CSV exporteren:** alle waarden van de huidige meting
- **Geschiedenis:** elke afgeronde meting wordt toegevoegd aan `CCNetSpeedCheck_Verlauf.csv`.
  - *Meting tonen* (of dubbelklikken) laadt een eerdere meting terug in de grafiek. Die kan daarna opnieuw worden geëxporteerd.
  - *CSV openen* opent het bestand, bijv. in Excel voor voor/na-vergelijkingen.
- **Logboek:** elke stap met tijd, de exacte opdrachtregels en optioneel de volledige ruwe uitvoer van iperf3/DiskSpd. Het kan daarnaast naar `CCNetSpeedCheck.log` worden geschreven. **Ctrl+A** selecteert het hele logboek, bijv. om het in een ticket te kopiëren. Hier verschijnen ook de meldingen van een draaiende iperf3-server.

## 8. Opdrachtregel en automatisering

```
CCNetSpeedCheck.exe [opties]

/host=<naam|IP>       Doel: hostnaam, IPv4- of IPv6-adres
/share=<pad>          Share op het doel (bijv. data\test) of lokaal pad (schakelt DiskSpd in)
/ip=<auto|4|6|both>   Adres bij hostnamen (both = IPv4 en IPv6 na elkaar)
/user=<gebruiker>     Gebruiker voor de share
/pass=<wachtwoord>    Wachtwoord (let op: zichtbaar in de proceslijst)
/port=<n>             iperf3-poort
/profile=<quick|standard|thorough|custom>
/expected=<Mbit/s>    Verwachte verbinding (0 = automatisch)
/lang=<auto|de|en|fr|es|it|pl|nl>   Taal van de interface (wordt opgeslagen)
/ping /noping  /iperf /noiperf  /disk /nodisk  /tcp /udp
/run                  Meting direct starten
/report=<bestand.html> HTML-rapport na de meting opslaan
/csv=<bestand.csv>    Resultaten aan CSV-bestand toevoegen (wordt zo nodig aangemaakt)
/exit                 Na de meting afsluiten (alleen samen met /run)
/?                    Help tonen
```

**Afsluitcodes:**

| Code | Betekenis |
|---|---|
| 0 | alles in orde |
| 1 | minstens één meting mislukt (een onbereikbare iperf3-server telt niet) |
| 2 | geannuleerd |
| 3 | ongeldige invoer |

Waarden uit de opdrachtregel worden als „recent gebruikt” opgeslagen, net als invoer in de interface.

Voorbeeld van een opleveringsmeting van meerdere locaties via een batchbestand:

```bat
@echo off
setlocal enabledelayedexpansion
for %%H in (nas-hoofdkantoor nas-filiaal1 nas-filiaal2) do (
  start /wait "" CCNetSpeedCheck.exe /host=%%H /share=speedtest /profile=standard /run ^
        /report=C:\Oplevering\%%H.html /csv=C:\Oplevering\alle.csv /exit
  echo %%H: afsluitcode !errorlevel!
)
```

## 9. Bestanden en locaties

| Bestand | Locatie (standaard) | Locatie (portable) |
|---|---|---|
| Instellingen `CCNetSpeedCheck.ini` | `%APPDATA%\CITRO Computer\CCNetSpeedCheck\` | programmamap |
| Geschiedenis `CCNetSpeedCheck_Verlauf.csv` | zoals hierboven | programmamap |
| Logboek `CCNetSpeedCheck.log` (optioneel) | zoals hierboven | programmamap |
| Testbestand `CCNSC_<pc>_test.dat` | in de gekozen doelmap (alleen tijdens de meting) | |
| Extra talen `lang\<code>.lng` | programmamap | programmamap |

`CCNetSpeedCheck.ini.example` toont alle sleutels met standaardwaarden.

## 10. Problemen oplossen

| Melding / symptoom | Oplossing |
|---|---|
| *iperf3.exe niet gevonden* | Kopieer de bestanden naar `tools\iperf3\` (of `diskspd.exe` naar `tools\diskspd\`) of geef het pad op in de instellingen; test met *Versie controleren*. |
| *Versie controleren* toont geen uitvoer | Er ontbreekt een DLL naast `iperf3.exe`: `cygwin1.dll`, bij *dynamic-auth* ook de OpenSSL-DLL's. Kopieer de volledige archiefinhoud. |
| Opmerking *Geen iperf3-server … bereikbaar* | Geen fout: op het apparaat draait geen `iperf3 -s` (of een andere poort, of een firewall blokkeert). Start daar iperf3 of vink *Netwerkdoorvoer (iperf3, optioneel)* uit. Details staan in het logboek. |
| iperf3-server draait, toch geen verbinding | Firewall op het apparaat of daartussen; poort 5201 TCP (bij UDP ook UDP) toestaan. Op een Windows-pc met de serverknop biedt CCNetSpeedCheck aan de regels aan te maken. |
| *server is busy* | Op de server loopt al een test – even wachten. |
| *unrecognized option --connect-timeout* | iperf3 ouder dan 3.8: zet de verbindingstime-out op 0 of werk iperf3 bij. |
| Sharetoegang via IP-adres geweigerd (adres *Alleen IPv4/IPv6*) | Bij een vaste adresfamilie gebruikt de verbinding het IP-adres; Kerberos is dan niet mogelijk en Windows gebruikt NTLM. Is NTLM in het netwerk geblokkeerd, kies dan *Automatisch* of vul gebruiker/wachtwoord in. |
| *Fout 1219* bij het verbinden van de share | Er bestaat al een verbinding met de server onder een andere gebruiker. Meet zonder gebruiker of verbreek de bestaande verbinding (`net use \\server\share /delete`). |
| *Fout 1326 / verkeerd wachtwoord* | Geef de gebruikersnaam op als `SERVER\gebruiker` of `DOMEIN\gebruiker`. |
| *Geen schrijfrecht* | Kies een doelmap met schrijfrecht. |
| *Onvoldoende vrije ruimte* | Verklein het testbestand (profiel *Snel* of *Aangepast*). |
| Lokale adapter „onbekend” | WMI-query niet mogelijk (bijv. beperkte rechten, VPN-adapter). De verwachting wordt dan geschat – of stel ze expliciet in bij *Verwachting*. |
| Ping „geen antwoord”, iperf3 werkt | ICMP wordt door de firewall van het apparaat geblokkeerd – niet kritiek. |
| Wifi: verwachting bijv. „866 Mbit/s” | Windows meldt de bruto radiosnelheid. Wifi haalt daarvan netto meestal maar 50–70 %; kies liever een vaste verwachting. |

Bij alle problemen helpt het **logboek** met de exacte opdrachtregels. Die kunnen ter controle ook handmatig in een opdrachtprompt worden uitgevoerd.

## 11. Compileren en testen

- **Compileren:** open `CCNetSpeedCheck.au3` in SciTE en compileer met F7 (AutoIt3Wrapper). De directives stellen bestandsversie, productversie, beschrijving, copyright, productnaam, bedrijf en taal 1033 in de bestandseigenschappen in.
  - Verhoog voor een nieuwe versie `Res_Fileversion` en `Res_ProductVersion` **samen** en pas `$CCNSC_VERSION_SRC` in `include\CCNSC_Globals.au3` aan.
  - `Res_Fileversion_AutoIncrement=y` zou alleen de bestandsversie verhogen; de productversie zou achterblijven.
- **Taalteksten:** de bron zijn de bestanden `lang\*.lng`. Voer na wijzigingen `AutoIt3.exe _genlang.au3` uit; dat genereert `include\CCNSC_LangData.au3`, waarmee alle talen in de EXE worden ingesloten. De zelftest controleert elke taal op ontbrekende sleutels en plaatsaanduidingen en meldt als de ingesloten gegevens ouder zijn dan de `.lng`-bestanden (voer dan `_genlang.au3` opnieuw uit).
- **Releasepakketten:** `AutoIt3.exe _release.au3` genereert de taalgegevens, controleert (Au3Check, zelftest), compileert en pakt in naar `release\<versie>\`:
  - `CCNetSpeedCheck_<versie>.zip` – programma (de meettools zijn niet inbegrepen)
  - `SHA256SUMS.txt`

  Opties: `/nozip`, `/nocompile`, `/notests`, `/sign="<opdracht met %1>"`, `/nosign`, `/out=<map>`. Voor het inpakken wordt 7-Zip gebruikt, anders `tar.exe` van Windows, anders PowerShell.
  De EXE wordt **vóór** het inpakken ondertekend, zodat de ZIP en `SHA256SUMS.txt` het ondertekende bestand bevatten. De ondertekeningsopdracht komt uit `/sign=`, de omgevingsvariabele `CCNSC_SIGN` of `_release.local.ini` (`[Release]` `Sign=<opdracht met %1>`, niet in de repository). Zonder opdracht pauzeert het script, zodat de EXE handmatig kan worden ondertekend; daarna controleert het of er een handtekening aanwezig is.
- **Syntaxcontrole:** `Au3Check.exe -d -w 1 -w 2 -w 3 -w 4 -w 5 -w 6 -w 7 CCNetSpeedCheck.au3`
- **Zelftest:** `AutoIt3.exe tests\CCNSC_Tests.au3` controleert zonder netwerk:
  - verwerking van iperf3 (TCP/UDP/fouten) en DiskSpd (succes/fouten)
  - opmaak, beoordeling en opdrachtregels
  - grafiek, HTML-rapport en CSV
  - hulpfuncties voor doel/adresfamilie en firewall
  - alle talen (volledig, plaatsaanduidingen, ingesloten gegevens actueel)

  De resultaten staan daarna in `tests\output\`.
