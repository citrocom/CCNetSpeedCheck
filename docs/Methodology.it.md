# Metodologia di misurazione

🌐 [Deutsch](Messmethodik.md) · [English](Methodology.md) · [Français](Methodology.fr.md) · [Español](Methodology.es.md) · [Italiano](Methodology.it.md) · [Polski](Methodology.pl.md) · [Nederlands](Methodology.nl.md)

Questo documento spiega **che cosa** misura CCNetSpeedCheck, **come** si ottengono i valori visualizzati e **dove si trovano i limiti** della misurazione.

## 1. Unità

| Unità | Definizione | Uso |
|---|---|---|
| Mbit/s | 1.000.000 bit al secondo (decimale) | valore principale, come di consueto per le velocità di rete |
| Gbit/s | 1.000 Mbit/s | da 1.000 Mbit/s |
| MB/s | 1.000.000 byte/s = Mbit/s ÷ 8 | valore secondario, corrisponde a quanto mostrato durante la copia |
| MiB/s | 1.048.576 byte/s | valore grezzo di DiskSpd; conversione: MiB/s × 8,388608 = Mbit/s |
| IOPS | operazioni di input/output al secondo | accessi casuali |

> Esplora file di Windows mostra «MB/s» in unità binarie (MiB/s). I suoi valori sono quindi circa il 5 % più bassi dei MB/s di CCNetSpeedCheck.

## 2. Throughput di rete (iperf3)

Chiamata (esempio, profilo *Standard*):

```
iperf3 -c <destinazione> -p 5201 -t 10 -O 2 -P 4 [-R] --connect-timeout 3000 -J
```

- `-t 10`: misurare per 10 secondi.
- `-O 2`: i primi 2 secondi vengono scartati. Durante lo «slow start» di TCP la velocità non si è ancora stabilizzata.
- `-P 4`: quattro connessioni TCP parallele. Da circa 1 Gbit/s un singolo flusso spesso non raggiunge il limite della linea. Le cause sono il carico di un core della CPU, la dimensione della finestra o la latenza. Per la domanda «Quanto velocemente si copia *un* file?» si può impostare 1 flusso.
- `-R`: direzione inversa. Il server invia, questo PC riceve (**download**).
- `-J`: output JSON analizzabile in modo affidabile.

Con la scelta dell'indirizzo *Solo IPv4*, *Solo IPv6* o *IPv4 e IPv6 in sequenza*, iperf3 riceve direttamente il relativo indirizzo IP; con *Automatico* viene passato il nome host e Windows sceglie l'indirizzo.

**Valore valutato:** `end.sum_received.bits_per_second`, cioè la velocità dei dati utili arrivati al destinatario. Vengono salvati anche la velocità di invio (`sum_sent`) e le ritrasmissioni TCP.

**Modalità UDP** (`-u -b <velocità>`): il mittente invia a velocità fissa senza controllo di flusso. Si ottengono:
- velocità di ricezione
- **jitter**: variazione del tempo di transito dei pacchetti
- **perdita di pacchetti** in %

UDP è adatto a evidenziare perdite con un determinato carico, ad es. per VoIP o video. Se la velocità obiettivo supera la capacità del collegamento, la perdita aumenta inevitabilmente. La velocità totale impostata viene suddivisa equamente tra i flussi, perché iperf3 interpreta `-b` per flusso.

## 3. Throughput della condivisione / unità (DiskSpd)

Quattro tipi di test:

| Test | Parametri (predefiniti) | Equivalente quotidiano |
|---|---|---|
| Scrittura sequenziale | `-b1024K -o8 -t1 -s -w100` | copiare file grandi, scrivere backup |
| Lettura sequenziale | `-b1024K -o8 -t1 -s -w0` | aprire file grandi, ripristino |
| Scrittura casuale | `-b4K -o32 -t4 -r -w100` | database, molti file piccoli |
| Lettura casuale | `-b4K -o32 -t4 -r -w0` | avviare programmi dalla rete, PST di Outlook, database |

Parametri comuni:

- `-c<dimensione>M` (solo primo test): viene creato il file di test. DiskSpd scrive il file completamente una volta; in rete questo richiede un tempo proporzionale per file grandi.
- `-d` / `-W`: durata e tempo di riscaldamento non conteggiato.
- `-Sh`: nessuna cache dei file di Windows e scrittura diretta (write-through). Una scrittura conta come eseguita solo quando il server la conferma. È la misurazione più onesta. Senza questa opzione la lettura misura in parte la RAM del client.
- `-Z<n>K`: il buffer di scrittura viene riempito con dati casuali. Altrimenti uno storage con compressione o deduplicazione (ad es. ZFS, deduplicazione di Windows, alcuni NAS) quasi non scriverebbe gli zeri.
- `-s` / `-si`: accesso sequenziale. Con più di un thread si usa `-si` (offset condiviso), in modo che tutti i thread condividano un unico flusso sequenziale invece di leggere ciascuno il file dall'inizio.
- `-L`: registrare le latenze (media e deviazione standard).

**Valori valutati:** viene valutata la prima riga `total:` della tabella «Total IO»:

- MiB/s (convertiti in Mbit/s)
- I/O al secondo
- latenza media e deviazione standard

### Che cosa misura DiskSpd su una condivisione

Il valore è la **prestazione end-to-end** dei seguenti anelli:

