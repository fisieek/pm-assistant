---
name: prototype
description: Prototyp aplikacji, modułu lub funkcji (także z ticketa w Jirze) — wywiad, analiza kodu, plan do akceptacji, implementacja w lokalnej kopii repo na gałęzi prototype/*, obowiązkowy code review (wbudowane /code-review). Jedyny skill piszący kod; commit tylko na prośbę, bez pusha.
---

# Prototype

## Cel

Szybko zamienić pomysł w **działający prototyp**, który można pokazać klientowi, przetestować z użytkownikami albo użyć do rozmowy z zespołem — bez żadnego ryzyka dla produktu. Prototyp ma odpowiedzieć na konkretne pytanie (czy użytkownik zrozumie ten przepływ? czy to się da zrobić w tej architekturze?), a nie być gotową funkcją.

## Zasady bezpieczeństwa — bezwzględne

To jedyny skill w tej przestrzeni, który pisze kod aplikacji. Dlatego:

1. **Nigdy w sklonowanym repo klienta.** `projects/<p>/code/<repo>/` zostaje tylko do odczytu (reguły `deny` w `.claude/settings.json` + hook `.claude/hooks/guard-bash.sh` dla komend Bash). Prototyp powstaje w **osobnej, lokalnej kopii**: `projects/<p>/prototypes/<slug>/` (folder ignorowany przez git tej przestrzeni).
2. **Zawsze osobna gałąź `prototype/<slug>`**, nigdy `main`, `master`, `develop`, `release/*` ani gałąź innej osoby. Przed każdą zmianą sprawdź `git branch --show-current` — jeśli to nie `prototype/*`, zatrzymaj się.
3. **Kopia nie ma połączenia z GitHubem.** Jej `origin` wskazuje na lokalny folder `code/`, a adres push jest wyłączony. Nie używaj `git worktree` ani innych mechanizmów, które dzieliłyby `.git` z repo w `code/` (to repo ma remote na GitHubie).
4. **Commit i merge tylko na wyraźną prośbę użytkownika.** Domyślnie zmiany zostają w kopii jako niezacommitowane. Gdy użytkownik poprosi o commit — tylko na gałęzi `prototype/*` w kopii; najpierw pokaż listę plików i treść komunikatu, potem uruchom komendę (aplikacja wyświetli okno zgody — kliknąć musi użytkownik). Nie commituj „przy okazji” ani bez prośby. **Push z kopii pozostaje wyłączony** (`DISABLED`) — nie włączaj go; przekazanie prototypu do repo klienta lub na GitHuba robi użytkownik.
5. **Wypuszczenie do głównej gałęzi — kategorycznie odradzaj.** Jeśli użytkownik o to prosi: (a) przypomnij, że prototyp nie przeszedł normalnego procesu (testy, review zespołu, QA, decyzja Tech Leada); (b) zaproponuj bezpieczną ścieżkę: przekazanie gałęzi zespołowi jako PR do review albo przepisanie na podstawie prototypu jako normalna historyjka; (c) merge w obrębie kopii (np. `prototype/<slug>` → gałąź bazowa kopii) wykonaj dopiero po **wyraźnym, ponownym potwierdzeniu** (plus okno zgody w aplikacji); (d) przeniesienia do repo klienta w `code/` asystent nie robi nigdy — podaj komendy, które użytkownik uruchomi **sam** w swoim terminalu.
6. **Nie dotykaj** bez wyraźnej zgody: plików `.env` i sekretów, konfiguracji CI/CD i infrastruktury, migracji bazy danych, uwierzytelniania i uprawnień, płatności, zależności (`package.json`, lockfile — dodanie biblioteki to osobna zgoda z uzasadnieniem).
7. **Tylko dane testowe.** Mocki, fixture'y, dane z seedów projektu. Nigdy produkcyjnego API, prawdziwych danych klientów ani kluczy produkcyjnych. Domyślnie prototyp działa na mockach.
8. **Prototyp jest oznaczony** — widoczny znacznik „PROTOTYP” w UI albo flaga funkcji, żeby nie dało się go pomylić z gotową funkcją.

Jeśli którakolwiek z zasad koliduje z prośbą użytkownika — powiedz to wprost i zaproponuj bezpieczną alternatywę, zamiast ją obchodzić.

## Zanim zaczniesz

1. Przeczytaj profil (`context.md`), `prd.md`, `users.md`, odpowiednią `story-map-*.md`, `decisions.md`, zawartość `context/design/`.
2. Sprawdź, czy jest kod w `projects/<p>/code/<repo>/`. Brak kodu → prototyp od zera (samodzielny, np. Vite + React lub statyczny HTML) w `projects/<p>/prototypes/<slug>/`; powiedz to wprost.
3. **Start z ticketa w Jirze** → pobierz zgłoszenie (tylko odczyt, jak w `backlog-sync`): opis, kryteria akceptacji, załączniki, linki do designu, komentarze. Dalszy wywiad uzupełnia tylko to, czego w tickecie brakuje.

## Krok 1. Parafraza i wywiad

Zacznij od 1-2 zdań parafrazy, co chcemy sprawdzić. Potem dopytaj o to, czego nie ma w materiałach (maks. 6-8 pytań naraz, pomiń te, na które znasz odpowiedź):

| Obszar | Pytania |
|---|---|
| **Cel** | Na jakie pytanie ma odpowiedzieć prototyp? Komu go pokażemy (klient, użytkownicy w testach, zespół)? Co uznamy za sukces? |
| **Zakres** | Cała aplikacja, moduł czy jedna funkcja? Które ścieżki muszą działać, a które mogą być atrapą? Co jest świadomie poza zakresem? |
| **Miejsce** | Gdzie w aplikacji (ekran, route, sekcja)? Wewnątrz istniejącej aplikacji czy osobno? Desktop, mobile, oba? |
| **Design** | Jest makieta (Figma, zrzut, plik w `design/`)? Trzymamy się istniejącego design systemu? Jakieś wzorce z konkurencji? |
| **Dane i integracje** | Jakie dane pokazujemy? Mocki czy dane testowe z seedów? Jakie integracje udajemy? |
| **Stany i interakcje** | Puste, ładowanie, błąd, sukces; walidacje; kluczowe interakcje. |
| **Czas życia** | Prototyp do wyrzucenia czy baza do dalszej pracy? (Od tego zależy, jak bardzo trzymamy się konwencji kodu.) |
| **Ograniczenia** | Termin, język interfejsu (PL / EN / AR — RTL), wymagania dostępności, publiczna strona (→ SEO)? |

Na koniec krótkie podsumowanie ustaleń i potwierdzenie przed analizą kodu.

## Krok 2. Analiza kodu (tylko odczyt)

Na kodzie w `code/` (bez zmian):

- **Stack i uruchamianie:** README, `package.json` lub odpowiednik, skrypty dev / build / lint / test, wymagane zmienne środowiskowe (tylko nazwy, bez wartości).
- **Komponenty do ponownego użycia:** design system, biblioteka UI, istniejące komponenty (formularze, tabele, modale, layouty), hooki, serwisy API, typy. **Najpierw użyj tego, co jest**, zanim zbudujesz nowe.
- **Podobne funkcje:** czy coś podobnego już istnieje (może wystarczy rozszerzyć)? Jak są zbudowane — prototyp ma wyglądać jak reszta.
- **Miejsce wpięcia:** routing, nawigacja, stan globalny, flagi funkcji, uprawnienia.
- **Ryzyka:** zależność od backendu, którego nie ma; migracje; uwierzytelnianie; wydajność; konflikty z trwającą pracą zespołu (świeże gałęzie, otwarte PR-y — jeśli widoczne); rozbieżności kod vs dokumentacja (zgłoś, nie zgaduj).

## Krok 3. Plan prototypu — do akceptacji

Przedstaw plan i **poczekaj na wyraźne „tak”**:

```markdown
## Plan prototypu: [nazwa]
**Cel:** … · **Pokażemy:** … · **Gałąź:** prototype/<slug> · **Kopia:** projects/<p>/prototypes/<slug>/
**Baza:** gałąź [main/develop] @ [skrócony hash]

### Ścieżki
- [działa naprawdę] …
- [atrapa] …

### Pliki
| Plik | Nowy / zmiana | Co |
|---|---|---|

### Wykorzystane komponenty
- `ŚcieżkaDoKomponentu` — do czego

### Dane
Mocki w … (żadnych produkcyjnych API)

### Poza zakresem
### Ryzyka i założenia
### Wymaga osobnej zgody
(nowe zależności, zmiany poza listą plików, konfiguracja)
```

## Krok 4. Przygotowanie izolowanej kopii

**Najpierw sprawdź bazę** (tylko odczyt):

```bash
git -C projects/<p>/code/<repo> branch -a
git -C projects/<p>/code/<repo> log -1 --format='%h %cd' <baza>
```

- `git clone` z lokalnego folderu kopiuje tylko **lokalne** gałęzie `code/<repo>`. Jeśli `<baza>` istnieje wyłącznie jako `remotes/origin/<baza>` albo ostatni commit jest stary — poproś użytkownika, żeby sam odświeżył kod (`fetch`, `switch <baza>`, `pull` w `code/<repo>`). Asystent nie zmienia stanu `code/` (blokuje to hook).
- W planie i notatce zapisz hash bazy.

Potem pokaż komendy i poczekaj na zgodę. Wzór (`<p>`, `<repo>`, `<slug>`, `<baza>` podstaw):

```bash
git clone --branch <baza> projects/<p>/code/<repo> projects/<p>/prototypes/<slug>
git -C projects/<p>/prototypes/<slug> remote set-url --push origin DISABLED
git -C projects/<p>/prototypes/<slug> switch -c prototype/<slug>
git -C projects/<p>/prototypes/<slug> branch --show-current
```

- Klonowanie z lokalnego folderu `code/` — kopia nie zna adresu GitHuba.
- Instalacja zależności i uruchomienie serwera dev — za zgodą. Instaluj **bez zmiany lockfile'a**: `npm ci` (albo `pnpm install --frozen-lockfile`, `yarn install --immutable`). Zwykłe `npm install` przepisuje lockfile — to zmiana zależności wymagająca osobnej zgody (zasada 6).
- Skrypty instalacyjne i dev (`postinstall`, `predev` itp.) wykonują kod z repozytorium klienta **poza blokadami** z `settings.json` i hooka — blokady sprawdzają tylko komendy wpisane przez asystenta. Przed uruchomieniem przejrzyj sekcję `scripts` i zgłoś wszystko, co publikuje albo łączy się z siecią poza instalacją pakietów.
- Pliki `.env` — nie kopiuj z `code/` (asystent nie może ich też czytać). Jeśli są potrzebne, utwórz `.env.local` z wartościami testowymi na podstawie `.env.example` projektu.
- Komendy Bash, które jednocześnie wskazują ścieżkę w `code/` i coś zapisują (np. `cp` z `code/` do kopii), blokuje hook. Czytaj z `code/` narzędziem Read, zapisuj w kopii narzędziem Write.

Brak kodu → `git init` w `projects/<p>/prototypes/<slug>/`, gałąź `prototype/<slug>`, baza = `brak`.

## Krok 5. Implementacja

- Tylko pliki z zaakceptowanego planu. Potrzeba wyjścia poza plan → zatrzymaj się i zapytaj.
- Trzymaj się konwencji repo (struktura, nazewnictwo, styl, linter). Przy prototypie do wyrzucenia — wystarczy „wygląda jak reszta i nie psuje reszty”.
- Mocki w jednym, wyraźnie nazwanym miejscu (np. `__prototype__/mocks`), łatwe do usunięcia.
- Znacznik „PROTOTYP” lub flaga funkcji.
- Publiczna strona → zasady z `.claude/shared/seo-principles.md` (choćby title, H1, indeksacja wyłączona dla prototypu: `noindex`).
- Interfejs po arabsku → RTL.

## Krok 6. Uruchomienie i sprawdzenie

- Build, lint, typecheck i testy, jeśli projekt je ma — wyniki zapisz (także te, które nie przechodzą, z wyjaśnieniem).
- Uruchom prototyp lokalnie i przejdź kluczowe ścieżki (przeglądarka w aplikacji lub zrzuty ekranu). Sprawdź stany: puste, ładowanie, błąd.
- Nie deklaruj „działa” bez sprawdzenia. Czego nie dało się sprawdzić — powiedz.

## Krok 7. Kontrola izolacji i code review — obowiązkowe

Prototyp **nie jest gotowy bez tych dwóch kroków**.

**a) Kontrola izolacji (sam, tylko odczyt)** — przed review sprawdź i wpisz wynik do notatki:
- `git branch --show-current` → `prototype/*`; kopia leży w `projects/*/prototypes/`, nie w `code/`;
- `git remote -v` → push `origin` = `DISABLED`, brak remote'u z GitHubem;
- `git diff --stat <baza>` + `git ls-files --others --exclude-standard` → zmienione i nowe pliki zgodne z planem (każdy plik spoza planu wypisz);
- brak zmian w `.env*`, sekretach, CI/CD, migracjach, uwierzytelnianiu, płatnościach i zależnościach, chyba że plan je zatwierdził;
- mocki zamiast produkcyjnych API i prawdziwych danych; widoczny znacznik „PROTOTYP”.

Naruszenie któregoś punktu → popraw przed review.

**b) Code review — wbudowana komenda Claude Code `/code-review`.** Uruchom ją (narzędzie Skill, `code-review`) na kopii prototypu, np.:

```
/code-review high projects/<p>/prototypes/<slug>
```

- **Bez** `--fix` i `--comment` — review tylko zgłasza uwagi, poprawki robisz jak w kroku 5, a nic nie trafia na GitHuba.
- Poziomy `max` i `ultra` tylko na wyraźną prośbę użytkownika (są najdroższe).
- Użytkownik może uruchomić review sam tą samą komendą.

Po wyniku:
- **błąd blokujący** (nie buduje się, psuje istniejące ekrany, wyciek sekretu, podatność) — popraw i uruchom review ponownie (maks. 3 rundy; potem zgłoś użytkownikowi, co zostało);
- **pozostałe uwagi** — popraw albo uzasadnij, dlaczego nie (np. prototyp do wyrzucenia); decyzję pokaż użytkownikowi i zapisz w notatce.

Nie pomijaj review, nawet gdy użytkownik się spieszy — wtedy uruchom je od razu, a poprawki zostaw do decyzji.

## Krok 8. Notatka `context/design/prototype-<slug>.md`

```markdown
# Prototyp: [nazwa]
**Data:** · **Źródło:** [ticket / spotkanie / pomysł] · **Status:** gotowy do pokazania | w trakcie | porzucony

