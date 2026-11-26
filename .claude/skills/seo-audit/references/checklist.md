# Checklista audytu SEO

Każdy punkt oceniaj: `✅` OK · `⚠️` do poprawy · `❌` problem · `❓` brak danych · `N/A`. Przy `⚠️` i `❌` zapisz dowód.

## 1. Techniczne (waga 15)

- [ ] HTTPS, jedna wersja domeny (www / bez www, z ukośnikiem / bez) — reszta przekierowuje 301
- [ ] `robots.txt` poprawny, nie blokuje ważnych stron ani zasobów (CSS, JS)
- [ ] `sitemap.xml` istnieje, jest wskazana w robots.txt, zawiera tylko strony 200, indeksowalne i kanoniczne
- [ ] Brak łańcuchów i pętli przekierowań; brak linków wewnętrznych do 404 i przekierowań
- [ ] Nieistniejąca strona zwraca 404 (nie 200 — „soft 404”)
- [ ] Parametry i filtry (sortowanie, fasety) nie tworzą tysięcy indeksowalnych duplikatów
- [ ] Kluczowa treść i linki obecne w HTML z serwera (SSR / SSG / prerender); SPA tylko po stronie przeglądarki = ryzyko
- [ ] Wersja mobilna ma tę samą treść co desktop (indeksowanie mobile-first)
- [ ] Duże serwisy (>10 tys. URL-i): crawl budget — boty nie marnują czasu na mało wartościowe adresy

## 2. Indeksacja (waga 10)

- [ ] Liczba zaindeksowanych stron ≈ liczba stron, które chcemy mieć w indeksie (raport „Strony” w GSC)
- [ ] Powody wykluczenia przejrzane; dużo „Zeskanowano — obecnie nie zindeksowano” = sygnał słabej jakości lub duplikacji
- [ ] Brak przypadkowego `noindex` na ważnych stronach
- [ ] Canonicale spójne (wskazują na siebie lub właściwą wersję), zgodne z sitemap i linkowaniem
- [ ] Staging / preview / dev niezaindeksowane
- [ ] Domena zweryfikowana w Google Search Console i Bing Webmaster Tools; sitemap zgłoszona w obu
- [ ] (Opcjonalnie) IndexNow dla Bing przy częstych zmianach treści

## 3. On-page (waga 15)

- [ ] Unikalne `<title>` (do ~60 znaków) z główną frazą, napisane pod kliknięcie
- [ ] Unikalne meta description (~150-160 znaków) z korzyścią i wezwaniem do działania
- [ ] Strony z dużą liczbą wyświetleń i niskim CTR (GSC) zidentyfikowane jako szybkie wygrane
- [ ] Jeden H1, logiczna hierarchia nagłówków odpowiadająca strukturze treści
- [ ] Przyjazne URL-e (krótkie, małe litery, myślniki, bez ID)
- [ ] Obrazy: `alt`, opisowe nazwy plików, WebP/AVIF, wymiary, lazy loading poniżej pierwszego ekranu
- [ ] Tabele, grafiki, wideo tam, gdzie ułatwiają zrozumienie (wpływ pośredni: zaangażowanie, Google Grafika, udostępnienia)

## 4. Treść i intencja (waga 15)

- [ ] Każda kluczowa strona ma przypisaną główną frazę / temat i **intencję zgodną z tym, co wygrywa w wynikach** (poradnik vs kategoria vs porównanie vs narzędzie)
- [ ] Brak kanibalizacji: dla tej samej frazy nie konkuruje kilka naszych URL-i (GSC: zapytanie → kilka stron)
- [ ] Długość wynika z intencji i z tego, czego potrzebuje użytkownik, nie z liczby słów u konkurencji
- [ ] Słaba, zduplikowana lub nieaktualna treść zidentyfikowana → poprawić, scalić (301), oznaczyć `noindex` lub usunąć; wysoki udział stron dobrej jakości w całym serwisie
- [ ] Pokrycie tematu: kluczowe tematy mają stronę główną klastra i strony szczegółowe, połączone linkami (hub & spoke)
- [ ] Pytania użytkowników („Podobne pytania”, support, sprzedaż) mają odpowiedzi w treści
- [ ] **E-E-A-T:** autor z bio i doświadczeniem, źródła i dane, data aktualizacji, strony „O nas” i kontakt, jasna informacja, kto stoi za serwisem
- [ ] **YMYL (finanse, zdrowie):** treści sprawdzane merytorycznie przez eksperta, zastrzeżenia, aktualność przepisów i liczb
- [ ] Treści z AI redagowane przez człowieka, z własnym doświadczeniem lub danymi; brak masowo generowanych stron

## 5. Architektura i linkowanie wewnętrzne (waga 10)

