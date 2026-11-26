---
name: metrics
description: Metryki sukcesu — North Star, drzewo metryk wejściowych, guardrails, karty metryk z baseline i celem, sprawdzenie mierzalności. Użyj, gdy cel biznesowy nie ma liczby, przed priorytetyzacją, roadmapą lub konfiguracją analityki.
---

# Metryki sukcesu

## Cel

Ustalić, **po czym zespół i klient poznają, że produkt działa**. Metryki są kotwicą dla `prioritize` (Impact), `roadmap` (outcomes), `analytics` (co mierzymy) i sekcji 7 w `prd`.

## Zanim zaczniesz

1. Przeczytaj profil (`cel_biznesowy`, `model`, `etap`, `north_star`, `analityka`), `prd.md`, `business-model.md`, `users.md`.
2. Jeśli `context/docs/metrics.md` istnieje — aktualizujesz go w miejscu: pokaż listę zmian i zapisz po zgodzie (`.claude/shared/docs-conventions.md`).

## Zadanie

### 1. North Star Metric — 2-3 kandydatów
Dobra North Star:
- odzwierciedla **wartość dla użytkownika** (nie tylko przychód),
- wyprzedza przychód (leading indicator),
- zespół ma na nią realny wpływ,
- jest mierzalna i zrozumiała dla klienta w jednym zdaniu.

Punkty wyjścia wg typu produktu (dopasuj, nie kopiuj):

| Typ | Przykład North Star |
| --- | --- |
| B2C subskrypcja | aktywni tygodniowo użytkownicy wykonujący kluczową akcję |
| B2B SaaS | liczba aktywnych kont (zespołów) wykonujących kluczowy workflow tygodniowo |
| Marketplace | liczba udanych transakcji / dopasowań w tygodniu |
| Fintech transakcyjny | wolumen lub liczba transakcji aktywnych użytkowników |
| Edukacja | liczba ukończonych lekcji / modułów przez aktywnych uczniów |
| Sport | liczba zarejestrowanych aktywności / treningów tygodniowo |

Przedstaw kandydatów z plusami i minusami. **Wybór zostawia użytkownik.**

### 2. Drzewo metryk
North Star → 3-5 metryk wejściowych (dźwigni, na które zespół wpływa: np. aktywacja, częstotliwość, zasięg funkcji, konwersja) → opcjonalnie metryki funkcji. Pokaż jako diagram Mermaid `flowchart TD`.

### 3. Guardrails (2-3)
Metryki, które nie mogą się pogorszyć przy optymalizacji North Star: churn, liczba zgłoszeń do supportu, błędy / dostępność, czas ładowania, NPS / CSAT, przychód na użytkownika.

### 4. Karta każdej metryki

| Metryka | Definicja (jednym zdaniem) | Wzór | Źródło danych (event / tabela) | Częstotliwość | Właściciel | Baseline | Cel | Termin |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |

Baseline i cel bez danych → `TBD`. Nie wymyślaj liczb.

### 5. Sprawdzenie mierzalności
- Analityka podpięta (pole `analityka` w profilu + MCP) → sprawdź, czy potrzebne eventy istnieją (patrz skill `analytics`).
- Kod dostępny → sprawdź, czy eventy są wysyłane.
- Brak danych → lista brakujących eventów i propozycja: `/analytics` w trybie tracking plan.

### 6. Rytm przeglądu
Kto, kiedy i gdzie patrzy na metryki (np. przegląd co 2 tygodnie na sprint review, miesięczny raport dla klienta).

## Struktura dokumentu `context/docs/metrics.md`

```markdown
# Metryki: [Projekt]
**Stan na:** YYYY-MM-DD · **Status:** propozycja / zaakceptowane

## North Star
## Drzewo metryk (diagram)
## Karty metryk
## Guardrails
## Mierzalność — co trzeba wdrożyć
## Rytm przeglądu
```

## Na koniec

Zaproponuj zapis `north_star` w profilu (po akceptacji), uzupełnienie sekcji 7 w `prd` oraz kolejny krok: `analytics` (tracking plan) lub `prioritize`.
