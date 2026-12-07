-- 1. Przepisy wraz ze składnikami w jednostkach bazowych składnika.
SELECT
    r.id AS recipe_id,
    r.name AS recipe_name,
    r.servings,
    i.name AS ingredient_name,
    convert_quantity(
        ri.quantity,
        ri.unit_code,
        i.default_unit_code,
        i.id
    ) AS quantity_in_base_unit,
    base_unit.abbreviation AS base_unit,
    ri.is_optional,
    ri.notes
FROM recipes AS r
JOIN recipe_ingredients AS ri ON ri.recipe_id = r.id
JOIN ingredients AS i ON i.id = ri.ingredient_id
JOIN units AS base_unit ON base_unit.code = i.default_unit_code
WHERE r.name = 'Makaron pomidorowy'
ORDER BY r.name, i.name;

-- 2. Bieżące partie zapasów użytkownika, także partie już przeterminowane.
SELECT
    i.name AS ingredient_name,
    batch.remaining_quantity,
    unit.abbreviation AS base_unit,
    batch.purchase_date,
    batch.expiration_date,
    batch.storage_location,
    CASE
        WHEN batch.expiration_date < CURRENT_DATE THEN 'expired'
        WHEN batch.expiration_date <= CURRENT_DATE + 7 THEN 'expiring_soon'
        ELSE 'ok'
    END AS expiration_status
FROM pantry_items AS pantry_item
JOIN users AS u ON u.id = pantry_item.user_id
JOIN ingredients AS i ON i.id = pantry_item.ingredient_id
JOIN units AS unit ON unit.code = i.default_unit_code
JOIN pantry_batches AS batch ON batch.pantry_item_id = pantry_item.id
WHERE u.email = 'demo@smakplan.local'
  AND batch.remaining_quantity > 0
ORDER BY batch.expiration_date NULLS LAST, i.name, batch.purchase_date;

-- 3. Partie z terminem przydatności w ciągu najbliższych siedmiu dni.
SELECT
    i.name AS ingredient_name,
    batch.remaining_quantity,
    unit.abbreviation AS base_unit,
    batch.expiration_date,
    batch.storage_location
FROM pantry_items AS pantry_item
JOIN users AS u ON u.id = pantry_item.user_id
JOIN ingredients AS i ON i.id = pantry_item.ingredient_id
JOIN units AS unit ON unit.code = i.default_unit_code
JOIN pantry_batches AS batch ON batch.pantry_item_id = pantry_item.id
WHERE u.email = 'demo@smakplan.local'
  AND batch.remaining_quantity > 0
  AND batch.expiration_date BETWEEN CURRENT_DATE AND CURRENT_DATE + 7
ORDER BY batch.expiration_date, i.name;

-- 4. Łączne zapotrzebowanie na składniki dla planu.
SELECT
    i.name AS ingredient_name,
    SUM(pmi.required_quantity) AS required_quantity,
    unit.abbreviation AS base_unit
FROM meal_plans AS plan
JOIN planned_meals AS meal ON meal.meal_plan_id = plan.id
JOIN planned_meal_ingredients AS pmi ON pmi.planned_meal_id = meal.id
JOIN ingredients AS i ON i.id = pmi.ingredient_id
JOIN units AS unit ON unit.code = i.default_unit_code
WHERE plan.name = 'Plan na trzy dni'
  AND plan.user_id = (
      SELECT id FROM users WHERE email = 'demo@smakplan.local'
  )
GROUP BY i.id, i.name, unit.abbreviation
ORDER BY i.name;

-- 5. Brakujące ilości po odjęciu nieprzeterminowanych zapasów.
WITH demand AS (
    SELECT pmi.ingredient_id, SUM(pmi.required_quantity) AS required_quantity
    FROM meal_plans AS plan
    JOIN planned_meals AS meal ON meal.meal_plan_id = plan.id
    JOIN planned_meal_ingredients AS pmi ON pmi.planned_meal_id = meal.id
    WHERE plan.name = 'Plan na trzy dni'
      AND plan.user_id = (
          SELECT id FROM users WHERE email = 'demo@smakplan.local'
      )
    GROUP BY pmi.ingredient_id
),
stock AS (
    SELECT pantry_item.ingredient_id,
           SUM(batch.remaining_quantity) AS available_quantity
    FROM pantry_items AS pantry_item
    JOIN users AS u ON u.id = pantry_item.user_id
    JOIN pantry_batches AS batch ON batch.pantry_item_id = pantry_item.id
    WHERE u.email = 'demo@smakplan.local'
      AND batch.remaining_quantity > 0
      AND (batch.expiration_date IS NULL OR batch.expiration_date >= CURRENT_DATE)
    GROUP BY pantry_item.ingredient_id
)
SELECT
    ingredient.name AS ingredient_name,
    demand.required_quantity,
    COALESCE(stock.available_quantity, 0) AS available_quantity,
    GREATEST(demand.required_quantity - COALESCE(stock.available_quantity, 0), 0)
        AS quantity_to_buy,
    unit.abbreviation AS base_unit
FROM demand
JOIN ingredients AS ingredient ON ingredient.id = demand.ingredient_id
JOIN units AS unit ON unit.code = ingredient.default_unit_code
LEFT JOIN stock ON stock.ingredient_id = demand.ingredient_id
ORDER BY ingredient.name;

-- 6. Sklepy oferujące produkt wraz z ostatnim znanym stanem dostępności.
SELECT
    store.name AS store_name,
    location.name AS location_name,
    product.name AS product_name,
    offer.price,
    offer.currency,
    availability.is_available,
    availability.available_quantity,
    availability.checked_at
