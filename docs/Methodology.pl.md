# Metodyka pomiaru

🌐 [Deutsch](Messmethodik.md) · [English](Methodology.md) · [Français](Methodology.fr.md) · [Español](Methodology.es.md) · [Italiano](Methodology.it.md) · [Polski](Methodology.pl.md) · [Nederlands](Methodology.nl.md)

Ten dokument wyjaśnia, **co** mierzy CCNetSpeedCheck, **jak** powstają wyświetlane wartości i **gdzie leżą granice** pomiaru.

## 1. Jednostki

| Jednostka | Definicja | Zastosowanie |
|---|---|---|
| Mbit/s | 1 000 000 bitów na sekundę (dziesiętnie) | wartość główna, zwyczajowa dla prędkości sieci |
| Gbit/s | 1 000 Mbit/s | od 1 000 Mbit/s |
| MB/s | 1 000 000 bajtów/s = Mbit/s ÷ 8 | wartość pomocnicza, odpowiada wskazaniu podczas kopiowania |
| MiB/s | 1 048 576 bajtów/s | surowa wartość DiskSpd; przeliczenie: MiB/s × 8,388608 = Mbit/s |
| IOPS | operacje wejścia/wyjścia na sekundę | dostęp losowy |

> Eksplorator Windows pokazuje „MB/s” w jednostkach binarnych (MiB/s). Jego wartości są więc o ok. 5 % niższe niż MB/s w CCNetSpeedCheck.

## 2. Przepustowość sieci (iperf3)

Wywołanie (przykład, profil *Standardowy*):

```
iperf3 -c <cel> -p 5201 -t 10 -O 2 -P 4 [-R] --connect-timeout 3000 -J
```

- `-t 10`: pomiar przez 10 sekund.
- `-O 2`: pierwsze 2 sekundy są odrzucane. Podczas „slow start” TCP prędkość jeszcze się nie ustabilizowała.
- `-P 4`: cztery równoległe połączenia TCP. Od ok. 1 Gbit/s pojedynczy strumień często nie osiąga limitu łącza. Przyczyną jest obciążenie jednego rdzenia CPU, rozmiar okna lub opóźnienie. Na pytanie „Jak szybko kopiuje się *jeden* plik?” można ustawić 1 strumień.
- `-R`: kierunek odwrotny. Serwer wysyła, ten PC odbiera (**pobieranie**).
- `-J`: wyjście JSON, które można niezawodnie analizować.

Przy wyborze adresu *Tylko IPv4*, *Tylko IPv6* lub *IPv4 i IPv6 kolejno* iperf3 otrzymuje bezpośrednio odpowiedni adres IP; przy *Automatycznie* przekazywana jest nazwa hosta, a adres wybiera Windows.

**Oceniana wartość:** `end.sum_received.bits_per_second`, czyli prędkość danych użytkowych, które dotarły do odbiorcy. Dodatkowo zapisywane są prędkość wysyłania (`sum_sent`) i retransmisje TCP.

**Tryb UDP** (`-u -b <prędkość>`): nadawca wysyła ze stałą prędkością bez kontroli przepływu. Wynik to:
- prędkość odbioru
- **jitter**: zmienność czasu przejścia pakietów
- **utrata pakietów** w %

UDP nadaje się do wykazania strat przy określonym obciążeniu, np. dla VoIP lub wideo. Jeśli docelowa prędkość przekracza przepustowość łącza, straty nieuchronnie rosną. Ustawiona prędkość łączna jest dzielona równo między strumienie, ponieważ iperf3 interpretuje `-b` na strumień.

## 3. Przepustowość udziału / dysku (DiskSpd)

Cztery rodzaje testów:

| Test | Parametry (domyślne) | Odpowiednik w praktyce |
|---|---|---|
| Zapis sekwencyjny | `-b1024K -o8 -t1 -s -w100` | kopiowanie dużych plików, zapis kopii zapasowych |
| Odczyt sekwencyjny | `-b1024K -o8 -t1 -s -w0` | otwieranie dużych plików, przywracanie |
| Zapis losowy | `-b4K -o32 -t4 -r -w100` | bazy danych, wiele małych plików |
| Odczyt losowy | `-b4K -o32 -t4 -r -w0` | uruchamianie programów z sieci, PST Outlooka, bazy danych |

