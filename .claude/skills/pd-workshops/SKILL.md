---
name: pd-workshops
description: Raport z warsztatów discovery wg szablonów z references (9 obszarów) na podstawie dostarczonych materiałów — bez własnych domysłów, braki jako TBD. Użyj po warsztacie albo do przygotowania jego scenariusza.
---

# Warsztat discovery (9 obszarów)

## Cel
Warsztaty Product Discovery wykonywane są na początku projektu, tuż przed jego startem lub przed startem kolejnej fazy (jeśli projekt już istnieje). Domyślnie zakładamy scenariusz, w którym są to pierwsze pozyskane od klienta informacje o projekcie stanowiące jego podstawę do dalszej realizacji, planowaniu i projektowaniu rozwiązań. 

## Zadanie
Skill polega na wypełnieniu szablonu raportu po warsztatach discovery i dostarczeniu go użytkownikowi do odpowiedniego projektu, do pliku `projects/{nazwa-projektu}/context/docs/podsumowanie-warsztatow.md`, bazując na `references/discovery-summary-report.md`. Jeśli plik już istnieje (np. po kolejnym warsztacie) — nie nadpisuj go: pokaż listę zmian per obszar i zaktualizuj dopiero po zgodzie (`.claude/shared/docs-conventions.md`). Lista obszarów do przejścia na samym warsztacie jest w `references/product-discovery-workshops-template.md` — użyj jej, gdy użytkownik dopiero przygotowuje warsztat, a nie ma jeszcze materiałów. 
Obszary, dla których nie ma danych w materiałach, oznacz jako `TBD` — nie uzupełniaj ich własnymi domysłami. 
## Struktura odpowiedzi
W podsumowaniu przekaż użytkownikowi potencjalne kolejne kroki, tj.: 
- Podlinkowanie utworzonego pliku w celu jego przejrzenia i akceptacji 
- Lista obszarów oznaczonych `TBD`, które trzeba dopytać u klienta 
- Propozycja aktualizacji profilu produktu w `context.md` (np. model, użytkownik główny, cel) — zapis dopiero po akceptacji; brak profilu → `kickoff`
- Utworzenie person użytkowników bazując na skillu `users`
- Weryfikacja wniosków o rynku i konkurencji skillami `market-research` i `competitors`, a monetyzacji — `business-model`
- Utworzenie PRD i zakresu funkcjonalności fazy projektu bazując na skillu `prd`
