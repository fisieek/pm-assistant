---
name: prototype-review
description: Niezależny code review prototypu na gałęzi prototype/* w projects/*/prototypes/ — osobny agent code-reviewer, tylko odczyt. Bezpieczeństwo, izolacja, poprawność, reużycie komponentów, dostępność, SEO. Zwraca werdykt i uwagi z wagą. Obowiązkowy krok skilla prototype.
argument-hint: <ścieżka kopii, np. projects/<p>/prototypes/<slug>> <baza, np. develop>
context: fork
agent: code-reviewer
---

# Prototype review

## Cel

Druga para oczu na kod prototypu, **niezależna od agenta, który go napisał**. Reviewer niczego nie poprawia — ocenia i zwraca uwagi. Poprawki robi skill `prototype` (albo człowiek).

> Nazwa `prototype-review` celowo różni się od wbudowanej komendy Claude Code `/code-review`, żeby się nie nakładały.

## Wejście

Skąd brać dane:
- **Uruchomienie przez skill `prototype`** (agent `code-reviewer` czyta ten plik) — ścieżkę, bazę i plan bierzesz z polecenia, które dostałeś. Napis `$ARGUMENTS` poniżej jest wtedy niewypełnionym szablonem — zignoruj go.
- **Uruchomienie komendą** `/prototype-review <ścieżka> <baza>` — argumenty: `$ARGUMENTS`

Potrzebne dane:
- ścieżka kopii, np. `projects/<p>/prototypes/<slug>/`;
- baza do porównania (`<baza>`, np. `develop`) — albo `brak`, jeśli prototyp powstał od zera (`git init`);
- zaakceptowany plan prototypu (lista plików, poza zakresem, zgody) — skill `prototype` przekazuje go w poleceniu. Brak planu → oceń bez niego i zaznacz to w raporcie.

Ten skill działa w osobnym kontekście i **nie może dopytać użytkownika**. Jeśli ani polecenie, ani argumenty nie podają ścieżki lub bazy — nie zgaduj: zwróć tylko krótką instrukcję użycia (`/prototype-review projects/<p>/prototypes/<slug> <baza>`) i zakończ.

## Zasady

- **Tylko odczyt.** Żadnych zmian w plikach, żadnych komend git zmieniających stan. Dozwolone: `git status`, `git diff`, `git log`, `git branch --show-current`, `git remote -v`, `git ls-files`, odczyt plików, lint / typecheck / testy / build zdefiniowane w projekcie.
- **Zanim uruchomisz skrypty** — przeczytaj `package.json` (lub odpowiednik). Nie uruchamiaj skryptów, które poprawiają pliki (`--fix`, `--write`, `format`) ani publikujących (`deploy`, `release`). Jeśli lint ma wbudowane `--fix` — uruchom samo narzędzie bez tej flagi albo zapisz w „Czego nie sprawdzono”. Build może utworzyć katalog wyjściowy (np. `dist/`) — to jedyna dopuszczalna zmiana; odnotuj ją.
- **Zakres zmiany:** asystent commituje w kopii tylko na prośbę użytkownika, więc nowe pliki prototypu są zwykle **nieśledzone** i nie pojawią się w `git diff`. Zbierz pełną listę:
  - zmienione pliki śledzone, także te w commitach na `prototype/*`: `git diff --stat <baza>` (porównuje bazę z katalogiem roboczym) i `git log --oneline <baza>..HEAD`;
  - nowe pliki: `git ls-files --others --exclude-standard` (albo `git status --porcelain -uall`) — **nie** zwykłe `git status`, które zwija całe katalogi;
  - prototyp od zera (baza `brak`): cały katalog to zmiana — przejrzyj każdy plik z `git ls-files --others --exclude-standard`.
- Oceniaj **zmianę**, nie cały istniejący kod — chyba że zmiana go psuje.
- Każda uwaga z dowodem: `plik:linia`, co jest nie tak, dlaczego to ważne, propozycja poprawki.
- Nie zgłaszaj gustu jako błędu. Uwaga = konkretny problem lub ryzyko.
- Pamiętaj o kontekście: to prototyp. Brak pełnego pokrycia testami to uwaga drobna; wyciek klucza albo zmiana na złej gałęzi to zawsze krytyczna.

## Checklista