Wspólne parametry:

- `-c<rozmiar>M` (tylko pierwszy test): tworzony jest plik testowy. DiskSpd zapisuje plik raz w całości; przez sieć trwa to przy dużych plikach odpowiednio długo.
- `-d` / `-W`: czas trwania i nieliczony czas rozgrzewki.
- `-Sh`: bez pamięci podręcznej plików Windows i z zapisem bezpośrednim (write-through). Zapis liczy się jako wykonany dopiero po potwierdzeniu przez serwer. To najuczciwszy pomiar. Bez tej opcji odczyt mierzy częściowo pamięć RAM klienta.
- `-Z<n>K`: bufor zapisu jest wypełniany losowymi danymi. W przeciwnym razie pamięć masowa z kompresją lub deduplikacją (np. ZFS, deduplikacja Windows, niektóre NAS) prawie nie zapisywałaby zer.
- `-s` / `-si`: dostęp sekwencyjny. Przy więcej niż jednym wątku używane jest `-si` (wspólne przesunięcie), aby wszystkie wątki dzieliły jeden strumień sekwencyjny, zamiast czytać plik każdy osobno od początku.
- `-L`: rejestrowanie opóźnień (średnia i odchylenie standardowe).

**Oceniane wartości:** analizowany jest pierwszy wiersz `total:` tabeli „Total IO”:

- MiB/s (przeliczone na Mbit/s)
- operacje I/O na sekundę
- średnie opóźnienie i odchylenie standardowe

### Co DiskSpd mierzy przez udział

Wartość to **wydajność end-to-end** następujących ogniw:

1. Klient: CPU, karta sieciowa, klient SMB
2. Sieć: kable, przełączniki, routery, VPN
3. Serwer: serwer SMB wraz z podpisywaniem/szyfrowaniem, program antywirusowy
4. Pamięć masowa: system plików, RAID, dyski/SSD, cache

Najwolniejsze ogniwo decyduje o wyniku. Porównanie z iperf3 pokazuje, czy wąskim gardłem jest sieć (ogniwo 2), czy reszta łańcucha.

Przy stałym wyborze adresu udział jest adresowany przez adres IP (dla IPv6 w zapisie `…ipv6-literal.net`). Windows używa wtedy NTLM zamiast Kerberos.

### Ograniczenia

