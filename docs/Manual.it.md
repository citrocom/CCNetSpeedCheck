# CCNetSpeedCheck – Manuale

Versione 1.1.0 · © 2026 Markus Debus, CITRO Computer

🌐 [Deutsch](Handbuch.md) · [English](Manual.md) · [Français](Manual.fr.md) · [Español](Manual.es.md) · [Italiano](Manual.it.md) · [Polski](Manual.pl.md) · [Nederlands](Manual.nl.md)

## Indice

1. [Panoramica](#1-panoramica)
2. [Installazione](#2-installazione)
3. [Preparare il dispositivo remoto (server iperf3)](#3-preparare-il-dispositivo-remoto-server-iperf3)
4. [Utilizzo](#4-utilizzo)
5. [Impostazioni in dettaglio](#5-impostazioni-in-dettaglio)
6. [Capire i risultati](#6-capire-i-risultati)
7. [Esportazione, cronologia e registro](#7-esportazione-cronologia-e-registro)
8. [Riga di comando e automazione](#8-riga-di-comando-e-automazione)
9. [File e percorsi](#9-file-e-percorsi)
10. [Risoluzione dei problemi](#10-risoluzione-dei-problemi)
11. [Compilazione e test](#11-compilazione-e-test)

---

## 1. Panoramica

CCNetSpeedCheck risponde a due domande tipiche del lavoro IT quotidiano:

- **«Quanto è veloce la rete tra questo PC e il dispositivo?»**
  Viene misurata con iperf3 e non dipende da alcun disco.
- **«Quanto velocemente posso scrivere e leggere sulla condivisione?»**
  Qui DiskSpd misura l'insieme di rete, protocollo SMB e storage del server.

Inoltre la latenza viene misurata con il ping. I risultati vengono confrontati con le velocità Ethernet comuni e valutati rispetto alla connessione attesa.

> **Suggerimento:** solo entrambe le misurazioni insieme mostrano dove si trova il collo di bottiglia. Se la rete è veloce ma la condivisione è lenta, il problema è nel server, nella configurazione SMB o nell'antivirus. Se entrambe sono lente, è la rete.

## 2. Installazione

CCNetSpeedCheck non richiede installazione:

1. Estrarre il pacchetto e copiare la cartella dove si preferisce, ad es. `C:\Strumenti\CCNetSpeedCheck\` o una chiavetta USB. Per motivi di licenza iperf3 e DiskSpd non sono inclusi.
2. Scaricare gli strumenti una volta e inserirli nelle sottocartelle predisposte:

   | Strumento | Cartella | Fonte | File necessari |
   |---|---|---|---|
   | iperf3 | `tools\iperf3\` | <https://github.com/ar51an/iperf3-win-builds/releases> | l'intero contenuto di `iperf-<versione>-win64.zip`: `iperf3.exe`, `cygwin1.dll` |
   | DiskSpd | `tools\diskspd\` | <https://github.com/microsoft/diskspd/releases> | `diskspd.exe` dalla cartella `amd64` (o `x86`/`ARM64`) oppure l'intero archivio estratto |

   **Quale build di iperf3?** Per CCNetSpeedCheck è sempre sufficiente la variante **senza «auth»** (`…-win64.zip`).
   - Le varianti *auth* includono OpenSSL per l'autenticazione opzionale di iperf3. CCNetSpeedCheck non la usa.
   - Con *static-auth* OpenSSL è integrato nell'EXE; con *dynamic-auth* è fornito come DLL aggiuntive da copiare anch'esse.
   - La variante *win7* è destinata solo a Windows 7 / Server 2008 R2.
   - Le build su iperf.fr sono obsolete (3.1.3 del 2016) e non conoscono ad es. `--connect-timeout`.

   Maggiori dettagli in [tools/README.md](../tools/README.md).

   **Ordine di ricerca:**
   1. percorso indicato in *Impostazioni → Programmi*
   2. **`tools\iperf3\iperf3.exe`** o **`tools\diskspd\diskspd.exe`**
   3. `tools\diskspd\amd64\diskspd.exe` (viene scelta l'architettura adatta)
   4. ancora supportati: `tools\`, `tools\amd64\`, cartella del programma, `..\tools\`, cartella di lavoro
   5. tutte le cartelle del `PATH`
3. Facoltativamente **portatile**: mettere un file `CCNetSpeedCheck.ini` (anche vuoto) accanto al programma. Impostazioni, cronologia e registro vengono allora salvati nella cartella del programma invece che in `%APPDATA%`.

Con *Impostazioni → Programmi → Verifica versione* si può controllare se ogni strumento viene trovato e si avvia.

## 3. Preparare il dispositivo remoto (server iperf3)

La misurazione iperf3 è **facoltativa** e disattivata per impostazione predefinita. Richiede un server iperf3 sul dispositivo di destinazione, che per impostazione predefinita è in ascolto sulla porta TCP/UDP 5201. Per semplici test di condivisione non è necessario: il test DiskSpd misura il throughput sull'intero percorso. iperf3 è utile per valutare separatamente rete e storage.

Se iperf3 è spuntato ma nessun server è raggiungibile, **non è un errore**. Le righe *Upload/Download* appaiono in grigio come «non misurato», il motivo è indicato in *Note*, e il ping e i test di condivisione vengono eseguiti normalmente. Il codice di uscita non viene influenzato.

| Dispositivo | Procedura |
|---|---|
| **PC/server Windows** | Avviare CCNetSpeedCheck anche lì → pulsante *Avvia questo PC come server iperf3* in alto a destra nell'intestazione. Un nuovo clic arresta il server. In alternativa eseguire `iperf3.exe -s` dalla riga di comando. |
| **Linux** | `apt install iperf3` o `dnf install iperf3`, poi `iperf3 -s`. Per il funzionamento permanente: `systemctl enable --now iperf3`, se la distribuzione fornisce un'unità. |
| **Synology / QNAP** | Via SSH, se iperf3 è disponibile (pacchetto della community Synology, Entware), o come container Docker, ad es. `networkstatic/iperf3 -s`. |
| **Router / firewall** | Molti sistemi (OPNsense, pfSense, MikroTik con container) offrono iperf3 come pacchetto. |

**Firewall:** le connessioni in ingresso sulla porta 5201 devono essere consentite. Quando il server viene avviato con il pulsante, CCNetSpeedCheck controlla il firewall di Windows. Se blocca, il programma propone di creare le regole adatte (TCP e UDP sulla porta iperf3, solo per `iperf3.exe`; Windows chiede i diritti di amministratore tramite UAC). Il server viene eseguito in modo invisibile in background; i suoi messaggi (connessioni, risultati, errori) compaiono nella pagina *Registro*. I firewall di altri produttori non vengono controllati. Manualmente, come amministratore:

```bat
netsh advfirewall firewall add rule name="iperf3 TCP" dir=in action=allow protocol=TCP localport=5201
netsh advfirewall firewall add rule name="iperf3 UDP" dir=in action=allow protocol=UDP localport=5201
```

> Un server iperf3 gestisce **un solo** test alla volta. Se è in corso un'altra misurazione, risponde «server is busy».

## 4. Utilizzo

### 4.1 Pagina «Misurazione»

**Destinazione**

| Campo | Significato |
|---|---|
| *Destinazione* | Nome host, indirizzo IPv4 o IPv6 del dispositivo (ad es. `wnas`, `192.168.118.118`, `2001:db8::5`, anche `[fe80::1%12]`). **Ping, iperf3 e il test della condivisione si riferiscono tutti a questa destinazione.** Le destinazioni usate di recente sono nell'elenco. |
| *Indirizzo* | Selezionabile solo per i nomi host (con un indirizzo IP la famiglia è fissa): **Automatico** – Windows sceglie l'indirizzo come per una normale copia (predefinito); **Solo IPv4** o **Solo IPv6** – la misurazione usa quell'indirizzo IP; **IPv4 e IPv6 in sequenza** – tutte le misurazioni vengono eseguite una volta per famiglia di indirizzi, i risultati compaiono affiancati (contrassegnati «v4»/«v6»). Se la destinazione ha una sola famiglia di indirizzi, viene misurata solo quella. |
| *Verifica* | Controllo rapido senza misurazione: risoluzione dei nomi, ping, scheda locale con velocità di collegamento, raggiungibilità della porta iperf3 e del percorso. Una finestra di attesa mostra il passo corrente. Con destinazioni non raggiungibili la verifica può durare fino a circa 30 secondi. *Annulla* ha effetto dopo il passo corrente. |
| *Throughput di rete (iperf3, facoltativo)* / *Porta* | Attiva la misurazione iperf3. La porta deve corrispondere al server. |
| *Misura condivisione sulla destinazione (DiskSpd)* | Attiva la misurazione DiskSpd. Indicare solo la **condivisione** con un'eventuale sottocartella, ad es. `dati\speedtest`; viene misurato `\\<destinazione>\dati\speedtest` (per IPv6 nella notazione `…ipv6-literal.net`). Un percorso incollato `\\<destinazione>\…` viene scomposto automaticamente; se punta a un altro server compare un messaggio. Un percorso locale come `D:\Test` misura invece un'unità di questo PC. È necessario il permesso di scrittura nella cartella di destinazione. |
| *Utente / Password* | Facoltativo per condivisioni con accesso proprio (ad es. `NAS\admin`). Vuoto = accesso Windows corrente. La password **non** viene salvata. |

**Ambito**

- *Ping / latenza*: Sì o No
- *Profilo*:

  | Profilo | iperf3 per direzione | DiskSpd per test | File di test | Ping |
  |---|---|---|---|---|
  | Rapido | 5 s (+1 s ignorato) | 10 s (+2 s di riscaldamento) | 1 GB | 5 |
  | Standard | 10 s (+2 s) | 20 s (+5 s) | 4 GB | 10 |
  | Approfondito | 30 s (+3 s) | 60 s (+10 s) | 16 GB | 30 |
  | Personalizzato | valori dalle *Impostazioni* | | | |

  Tutti gli altri parametri (flussi, dimensioni dei blocchi, test …) provengono sempre dalle impostazioni.

Sotto il profilo vengono mostrati l'ambito e la **durata stimata**.

**Esecuzione**

*Avvia misurazione* esegue uno dopo l'altro tutti i passi selezionati. Il pulsante viene disattivato subito. Vengono mostrati barra di avanzamento, passo corrente, tempo trascorso e rimanente. Il grafico si aggiorna dopo ogni passo. *Annulla* interrompe subito il test in corso. Il file di test viene comunque eliminato e un'unità connessa temporaneamente viene disconnessa.

Ordine dei passi (con *IPv4 e IPv6 in sequenza*, una volta per famiglia di indirizzi):
1. Risolvere la destinazione, determinare la scheda locale
2. Ping
3. Upload iperf3, poi download iperf3
4. Preparare la condivisione:
   - connettere un'unità se necessario
   - verificare cartella, spazio libero e permesso di scrittura
5. DiskSpd: scrittura sequenziale (crea il file di test), lettura sequenziale, scrittura casuale, lettura casuale
6. Eliminare il file di test, disconnettere l'unità

Se la connessione iperf3 fallisce, la seconda direzione viene saltata. Se il file di test non può essere creato, vengono tralasciati anche gli altri test DiskSpd. Così non si perde tempo.

### 4.2 Il grafico

- **Velocità attesa (in alto a destra nell'intestazione del grafico):** riferimento per la valutazione, predefinita **1 Gbit/s**. Si può scegliere da 10 Mbit/s a 40 Gbit/s o *Automatico*. *Automatico* usa la velocità di collegamento della scheda locale tramite cui si raggiunge la destinazione. Se non può essere determinata, viene stimata. Si può modificare in qualsiasi momento – prima, durante o dopo una misurazione, anche per una misurazione caricata dalla cronologia. Valutazione, grafico, note ed esportazioni vengono ricalcolati subito.
- **Intestazione:** destinazione, indirizzo IP, ora, scheda locale, connessione attesa (con la fonte) e condivisione.
- **Tachimetro:** miglior throughput della misurazione. I valori di rete hanno la precedenza, altrimenti si usa il miglior valore sequenziale della condivisione. La scala è logaritmica (1 M … 10 G). Il triangolo blu indica la connessione attesa. Senza valore la lancetta resta grigia all'inizio della scala.
- **Valutazione:**
  - livello e quota dell'attesa
  - livello raggiunto (ad es. «Gigabit Ethernet raggiunto – 40 % di 2,5 Gbit/s»)
  - upload/download, ping
  - note automatiche
- **Barre di confronto:** tutti i throughput su scala logaritmica. Linee tratteggiate indicano 10 Mbit/s, 100 Mbit/s, 1 Gbit/s, facoltativamente 2,5/5/7,5 Gbit/s, 10 Gbit/s e – appena la scala arriva a 100 Gbit/s – 40 Gbit/s. Se le etichette sono troppo vicine, una passa alla seconda riga o viene omessa; la linea resta. La linea blu rappresenta la connessione attesa. A destra ci sono Mbit/s, MB/s e percentuale; per gli accessi casuali IOPS e latenza.

Il colore delle barre indica la valutazione (vedere la [sezione 6](#6-capire-i-risultati)). Gli accessi casuali sono in blu neutro. I risultati DiskSpd sono denominati «Condivisione: …» (o «Unità: …» per un percorso locale).

## 5. Impostazioni in dettaglio

Tutte le modifiche valgono subito per la misurazione successiva. Vengono salvate automaticamente all'uscita. *Salva impostazioni* le scrive subito, *Annulla modifiche* ricarica lo stato salvato, *Predefiniti* ripristina tutto tranne destinazioni, percorsi dei programmi e lingua.

### 5.1 iperf3

| Impostazione | Predefinito | Spiegazione |
|---|---|---|
| Durata per direzione | 10 s | `-t`; efficace solo nel profilo *Personalizzato* |
| Ignora l'avvio | 2 s | `-O`; altrimenti lo «slow start» TCP falsa le misurazioni brevi |
| Flussi paralleli | 4 | `-P`; da 1 Gbit/s un singolo flusso spesso non satura il collegamento (CPU, dimensione finestra). 1 flusso dà l'impressione di «copiare un file». |
| Direzioni | Upload + download | Upload = questo PC invia; download = il dispositivo invia (`-R`) |
| Protocollo | TCP | UDP invia a velocità fissa e fornisce jitter e perdita di pacchetti |
| UDP Mbit/s | 1000 | velocità obiettivo **totale**; suddivisa tra i flussi (`-b` per flusso) |
| Dimensione finestra TCP | vuoto | `-w`, ad es. `1M` per latenze elevate (WAN/VPN) |
| Timeout connessione | 3000 ms | `--connect-timeout` (iperf3 3.8 o successivo); 0 per versioni precedenti |
| Parametri extra | – | aggiunti invariati, ad es. `-Z` (zero copy), `-l 64K` |

La versione IP deriva dalla scelta *Indirizzo* nella pagina *Misurazione*.

### 5.2 DiskSpd

| Impostazione | Predefinito | Spiegazione |
|---|---|---|
| Dimensione file di test | 4096 MB | profilo *Personalizzato*. Dovrebbe essere molto **più grande della RAM del server**. Altrimenti il test di lettura misura la cache RAM del server. |
| Durata per test | 20 s | `-d` |
| Riscaldamento | 5 s | `-W`, non conteggiato |
| Cache | Nessuna cache + scrittura diretta (`-Sh`) | `-Sh`: realistico, ogni scrittura deve essere confermata dal server. `-Su`: è disattivata solo la cache locale di Windows. *Con cache*: fornisce spesso valori irrealistici. |
| Sequenziale: blocco / coda / thread | 1024 KB / 8 / 1 | copia tipica di file grandi (`-s`; con più di un thread `-si`, affinché i thread condividano un flusso sequenziale) |
| Casuale: blocco / coda / thread | 4 KB / 32 / 4 | molti accessi piccoli, ad es. database o PST di Outlook (`-r`) |
| Test | Scrittura seq., lettura seq., lettura casuale | La scrittura casuale è facoltativa perché carica molto lo storage |
| Scrivi dati casuali | attivo | `-Z`; evita valori gonfiati con compressione/deduplicazione |
| Elimina il file di test | attivo | Disattivare se si eseguono più misurazioni di seguito. Il file viene ricreato la volta successiva. |
| Connetti percorso UNC come unità | disattivato | Disattivato (predefinito): DiskSpd misura direttamente tramite il percorso UNC; con utente/password viene creata una connessione senza lettera di unità, poi rimossa. Attivo: `\\server\condivisione` viene connesso temporaneamente a una lettera libera e poi disconnesso – di norma non necessario. |
| Parametri extra | – | ad es. `-D500` (statistiche ogni 500 ms), `-g100M` (limitazione) |

> **Nota di sicurezza:** il file di test si chiama `CCNSC_<nome computer>_test.dat`. Viene eliminato solo questo file; gli altri file nella cartella di destinazione non vengono modificati. La cartella di destinazione dovrebbe comunque essere destinata ai test (ad es. `\\server\dati\_speedtest`).

### 5.3 Ping e generale

| Impostazione | Predefinito | Spiegazione |
|---|---|---|
| Numero di ping | 10 | profilo *Personalizzato* |
| Timeout ping | 1000 ms | |
| Salva automaticamente i risultati nella cronologia | attivo | |
| Apri il report HTML dopo il salvataggio | attivo | |
| Linee di riferimento 2,5/5/7,5 Gbit/s | attivo | livelli multi-gig nel grafico, nel testo del livello e nella tabella di confronto |
| Scala del grafico fino a | Automatico | *Automatico*: fino a 10 Gbit/s, fino a 100 Gbit/s con valori o attese più alti. *10 Gbit/s*: scala fissa. *100 Gbit/s*: linea a 40 Gbit/s sempre visibile, fasce basse leggermente compresse. |
| CSV con virgola decimale | attivo | per Excel italiano/tedesco; disattivato = punto decimale |
| Lingua | Automatico | in fondo alla pagina *Impostazioni*, vedere 5.5 |

### 5.4 Valutazione

| Impostazione | Predefinito |
|---|---|
| «Ottimo» da | 85 % dell'attesa netta |
| «Buono» da | 60 % |
| «Sufficiente» da | 35 %, sotto «Scarso» |
| Efficienza TCP netta | 95 % del nominale |

### 5.5 Lingua

CCNetSpeedCheck è multilingue. Sono integrati **tedesco, inglese, francese, spagnolo, italiano, polacco** e **olandese**.

- **Automatico (predefinito):** viene usata la lingua di visualizzazione di Windows. Per le lingue senza traduzione compare l'interfaccia inglese.
- **Impostare manualmente:** *Impostazioni → Lingua / Language*. La modifica viene salvata e ha effetto dopo un riavvio; CCNetSpeedCheck propone subito il riavvio.
- **Riga di comando:** `/lang=de|en|fr|es|it|pl|nl|auto` (anch'essa salvata).
- **INI:** `[General] Language=auto|de|en|fr|es|it|pl|nl`

La lingua determina anche il formato di numeri e date nell'interfaccia, nel report e nel riepilogo testuale (ad es. italiano `1.234,5` / `06/12/2026`, inglese `1,234.5` / `2026-12-06`). Il separatore decimale del CSV resta controllato da *CSV con virgola decimale*. *Apri manuale* mostra il manuale nella lingua dell'interfaccia; se il file manca accanto al programma, viene aperta la versione su GitHub.

**Aggiungere un'altra lingua:** copiare `lang\templates\en.lng` come `lang\<codice>.lng` (ad es. `lang\pt.lng`) accanto al programma e adattarlo:

```
@Code=pt
@Name=Português
@LangIds=16            ID della lingua primaria di Windows (hex), più valori separati da virgole
@Decimal=,
@Thousands=.           (gli spazi sono consentiti)
@DateFormat=dd/MM/yyyy
ui.tab.measure=Medição
…
```

`%1`, `%2` … sono segnaposto, `\n` è un a capo. Le voci mancanti vengono mostrate in inglese. Un file `.lng` di una lingua integrata in `lang\` sostituisce singoli testi integrati. Salvare il file in UTF-8. Le traduzioni sono benvenute nel progetto.

Le voci della cronologia già salvate mantengono le etichette della lingua in cui sono state misurate.

## 6. Capire i risultati

### 6.1 Netto invece di lordo

Un collegamento gigabit non trasferisce mai 1000 Mbit/s di **dati utili**. Frame Ethernet, preambolo, intervalli tra i frame e intestazioni IP e TCP costano circa il 5 % con MTU 1500. Su Windows (senza timestamp TCP) sono quindi possibili al massimo circa **950 Mbit/s ≈ 119 MB/s**. CCNetSpeedCheck valuta rispetto a questo valore netto (efficienza TCP netta 95 %). Se una misurazione raggiunge 950 Mbit/s, mostra «100 % – Ottimo». I valori fino al 105 % sono considerati tolleranza di misura e mostrati come 100 %; solo oltre compare la quota effettiva, con la nota che l'attesa è probabilmente troppo bassa.

| Nominale | TCP netto ≈ | ≈ MB/s |
|---|---|---|
| 10 Mbit/s | 9,5 Mbit/s | 1,2 |
| 100 Mbit/s | 95 Mbit/s | 11,9 |
| 1 Gbit/s | 950 Mbit/s | 119 |
| 2,5 Gbit/s | 2,38 Gbit/s | 297 |
| 5 Gbit/s | 4,75 Gbit/s | 594 |
| 7,5 Gbit/s | 7,13 Gbit/s | 891 |
| 10 Gbit/s | 9,5 Gbit/s | 1.188 |
| 40 Gbit/s | 38 Gbit/s | 4.750 |

### 6.2 Livelli di valutazione

| Colore | Livello | Significato |
|---|---|---|
| 🟢 verde | Ottimo (≥ 85 %) | Il collegamento è praticamente sfruttato al massimo. |
| 🟢 verde chiaro | Buono (≥ 60 %) | adeguato, lievi riserve |
| 🟡 giallo | Sufficiente (≥ 35 %) | sensibilmente al di sotto delle sue possibilità |
| 🔴 rosso | Scarso (< 35 %) | problema evidente |
| 🔵 blu | non valutato | accessi casuali (IOPS) – dipendono dallo storage, non dal collegamento |

Il ping viene valutato separatamente:

| Ping medio | Livello |
|---|---|
| ≤ 1 ms senza perdita | ottimo (LAN) |
| ≤ 5 ms | buono |
| ≤ 30 ms | sufficiente (WAN/VPN) |
| oltre o ≥ 5 % di perdita | scarso |

### 6.3 Casi tipici

| Osservazione | Possibile causa |
|---|---|
| ≈ 950 Mbit/s con una scheda da 10 Gbit/s («Scarso», nota «corrisponde quasi esattamente a 1 Gbit/s») | Un tratto del percorso funziona solo a 1 Gbit/s: porta/uplink dello switch, il dispositivo remoto (NAS) o la sua scheda di rete. Se è voluto, scegliere 1 Gbit/s come *Velocità attesa*; la valutazione avviene allora rispetto a quel percorso. |
| ≈ 95 Mbit/s invece di 950 Mbit/s | La porta o il cavo ha negoziato solo 100 Mbit/s (fili rotti, switch vecchio, risparmio energetico) |
| Upload ≠ download (> 30 %) | Duplex non corrispondente, driver/offloading, Wi-Fi, carico CPU su un lato |
| Molte ritrasmissioni | Perdita di pacchetti: cavo, buffer dello switch, problemi di MTU, percorso congestionato |
| Rete veloce, condivisione lenta | Storage (HDD/RAID), firma/crittografia SMB, antivirus, server occupato |
| Lettura più veloce del possibile (ad es. 3 Gbit/s su 1 Gbit/s) | File di test più piccolo della cache del server – ingrandire il file di test |
| Scrittura molto più lenta della lettura | Scrittura diretta (`-Sh`) su storage senza cache di scrittura, RAID a parità, dischi SMR |
| Valori molto variabili | Wi-Fi, carico parallelo, risparmio energetico – misurare più volte, profilo *Approfondito* |

Ulteriori approfondimenti: [Metodologia](Methodology.it.md).

## 7. Esportazione, cronologia e registro

- **Report HTML:** un unico file con dati chiave, grafico (incorporato), tabella dei risultati, note, tabella di confronto e parametri di misura (solo degli strumenti effettivamente usati) incluse le righe di comando. Adatto ad archiviazione, stampa e invio.
- **Grafico come PNG:** il grafico a 980 × 700 pixel
- **Copia testo:** riepilogo compatto per ticket/e-mail
- **Esporta CSV:** tutti i valori della misurazione corrente
- **Cronologia:** ogni misurazione terminata viene aggiunta a `CCNetSpeedCheck_Verlauf.csv`.
  - *Mostra misurazione* (o doppio clic) ricarica nel grafico una misurazione precedente. Può poi essere esportata di nuovo.
  - *Apri CSV* apre il file, ad es. in Excel per confronti prima/dopo.
- **Registro:** ogni passo con l'ora, le righe di comando esatte e, facoltativamente, l'output grezzo completo di iperf3/DiskSpd. Può anche essere scritto in `CCNetSpeedCheck.log`. **Ctrl+A** seleziona l'intero registro, ad es. per copiarlo in un ticket. Qui compaiono anche i messaggi di un server iperf3 in esecuzione.

## 8. Riga di comando e automazione

```
CCNetSpeedCheck.exe [opzioni]

/host=<nome|IP>       Destinazione: nome host, indirizzo IPv4 o IPv6
/share=<percorso>     Condivisione sulla destinazione (ad es. dati\test) o percorso locale (attiva DiskSpd)
/ip=<auto|4|6|both>   Indirizzo per i nomi host (both = IPv4 e IPv6 in sequenza)
/user=<utente>        Utente per la condivisione
/pass=<password>      Password (attenzione: visibile nell'elenco dei processi)
/port=<n>             Porta iperf3
/profile=<quick|standard|thorough|custom>
/expected=<Mbit/s>    Connessione attesa (0 = automatico)
/lang=<auto|de|en|fr|es|it|pl|nl>   Lingua dell'interfaccia (salvata)
/ping /noping  /iperf /noiperf  /disk /nodisk  /tcp /udp
/run                  Avvia subito la misurazione
/report=<file.html>   Salva il report HTML dopo la misurazione
/csv=<file.csv>       Aggiungi i risultati al file CSV (creato se necessario)
/exit                 Esci dopo la misurazione (solo insieme a /run)
/?                    Mostra la guida
```

**Codici di uscita:**

| Codice | Significato |
|---|---|
| 0 | tutto OK |
| 1 | almeno una misurazione non riuscita (un server iperf3 non raggiungibile non conta) |
| 2 | annullato |
| 3 | input non valido |

I valori dalla riga di comando vengono salvati come «usati di recente», come le voci nell'interfaccia.

Esempio di misurazione di collaudo di più sedi tramite file batch:

```bat
@echo off
setlocal enabledelayedexpansion
for %%H in (nas-sede nas-filiale1 nas-filiale2) do (
  start /wait "" CCNetSpeedCheck.exe /host=%%H /share=speedtest /profile=standard /run ^
        /report=C:\Collaudo\%%H.html /csv=C:\Collaudo\tutti.csv /exit
  echo %%H: codice di uscita !errorlevel!
)
```

## 9. File e percorsi

| File | Percorso (predefinito) | Percorso (portatile) |
|---|---|---|
| Impostazioni `CCNetSpeedCheck.ini` | `%APPDATA%\CITRO Computer\CCNetSpeedCheck\` | cartella del programma |
| Cronologia `CCNetSpeedCheck_Verlauf.csv` | come sopra | cartella del programma |
| Registro `CCNetSpeedCheck.log` (facoltativo) | come sopra | cartella del programma |
| File di test `CCNSC_<PC>_test.dat` | nella cartella di destinazione scelta (solo durante la misurazione) | |
| Lingue aggiuntive `lang\<codice>.lng` | cartella del programma | cartella del programma |

`CCNetSpeedCheck.ini.example` mostra tutte le chiavi con i valori predefiniti.

## 10. Risoluzione dei problemi

| Messaggio / sintomo | Soluzione |
|---|---|
| *iperf3.exe non trovato* | Copiare i file in `tools\iperf3\` (o `diskspd.exe` in `tools\diskspd\`) oppure indicare il percorso nelle impostazioni; verificare con *Verifica versione*. |
| *Verifica versione* non mostra output | Manca una DLL accanto a `iperf3.exe`: `cygwin1.dll`, con *dynamic-auth* anche le DLL di OpenSSL. Copiare l'intero contenuto dell'archivio. |
| Nota *Nessun server iperf3 … raggiungibile* | Non è un errore: sul dispositivo non è in esecuzione `iperf3 -s` (o un'altra porta, o un firewall blocca). Avviare iperf3 lì o togliere la spunta a *Throughput di rete (iperf3, facoltativo)*. I dettagli sono nel registro. |
| Il server iperf3 è in esecuzione, ma nessuna connessione | Firewall sul dispositivo o intermedio; consentire la porta 5201 TCP (per UDP anche UDP). Su un PC Windows con il pulsante server, CCNetSpeedCheck propone di creare le regole. |
| *server is busy* | Sul server è già in corso un test – attendere un momento. |
| *unrecognized option --connect-timeout* | iperf3 precedente alla 3.8: impostare il timeout di connessione a 0 o aggiornare iperf3. |
| Accesso alla condivisione tramite indirizzo IP rifiutato (indirizzo *Solo IPv4/IPv6*) | Con una famiglia di indirizzi fissa la connessione usa l'indirizzo IP; Kerberos non è quindi possibile e Windows usa NTLM. Se NTLM è bloccato in rete, scegliere *Automatico* o inserire utente/password. |
| *Errore 1219* durante la connessione della condivisione | Esiste già una connessione al server con un altro utente. Misurare senza utente o rimuovere la connessione esistente (`net use \\server\condivisione /delete`). |
| *Errore 1326 / password errata* | Inserire il nome utente come `SERVER\utente` o `DOMINIO\utente`. |
| *Nessun permesso di scrittura* | Scegliere una cartella di destinazione con permesso di scrittura. |
| *Spazio libero insufficiente* | Ridurre il file di test (profilo *Rapido* o *Personalizzato*). |
| Scheda locale «sconosciuta» | Query WMI non possibile (ad es. diritti limitati, scheda VPN). L'attesa viene allora stimata – oppure impostarla esplicitamente in *Velocità attesa*. |
| Ping «nessuna risposta», iperf3 funziona | ICMP è bloccato dal firewall del dispositivo – non critico. |
| Wi-Fi: attesa ad es. «866 Mbit/s» | Windows indica la velocità radio lorda. Il Wi-Fi ne raggiunge di solito solo il 50–70 % netto; meglio scegliere un'attesa fissa. |

Per tutti i problemi aiuta il **registro** con le righe di comando esatte. Possono anche essere eseguite manualmente in un prompt dei comandi per verifica.

## 11. Compilazione e test

- **Compilazione:** aprire `CCNetSpeedCheck.au3` in SciTE e compilare con F7 (AutoIt3Wrapper). Le direttive impostano versione file, versione prodotto, descrizione, copyright, nome del prodotto, azienda e lingua 1033 nelle proprietà del file.
  - Per una nuova versione aumentare **insieme** `Res_Fileversion` e `Res_ProductVersion` e adattare `$CCNSC_VERSION_SRC` in `include\CCNSC_Globals.au3`.
  - `Res_Fileversion_AutoIncrement=y` aumenterebbe solo la versione del file; la versione del prodotto resterebbe indietro.
- **Testi delle lingue:** la fonte sono i file `lang\*.lng`. Dopo le modifiche eseguire `AutoIt3.exe _genlang.au3`; genera `include\CCNSC_LangData.au3`, che integra tutte le lingue nell'EXE. L'autotest verifica in ogni lingua chiavi mancanti e segnaposto e segnala se i dati integrati sono più vecchi dei file `.lng` (eseguire allora di nuovo `_genlang.au3`).
- **Pacchetti di rilascio:** `AutoIt3.exe _release.au3` genera i dati delle lingue, verifica (Au3Check, autotest), compila e impacchetta in `release\<versione>\`:
  - `CCNetSpeedCheck_<versione>.zip` – programma (gli strumenti di misura non sono inclusi)
  - `SHA256SUMS.txt`

  Opzioni: `/nozip`, `/nocompile`, `/notests`, `/sign="<comando con %1>"`, `/nosign`, `/out=<cartella>`. Per l'impacchettamento si usa 7-Zip, altrimenti `tar.exe` di Windows, altrimenti PowerShell.
  L'EXE viene firmato **prima** dell'impacchettamento, così ZIP e `SHA256SUMS.txt` contengono il file firmato. Il comando di firma proviene da `/sign=`, dalla variabile d'ambiente `CCNSC_SIGN` o da `_release.local.ini` (`[Release]` `Sign=<comando con %1>`, non nel repository). Senza comando lo script si ferma per consentire la firma manuale; poi verifica che sia presente una firma.
- **Controllo della sintassi:** `Au3Check.exe -d -w 1 -w 2 -w 3 -w 4 -w 5 -w 6 -w 7 CCNetSpeedCheck.au3`
- **Autotest:** `AutoIt3.exe tests\CCNSC_Tests.au3` verifica senza rete:
  - analisi di iperf3 (TCP/UDP/errori) e DiskSpd (successo/errori)
  - formattazione, valutazione e righe di comando
  - grafico, report HTML e CSV
  - funzioni di supporto per destinazione/famiglia di indirizzi e firewall
  - tutte le lingue (complete, segnaposto, dati integrati aggiornati)

  I risultati si trovano poi in `tests\output\`.