### 1. Izolacja i zakres (krytyczne przy naruszeniu)
- [ ] Bieżąca gałąź to `prototype/*`; kopia jest w `projects/*/prototypes/`, nie w `projects/*/code/`; ewentualne commity są tylko na `prototype/*` (gałąź bazowa kopii bez nowych commitów, chyba że użytkownik zlecił merge)
- [ ] Adres push `origin` wyłączony (`git remote -v`), brak remote'u z GitHubem (prototyp od zera: brak remote'ów)
- [ ] Zmienione i nowe pliki zgodne z planem; każdy plik spoza planu wypisany
- [ ] Brak zmian w: `.env*`, sekretach, CI/CD, infrastrukturze, migracjach bazy, uwierzytelnianiu i uprawnieniach, płatnościach — chyba że plan je wprost zatwierdził
- [ ] Nowe zależności tylko zatwierdzone w planie; zmiany lockfile'a odpowiadają im (instalacja przez `npm ci` nie powinna zmieniać lockfile'a)

### 2. Bezpieczeństwo
- [ ] Brak kluczy, tokenów, haseł, adresów produkcyjnych w kodzie i mockach
- [ ] Brak prawdziwych danych osobowych lub finansowych w mockach i fixture'ach
- [ ] Brak wywołań produkcyjnych API; integracje zamockowane
- [ ] Dane od użytkownika walidowane; brak XSS (`dangerouslySetInnerHTML`, `innerHTML`, `v-html` z danymi wejściowymi), wstrzyknięć (SQL, komendy), `eval`
- [ ] Brak obchodzenia uwierzytelniania „na potrzeby prototypu” w kodzie, który mógłby trafić dalej
- [ ] Nowe zależności: znane, utrzymywane, bez oczywistych podatności (jeśli jest `npm audit` lub odpowiednik — wynik)

### 3. Poprawność
- [ ] Build, lint, typecheck przechodzą (wyniki komend); testy — jeśli są
- [ ] Logika kluczowych ścieżek z planu; przypadki brzegowe
- [ ] Stany: puste, ładowanie, błąd, sukces
- [ ] Brak martwego kodu, `console.log` z danymi, zakomentowanych bloków po eksperymentach
- [ ] Prototyp nie psuje istniejących ekranów (współdzielone komponenty, style globalne, routing)

### 4. Ponowne użycie i konwencje
- [ ] Wykorzystane istniejące komponenty, hooki, serwisy zamiast duplikatów (wskaż konkretny istniejący odpowiednik, jeśli zduplikowano)
- [ ] Zgodność ze strukturą folderów, nazewnictwem, stylem repo
- [ ] Mocki w jednym, wyraźnie oznaczonym miejscu; łatwe do usunięcia
- [ ] Widoczny znacznik „PROTOTYP” lub flaga funkcji

### 5. Dostępność (podstawy)
- [ ] Semantyczny HTML, etykiety formularzy, `alt`, obsługa klawiatury, widoczny focus, kontrast
- [ ] RTL dla arabskiego, jeśli dotyczy

### 6. SEO (tylko publiczne strony)
- [ ] Zgodność z `.claude/shared/seo-principles.md` w zakresie prototypu; prototyp nie jest indeksowalny (`noindex`)

### 7. Wydajność
- [ ] Brak oczywistych problemów: zapytania w pętli, ogromne obrazy, ciężkie biblioteki dla drobiazgu, zbędne re-rendery w kluczowej ścieżce

## Wagi

- **Krytyczne** — blokuje pokazanie prototypu: naruszenie izolacji, sekret lub prawdziwe dane, podatność, nie buduje się, psuje istniejące funkcje.
- **Ważne** — do poprawy przed pokazaniem lub świadomej decyzji: błąd w kluczowej ścieżce, brak stanu błędu, duplikacja istniejącego komponentu, plik spoza planu.
- **Drobne** — do notatki: styl, nazewnictwo, brak testów w prototypie do wyrzucenia.

## Raport (zwróć jako odpowiedź, nie zapisuj pliku)

```markdown
## Prototype review: prototype/<slug>
**Werdykt:** ✅ OK · ⚠️ OK z uwagami · ❌ blokuje
**Baza:** <baza>@<hash> (lub „od zera”) · **Pliki:** zmienione N, nowe N (w planie: N, poza planem: N)

### Wyniki komend
| Komenda | Wynik |
|---|---|

### Uwagi
| # | Waga | Plik:linia | Problem | Dlaczego ważne | Propozycja |
|---|---|---|---|---|---|

### Czego nie sprawdzono
(i dlaczego — np. brak testów, brak zainstalowanych zależności, skrypt lint z --fix)
```

Werdykt: ❌, gdy jest choć jedna uwaga krytyczna; ⚠️, gdy są ważne; ✅ w pozostałych przypadkach.
