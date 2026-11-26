---
name: analytics
description: Analiza zachowań użytkowników z PostHog, GA4 lub eksportu CSV — odpowiedź na pytanie produktowe, przegląd lejków i retencji, tracking plan, szkic testu A/B. Tylko odczyt i agregaty. Użyj przy pytaniach o metryki, lejki, retencję lub pomiar.
---

# Analityka zachowań użytkowników

## Cel

Zamienić dane o zachowaniach w **wnioski i rekomendacje dla produktu** — albo, gdy danych jeszcze nie ma, zaplanować, co mierzyć. Wyniki zasilają `prioritize` (Reach, Confidence), `metrics` (baseline) i `roadmap`.

## Zanim zaczniesz

1. Przeczytaj profil (`analityka`, `north_star`), `metrics.md`, `users.md`.
2. **Źródło danych** — sprawdź dostępne narzędzia i powiedz użytkownikowi, z czego korzystasz:
   - **PostHog** (narzędzia z `posthog` w nazwie) — najlepszy do zachowań w produkcie: eventy, lejki, retencja, ścieżki, nagrania sesji;
   - **GA4** (serwer `analytics-mcp`) — najlepszy do ruchu: źródła, kampanie, strony docelowe, konwersje na stronie;
   - **Tryb eksportu** — brak MCP lub dostęp tylko „viewer” do konta klienta: poproś o eksport CSV do `context/research/` lub wklejenie tabeli.
   - Konfiguracja → `.claude/shared/integrations.md`.
3. Ustal tryb pracy (poniżej). Jeśli użytkownik zadał konkretne pytanie — tryb 1.

## Tryb 1 — pytanie → odpowiedź

1. Przeformułuj pytanie w **hipotezę** („konwersja onboardingu spadła, bo nowy krok weryfikacji e-mail odstrasza użytkowników mobilnych”).
2. Ustal: metryka, segment, okres i okres porównawczy.
3. Pobierz dane. Pokaż, jakie zapytanie / raport wykonujesz.
4. **Sprawdź jakość danych:** wielkość próby, luki w trackingu (np. event dodany w trakcie okresu), ruch botów, sezonowość, zmiany wersji aplikacji.
5. Wniosek + poziom pewności + rekomendacja (co zrobić / co dalej sprawdzić). Korelacja to nie przyczynowość — mów to wprost, gdy dotyczy.

## Tryb 2 — przegląd zdrowia produktu

Względem `metrics.md`:
- North Star i metryki wejściowe: trend vs poprzedni okres;
- główny lejek (rejestracja → aktywacja → kluczowa akcja → płatność): gdzie największy spadek;
- retencja kohortowa (tydzień 1, 4, 12);
- adopcja kluczowych funkcji: % aktywnych użytkowników, którzy jej użyli;
- różnice w segmentach: urządzenie, kraj, kanał pozyskania, plan.

Na końcu: 3 najważniejsze obserwacje i 3 rekomendowane działania.

## Tryb 3 — tracking plan

Gdy danych nie ma albo powstaje nowa funkcja:

| Event | Kiedy wysyłany | Właściwości | Metryka, której służy | Priorytet |
| --- | --- | --- | --- | --- |
| `budget_created` | po zapisaniu pierwszego budżetu | `source`, `categories_count` | aktywacja | must |

- Nazwy: `obiekt_akcja`, snake_case, czas przeszły (`invoice_sent`, `signup_completed`).
- Właściwości użytkownika osobno (plan, rola, kraj).
- **Bez danych osobowych** we właściwościach (e-mail, imię, numer konta). Identyfikator użytkownika tylko techniczny.
- Zgody: cookie consent, dla GA4 consent mode; zgodność z RODO → w razie wątpliwości `compliance-scan`.
- Wynik można przekazać do `user-stories` jako historyjkę techniczną.

## Szkic testu A/B (opcjonalnie)

Hipoteza · wariant · metryka główna · guardrail · minimalny wykrywalny efekt (MDE) · szacowana wielkość próby i czas trwania · kryterium decyzji. Jeśli ruchu jest za mało na sensowny test — powiedz to i zaproponuj alternatywę (testy jakościowe, rollout etapami).

## Zasady

- **Tylko odczyt.** Nie twórz dashboardów, insightów, flag ani ankiet bez wyraźnej prośby.
- **Tylko agregaty** w plikach i odpowiedziach. Żadnych danych identyfikujących osoby.
- Liczby zawsze z okresem i źródłem („PostHog, 01-31.10.2026”).

## Zapis

`context/research/analytics-YYYY-MM-DD-<temat>.md`. Tracking plan: `context/docs/tracking-plan.md` (dokument żywy) — jeśli istnieje, pokaż listę zmian (nowe / zmienione / wycofane eventy) i zaktualizuj dopiero po zgodzie (`.claude/shared/docs-conventions.md`).

## Na koniec

Zaproponuj, co dalej: aktualizację baseline w `metrics.md`, `prioritize` z nowymi danymi o zasięgu albo `user-stories` dla tracking planu.
