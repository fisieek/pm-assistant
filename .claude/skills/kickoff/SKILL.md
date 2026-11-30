---
name: kickoff
description: Start nowego projektu lub uporządkowanie istniejącego — 5 pytań biznesowych (tylko o to, czego nie ma w materiałach), parafraza, struktura folderów w /projects, profil produktu w context.md i wstępne wypełnienie dokumentów (persony, SWOT, konkurencja, PRD…), na które materiały dają podstawę. Użyj przy nowym kliencie, projekcie lub projekcie bez profilu.
---

# Kickoff — start projektu i profil produktu

## Cel

Jeden punkt wejścia do każdego projektu. Po kickoffie projekt ma:
- pełną strukturę folderów i plików,
- **profil produktu** (frontmatter w `context.md`) — biznesową bazę, z której korzystają wszystkie inne skille,
- **wstępnie wypełnione dokumenty** — każdy plik, na który dostarczone materiały dają podstawę, powstaje z treścią, a nie jako `TBD` (krok 6),
- listę niewiadomych z właścicielami,
- rekomendację, od czego zacząć dalszą pracę.

Schemat profilu i zasady jego użycia → `.claude/shared/product-profile.md`.

## Tryby

- **Nowy projekt** — folder `projects/<nazwa>/` nie istnieje → pełna ścieżka poniżej.
- **Istniejący projekt bez profilu** — nie twórz struktury od nowa. Przeczytaj `context/docs/`, `meetings/` i (jeśli jest) `code/`, wypełnij profil tym, co już wiadomo, i **pytaj tylko o brakujące pola**. Istniejącego `context.md` **nie nadpisuj szablonem**: dopisz wyłącznie frontmatter na samej górze, treść pod nim zostaw bez zmian. Przed zapisem pokaż proponowany frontmatter, listę plików do dołożenia oraz listę plików do wstępnego wypełnienia (krok 6 — także istniejące pliki zawierające tylko `TBD`) — zapis po zgodzie (`.claude/shared/docs-conventions.md`). Pliki, które mają już treść, zostawiasz bez zmian; nowe informacje do nich → skill `project-update`.

## Przebieg

### 1. Intro (2-3 zdania)

Powiedz, co się wydarzy: zadasz 5 pytań, na ich podstawie powstanie struktura projektu i profil, z którego korzystają pozostałe skille. Na każde pytanie można odpowiedzieć „nie wiem” — trafi wtedy na listę niewiadomych.

Jeśli użytkownik nie podał nazwy projektu i klienta — zapytaj o nie w tym samym kroku. Nazwa folderu = nazwa projektu (małe litery, myślniki).

**Materiały źródłowe.** Jeśli użytkownik nie dołączył materiałów, zapytaj w tym samym kroku, czy ma coś, co opisuje projekt: brief, ofertę, notatki, opis biznesu, PRD, strategię, link do strony lub repo. Przeczytaj wszystko, co dostaniesz, **zanim** zadasz pytania z kroku 2. Każdy wskazany plik czytaj w całości.

### 2. Pięć pytań

Jeśli materiały odpowiadają na któreś pytanie — **nie zadawaj go ponownie**. Pokaż odpowiedź wyczytaną z materiałów (z odwołaniem do źródła, np. „§4 opisu”) i pytaj tylko o luki oraz rzeczy niepewne. Pytania, na które materiały w ogóle nie odpowiadają, zadaj wszystkie w jednej wiadomości, ponumerowane, z krótkimi podpowiedziami. Podpowiedzi branż i rynków weź z `AGENTS.md`.

1. **Branża i rynek(i)** — w jakiej branży działa produkt i na jakich rynkach ma działać?
2. **Model** — B2B, B2C, B2B2C, marketplace, narzędzie wewnętrzne? **Kto płaci, a kto używa** (to często dwie różne osoby)?
3. **Użytkownik i problem** — kto jest głównym użytkownikiem i jaki najważniejszy problem rozwiązujemy?
4. **Cel biznesowy** — co klient chce osiągnąć i **po czym poznamy sukces** (jedna liczba, jeśli się da)?
5. **Zakres, etap i ograniczenia** — co budujemy (web / mobile / landing / platforma), na jakim etapie jest projekt (pomysł / discovery, MVP, rozwój / growth, utrzymanie) i jakie są twarde ograniczenia (termin, budżet, regulacje)? W profilu zapisz wartość ze schematu: `discovery` | `MVP` | `growth` | `utrzymanie`.

Na końcu dopisz jedną linijkę z pytaniami operacyjnymi (opcjonalnie): zespół, daty fazy, czy produkt ma publiczną stronę (SEO), narzędzie do backlogu (np. Jira + klucz projektu), narzędzie do dokumentacji (np. Confluence + klucz przestrzeni), narzędzie analityczne.

### 3. Pytania pogłębiające (maks. 3)

Zadaj tylko te, które wynikają z odpowiedzi:

