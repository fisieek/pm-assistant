---
name: backlog-sync
description: Jira (lub narzędzie z profilu) — pobieranie backlogu, sprintu, epika lub zgłoszenia; dodawanie i edycja historyjek, komentarze. Każdy zapis po podglądzie i zgodzie, nic nie jest usuwane. Użyj, gdy trzeba coś pobrać z Jiry albo dodać lub zaktualizować storki.
---

# Backlog sync (Jira)

## Cel

Połączyć pracę w tej przestrzeni z backlogiem zespołu: **czytać** stan z Jiry jako kontekst i **zapisywać** gotowe historyjki bez ręcznego przeklejania — zawsze pod kontrolą użytkownika.

## Zanim zaczniesz

1. Profil → pole `backlog` (np. `Jira: SPW`). Brak → zapytaj o narzędzie i klucz projektu, zaproponuj zapis w profilu.
2. Narzędzie podpięte? Szukaj narzędzi Atlassian (`atlassian` / `jira` w nazwie). Brak → instrukcja z `.claude/shared/integrations.md` i tryb bez integracji (niżej).
3. Inne narzędzie niż Jira (np. Linear) → ta sama logika i zasady, inne narzędzia MCP.
4. Zasady zapisu → `.claude/shared/integrations.md` (sekcja o zapisie do systemów zewnętrznych). **Obowiązują zawsze.**

## Odczyt

| Potrzeba | Przykład JQL |
| --- | --- |
| Backlog projektu | `project = SPW AND statusCategory != Done ORDER BY rank` |
| Aktywny sprint | `project = SPW AND sprint in openSprints()` |
| Epik z historyjkami | `parent = SPW-12` |
| Zmiany z ostatnich 2 tygodni | `project = SPW AND updated >= -14d` |
| Szukanie duplikatów | `project = SPW AND summary ~ "import CSV"` |

Wynik pokaż jako zwięzłą tabelę (klucz, tytuł, typ, status, priorytet, epik). Pobieraj tylko pola potrzebne do zadania.

## Zapis — dodawanie historyjek

1. Wejście: historyjki w formacie skilla `user-stories` (z rozmowy, story mapy lub pliku).
2. **Sprawdź duplikaty** (JQL po tytule / słowach kluczowych). Podobne zgłoszenie istnieje → zaproponuj aktualizację zamiast nowego.
3. **Mapowanie pól:**
   - Summary = Tytuł;
   - Description = Story + Kryteria akceptacji (lista) + Uwagi;
   - Typ = Story (lub Task / Bug, jeśli wynika z treści);
   - Epik / parent, etykiety — jeśli znane; priorytet — tylko jeśli wynika z materiałów (np. z `prioritize`) i jest widoczny w podglądzie.
   Pola niestandardowe (story points, komponenty) różnią się między instancjami — przy pierwszym użyciu sprawdź dostępne pola i zaproponuj zapis ustalonego mapowania w sekcji „Integracje” w `context.md` (zapis po zgodzie).
4. **Podgląd** — tabela: co powstanie, w którym projekcie, pod którym epikiem. Maks. ~20 pozycji w jednej paczce.
5. **Zapis dopiero po wyraźnym „tak”.**
6. Po zapisie: lista kluczy z linkami; zaproponuj dopisanie kluczy przy historyjkach w `story-map-*.md`, jeśli stamtąd pochodziły (zapis po zgodzie — `.claude/shared/docs-conventions.md`).

## Zapis — aktualizacja i komentarze

- Edycja opisu, kryteriów akceptacji, etykiet: pokaż **przed / po** dla każdego pola, potem zgoda.
- Komentarz: pokaż treść, potem zgoda.
- **Nie zmieniaj** statusu, osoby przypisanej, sprintu ani priorytetu istniejących zgłoszeń bez wyraźnej prośby; gdy prośba jest — tabela przed / po i zgoda (`.claude/shared/integrations.md`). **Nigdy nie usuwaj** zgłoszeń.

## Tryb bez integracji

Przygotuj plik CSV do importu w Jirze (kolumny: Summary, Issue Type, Description, Priority, Labels, Parent) w `context/delivery/jira-import-YYYY-MM-DD.csv` albo tekst gotowy do wklejenia.

## Język

Historyjki w języku, w którym pracuje zespół / klient (sprawdź istniejące zgłoszenia).
