# Zasady SEO przy planowaniu pracy

Stosuj zawsze, gdy praca dotyczy **publicznych, indeksowanych stron** (`strona_publiczna: tak` w profilu): nowa podstrona, zmiana URL-i, redesign, migracja, nowy język, landing, blog. Cel: SEO wbudowane w wymagania od początku, a nie łatane po audycie.

Korzystają: `user-stories`, `story-map`, `prd`, `estimate`, `change-request`, `roadmap`. Audyt istniejącej strony, diagnoza spadku ruchu i plan SEO dla nowej strony → `seo-audit`.

## 0. Kolejność prac

Najpierw fundamenty (technika, indeksacja, on-page — „w ~80% OK”), potem skalowanie treści, na końcu działania off-site. Treści i linki nie pomogą stronie, której Google nie może poprawnie przeczytać.

## 1. Każda nowa publiczna strona

- Unikalny `<title>` (do ~60 znaków) i meta description (~150-160 znaków) z główną frazą, napisane pod kliknięcie — to one decydują o CTR.
- Dokładnie jeden `<h1>`, logiczna hierarchia nagłówków.
- Czytelny URL: małe litery, myślniki, bez parametrów i ID; stały (nie zmienia się po zmianie tytułu).
- `rel="canonical"` wskazujący na siebie (lub na wersję główną przy duplikatach).
- Status 200, indeksowalna (brak `noindex`, nieblokowana w `robots.txt`), obecna w `sitemap.xml`.
- Open Graph i Twitter Card (tytuł, opis, obraz 1200×630).
- Dane strukturalne JSON-LD, gdy pasują: `Organization`, `WebSite`, `BreadcrumbList`, `Product` / `SoftwareApplication`, `Article` (z autorem), `Event`. `FAQPage` — od 2023 r. Google pokazuje wyniki rozszerzone FAQ tylko dla autorytatywnych serwisów rządowych i medycznych; dla pozostałych nie planuj go jako źródła widoczności (może pomagać innym wyszukiwarkom i AI, niski priorytet).
- Obrazy: `alt`, nowoczesny format (WebP/AVIF), podane wymiary. Tabele, grafiki i wideo tam, gdzie ułatwiają zrozumienie.
- Co najmniej jeden link wewnętrzny z istniejącej, powiązanej tematycznie strony.

## 2. Treść i intencja

- **Jedna strona = jedna główna intencja / temat.** Zanim powstanie nowa strona, sprawdź, czy inna nie odpowiada już na to samo zapytanie (kanibalizacja).
- **Typ strony wynika z wyników wyszukiwania:** jeśli na frazę wygrywają poradniki, strona sprzedażowa raczej nie wejdzie wysoko — i odwrotnie.
- **Długość wynika z intencji**, nie z liczby słów. Kompletna odpowiedź > długi tekst.
- **E-E-A-T:** autor z bio i doświadczeniem, źródła, data aktualizacji, jasna informacja, kto stoi za serwisem.
- **YMYL (finanse, zdrowie, w części edukacja)** — treści weryfikowane merytorycznie przez eksperta, aktualne przepisy i liczby, zastrzeżenia.
- **Treści z AI** — tylko z redakcją człowieka i dodanym własnym doświadczeniem lub danymi. Bez masowego generowania stron.
- Pytania użytkowników (z „Podobnych pytań”, supportu, sprzedaży) → odpowiedzi w treści.

## 3. Architektura i linkowanie wewnętrzne

- Kluczowe strony maks. **3 kliknięcia** od strony głównej; breadcrumbs na głębszych poziomach.
- **Blog / baza wiedzy w podkatalogu** (`domena.pl/blog/`), nie na subdomenie ani osobnej domenie — chyba że jest mocny powód (inny CMS, osobna marka). Treści wtedy wzmacniają domenę główną.
- Tematy w klastrach: strona główna tematu + strony szczegółowe, połączone linkami w obie strony.
- Anchory linków wewnętrznych **opisowe** (fraza dokładna lub częściowa jest w porządku), zróżnicowane. Bez „kliknij tutaj”.

## 4. Renderowanie i wydajność

- Kluczowa treść i meta w HTML z serwera (SSR / SSG / prerender). **Czysta aplikacja SPA renderowana tylko w przeglądarce to ryzyko SEO** — zgłoś je przy planowaniu.
- Core Web Vitals (p75, mobile): **LCP ≤ 2,5 s, INP ≤ 200 ms, CLS ≤ 0,1**.

## 5. Zmiany URL-i, usuwanie stron, migracje