- [ ] Kluczowe strony maks. 3 kliknięcia od strony głównej
- [ ] Brak stron-sierot (bez linków wewnętrznych)
- [ ] Breadcrumbs na stronach głębszego poziomu
- [ ] Blog / baza wiedzy w podkatalogu domeny głównej (subdomena lub osobna domena tylko z uzasadnieniem)
- [ ] Anchory linków wewnętrznych opisowe (fraza dokładna lub częściowa jest tu w porządku), zróżnicowane; bez „kliknij tutaj”
- [ ] Mocne strony (z ruchem i linkami zewnętrznymi) linkują do stron priorytetowych
- [ ] Nawigacja i stopka nie są jedynym źródłem linków wewnętrznych — linki w treści

## 6. Dane strukturalne i social (waga 5)

- [ ] JSON-LD adekwatny do typu strony: `Organization`, `WebSite`, `BreadcrumbList`, `Product` / `SoftwareApplication`, `Article` (z autorem), `Event`, `LocalBusiness`. `FAQPage` daje wyniki rozszerzone w Google tylko serwisom rządowym i medycznym (od 2023 r.) — brak FAQPage nie jest problemem
- [ ] Brak błędów w testach danych strukturalnych; dane zgodne z treścią widoczną na stronie
- [ ] Encje powiązane (organizacja ↔ autorzy ↔ produkty, `sameAs` do profili marki)
- [ ] Open Graph i Twitter Card na kluczowych stronach

## 7. Wydajność (waga 10)

- [ ] LCP ≤ 2,5 s, INP ≤ 200 ms, CLS ≤ 0,1 (mobile, p75, dane z pola, jeśli są)
- [ ] Ciężkie obrazy, fonty i skrypty zewnętrzne zidentyfikowane
- [ ] Wynik Lighthouse dla kluczowych szablonów (strona główna, kategoria / oferta, artykuł)

## 8. Autorytet i profil linków (waga 10)

Źródła: GSC → „Linki”, Bing Webmaster → backlinki, opcjonalnie Ahrefs / Semrush / Senuto.

- [ ] Liczba domen linkujących i trend (rośnie / stabilna / spada)
- [ ] Najważniejsze domeny linkujące są **tematycznie powiązane** i w **języku / z rynku** docelowym
- [ ] Rozkład anchorów zewnętrznych naturalny: głównie marka, URL, ogólne; frazy dokładne to mała mniejszość (nadmiar = ryzyko nadoptymalizacji)
- [ ] Brak wzorców spamu: farmy linków, PBN, masowe katalogi, niepowiązane serwisy obcojęzyczne. Plik disavow tylko przy ręcznej karze lub jednoznacznym schemacie — Google zwykle sam ignoruje przypadkowy spam
- [ ] Płatne publikacje i współprace oznaczone `rel="sponsored"`, treści użytkowników `rel="ugc"`
- [ ] Wzmianki o marce i obecność w mediach branżowych (także bez linku)
- [ ] Luka względem konkurencji: domeny linkujące do konkurentów, a nie do nas (tylko z danych narzędzia)
- [ ] Biznes lokalny: profil Google Business, spójne dane NAP (nazwa, adres, telefon) w katalogach

## 9. Międzynarodowe (waga 5)

- [ ] Osobne URL-e per język / rynek
- [ ] `hreflang` wzajemny, z `x-default`, zgodny z canonicalami
- [ ] Brak automatycznych przekierowań po IP / języku przeglądarki
- [ ] `lang` w HTML; RTL i lokalne formaty dla arabskiego
- [ ] Treść faktycznie lokalna (waluta, przykłady, prawo), nie tylko tłumaczenie
- [ ] Linki i wzmianki z rynków docelowych (sygnał geograficzny)

## 10. Wyszukiwarki AI i kanały poza Google (waga 5)

- [ ] Świadoma polityka botów AI w `robots.txt` (`GPTBot`, `ClaudeBot`, `PerplexityBot`, `Google-Extended`) — decyzja klienta
- [ ] Treść cytowalna: krótkie, konkretne odpowiedzi na początku sekcji, dane z datą i źródłem, autor
- [ ] Strona zaindeksowana w Bing (źródło dla Copilota i wyszukiwania w ChatGPT)
- [ ] Zidentyfikowane frazy z odpowiedzią AI / zero-click — inne oczekiwania co do CTR i inne KPI
- [ ] Rekomendacja kanałów poza Google wg profilu: YouTube, TikTok / Instagram (B2C, młodsi użytkownicy), LinkedIn (B2B), App Store / Google Play (ASO dla aplikacji mobilnych), marketplace'y (e-commerce)
- [ ] `llms.txt` — opcjonalny, niski priorytet
