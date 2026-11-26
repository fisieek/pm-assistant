---
name: business-model
description: Dialog o modelu biznesowym — warianty monetyzacji, Lean Canvas, pricing, unit economics (ARPU, CAC, churn, LTV, payback) z jawnymi założeniami, hipotezy do walidacji. Nie wybiera za użytkownika. Użyj, gdy monetyzacja jest nieustalona lub trzeba policzyć opłacalność.
---

# Model biznesowy

## Cel

Pomóc użytkownikowi **świadomie wybrać i opisać sposób zarabiania**, zobaczyć, przy jakich liczbach model się spina, i wiedzieć, które założenia trzeba sprawdzić najpierw. Asystent przygotowuje warianty i liczby — **decyzja należy do użytkownika i klienta**.

## Zanim zaczniesz

1. Przeczytaj profil (`model`, `kupujacy`, `uzytkownik_glowny`, `rynki`, `etap`, `monetyzacja`), `market.md`, `competitors.md` (cenniki), `users.md`, `prd.md`.
2. Brak `competitors.md` → zaproponuj najpierw `competitors` albo zrób szybki przegląd cen (wg `.claude/shared/research.md`).
3. Jeśli `context/docs/business-model.md` istnieje — aktualizujesz go w miejscu: pokaż listę zmian i zapisz po zgodzie (`.claude/shared/docs-conventions.md`).

## Przebieg (dialog)

### 1. Doprecyzowanie (maks. 3 pytania)
Kto płaci i za jaką wartość? Jak klient będzie kupował: sam (self-serve), przez sprzedaż (sales-led), przez partnera? Czy są już jakieś ustalenia z klientem co do cen?

### 2. Warianty (2-4)
Dla każdego wariantu pasującego do profilu:

| Wariant | Jak zarabiamy | Dla kogo pasuje | Plusy | Ryzyka | Przykłady z rynku |
| --- | --- | --- | --- | --- | --- |

Typowe warianty: subskrypcja (plany), freemium, usage-based, prowizja od transakcji, marketplace (take rate), licencja / white-label, jednorazowa opłata + utrzymanie, reklamy / dane (tylko jeśli zgodne z etyką i prawem).

Zwróć uwagę na specyfikę:
- **B2B2C / marketplace** — problem „jajka i kury”: kogo pozyskujemy pierwszego i czy jedna strona dopłaca drugiej;
- **branże regulowane** — model może wymagać licencji (np. obsługa płatności, doradztwo inwestycyjne) → `compliance-scan`;
- **rynki** — różne nawyki płatnicze i poziomy cen; nie zakładaj, że cena z jednego rynku działa na innym.

Poproś użytkownika o wybór wariantu (lub dwóch do porównania). Challenge'uj wybór 1-2 pytaniami, jeśli widzisz ryzyko.

### 3. Lean Canvas dla wybranego wariantu
Problem · Segmenty klientów · Unikalna propozycja wartości · Rozwiązanie · Kanały · Strumienie przychodów · Struktura kosztów · Kluczowe metryki · Nieuczciwa przewaga.

### 4. Pricing
- Metryka wartości (za co klient płaci: użytkownik, transakcja, moduł, wolumen).
- Szkic planów (np. Free / Pro / Business) z różnicami.
- Kotwice z cenników konkurencji (z datą sprawdzenia).

### 5. Unit economics
Tabela założeń (każde oznaczone `fakt` / `szacunek` / `hipoteza`), potem wyliczenia:

- ARPU (miesięcznie), marża brutto %
- CAC (koszt pozyskania klienta), churn miesięczny %
- **LTV = ARPU × marża / churn**
- **Payback CAC (mies.) = CAC / (ARPU × marża)**
- Break-even: liczba płacących klientów pokrywająca koszty stałe

Dodaj **analizę wrażliwości**: przy jakim churnie / CAC model przestaje się spinać. Nie wymyślaj kosztów firmy klienta — jeśli ich nie ma, zostaw `TBD` i policz tylko to, co się da.

### 6. Hipotezy do walidacji
3-5 najbardziej ryzykownych założeń, każde z proponowanym sposobem sprawdzenia (IDI, landing z cennikiem, rozmowy sprzedażowe, test cenowy) i kryterium sukcesu.

## Struktura dokumentu `context/docs/business-model.md`

```markdown
# Model biznesowy: [Projekt]
**Stan na:** YYYY-MM-DD · **Status:** propozycja / zaakceptowany przez klienta

## TL;DR
## 1. Rozważane warianty
## 2. Wybrany model i uzasadnienie
## 3. Lean Canvas
## 4. Pricing
## 5. Unit economics (założenia, wyliczenia, wrażliwość)
## 6. Hipotezy do walidacji
## Źródła
```

## Na koniec

Zaproponuj aktualizację pola `monetyzacja` w profilu (zapis dopiero po akceptacji) i kolejne kroki: `metrics` (metryki przychodowe), `idi` (walidacja hipotez), `prd` (sekcja modelu biznesowego).
