# Model bazy danych

## Ocena wstępnej koncepcji

- `UserPreferences` jest relacją 1:1, więc kluczem głównym jest od razu `user_id`; dodatkowy identyfikator nie wnosi wartości. Ograniczenia żywieniowe są rozdzielone na katalog i przypisania użytkownika.
- `recipes.category` pozostało tekstem, aby zachować istniejący kontrakt `RecipeRepository`; jest to etykieta prezentacyjna, a nie klucz do danych domenowych. Nowe przepisy bez właściciela są publiczne, zgodnie z obecną aplikacją bez logowania; repozytorium listuje tylko publiczne rekordy.
- `RecipeNutrition` pominięto jako źródło prawdy: wartości można obliczać ze składników, ale wynik zależy od konwersji jednostek, wydajności po obróbce i kompletności danych odżywczych. Składniki zachowują dane na 100 g; wyliczone podsumowania można dodać później jako cache z określoną strategią odświeżania.
- Oprócz tagów przepisy mają `recipe_dietary_attributes`. Jawne oznaczenie przydatności i weryfikacji jest potrzebne, aby filtrować diety i alergeny; brak wpisu oznacza „nieznane”, a nie „bezpieczne”. Zamienniki są przypisane do konkretnego składnika konkretnego przepisu, bo globalny zamiennik nie zawsze pasuje do dania.
- Partie spiżarni nie przechowują równolegle ilości początkowej i pozostałej. Niezmienny `pantry_transactions` jest dziennikiem zmian, a `pantry_batches.remaining_quantity` jest blokowanym i aktualizowanym saldem. Zakup tworzy partię i dodatni ruch; zużycie, strata i korekta zapisują odpowiednio ujemny lub dodatni ruch. Początkowe zapasy z przykładu są dodatnimi korektami, bo nie pochodzą z zarejestrowanej wizyty.
- Ilość potrzebna do posiłku, stan partii i pozycja listy zakupów są w jednostce bazowej składnika. `recipe_ingredients` przechowuje oryginalną ilość i jednostkę; funkcja `convert_quantity` przelicza ją podczas planowania. Wymagania posiłku są migawką, więc późniejsza edycja przepisu nie zmienia już wygenerowanego planu.
- `shopping_list_items.quantity_to_buy` jest kolumną wyliczaną z zapotrzebowania i migawki spiżarni. Przydział sklepu zapisuje wybrany produkt, liczbę opakowań i cenę z chwili planowania. Pozycja wizyty zapisuje rozmiar opakowania i faktycznie kupioną liczbę opakowań, oddzielnie od ilości wymaganej przez przepis.
- Lista zakupów może być samodzielna albo powiązana z planem; nie wymuszono relacji 1:1. Pozwala to tworzyć listy ręczne i kilka list dla planu. Wiele wizyt może realizować jedną listę.
- Sieć sklepu i placówka są osobnymi tabelami. Oferta jest historycznym rekordem ceny dla produktu w konkretnej placówce; dostępność to osobne, datowane obserwacje. Porównując ceny, nie należy porównywać różnych walut bez przeliczenia.
- FEFO jest realizowane przez `consume_planned_meal`: blokuje posiłek i partie, zużywa najpierw nieprzeterminowane partie o najbliższym terminie, rejestruje każdy ruch i oznacza posiłek jako przygotowany. Brak zapasu powoduje błąd i wycofanie całego wywołania.
- `record_shopping_trip_purchase` blokuje pozycję wizyty, zapisuje faktyczną liczbę opakowań i cenę, tworzy partię oraz dodatni ruch w jednostce bazowej. Błąd konwersji lub walidacji cofa całą instrukcję.

## Tabele i relacje

- **Konta i preferencje:** `users`, `user_preferences`, `dietary_restrictions`, `user_dietary_restrictions`.
- **Katalog przepisów:** `recipes`, `recipe_steps`, `ingredients`, `ingredient_categories`, `units`, `unit_conversions`, `recipe_ingredients`, `recipe_tags`, `recipe_tag_assignments`, `recipe_dietary_attributes`, `recipe_ingredient_substitutions`.
- **Sklepy:** `stores`, `store_locations`, `store_opening_hours`, `store_products`, `store_product_offers`, `product_availability`.
- **Spiżarnia i marnowanie:** `pantry_items`, `pantry_batches`, `pantry_transactions`, `food_waste_logs`.
- **Plan i zakupy:** `meal_types`, `meal_plans`, `planned_meals`, `planned_meal_ingredients`, `shopping_lists`, `shopping_list_items`, `shopping_list_item_allocations`, `shopping_trips`, `shopping_trip_items`.

