# Meetmethodiek

🌐 [Deutsch](Messmethodik.md) · [English](Methodology.md) · [Français](Methodology.fr.md) · [Español](Methodology.es.md) · [Italiano](Methodology.it.md) · [Polski](Methodology.pl.md) · [Nederlands](Methodology.nl.md)

Dit document legt uit **wat** CCNetSpeedCheck meet, **hoe** de getoonde waarden tot stand komen en **waar de grenzen** van de meting liggen.

## 1. Eenheden

| Eenheid | Definitie | Gebruik |
|---|---|---|
| Mbit/s | 1.000.000 bits per seconde (decimaal) | hoofdwaarde, gebruikelijk voor netwerksnelheden |
| Gbit/s | 1.000 Mbit/s | vanaf 1.000 Mbit/s |
| MB/s | 1.000.000 bytes/s = Mbit/s ÷ 8 | nevenwaarde, komt overeen met de weergave bij kopiëren |
| MiB/s | 1.048.576 bytes/s | ruwe waarde van DiskSpd; omrekening: MiB/s × 8,388608 = Mbit/s |
| IOPS | invoer-/uitvoerbewerkingen per seconde | willekeurige toegang |

> Windows Verkenner toont „MB/s” in binaire eenheden (MiB/s). De waarden daar zijn daardoor ongeveer 5 % lager dan de MB/s in CCNetSpeedCheck.

## 2. Netwerkdoorvoer (iperf3)

Aanroep (voorbeeld, profiel *Standaard*):

```
iperf3 -c <doel> -p 5201 -t 10 -O 2 -P 4 [-R] --connect-timeout 3000 -J
```

- `-t 10`: 10 seconden meten.
- `-O 2`: de eerste 2 seconden worden genegeerd. Tijdens de TCP-„slow start” is de snelheid nog niet stabiel.
- `-P 4`: vier parallelle TCP-verbindingen. Vanaf ongeveer 1 Gbit/s haalt één stream vaak de lijnlimiet niet. Oorzaken zijn de belasting van één CPU-kern, de venstergrootte of de latentie. Voor de vraag „Hoe snel kopieert *één* bestand?” kunt u 1 stream instellen.
- `-R`: omgekeerde richting. De server verzendt, deze pc ontvangt (**download**).
- `-J`: JSON-uitvoer die betrouwbaar kan worden verwerkt.

Bij de adreskeuze *Alleen IPv4*, *Alleen IPv6* of *IPv4 en IPv6 na elkaar* krijgt iperf3 direct het betreffende IP-adres; bij *Automatisch* wordt de hostnaam doorgegeven en kiest Windows het adres.

**Geëvalueerde waarde:** `end.sum_received.bits_per_second`, dus de snelheid van de nuttige gegevens die bij de ontvanger zijn aangekomen. Daarnaast worden de verzendsnelheid (`sum_sent`) en de TCP-retransmissies opgeslagen.

**UDP-modus** (`-u -b <snelheid>`): de zender verzendt met een vaste snelheid zonder flow control. Dit levert op:
- ontvangstsnelheid
- **jitter**: variatie van de looptijd van pakketten
- **pakketverlies** in %

UDP is geschikt om verlies bij een bepaalde belasting aan te tonen, bijv. voor VoIP of video. Als de doelsnelheid de capaciteit van de verbinding overschrijdt, neemt het verlies onvermijdelijk toe. De ingestelde totale snelheid wordt gelijkmatig over de streams verdeeld, omdat iperf3 `-b` per stream interpreteert.

## 3. Doorvoer van share / station (DiskSpd)

Vier soorten tests:

| Test | Parameters (standaard) | Equivalent in de praktijk |
|---|---|---|
| Sequentieel schrijven | `-b1024K -o8 -t1 -s -w100` | grote bestanden kopiëren, back-ups schrijven |
| Sequentieel lezen | `-b1024K -o8 -t1 -s -w0` | grote bestanden openen, terugzetten |
| Willekeurig schrijven | `-b4K -o32 -t4 -r -w100` | databases, veel kleine bestanden |
| Willekeurig lezen | `-b4K -o32 -t4 -r -w0` | programma's vanaf het netwerk starten, Outlook-PST, databases |

Gemeenschappelijke parameters:

- `-c<grootte>M` (alleen eerste test): het testbestand wordt aangemaakt. DiskSpd schrijft het bestand één keer volledig; over het netwerk duurt dat bij grote bestanden navenant lang.
- `-d` / `-W`: duur en opwarmtijd die niet meetelt.
- `-Sh`: geen Windows-bestandscache en write-through. Een schrijfactie telt pas als uitgevoerd wanneer de server die bevestigt. Dit is de eerlijkste meting. Zonder deze optie meet het lezen deels het RAM van de client.
- `-Z<n>K`: de schrijfbuffer wordt met willekeurige gegevens gevuld. Opslag met compressie of deduplicatie (bijv. ZFS, Windows-deduplicatie, sommige NAS-systemen) zou nullen anders nauwelijks wegschrijven.
- `-s` / `-si`: sequentiële toegang. Bij meer dan één thread wordt `-si` gebruikt (gedeelde offset), zodat alle threads één sequentiële gegevensstroom delen in plaats van elk het bestand vanaf het begin te lezen.
- `-L`: latenties vastleggen (gemiddelde en standaardafwijking).

**Geëvalueerde waarden:** de eerste regel `total:` van de tabel „Total IO” wordt geëvalueerd:

- MiB/s (omgerekend naar Mbit/s)
- I/O per seconde
- gemiddelde latentie en standaardafwijking

### Wat DiskSpd via een share meet

De waarde is de **end-to-end-prestatie** van de volgende schakels:

