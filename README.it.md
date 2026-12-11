# CCNetSpeedCheck

🌐 [Deutsch](README.de.md) · [English](README.md) · [Français](README.fr.md) · [Español](README.es.md) · [Italiano](README.it.md) · [Polski](README.pl.md) · [Nederlands](README.nl.md)

**Quanto è veloce davvero la connessione verso un dispositivo?**
CCNetSpeedCheck misura il throughput di rete con **iperf3** e la velocità di lettura/scrittura su condivisioni o unità con **Microsoft DiskSpd**. Verifica inoltre la latenza tramite ping. Tutti i risultati vengono confrontati graficamente con le velocità di rete comuni **10 Mbit/s, 100 Mbit/s, 1 Gbit/s, (2,5/5/7,5 Gbit/s), 10 Gbit/s e 40 Gbit/s** e valutati.

![Interfaccia](docs/images/gui_it.png)

## Funzionalità

- **Throughput di rete (iperf3, facoltativo):** upload e download separati, TCP o UDP (con jitter e perdita di pacchetti), più flussi paralleli. La fase di avvio viene ignorata; si valuta la velocità effettivamente ricevuta. La misurazione richiede un server iperf3 sul dispositivo ed è quindi disattivata per impostazione predefinita. Se nessun server è raggiungibile compare solo una nota, non un errore.
- **Una sola destinazione per tutto:** nome host, indirizzo IPv4 o IPv6; ping, iperf3 e il test della condivisione si riferiscono tutti a essa. Per i nomi host a scelta automatico, solo IPv4, solo IPv6 o entrambi in sequenza per un confronto diretto.
- **Test di condivisione/unità (DiskSpd):** scrittura/lettura sequenziale (file grandi) e scrittura/lettura casuale (IOPS 4K). Il test viene eseguito senza cache di Windows e con dati casuali contro compressione/deduplicazione. I percorsi UNC possono essere connessi temporaneamente come unità, se necessario con utente e password. Il file di test viene poi eliminato automaticamente.
- **Ping:** media/min/max e perdita di pacchetti.
- **Valutazione grafica:**
  - tachimetro con scala logaritmica (da 1 Mbit/s a 10 Gbit/s, fino a 100 Gbit/s se necessario o da impostazione)
  - grafico a barre di tutti i risultati con linee di riferimento per le velocità comuni
  - indicatore della connessione attesa
- **Valutazione:** rispetto alla *velocità attesa*. Predefinita 1 Gbit/s; in alternativa un valore fisso da 10 Mbit/s a 40 Gbit/s o automaticamente tramite la scheda di rete usata per raggiungere la destinazione. Valgono i valori netti: 1 Gbit/s ≈ 950 Mbit/s di dati utili TCP. La velocità attesa si può modificare in qualsiasi momento – anche durante o dopo la misurazione – e la valutazione si aggiorna subito.
- **Note automatiche:** ad es. forte asimmetria upload/download, molte ritrasmissioni TCP, perdita di pacchetti, condivisione molto più lenta della rete, scheda più lenta del previsto, collo di bottiglia a una velocità standard inferiore.
- **Profili:** Rapido, Standard, Approfondito o Personalizzato. La durata stimata viene mostrata in anticipo.
- **Esportazione:** report HTML (un unico file con grafico incorporato), grafico PNG, CSV e riepilogo testuale per ticket/e-mail.
- **Cronologia:** ogni misurazione viene salvata in un file CSV e può essere visualizzata di nuovo in qualsiasi momento.
- **Modalità server iperf3:** con un clic questo PC diventa il dispositivo remoto per altri computer. Il server viene eseguito in modo invisibile in background, i suoi messaggi compaiono nel registro. Prima viene verificato il firewall di Windows; se blocca, CCNetSpeedCheck propone di creare le regole adatte.
- **Riga di comando:** automatizzabile, ad es. per misurazioni di collaudo o prima/dopo con report e codice di uscita.
- **Multilingue:** tedesco, inglese, francese, spagnolo, italiano, polacco e olandese integrati. La lingua segue automaticamente Windows e può essere impostata in *Impostazioni → Lingua* o con `/lang=`. Altre lingue tramite `lang\<codice>.lng`.
- Funziona in modo **portatile** (INI accanto al programma) o con i dati in `%APPDATA%`.