FROM ingredients AS ingredient
JOIN store_products AS product ON product.ingredient_id = ingredient.id
JOIN store_product_offers AS offer ON offer.store_product_id = product.id
JOIN store_locations AS location ON location.id = offer.store_location_id
JOIN stores AS store ON store.id = location.store_id
LEFT JOIN LATERAL (
    SELECT snapshot.is_available, snapshot.available_quantity, snapshot.checked_at
    FROM product_availability AS snapshot
    WHERE snapshot.store_product_offer_id = offer.id
    ORDER BY snapshot.checked_at DESC
    LIMIT 1
) AS availability ON TRUE
WHERE ingredient.name = 'Pomidory krojone'
  AND offer.valid_from <= CURRENT_TIMESTAMP
  AND (offer.valid_to IS NULL OR offer.valid_to > CURRENT_TIMESTAMP)
  AND location.is_active
ORDER BY store.name, offer.price;

-- 7. Porównanie aktualnych cen za jednostkę bazową składnika.
SELECT
    store.name AS store_name,
    location.name AS location_name,
    product.name AS product_name,
    offer.price AS package_price,
    offer.currency,
    convert_quantity(
        product.package_quantity,
        product.package_unit_code,
        ingredient.default_unit_code,
        ingredient.id
    ) AS package_quantity_in_base_unit,
    offer.price / convert_quantity(
        product.package_quantity,
        product.package_unit_code,
        ingredient.default_unit_code,
        ingredient.id
    ) AS price_per_base_unit,
    base_unit.abbreviation AS base_unit
FROM ingredients AS ingredient
JOIN units AS base_unit ON base_unit.code = ingredient.default_unit_code
JOIN store_products AS product ON product.ingredient_id = ingredient.id
JOIN store_product_offers AS offer ON offer.store_product_id = product.id
JOIN store_locations AS location ON location.id = offer.store_location_id
JOIN stores AS store ON store.id = location.store_id
WHERE ingredient.name = 'Pomidory krojone'
  AND offer.valid_from <= CURRENT_TIMESTAMP
  AND (offer.valid_to IS NULL OR offer.valid_to > CURRENT_TIMESTAMP)
ORDER BY offer.currency, price_per_base_unit;

-- 8. Historia ruchów zapasu danego składnika użytkownika.
SELECT
    pt.created_at,
    pt.transaction_type,
    pt.quantity_delta,
    unit.abbreviation AS base_unit,
    batch.purchase_date,
    batch.expiration_date,
    pt.related_planned_meal_id,
    pt.shopping_trip_item_id
FROM pantry_transactions AS pt
JOIN pantry_batches AS batch ON batch.id = pt.pantry_batch_id
JOIN pantry_items AS pantry_item ON pantry_item.id = batch.pantry_item_id
JOIN users AS u ON u.id = pantry_item.user_id
JOIN ingredients AS ingredient ON ingredient.id = pantry_item.ingredient_id
JOIN units AS unit ON unit.code = ingredient.default_unit_code
WHERE u.email = 'demo@smakplan.local'
  AND ingredient.name = 'Cebula'
ORDER BY pt.created_at DESC, pt.id DESC;

-- 9. Atomowe zużycie składników według FEFO i zmiana statusu posiłku.
-- Błąd braku zapasów przerywa instrukcję i cofa wszystkie jej ruchy.
BEGIN;
SELECT consume_planned_meal(meal.id)
FROM planned_meals AS meal
JOIN meal_plans AS plan ON plan.id = meal.meal_plan_id
JOIN users AS u ON u.id = plan.user_id
WHERE u.email = 'demo@smakplan.local'
  AND meal.planned_date = CURRENT_DATE + 1
  AND meal.status = 'planned';
COMMIT;

-- 10. Statystyki zmarnowanej żywności według miesiąca i powodu.
SELECT
    DATE_TRUNC('month', waste.created_at)::DATE AS month,
    waste.reason,
    ingredient.name AS ingredient_name,
    SUM(ABS(pt.quantity_delta)) AS wasted_quantity,
    unit.abbreviation AS base_unit,
    SUM(waste.estimated_value) AS estimated_value,
    COUNT(*) AS waste_events
FROM food_waste_logs AS waste
JOIN pantry_transactions AS pt
    ON pt.id = waste.pantry_transaction_id
JOIN pantry_batches AS batch ON batch.id = pt.pantry_batch_id
JOIN pantry_items AS pantry_item ON pantry_item.id = batch.pantry_item_id
JOIN users AS u ON u.id = pantry_item.user_id
JOIN ingredients AS ingredient ON ingredient.id = pantry_item.ingredient_id
JOIN units AS unit ON unit.code = ingredient.default_unit_code
WHERE u.email = 'demo@smakplan.local'
GROUP BY month, waste.reason, ingredient.name, unit.abbreviation
ORDER BY month DESC, waste.reason, ingredient.name;

-- 11. Rejestracja zakupu opakowania, utworzenie partii i dodatniego ruchu.
-- Odkomentuj i podaj właściwe wartości; funkcja atomowo aktualizuje zapasy.
-- SELECT record_shopping_trip_purchase(
--     (SELECT id
--      FROM shopping_trip_items
--      WHERE shopping_trip_id = (
--          SELECT id
--          FROM shopping_trips
--          WHERE status = 'planned'
--          ORDER BY id
--          LIMIT 1
--      )
--        AND NOT is_purchased
--      ORDER BY id
--      LIMIT 1),
--     1,
--     4.99,
--     'PLN',
--     CURRENT_DATE + 30
-- );
