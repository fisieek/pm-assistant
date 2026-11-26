---
name: seo-audit
description: SEO w trzech trybach — audyt istniejącej strony ze scoringiem w 10 obszarach, diagnoza spadku ruchu, plan SEO dla nowej strony. Wynik — raport, backlog poprawek, szacunek wartości ruchu. Użyj przy ocenie strony, migracji, redesignie, starcie lub spadku ruchu.
---

# SEO — audyt, diagnoza spadku, plan dla nowej strony

## Cel

Ocenić, **co blokuje lub ogranicza widoczność strony w wyszukiwarkach i asystentach AI**, i zamienić to w uporządkowany backlog prac dla zespołu, z szacunkiem wartości biznesowej. Zasady, które obowiązują przy planowaniu każdej nowej pracy, są w `.claude/shared/seo-principles.md`, a szczegółowa checklista w `references/checklist.md`.

## Tryby

| Tryb | Kiedy | Wynik |
| --- | --- | --- |
| **A. Audyt** | strona istnieje; ocena, przed redesignem lub migracją | `research/seo-audit-YYYY-MM-DD.md` |
| **B. Diagnoza spadku** | ruch lub pozycje spadły | `research/seo-diagnoza-YYYY-MM-DD.md` |
| **C. Plan dla nowej strony** | discovery, nowy serwis, nowy rynek lub język | `docs/seo-plan.md` (dokument żywy — jeśli istnieje, lista zmian i zapis po zgodzie, `.claude/shared/docs-conventions.md`) |

Tryb wynika zwykle z prośby. Jeśli nie — zapytaj jednym pytaniem.

## Zanim zaczniesz

1. Przeczytaj profil (`url`, `rynki`, `jezyki`, `model`, `branza`, `strona_publiczna`, `north_star`), `metrics.md`, `competitors.md` i `.claude/shared/research.md`.
2. **Branże YMYL** (finanse, zdrowie, w części edukacja) → wyższa poprzeczka dla treści i E-E-A-T. Zaznacz to w raporcie.
3. Ustal zakres: cała strona (próbka kluczowych podstron) czy wybrana sekcja; rynki i wersje językowe; 5-15 najważniejszych fraz albo tematów (od klienta, z GSC lub z `competitors.md`).
4. Sprawdź, czy w `context/research/` jest poprzedni audyt — jeśli tak, na końcu porównaj wyniki.

## Źródła danych

| Źródło | Jak | Co daje |
| --- | --- | --- |
| Strona na żywo | Firecrawl (map / scrape) lub `WebFetch` | `robots.txt`, `sitemap.xml`, strona główna + do ~10 kluczowych podstron |
| Wyniki wyszukiwania | Tavily / WebSearch dla kluczowych fraz | intencja, kto rankuje, jakie typy stron, elementy SERP (odpowiedź AI, „Podobne pytania”, wideo, mapy) |
| PageSpeed Insights API | `WebFetch` na `https://www.googleapis.com/pagespeedonline/v5/runPagespeed?url=<URL>&strategy=mobile` | Core Web Vitals: dane z pola (CrUX) i laboratoryjne |
| Google Search Console | eksport CSV od użytkownika do `research/`: „Skuteczność” (zapytania, strony, kraje, urządzenia, 16 mies.), „Strony” (indeksacja), „Linki” | kliknięcia, wyświetlenia, CTR, pozycje, indeksacja, linki zewnętrzne i wewnętrzne |
| Bing Webmaster Tools | eksport lub informacja od użytkownika | indeksacja w Bing (zasila też Copilota i wyszukiwanie w ChatGPT), backlinki |
| Narzędzia płatne (Ahrefs, Semrush, Senuto, Similarweb) | eksport CSV, jeśli użytkownik ma dostęp | wolumeny fraz, widoczność, profil linków, luki względem konkurencji |
| Kod (`code/`) | odczyt | jak powstają meta, sitemap, canonical, przekierowania; SSR czy SPA |

Brak dostępu do GSC lub narzędzi płatnych nie blokuje pracy — te pozycje dostają `❓` i trafiają na listę „do sprawdzenia”. GSC to podstawa, ale nie daje porównania z konkurencją; powiedz wprost, czego bez narzędzi płatnych nie da się ocenić.

---

## Tryb A — audyt

1. Zbierz dane (tabela wyżej).
2. Przejdź checklistę z `references/checklist.md`. Każdy punkt: `✅` OK · `⚠️` do poprawy · `❌` problem · `❓` brak danych · `N/A`.
3. **Analiza SERP** dla kluczowych fraz: jaka intencja (informacyjna / komercyjna / transakcyjna / nawigacyjna), jaki typ strony wygrywa (poradnik, kategoria, porównanie, narzędzie), czy jest odpowiedź AI lub inne elementy zabierające kliknięcia, czy nasza strona pasuje do tej intencji.
4. Policz wynik (niżej), ułóż backlog, ustal stan wyjściowy pomiaru.

