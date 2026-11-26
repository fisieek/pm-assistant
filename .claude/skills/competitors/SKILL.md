---
name: competitors
description: Analiza konkurencji — konkurenci bezpośredni, pośredni i substytuty, profile, cenniki, głos użytkowników z recenzji, macierz funkcji, białe plamy. Użyj w discovery, przy pozycjonowaniu, wycenie lub decyzji, czym się wyróżnić.
---

# Analiza konkurencji

## Cel

Wiedzieć, **z kim naprawdę konkurujemy o uwagę i pieniądze użytkownika**, co jest standardem rynku (musimy mieć), a gdzie są białe plamy (możemy się wyróżnić). Dokument zasila `swot-analysis`, `business-model` (benchmarki cen), `prd` i `prioritize`.

## Zanim zaczniesz

1. Przeczytaj profil (`context.md`) oraz, jeśli są: `market.md`, `podsumowanie-warsztatow.md`, notatki ze spotkań — klient często sam wymienia konkurentów.
2. Przeczytaj `.claude/shared/research.md`.
3. Jeśli `context/docs/competitors.md` istnieje — aktualizujesz go w miejscu: pokaż listę zmian i zapisz po zgodzie (`.claude/shared/docs-conventions.md`).

## Zadanie

1. **Lista kandydatów** — z dokumentacji, od użytkownika i z wyszukiwania. Podziel na:
   - *bezpośredni* — ten sam problem, ta sama grupa, podobne rozwiązanie;
   - *pośredni* — ten sam problem, inne rozwiązanie;
   - *substytuty / status quo* — Excel, papier, agencja, „nic nie robić”. Często to główny konkurent.
2. **Potwierdź shortlistę** (5-8 do pogłębionej analizy) z użytkownikiem, zanim zaczniesz scrapować — to kosztuje kredyty i czas.
3. **Profil każdego konkurenta:**
   - pozycjonowanie (hasło, obietnica), grupa docelowa, rynki;
   - kluczowe funkcje;
   - **cennik** — plany, ceny, metryka rozliczenia (per user, per użycie, flat), darmowy plan / trial; z datą sprawdzenia;
   - kanały pozyskania (SEO, ads, sprzedaż, partnerstwa, app store);
   - sygnały skali: finansowanie, liczba klientów, zespół (jeśli publiczne);
   - **głos użytkowników** — 3 najczęstsze pochwały i 3 najczęstsze skargi z recenzji (App Store, Google Play, G2, Capterra, Trustpilot). Krótkie cytaty z linkiem.
4. **Macierz funkcji** — wiersze = funkcje ważne dla naszych person, kolumny = konkurenci + nasz produkt. `✅` jest / `⚠️` częściowo / `❌` brak / `?` nie udało się ustalić. Nie wpisuj `❌`, jeśli nie masz pewności.
5. **Mapa pozycjonowania** — 2 osie istotne dla klienta (np. cena vs. zakres, prostota vs. elastyczność), tabela lub prosty diagram Mermaid `quadrantChart`.
6. **Białe plamy i zagrożenia** — czego nikt nie robi dobrze (zwłaszcza powtarzające się skargi), kto może nas skopiować najszybciej.
7. **Wnioski:** parity (musimy mieć, bo to standard), differentiators (tu wygrywamy), świadome rezygnacje.

Jeśli jest kod produktu — kolumnę „nasz produkt” w macierzy wypełnij na podstawie kodu, nie deklaracji.

## Struktura dokumentu `context/docs/competitors.md`

```markdown
# Analiza konkurencji: [Projekt]
**Stan na:** YYYY-MM-DD · **Źródła danych:**

## TL;DR
## 1. Mapa konkurencji
| Konkurent | Typ | Rynki | Grupa docelowa | Pozycjonowanie |
## 2. Profile
### [Konkurent]
## 3. Macierz funkcji
## 4. Cenniki
| Konkurent | Plan | Cena | Metryka | Darmowy plan / trial | Sprawdzono |
## 5. Głos użytkowników
## 6. Mapa pozycjonowania
## 7. Białe plamy i zagrożenia
## 8. Wnioski: parity / differentiators / świadome rezygnacje
## Źródła
```

## Na koniec

Podlinkuj plik, podaj 3 najważniejsze wnioski i zaproponuj aktualizację `swot-analysis` oraz `business-model` (benchmarki cen).
