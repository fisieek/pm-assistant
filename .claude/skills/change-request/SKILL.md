---
name: change-request
description: Ocena prośby klienta o zmianę zakresu — CR czy doprecyzowanie, wartość, wpływ na zakres, wstępny rozmiar do potwierdzenia z zespołem, opcje, rekomendacja, draft odpowiedzi. Użyj, gdy klient prosi o „jeszcze jedną rzecz” lub zmienia wymagania w trakcie fazy.
---

# Change request

## Cel

Każda zmiana zakresu przechodzi **tę samą, przejrzystą ścieżkę**: klasyfikacja → wartość → wpływ → opcje → decyzja człowieka → aktualizacja dokumentacji. Dzięki temu zakres nie rozrasta się po cichu, a klient widzi konsekwencje swoich próśb.

## Zanim zaczniesz

1. Przeczytaj profil, `prd.md` (szczególnie „Poza zakresem”), `story-map-*.md`, `roadmap.md`, `decisions.md`, `raid.md`, aktualny budżet i harmonogram (oferta / umowa w `context/delivery/`, jeśli są), istniejące `cr-*.md`.
2. Źródło prośby: wiadomość, mail, transkrypcja — zapisz, kto i kiedy poprosił.
3. Jest kod → sprawdź, czy coś z prośby już istnieje.

## Zadanie

1. **Parafraza i klasyfikacja** — 1-2 zdania, co klient chce osiągnąć (nie tylko jakie rozwiązanie proponuje). Potem typ:
   - **nowa funkcja** lub **zmiana istniejącej** → CR;
   - **doprecyzowanie** czegoś, co jest w zakresie → nie CR, tylko aktualizacja historyjki;
   - **błąd** (działa niezgodnie z ustaleniami) → nie CR, zgłoszenie błędu.
   Wskaż dowód: fragment PRD, decyzję, historyjkę. Gdy dokumentacja jest niejednoznaczna — powiedz to wprost, to decyzja PM-a.
2. **Wartość** — który cel lub metrykę wspiera (`metrics.md`), dla której persony, jak pilne i dlaczego.
3. **Wpływ:**
   - zakres — które historyjki dochodzą lub się zmieniają;
   - rozmiar — **wstępny**: S / M / L albo widełki osobodni (od–do), z wypisanymi założeniami i tym, co najbardziej zwiększa niepewność. Zawsze oznacz jako **„do potwierdzenia z Tech Leadem / zespołem”** — asystent nie wycenia za zespół. Jeśli zespół już podał wycenę tej zmiany, użyj jej;
   - budżet — jeśli znamy stawkę lub budżet z oferty, przelicz widełki na kwotę; jeśli nie — zostaw `TBD`;
   - pytania do zespołu — 2-3 pytania, które najbardziej zawężą szacunek (np. czy da się użyć istniejącego komponentu, jaka integracja jest potrzebna);
   - harmonogram — co się przesunie, jeśli termin jest stały;
   - ryzyka i zależności — także compliance i SEO (`.claude/shared/seo-principles.md`, jeśli dotyczy publicznych stron).
4. **Opcje:**
   - **A. Przyjąć teraz** — wstępny koszt i przesunięcie terminu;
   - **B. Zamiana** — przyjąć w zamian za coś o podobnym rozmiarze (wskaż konkretnie co);
   - **C. Następna faza** — dopisać do roadmapy (Next / Later);
   - **D. Odrzucić** — z uzasadnieniem i ewentualną alternatywą.
5. **Rekomendacja** — oznaczona jako rekomendacja asystenta; decyzję podejmuje PM z klientem.
6. **Draft wiadomości do klienta** — w języku klienta (PL / EN), krótko: co rozumiemy, wpływ, opcje, o jaką decyzję prosimy i do kiedy. **Nie wysyłaj** — to draft.

## Zapis `context/delivery/cr-NNN-<temat>.md`

Numeracja kolejna (sprawdź istniejące `cr-*.md`; pierwszy = `cr-001`).

```markdown
# CR-NNN: [tytuł]
**Status:** propozycja | zaakceptowany | odrzucony | odłożony · **Zgłosił:** · **Data:** · **Źródło:**

## Prośba (parafraza)
## Klasyfikacja i dowód
## Wartość
## Wpływ (zakres / rozmiar wstępny / budżet / ryzyka)
Rozmiar: … — do potwierdzenia z zespołem · Założenia: …
## Pytania do zespołu
## Opcje
## Rekomendacja
## Draft wiadomości do klienta
## Decyzja (uzupełnić po rozmowie)
```

## Po decyzji

Gdy użytkownik poda decyzję:
- zaktualizuj status i sekcję „Decyzja” w pliku CR (to plik tego skilla);
- **pokaż listę zmian** w dokumentach żywych i zapisz je dopiero po wyraźnym „tak” (`.claude/shared/docs-conventions.md`):
  - wpis do `decisions.md` (format `DEC-NN` z konwencji);
  - nowe ryzyka / zależności → `raid.md`;
- wskaż dokumenty do aktualizacji (PRD, story map, roadmapa, budżet) i zaproponuj odpowiednie skille (`project-update`, `roadmap`); potwierdzenie rozmiaru i budżetu — z zespołem.
