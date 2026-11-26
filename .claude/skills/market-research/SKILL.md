---
name: market-research
description: Analiza rynku — TAM/SAM/SOM, trendy, regulacje i bariery wejścia, zachowania klientów, per rynek z profilu. Każda liczba ze źródłem i poziomem pewności. Użyj w discovery, przed PRD, przy wejściu na nowy rynek lub ocenie pomysłu.
---

# Analiza rynku

## Cel

Odpowiedzieć na pytanie: **czy ten rynek jest wystarczająco duży, rośnie i jest dostępny dla naszego produktu — i co z tego wynika dla zakresu?** Dokument zasila `business-model`, `swot-analysis` i sekcję kontekstu biznesowego w `prd`.

## Zanim zaczniesz

1. Przeczytaj profil (`context.md`): `branza`, `podbranza`, `rynki`, `model`, `uzytkownik_glowny`, `problem_glowny`. Brak profilu → zaproponuj `/kickoff` albo dopytaj o te pola.
2. Przeczytaj `.claude/shared/research.md` — źródła, fallback, format cytowania, poufność.
3. Sprawdź, czy `context/docs/market.md` już istnieje. Jeśli tak — aktualizujesz go w miejscu: pokaż listę zmian i zapisz po zgodzie (`.claude/shared/docs-conventions.md`).
4. Ustal z użytkownikiem w jednym pytaniu: **który rynek / segment** i **jaka głębokość** — szybki przegląd (kilka zapytań, 1 strona) czy pełna analiza.

## Zadanie

1. **Definicja rynku** — kategoria produktu, segment klientów, geografia. Jedno zdanie: „Rynek = [kto] kupujący [co] w [gdzie]”.
2. **Wielkość rynku** — dwiema metodami, żeby się nawzajem sprawdzały:
   - *top-down*: raporty branżowe i dane statystyczne → TAM → zawężenie do SAM;
   - *bottom-up*: liczba potencjalnych klientów × realna cena / ARPU → SAM; SOM = realny udział w 3 lata przy założonych kanałach.
   - Każde założenie w tabeli. Gdy metody dają różne wyniki — pokaż zakres i powiedz, która jest bardziej wiarygodna i dlaczego.
3. **Trendy (maks. 5)** — każdy z konsekwencją dla produktu („co to znaczy dla nas”).
4. **Regulacje i bariery wejścia** — w skrócie, per rynek. Głęboka analiza → skill `compliance-scan`.
5. **Klienci i kanały** — jak dziś rozwiązują problem, ile płacą, gdzie szukają rozwiązań, sygnały gotowości do zapłaty.
6. **Implikacje dla produktu (3-5)** — konkretne wnioski dla zakresu, priorytetów lub modelu biznesowego.
7. **Luki w danych** — czego nie udało się ustalić i jak to zweryfikować (IDI, ankieta, rozmowa z klientem).

Różnice między rynkami pokazuj w tabelach (wiersz = rynek), a nie w osobnych opisach.

## Struktura dokumentu `context/docs/market.md`

```markdown
# Analiza rynku: [Projekt]
**Stan na:** YYYY-MM-DD · **Rynki:** · **Źródła danych:** (np. Perplexity, WebSearch)

## TL;DR
3-4 zdania: wielkość, dynamika, najważniejszy wniosek.

## 1. Definicja rynku
## 2. Wielkość rynku
| Poziom | Wartość | Metoda | Pewność | Źródło |
| TAM | | | | |
| SAM | | | | |
| SOM | | | | |
Założenia: tabela
## 3. Trendy
| Trend | Dowód | Co to znaczy dla produktu |
## 4. Regulacje i bariery wejścia
| Rynek | Regulacja / bariera | Wpływ |
## 5. Klienci i kanały
## 6. Implikacje dla produktu
## 7. Luki w danych i jak je zamknąć
## Źródła
```

## Zasady

- Liczby bez źródła nie trafiają do dokumentu — wtedy `TBD` z opisem, czego szukałeś.
- Tagi `fakt` / `szacunek` / `hipoteza` przy każdej liczbie i tezie.
- Nie przepisuj raportów — streszczaj i linkuj.

## Na koniec

Podlinkuj plik, podaj TL;DR w 3 punktach i zaproponuj: `competitors` (jeśli jeszcze nie ma), `business-model`, aktualizację `swot-analysis`.
