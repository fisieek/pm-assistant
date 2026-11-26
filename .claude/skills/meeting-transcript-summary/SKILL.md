---
name: meeting-transcript-summary
description: Przeanalizuj transkrypcję rozmowy i zamień ją w jasną notatkę, możliwą do udostępnienia dla interesariuszy od strony klienta oraz dla zespołu.
---

# Podsumowanie transkrypcji spotkania 

## Cel
Podsumowanie transkrypcji spotkania z uwzględnieniem kluczowych informacji z punktu widzenia projektu. Podsumowanie z udziałem tego skilla jest zrobione z oparciem o PRD i inną dokumentację projektową, by jak najlepiej zobrazować tematy i decyzje, które padły na spotkaniu. 
## Zadanie
Bazując na wskazanej transkrypcji oraz na dokumentacji projektowej przeanalizuj, a następnie podsumuj spotkanie. Zrób to mając w świadomości wszystkie kluczowe informacje na temat klienta, projektu, czy branży. Przeanalizuj materiały w projekcie, a jeśli jest potrzeba również odpowiednie miejsce w kodzie, by jak najlepiej przedstawić to, co faktycznie zostało powiedziane i ustalone na spotkaniu i by każda decyzja była podparta rzeczywistym sensem wynikającym z zakresu projektu. Wylistuj action pointy, które należy wykonać, z zaznaczeniem osoby odpowiedzialnej. Jeśli na spotkaniu padła decyzja sprzeczna z PRD lub roadmapą — zaznacz to osobno, jako punkt do aktualizacji dokumentacji. 

Po notatce:
- **Decyzje** — zaproponuj dopisanie ich do `context/docs/decisions.md` w formacie z `.claude/shared/docs-conventions.md` (ID `DEC-NN`, źródło = ta notatka). Zapis po zgodzie.
- **Ryzyka, problemy, zależności, założenia** — zaproponuj dopisanie do `context/docs/raid.md` (format w skillu `status-report`). Zapis po zgodzie.
- **Nowe wymaganie lub zmiana zakresu** — zaproponuj ocenę skillem `change-request`.
- Jeśli dokumentacja jest w Confluence / Notion — zaproponuj publikację notatki przez `docs-sync` (bez transkrypcji). 
## Struktura 
Pisz krótkimi zdaniami i bez zbędnych opisów, ale tak, by wszystkie kluczowe informacje zostały zawarte. Plik z podsumowaniem dodaj do folderu `context/meetings/`, obok pliku z transkrypcją. Nazwa pliku: `YYYY-MM-DD-rodzaj-spotkania.md` (np. `2026-03-12-sprint-review.md`), gdzie rodzaj spotkania to retro, sprint review, deep dive, workshop itd. Ten sam format dat co w pozostałych plikach projektu, dzięki temu notatki sortują się chronologicznie. 
Transkrypcja powinna mieć przyrostek `-transkrypcja` (np. `2026-03-12-sprint-review-transkrypcja.md`). Jeśli go nie ma, a plik o docelowej nazwie notatki już istnieje, nie nadpisuj go: zmień nazwę transkrypcji na wersję z przyrostkiem albo zapytaj użytkownika. Nigdy nie nadpisuj transkrypcji. 
