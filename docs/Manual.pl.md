# CCNetSpeedCheck – Podręcznik

Wersja 1.1.0 · © 2026 Markus Debus, CITRO Computer

🌐 [Deutsch](Handbuch.md) · [English](Manual.md) · [Français](Manual.fr.md) · [Español](Manual.es.md) · [Italiano](Manual.it.md) · [Polski](Manual.pl.md) · [Nederlands](Manual.nl.md)

## Spis treści

1. [Przegląd](#1-przegląd)
2. [Instalacja](#2-instalacja)
3. [Przygotowanie urządzenia zdalnego (serwer iperf3)](#3-przygotowanie-urządzenia-zdalnego-serwer-iperf3)
4. [Obsługa](#4-obsługa)
5. [Ustawienia w szczegółach](#5-ustawienia-w-szczegółach)
6. [Interpretacja wyników](#6-interpretacja-wyników)
7. [Eksport, historia i dziennik](#7-eksport-historia-i-dziennik)
8. [Wiersz poleceń i automatyzacja](#8-wiersz-poleceń-i-automatyzacja)
9. [Pliki i lokalizacje](#9-pliki-i-lokalizacje)
10. [Rozwiązywanie problemów](#10-rozwiązywanie-problemów)
11. [Kompilacja i testy](#11-kompilacja-i-testy)

---

## 1. Przegląd

CCNetSpeedCheck odpowiada na dwa typowe pytania z codziennej pracy IT:

- **„Jak szybka jest sieć między tym PC a urządzeniem?”**
  Mierzy się ją za pomocą iperf3, niezależnie od dysków.
- **„Jak szybko mogę zapisywać na udziale i z niego czytać?”**
  Tutaj DiskSpd mierzy połączenie sieci, protokołu SMB i pamięci masowej serwera.

Dodatkowo mierzone jest opóźnienie za pomocą pingu. Wyniki są porównywane z typowymi prędkościami Ethernet i oceniane względem oczekiwanego łącza.

> **Wskazówka:** dopiero oba pomiary razem pokazują, gdzie jest wąskie gardło. Jeśli sieć jest szybka, a udział wolny, problem leży po stronie serwera, konfiguracji SMB lub programu antywirusowego. Jeśli oba są wolne, winna jest sieć.

## 2. Instalacja

CCNetSpeedCheck nie wymaga instalacji:

1. Rozpakuj pakiet i skopiuj folder w dowolne miejsce, np. `C:\Narzedzia\CCNetSpeedCheck\` lub na pendrive. Ze względów licencyjnych iperf3 i DiskSpd nie są dołączone.
2. Pobierz narzędzia jednorazowo i umieść je w przygotowanych podfolderach:

   | Narzędzie | Folder | Źródło | Wymagane pliki |
   |---|---|---|---|
   | iperf3 | `tools\iperf3\` | <https://github.com/ar51an/iperf3-win-builds/releases> | cała zawartość `iperf-<wersja>-win64.zip`: `iperf3.exe`, `cygwin1.dll` |
   | DiskSpd | `tools\diskspd\` | <https://github.com/microsoft/diskspd/releases> | `diskspd.exe` z folderu `amd64` (lub `x86`/`ARM64`) albo całe rozpakowane archiwum |

   **Która kompilacja iperf3?** Dla CCNetSpeedCheck zawsze wystarczy wariant **bez „auth”** (`…-win64.zip`).
   - Warianty *auth* zawierają OpenSSL do opcjonalnego uwierzytelniania iperf3. CCNetSpeedCheck z niego nie korzysta.
   - W *static-auth* OpenSSL jest wbudowany w EXE; w *dynamic-auth* występuje jako dodatkowe biblioteki DLL, które również trzeba skopiować.
   - Wariant *win7* jest przeznaczony tylko dla Windows 7 / Server 2008 R2.
   - Kompilacje z iperf.fr są przestarzałe (3.1.3 z 2016 r.) i nie znają np. `--connect-timeout`.

   Więcej w [tools/README.md](../tools/README.md).

   **Kolejność wyszukiwania:**
   1. ścieżka z *Ustawienia → Programy*
   2. **`tools\iperf3\iperf3.exe`** lub **`tools\diskspd\diskspd.exe`**
   3. `tools\diskspd\amd64\diskspd.exe` (wybierana jest pasująca architektura)
   4. nadal obsługiwane: `tools\`, `tools\amd64\`, folder programu, `..\tools\`, folder roboczy
   5. wszystkie foldery w `PATH`
3. Opcjonalnie **przenośnie**: umieść obok programu plik `CCNetSpeedCheck.ini` (może być pusty). Ustawienia, historia i dziennik są wtedy zapisywane w folderze programu zamiast w `%APPDATA%`.

Za pomocą *Ustawienia → Programy → Sprawdź wersję* można sprawdzić, czy każde narzędzie zostało znalezione i się uruchamia.

## 3. Przygotowanie urządzenia zdalnego (serwer iperf3)

Pomiar iperf3 jest **opcjonalny** i domyślnie wyłączony. Wymaga serwera iperf3 na urządzeniu docelowym, który domyślnie nasłuchuje na porcie TCP/UDP 5201. Do prostych testów udziałów nie jest potrzebny: test DiskSpd mierzy przepustowość na całej trasie. iperf3 przydaje się, aby osobno ocenić sieć i pamięć masową.

Jeśli iperf3 jest zaznaczony, ale żaden serwer nie jest osiągalny, **nie jest to błąd**. Wiersze *Wysyłanie/Pobieranie* są pokazywane na szaro jako „nie zmierzono”, przyczyna pojawia się w *Wskazówkach*, a ping i testy udziału przebiegają normalnie. Nie ma to wpływu na kod wyjścia.

| Urządzenie | Postępowanie |
|---|---|
| **PC/serwer Windows** | Uruchom tam również CCNetSpeedCheck → przycisk *Uruchom ten PC jako serwer iperf3* w prawym górnym rogu nagłówka. Ponowne kliknięcie zatrzymuje serwer. Alternatywnie uruchom `iperf3.exe -s` w wierszu poleceń. |
| **Linux** | `apt install iperf3` lub `dnf install iperf3`, następnie `iperf3 -s`. Do pracy ciągłej: `systemctl enable --now iperf3`, jeśli dystrybucja dostarcza jednostkę. |
| **Synology / QNAP** | Przez SSH, jeśli iperf3 jest dostępny (pakiet społeczności Synology, Entware), lub jako kontener Docker, np. `networkstatic/iperf3 -s`. |
| **Router / zapora** | Wiele systemów (OPNsense, pfSense, MikroTik z kontenerami) oferuje iperf3 jako pakiet. |

**Zapora:** połączenia przychodzące na port 5201 muszą być dozwolone. Przy uruchamianiu serwera przyciskiem CCNetSpeedCheck sprawdza Zaporę systemu Windows. Jeśli blokuje, program proponuje utworzenie odpowiednich reguł (TCP i UDP na porcie iperf3, tylko dla `iperf3.exe`; Windows prosi o uprawnienia administratora przez UAC). Serwer działa niewidocznie w tle; jego komunikaty (połączenia, wyniki, błędy) pojawiają się na stronie *Dziennik*. Zapory innych producentów nie są sprawdzane. Ręcznie, jako administrator:

```bat
netsh advfirewall firewall add rule name="iperf3 TCP" dir=in action=allow protocol=TCP localport=5201
netsh advfirewall firewall add rule name="iperf3 UDP" dir=in action=allow protocol=UDP localport=5201
```

> Serwer iperf3 obsługuje jednocześnie tylko **jeden** test. Jeśli trwa inny pomiar, odpowiada „server is busy”.

## 4. Obsługa

### 4.1 Strona „Pomiar”

**Cel**

| Pole | Znaczenie |
|---|---|
| *Cel* | Nazwa hosta, adres IPv4 lub IPv6 urządzenia (np. `wnas`, `192.168.118.118`, `2001:db8::5`, także `[fe80::1%12]`). **Ping, iperf3 i test udziału odnoszą się do tego celu.** Ostatnio używane cele są na liście. |
| *Adres* | Do wyboru tylko dla nazw hostów (dla adresu IP rodzina jest ustalona): **Automatycznie** – Windows wybiera adres jak przy zwykłym kopiowaniu (domyślnie); **Tylko IPv4** lub **Tylko IPv6** – pomiar używa tego adresu IP; **IPv4 i IPv6 kolejno** – wszystkie pomiary są wykonywane raz dla każdej rodziny adresów, a wyniki pojawiają się obok siebie (oznaczone „v4”/„v6”). Jeśli cel ma tylko jedną rodzinę adresów, mierzona jest tylko ona. |
| *Sprawdź* | Szybkie sprawdzenie bez pomiaru: rozpoznawanie nazwy, ping, lokalna karta z prędkością łącza, osiągalność portu iperf3 i ścieżki. Okno oczekiwania pokazuje bieżący krok. Przy nieosiągalnych celach sprawdzanie może trwać do ok. 30 sekund. *Anuluj* działa po zakończeniu bieżącego kroku. |
| *Przepustowość sieci (iperf3, opcja)* / *Port* | Włącza pomiar iperf3. Port musi być zgodny z serwerem. |
| *Mierz udział na celu (DiskSpd)* | Włącza pomiar DiskSpd. Podaj tylko **udział** z opcjonalnym podfolderem, np. `dane\speedtest`; mierzone jest `\\<cel>\dane\speedtest` (dla IPv6 w zapisie `…ipv6-literal.net`). Wklejona ścieżka `\\<cel>\…` jest automatycznie dzielona; jeśli wskazuje inny serwer, pojawia się komunikat. Ścieżka lokalna, np. `D:\Test`, mierzy zamiast tego dysk tego PC. W folderze docelowym wymagane jest prawo zapisu. |
| *Użytkownik / Hasło* | Opcjonalnie dla udziałów z własnym logowaniem (np. `NAS\admin`). Puste = bieżące logowanie Windows. Hasło **nie** jest zapisywane. |

**Zakres**

- *Ping / opóźnienie*: Tak lub Nie
- *Profil*:

  | Profil | iperf3 na kierunek | DiskSpd na test | Plik testowy | Pingi |
  |---|---|---|---|---|
  | Szybki | 5 s (+1 s pominięta) | 10 s (+2 s rozgrzewki) | 1 GB | 5 |
  | Standardowy | 10 s (+2 s) | 20 s (+5 s) | 4 GB | 10 |
  | Dokładny | 30 s (+3 s) | 60 s (+10 s) | 16 GB | 30 |
  | Własny | wartości z *Ustawień* | | | |

  Wszystkie pozostałe parametry (strumienie, rozmiary bloków, testy …) zawsze pochodzą z ustawień.

Pod profilem wyświetlany jest zakres i **szacowany czas trwania**.

**Przebieg**

*Rozpocznij pomiar* wykonuje kolejno wszystkie wybrane kroki. Przycisk jest natychmiast blokowany. Wyświetlane są pasek postępu, bieżący krok oraz czas, który upłynął i pozostał. Wykres aktualizuje się po każdym kroku. *Anuluj* natychmiast przerywa bieżący test. Plik testowy i tak jest usuwany, a tymczasowo podłączony dysk – odłączany.

Kolejność kroków (przy *IPv4 i IPv6 kolejno* – dla każdej rodziny adresów):
1. Rozpoznanie celu, ustalenie lokalnej karty
2. Ping
3. Wysyłanie iperf3, następnie pobieranie iperf3
4. Przygotowanie udziału:
   - w razie potrzeby podłączenie dysku
   - sprawdzenie folderu, wolnego miejsca i prawa zapisu
5. DiskSpd: zapis sekwencyjny (tworzy plik testowy), odczyt sekwencyjny, zapis losowy, odczyt losowy
6. Usunięcie pliku testowego, odłączenie dysku

Jeśli połączenie iperf3 się nie powiedzie, drugi kierunek jest pomijany. Jeśli nie można utworzyć pliku testowego, pozostałe testy DiskSpd również są pomijane. Dzięki temu nie traci się czasu.

### 4.2 Wykres

- **Oczekiwane łącze (w prawym górnym rogu nagłówka wykresu):** punkt odniesienia dla oceny, domyślnie **1 Gbit/s**. Można wybrać od 10 Mbit/s do 40 Gbit/s lub *Automatycznie*. *Automatycznie* używa prędkości łącza lokalnej karty, przez którą osiągany jest cel. Jeśli nie można jej ustalić, jest szacowana. Można je zmienić w dowolnej chwili – przed pomiarem, w jego trakcie lub po nim, także dla pomiaru wczytanego z historii. Ocena, wykres, wskazówki i eksporty są od razu przeliczane.
- **Nagłówek:** cel, adres IP, czas, lokalna karta, oczekiwane łącze (ze źródłem) i udział.
- **Wskaźnik:** najlepsza przepustowość pomiaru. Wartości sieciowe mają pierwszeństwo, w przeciwnym razie używana jest najlepsza wartość sekwencyjna udziału. Skala jest logarytmiczna (1 M … 10 G). Niebieski trójkąt oznacza oczekiwane łącze. Bez wartości wskazówka spoczywa wyszarzona na początku skali.
- **Ocena:**
  - poziom i udział w oczekiwaniu
  - osiągnięty poziom (np. „Osiągnięto Gigabit Ethernet – 40 % z 2,5 Gbit/s”)
  - wysyłanie/pobieranie, ping
  - automatyczne wskazówki
- **Słupki porównawcze:** wszystkie przepustowości w skali logarytmicznej. Linie przerywane oznaczają 10 Mbit/s, 100 Mbit/s, 1 Gbit/s, opcjonalnie 2,5/5/7,5 Gbit/s, 10 Gbit/s oraz – gdy skala sięga 100 Gbit/s – 40 Gbit/s. Jeśli etykiety są zbyt blisko siebie, jedna przechodzi do drugiego wiersza lub jest pomijana; linia pozostaje. Niebieska linia oznacza oczekiwane łącze. Po prawej znajdują się Mbit/s, MB/s i procent; dla dostępu losowego IOPS i opóźnienie.

Kolor słupka pokazuje ocenę (zob. [rozdział 6](#6-interpretacja-wyników)). Dostęp losowy jest neutralnie niebieski. Wyniki DiskSpd mają nazwy „Udział: …” (lub „Dysk: …” dla ścieżki lokalnej).

## 5. Ustawienia w szczegółach

Wszystkie zmiany obowiązują od razu dla następnego pomiaru. Są zapisywane automatycznie przy zamykaniu. *Zapisz ustawienia* zapisuje je natychmiast, *Odrzuć zmiany* wczytuje zapisany stan, *Domyślne* przywraca wszystko oprócz celów, ścieżek programów i języka.

### 5.1 iperf3

| Ustawienie | Domyślnie | Objaśnienie |
|---|---|---|
| Czas na kierunek | 10 s | `-t`; działa tylko w profilu *Własny* |
| Pomiń rozruch | 2 s | `-O`; w przeciwnym razie „slow start” TCP zniekształca krótkie pomiary |
| Strumienie równoległe | 4 | `-P`; od 1 Gbit/s pojedynczy strumień często nie wypełnia łącza (CPU, rozmiar okna). 1 strumień daje wrażenie „kopiowania jednego pliku”. |
| Kierunki | Wysyłanie + pobieranie | Wysyłanie = ten PC wysyła; pobieranie = urządzenie wysyła (`-R`) |
| Protokół | TCP | UDP wysyła ze stałą prędkością i podaje jitter oraz utratę pakietów |
| UDP Mbit/s | 1000 | **łączna** prędkość docelowa; dzielona między strumienie (`-b` na strumień) |
| Rozmiar okna TCP | puste | `-w`, np. `1M` przy dużych opóźnieniach (WAN/VPN) |
| Limit czasu połączenia | 3000 ms | `--connect-timeout` (iperf3 3.8 lub nowszy); 0 dla starszych wersji |
| Dodatkowe parametry | – | dołączane bez zmian, np. `-Z` (zero copy), `-l 64K` |

Wersja IP wynika z wyboru *Adres* na stronie *Pomiar*.

### 5.2 DiskSpd

| Ustawienie | Domyślnie | Objaśnienie |
|---|---|---|
| Rozmiar pliku testowego | 4096 MB | profil *Własny*. Powinien być znacznie **większy niż pamięć RAM serwera**. W przeciwnym razie test odczytu mierzy cache RAM serwera. |
| Czas na test | 20 s | `-d` |
| Rozgrzewka | 5 s | `-W`, nie jest liczona |
| Cache | Bez cache + zapis bezpośredni (`-Sh`) | `-Sh`: realistycznie, każdy zapis musi zostać potwierdzony przez serwer. `-Su`: wyłączony jest tylko lokalny cache Windows. *Z cache*: często daje nierealistycznie wysokie wartości. |
| Sekwencyjnie: blok / kolejka / wątki | 1024 KB / 8 / 1 | typowe kopiowanie dużych plików (`-s`; przy więcej niż jednym wątku `-si`, aby wątki dzieliły jeden strumień sekwencyjny) |
| Losowo: blok / kolejka / wątki | 4 KB / 32 / 4 | wiele małych dostępów, np. baza danych lub PST Outlooka (`-r`) |
| Testy | Zapis sekw., odczyt sekw., odczyt losowy | Zapis losowy jest opcjonalny, bo mocno obciąża pamięć masową |
| Zapisuj dane losowe | wł. | `-Z`; zapobiega zawyżonym wartościom przy kompresji/deduplikacji |
| Usuń plik testowy | wł. | Wyłącz, gdy kilka pomiarów następuje po sobie. Plik jest wtedy tworzony ponownie następnym razem. |
| Podłącz ścieżkę UNC jako dysk | wył. | Wył. (domyślnie): DiskSpd mierzy bezpośrednio przez ścieżkę UNC; przy użytkowniku/haśle tworzone jest połączenie bez litery dysku, a potem usuwane. Wł.: `\\serwer\udział` jest tymczasowo przypisywany do wolnej litery i potem odłączany – zwykle niepotrzebne. |
| Dodatkowe parametry | – | np. `-D500` (statystyki co 500 ms), `-g100M` (ograniczenie) |

> **Uwaga dotycząca bezpieczeństwa:** plik testowy nazywa się `CCNSC_<nazwa komputera>_test.dat`. Usuwany jest tylko ten jeden plik; inne pliki w folderze docelowym nie są zmieniane. Mimo to folder docelowy powinien być przeznaczony do testów (np. `\\serwer\dane\_speedtest`).

### 5.3 Ping i ogólne

| Ustawienie | Domyślnie | Objaśnienie |
|---|---|---|
| Liczba pingów | 10 | profil *Własny* |
| Limit czasu pingu | 1000 ms | |
| Automatycznie zapisuj wyniki w historii | wł. | |
| Otwórz raport HTML po zapisaniu | wł. | |
| Linie odniesienia 2,5/5/7,5 Gbit/s | wł. | poziomy multi-gig na wykresie, w tekście poziomu i tabeli porównawczej |
| Skala wykresu do | Automatycznie | *Automatycznie*: do 10 Gbit/s, do 100 Gbit/s przy wyższych wartościach lub oczekiwaniu. *10 Gbit/s*: stała skala. *100 Gbit/s*: linia 40 Gbit/s zawsze widoczna, niższe zakresy nieco ściśnięte. |
| CSV z przecinkiem dziesiętnym | wł. | dla polskiego/niemieckiego Excela; wył. = kropka dziesiętna |
| Język | Automatycznie | na dole strony *Ustawienia*, zob. 5.5 |

### 5.4 Ocena

| Ustawienie | Domyślnie |
|---|---|
| „Bardzo dobrze” od | 85 % oczekiwania netto |
| „Dobrze” od | 60 % |
| „Przeciętnie” od | 35 %, poniżej „Słabo” |
| Wydajność TCP netto | 95 % wartości nominalnej |

### 5.5 Język

CCNetSpeedCheck jest wielojęzyczny. Wbudowane są: **niemiecki, angielski, francuski, hiszpański, włoski, polski** i **niderlandzki**.

- **Automatycznie (domyślnie):** używany jest język wyświetlania Windows. Dla języków bez tłumaczenia pojawia się interfejs angielski.
- **Ustawienie ręczne:** *Ustawienia → Język / Language*. Zmiana jest zapisywana i działa po ponownym uruchomieniu; CCNetSpeedCheck od razu proponuje restart.
- **Wiersz poleceń:** `/lang=de|en|fr|es|it|pl|nl|auto` (również zapisywane).
- **INI:** `[General] Language=auto|de|en|fr|es|it|pl|nl`

Język określa też format liczb i dat w interfejsie, raporcie i podsumowaniu tekstowym (np. polski `1 234,5` / `06.12.2026`, angielski `1,234.5` / `2026-12-06`). Separator dziesiętny w CSV nadal jest sterowany opcją *CSV z przecinkiem dziesiętnym*. *Otwórz podręcznik* pokazuje podręcznik w języku interfejsu; jeśli pliku brak obok programu, otwierana jest wersja w serwisie GitHub.

**Dodanie kolejnego języka:** skopiuj `lang\templates\en.lng` jako `lang\<kod>.lng` (np. `lang\pt.lng`) obok programu i dostosuj:

```
@Code=pt
@Name=Português
@LangIds=16            podstawowy identyfikator języka Windows (hex), kilka oddzielonych przecinkami
@Decimal=,
@Thousands=.           (spacje są dozwolone)
@DateFormat=dd/MM/yyyy
ui.tab.measure=Medição
…
```

`%1`, `%2` … to symbole zastępcze, `\n` to podział wiersza. Brakujące wpisy są wyświetlane po angielsku. Plik `.lng` wbudowanego języka w `lang\` zastępuje pojedyncze wbudowane teksty. Zapisz plik w UTF-8. Tłumaczenia są mile widziane w projekcie.

Zapisane już wpisy historii zachowują etykiety w języku, w którym je zmierzono.

## 6. Interpretacja wyników

### 6.1 Netto zamiast brutto

Łącze gigabitowe nigdy nie przesyła 1000 Mbit/s **danych użytkowych**. Ramki Ethernet, preambuła, odstępy między ramkami oraz nagłówki IP i TCP kosztują przy MTU 1500 ok. 5 %. W Windows (bez znaczników czasu TCP) możliwe jest więc maksymalnie ok. **950 Mbit/s ≈ 119 MB/s**. CCNetSpeedCheck ocenia względem tej wartości netto (wydajność TCP netto 95 %). Jeśli pomiar osiąga 950 Mbit/s, pokazuje „100 % – Bardzo dobrze”. Wartości do 105 % są traktowane jako tolerancja pomiaru i pokazywane jako 100 %; dopiero powyżej pojawia się rzeczywisty udział ze wskazówką, że oczekiwanie jest prawdopodobnie za niskie.

| Nominalnie | TCP netto ≈ | ≈ MB/s |
|---|---|---|
| 10 Mbit/s | 9,5 Mbit/s | 1,2 |
| 100 Mbit/s | 95 Mbit/s | 11,9 |
| 1 Gbit/s | 950 Mbit/s | 119 |
| 2,5 Gbit/s | 2,38 Gbit/s | 297 |
| 5 Gbit/s | 4,75 Gbit/s | 594 |
| 7,5 Gbit/s | 7,13 Gbit/s | 891 |
| 10 Gbit/s | 9,5 Gbit/s | 1 188 |
| 40 Gbit/s | 38 Gbit/s | 4 750 |

### 6.2 Poziomy oceny

| Kolor | Poziom | Znaczenie |
|---|---|---|
| 🟢 zielony | Bardzo dobrze (≥ 85 %) | Łącze jest praktycznie w pełni wykorzystane. |
| 🟢 jasnozielony | Dobrze (≥ 60 %) | w porządku, niewielkie rezerwy |
| 🟡 żółty | Przeciętnie (≥ 35 %) | wyraźnie poniżej możliwości |
| 🔴 czerwony | Słabo (< 35 %) | wyraźny problem |
| 🔵 niebieski | bez oceny | dostęp losowy (IOPS) – zależy od pamięci masowej, nie od łącza |

Ping jest oceniany osobno:

| Średni ping | Poziom |
|---|---|
| ≤ 1 ms bez strat | bardzo dobrze (LAN) |
| ≤ 5 ms | dobrze |
| ≤ 30 ms | przeciętnie (WAN/VPN) |
| powyżej lub ≥ 5 % strat | słabo |

### 6.3 Typowe obrazy

| Obserwacja | Możliwa przyczyna |
|---|---|
| ≈ 950 Mbit/s przy karcie 10 Gbit/s („Słabo”, wskazówka „odpowiada niemal dokładnie 1 Gbit/s”) | Odcinek trasy działa tylko z prędkością 1 Gbit/s: port/uplink przełącznika, urządzenie zdalne (NAS) lub jego karta sieciowa. Jeśli tak ma być, wybierz 1 Gbit/s jako *Oczekiwane łącze*; ocena odbywa się wtedy względem tej trasy. |
| ≈ 95 Mbit/s zamiast 950 Mbit/s | Port lub kabel wynegocjował tylko 100 Mbit/s (uszkodzone żyły, stary przełącznik, oszczędzanie energii) |
| Wysyłanie ≠ pobieranie (> 30 %) | Niezgodność dupleksu, sterownik/offloading, Wi-Fi, obciążenie CPU po jednej stronie |
| Wiele retransmisji | Utrata pakietów: kabel, bufory przełącznika, problemy z MTU, przeciążona trasa |
| Sieć szybka, udział wolny | Pamięć masowa (HDD/RAID), podpisywanie/szyfrowanie SMB, antywirus, obciążony serwer |
| Odczyt szybszy niż to możliwe (np. 3 Gbit/s przez 1 Gbit/s) | Plik testowy mniejszy niż cache serwera – zwiększ plik testowy |
| Zapis znacznie wolniejszy niż odczyt | Zapis bezpośredni (`-Sh`) na pamięci bez cache zapisu, RAID z parzystością, dyski SMR |
| Wartości mocno się wahają | Wi-Fi, równoległe obciążenie, oszczędzanie energii – mierz kilka razy, profil *Dokładny* |

Więcej informacji: [Metodyka](Methodology.pl.md).

## 7. Eksport, historia i dziennik

- **Raport HTML:** jeden plik z danymi kluczowymi, wykresem (osadzonym), tabelą wyników, wskazówkami, tabelą porównawczą i parametrami pomiaru (tylko faktycznie użytych narzędzi) wraz z wierszami poleceń. Nadaje się do archiwizacji, drukowania i wysyłania.
- **Wykres jako PNG:** wykres w rozdzielczości 980 × 700 pikseli
- **Kopiuj tekst:** zwięzłe podsumowanie do zgłoszeń/e-maili
- **Eksportuj CSV:** wszystkie wartości bieżącego pomiaru
- **Historia:** każdy zakończony pomiar jest dopisywany do `CCNetSpeedCheck_Verlauf.csv`.
  - *Pokaż pomiar* (lub dwukrotne kliknięcie) wczytuje wcześniejszy pomiar z powrotem do wykresu. Można go potem ponownie wyeksportować.
  - *Otwórz CSV* otwiera plik, np. w Excelu do porównań przed/po.
- **Dziennik:** każdy krok z godziną, dokładnymi wierszami poleceń i opcjonalnie pełnymi surowymi danymi z iperf3/DiskSpd. Może być dodatkowo zapisywany do `CCNetSpeedCheck.log`. **Ctrl+A** zaznacza cały dziennik, np. aby skopiować go do zgłoszenia. Tutaj pojawiają się też komunikaty uruchomionego serwera iperf3.

## 8. Wiersz poleceń i automatyzacja

```
CCNetSpeedCheck.exe [opcje]

/host=<nazwa|IP>      Cel: nazwa hosta, adres IPv4 lub IPv6
/share=<ścieżka>      Udział na celu (np. dane\test) lub ścieżka lokalna (włącza DiskSpd)
/ip=<auto|4|6|both>   Adres dla nazw hostów (both = IPv4 i IPv6 kolejno)
/user=<użytkownik>    Użytkownik udziału
/pass=<hasło>         Hasło (uwaga: widoczne na liście procesów)
/port=<n>             Port iperf3
/profile=<quick|standard|thorough|custom>
/expected=<Mbit/s>    Oczekiwane łącze (0 = automatycznie)
/lang=<auto|de|en|fr|es|it|pl|nl>   Język interfejsu (zapisywany)
/ping /noping  /iperf /noiperf  /disk /nodisk  /tcp /udp
/run                  Rozpocznij pomiar natychmiast
/report=<plik.html>   Zapisz raport HTML po pomiarze
/csv=<plik.csv>       Dopisz wyniki do pliku CSV (w razie potrzeby zostanie utworzony)
/exit                 Zakończ po pomiarze (tylko razem z /run)
/?                    Pokaż pomoc
```

**Kody wyjścia:**

| Kod | Znaczenie |
|---|---|
| 0 | wszystko OK |
| 1 | co najmniej jeden pomiar nieudany (nieosiągalny serwer iperf3 się nie liczy) |
| 2 | anulowano |
| 3 | nieprawidłowe dane wejściowe |

Wartości z wiersza poleceń są zapisywane jako „ostatnio używane”, podobnie jak wpisy w interfejsie.

Przykład pomiaru odbiorczego kilku lokalizacji za pomocą pliku wsadowego:

```bat
@echo off
setlocal enabledelayedexpansion
for %%H in (nas-centrala nas-oddzial1 nas-oddzial2) do (
  start /wait "" CCNetSpeedCheck.exe /host=%%H /share=speedtest /profile=standard /run ^
        /report=C:\Odbior\%%H.html /csv=C:\Odbior\wszystkie.csv /exit
  echo %%H: kod wyjscia !errorlevel!
)
```

## 9. Pliki i lokalizacje

| Plik | Lokalizacja (domyślnie) | Lokalizacja (przenośnie) |
|---|---|---|
| Ustawienia `CCNetSpeedCheck.ini` | `%APPDATA%\CITRO Computer\CCNetSpeedCheck\` | folder programu |
| Historia `CCNetSpeedCheck_Verlauf.csv` | jak wyżej | folder programu |
| Dziennik `CCNetSpeedCheck.log` (opcjonalnie) | jak wyżej | folder programu |
| Plik testowy `CCNSC_<PC>_test.dat` | w wybranym folderze docelowym (tylko podczas pomiaru) | |
| Dodatkowe języki `lang\<kod>.lng` | folder programu | folder programu |

`CCNetSpeedCheck.ini.example` pokazuje wszystkie klucze z wartościami domyślnymi.

## 10. Rozwiązywanie problemów

| Komunikat / objaw | Rozwiązanie |
|---|---|
| *Nie znaleziono iperf3.exe* | Skopiuj pliki do `tools\iperf3\` (lub `diskspd.exe` do `tools\diskspd\`) albo podaj ścieżkę w ustawieniach; sprawdź przyciskiem *Sprawdź wersję*. |
| *Sprawdź wersję* nie pokazuje wyniku | Brakuje biblioteki DLL obok `iperf3.exe`: `cygwin1.dll`, przy *dynamic-auth* także bibliotek OpenSSL. Skopiuj całą zawartość archiwum. |
| Wskazówka *Brak osiągalnego serwera iperf3 …* | To nie błąd: na urządzeniu nie działa `iperf3 -s` (lub inny port, albo blokuje zapora). Uruchom tam iperf3 lub odznacz *Przepustowość sieci (iperf3, opcja)*. Szczegóły w dzienniku. |
| Serwer iperf3 działa, mimo to brak połączenia | Zapora na urządzeniu lub po drodze; zezwól na port 5201 TCP (przy UDP także UDP). Na PC z Windows z przyciskiem serwera CCNetSpeedCheck proponuje utworzenie reguł. |
| *server is busy* | Na serwerze trwa już test – chwilę poczekaj. |
| *unrecognized option --connect-timeout* | iperf3 starszy niż 3.8: ustaw limit czasu połączenia na 0 lub zaktualizuj iperf3. |
| Dostęp do udziału przez adres IP odrzucony (adres *Tylko IPv4/IPv6*) | Przy stałej rodzinie adresów połączenie używa adresu IP; Kerberos nie jest wtedy możliwy i Windows używa NTLM. Jeśli NTLM jest zablokowany w sieci, wybierz *Automatycznie* lub podaj użytkownika/hasło. |
| *Błąd 1219* przy podłączaniu udziału | Istnieje już połączenie z serwerem jako inny użytkownik. Mierz bez użytkownika lub usuń istniejące połączenie (`net use \\serwer\udział /delete`). |
| *Błąd 1326 / nieprawidłowe hasło* | Podaj nazwę użytkownika jako `SERWER\użytkownik` lub `DOMENA\użytkownik`. |
| *Brak prawa zapisu* | Wybierz folder docelowy z prawem zapisu. |
| *Za mało wolnego miejsca* | Zmniejsz plik testowy (profil *Szybki* lub *Własny*). |
| Lokalna karta „nieznana” | Zapytanie WMI niemożliwe (np. ograniczone uprawnienia, karta VPN). Oczekiwanie jest wtedy szacowane – lub ustaw je jawnie w *Oczekiwane łącze*. |
| Ping „brak odpowiedzi”, iperf3 działa | ICMP jest blokowany przez zaporę urządzenia – bez znaczenia. |
| Wi-Fi: oczekiwanie np. „866 Mbit/s” | Windows podaje brutto prędkość radiową. Wi-Fi osiąga zwykle tylko 50–70 % tej wartości netto; lepiej wybrać stałe oczekiwanie. |

Przy wszystkich problemach pomaga **dziennik** z dokładnymi wierszami poleceń. Można je też uruchomić ręcznie w wierszu poleceń w celu porównania.

## 11. Kompilacja i testy

- **Kompilacja:** otwórz `CCNetSpeedCheck.au3` w SciTE i skompiluj klawiszem F7 (AutoIt3Wrapper). Dyrektywy ustawiają wersję pliku, wersję produktu, opis, prawa autorskie, nazwę produktu, firmę i język 1031 we właściwościach pliku.
  - Dla nowej wersji zwiększ `Res_Fileversion` i `Res_ProductVersion` **razem** i dostosuj `$CCNSC_VERSION_SRC` w `include\CCNSC_Globals.au3`.
  - `Res_Fileversion_AutoIncrement=y` zwiększałoby tylko wersję pliku; wersja produktu pozostawałaby w tyle.
- **Teksty językowe:** źródłem są pliki `lang\*.lng`. Po zmianach uruchom `AutoIt3.exe _genlang.au3`; generuje on `include\CCNSC_LangData.au3`, który osadza wszystkie języki w pliku EXE. Autotest sprawdza w każdym języku brakujące klucze i symbole zastępcze oraz zgłasza, gdy osadzone dane są starsze niż pliki `.lng` (należy wtedy ponownie uruchomić `_genlang.au3`).
- **Pakiety wydania:** `AutoIt3.exe _release.au3` generuje dane językowe, sprawdza (Au3Check, autotest), kompiluje i pakuje do `release\<wersja>\`:
  - `CCNetSpeedCheck_<wersja>.zip` – program (narzędzia pomiarowe nie są dołączone)
  - `SHA256SUMS.txt`

  Opcje: `/nozip`, `/nocompile`, `/notests`, `/sign="<polecenie z %1>"`, `/nosign`, `/out=<folder>`. Do pakowania używany jest 7-Zip, w przeciwnym razie `tar.exe` z Windows, a w ostateczności PowerShell.
  Plik EXE jest podpisywany **przed** pakowaniem, aby ZIP i `SHA256SUMS.txt` zawierały podpisany plik. Polecenie podpisu pochodzi z `/sign=`, zmiennej środowiskowej `CCNSC_SIGN` lub `_release.local.ini` (`[Release]` `Sign=<polecenie z %1>`, poza repozytorium). Bez polecenia skrypt zatrzymuje się, aby można było podpisać EXE ręcznie; potem sprawdza, czy podpis jest obecny.
- **Sprawdzenie składni:** `Au3Check.exe -d -w 1 -w 2 -w 3 -w 4 -w 5 -w 6 -w 7 CCNetSpeedCheck.au3`
- **Autotest:** `AutoIt3.exe tests\CCNSC_Tests.au3` sprawdza bez sieci:
  - analizę wyników iperf3 (TCP/UDP/błędy) i DiskSpd (sukces/błędy)
  - formatowanie, ocenę i wiersze poleceń
  - wykres, raport HTML i CSV
  - funkcje pomocnicze celu/rodziny adresów i zapory
  - wszystkie języki (kompletność, symbole zastępcze, aktualność osadzonych danych)

  Wyniki znajdują się potem w `tests\output\`.
