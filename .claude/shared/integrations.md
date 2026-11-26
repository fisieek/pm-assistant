# Integracje — jak podpiąć zewnętrzne narzędzia

Wszystkie integracje są **opcjonalne**. Bez nich skille działają na wbudowanym wyszukiwaniu i na danych wklejonych przez użytkownika.

## Zasada bezpieczeństwa: nic nie trafia do repozytorium

- Integracje dodajesz komendą `claude mcp add` w zakresie **local** (domyślny). Konfiguracja zapisuje się w `~/.claude.json` na Twoim komputerze, **nie w tym repo**.
- Tam, gdzie się da, używamy **logowania przez przeglądarkę (OAuth)** zamiast kluczy API. Wtedy żaden klucz nie pojawia się nawet w historii terminala.
- Nie twórz w repo plików `.mcp.json` z kluczami. Pliki `.env` i `.env.*` są w `.gitignore`.

## Komendy

Uruchom w terminalu, w folderze tego repo. Potem w Claude Code wpisz `/mcp` i zaloguj się w przeglądarce.

| Narzędzie | Do czego | Komenda |
| --- | --- | --- |
| **Perplexity** | rynek, trendy, regulacje (odpowiedzi z cytatami) | `claude mcp add --transport http perplexity https://api.perplexity.ai/mcp` |
| **Tavily** | wyszukiwanie konkurentów, recenzji, newsów | `claude mcp add --transport http tavily https://mcp.tavily.com/mcp/` |
| **Firecrawl** | cenniki, strony konkurencji, crawl pod SEO | `claude mcp add --transport http firecrawl https://mcp.firecrawl.dev/v2/mcp-oauth` |
| **Jira + Confluence (Atlassian)** | backlog (historyjki) i dokumentacja biznesowa — jeden serwer dla obu | `claude mcp add --transport http atlassian https://mcp.atlassian.com/v2/mcp` |
| **Notion** (alternatywa dla Confluence) | dokumentacja biznesowa | `claude mcp add --transport http notion https://mcp.notion.com/mcp` |
| **PostHog** | zachowania użytkowników w produkcie | `claude mcp add --transport http posthog https://mcp.posthog.com/mcp` |
| **Google Analytics 4** | ruch, akwizycja, konwersje | patrz niżej — wymaga Google Cloud |

Adresy sprawdzone 2026-11-26: Perplexity, Tavily i Firecrawl mają serwery zdalne z logowaniem OAuth (bez klucza w komendzie). Atlassian w części dokumentacji podaje `https://mcp.atlassian.com/v1/mcp/authv2` — jeśli `/v2/mcp` nie działa, użyj tego adresu.

Adresy serwerów zmieniają się co jakiś czas. Jeśli komenda nie działa, sprawdź aktualny adres w dokumentacji dostawcy: [Perplexity](https://docs.perplexity.ai/guides/mcp-server), [Tavily](https://docs.tavily.com/documentation/mcp), [Firecrawl](https://docs.firecrawl.dev/mcp-server), [Atlassian](https://support.atlassian.com/atlassian-rovo-mcp-server/docs/getting-started-with-the-atlassian-remote-mcp-server/), [PostHog](https://posthog.com/docs/model-context-protocol/claude-code).

**Gdy dostawca daje tylko klucz API** (starsze wersje serwerów, wariant `?tavilyApiKey=…`, nagłówek `Authorization: Bearer …`): klucz wpisany w komendzie zostaje w historii powłoki, a wpisany w URL — także w `~/.claude.json`. Wtedy wyłącz zapis historii dla tej jednej komendy (w zsh / bash: spacja na początku komendy przy włączonym `HIST_IGNORE_SPACE` / `HISTCONTROL=ignorespace`) albo przekaż klucz zmienną środowiskową (`-e NAZWA=$NAZWA`), ustawioną wcześniej poza historią. Nigdy nie wklejaj klucza do rozmowy z asystentem.

### Google Analytics 4

Oficjalny serwer Google (`analytics-mcp`, tylko odczyt) działa lokalnie i wymaga projektu w Google Cloud z włączonym Analytics Data API oraz poświadczeń (`GOOGLE_APPLICATION_CREDENTIALS`, `GOOGLE_CLOUD_PROJECT`). Instrukcja: [google-analytics-mcp](https://github.com/googleanalytics/google-analytics-mcp).

W praktyce PM ma często tylko dostęp „viewer” do property klienta. **Wtedy wystarczy tryb eksportu:** wyeksportuj raport z GA4 (CSV) i wrzuć go do `projects/<nazwa>/context/research/` — skill `analytics` pracuje na pliku.

### Narzędzia bez MCP (darmowe, bez konfiguracji)

- **PageSpeed Insights API** — Core Web Vitals; skill `seo-audit` woła je przez `WebFetch`.
- **Google Search Console, Bing Webmaster Tools** — tryb eksportu: raport „Strony” / „Skuteczność” jako CSV do `research/`.

Z którego narzędzia korzysta dany projekt, mówią pola `backlog` i `dokumentacja` w profilu (`.claude/shared/product-profile.md`). Zmiana narzędzia = zmiana pola + podpięcie innego serwera; skille `backlog-sync` i `docs-sync` dopasują się same.

## Zasady zapisu do zewnętrznych systemów (Jira, Confluence, Notion i inne)

Zapis w Jirze czy Confluence widzą klient i zespół, więc:

1. **Najpierw podgląd.** Pokaż listę zmian (co powstanie / co się zmieni, w którym projekcie).
2. **Zapis dopiero po wyraźnym „tak”** użytkownika w rozmowie. Zgoda dotyczy tej jednej paczki zmian, nie kolejnych.
3. **Nigdy nie usuwaj** zgłoszeń, stron, komentarzy ani sprintów.
4. **Status, osoba przypisana, sprint** — tylko na wyraźną prośbę. **Priorytet** — można go nadać przy tworzeniu nowego zgłoszenia (widoczny w podglądzie); zmiana priorytetu istniejących zgłoszeń, także masowa po `prioritize`, tylko na wyraźną prośbę i z tabelą przed / po.
5. Po zapisie podaj listę kluczy (np. `SPW-123`) z linkami.

Analityka (PostHog, GA4) — **tylko odczyt**. Nie twórz dashboardów, insightów, flag ani ankiet, chyba że użytkownik wprost o to poprosi.

**Co jest blokadą twardą, a co zasadą:** `.claude/settings.json` blokuje kilka narzędzi usuwających (Notion: usuwanie stron, baz i komentarzy; Atlassian: `executeDestructive`) — przy założeniu nazw serwerów `notion` i `atlassian` jak w tabeli wyżej. Nazwy narzędzi (`notion-delete-pages`, `notion-delete-databases`, `notion-delete-comment`, `executeDestructive`) pochodzą z tych samych serwerów udostępnianych jako konektory claude.ai (stan 2026-11-26); po podpięciu sprawdź w `/mcp`, czy się zgadzają, a jeśli serwer nazwiesz inaczej — popraw prefiks `mcp__<nazwa>__` w `deny`. Pozostałe zasady z tej sekcji (podgląd, zgoda, analityka tylko do odczytu) obowiązują jako instrukcje dla asystenta — narzędzia zapisu w PostHog, Jirze i Confluence pozostają technicznie dostępne. Jeśli chcesz twardej blokady, dopisz konkretne nazwy narzędzi do `deny` (lista: `/mcp`).

## Sprawdzenie, co jest podpięte

W Claude Code: `/mcp`. Skill, który potrzebuje integracji, sam sprawdza dostępne narzędzia i mówi, z czego korzysta.
