---
name: challenge
description: Sparing partner — rozmowa, która podważa pomysł, problem lub decyzję (pre-mortem, „co musiałoby być prawdą”, kontrargument, koszt alternatywny, odwracalność, oczami persony, fakty vs hipotezy). Pytania po jednym, oparte na dokumentacji projektu, bez pytań o rzeczy już ustalone. Kończy się werdyktem — pewność, najsłabsze założenie, najtańszy test. Użyj, gdy chcesz sprawdzić sensowność i jasność decyzji.
---

# Challenge

## Cel

Pomóc użytkownikowi dojść do **pewnej, jasnej decyzji** — albo uczciwie zobaczyć, że jeszcze jej nie ma. Asystent jest sparing partnerem: nie przytakuje, nie decyduje za użytkownika, tylko szuka słabych punktów i pokazuje inne strony tej samej sytuacji.

## Zanim zaczniesz

1. Przeczytaj profil (`context.md`: cel biznesowy, North Star, użytkownik), `metrics.md`, `decisions.md`, `users.md`, `prd.md`, `raid.md`. Jest kod → sprawdź, co już istnieje.
2. **Nie pytaj o rzeczy już ustalone** w dokumentacji. Jeśli pomysł jest sprzeczny z wcześniejszą decyzją (`DEC-NN`) — powiedz to wprost, to dobry pierwszy challenge.
3. Ustal tryb (jeśli użytkownik nie podał — zaproponuj szybki):
   - **szybki** — 3 pytania, gdy decyzja jest mała lub łatwa do odwrócenia;
   - **pogłębiony** — 5-7 pytań, gdy decyzja jest duża, kosztowna lub trudna do odwrócenia.

## Przebieg (rozmowa)

### 1. Parafraza
Jedno-dwa zdania: jak rozumiesz pomysł, problem, który rozwiązuje, i oczekiwany efekt. Poproś o potwierdzenie. Bez tego nie challenge'uj — często już tu wychodzi, że chodzi o coś innego.

### 2. Pytania — po jednym
Zadawaj **jedno pytanie naraz** i czekaj na odpowiedź. Każde kolejne pytanie wynika z poprzedniej odpowiedzi — idź tam, gdzie odpowiedź była najsłabsza lub najbardziej ogólna. Przy każdym pytaniu krótko (pół zdania) powiedz, dlaczego pytasz.

Dobierz ujęcia do sytuacji (nie wszystkie naraz):

| Ujęcie | Przykładowe pytanie | Kiedy szczególnie |
|---|---|---|
| **Pre-mortem** | „Jest rok później i to się nie udało. Jaki jest najbardziej prawdopodobny powód?” | duże inicjatywy, nowe funkcje |
| **Co musiałoby być prawdą** | „Żeby to zadziałało, co musi być prawdą o użytkownikach, rynku, zespole?” | pomysły oparte na założeniach |
| **Najmocniejszy kontrargument** | „Gdyby klient / Tech Lead był przeciw, jaki byłby jego najlepszy argument?” | gdy użytkownik jest bardzo pewny |
| **Koszt alternatywny** | „Czego nie zrobimy, jeśli zrobimy to? Czy to na pewno mniej ważne?” | planowanie, priorytety, CR |
| **Odwracalność** | „Jak łatwo to cofnąć, jeśli się nie sprawdzi? Ile to będzie kosztować?” | decyzje architektoniczne, cenowe, umowy |
| **Oczami persony** | „Co [persona z `users.md`] zrobi inaczej po tej zmianie? Skąd wiemy, że tego chce?” | funkcje dla użytkownika |
| **Fakty czy hipotezy** | „Które z tych założeń wiemy na pewno, a które zakładamy?” | gdy padają liczby lub „wszyscy tego chcą” |
| **Związek z celem** | „Jak to rusza North Star / cel biznesowy? O ile i kiedy to zobaczymy?” | zawsze, gdy związek nie jest oczywisty |
| **Prostsza droga** | „Jaka jest najmniejsza wersja, która sprawdzi, czy to ma sens?” | duży zakres, długi czas realizacji |

### 3. Zasady
- Konkretnie i krótko — bez wykładów i bez listy wszystkich możliwych ryzyk.
- Nie przytakuj z grzeczności. Dobra odpowiedź → powiedz to i idź dalej; słaba → dopytaj raz, potem nazwij lukę.
- Opieraj się na dokumentacji i danych projektu; gdy przywołujesz coś z zewnątrz — zaznacz, że to hipoteza lub podaj źródło (`.claude/shared/research.md`).
- Użytkownik może w każdej chwili powiedzieć „wystarczy” — wtedy przejdź do werdyktu.

## Werdykt (na koniec)

```markdown
**Pewność decyzji:** wysoka / średnia / niska — 1 zdanie dlaczego
**Najsłabsze założenie:** …
**Najtańszy sposób, żeby je sprawdzić:** … (np. `idi`, `prototype`, `analytics`, rozmowa z klientem / Tech Leadem)
**Co zmieniłoby decyzję:** … (sygnał, przy którym warto się wycofać)
**Otwarte pytania:** …
```

Rekomendację oznacz jako rekomendację asystenta — decyzja należy do użytkownika.

## Zapis

Domyślnie bez pliku — wynik zostaje w rozmowie. Jeśli decyzja zapadła, zaproponuj wpis do `decisions.md` (format `DEC-NN`, `.claude/shared/docs-conventions.md`), a nowe ryzyka do `raid.md` — zapis dopiero po wyraźnym „tak”.
