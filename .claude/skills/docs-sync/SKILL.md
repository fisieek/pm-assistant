---
name: docs-sync
description: Publikacja i aktualizacja dokumentacji biznesowej w Confluence (lub Notion wg profilu). Lokalne pliki są źródłem prawdy; sprawdza cudze zmiany przed nadpisaniem, zapis po podglądzie i zgodzie. Użyj, gdy trzeba opublikować lub pobrać dokumentację.
---

# Docs sync (Confluence / Notion)

## Cel

Dokumentacja powstaje i żyje lokalnie (`projects/<nazwa>/context/`), a klient i zespół czytają ją w swoim narzędziu. Skill **publikuje i aktualizuje strony bez ręcznego przeklejania** i pilnuje, żeby nie nadpisać cudzych zmian.

## Zanim zaczniesz

1. Profil → pole `dokumentacja`, np. `Confluence: SPW` (klucz przestrzeni) albo `Notion: <link do strony nadrzędnej>`. Brak → zapytaj o narzędzie i miejsce, zaproponuj zapis w profilu.
2. Narzędzie podpięte? Confluence → narzędzia Atlassian (`atlassian` / `confluence` w nazwie); Notion → narzędzia `notion`. Brak → instrukcja z `.claude/shared/integrations.md` i tryb bez integracji (niżej).
3. Zasady zapisu do systemów zewnętrznych → `.claude/shared/integrations.md`. **Obowiązują zawsze.**

## Mapa synchronizacji

Plik `context/docs/docs-sync.md` łączy lokalne pliki ze stronami. Utwórz go przy pierwszej publikacji:

```markdown
# Docs sync: [Projekt]
**Narzędzie:** Confluence · **Przestrzeń / strona nadrzędna:** SPW / "Dokumentacja produktu"

| Plik lokalny | Strona | ID / link | Wersja w narzędziu | Ostatnia synchronizacja |
| --- | --- | --- | --- | --- |
| docs/prd.md | PRD | 123456 | 7 | 2026-11-25 |
```

## Domyślna struktura stron

```
[Projekt] — Dokumentacja produktu
├── Kontekst i profil produktu     ← docs/context.md
├── PRD                            ← docs/prd.md
├── Użytkownicy i persony          ← docs/users.md
├── Rynek i konkurencja            ← docs/market.md + docs/competitors.md
├── Model biznesowy                ← docs/business-model.md
├── Metryki                        ← docs/metrics.md
├── Roadmapa                       ← docs/roadmap.md
├── Compliance                     ← docs/compliance.md
├── Decyzje                        ← docs/decisions.md
└── Spotkania i statusy            ← meetings/*.md (tylko notatki: bez *-transkrypcja.md i bez wewnętrznych *-przygotowanie.md), delivery/status-*.md
```

Dopasuj do struktury, która już istnieje w przestrzeni klienta — nie przebudowuj jej bez zgody.

## Publikacja / aktualizacja

1. Użytkownik wskazuje dokumenty (albo „wszystko, co się zmieniło od ostatniej synchronizacji” — porównaj daty w mapie).
2. **Sprawdź zmiany w narzędziu:** jeśli wersja strony jest nowsza niż w mapie, ktoś ją edytował. Pokaż, co się zmieniło, i zapytaj: przenieść te zmiany do pliku lokalnego, nadpisać czy pominąć. **Nigdy nie nadpisuj po cichu.**
3. **Przygotowanie treści:**
   - pomiń frontmatter YAML (w Confluence profil jako tabela na stronie „Kontekst”);
   - linki między plikami → linki między stronami;
   - diagramy Mermaid → zostaw jako blok kodu albo opisz tabelą (zależnie od możliwości narzędzia);
   - nie publikuj: transkrypcji, notatek przygotowawczych (`*-przygotowanie.md`), `code/`, surowych eksportów z `research/`, wewnętrznych narzutów i buforów z wycen — chyba że użytkownik wprost o to poprosi.
4. **Podgląd:** lista stron do utworzenia / aktualizacji, w jakim miejscu, z krótkim opisem zmian.
5. **Zapis dopiero po wyraźnym „tak”.**
6. Zaktualizuj `docs-sync.md` (ID, wersja, data) i podaj linki do stron.

## Pobieranie z narzędzia

Gdy klient edytuje dokumentację w Confluence / Notion: pobierz stronę, pokaż różnice względem pliku lokalnego i zaproponuj aktualizację pliku. Rozbieżności merytoryczne (np. inna decyzja niż w `decisions.md`) zgłoś jako punkt do decyzji.

## Tryb bez integracji

Przygotuj treść gotową do wklejenia (markdown) dla każdej strony i listę, gdzie ją wkleić.

## Zasady

- **Nie usuwaj stron** ani komentarzy. Strona do wycofania → zaproponuj przeniesienie do archiwum, użytkownik robi to sam.
- Uprawnienia do stron i udostępnianie — poza zakresem skilla.
