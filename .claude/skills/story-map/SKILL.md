---
name: story-map
description: User story mapping — duży zakres, epik lub PRD → mapa ścieżki użytkownika pocięta na release'y (walking skeleton, MVP, R2), historyjki przez user-stories. Użyj, gdy zakres jest duży i nieuporządkowany, przy planowaniu MVP, przed wyceną lub roadmapą.
---

# User story mapping

## Cel

Zamienić „dużą paczkę zmian” w **ścieżkę użytkownika**, na której widać całość, i pociąć ją na release'y, z których każdy dowozi działającą wartość od początku do końca. Mapa jest wejściem dla `user-stories`, `estimate`, `prioritize` i `roadmap`.

## Zanim zaczniesz

1. Przeczytaj profil, `prd.md`, `users.md`, `metrics.md` oraz materiał źródłowy wskazany przez użytkownika.
2. Jest kod → sprawdź, które kroki ścieżki już istnieją (oznacz je na mapie).
3. Ustal: **dla której persony i jakiego celu** robimy mapę. Jedna mapa = jedna główna persona i jeden cel (np. „nowy użytkownik chce mieć pierwszy budżet w 10 minut”).

## Zadanie

1. **Backbone** — 4-8 aktywności użytkownika od lewej do prawej, w kolejności, w jakiej je wykonuje (czasowniki: „Zakłada konto”, „Importuje wyciąg”…).
2. **Kroki** — pod każdą aktywnością 2-5 kroków.
3. **Historyjki** — pod każdym krokiem warianty rozwiązań, od najprostszego (góra) do najbogatszego (dół). Na tym etapie wystarczy krótki tytuł.
4. **Linie release'ów:**
   - **Walking skeleton** — najcieńszy przekrój przez *wszystkie* aktywności, który działa od początku do końca;
   - **MVP / Release 1** — to, co jest potrzebne, żeby osiągnąć cel i zmierzyć metrykę;
   - **Release 2+** — usprawnienia.
   Każdy release ma jedno zdanie celu (outcome) i metrykę, po której poznamy sukces.
5. **Publiczne strony** (`strona_publiczna: tak`) — dodaj kroki SEO zgodnie z `.claude/shared/seo-principles.md` (np. nowa podstrona = meta, sitemap, przekierowania).
6. **Luki i pytania** — kroki, których nikt nie opisał, sprzeczności z PRD, zależności od innych systemów.

## Format mapy

Tabela: kolumny = aktywności, wiersze = release'y. W komórkach tytuły historyjek; `✔︎` = już istnieje w kodzie.

```markdown
| | Aktywność 1 | Aktywność 2 | Aktywność 3 |
| --- | --- | --- | --- |
| **Kroki** | krok 1.1 · krok 1.2 | krok 2.1 | krok 3.1 · krok 3.2 |
| **Walking skeleton** | historyjka | historyjka | historyjka |
| **MVP** | historyjka · historyjka | historyjka | historyjka |
| **Release 2** | historyjka | | historyjka |
```

Pod tabelą lista release'ów z celem, metryką i liczbą historyjek.

## Dalej: historyjki

Zapytaj, który release rozpisać. Dla historyjek z tego release'u **uruchom skill `user-stories`** (narzędziem Skill), przekazując mu: personę, cel release'u, tytuły historyjek z mapy i informacje o tym, co istnieje w kodzie. Format historyjek zostaje taki, jak w `user-stories`.

Jeśli projekt ma backlog w Jirze (`backlog` w profilu) → zaproponuj `backlog-sync`, żeby dodać historyjki jako zgłoszenia pod epikiem.

## Zapis

`context/docs/story-map-<temat>.md` — jedna mapa na temat. Jeśli plik istnieje — aktualizujesz go w miejscu: pokaż listę zmian i zapisz po zgodzie (`.claude/shared/docs-conventions.md`). Inny temat lub inna persona = nowy plik z innym `<temat>`. Po dodaniu do Jiry zaproponuj dopisanie kluczy zgłoszeń przy historyjkach (zapis po zgodzie).

## Na koniec

Podlinkuj mapę, podaj liczbę historyjek per release i zaproponuj: `user-stories` (jeśli jeszcze nie), `estimate` (wycena release'u), `prioritize`, `roadmap`.
