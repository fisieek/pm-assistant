# PM-Assistant

Cześć, z tej strony Filip! 🙋🏽‍♂️ Jeśli pracujesz jako PO/PM, szczególnie w software house'ie i szukasz narzędzi, które realnie będą Cię wspierać w Twojej pracy, to jesteś w dobrym miejscu! 

Przez ostatnie miesiące testowałem różne sposoby na jak najlepsze wykorzystanie AI w codzienności Product Ownera i tak powstał **PM-Assistant** - agent, który zna i rozumie Twoje projekty, dzięki czemu jest w stanie pomagać Ci na wielu etapach Twojej pracy. Nie jest to aplikacja, a zestaw reguł (umiejętności), dzięki którym Twoja praca będzie jeszcze efektywniejsza 🚀

Cieszę się, że asystent, który przygotowałem Cię zainteresował i mam nadzieję, że będzie przydatny w Twojej pracy!

## Jak to działa?

1. Pobierz tę przestrzeń na swój komputer i uruchom w Claude Code. Reguły z `AGENTS.md` przeczytają też agenci AI w wielu innych aplikacjach/IDE, jak Cursor czy Codex.
2. Edytuj plik **AGENTS.md** według własnego stylu pracy. To miejsce, które powinno stanowić pierwszy punkt odniesienia i wiedzy na Twój temat i stylu Twojej pracy. Miejsca do edycji są oznaczone ✏️ - opisz siebie, branże, w których pracujesz, wszystko to, o czym Twój asystent AI powinien pamiętać w każdej sesji (rozmowie). Uwaga: kontekst nie powinien być zbyt duży, by rozmowy nie zużywały zbyt dużych zasobów (tokenów). Warto to regularnie weryfikować. Plik może ewoluować w czasie, nie musisz wszystkiego ustalać na początku. 
3. W folderze **projects** znajdują się na start przykładowe projekty - pełnią one wyłącznie rolę demonstracyjną. Zanim zaczniesz rozmawiać z asystentem, przygotuj przynajmniej jeden własny projekt według schematu folderów i plików z przykładów. Pomoże Ci w tym **README** w folderze **projects** oraz skill `/kickoff`, który jest punktem startowym dla każdego projektu, nad którym będziesz pracować. 

---

## Wymagania

