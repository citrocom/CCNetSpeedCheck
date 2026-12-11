# CCNetSpeedCheck

🌐 [Deutsch](README.de.md) · [English](README.md) · [Français](README.fr.md) · [Español](README.es.md) · [Italiano](README.it.md) · [Polski](README.pl.md) · [Nederlands](README.nl.md)

**Jak szybkie jest naprawdę połączenie z urządzeniem?**
CCNetSpeedCheck mierzy przepustowość sieci za pomocą **iperf3** oraz prędkość odczytu/zapisu na udziałach lub dyskach za pomocą **Microsoft DiskSpd**. Sprawdza też opóźnienie przez ping. Wszystkie wyniki są graficznie porównywane z typowymi prędkościami sieci **10 Mbit/s, 100 Mbit/s, 1 Gbit/s, (2,5/5/7,5 Gbit/s), 10 Gbit/s i 40 Gbit/s** i oceniane.

![Interfejs](docs/images/gui_pl.png)

## Funkcje

- **Przepustowość sieci (iperf3, opcja):** wysyłanie i pobieranie osobno, TCP lub UDP (z jitterem i utratą pakietów), kilka równoległych strumieni. Faza rozruchu jest pomijana; oceniana jest faktycznie odebrana prędkość. Pomiar wymaga serwera iperf3 na urządzeniu i dlatego jest domyślnie wyłączony. Jeśli żaden serwer nie jest osiągalny, pojawia się tylko wskazówka, a nie błąd.
- **Jeden cel dla wszystkiego:** nazwa hosta, adres IPv4 lub IPv6; ping, iperf3 i test udziału odnoszą się do niego. Dla nazw hostów do wyboru: automatycznie, tylko IPv4, tylko IPv6 lub oba kolejno do bezpośredniego porównania.
- **Test udziału/dysku (DiskSpd):** zapis/odczyt sekwencyjny (duże pliki) oraz zapis/odczyt losowy (IOPS 4K). Test działa bez pamięci podręcznej Windows i z losowymi danymi przeciw kompresji/deduplikacji. Ścieżki UNC mogą być tymczasowo podłączane jako dysk, w razie potrzeby z użytkownikiem i hasłem. Plik testowy jest potem automatycznie usuwany.
- **Ping:** średnia/min./maks. i utrata pakietów.
- **Ocena graficzna:**
  - wskaźnik ze skalą logarytmiczną (od 1 Mbit/s do 10 Gbit/s, w razie potrzeby lub według ustawienia do 100 Gbit/s)
  - wykres słupkowy wszystkich wyników z liniami odniesienia dla typowych prędkości
  - znacznik oczekiwanego łącza
- **Ocena:** względem *oczekiwanego łącza*. Domyślnie 1 Gbit/s; alternatywnie stała wartość od 10 Mbit/s do 40 Gbit/s lub automatycznie na podstawie karty sieciowej, przez którą osiągany jest cel. Obowiązują wartości netto: 1 Gbit/s ≈ 950 Mbit/s danych użytkowych TCP. Oczekiwane łącze można zmienić w dowolnej chwili – także w trakcie lub po pomiarze – a ocena od razu się aktualizuje.
- **Automatyczne wskazówki:** np. silna asymetria wysyłania/pobierania, wiele retransmisji TCP, utrata pakietów, udział znacznie wolniejszy niż sieć, karta wolniejsza niż oczekiwano, wąskie gardło na niższej prędkości standardowej.
- **Profile:** Szybki, Standardowy, Dokładny lub Własny. Szacowany czas trwania jest pokazywany z góry.
- **Eksport:** raport HTML (jeden plik z osadzonym wykresem), wykres PNG, CSV i podsumowanie tekstowe do zgłoszeń/e-maili.
- **Historia:** każdy pomiar jest zapisywany w pliku CSV i może być w każdej chwili ponownie wyświetlony.
- **Tryb serwera iperf3:** jednym kliknięciem ten PC staje się urządzeniem zdalnym dla innych komputerów. Serwer działa niewidocznie w tle, jego komunikaty pojawiają się w dzienniku. Najpierw sprawdzana jest Zapora systemu Windows; jeśli blokuje, CCNetSpeedCheck proponuje utworzenie odpowiednich reguł.
- **Wiersz poleceń:** możliwość automatyzacji, np. do pomiarów odbiorczych lub przed/po, z raportem i kodem wyjścia.
- **Wielojęzyczność:** wbudowane niemiecki, angielski, francuski, hiszpański, włoski, polski i niderlandzki. Język automatycznie podąża za Windows i można go ustawić w *Ustawienia → Język* lub przez `/lang=`. Kolejne języki przez `lang\<kod>.lng`.
- Działa w trybie **przenośnym** (plik INI obok programu) lub z danymi w `%APPDATA%`.