1. Client: CPU, netwerkadapter, SMB-client
2. Netwerk: kabels, switches, routers, VPN
3. Server: SMB-server incl. ondertekening/versleuteling, virusscanner
4. Opslag: bestandssysteem, RAID, schijven/SSD's, cache

De langzaamste schakel bepaalt het resultaat. De vergelijking met iperf3 laat zien of het netwerk (schakel 2) of de rest van de keten de bottleneck is.

Bij een vaste adreskeuze wordt de share via het IP-adres aangesproken (bij IPv6 in de notatie `…ipv6-literal.net`). Windows gebruikt dan NTLM in plaats van Kerberos.

### Grenzen

- **Servercache:** als het testbestand kleiner is dan het vrije RAM van de server, leest DiskSpd na het schrijven deels uit diens cache. De leeswaarde is dan te hoog. Oplossing: profiel *Grondig* (16 GB) of een eigen testbestandsgrootte.
- **Willekeurige toegang** meet de opslag (IOPS, latentie), niet de verbinding. Daarom wordt deze niet beoordeeld ten opzichte van de verwachte verbinding en in neutraal blauw getoond.
- **Lokale stations** (`D:\`) kunnen ook worden gemeten. De vergelijking met netwerksnelheden is dan alleen een indicatie.

## 4. Ping

Voor IPv4 verzendt AutoIt ICMP-echoverzoeken met 200 ms tussenruimte; voor IPv6 wordt per verzoek `ping.exe -6` van Windows gebruikt (de ping van AutoIt ondersteunt alleen IPv4). De rondetijd wordt in hele milliseconden geleverd, daarom verschijnt „< 1 ms” bij typische LAN-waarden. Als het doelapparaat ICMP blokkeert, mislukt de ping zonder dat de verbinding gestoord is.

## 5. Verwachte verbinding

Volgorde van bepaling:

1. **Voorinstelling** op de pagina *Meting* (10 Mbit/s … 40 Gbit/s), **standaard 1 Gbit/s**
2. **Lokale adapter** (alleen bij *Automatisch*): Windows bepaalt met `GetBestInterfaceEx` de interface waarover het doeladres (IPv4 of IPv6) wordt gerouteerd. De onderhandelde snelheid komt uit WMI (`Win32_NetworkAdapter.Speed`).
3. **Schatting:** de laagste standaardsnelheid waarvan de nettowaarde het beste resultaat dekt

De lokale adapter zegt alleen iets over het **eerste deel** van het pad. Volgt er een langzamer deel (100-Mbit-switch, wifi-brug, VPN), dan is de beoordeling „Zwak” precies de gewenste aanwijzing.

## 6. Beoordeling en niveau

```
netto verwachting = verwachte verbinding × TCP-efficiëntie (standaard 95 %)
aandeel           = resultaat ÷ netto verwachting
```

| Aandeel | Niveau |
|---|---|
| ≥ 85 % | Zeer goed |
| ≥ 60 % | Goed |
| ≥ 35 % | Matig |
| daaronder | Zwak |

De drempels zijn instelbaar.

**Niveau:** een standaardsnelheid geldt als „bereikt” als het resultaat minstens 85 % van de nettowaarde ervan haalt. Daarnaast wordt het percentage van het volgende hogere niveau getoond, bijv. „Gigabit Ethernet bereikt – 40 % van 2,5 Gbit/s”.

### Herkomst van de 95 %

Bij MTU 1500 draagt een Ethernet-frame 1460 bytes TCP-nuttige last (1500 − 20 IP − 20 TCP). Windows gebruikt standaard geen TCP-tijdstempels. Op de kabel neemt het frame 1538 bytes in beslag:

- preamble 8 bytes
- header 14 bytes
- nuttige last 1500 bytes
- FCS 4 bytes
- interframe gap 12 bytes

1460 / 1538 ≈ 94,9 % – ongeveer 949 Mbit/s bij 1 Gbit/s. Dat is de hoogste waarde die een Windows-share of iperf3 op Windows over gigabit kan halen. Met TCP-tijdstempels (bijv. Linux ↔ Linux) zijn het 1448 bytes, dus ≈ 94,1 % of 941 Mbit/s. Resultaten die door meettoleranties het berekende maximum licht overschrijden, worden tot 105 % als 100 % getoond. Met jumboframes (MTU 9000) stijgt de waarde tot ongeveer 99 %. Pas dan de TCP-efficiëntie in de instellingen aan.

## 7. Automatische opmerkingen

| Opmerking | Voorwaarde |
|---|---|
| Bottleneck herkend (wordt eerst getoond) | beste waarde < 85 % van de netto verwachting, maar 85–108 % van de nettowaarde van een lager standaardniveau – bijv. 10-Gbit/s-adapter, maar switchpoort of tegenstation met 1 Gbit/s. „Duidelijk onder de verwachting” vervalt dan. |
| iperf3 niet gemeten | geen iperf3-server bereikbaar of iperf3.exe ontbreekt – een opmerking, geen fout |
| Meting mislukt | minstens één test zonder resultaat (zonder „niet gemeten”) |
| Adapter langzamer dan voorinstelling | vaste verwachting > onderhandelde adaptersnelheid |
| Duidelijk onder de verwachting | beste waarde < drempel „Matig” |
| Boven de verwachting | beste waarde > 110 % (verwachting waarschijnlijk te laag) |
| Asymmetrie | upload en download verschillen > 30 % |
| Retransmissies | > 1.000 TCP-retransmissies in één doorgang |
| UDP-verlies | > 1 % |
| Pingverlies | > 0 % |
| Share langzaam | beste sharewaarde < 50 % van de beste netwerkwaarde |
