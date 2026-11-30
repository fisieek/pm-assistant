---
name: roadmap
description: Roadmapa Now / Next / Later oparta o outcomes (opcjonalnie kwartały) — metryki, priorytety, release'y ze story mapy, zależności, pojemność zespołu, sekcja „Nie robimy” i widok dla klienta. Użyj przy planowaniu fazy lub zmianie priorytetów.
---

# Roadmapa

## Cel

Pokazać **kierunek produktu i kolejność problemów do rozwiązania** — tak, żeby zespół wiedział, co dalej, a klient rozumiał, dlaczego w tej kolejności. Roadmapa to plan oparty o cele, nie lista obiecanych funkcji z datami.

## Zanim zaczniesz

1. Przeczytaj profil, `metrics.md`, `prd.md`, najnowszy `research/priorytety-*.md`, `story-map-*.md`, `raid.md` (zależności), `decisions.md`, `team.md`, aktualny `roadmap.md`.
2. Zapytaj o format, jeśli nie wynika z dokumentacji:
   - **Now / Next / Later** (domyślnie) — gdy plan jest elastyczny;
   - **Kwartały** — gdy umowa lub klient wymaga dat. Wtedy daty dla „Now”, dla dalszych kwartałów zakresy i niższa pewność.

## Zadanie

1. **Tematy (outcomes)** — każdy element roadmapy to problem lub cel, nie funkcja: „Użytkownik w 10 minut widzi pierwszy budżet” zamiast „Import CSV”. Funkcje są w środku jako inicjatywy.
2. **Każdy element:** outcome · metryka (z `metrics.md`) · inicjatywy · pewność (wysoka / średnia / niska) · zależności · rozmiar (S/M/L, od zespołu).
3. **Kolumny:**
   - **Now** — w realizacji lub zobowiązane; szczegóły znane;
   - **Next** — zaplanowane, zakres do doprecyzowania;
   - **Later** — kierunek, dużo niewiadomych.
4. **Pojemność** — porównaj „Now” z możliwościami zespołu (`team.md`, estymacje). Przeładowanie → zgłoś i zaproponuj, co przesunąć.
5. **Nie robimy** — świadomie odrzucone lub odłożone pomysły z powodem.
6. **Spójność** — rozjazd z PRD, umową lub decyzjami w `decisions.md` → zgłoś jako punkt do decyzji, nie poprawiaj sam.

## Struktura `context/docs/roadmap.md`

```markdown
# Roadmapa: [Projekt]
**Stan na:** YYYY-MM-DD · **Format:** Now/Next/Later | kwartały · **Cel główny:** · **North Star:**

## Now
| Outcome | Metryka | Inicjatywy | Pewność | Zależności | Rozmiar |
## Next
## Later
## Nie robimy (i dlaczego)
## Ryzyka i założenia roadmapy
## Widok dla klienta
Krótka wersja bez wewnętrznych estymacji: 3 kolumny, po 1 zdaniu na element.
## Historia zmian
| Data | Zmiana | Powód |
```

Jeśli plik istnieje — **nie nadpisuj historii**. Pokaż listę zmian (co przesuwa się między Now / Next / Later, co dochodzi, co wypada i dlaczego) i dopiero po zgodzie zaktualizuj treść oraz dopisz wiersz w „Historii zmian” (`.claude/shared/docs-conventions.md`). Diagram Mermaid `timeline` lub `gantt` dodaj tylko przy formacie kwartalnym.

## Na koniec

Podsumuj, co się zmieniło względem poprzedniej wersji, i zaproponuj: `status-report` (komunikacja zmiany do klienta), `docs-sync` (publikacja w Confluence), ustalenie rozmiaru z zespołem dla elementów „Next” bez rozmiaru.
