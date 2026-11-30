---
name: project-update
description: Aktualizacja dokumentacji projektu po nowym materiale (transkrypcja, mail, decyzja, analityka, testy, prototyp) — mapa wpływu na pliki w context/, sprzeczności i plan zmian; edycja ZAWSZE dopiero po zgodzie. Użyj, gdy coś nowego może zdezaktualizować dokumentację.
---

# Project update

## Cel

Jedna nowa informacja często dotyka kilku dokumentów naraz: decyzja klienta zmienia PRD, roadmapę i RAID; wyniki analityki — metryki i priorytety; nowy rynek — profil, compliance i konkurencję. Ten skill **znajduje wszystkie miejsca do aktualizacji, pokazuje plan zmian i edytuje dopiero po zgodzie** — żeby dokumentacja była spójna, a nic nie zmieniało się po cichu.

## Zasada nadrzędna

Konwencje plików, wersjonowania i zgody → `.claude/shared/docs-conventions.md`.

**Żadnej edycji bez zgody.** Najpierw pełna lista: które pliki, jakie zmiany, na jakiej podstawie. Edytujesz tylko to, co użytkownik wyraźnie zatwierdził. Brak odpowiedzi ≠ zgoda.

## Zanim zaczniesz

1. Ustal projekt (`projects/<p>/`). Niejasne → zapytaj.
2. Przyjmij materiał: wklejony tekst, plik, link, eksport. Zapisz, skąd jest i z jakiego dnia.
3. Przeczytaj profil (`context.md`) i zrób inwentaryzację `context/`:
   - `docs/` — wszystkie istniejące pliki (to one są celem aktualizacji);
   - `delivery/` — aktualny budżet / oferta, otwarte CR-y, ostatni status;
   - `research/`, `meetings/`, `design/` — jako kontekst.
4. Jest kod w `code/` i materiał dotyczy implementacji → sprawdź stan w kodzie (tylko odczyt).

## Krok 1. Parafraza

1-3 zdania: co nowego wnosi materiał. Wypisz **konkretne nowe fakty** (decyzje, zmiany zakresu, liczby, terminy, ryzyka, wnioski), każdy z krótkim cytatem lub wskazaniem miejsca w źródle. Oddziel fakty od interpretacji i pomysłów („klient zdecydował” ≠ „klient rozważa”).

## Krok 2. Mapa wpływu

Dla każdego faktu sprawdź, których plików dotyczy. Typowe powiązania:

| Nowa informacja | Pliki do sprawdzenia |
|---|---|
| Decyzja klienta / zespołu | `decisions.md`, `prd.md`, `roadmap.md`, `story-map-*.md`, `raid.md` |
| Zmiana zakresu | `prd.md` (+ „Poza zakresem”), `story-map-*.md`, `roadmap.md` → **CR** (`change-request`), budżet do weryfikacji z zespołem |
| Nowe ryzyko, problem, zależność, założenie | `raid.md` |
| Użytkownik, rola, ból, potrzeba | `users.md`, `context.md` (`uzytkownik_glowny`, `problem_glowny`) |
| Rynek, kraj, język | profil (`rynki`, `jezyki`, `regulacje`), `market.md`, `compliance.md`, `competitors.md` |
| Model, cennik, monetyzacja | `business-model.md`, profil (`monetyzacja`, `model`) |
| Cel, KPI, wyniki analityki | `metrics.md` (baseline, cele), `tracking-plan.md`, profil (`cel_biznesowy`, `north_star`) |
| Konkurent, benchmark | `competitors.md`, `swot.md` |
| Regulacja, wymóg prawny | `compliance.md`, `raid.md`, `prd.md` (wymagania niefunkcjonalne) |
| Termin, faza, budżet | `roadmap.md`, `raid.md`, profil (`etap`) |
| Wnioski z prototypu / testów | `users.md`, `prd.md`, `story-map-*.md`, `decisions.md`, `raid.md` |
| Publiczne strony, SEO | `seo-plan.md`, `prd.md` |
| Terminy branżowe, osoby | `glossary.md`, `team.md` |
| Narzędzia (Jira, Confluence, analityka) | profil (`backlog`, `dokumentacja`, `analityka`), `docs-sync.md` |