Tabele słownikowe przechowują nazwy jednostek, kategorii, typów posiłków i ograniczeń. Statusy oraz typy ruchów są ograniczone przez `CHECK`, dzięki czemu nie wymagają osobnych tabel ani typów ENUM. Klucze złożone pilnują m.in., by składnik partii odpowiadał składnikowi spiżarni/produktu, a produkt wizyty odpowiadał produktowi oferty i placówce.

## Uruchamianie i przykładowe dane

Na pustym wolumenie PostgreSQL Compose kolejno uruchamia schemat i przykładowe rekordy:

1. `01-schema.sql` — tabele, ograniczenia, indeksy, funkcje i triggery.
2. `02-seed.sql` — konto demonstracyjne, trzy przepisy, dwa sklepy, partie o różnych terminach, plan, lista zakupów i przykładowy wpis o zmarnowanej żywności.

`03-example-queries.sql` zawiera zapytania do ręcznego uruchomienia. Zapytanie 9 modyfikuje dane: konsumuje zapasy dla pierwszego planowanego posiłku. Przykład 11 rejestracji zakupu jest zakomentowany, aby nie zmieniał danych bez świadomego uruchomienia. Konto demonstracyjne ma nieużywalny tekst zastępczy w `password_hash`; uwierzytelnianie nie jest częścią obecnej aplikacji.

Skrypty inicjalizacyjne PostgreSQL wykonują się tylko przy tworzeniu pustego katalogu danych. Nie uruchamiaj `01-schema.sql` ponownie na istniejącej bazie. Migracja ze starej, uproszczonej tabeli `recipes` nie jest jeszcze dostarczona; zachowaj wolumen i przygotuj migrację przed aktualizacją bazy z danymi.

## Granice odpowiedzialności i dalsze kroki

- Generator planu (dobór przepisów pod budżet, dietę, wspólne składniki i ograniczenie resztek) pozostaje logiką aplikacji/optymalizatora. Schemat zachowuje wejściowe preferencje, ofertę przepisów, stany, daty i migawki wyniku, ale sam SQL nie gwarantuje optymalnego rozwiązania.
- Aplikacja musi konwertować ilości receptury do jednostki bazowej składnika przy zapisie migawki oraz wielkość opakowania do tej samej jednostki przy zakupie. `unit_conversions` obsługuje konwersje bezpośrednie i odwrotne; przeliczenia między wymiarami (np. ml na g) wymagają współczynnika przypisanego do składnika. Nie ma automatycznego łańcuchowego wyszukiwania konwersji.
- Rejestrowanie wizyty powinno być jedną transakcją: oznaczyć pozycję wizyty jako zakupioną, utworzyć/odszukać `pantry_items`, utworzyć partię i dodać ruch `purchase` z `shopping_trip_item_id`. Trigger waliduje zgodność użytkownika, składnika i zakupionej pozycji. Trigger salda zabrania zejścia poniżej zera. Straty zapisuje się ruchem `waste`, a następnie szczegółem w `food_waste_logs`.
- Kolumny właściciela i złożone klucze obce utrudniają błędne powiązania między użytkownikami, ale nie zastępują autoryzacji odczytu. Aplikacja musi ograniczać każde zapytanie do uwierzytelnionego użytkownika. RLS nie włączono, ponieważ repozytorium nie ma jeszcze uwierzytelniania ani dedykowanej, nieuprzywilejowanej roli bazy.
- Dane odżywcze są orientacyjne i nie wystarczą do obliczenia makroskładników składników odmierzanych objętościowo lub sztukami bez danych o gęstości/masie. W takim przypadku aplikacja powinna odmówić wyliczenia lub użyć wiarygodnego źródła danych zamiast udawać dokładność.
- Daty początku/końca planu oraz daty posiłków są sprawdzane przez logikę aplikacji, bo `CHECK` PostgreSQL nie może bezpiecznie walidować innych wierszy. Transakcje zapasu są niezmienne; korekty zapisuje się jako nowe ruchy, nie przez edycję historii.