| Sygnał w odpowiedziach | Dopytaj o |
| --- | --- |
| B2B / B2G | kto decyduje o zakupie, jak wygląda proces zakupowy, ile trwa |
| B2B2C / marketplace | która strona jest trudniejsza do pozyskania, kto pierwszy |
| fintech, zdrowie, edukacja (dzieci) | jakie dane wrażliwe przetwarzamy, czy klient ma licencje / compliance |
| kilka rynków | który rynek pierwszy, języki, lokalne wymagania |
| brak miary sukcesu | co musiałoby się wydarzyć za 6 miesięcy, żeby klient uznał projekt za udany |
| etap `discovery` (pomysł) | co jest największą niewiadomą: czy ktoś tego chce, czy zapłaci, czy da się to zbudować |

### 4. Parafraza i potwierdzenie

Zanim zapiszesz pliki, streść projekt w 4-5 punktach („Tak rozumiem ten projekt: …”) i poproś o potwierdzenie lub korektę. Dołącz krótką listę: **które pliki wypełnisz wstępnie i z jakich materiałów**, a które zostaną `TBD` (krok 6). To jedyny moment, w którym czekasz na odpowiedź przed zapisem — potwierdzenie obejmuje też tę listę.

### 5. Struktura folderów

```
projects/<nazwa-projektu>/
├── context/
│   ├── docs/               dokumenty żywe (jedna aktualna wersja)
│   │   ├── context.md      ← profil (frontmatter) + kontekst — zacznij tutaj
│   │   ├── team.md
│   │   ├── glossary.md
│   │   ├── roadmap.md
│   │   ├── prd.md
│   │   ├── swot.md
│   │   ├── users.md
│   │   ├── raid.md         ryzyka, założenia, problemy, zależności
│   │   └── decisions.md    log decyzji
│   ├── research/           analizy z datą: seo-audit-, analytics-, priorytety-YYYY-MM-DD.md
│   ├── delivery/           oferta i budżet od zespołu, change requesty, statusy: cr-NNN-, status-YYYY-MM-DD.md
│   ├── design/             makiety, linki do Figmy
│   └── meetings/           notatki: YYYY-MM-DD-temat.md, transkrypcje: YYYY-MM-DD-temat-transkrypcja.md
└── code/
    └── sample.md           link do repo aplikacji i wskazówka, od czego zacząć czytanie
```

- Foldery `research/`, `delivery/`, `design/`, `meetings/` utwórz z pustym `.gitkeep`. Pliki i foldery twórz narzędziem Write (tworzy brakujące katalogi) — komendy Bash dotyczące ścieżki `code/` (np. `mkdir …/code`) blokuje hook `.claude/hooks/guard-bash.sh`; `code/sample.md` zapisz narzędziem Write. Folder `prototypes/` powstaje dopiero przy pierwszym prototypie (skill `prototype`).
- Pliki, na które materiały dają podstawę — z treścią wg kroku 6. Pliki bez podstawy: tylko jedno słowo `TBD` (wyjątki zawsze z treścią: `context.md`, `raid.md`, `decisions.md`). Opcjonalne dokumenty spoza tej listy (`market.md`, `competitors.md`, `business-model.md`, `metrics.md`) twórz tylko wtedy, gdy mają podstawę — nie zakładaj ich jako `TBD`.
- `code/sample.md`: nazwa projektu i miejsce na link do repo (`TBD`). Repo klonuje się zawsze do **podfolderu** `code/<nazwa-repo>/` (np. `code/app/`) — tylko taki układ obejmują blokady w `.claude/settings.json`. Zawartość `code/` poza `sample.md` jest ignorowana przez git.
- Pełny opis struktury → [`projects/README.md`](../../../projects/README.md).

### 6. Zapis treści

**`context.md`** — frontmatter wg `.claude/shared/product-profile.md`, a pod nim:

```markdown
# Kontekst: [Nazwa Projektu]

## Cel biznesowy
## Problem użytkownika
## Model i monetyzacja
## Zakres i etap
## Ograniczenia
- Czasowe: · Budżetowe: · Regulacyjne: · Techniczne:
## Niewiadome
| Pytanie | Kto odpowie | Do kiedy |
| --- | --- | --- |
## Integracje
- Backlog: · Dokumentacja: · Analityka:
```

**`raid.md`** — założenia z rozmowy (np. „zakładamy, że klient ma licencję KNF”) wpisz jako pozycje w sekcji Założenia; ryzyka, problemy i zależności z materiałów — w swoich sekcjach. Szablon RAID → skill `status-report`.

**`decisions.md`** — nagłówek i tabela w formacie z `.claude/shared/docs-conventions.md` (ID `DEC-NN`). Decyzje opisane w materiałach (także odrzucone opcje) i ustalone w kickoffie wpisz jako wiersze; brak decyzji → pusta tabela.

**`glossary.md`** — terminy branżowe i własne nazwy produktu, które padły w odpowiedziach lub materiałach.

**`team.md`** — skład zespołu i role, jeśli padły w odpowiedziach lub materiałach.

#### Wstępne wypełnienie pozostałych dokumentów