- Każda zmiana lub usunięcie URL-a → **przekierowanie 301** na najbliższy odpowiednik + aktualizacja sitemap i linków wewnętrznych. Nigdy 404 dla strony z ruchem lub linkami zewnętrznymi.
- Migracja / redesign: mapa przekierowań przed startem, zrzut stanu (ruch, frazy, zaindeksowane strony, linkowane URL-e) przed i monitoring 4-8 tygodni po.
- Słabe lub zduplikowane treści: poprawić, scalić (301) albo `noindex` — nie zostawiać „na wszelki wypadek”.

## 6. Wiele rynków i języków

- Osobny URL dla każdej wersji językowej (`/pl/`, `/en/` lub subdomeny) — nie przełączanie treści pod tym samym adresem.
- `hreflang` wzajemny między wszystkimi wersjami + `x-default`.
- Bez automatycznych przekierowań po IP / języku przeglądarki (boty widzą wtedy tylko jedną wersję). Zamiast tego baner z propozycją zmiany.
- Treść lokalna, nie tylko tłumaczenie: waluta, przykłady, przepisy, frazy, których używa się na danym rynku.
- Arabski: `dir="rtl"`, lustrzany układ, lokalne formaty dat i liczb.

## 7. Strony, które nie powinny być w Google

- Panel po zalogowaniu, koszyk, wyniki wyszukiwania wewnętrznego, strony z parametrami filtrów → `noindex` i poza sitemap.
- **Środowiska staging / dev / preview → `noindex` + blokada dostępu (hasło)**. Częsty błąd: staging w indeksie albo `noindex` przeniesiony na produkcję.

## 8. Off-site: linki i marka

- **Jakość i dopasowanie > liczba.** Liczą się linki z serwisów powiązanych tematycznie, z rynku i w języku docelowym, z prawdziwym ruchem.
- **Nie planuj kupowania linków przekazujących moc (dofollow), sieci zapleczowych (PBN), wymiany linków ani masowego katalogowania** — to naruszenie zasad Google i ryzyko kary dla klienta.
- Płatne publikacje i współprace → `rel="sponsored"`; treści użytkowników → `rel="ugc"`.
- Zamiast tego: digital PR (dane, badania, raporty, narzędzia warte cytowania), partnerstwa i integracje, obecność ekspertów klienta w mediach branżowych, profile marki, a dla biznesu lokalnego — Google Business Profile i spójne dane NAP.
- Anchory zewnętrzne powinny wyglądać naturalnie: głównie marka i URL.

## 9. Wyszukiwarki AI (GEO) i kanały poza Google

- Świadoma decyzja w `robots.txt`, które boty AI wpuszczamy (np. `GPTBot`, `ClaudeBot`, `PerplexityBot`, `Google-Extended`) — to decyzja biznesowa klienta, nie techniczna.
- Treść łatwa do cytowania: krótka, konkretna odpowiedź na początku sekcji, dane z datą i źródłem, autor, aktualność.
- Indeksacja w Bing ma znaczenie także dla Copilota i wyszukiwania w ChatGPT.
- Część zapytań kończy się bez kliknięcia (odpowiedź AI, snippet) — dla takich fraz celem jest obecność marki w odpowiedzi, a KPI to nie tylko kliknięcia.
- Zależnie od profilu rozważ kanały poza Google: YouTube, TikTok / Instagram (B2C), LinkedIn (B2B), App Store / Google Play (aplikacje mobilne).
- `llms.txt` — opcjonalny, niski priorytet. To propozycja standardu; Google go nie używa.

## 10. Pomiar

- Przed startem: Google Search Console i Bing Webmaster Tools zweryfikowane, sitemap zgłoszona, analityka ze zgodami (cookie consent; dla GA4 — consent mode).
- KPI od góry: **biznes** (leady, sprzedaż z ruchu organicznego) → **ruch** (kliknięcia rok do roku) → **widoczność** (frazy w TOP 3 / 10 per sekcja). Średnia pozycja nie jest dobrym KPI.
- Porównania rok do roku, żeby nie mylić sezonowości z efektem prac.

## Fragment do kryteriów akceptacji

Dodawaj do historyjek dotyczących publicznych stron (wybierz punkty, które pasują):

```markdown
**SEO:**
- [ ] Strona odpowiada intencji frazy / tematu: [fraza] — nie dubluje [istniejący URL]
- [ ] Unikalny title i meta description, jeden H1
- [ ] Przyjazny URL, canonical, strona w sitemap.xml, indeksowalna
- [ ] Linki wewnętrzne z: [strony]; opisowe anchory
- [ ] OG/Twitter tags, dane strukturalne: [typ]
- [ ] Treść renderowana po stronie serwera
- [ ] Autor, źródła i data aktualizacji (treści eksperckie / YMYL)
- [ ] Zmienione/usunięte URL-e mają przekierowania 301
- [ ] hreflang dla wersji: [języki]
```
