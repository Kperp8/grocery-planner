# GroceryPlanner

Aplikacja internetowa służąca ograniczaniu marnowania produktów spożywczych poprzez inteligentne rozplanowywanie zakupów.

## Funkcje

| Obszar | Co robi |
| --- | --- |
| Planowanie przepisów | Generowanie listy przepisów na podaną liczbę dni tak, żeby ich składniki pokrywały się w jak największym stopniu, w celu minimalizacji odpadów |
| Planowanie zakupów | Planowanie wizyt w sklepie dla wygenerowanego planu posiłków wraz z uwzględnieniem dostępności w sklepie, dat ważności oraz obecnego stanu |
| Przechowywanie/edytowanie przepisów | Możliwość dodawania i edytowania przepisów |

## Tech stack

***---WORK IN PROGRESS---***

## Szybki start

Lista przepisów pod `/recipes` korzysta z PostgreSQL. Przed uruchomieniem ustaw
`POSTGRES_PASSWORD` w lokalnym pliku `.env` i skonfiguruj w `config.php` stałe
`DB_USERNAME`, `DB_PASSWORD`, `DB_HOST`, `DB_PORT` i `DB_NAME` zgodnie z
ustawieniami usługi `db` w Compose. Compose przekazuje `POSTGRES_PASSWORD` do
PHP jako `DB_PASSWORD`, które ma pierwszeństwo przed stałą w `config.php`;
z kontenera PHP host bazy to `db`, a port to `5432`. W istniejącym wolumenie
PostgreSQL hasło musi odpowiadać hasłu ustawionemu podczas jego inicjalizacji.

```bash
git clone https://github.com/Kperp8/grocery-planner.git
cd GroceryPlanner
docker compose up --build -d
docker compose exec php composer dump-autoload
```

Aplikacja: http://localhost:8080

Skrypty `database/01-schema.sql` i `database/02-seed.sql` są wykonywane
automatycznie tylko podczas pierwszej inicjalizacji pustego wolumenu PostgreSQL.
Przykładowe zapytania z `database/03-example-queries.sql` można uruchomić tak:

```bash
docker compose exec -T db psql -U docker -d db -v ON_ERROR_STOP=1 -f /database/03-example-queries.sql
```

Wolumen zawierający istniejący schemat nie zostanie automatycznie zaktualizowany;
zastosuj migrację do zachowanych danych, zamiast usuwać wolumen. Analiza modelu
i założenia schematu znajdują się w [database/README.md](database/README.md).

Formularz dodawania przepisu pozostaje statyczny i nie zapisuje danych.

## Modele i repozytoria

Każda tabela schematu ma model w `src/models` i repozytorium w
`src/repositories`. Repozytoria przyjmują połączenie PDO i udostępniają
`findAll`, `find`, `save`, `update` i `delete`. `save` dodaje rekord, a `update`
aktualizuje istniejący; obie metody odświeżają model o wartości zwrócone przez
bazę. Klucz złożony przekazuje się do `find` i `delete` jako tablicę nazw
kolumn, np. `['recipe_id' => 1, 'tag_id' => 2]`. Dla tabel zawierających
wyłącznie klucz złożony zmiana przypisania wymaga usunięcia i dodania rekordu.

Wartości PostgreSQL `NUMERIC` są w modelach tekstem, aby nie tracić precyzji;
daty i czasy również są tekstem w formacie zwracanym przez PostgreSQL.
Identyfikatory generowane przez bazę i znaczniki czasu są uzupełniane po
zapisie. Kolumna `quantity_to_buy` jest wyliczana przez bazę. Salda partii
nie można zapisać bezpośrednio: nowa partia ma zerowy stan, a zmiany salda
rejestruje się w `pantry_transactions`. Ruchów nie można edytować ani usuwać.
Do zużycia zapasu dla posiłku służy `PlannedMealRepository::consume()`.

Repozytorium przepisów nadal udostępnia publicznie tylko publiczne przepisy.
Pozostałe repozytoria są niskopoziomowymi DAO i **nie implementują
uwierzytelniania ani autoryzacji**; przed użyciem w funkcjach użytkownika
trzeba ograniczyć odczyt i zapis do uprawnionego właściciela.

## Struktura projektu

***---WORK IN PROGRESS---***