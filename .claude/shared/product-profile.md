# Profil produktu — wspólna baza dla wszystkich skilli

Profil to krótki, ustrukturyzowany opis produktu zapisany jako **frontmatter YAML na początku `projects/<nazwa>/context/docs/context.md`**. Tworzy go skill `kickoff`. Każdy inny skill czyta go jako pierwszy, zanim zacznie pracę.

Płaskie klucze (bez zagnieżdżeń) — dzięki temu Obsidian pokazuje je jako właściwości (Properties) i można je edytować ręcznie.

## Schemat

```yaml
---
projekt: smartportfel-web
klient: produkt własny
branza: fintech                  # fintech | sport | edukacja | zdrowie | e-commerce | inna: …
podbranza: finanse osobiste
model: B2C                       # B2B | B2C | B2B2C | B2G | marketplace | wewnętrzny
kupujacy: użytkownik końcowy     # kto płaci / podpisuje umowę (w B2B często ≠ użytkownik)
uzytkownik_glowny: osoba prywatna zarządzająca finansami domowymi
problem_glowny: finanse rozproszone między bankami, brokerami i PPK
rynki: [PL]                      # PL | US | SE | NO | DK | FI | AE | SA | QA | …
jezyki: [pl]
typ_produktu: web                # web | mobile | web+mobile | landing | platforma | API
etap: growth                     # discovery | MVP | growth | utrzymanie
cel_biznesowy: jedno miejsce na wszystkie finanse osobiste w Polsce
north_star: TBD                  # uzupełnia skill metrics
monetyzacja: TBD                 # uzupełnia skill business-model
regulacje: [RODO]                # uzupełnia / weryfikuje skill compliance-scan
strona_publiczna: tak            # tak | nie — czy produkt ma publiczne, indeksowane strony (SEO)
url: https://smartportfel.app
backlog: TBD                     # np. "Jira: SPW" (klucz projektu) | "Linear: zespół" | brak
dokumentacja: TBD                # np. "Confluence: SPW" (klucz przestrzeni) | "Notion: <link do strony nadrzędnej>" | brak
analityka: TBD                   # posthog | ga4 | posthog+ga4 | brak
zaktualizowano: 2026-11-25
---
```

## Zasady

1. **Czytaj profil na start.** Jeśli `context.md` nie ma frontmatteru — zaproponuj `/kickoff`. Nie blokuj pracy: jeśli do zadania potrzebujesz 1-2 pól, dopytaj o nie wprost.
2. **Nieznane = `TBD`.** Nie zgaduj wartości. Pola listowe (`rynki`, `jezyki`, `regulacje`) zawsze jako lista, także nieznane: `[TBD]`.
3. **Nie zmieniaj profilu po cichu.** Gdy wynik skilla zmienia pole (np. `north_star`, `monetyzacja`), pokaż proponowaną zmianę i zapisz ją dopiero po akceptacji. Zaktualizuj wtedy `zaktualizowano`.
4. **Profil kontra reszta dokumentacji:** profil to skrót. Gdy profil i PRD / notatki się rozjeżdżają — zgłoś rozbieżność, nie wybieraj wersji samodzielnie.

## Jak skille korzystają z profilu

| Pole | Kto korzysta | Po co |
| --- | --- | --- |
| `branza`, `rynki` | market-research, competitors, compliance-scan | zakres researchu i regulacji |
| `model`, `kupujacy` | business-model, users, estimate | kto płaci, proces zakupowy, model przychodów |
| `uzytkownik_glowny`, `problem_glowny` | story-map, users, idi, challenge | perspektywa użytkownika |
| `cel_biznesowy`, `north_star` | metrics, prioritize, roadmap, analytics | kotwica dla decyzji i pomiaru |
| `etap` | kickoff (rekomendacje), roadmap, estimate, prioritize (kontekst — metodę RICE / ICE wybiera po dostępnych danych) | ile mamy danych i pewności |
| `strona_publiczna`, `url`, `jezyki` | seo-audit, user-stories, story-map | czy stosować zasady SEO, hreflang |
| `backlog` | backlog-sync, user-stories, status-report | gdzie trafiają historyjki |
| `dokumentacja` | docs-sync, prd, meeting-transcript-summary | gdzie publikujemy dokumentację biznesową |
| `analityka` | analytics, metrics, prioritize | skąd brać dane o zachowaniach |