## Avvio rapido

Scaricare `CCNetSpeedCheck_<versione>.zip` dalla [pagina delle release](https://github.com/citrocom/CCNetSpeedCheck/releases) ed estrarlo dove si preferisce, ad es. in `C:\Strumenti\CCNetSpeedCheck\` o su una chiavetta USB. Per motivi di licenza iperf3 e DiskSpd **non sono inclusi**: sono gratuiti e vanno copiati una sola volta (passo 1).

1. **Fornire gli strumenti**: le cartelle sono già predisposte (dettagli in [tools/README.md](tools/README.md)).
   - `tools\iperf3\`: contenuto di `iperf-<versione>-win64.zip` (`iperf3.exe` + `cygwin1.dll`) da <https://github.com/ar51an/iperf3-win-builds/releases>. È sufficiente la variante **senza** «auth».
   - `tools\diskspd\`: `diskspd.exe` da `DiskSpd.zip` (cartella `amd64`) da <https://github.com/microsoft/diskspd/releases>
2. **Misurare:** avviare CCNetSpeedCheck, inserire la destinazione (nome host, indirizzo IPv4 o IPv6) e la condivisione su di essa (ad es. `dati\test`) e fare clic su *Avvia misurazione*. Per impostazione predefinita vengono eseguiti il ping e il test della condivisione.
3. **Facoltativo – throughput di rete puro:** avviare `iperf3 -s` sul dispositivo (NAS, server Linux o secondo PC; su un PC basta il pulsante *Avvia questo PC come server iperf3*) e spuntare *Throughput di rete (iperf3, facoltativo)* in CCNetSpeedCheck.

Il [manuale](docs/Manual.it.md) dettagliato descrive tutte le impostazioni, la riga di comando e la risoluzione dei problemi. Le basi di misurazione e valutazione sono nella [Metodologia](docs/Methodology.it.md).

## Riga di comando (esempio)

```bat
CCNetSpeedCheck.exe /host=nas01 /share=dati\test /profile=quick /run /report=C:\Report\nas01.html /exit
```

Codici di uscita: `0` = OK (anche se nessun server iperf3 era raggiungibile), `1` = almeno una misurazione non riuscita, `2` = annullato, `3` = input non valido.

## Struttura del progetto e compilazione

Vedere la [versione inglese](README.md#project-structure) e il capitolo 11 del [manuale](docs/Manual.it.md#11-compilazione-e-test).

## Requisiti

- Windows 10/11 o Windows Server 2016 o successivi
- Per misurare: iperf3 (consigliato 3.8 o successivo) e DiskSpd (2.0.21 o successivo)
- Per compilare: AutoIt 3.3.16 o successivo con SciTE4AutoIt3 (AutoIt3Wrapper)

## Licenza

Copyright © 2026 Markus Debus, CITRO Computer

Questo programma è software libero sotto la **GNU General Public License v3.0 o successiva** (`GPL-3.0-or-later`). Secondo il §7(b) vale una condizione aggiuntiva: il progetto e il suo autore devono essere citati. Dettagli in [LICENSE](LICENSE) e [NOTICE](NOTICE).

iperf3 (BSD-3-Clause, ESnet/LBNL), la DLL di Cygwin (LGPL-3.0-or-later) e DiskSpd (Microsoft; codice sorgente MIT, binari secondo le condizioni di licenza Microsoft) sono programmi indipendenti. Non fanno parte di questo repository e vengono eseguiti solo come processi separati. Non sono inclusi nel pacchetto di rilascio e vengono scaricati dall'utente dalle fonti ufficiali.