## Cel i pytanie, na które odpowiada
## Zakres (działa / atrapa / poza zakresem)
## Gdzie i jak uruchomić
- Kopia: `projects/<p>/prototypes/<slug>/` · gałąź `prototype/<slug>` · baza `<baza>@<hash>`
- Komendy: …
- Ścieżka w aplikacji: …
## Wykorzystane komponenty i zmienione pliki
## Sprawdzenie (build / lint / testy / ścieżki)
## Izolacja i code review
Kontrola izolacji: OK / uwagi · `/code-review`: rund … · Otwarte uwagi: …
## Hipotezy do sprawdzenia / pytania do testów
## Ryzyka i wnioski dla pełnej implementacji
(co trzeba zrobić inaczej w wersji produkcyjnej, wpływ na rozmiar prac)
## Następne kroki
```

## Na koniec

- Podsumuj na czacie: co powstało, gdzie, jak uruchomić, wynik review, czego nie sprawdzono.
- Przypomnij: zmiany są w lokalnej kopii (niezacommitowane, chyba że użytkownik poprosił o commit na `prototype/*`); push, przekazanie zespołowi i usunięcie kopii robi użytkownik.
- Zaproponuj dalsze kroki: scenariusz testów z użytkownikami (`idi`), historyjki do pełnej wersji (`user-stories`), aktualizacja dokumentacji wnioskami (`project-update`), komentarz w tickecie (`backlog-sync`, po podglądzie).
- Usunięcie kopii po zakończeniu — podaj ścieżkę; usuwa użytkownik.
