---
name: prioritize
description: Priorytetyzacja RICE lub ICE — metoda dobrana do dostępnych danych, stałe skale, ranking, uzasadnienie top 3, analiza wrażliwości, brakujące dane. Użyj przy planowaniu sprintu, release'u, roadmapy lub sporze o kolejność.
---

# Priorytetyzacja RICE / ICE

## Cel

Uporządkować listę elementów w **przejrzysty, powtarzalny sposób**, tak żeby było widać, *dlaczego* coś jest wyżej — i co musiałoby się zmienić, żeby kolejność była inna. Wynik to rekomendacja dla PM-a, nie decyzja.

## Zanim zaczniesz

1. Przeczytaj profil (`etap`, `north_star`, `analityka`), `metrics.md`, `roadmap.md`, `raid.md`.
2. **Lista elementów:** od użytkownika, z `story-map-*.md`, z backlogu w Jirze (przez `backlog-sync`, tylko odczyt) albo z `seo-audit`. Maks. ~25 elementów naraz — większe listy podziel.

## 1. Wybór metody

Sprawdź, jakie dane są dostępne, i powiedz użytkownikowi, którą metodę wybierasz i dlaczego (może zmienić):

| Sytuacja | Metoda |
| --- | --- |
| Jest zasięg (analityka lub liczba użytkowników) **i** estymacje zespołu | **RICE** |
| Wczesny etap, brak danych o zasięgu lub brak estymacji | **ICE** |
| Mieszanka (część ma dane, część nie) | **ICE dla wszystkich** — porównujemy jedną miarą |

Elementy **poza punktacją** (wypisz osobno, nie licz): obowiązki prawne i compliance, zobowiązania z umowy, blokery techniczne, krytyczne błędy.

## 2. RICE

**Score = (Reach × Impact × Confidence) / Effort**

- **Reach** — ilu użytkowników dotknie w ustalonym okresie (ten sam okres dla wszystkich, np. kwartał). Źródło: `analytics`, liczba kont, ruch. Szacunek oznacz.
- **Impact** — wpływ na North Star / metrykę z `metrics.md`: `3` ogromny · `2` duży · `1` średni · `0.5` mały · `0.25` minimalny.
- **Confidence** — `100%` dane z produkcji / test · `80%` badania użytkowników lub mocne dane rynkowe · `50%` opinia eksperta / klienta · `20%` przeczucie.
- **Effort** — osobotygodnie całego zespołu (dev + QA + design). Źródło: zespół lub `estimate` — wyceny są w osobodniach, więc przelicz: **osobotygodnie = osobodni / 5**.

## 3. ICE

**Score = Impact × Confidence × Ease** (każde 1-10)

- **Impact** — wpływ na North Star: 10 = przełomowy, 5 = zauważalny, 1 = kosmetyczny.
- **Confidence** — 10 dane z produkcji / test · 7 badania z użytkownikami · 5 dane rynkowe / konkurencja · 3 opinia klienta lub eksperta · 1 przeczucie.
- **Ease** — 10 = kilka dni, 5 = jeden sprint, 1 = wiele sprintów lub duża niewiadoma.

## 4. Pułapki — sprawdź przed wynikiem

- Wszystko ma najwyższy Impact → poproś o ponowne porównanie parami.
- Confidence wysokie bez danych → obniż i powiedz dlaczego.
- Element ważny „bo klient tak chce” → Confidence odpowiada sile dowodu, nie randze osoby.
- Duże elementy (Effort > 1 kwartał) → zaproponuj podział (`story-map`).

## Wynik

```markdown
# Priorytety: [zakres] — YYYY-MM-DD
**Metoda:** RICE / ICE — dlaczego · **Okres Reach:** · **Kotwica Impact:** [North Star]

## Ranking
RICE:
| # | Element | Reach | Impact | Confidence | Effort (os.-tyg.) | Score | Źródło danych |

ICE:
| # | Element | Impact | Confidence | Ease | Score | Źródło danych |

## Poza punktacją (obowiązkowe)
## Top 3 — dlaczego
## Wrażliwość
- „[B] wyprzedzi [A], jeśli…”
## Brakujące dane, które najbardziej zmieniłyby ranking
```

Pokaż w rozmowie i zapisz w `context/research/priorytety-YYYY-MM-DD.md`.

## Na koniec

Zaproponuj: aktualizację `roadmap`, a jeśli backlog jest w Jirze — zmianę priorytetów przez `backlog-sync`, tylko jeśli użytkownik o to poprosi (tabela przed / po i zgoda, `.claude/shared/integrations.md`).
