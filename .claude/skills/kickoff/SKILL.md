---
name: kickoff
description: Start nowego projektu lub uporządkowanie istniejącego — 5 pytań biznesowych, parafraza, struktura folderów w /projects i profil produktu w context.md, z którego korzystają pozostałe skille. Użyj przy nowym kliencie, projekcie lub projekcie bez profilu.
---

# Kickoff — start projektu i profil produktu

## Cel

Jeden punkt wejścia do każdego projektu. Po kickoffie projekt ma:
- pełną strukturę folderów i plików,
- **profil produktu** (frontmatter w `context.md`) — biznesową bazę, z której korzystają wszystkie inne skille,
- listę niewiadomych z właścicielami,
- rekomendację, od czego zacząć dalszą pracę.

Schemat profilu i zasady jego użycia → `.claude/shared/product-profile.md`.

## Tryby

- **Nowy projekt** — folder `projects/<nazwa>/` nie istnieje → pełna ścieżka poniżej.
- **Istniejący projekt bez profilu** — nie twórz struktury od nowa. Przeczytaj `context/docs/`, `meetings/` i (jeśli jest) `code/`, wypełnij profil tym, co już wiadomo, i **pytaj tylko o brakujące pola**. Istniejącego `context.md` **nie nadpisuj szablonem**: dopisz wyłącznie frontmatter na samej górze, treść pod nim zostaw bez zmian. Przed zapisem pokaż proponowany frontmatter i listę plików do dołożenia (z `TBD`) — zapis po zgodzie (`.claude/shared/docs-conventions.md`).

## Przebieg

### 1. Intro (2-3 zdania)

Powiedz, co się wydarzy: zadasz 5 pytań, na ich podstawie powstanie struktura projektu i profil, z którego korzystają pozostałe skille. Na każde pytanie można odpowiedzieć „nie wiem” — trafi wtedy na listę niewiadomych.

Jeśli użytkownik nie podał nazwy projektu i klienta — zapytaj o nie w tym samym kroku. Nazwa folderu = nazwa projektu (małe litery, myślniki).

### 2. Pięć pytań

Zadaj wszystkie w jednej wiadomości, ponumerowane, z krótkimi podpowiedziami. Podpowiedzi branż i rynków weź z `AGENTS.md`.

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

Zanim zapiszesz pliki, streść projekt w 4-5 punktach („Tak rozumiem ten projekt: …”) i poproś o potwierdzenie lub korektę. To jedyny moment, w którym czekasz na odpowiedź przed zapisem.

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
│   ├── delivery/           wyceny, change requesty, statusy: estimate-, cr-NNN-, status-YYYY-MM-DD.md
│   ├── design/             makiety, linki do Figmy
│   └── meetings/           notatki: YYYY-MM-DD-temat.md, transkrypcje: YYYY-MM-DD-temat-transkrypcja.md
└── code/
    └── sample.md           link do repo aplikacji i wskazówka, od czego zacząć czytanie
```

- Foldery `research/`, `delivery/`, `design/`, `meetings/` utwórz z pustym `.gitkeep`. Pliki i foldery twórz narzędziem Write (tworzy brakujące katalogi) — komendy Bash dotyczące ścieżki `code/` (np. `mkdir …/code`) blokuje hook `.claude/hooks/guard-bash.sh`; `code/sample.md` zapisz narzędziem Write. Folder `prototypes/` powstaje dopiero przy pierwszym prototypie (skill `prototype`).
- Pliki bez danych: tylko jedno słowo `TBD` — wyjątki: `context.md`, `raid.md` i `decisions.md` (niżej).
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

**`raid.md`** — założenia z rozmowy (np. „zakładamy, że klient ma licencję KNF”) wpisz jako pozycje w sekcji Założenia. Szablon RAID → skill `status-report`.

**`decisions.md`** — nagłówek i pusta tabela w formacie z `.claude/shared/docs-conventions.md` (ID `DEC-NN`).

**`glossary.md`** — terminy branżowe, które padły w odpowiedziach (jeśli były).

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
| klient czeka na ofertę / wycenę | `story-map`, potem `estimate` |

## Struktura odpowiedzi

```
Projekt: <nazwa> — utworzony / uzupełniony.
Profil: projects/<nazwa>/context/docs/context.md
Niewiadome: <liczba> pozycji (lista w context.md)
Kod: sklonuj repo aplikacji do projects/<nazwa>/code/<nazwa-repo>/ (np. code/app/) i uzupełnij link w code/sample.md.
Proponowane kolejne kroki:
- /<skill> — <dlaczego>
```