Zasada: **plik, na który materiały dają podstawę, powstaje z treścią**. Kickoff nie robi nowego researchu (bez wyszukiwania w sieci) i nie dopisuje własnych wniosków — porządkuje to, co już jest w materiałach i odpowiedziach.

| Plik | Szablon (skill-właściciel) | Wypełnij, gdy materiały zawierają | Uwagi |
| --- | --- | --- | --- |
| `users.md` | `users` | opis klienta / użytkownika: kim jest, w jakiej sytuacji, czego potrzebuje, co go boli | tyle person, ile materiał uzasadnia (także 1-2; pod 3-5 z szablonu dopisz brak). Bez wymyślonych cytatów, danych demograficznych i imion udających prawdziwe osoby. Persona główna = `uzytkownik_glowny`; w B2B / B2B2C osobno kupujący |
| `swot.md` | `swot-analysis` | przewagi, słabe strony, konkurencję, trendy lub ryzyka rynkowe — wystarczą dwie ćwiartki | szanse i zagrożenia bez `market.md` / `competitors.md` → dopisz, że opierają się na deklaracjach z materiałów. Pusta ćwiartka → `TBD`. „Wnioski” tylko, jeśli wynikają wprost z punktów |
| `competitors.md` | `competitors` | nazwy konkurentów, ich ceny, modele, wyróżniki | dane z materiałów = deklaracje klienta, niezweryfikowane — oznacz to; weryfikacja → `/competitors` |
| `market.md` | `market-research` | liczby o rynku (wielkość, sezonowość, trendy) | tylko liczby ze źródłem podanym w materiałach; pewność wg `.claude/shared/research.md`; liczba bez źródła → `TBD` |
| `business-model.md` | `business-model` | cennik, model przychodu, koszty | przelicz tylko to, co wynika z podanych liczb; brakujące koszty → `TBD` |
| `metrics.md` | `metrics` | cel liczbowy, North Star, KPI, sposób pomiaru | baseline i cel bez danych → `TBD` |
| `roadmap.md` | `roadmap` | plan prac, kolejność, kamienie milowe, terminy | rozłóż na Now / Next / Later tylko to, co materiał umieszcza w czasie |
| `prd.md` | `prd` | opis zakresu bieżącej wersji: funkcje, użytkownicy, cel | stan implementacji z kodu tylko wtedy, gdy kod jest dostępny; luki → `TBD` |

`compliance.md` kickoff nie tworzy — regulacje wymagają weryfikacji aktualnego stanu (`/compliance-scan`). Ryzyka prawne z materiałów trafiają do `raid.md` i pola `regulacje` w profilu.

Każdy wstępnie wypełniony plik:
- ma strukturę z sekcji „Struktura” skilla-właściciela — przeczytaj jego `SKILL.md` przed zapisem;
- zaczyna się od linii: `> Wersja wstępna z kickoffu (YYYY-MM-DD) na podstawie: <materiały>. Pogłębienie i weryfikacja: /<skill>.`;
- przy każdym punkcie lub sekcji wskazuje źródło (plik i sekcja albo „rozmowa kickoff”); to, co jest Twoim wnioskiem, a nie treścią materiału, oznacz jako `hipoteza`;
- ma sekcję „Historia zmian” z wierszem „utworzono (kickoff, wersja wstępna)”.

Próg podstawy: jeśli do pliku pasowałyby tylko 1-2 ogólne zdania, zostaw `TBD` i wpisz plik do rekomendacji w kroku 7. Lepszy `TBD` niż dokument udający analizę.

### 7. Rekomendacja kolejnych kroków

Na podstawie profilu wskaż 2-4 skille, od których warto zacząć, z jednym zdaniem „dlaczego”:

| Sytuacja w profilu | Proponuj |
| --- | --- |
| etap `discovery`, brak danych o rynku | `market-research`, `competitors` |
| `monetyzacja: TBD` | `business-model` |
| `north_star: TBD` | `metrics` |
| branża regulowana lub rynek spoza UE | `compliance-scan` |
| `strona_publiczna: tak` i istniejąca strona | `seo-audit` |
| materiały z warsztatów do uporządkowania | `pd-workshops`, potem `users`, `prd` |
| klient czeka na ofertę / wycenę | `story-map` (zakres jako podstawa wyceny przez zespół) |
| dokument wypełniony wstępnie z deklaracji (np. `competitors.md`, `swot.md`) | jego skill-właściciel — weryfikacja źródeł i uzupełnienie luk |

## Struktura odpowiedzi

```
Projekt: <nazwa> — utworzony / uzupełniony.
Profil: projects/<nazwa>/context/docs/context.md
Wypełnione wstępnie: <pliki> (źródło: <materiały>)
Bez podstawy (TBD): <pliki>
Niewiadome: <liczba> pozycji (lista w context.md)
Kod: sklonuj repo aplikacji do projects/<nazwa>/code/<nazwa-repo>/ (np. code/app/) i uzupełnij link w code/sample.md.
Proponowane kolejne kroki:
- /<skill> — <dlaczego>
```
