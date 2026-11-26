---
name: status-report
description: Raport statusowy RAG dla klienta lub zespołu (co zrobione, co dalej, ryzyka, decyzje od klienta, budżet, CR) i prowadzenie RAID logu. Użyj przy cyklicznym raportowaniu, przed spotkaniem z klientem lub do aktualizacji RAID.
---

# Status report i RAID log

## Cel

Dać klientowi i zespołowi **uczciwy obraz stanu projektu w 2 minuty czytania**: gdzie jesteśmy, co zagraża celom i jakich decyzji potrzebujemy. Raport jest draftem — wysyłka tylko na wyraźną prośbę.

## Zanim zaczniesz

1. Ustal: odbiorca (klient / sponsor / zespół / steering), okres, język (PL / EN — wg klienta).
2. Zbierz dane:
   - poprzedni `context/delivery/status-*.md` (żeby pokazać zmianę);
   - zadania z okresu: Jira przez `backlog-sync` (tylko odczyt) albo lista od użytkownika;
   - notatki ze spotkań z okresu (`context/meetings/`);
   - `raid.md`, `decisions.md`, `roadmap.md`, otwarte `cr-*.md`;
   - budżet / spalenie godzin — tylko jeśli użytkownik poda.

## Status RAG — kryteria

| Status | Znaczenie |
| --- | --- |
| 🟢 Green | zgodnie z planem; ryzyka pod kontrolą |
| 🟡 Amber | odchylenie lub istotne ryzyko; jest plan naprawczy, cel nadal osiągalny |
| 🔴 Red | cel (termin, zakres, budżet) zagrożony bez decyzji lub wsparcia klienta |
| ⚪ Brak danych | nie da się ocenić — **nie oznaczaj jako Green** |

Oceniaj osobno: zakres, harmonogram, budżet, jakość, zespół. Status ogólny = najgorszy z istotnych wymiarów, chyba że użytkownik uzasadni inaczej. Każdy status ma jedno zdanie „dlaczego”.

## Struktura raportu `context/delivery/status-YYYY-MM-DD.md`

```markdown
# Status: [Projekt] — [okres]
**Status ogólny:** 🟢/🟡/🔴/⚪ · **Odbiorca:** · **Poprzedni status:**

## TL;DR (3 zdania)
## Status per obszar
| Obszar | Status | Dlaczego | Zmiana vs poprzednio |
## Co dowieźliśmy (język wartości dla użytkownika, nie zadań technicznych)
## Co dalej (najbliższy okres)
## Ryzyka i problemy (top 3 z RAID)
## Decyzje potrzebne od klienta
| Decyzja | Kontekst | Do kiedy | Konsekwencja braku decyzji |
## Zmiany zakresu (CR)
## Budżet (jeśli dane)
```

## RAID log — `context/docs/raid.md`

Tryb „aktualizuj RAID”: przejrzyj notatki, CR-y i raport, zaproponuj nowe pozycje oraz zmiany statusów, pokaż listę zmian i **zapisz dopiero po wyraźnym „tak”** (`.claude/shared/docs-conventions.md`). Brak `raid.md` (albo plik zawiera tylko `TBD`) → utwórz go z szablonu poniżej.

```markdown
# RAID: [Projekt]
**Aktualizacja:** YYYY-MM-DD

## Ryzyka
| ID | Ryzyko | Prawdopodobieństwo (W/Ś/N) | Wpływ (W/Ś/N) | Właściciel | Mitygacja | Status |
## Założenia
| ID | Założenie | Kto weryfikuje | Do kiedy | Status |
## Problemy (Issues)
| ID | Problem | Wpływ | Właściciel | Następny krok | Status |
## Zależności
| ID | Zależność (od kogo / czego) | Na co wpływa | Termin | Status |
```

ID: `R-01`, `A-01`, `I-01`, `D-01` (zależności; decyzje w `decisions.md` mają prefiks `DEC-`). Zamkniętych pozycji nie usuwaj — zmień status na „zamknięte”.

## Zasady

- Bez upiększania: jeśli coś jest opóźnione — napisz o ile i dlaczego.
- Rozjazd między stanem w Jirze a roadmapą lub PRD → osobny punkt do omówienia.
- Raport to draft. Wysyłka mailem / na Slacku / publikacja w Confluence (`docs-sync`) — tylko na wyraźną prośbę.
