---
name: user-stories
description: Z dostarczonych materiałów (opisu wymagań, transkrypcji rozmowy, notatek, researchu) przygotuj User Story wymagań. Weź pod uwagę kontekst projektu mając na uwadze dokumentację projektu. W razie wątpliwości posiłkuj się kodem aplikacji.
---
# User stories

## Cel
User Story stanowi podstawową metodę utrzymywania wymagań funkcjonalnych zebranych od klienta. Zbiór User Stories stanowi backlog produktu (wraz z taskami technicznymi i bugami zgłaszanymi przez QA). Narzędzie do backlogu wskazuje pole `backlog` w profilu projektu (`context.md`), domyślnie Jira. 
### Zadanie
Ze zgromadzonych materiałów przygotuj User Story, które będzie mogło być dodane do backlogu, jako kolejne wymaganie. Jeśli uważasz, że warto - podziel wymaganie na kilka osobnych historyjek. Każda historyjka powinna być możliwa do zrealizowania w jednym sprincie i do przetestowania niezależnie od pozostałych. Weź pod uwagę wszelkie dostępne źródła, w tym przede wszystkim profil i zakres projektu w celu precyzyjnego rozpisania wymagań. Jeśli istnieje kod, sprawdź, czy część wymagania nie jest już zaimplementowana — wtedy zaznacz to w historyjce. 

Dodatkowo:
- **Publiczne strony** (`strona_publiczna: tak` w profilu) — jeśli historyjka dotyczy publicznej, indeksowanej strony, dodaj kryteria SEO z `.claude/shared/seo-principles.md` (wybierz te, które pasują).
- **Compliance** — jeśli istnieje `compliance.md`, a historyjka dotyka danych osobowych, płatności lub dostępności, dodaj odpowiednie wymagania niefunkcjonalne jako kryteria akceptacji.
- **Analityka** — jeśli istnieje `tracking-plan.md`, wskaż eventy, które historyjka powinna wysyłać.

Wynik podaj w rozmowie. Zapisz do pliku tylko na prośbę użytkownika. Jeśli projekt ma backlog w Jirze — zaproponuj dodanie historyjek przez `backlog-sync`. 
### Struktura

**Tytuł:** [krótka nazwa historyjki, bezpośrednio wskazująca na jej zakres i miejsce w aplikacji]

**Story:** Jako [rola użytkownika] chcę [akcja], żeby [korzyść].

**Kryteria akceptacji:** [zbiór krótkich, precyzyjnych punktów, które wprost wskazują na sukces wykonania zadania i poprawnego wdrożenia wymagania]

**Uwagi:** [opcjonalnie: zależności od innych historyjek, otwarte pytania do klienta, co już istnieje w kodzie]

**Źródło i priorytet:** [opcjonalnie: skąd pochodzi wymaganie (spotkanie, story map, audyt SEO, analityka, CR) i priorytet z `prioritize`, jeśli jest]
