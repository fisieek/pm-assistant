# Przykładowe projekty

> ## ⚠️ W folderze **projects** znajdują się trzy **przykładowe projekty**. To moje realne aplikacje open source, zbudowane z pomocą AI (kod jest publiczny na GitHubie, linki w `code/sample.md`). Dokumentacja w `context/` jest wypełniona tylko częściowo (`context.md`, `swot.md`) i nie zawiera żadnych danych biznesowych — służy wyłącznie jako demonstracja struktury.
>
> Stwórz własny podział na projekty, nad którymi pracujesz. Każdy folder to osobny projekt.

---

## Struktura

```
projects/<nazwa-projektu>/
├── context/
│   ├── docs/               dokumenty żywe — jedna aktualna wersja
│   │   ├── context.md      profil produktu (frontmatter) + kontekst projektu — zacznij tutaj (/kickoff)
│   │   ├── team.md         kto jest kim w zespole, jak się komunikujemy
│   │   ├── glossary.md     terminologia używana w projekcie, specyficzna dla branży klienta
│   │   ├── roadmap.md      co, kiedy, dlaczego w tej kolejności (/roadmap)
│   │   ├── prd.md          zakres bieżącej wersji (/prd)
│   │   ├── swot.md         pozycja produktu na rynku (/swot-analysis)
│   │   ├── users.md        persony użytkowników (/users)
│   │   ├── raid.md         ryzyka, założenia, problemy, zależności (/status-report)
│   │   ├── decisions.md    log decyzji projektowych
│   │   ├── market.md, competitors.md, business-model.md, metrics.md, compliance.md   (tworzą skille o tych nazwach)
│   │   ├── story-map-<temat>.md, tracking-plan.md, seo-plan.md, idi-<obszar>.md, docs-sync.md
│   │   ├── podsumowanie-warsztatow.md   raport z warsztatów discovery (/pd-workshops)
│   │   └── archive/        poprzednie wersje dokumentów po dużych przebudowach (opcjonalnie)
│   ├── research/           analizy z datą: seo-audit-, seo-diagnoza-, analytics-, priorytety-YYYY-MM-DD.md, eksporty CSV
│   ├── delivery/           oferta i budżet od zespołu, change requesty, statusy: cr-NNN-, status-YYYY-MM-DD.md, jira-import-YYYY-MM-DD.csv
│   ├── design/             makiety, linki do Figmy, notatki z prototypów: prototype-<slug>.md
│   └── meetings/           notatki i transkrypcje: YYYY-MM-DD-temat.md, YYYY-MM-DD-temat-transkrypcja.md
├── code/                   kod aplikacji, do wglądu i zrozumienia działania funkcjonalności (tylko odczyt)
└── prototypes/             lokalne kopie repo na gałęziach prototype/* (/prototype) — gitignored, tworzone na żądanie
```

Powyższa struktura pozwala na zachowanie szczegółowych informacji o projekcie. Dzięki temu nie musisz w każdej sesji tłumaczyć branży, produktu i występujących zależności, tylko rozpoczynasz wiedząc, że Twój PM-Assistant zna kontekst. Ale po kolei.

- **Context** - krótki opis klienta, branży, problemu, który rozwiązujesz, globalnej wizji.
- **PRD** - serce systemu, dokładny opis Twojego produktu (lub aktualnej wersji, nad którą pracujesz), wymagań biznesowych. Idealnie, gdyby znalazło się tam wszystko, co pojawiło się podczas procesu discovery, zarówno podczas rozmów z klientem, jak i podczas analizy rynku.
- **Roadmap** - cele i wizja produktu na kolejne miesiące i lata. Otwiera szerszy kontekst dla asystenta.
- **SWOT** - krótka analiza SWOT, która daje dodatkową wartość przy ocenie potencjalnych rozwiązań.
- **Glossary** - szczególnie ważny plik dla projektów w niszowych branżach, które wymagają uszczegółowienia. Warto zawrzeć wszystkie słówka, których używacie w projekcie wraz z krótkim wyjaśnieniem, by nie trzeba było za każdym razem opisowo tłumaczyć, co masz na myśli.
- **Team** - dodatkowy plik, w którym opisujesz dla asystenta swój zespół, czy osoby od strony klienta. Warto dla lepszego zrozumienia zależności.
- **Users** - persony użytkowników z bólami, potrzebami i celami. Powstaje z materiałów z warsztatów i wywiadów.
- **Design** - folder, który możesz traktować jako wizualny kontekst dla asystenta.
- **Meetings** - folder z plikami, w których znajdują się transkrypcje lub podsumowania spotkań. Przydatne, gdy chcesz na ich podstawie przedyskutować potencjalne rozwiązania lub upewnić się, że w ten sam sposób rozumiesz wymagania biznesowe. Konwencja nazw: transkrypcja `YYYY-MM-DD-temat-transkrypcja.md`, notatka ze spotkania `YYYY-MM-DD-temat.md`, notatka przygotowana przed sprint review `YYYY-MM-DD-sprint-review-przygotowanie.md`. Dzięki temu skille nie nadpisują sobie nawzajem plików.
- **Code** - opcjonalny: w fazie discovery kodu często jeszcze nie ma, a PM nie zawsze ma dostęp do repozytorium klienta — wtedy asystent pracuje na samej dokumentacji. Jeśli dostęp jest, warto z niego korzystać. Nareszcie my, produktowcy, mamy w rękach narzędzie pozwalające nam, poprzez rozmowy z np. Claude, omówić i przygotować potencjalne rozwiązania i dobudowywać prototypy funkcjonalności do istniejącej wersji. Folder jest ignorowany przez git — sklonuj repo aplikacji zawsze do podfolderu (np. `code/app/`; tylko taki układ obejmują blokady edycji), a w `code/sample.md` zostaw link i wskazówkę, od czego zacząć czytanie. Konwencje nazw i wersji dokumentów → `.claude/shared/docs-conventions.md`.

Jak widzisz, lista jest dość długa, ale uzupełnienie jej na początku daje Ci pewność, że Twój PM-Assistant podąża za Tobą i jest w tym samym miejscu projektu, co Ty.
Nie musisz wypełniać wszystkich plików i folderów, to od Ciebie zależy, jak dużo elementów przekażesz asystentowi. Puste miejsca oznaczaj jako `TBD`.

Skill, który tworzy nowy projekt z folderami, plikami i profilem produktu na start → `/kickoff`.