### Obszary i wagi

| # | Obszar | Waga |
| --- | --- | --- |
| 1 | Techniczne (crawl, robots, sitemap, przekierowania, renderowanie) | 15 |
| 2 | Indeksacja (GSC, Bing, canonicale, noindex) | 10 |
| 3 | On-page (title, description, nagłówki, obrazy, CTR) | 15 |
| 4 | Treść i intencja (dopasowanie do intencji, kanibalizacja, słaba treść, pokrycie tematu, E-E-A-T) | 15 |
| 5 | Architektura i linkowanie wewnętrzne (głębokość, sieroty, anchory, podkatalogi) | 10 |
| 6 | Dane strukturalne i social | 5 |
| 7 | Wydajność (Core Web Vitals) | 10 |
| 8 | Autorytet i profil linków (off-site) | 10 |
| 9 | Międzynarodowe (hreflang, języki, RTL) | 5 |
| 10 | Wyszukiwarki AI i kanały poza Google | 5 |

**Scoring:** wynik obszaru = % punktów `✅` (`⚠️` = pół punktu) spośród sprawdzonych. `❓` i `N/A` nie wchodzą do mianownika; wagę obszarów `N/A` (np. międzynarodowe przy jednym rynku) rozdziel proporcjonalnie. Wynik ogólny = średnia ważona. **Zawsze podawaj, ile punktów było `❓`** — wynik na niepełnych danych jest orientacyjny.

### Backlog — kolejność

1. **Fundamenty najpierw:** techniczne, indeksacja i on-page powinny być „w ~80% OK”, zanim zespół zainwestuje w skalowanie treści i pozyskiwanie linków. Bez tego reszta nie zadziała.
2. **Szybkie wygrane:** strony z dużą liczbą wyświetleń i niskim CTR (title i description), frazy na pozycjach 4-15, sieroty bez linków wewnętrznych, brakujące przekierowania stron z ruchem.
3. **Inwestycje:** nowe treści i klastry tematyczne, przebudowa architektury, działania off-site.

Każda pozycja: priorytet (**Krytyczny** — blokuje indeksację lub ruch · **Wysoki** · **Średni** · **Niski**), wysiłek S/M/L, kto (dev / treści / marketing / klient), dowód (URL, fragment kodu, wynik API).

---

## Tryb B — diagnoza spadku ruchu

1. **Potwierdź spadek:** kliknięcia i wyświetlenia z GSC — rok do roku (sezonowość) i względem poprzedniego okresu. Rozbij na strony, zapytania, kraje, urządzenia. Spadek w GA4 bez spadku w GSC → najpierw problem pomiaru (zgody, zmiana tagów, konfiguracja), nie SEO.
2. **Odczytaj wzorzec:**
   - wyświetlenia stabilne, CTR spadł → zmiana w wynikach wyszukiwania (odpowiedź AI, nowe elementy SERP, konkurencja z lepszym snippetem);
   - wyświetlenia spadły → utrata pozycji lub indeksacji;
   - spadek w jednej sekcji / typie stron → problem lokalny (szablon, przekierowania, treść);
   - spadek wszędzie naraz → techniczny lub aktualizacja algorytmu.