## Szybki start

Pobierz `CCNetSpeedCheck_<wersja>.zip` ze [strony wydań](https://github.com/citrocom/CCNetSpeedCheck/releases) i rozpakuj w dowolnym miejscu, np. do `C:\Narzedzia\CCNetSpeedCheck\` lub na pendrive. Ze względów licencyjnych iperf3 i DiskSpd **nie są dołączone** – są bezpłatne i wystarczy je raz skopiować (krok 1).

1. **Dostarcz narzędzia**: foldery są już przygotowane (szczegóły w [tools/README.md](tools/README.md)).
   - `tools\iperf3\`: zawartość `iperf-<wersja>-win64.zip` (`iperf3.exe` + `cygwin1.dll`) z <https://github.com/ar51an/iperf3-win-builds/releases>. Wystarczy wariant **bez** „auth”.
   - `tools\diskspd\`: `diskspd.exe` z `DiskSpd.zip` (folder `amd64`) z <https://github.com/microsoft/diskspd/releases>
2. **Pomiar:** uruchom CCNetSpeedCheck, wpisz cel (nazwę hosta, adres IPv4 lub IPv6) i udział na nim (np. `dane\test`), a następnie kliknij *Rozpocznij pomiar*. Domyślnie wykonywane są ping i test udziału.
3. **Opcjonalnie – czysta przepustowość sieci:** uruchom `iperf3 -s` na urządzeniu (NAS, serwer Linux lub drugi PC; na PC wystarczy przycisk *Uruchom ten PC jako serwer iperf3*) i zaznacz w CCNetSpeedCheck *Przepustowość sieci (iperf3, opcja)*.

Szczegółowy [podręcznik](docs/Manual.pl.md) opisuje wszystkie ustawienia, wiersz poleceń i rozwiązywanie problemów. Podstawy pomiaru i oceny znajdują się w [Metodyce](docs/Methodology.pl.md).

## Wiersz poleceń (przykład)

```bat
CCNetSpeedCheck.exe /host=nas01 /share=dane\test /profile=quick /run /report=C:\Raporty\nas01.html /exit
```

Kody wyjścia: `0` = OK (także gdy żaden serwer iperf3 nie był osiągalny), `1` = co najmniej jeden pomiar nieudany, `2` = anulowano, `3` = nieprawidłowe dane wejściowe.

## Struktura projektu i kompilacja

Zobacz [wersję angielską](README.md#project-structure) oraz rozdział 11 [podręcznika](docs/Manual.pl.md#11-kompilacja-i-testy).

## Wymagania

- Windows 10/11 lub Windows Server 2016 bądź nowszy
- Do pomiarów: iperf3 (zalecana wersja 3.8 lub nowsza) i DiskSpd (2.0.21 lub nowszy)
- Do kompilacji: AutoIt 3.3.16 lub nowszy z SciTE4AutoIt3 (AutoIt3Wrapper)

## Licencja

Copyright © 2026 Markus Debus, CITRO Computer

Ten program jest wolnym oprogramowaniem na licencji **GNU General Public License v3.0 lub nowszej** (`GPL-3.0-or-later`). Zgodnie z §7(b) obowiązuje dodatkowy warunek: należy wymienić projekt i jego autora. Szczegóły w plikach [LICENSE](LICENSE) i [NOTICE](NOTICE).

iperf3 (BSD-3-Clause, ESnet/LBNL), biblioteka DLL Cygwin (LGPL-3.0-or-later) i DiskSpd (Microsoft; kod źródłowy MIT, pliki binarne na warunkach licencji Microsoft) to niezależne programy. Nie są częścią tego repozytorium i są uruchamiane wyłącznie jako osobne procesy. Nie są dołączone do pakietu wydania; użytkownik pobiera je z oficjalnych źródeł.