- Zainstalowany [Claude Code](https://claude.com/claude-code) lub inne IDE (np. Codex, Cursor) i konto z dostępem do niego. Nie musisz umieć programować. 
- Przydatny będzie dostęp do repozytorium projektu w GitHub/GitLab, by pobrać repozytorium `projects/<nazwa>/code/`. Kod służy do dokładniejszej analizy, jak działa aplikacja oraz do budowania prototypów. 
- Opcjonalnie [Obsidian](https://obsidian.md) - repozytorium jest jednocześnie vaultem, więc dokumenty możesz czytać i edytować w Obsidianie, a Claude pracuje na tych samych plikach.

---

## Szybki start

```bash
git clone https://github.com/fisieek/pm-assistant.git
```

```bash
cd pm-assistant && claude
```

Claude Code sam znajduje `.claude/skills/`.

Możesz wywołać skill wprost, np.:

```
/prd
```

lub po prostu opisz swój problem - skille ładują się same, gdy pasują do tego, o co pytasz.

### Jak wygląda typowa sesja

```
> /kickoff
  (5 pytań biznesowych: branża i rynek, B2B/B2C, użytkownik, cel, zakres; struktura projektu + profil produktu)

> Zrób analizę konkurencji, skup się na cennikach.
  (skill competitors: shortlista do akceptacji, profile, macierz funkcji, cenniki, białe plamy)

> Wrzucam transkrypcję z wczorajszego spotkania do meetings/. Zrób notatkę dla klienta.
  (skill meeting-transcript-summary: decyzje, action pointy z osobami, propozycje wpisów do decyzji i RAID)

> Klient chce dodać czat w aplikacji do MVP.
  (skill change-request: czy to zmiana zakresu, wpływ na czas i budżet, opcje, draft odpowiedzi do klienta)

> Rozpisz MVP jako story map i dodaj storki do Jiry.
  (skill story-map → user-stories → backlog-sync: podgląd i zapis w Jirze dopiero po Twoim „tak”)
```

---

## Co jest w środku

Skille w folderze `.claude/skills/` pozwalają na szybkie wykonywanie powtarzalnych zadań według instrukcji zapisanych w plikach `SKILL.md`. Każdy skill jest jednocześnie komendą `/nazwa`. Przygotowałem te, które są mi szczególnie przydatne w pracy produktowca/PM w software housie. 

**Uwaga: skille możesz dopasować do siebie i swojego modelu pracy.** Miejsca do zmiany są oznaczone ✏️ (np. narzuty i bufory w `estimate`).
Co więcej lista skilli nie jest ostateczna - jeśli czegoś Ci brakuje, utwórz nowy lub poproś Claude o przygotowanie bazując na Twojej potrzebie i celu, który chcesz osiągnąć. 

### Jak to jest poukładane

Skille tworzą jeden system. Wszystko zaczyna się od wywołania `kickoff`, który pozwala na utworzenie niezbędnych podfolderów i plików i który zapisuje na początku `context.md` (branża, B2B/B2C, rynki, użytkownik, cel, North Star, narzędzia). Każdy kolejny skill czyta go jako pierwszy, więc nie musisz w każdej rozmowie tłumaczyć, o jaki produkt chodzi.
Uwaga: Może być tak, że Twój zespół trzyma już w repozytorium pliki opisujące projekt takie jak `context.md`. 

Wspólne zasady leżą w `.claude/shared/`:

| Plik | Co zawiera |
| --- | --- |
| `product-profile.md` | schemat profilu produktu i zasady jego aktualizacji |
| `research.md` | skąd brać dane z zewnątrz, jak cytować źródła, poziomy pewności |
| `seo-principles.md` | zasady SEO stosowane przy planowaniu każdej pracy na publicznych stronach |
| `integrations.md` | jak podpiąć Perplexity, Tavily, Firecrawl, Jirę, Confluence, Notion, PostHog, GA4 |
| `docs-conventions.md` | jedna wersja dokumentów żywych, zgoda przed zmianą istniejących plików, format decyzji, nazwy plików |

### Start

| Skill | Do czego |
| --- | --- |
| `kickoff` | 5 pytań biznesowych (branża i rynek, model, użytkownik i problem, cel, zakres) — tylko o to, czego nie ma w dostarczonych materiałach — parafraza, struktura projektu i profil produktu. Dokumenty, na które materiały dają podstawę (persony, SWOT, konkurencja, model biznesowy, PRD…), powstają od razu jako wersje wstępne ze źródłami. Od tego zaczynasz. Działa też dla istniejącego projektu bez profilu. |

### Discovery - warsztaty, badania, definiowanie produktu

| Skill | Do czego |
| --- | --- |
| `pd-workshops` | Porządkuje materiały z warsztatów discovery w raport według 9-punktowego szablonu (cel biznesowy, wizja, użytkownicy, konkurencja, monetyzacja, ograniczenia, zakres, MVP, wersja docelowa). |
| `users` | 3-5 person użytkowników na podstawie warsztatów i rozmów: bóle, potrzeby, jobs to be done, korzyści. |
| `idi` | Scenariusz wywiadów pogłębionych (IDI) z użytkownikami, z pytaniami niesugerującymi odpowiedzi. |
| `market-research` | Analiza rynku: TAM/SAM/SOM, trendy, regulacje i bariery wejścia per rynek, implikacje dla produktu. Każda liczba ze źródłem. |
| `competitors` | Analiza konkurencji: profile, macierz funkcji, cenniki, głos użytkowników z recenzji, białe plamy. |
| `business-model` | Dialog o modelu biznesowym: warianty monetyzacji, Lean Canvas, pricing, unit economics, hipotezy do walidacji. |
| `compliance-scan` | Regulacje branża × rynek (RODO, EAA, AI Act, DORA, COPPA, PDPL…) → wymagania niefunkcjonalne i pytania do prawnika. To nie porada prawna. |
| `swot-analysis` | Analiza SWOT produktu na podstawie dokumentacji, rynku, konkurencji i kodu, z wnioskami. |
| `prd` | PRD na podstawie materiałów z `docs/` i kodu. Braki oznacza jako TBD, nie wymyśla. |
| `challenge` | Sparing partner: 5 pytań podważających pomysł lub wymaganie, bez pytań o rzeczy już ustalone w dokumentacji. |

### Planowanie - metryki, zakres, priorytety

| Skill | Do czego |
| --- | --- |
| `metrics` | North Star, drzewo metryk, guardrails, karty metryk z baseline i celem, sprawdzenie mierzalności. |
| `story-map` | Duża paczka zmian → mapa ścieżki użytkownika pocięta na release'y (walking skeleton, MVP, R2); historyjki przez `user-stories`. |
| `prioritize` | RICE albo ICE — metodę dobiera do danych, które masz. Ranking, uzasadnienie, analiza wrażliwości. |
| `roadmap` | Roadmapa Now / Next / Later oparta o outcomes (lub kwartały), z sekcją „Nie robimy” i widokiem dla klienta. |
| `estimate` | Wstępna wycena: WBS, estymacja trzypunktowa per rola, narzuty, bufor ryzyka, warianty, wersja dla klienta. |

### Delivery - backlog, spotkania, iteracje

| Skill | Do czego |
| --- | --- |
| `user-stories` | User stories z kryteriami akceptacji (także SEO i compliance), z uwzględnieniem kontekstu projektu i stanu kodu. |
| `backlog-sync` | Jira (lub inne narzędzie z profilu): pobieranie backlogu i sprintu, dodawanie i edycja storek. Zapis po podglądzie i Twojej zgodzie. |
| `change-request` | Ocena prośby klienta o zmianę zakresu: wpływ na zakres, czas, budżet, opcje, rekomendacja, draft odpowiedzi. |
| `meeting-transcript-summary` | Transkrypcja spotkania → notatka do udostępnienia klientowi i zespołowi, z action pointami, decyzjami i ryzykami. |
| `sprint-review` | Lista funkcjonalności ze sprintu → notatka na sprint review: co dowieziono, jaką wartość, co zostało. |
| `status-report` | Raport statusowy RAG dla klienta lub zespołu + prowadzenie RAID logu (ryzyka, założenia, problemy, zależności). |
| `docs-sync` | Publikacja i aktualizacja dokumentacji biznesowej w Confluence (lub Notion — wg profilu). Lokalne pliki są źródłem prawdy. |
| `project-update` | Nowy materiał (dokument, transkrypcja, mail, wyniki analityki, testy) → przegląd całej dokumentacji projektu, lista plików i zmian do akceptacji, edycja dopiero po Twojej zgodzie. |

### Prototypowanie - jedyne miejsce, gdzie asystent pisze kod

| Skill | Do czego |
| --- | --- |
| `prototype` | Prototyp aplikacji, modułu lub funkcji (także z ticketa w Jirze): wywiad, analiza kodu i komponentów, plan do akceptacji, implementacja w odizolowanej lokalnej kopii repo na gałęzi `prototype/*`. Commit i merge w kopii tylko na Twoją wyraźną prośbę, push do GitHuba wyłączony. |
| `prototype-review` | Obowiązkowy, niezależny review prototypu przez osobnego agenta (`.claude/agents/code-reviewer.md`, tylko odczyt): bezpieczeństwo, izolacja, poprawność, reużycie komponentów. Ręcznie: `/prototype-review projects/<p>/prototypes/<slug> <baza>`. |

### Pomiar - zachowania użytkowników i widoczność

| Skill | Do czego |
| --- | --- |
| `analytics` | PostHog / GA4 / eksport CSV: odpowiedzi na pytania produktowe, przegląd lejków i retencji, tracking plan, szkic testu A/B. |
| `seo-audit` | Trzy tryby: audyt istniejącej strony ze scoringiem w 10 obszarach (technika, indeksacja, on-page, treść i intencja z E-E-A-T, architektura i linkowanie wewnętrzne, dane strukturalne, Core Web Vitals, autorytet i profil linków, wersje językowe / hreflang, wyszukiwarki AI), diagnoza spadku ruchu i plan SEO dla nowej strony. Wynik → backlog poprawek i szacunek wartości ruchu. |

---

## Integracje (opcjonalne)

Bez żadnej integracji asystent korzysta z wbudowanego wyszukiwania i z plików, które mu podasz. Integracje dają lepsze dane i oszczędzają przeklejania:

| Narzędzie | Do czego |
| --- | --- |
| Perplexity | wielkość rynku, trendy, regulacje |
| Tavily | wyszukiwanie konkurentów, recenzji, newsów |
| Firecrawl | cenniki i strony konkurencji, crawl strony pod SEO |
| Jira + Confluence | backlog i dokumentacja biznesowa (jeden serwer Atlassian) |
| Notion | dokumentacja — alternatywa dla Confluence |
| PostHog, Google Analytics 4 | zachowania użytkowników |

Instrukcja krok po kroku: [`.claude/shared/integrations.md`](.claude/shared/integrations.md). Większość narzędzi łączy się przez logowanie w przeglądarce, a konfiguracja zapisuje się na Twoim komputerze, nie w repozytorium, więc żaden klucz ani token nie trafi do gita.

---

### Własny skill

Jeden folder, jeden plik:

```
.claude/skills/<nazwa-skilla>/SKILL.md
```

Na górze pliku frontmatter z `name` i `description`:

```markdown
---
name: nazwa-skilla
description: Co robi ten skill i kiedy go użyć.
---
```

**Struktura powinna być płaska.** Nie twórz podfolderów grupujących kilka skilli. Claude Code czyta `.claude/skills/<nazwa>/SKILL.md`. Nazwa folderu = nazwa komendy, więc `name` w pliku powinno być takie samo jak nazwa folderu.

---

## Kod projektów jest tylko do odczytu

Folder `projects/<nazwa>/code/` służy do analizy, nie do programowania. Zabezpieczenia:

- `.gitignore` nie wpuszcza zawartości `code/` ani `prototypes/` do tego repozytorium.
- `.claude/settings.json` (`deny`) blokuje asystentowi edycję plików wewnątrz sklonowanego repo, odczyt plików z sekretami (`.env`, `.env.local`, `.env.production` itp. i kluczy — `.env.example` zostaje czytelny) i komendy git zmieniające stan repo w `code/`.
- `.claude/hooks/guard-bash.sh` sprawdza każdą komendę Bash w całości i **blokuje** w repo klienta każdy zapis i każdą zmianę stanu (cp, `sed -i`, `>`, npm, python / node, curl, git commit / push / merge / checkout / pull…, `gh`), także przez `cd` i ścieżki względne, a w całej przestrzeni — użycie plików z sekretami w terminalu. Uboczny efekt: komendy, które tylko wspominają `.env` albo `git push` w tekście wykonywanym przez `sh -c`, też zostaną zablokowane lub wywołają okno zgody.
- Repo aplikacji klonuj zawsze do podfolderu, np. `code/app/` — taki układ obejmują blokady.
- Zabezpieczenia nie obejmują procesów uruchamianych przez skrypty projektu (np. `postinstall`) i działają tylko w Claude Code.

### Commit, push i merge w tym repo i w prototypach

Asystent robi je **tylko na Twoją wyraźną prośbę** (np. „zrób commit zmian w dokumentacji”), nigdy sam z siebie. Dodatkowo każda taka komenda — także w obejściach typu `git -c …` czy `sh -c "…"` — oraz każde `gh` wyświetla **okno zgody w aplikacji**: klikasz Ty, asystent nie może go zatwierdzić. Tak samo działa usuwanie rekurencyjne (`rm -r`). Uwaga: w trybach z automatycznym zatwierdzaniem (np. bypass permissions) okno może się nie pojawić.

**Wyjątek: `prototype`.** Prototyp powstaje w osobnej, lokalnej kopii repozytorium (`projects/<nazwa>/prototypes/<slug>/`) na gałęzi `prototype/*`. Kopia jest sklonowana z lokalnego folderu `code/` i ma wyłączony push, więc nie ma połączenia z GitHubem. Jeśli potrzebna jest świeższa baza, odświeżenie `code/` (fetch / pull) robisz sam — asystent nie zmienia stanu `code/`. Domyślnie zmiany zostają niezacommitowane; commit na gałęzi `prototype/*` (i merge w obrębie kopii) asystent zrobi, jeśli o to poprosisz. Przeniesienie prototypu do repo klienta i push do GitHuba robisz sam.

---

## Licencja

MIT. Możesz z tego korzystać, zmieniać i udostępniać dalej, jak chcesz. Jeśli coś Ci się przyda albo masz pomysł na lepszy skill, daj znać.