Nie ograniczaj się do tabeli — przejrzyj każdy istniejący plik w `docs/`. Pliku, którego nie ma, nie twórz w ramach aktualizacji; zaproponuj odpowiedni skill (np. brak `metrics.md` → `metrics`).

## Krok 3. Plan zmian — ZAWSZE przed edycją

Pokaż plan w tym formacie i poczekaj na decyzję:

```markdown
## Plan aktualizacji: [projekt] · źródło: [materiał, data]

### Zmiany
| # | Plik | Sekcja | Zmiana (krótko) | Typ | Podstawa w źródle |
|---|---|---|---|---|---|
| 1 | docs/prd.md | Zakres MVP | Dodać eksport PDF raportu | dodanie | „…eksport do PDF musi być w MVP” (00:14:20) |
| 2 | docs/raid.md | Ryzyka | R-07: termin integracji z bankiem | dodanie | mail z 12.11 |
| 3 | docs/roadmap.md | Now | Przesunąć „Powiadomienia” do Next | zmiana | decyzja na spotkaniu |

### Profil produktu (osobna zgoda)
| Pole | Było | Będzie | Podstawa |
|---|---|---|---|

### Sprzeczności — potrzebna Twoja decyzja
- [plik/sekcja] mówi X, nowy materiał mówi Y. Który stan obowiązuje?

### Do weryfikacji, bez edycji
- `delivery/…` — budżet / oferta oparte na starym zakresie; proponuję `change-request` i weryfikację z zespołem
- `research/…` — analiza z datą, nie edytuję; ewentualnie nowa analiza

### Bez zmian
(pliki sprawdzone, których materiał nie dotyczy — jedna linia)
```

Użytkownik może: zatwierdzić całość („tak”), wybrać numery („1, 3”), zmienić treść pozycji albo odrzucić. Sprzeczności i profil wymagają osobnej, wyraźnej decyzji — nie rozstrzygaj ich sam.

## Krok 4. Edycja — tylko zatwierdzone pozycje

- **Precyzyjne zmiany**, nie przepisywanie całych plików. Zachowaj strukturę, styl i istniejące identyfikatory (R-/A-/I-/D- w RAID, numery CR, ID historyjek).
- W miejscu zmiany zostaw ślad źródła, gdy pasuje do formatu pliku (np. „(źródło: spotkanie 2026-11-20)”).
- Plik ma sekcję „Historia zmian” → dopisz wiersz: data, co, źródło. Profil → zaktualizuj `zaktualizowano`.
- Decyzje → `decisions.md` w formacie z `.claude/shared/docs-conventions.md` (ID `DEC-NN`, data, decyzja, kontekst i uzasadnienie, alternatywy, kto, źródło).
- Liczby z zewnątrz → zasady z `.claude/shared/research.md` (źródło, data, pewność).
- Jeśli w trakcie edycji wyjdzie coś spoza planu → nie dopisuj, tylko zgłoś jako nową pozycję do zgody.

### Czego ten skill nie robi

- Nie edytuje `code/` ani `prototypes/`.
- Nie przelicza wycen i nie zmienia zakresu „na skróty” — zmiana zakresu idzie przez `change-request`.
- Nie modyfikuje plików w `research/` (to zapis stanu z danego dnia) ani gotowych notatek w `meetings/`.
- Nie wysyła niczego do Jiry, Confluence ani Notion — tylko proponuje.

## Krok 5. Zapis źródła

Jeśli materiał nie jest jeszcze w projekcie, zaproponuj jego zapis:
- transkrypcja → `meetings/YYYY-MM-DD-temat-transkrypcja.md` (przyrostek obowiązkowy — nazwa bez niego jest zarezerwowana dla notatki); notatkę ze spotkania lepiej przygotować skillem `meeting-transcript-summary`;
- dokument od klienta → `context/` w odpowiednim folderze lub link w `context.md`;
- eksport analityki → `research/`.

## Na koniec

- Podsumuj: zmienione pliki (lista z linkami), pozycje odrzucone, otwarte sprzeczności, rzeczy do weryfikacji.
- Zaproponuj kolejne kroki tylko, gdy wynikają ze zmian: `change-request`, `prioritize`, `roadmap`, `docs-sync` (publikacja w Confluence / Notion), `backlog-sync` (aktualizacja ticketów) — zawsze po podglądzie i zgodzie.
