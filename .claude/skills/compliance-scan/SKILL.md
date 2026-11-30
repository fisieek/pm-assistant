---
name: compliance-scan
description: Przegląd regulacji branża × rynek (RODO, EAA, AI Act, PSD2, DORA, COPPA, CCPA, PDPL…) → wymagania niefunkcjonalne, wpływ na zakres i wycenę, pytania do prawnika. Nie jest poradą prawną. Użyj w branży regulowanej, przy nowym rynku lub danych wrażliwych.
---

# Compliance scan

## Cel

Wcześnie zobaczyć, **które regulacje prawdopodobnie dotyczą produktu i co z nich wynika dla zakresu** — zanim pojawią się w wycenie jako niespodzianka. Wynik to lista tematów do weryfikacji z prawnikiem / DPO / compliance klienta oraz wymagania niefunkcjonalne do PRD.

> **To nie jest porada prawna.** Każdy wynik oznaczaj jako wstępny przegląd do weryfikacji przez specjalistę. Napisz to również w dokumencie.

## Zanim zaczniesz

1. Przeczytaj profil (`branza`, `rynki`, `model`, `regulacje`), `prd.md`, `context.md` (ograniczenia), `business-model.md`.
2. Przeczytaj `.claude/shared/research.md` — regulacje zmieniają się często; katalog w `references/regulations.md` to tylko punkt startowy.
3. Jeśli `context/docs/compliance.md` istnieje — aktualizujesz go w miejscu: pokaż listę zmian i zapisz po zgodzie (`.claude/shared/docs-conventions.md`).

## Zadanie

1. **Inwentaryzacja danych i działań** (krótko, dopytaj o braki):
   - jakie dane przetwarzamy: osobowe, finansowe, zdrowotne, biometryczne, dzieci, lokalizacja;
   - czyje (konsument / firma / uczeń / pacjent) i gdzie są przechowywane (region chmury);
   - czy produkt: obsługuje płatności lub pieniądze, doradza finansowo, udziela kredytu, używa AI do decyzji o ludziach, jest platformą z treściami użytkowników, sprzedaje konsumentom online;
   - zewnętrzni dostawcy (chmura, płatności, analityka, AI).
2. **Mapa regulacji** — z `references/regulations.md` wybierz pozycje pasujące do branży, rynków i działań. **Zweryfikuj aktualny stan** każdej istotnej pozycji (wg `research.md`) — daty wejścia w życie, nowelizacje, transpozycje.
3. **Ocena per regulacja:** dotyczy — `tak` / `prawdopodobnie` / `nie` / `do ustalenia` + jedno zdanie dlaczego.
4. **Wymagania niefunkcjonalne (NFR)** — dla regulacji `tak` / `prawdopodobnie`: konkretne wymagania produktowe, np. eksport i usunięcie danych użytkownika, rejestr zgód, log audytowy, szyfrowanie, WCAG 2.1 AA, lokalizacja danych w regionie, weryfikacja wieku, silne uwierzytelnianie, retencja danych.
5. **Wpływ na zakres i wycenę** — co dochodzi do zakresu prac (do wyceny przez zespół), co może zmienić model biznesowy (np. licencja potrzebna do obsługi płatności).
6. **Pytania do prawnika / klienta** — konkretne, z kontekstem.
7. **Ryzyka** — do zaproponowania w `raid.md`.

## Struktura dokumentu `context/docs/compliance.md`

```markdown
# Compliance scan: [Projekt]
**Stan na:** YYYY-MM-DD · **Rynki:** · **Status:** wstępny przegląd — do weryfikacji przez prawnika / DPO

## TL;DR
## 1. Dane i działania produktu
## 2. Mapa regulacji
| Regulacja | Rynek | Dotyczy? | Dlaczego | Stan prawny (zweryfikowano) | Źródło |
## 3. Wymagania niefunkcjonalne
| ID | Wymaganie | Wynika z | Priorytet | Dotyczy funkcji |
## 4. Wpływ na zakres, wycenę i model biznesowy
## 5. Pytania do prawnika / klienta
## 6. Ryzyka
## Źródła
```

## Na koniec

Zaproponuj: aktualizację pola `regulacje` w profilu (po akceptacji), przeniesienie NFR do sekcji 6 w `prd`, dopisanie ryzyk do `raid.md` oraz przekazanie NFR zespołowi do wyceny.
