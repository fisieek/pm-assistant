---
name: estimate
description: Wstępna wycena w software house — WBS, estymacja trzypunktowa per rola, narzuty, bufor ze zmienności, założenia i out-of-scope, harmonogram, warianty, wersja dla klienta. Draft do weryfikacji z Tech Leadem. Użyj przy ofercie lub pytaniu „ile to zajmie”.
---

# Wycena / estymacja

## Cel

Przygotować **wstępną, uczciwą wycenę w zakresach**, z jawnymi założeniami i ryzykami — jako punkt wyjścia do rozmowy z zespołem i klientem. Asystent nie zastępuje zespołu: wynik zawsze oznaczaj jako **„draft do weryfikacji z Tech Leadem”**.

## ✏️ Ustawienia firmy (dopasuj do siebie)

| Parametr | Domyślnie |
| --- | --- |
| Jednostka | osobodzień (8 h) |
| Narzut PM / PO | 10-15% |
| QA | **albo** rola w WBS (estymowana per pozycja), **albo** narzut 15-25% — nigdy oba naraz |
| Code review, release, spotkania | 10% |
| Bufor ryzyka | liczony ze zmienności estymacji (niżej), nie jako stały procent na wierzch wartości P |
| Stawki | **brak — nie wymyślaj.** Policz koszt tylko, jeśli użytkownik poda stawki |

## Zanim zaczniesz

1. Przeczytaj profil, `prd.md`, `story-map-*.md`, `compliance.md`, `raid.md`, `decisions.md`.
2. Jest kod → sprawdź, co już istnieje lub da się wykorzystać (zmniejsza wycenę — zaznacz to).
3. Ustal: zakres do wyceny (cały projekt, release, pojedyncza funkcja), skład zespołu, model rozliczenia (fixed price / T&M), czy potrzebna wersja dla klienta.

## Zadanie

1. **WBS** — epiki → funkcjonalności (najlepiej ze story mapy). Dodaj pozycje, o których łatwo zapomnieć: konfiguracja projektu i środowisk, CI/CD, design system / UI, integracje, migracja danych, panel admina, uprawnienia, powiadomienia, wymagania z `compliance.md` (np. dostępność, zgody, logi), SEO (`.claude/shared/seo-principles.md`), analityka (tracking plan), testy wydajności, wdrożenie, okres stabilizacji.
2. **Estymacja trzypunktowa** per pozycja i rola (UX/UI, FE, BE, mobile, DevOps; QA tylko wtedy, gdy nie liczysz go narzutem): optymistycznie (O), realistycznie (R), pesymistycznie (P). Wartość oczekiwana **E = (O + 4R + P) / 6**, odchylenie **σ = (P − O) / 6**.
3. **Niepewność** per pozycja (niska / średnia / wysoka) z jednym zdaniem dlaczego. Niepewność ma się odbić w rozpiętości O-P (wysoka niepewność = szeroki zakres), a nie w dodatkowym procencie — ryzyko jest już w wartości P.
4. **Narzuty** wg ustawień firmy (PM / PO, code review; QA, jeśli nie jest rolą w WBS) — liczone od sumy E.
5. **Suma i bufor:**
   - E projektu = suma E pozycji; σ projektu = **√(suma σ² pozycji)** (zakładamy niezależność pozycji);
   - zakres do komunikacji: **E ± 2σ** (ok. 95% pewności przy rozkładzie zbliżonym do normalnego), bufor ryzyka = 2σ;
   - nie podawaj zakresu „suma wszystkich O – suma wszystkich P” — to scenariusz, w którym wszystko idzie idealnie albo wszystko źle naraz, więc zakres jest sztucznie szeroki;
   - pozycje silnie zależne od siebie (np. ta sama niewiadoma integracja) — powiedz, że σ jest wtedy zaniżone, i dodaj je do ryzyk.
6. **Harmonogram** — przy podanym składzie zespołu: osobodni / dostępne FTE → tygodnie; uwzględnij zależności (np. design przed FE).
7. **Warianty** — co najmniej: MVP (walking skeleton + MVP ze story mapy) vs pełny zakres. Jeśli fixed price — wskaż pozycje o wysokiej niepewności, które warto wyciąć do T&M lub fazy discovery.
8. **Założenia i out-of-scope** — jawna lista. Każde założenie, które się nie potwierdzi, zmienia wycenę.

## Struktura dokumentu `context/delivery/estimate-YYYY-MM-DD-<temat>.md`

```markdown
# Wycena: [zakres] — YYYY-MM-DD
**Status:** draft do weryfikacji z Tech Leadem · **Model:** fixed price / T&M · **Zespół:**

## TL;DR
Oczekiwane Z osobodni, zakres X-Y (E ± 2σ), ok. N tygodni przy zespole […]. Główne ryzyka: …

## WBS i estymacja
| Epik | Pozycja | Rola | O | R | P | E | σ | Niepewność | Uwagi (np. istnieje w kodzie) |
## Narzuty i bufor (E, σ projektu, narzuty, 2σ)
## Podsumowanie
| Wariant | Osobodni (zakres) | Oczekiwane | Tygodnie | Koszt (jeśli stawki) |
## Harmonogram
## Założenia
## Poza zakresem
## Ryzyka wpływające na wycenę
## Wersja dla klienta
Zakres funkcjonalny, warianty, przedziały czasu (i kosztu), założenia, poza zakresem — bez wewnętrznego rozbicia, narzutów i buforów.
```

## Na koniec

Wypisz 3-5 pytań do Tech Leada, które najbardziej zawężą zakres wyceny. Ryzyka zaproponuj dopisać do `raid.md`.
