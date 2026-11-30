# Konwencje dokumentacji projektu

Wspólne zasady dla wszystkich skilli, które tworzą lub zmieniają pliki w `projects/<nazwa>/context/`.

## 1. Dokumenty żywe — jedna aktualna wersja

Pliki w `context/docs/` (`prd.md`, `roadmap.md`, `users.md`, `market.md`, `competitors.md`, `business-model.md`, `metrics.md`, `compliance.md`, `raid.md`, `decisions.md`, `story-map-<temat>.md`, `tracking-plan.md`, `seo-plan.md`, `swot.md`…) mają **zawsze jedną, aktualną wersję pod stałą nazwą**. Inne skille czytają je właśnie pod tą nazwą.

- Plik istnieje → **aktualizacja w miejscu**, nie nowy plik obok (`prd-v2.md`, `market-2.md` są niewidoczne dla innych skilli).
- Duża przebudowa, przy której warto zachować poprzednią wersję → przed zmianą skopiuj obecny plik do `context/docs/archive/<nazwa>-YYYY-MM-DD.md` (za zgodą), potem zaktualizuj plik główny.
- Na końcu pliku sekcja **Historia zmian**: `| Data | Zmiana | Źródło |`. Szablony w skillach jej nie powtarzają — przy tworzeniu pliku dodaj ją z pierwszym wierszem („utworzono”), a jeśli istniejący plik jej nie ma, dodaj ją przy pierwszej aktualizacji. Każda aktualizacja dopisuje wiersz.
- Pliki z datą w `research/` i `delivery/` to zapis stanu z danego dnia — nowa analiza = nowy plik z nową datą, starych nie edytuj. Wyjątek: plik CR-a (`delivery/cr-NNN-*.md`) — status i sekcję „Decyzja” uzupełnia skill `change-request`, gdy użytkownik poda decyzję (to podanie decyzji jest zgodą na tę jedną zmianę).

## 2. Zgoda przed zmianą istniejącego pliku

- **Nowy plik**, o który użytkownik prosi (np. pierwszy `market.md`) — skill może go utworzyć bez osobnego pytania.
- **Zmiana istniejącego pliku w `context/`** (poza wyjątkiem dla CR-a z sekcji 1) — najpierw lista zmian (plik · sekcja · co się zmienia · na jakiej podstawie), zapis dopiero po wyraźnym „tak”. Dotyczy to także „dopisania” pozycji do `raid.md`, `decisions.md`, sekcji „Integracje” w `context.md` i kluczy Jiry w story mapie.
- Jedna zgoda obejmuje jedną pokazaną listę zmian, nie kolejne.
- Profil produktu (frontmatter `context.md`) — zasady w `.claude/shared/product-profile.md`.
- Duże aktualizacje wielu plików naraz → skill `project-update`.

## 3. `decisions.md` — log decyzji

```markdown
# Decyzje: [Projekt]

| ID | Data | Decyzja | Kontekst i uzasadnienie | Rozważane alternatywy | Kto zdecydował | Źródło |
| --- | --- | --- | --- | --- | --- | --- |
| DEC-01 | 2026-11-20 | … | … | … | klient (Anna K.) | meetings/2026-11-20-workshop.md |
```

- ID: `DEC-01`, `DEC-02`… (prefiks `D-` jest zajęty przez zależności w RAID).
- Decyzji się nie usuwa. Zmiana decyzji = nowy wiersz z odwołaniem do poprzedniej („zastępuje DEC-03”).

## 4. `raid.md` — ID pozycji

Format tabel → skill `status-report`. ID: `R-01` ryzyka · `A-01` założenia · `I-01` problemy · `D-01` zależności. Zamkniętych pozycji nie usuwaj — zmień status.

## 5. Nazwy plików

| Co | Gdzie i jak |
| --- | --- |
| Transkrypcja spotkania | `meetings/YYYY-MM-DD-temat-transkrypcja.md` |
| Notatka ze spotkania | `meetings/YYYY-MM-DD-temat.md` (skill `meeting-transcript-summary`) |
| Przygotowanie do sprint review | `meetings/YYYY-MM-DD-sprint-review-przygotowanie.md` (wewnętrzne, nie publikować) |
| Audyt / diagnoza SEO | `research/seo-audit-YYYY-MM-DD.md`, `research/seo-diagnoza-YYYY-MM-DD.md` |
| Analityka, priorytety | `research/analytics-YYYY-MM-DD-<temat>.md`, `research/priorytety-YYYY-MM-DD.md` |
| CR, status | `delivery/cr-NNN-<temat>.md`, `delivery/status-YYYY-MM-DD.md` |
| Import do Jiry (bez integracji) | `delivery/jira-import-YYYY-MM-DD.csv` |
| Notatka z prototypu | `design/prototype-<slug>.md` |
| Scenariusz wywiadów IDI / wnioski | `docs/idi-<obszar>.md`, `research/idi-<obszar>-wnioski-YYYY-MM-DD.md` (skill `idi`) |
| Mapa synchronizacji z Confluence / Notion | `docs/docs-sync.md` (skill `docs-sync`) |

Daty zawsze `YYYY-MM-DD`. Nigdy nie nadpisuj transkrypcji.