3. **Oś czasu:** zestaw datę spadku z wdrożeniami i migracjami (`decisions.md`, release notes, informacja od zespołu) oraz z aktualizacjami Google ([Google Search Status Dashboard](https://status.search.google.com/)).
4. **Sprawdź technikę:** noindex, robots, canonicale, przekierowania, statusy, renderowanie, zmiany w sitemap — szczególnie po wdrożeniu.
5. **Przy aktualizacji jakościowej (core update):** jakość i aktualność treści, E-E-A-T, dopasowanie do intencji, udział słabych stron w serwisie.
6. **Wnioski:** najbardziej prawdopodobna przyczyna z poziomem pewności, alternatywy, plan działań i jak sprawdzimy, że pomógł.

---

## Tryb C — plan SEO dla nowej strony

Przed startem strony to najtańszy moment na SEO — zmiany architektury po starcie kosztują przekierowania i utratę ruchu.

1. **Cele i konwersje** — z profilu i `metrics.md`: co ma robić ruch organiczny (leady, rejestracje, sprzedaż, rozpoznawalność).
2. **Frazy i intencje** — punkt wyjścia: problem użytkownika, persony (`users.md`), konkurencja. Zbierz frazy (narzędzia płatne, jeśli są; inaczej wyniki wyszukiwania, „Podobne pytania”, podpowiedzi), pogrupuj w **klastry tematyczne**, przypisz intencję. Wolumeny bez narzędzia → `❓`, nie zgaduj.
3. **Architektura** — typy stron, struktura URL, nawigacja, kluczowe strony maks. 3 kliknięcia od strony głównej. Blog / baza wiedzy w **podkatalogu** (`/blog/`), nie na subdomenie ani osobnej domenie, chyba że jest mocny powód (inny CMS, osobna marka). Wersje językowe wg `seo-principles.md`.
4. **Mapa stron** — tabela: URL · klaster / główna fraza · intencja · typ strony · priorytet · release. Jedna intencja = jeden URL (bez kanibalizacji).
5. **Plan treści i E-E-A-T** — kto pisze (ekspert, copywriter, AI z redakcją), autorzy z bio, źródła, daty aktualizacji; w YMYL — weryfikacja merytoryczna.
6. **Wymagania dla zespołu** — checklista z `seo-principles.md` jako kryteria akceptacji (renderowanie, meta, sitemap, dane strukturalne, przekierowania przy migracji).
7. **Start off-site** — profile marki, katalogi branżowe i lokalne (jeśli dotyczy), partnerzy, PR przy starcie.
8. **Pomiar przed startem** — GSC i Bing zweryfikowane, sitemap zgłoszona, analityka ze zgodami, stan wyjściowy.
9. **Backlog** — przekaż strony i wymagania do `story-map` / `user-stories`.

---

## Pomiar i wartość ruchu (wszystkie tryby)

KPI na czterech poziomach — raportuj od góry:

| Poziom | Przykłady |
| --- | --- |
| Biznes | leady, rejestracje, przychód z ruchu organicznego, koszt pozyskania vs inne kanały |
| Ruch | kliknięcia organiczne (rok do roku), ruch na kluczowe sekcje |
| Widoczność | wyświetlenia, liczba fraz w TOP 3 / TOP 10 per sekcja |
| AI | obecność i cytowania marki w odpowiedziach AI (próbka zapytań, ręcznie) |

**Nie raportuj średniej pozycji** jako głównego KPI — miesza frazy o różnej wartości i spada, gdy pojawiają się nowe frazy.

**Szacunek wartości (metoda sekcji):** podziel serwis na sekcje (np. oferta, cennik, blog, landing pages) → przypisz frazy do sekcji → zsumuj wolumen fraz w przedziałach pozycji (TOP 3 / 4-10 / 11-20) → pomnóż przez CTR dla przedziału z GSC → oczekiwane kliknięcia × współczynnik konwersji × wartość konwersji. Wynik oznacz jako `szacunek` i pokaż założenia. Ten sam układ służy jako punkt odniesienia w kolejnych miesiącach. Połącz z `metrics.md`, jeśli SEO jest jedną z dźwigni North Star.

---

## Wynik (tryb A)

```markdown
# Audyt SEO: [domena] — YYYY-MM-DD
**Wynik:** NN/100 (orientacyjny: X punktów bez danych) · **Zakres:** · **Źródła:** · **YMYL:** tak/nie

## TL;DR — 5 najważniejszych problemów i 3 szybkie wygrane
## Wyniki per obszar
| Obszar | Waga | Wynik | Najważniejsze |
## Analiza SERP dla kluczowych fraz
| Fraza | Intencja | Kto wygrywa (typ strony) | Elementy SERP | Nasza strona | Dopasowanie |
## Szczegóły (checklista per obszar)
## Backlog poprawek
| # | Problem | Wpływ | Priorytet | Wysiłek | Kto | Dowód / strony |
## Pomiar: stan wyjściowy i szacunek wartości
## Do sprawdzenia (brak danych)
## Porównanie z poprzednim audytem (jeśli był)
## Źródła
```

Tryby B i C: ta sama logika nagłówków — TL;DR, analiza, plan działań, pomiar, źródła.

## Zasady

- **Bez obietnic pozycji.** Mów o ryzykach, szansach i szacunkach.
- **Bez dowodu nie ma problemu** — URL, fragment kodu, wynik API, eksport.
- **Linki:** nie rekomenduj kupowania linków przekazujących moc (dofollow), sieci zapleczowych (PBN), wymiany linków ani masowego katalogowania — to naruszenie zasad Google dotyczących spamu linkowego i ryzyko dla klienta. Płatne publikacje oznaczamy `rel="sponsored"`. Rekomenduj digital PR, partnerstwa, treści i dane warte cytowania.
- **Długość treści nie jest celem** — liczy się dopasowanie do intencji i kompletność odpowiedzi.
- **Treści z AI** — tylko z redakcją eksperta i własnym doświadczeniem / danymi; bez masowej publikacji.
- `llms.txt` — opcjonalny, niski priorytet (Google go nie używa).

## Na koniec

Zaproponuj zamianę pozycji Krytyczny / Wysoki na historyjki (`user-stories`, z kryteriami z `seo-principles.md`) i dodanie ich do backlogu (`backlog-sync`). Jeśli `strona_publiczna` w profilu jest `TBD` — zaproponuj ustawienie `tak`. Przy trybie C zaproponuj `story-map` dla mapy stron.