- **Cache serwera:** jeśli plik testowy jest mniejszy niż wolna pamięć RAM serwera, DiskSpd po zapisie czyta częściowo z jego pamięci podręcznej. Wartość odczytu jest wtedy zawyżona. Rozwiązanie: profil *Dokładny* (16 GB) lub własny rozmiar pliku testowego.
- **Dostęp losowy** mierzy pamięć masową (IOPS, opóźnienie), a nie łącze. Dlatego nie jest oceniany względem oczekiwanego łącza i jest pokazywany w neutralnym kolorze niebieskim.
- **Dyski lokalne** (`D:\`) również można mierzyć. Porównanie z prędkościami sieci jest wtedy tylko orientacyjne.

## 4. Ping

Dla IPv4 AutoIt wysyła żądania echa ICMP co 200 ms; dla IPv6 przy każdym żądaniu używany jest `ping.exe -6` z Windows (ping AutoIt obsługuje tylko IPv4). Czas podróży w obie strony jest podawany w pełnych milisekundach, dlatego dla typowych wartości LAN pojawia się „< 1 ms”. Jeśli urządzenie docelowe blokuje ICMP, ping się nie udaje, choć połączenie działa prawidłowo.

## 5. Oczekiwane łącze

Kolejność ustalania:

1. **Ustawienie** na stronie *Pomiar* (10 Mbit/s … 40 Gbit/s), **domyślnie 1 Gbit/s**
2. **Lokalna karta sieciowa** (tylko przy *Automatycznie*): Windows ustala za pomocą `GetBestInterfaceEx` interfejs, przez który trasowany jest adres docelowy (IPv4 lub IPv6). Jego wynegocjowana prędkość pochodzi z WMI (`Win32_NetworkAdapter.Speed`).
3. **Szacunek:** najmniejsza prędkość standardowa, której wartość netto obejmuje najlepszy wynik

Lokalna karta mówi coś tylko o **pierwszym odcinku** trasy. Jeśli dalej występuje wolniejszy odcinek (przełącznik 100 Mbit, most Wi-Fi, VPN), ocena „Słabo” jest właśnie pożądaną wskazówką.

## 6. Ocena i poziom

```
oczekiwanie netto = oczekiwane łącze × wydajność TCP (domyślnie 95 %)
udział            = wynik ÷ oczekiwanie netto
```

| Udział | Poziom |
|---|---|
| ≥ 85 % | Bardzo dobrze |
| ≥ 60 % | Dobrze |
| ≥ 35 % | Przeciętnie |
| poniżej | Słabo |

Progi można konfigurować.

**Poziom:** prędkość standardowa uznawana jest za „osiągniętą”, jeśli wynik stanowi co najmniej 85 % jej wartości netto. Dodatkowo podawany jest procent następnego wyższego poziomu, np. „Osiągnięto Gigabit Ethernet – 40 % z 2,5 Gbit/s”.

### Skąd 95 %

Przy MTU 1500 ramka Ethernet przenosi 1460 bajtów danych TCP (1500 − 20 IP − 20 TCP). Windows domyślnie nie używa znaczników czasu TCP. Na kablu ramka zajmuje 1538 bajtów:

- preambuła 8 bajtów
- nagłówek 14 bajtów
- dane 1500 bajtów
- FCS 4 bajty
- odstęp między ramkami 12 bajtów

1460 / 1538 ≈ 94,9 % – czyli ok. 949 Mbit/s przy 1 Gbit/s. To najwyższa wartość, jaką udział Windows lub iperf3 w Windows może osiągnąć w sieci gigabitowej. Ze znacznikami czasu TCP (np. Linux ↔ Linux) jest to 1448 bajtów, czyli ≈ 94,1 % lub 941 Mbit/s. Wyniki, które z powodu tolerancji pomiaru nieznacznie przekraczają obliczone maksimum, są pokazywane jako 100 % do poziomu 105 %. Przy ramkach jumbo (MTU 9000) wartość rośnie do ok. 99 %. Należy wtedy dostosować wydajność TCP w ustawieniach.

## 7. Automatyczne wskazówki

| Wskazówka | Warunek |
|---|---|
| Wykryto wąskie gardło (pokazywane jako pierwsze) | najlepsza wartość < 85 % oczekiwania netto, ale 85–108 % wartości netto niższego poziomu standardowego – np. karta 10 Gbit/s, ale port przełącznika lub urządzenie zdalne 1 Gbit/s. „Znacznie poniżej oczekiwań” jest wtedy pomijane. |
| iperf3 nie zmierzono | brak osiągalnego serwera iperf3 lub brak iperf3.exe – wskazówka, nie błąd |
| Pomiar nieudany | co najmniej jeden test bez wyniku (bez „nie zmierzono”) |
| Karta wolniejsza niż ustawienie | stałe oczekiwanie > wynegocjowana prędkość karty |
| Znacznie poniżej oczekiwań | najlepsza wartość < próg „Przeciętnie” |
| Powyżej oczekiwań | najlepsza wartość > 110 % (oczekiwanie prawdopodobnie za niskie) |
| Asymetria | wysyłanie i pobieranie różnią się o > 30 % |
| Retransmisje | > 1 000 retransmisji TCP w jednym przebiegu |
| Utrata UDP | > 1 % |
| Utrata pingów | > 0 % |
| Wolny udział | najlepsza wartość udziału < 50 % najlepszej wartości sieci |