1. Client: CPU, scheda di rete, client SMB
2. Rete: cavi, switch, router, VPN
3. Server: server SMB incl. firma/crittografia, antivirus
4. Storage: file system, RAID, dischi/SSD, cache

L'anello più lento determina il risultato. Il confronto con iperf3 mostra se il collo di bottiglia è la rete (anello 2) o il resto della catena.

Con una scelta fissa dell'indirizzo, la condivisione viene indirizzata tramite l'indirizzo IP (per IPv6 nella notazione `…ipv6-literal.net`). Windows usa allora NTLM invece di Kerberos.

### Limiti

- **Cache del server:** se il file di test è più piccolo della RAM libera del server, DiskSpd dopo la scrittura legge in parte dalla sua cache. Il valore di lettura risulta quindi troppo alto. Rimedio: profilo *Approfondito* (16 GB) o una dimensione del file di test personalizzata.
- **Gli accessi casuali** misurano lo storage (IOPS, latenza), non il collegamento. Per questo non vengono valutati rispetto alla connessione attesa e sono mostrati in blu neutro.
- **Anche le unità locali** (`D:\`) possono essere misurate. Il confronto con le velocità di rete è allora solo indicativo.

## 4. Ping

Per IPv4 AutoIt invia richieste eco ICMP a intervalli di 200 ms; per IPv6 viene usato per ogni richiesta `ping.exe -6` di Windows (il ping di AutoIt supporta solo IPv4). Il tempo di andata e ritorno è fornito in millisecondi interi, per cui per i valori LAN tipici appare «< 1 ms». Se il dispositivo di destinazione blocca ICMP, il ping fallisce senza che la connessione sia compromessa.

## 5. Connessione attesa

Ordine di determinazione:

1. **Preimpostazione** nella pagina *Misurazione* (10 Mbit/s … 40 Gbit/s), **predefinito 1 Gbit/s**
2. **Scheda locale** (solo con *Automatico*): Windows determina con `GetBestInterfaceEx` l'interfaccia attraverso cui viene instradato l'indirizzo di destinazione (IPv4 o IPv6). La sua velocità negoziata proviene da WMI (`Win32_NetworkAdapter.Speed`).
3. **Stima:** la velocità standard più bassa il cui valore netto copre il miglior risultato

La scheda locale dice qualcosa solo sul **primo tratto** del percorso. Se segue un tratto più lento (switch da 100 Mbit, bridge Wi-Fi, VPN), la valutazione «Scarso» è proprio l'indicazione desiderata.

## 6. Valutazione e livello

```
attesa netta = connessione attesa × efficienza TCP (predefinita 95 %)
quota        = risultato ÷ attesa netta
```

| Quota | Livello |
|---|---|
| ≥ 85 % | Ottimo |
| ≥ 60 % | Buono |
| ≥ 35 % | Sufficiente |
| sotto | Scarso |

Le soglie sono configurabili.

**Livello:** una velocità standard è considerata «raggiunta» se il risultato è almeno l'85 % del suo valore netto. Inoltre viene indicata la percentuale del livello superiore successivo, ad es. «Gigabit Ethernet raggiunto – 40 % di 2,5 Gbit/s».

### Origine del 95 %

Con MTU 1500 un frame Ethernet trasporta 1460 byte di carico utile TCP (1500 − 20 IP − 20 TCP). Per impostazione predefinita Windows non usa i timestamp TCP. Sul cavo il frame occupa 1538 byte:

- preambolo 8 byte
- intestazione 14 byte
- carico utile 1500 byte
- FCS 4 byte
- intervallo tra i frame 12 byte

1460 / 1538 ≈ 94,9 %, cioè circa 949 Mbit/s a 1 Gbit/s. È il valore massimo che una condivisione Windows o iperf3 su Windows può raggiungere in gigabit. Con i timestamp TCP (ad es. Linux ↔ Linux) sono 1448 byte, cioè ≈ 94,1 % o 941 Mbit/s. I risultati che superano di poco il massimo calcolato a causa delle tolleranze di misura sono mostrati come 100 % fino al 105 %. Con i jumbo frame (MTU 9000) il valore sale a circa il 99 %. In tal caso conviene adattare l'efficienza TCP nelle impostazioni.

## 7. Note automatiche

| Nota | Condizione |
|---|---|
| Collo di bottiglia rilevato (mostrato per primo) | miglior valore < 85 % dell'attesa netta, ma tra l'85 e il 108 % del valore netto di un livello standard inferiore – ad es. scheda da 10 Gbit/s, ma porta dello switch o dispositivo remoto a 1 Gbit/s. «Molto al di sotto delle attese» viene allora omesso. |
| iperf3 non misurato | nessun server iperf3 raggiungibile o iperf3.exe mancante – una nota, non un errore |
| Misurazione non riuscita | almeno un test senza risultato (esclusi i «non misurati») |
| Scheda più lenta della preimpostazione | attesa fissa > velocità negoziata della scheda |
| Molto al di sotto delle attese | miglior valore < soglia «Sufficiente» |
| Oltre le attese | miglior valore > 110 % (attesa probabilmente troppo bassa) |
| Asimmetria | upload e download differiscono di oltre il 30 % |
| Ritrasmissioni | > 1.000 ritrasmissioni TCP in un'esecuzione |
| Perdita UDP | > 1 % |
| Perdita ping | > 0 % |
| Condivisione lenta | miglior valore della condivisione < 50 % del miglior valore di rete |
