BEGIN;

INSERT INTO units (code, name, abbreviation, dimension) VALUES
    ('g', 'gram', 'g', 'mass'),
    ('kg', 'kilogram', 'kg', 'mass'),
    ('ml', 'millilitr', 'ml', 'volume'),
    ('l', 'litr', 'l', 'volume'),
    ('pcs', 'sztuka', 'szt.', 'count'),
    ('tbsp', 'łyżka stołowa', 'łyż.', 'volume'),
    ('tsp', 'łyżeczka', 'łyżecz.', 'volume')
ON CONFLICT (code) DO NOTHING;

INSERT INTO unit_conversions (from_unit_code, to_unit_code, conversion_factor) VALUES
    ('kg', 'g', 1000),
    ('l', 'ml', 1000),
    ('tbsp', 'ml', 15),
    ('tsp', 'ml', 5)
ON CONFLICT DO NOTHING;

INSERT INTO ingredient_categories (code, name) VALUES
    ('grains', 'Produkty zbożowe'),
    ('dairy', 'Nabiał'),
    ('fruit', 'Owoce'),
    ('vegetables', 'Warzywa'),
    ('spices', 'Przyprawy'),
    ('pasta', 'Makarony'),
    ('legumes', 'Rośliny strączkowe'),
    ('oils', 'Oleje')
ON CONFLICT (code) DO NOTHING;

INSERT INTO dietary_restrictions (code, name, restriction_kind, description) VALUES
    ('vegetarian', 'Wegetariańska', 'diet', 'Bez mięsa i ryb'),
    ('lactose', 'Laktoza', 'allergy', 'Unikanie produktów zawierających laktozę'),
    ('gluten', 'Gluten', 'allergy', 'Unikanie glutenu')
ON CONFLICT (code) DO NOTHING;

INSERT INTO meal_types (code, name) VALUES
    ('breakfast', 'Śniadanie'),
    ('lunch', 'Obiad'),
    ('dinner', 'Kolacja')
ON CONFLICT (code) DO NOTHING;

INSERT INTO ingredients (
    category_code,
    default_unit_code,
    name,
    calories_per_100g,
    protein_per_100g,
    carbohydrates_per_100g,
    fat_per_100g,
    fiber_per_100g
) VALUES
    ('grains', 'g', 'Płatki owsiane', 389, 16.9, 66.3, 6.9, 10.6),
    ('dairy', 'ml', 'Mleko', 61, 3.2, 4.8, 3.3, 0),
    ('dairy', 'ml', 'Mleko bez laktozy', 61, 3.2, 4.8, 3.3, 0),
    ('fruit', 'g', 'Jabłko', 52, 0.3, 13.8, 0.2, 2.4),
    ('spices', 'g', 'Cynamon', 247, 4, 80.6, 1.2, 53.1),
    ('pasta', 'g', 'Makaron', 371, 13, 74.7, 1.5, 3.2),
    ('vegetables', 'g', 'Pomidory krojone', 24, 1.2, 3.5, 0.2, 1.5),
    ('vegetables', 'g', 'Cebula', 40, 1.1, 9.3, 0.1, 1.7),
    ('legumes', 'g', 'Soczewica czerwona', 358, 23.9, 63.1, 1.1, 10.8),
    ('vegetables', 'g', 'Marchew', 41, 0.9, 9.6, 0.2, 2.8),
    ('oils', 'ml', 'Oliwa z oliwek', 884, 0, 0, 100, 0)
ON CONFLICT (name) DO NOTHING;

INSERT INTO unit_conversions (
    from_unit_code, to_unit_code, conversion_factor, ingredient_id
)
SELECT 'ml', 'g', conversion.factor, ingredient.id
FROM (VALUES
    ('Mleko', 1.03000000),
    ('Mleko bez laktozy', 1.03000000),
    ('Oliwa z oliwek', 0.91000000)
) AS conversion(ingredient_name, factor)
JOIN ingredients AS ingredient ON ingredient.name = conversion.ingredient_name
ON CONFLICT DO NOTHING;

INSERT INTO users (first_name, last_name, email, password_hash) VALUES
    ('Anna', 'Kowalska', 'demo@smakplan.local', 'DEMO_ONLY_NO_LOGIN_HASH')
ON CONFLICT (email) DO NOTHING;

INSERT INTO user_preferences (user_id, max_budget, household_size, avoid_food_waste)
SELECT id, 180.00, 2, TRUE
FROM users
WHERE email = 'demo@smakplan.local'
ON CONFLICT (user_id) DO NOTHING;

INSERT INTO user_dietary_restrictions (user_id, restriction_code, notes)
SELECT id, 'vegetarian', NULL
FROM users
WHERE email = 'demo@smakplan.local'
ON CONFLICT (user_id, restriction_code) DO NOTHING;

INSERT INTO recipes (
    user_id,
    name,
    category,
    description,
    preparation_time_minutes,
    cooking_time_minutes,
    servings,
    difficulty,
    is_public
)
SELECT u.id, r.name, r.category, r.description, r.prep, r.cook, r.servings, r.difficulty, TRUE
FROM users AS u
CROSS JOIN (VALUES
    ('Owsianka jabłkowa', 'Śniadania', 'Ciepła owsianka z jabłkiem i cynamonem.', 5, 10, 2, 'easy'),
    ('Makaron pomidorowy', 'Dania główne', 'Prosty makaron z pomidorami i cebulą.', 10, 20, 2, 'easy'),
    ('Zupa z czerwonej soczewicy', 'Zupy', 'Rozgrzewająca zupa z soczewicy i warzyw.', 15, 30, 2, 'medium')
) AS r(name, category, description, prep, cook, servings, difficulty)
WHERE u.email = 'demo@smakplan.local'
ON CONFLICT (user_id, name) DO NOTHING;

INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit_code, notes)
SELECT r.id, i.id, v.quantity, v.unit_code, NULL
FROM (VALUES
    ('Owsianka jabłkowa', 'Płatki owsiane', 100.000, 'g'),
    ('Owsianka jabłkowa', 'Mleko', 250.000, 'ml'),
    ('Owsianka jabłkowa', 'Jabłko', 150.000, 'g'),
    ('Owsianka jabłkowa', 'Cynamon', 2.000, 'g'),
    ('Makaron pomidorowy', 'Makaron', 160.000, 'g'),
    ('Makaron pomidorowy', 'Pomidory krojone', 400.000, 'g'),
    ('Makaron pomidorowy', 'Cebula', 60.000, 'g'),
    ('Makaron pomidorowy', 'Oliwa z oliwek', 15.000, 'ml'),
    ('Zupa z czerwonej soczewicy', 'Soczewica czerwona', 150.000, 'g'),
    ('Zupa z czerwonej soczewicy', 'Marchew', 100.000, 'g'),
    ('Zupa z czerwonej soczewicy', 'Cebula', 50.000, 'g'),
    ('Zupa z czerwonej soczewicy', 'Pomidory krojone', 200.000, 'g'),
    ('Zupa z czerwonej soczewicy', 'Oliwa z oliwek', 10.000, 'ml')
) AS v(recipe_name, ingredient_name, quantity, unit_code)
JOIN recipes AS r ON r.name = v.recipe_name
JOIN users AS u ON u.id = r.user_id AND u.email = 'demo@smakplan.local'
JOIN ingredients AS i ON i.name = v.ingredient_name
WHERE NOT EXISTS (
    SELECT 1
    FROM recipe_ingredients AS existing
    WHERE existing.recipe_id = r.id
      AND existing.ingredient_id = i.id
      AND existing.quantity = v.quantity
      AND existing.unit_code = v.unit_code
);

INSERT INTO recipe_steps (recipe_id, step_number, instruction, duration_minutes)
SELECT r.id, v.step_number, v.instruction, v.duration_minutes
FROM (VALUES
    ('Owsianka jabłkowa', 1, 'Podgrzej mleko i wsyp płatki.', 5),
    ('Owsianka jabłkowa', 2, 'Dodaj starte jabłko i cynamon, gotuj do miękkości.', 5),
    ('Makaron pomidorowy', 1, 'Ugotuj makaron zgodnie z instrukcją na opakowaniu.', 10),
    ('Makaron pomidorowy', 2, 'Podsmaż cebulę na oliwie, dodaj pomidory i duś.', 15),
    ('Zupa z czerwonej soczewicy', 1, 'Pokrój warzywa i krótko podsmaż cebulę oraz marchew.', 5),
    ('Zupa z czerwonej soczewicy', 2, 'Dodaj soczewicę i pomidory, zalej wodą i gotuj do miękkości.', 25)
) AS v(recipe_name, step_number, instruction, duration_minutes)
JOIN recipes AS r ON r.name = v.recipe_name
JOIN users AS u ON u.id = r.user_id AND u.email = 'demo@smakplan.local'
ON CONFLICT (recipe_id, step_number) DO NOTHING;

INSERT INTO recipe_tags (name) VALUES
    ('szybkie'),
    ('wegetariańskie'),
    ('do przygotowania z wyprzedzeniem')
ON CONFLICT (name) DO NOTHING;

INSERT INTO recipe_tag_assignments (recipe_id, tag_id)
SELECT r.id, t.id
FROM (VALUES
    ('Owsianka jabłkowa', 'szybkie'),
    ('Makaron pomidorowy', 'szybkie'),
    ('Makaron pomidorowy', 'wegetariańskie'),
    ('Zupa z czerwonej soczewicy', 'wegetariańskie'),
    ('Zupa z czerwonej soczewicy', 'do przygotowania z wyprzedzeniem')
) AS v(recipe_name, tag_name)
JOIN recipes AS r ON r.name = v.recipe_name
JOIN users AS u ON u.id = r.user_id AND u.email = 'demo@smakplan.local'
JOIN recipe_tags AS t ON t.name = v.tag_name
ON CONFLICT DO NOTHING;

INSERT INTO recipe_ingredient_substitutions (
    recipe_ingredient_id,
    substitute_ingredient_id,
    substitution_ratio,
    notes
)
SELECT ri.id, substitute.id, 1.000, 'Użyj mleka bez laktozy w tej samej ilości.'
FROM recipe_ingredients AS ri
JOIN recipes AS r ON r.id = ri.recipe_id AND r.name = 'Owsianka jabłkowa'
JOIN ingredients AS original ON original.id = ri.ingredient_id AND original.name = 'Mleko'
JOIN ingredients AS substitute ON substitute.name = 'Mleko bez laktozy'
JOIN users AS u ON u.id = r.user_id AND u.email = 'demo@smakplan.local'
ON CONFLICT (recipe_ingredient_id, substitute_ingredient_id) DO NOTHING;

INSERT INTO recipe_dietary_attributes (
    recipe_id, restriction_code, is_suitable, is_verified, notes
)
SELECT recipe.id, attribute.restriction_code, attribute.is_suitable, TRUE, attribute.notes
FROM recipes AS recipe
JOIN users AS u ON u.id = recipe.user_id AND u.email = 'demo@smakplan.local'
JOIN (VALUES
    ('Owsianka jabłkowa', 'vegetarian', TRUE, NULL),
    ('Owsianka jabłkowa', 'lactose', FALSE, 'Zawiera zwykłe mleko.'),
    ('Makaron pomidorowy', 'vegetarian', TRUE, NULL),
    ('Makaron pomidorowy', 'lactose', TRUE, NULL),
    ('Zupa z czerwonej soczewicy', 'vegetarian', TRUE, NULL),
    ('Zupa z czerwonej soczewicy', 'lactose', TRUE, NULL)
) AS attribute(recipe_name, restriction_code, is_suitable, notes)
    ON attribute.recipe_name = recipe.name
ON CONFLICT (recipe_id, restriction_code) DO NOTHING;

INSERT INTO stores (name, website) VALUES
    ('Market Zielony', 'https://example.invalid/market-zielony'),
    ('Sklep Sąsiedzki', 'https://example.invalid/sklep-sasiedzki')
ON CONFLICT (name) DO NOTHING;

INSERT INTO store_locations (
    store_id, name, address, city, postal_code, latitude, longitude
)
SELECT s.id, v.name, v.address, v.city, v.postal_code, v.latitude, v.longitude
FROM (VALUES
    ('Market Zielony', 'Centrum', 'ul. Kwiatowa 10', 'Warszawa', '00-001', 52.2297000, 21.0122000),
    ('Sklep Sąsiedzki', 'Północ', 'ul. Leśna 4', 'Warszawa', '03-001', 52.2700000, 21.0200000)
) AS v(store_name, name, address, city, postal_code, latitude, longitude)
JOIN stores AS s ON s.name = v.store_name
ON CONFLICT (store_id, name) DO NOTHING;

UPDATE user_preferences AS preference
SET preferred_store_location_id = location.id
FROM users AS u
JOIN store_locations AS location ON location.name = 'Centrum'
JOIN stores AS s ON s.id = location.store_id AND s.name = 'Market Zielony'
WHERE preference.user_id = u.id
  AND u.email = 'demo@smakplan.local'
  AND preference.preferred_store_location_id IS NULL;

INSERT INTO store_opening_hours (store_location_id, day_of_week, open_time, close_time)
SELECT location.id, day.day_of_week, TIME '08:00', TIME '21:00'
FROM store_locations AS location
JOIN stores AS s ON s.id = location.store_id
CROSS JOIN generate_series(1, 6) AS day(day_of_week)
WHERE (s.name, location.name) IN (
    ('Market Zielony', 'Centrum'),
    ('Sklep Sąsiedzki', 'Północ')
)
ON CONFLICT (store_location_id, day_of_week, open_time) DO NOTHING;

INSERT INTO store_products (
    ingredient_id, name, brand, barcode, package_quantity, package_unit_code
)
SELECT i.id, v.product_name, v.brand, v.barcode, v.package_quantity, v.package_unit_code
FROM (VALUES
    ('Płatki owsiane', 'Płatki owsiane 500 g', 'Złote Ziarno', '5900000000001', 500.000, 'g'),
    ('Płatki owsiane', 'Płatki owsiane 1 kg', 'Złote Ziarno', '5900000000002', 1000.000, 'g'),
    ('Mleko', 'Mleko 1 l', 'Wiejska Łąka', '5900000000003', 1.000, 'l'),
    ('Mleko bez laktozy', 'Mleko bez laktozy 1 l', 'Wiejska Łąka', '5900000000011', 1.000, 'l'),
    ('Jabłko', 'Jabłka luzem', NULL, NULL, 1.000, 'kg'),
    ('Cynamon', 'Cynamon mielony 30 g', 'Korzenna Spiżarnia', '5900000000012', 30.000, 'g'),
    ('Makaron', 'Makaron penne 500 g', 'Pasta', '5900000000005', 500.000, 'g'),
    ('Pomidory krojone', 'Pomidory krojone 400 g', 'Pomidor', '5900000000006', 400.000, 'g'),
    ('Cebula', 'Cebula luzem', NULL, NULL, 1.000, 'kg'),
    ('Soczewica czerwona', 'Soczewica czerwona 500 g', 'Strączek', '5900000000008', 500.000, 'g'),
    ('Marchew', 'Marchew luzem', NULL, NULL, 1.000, 'kg'),
    ('Oliwa z oliwek', 'Oliwa z oliwek 500 ml', 'Olivio', '5900000000010', 500.000, 'ml')
) AS v(ingredient_name, product_name, brand, barcode, package_quantity, package_unit_code)
JOIN ingredients AS i ON i.name = v.ingredient_name
ON CONFLICT (barcode) WHERE barcode IS NOT NULL DO NOTHING;

INSERT INTO store_product_offers (
    store_location_id, store_product_id, price, currency, valid_from, valid_to
)
SELECT location.id, product.id, v.price, 'PLN', CURRENT_TIMESTAMP - INTERVAL '1 day', NULL
FROM (VALUES
    ('Market Zielony', 'Płatki owsiane 500 g', 4.99),
    ('Sklep Sąsiedzki', 'Płatki owsiane 1 kg', 8.49),
    ('Market Zielony', 'Mleko 1 l', 3.49),
    ('Sklep Sąsiedzki', 'Mleko 1 l', 3.79),
    ('Market Zielony', 'Mleko bez laktozy 1 l', 4.29),
    ('Sklep Sąsiedzki', 'Mleko bez laktozy 1 l', 4.49),
    ('Market Zielony', 'Jabłka luzem', 4.99),
    ('Sklep Sąsiedzki', 'Jabłka luzem', 5.49),
    ('Market Zielony', 'Cynamon mielony 30 g', 3.99),
    ('Sklep Sąsiedzki', 'Cynamon mielony 30 g', 4.29),
    ('Market Zielony', 'Makaron penne 500 g', 5.49),
    ('Sklep Sąsiedzki', 'Makaron penne 500 g', 4.99),
    ('Market Zielony', 'Pomidory krojone 400 g', 3.29),
    ('Sklep Sąsiedzki', 'Pomidory krojone 400 g', 3.49),
    ('Market Zielony', 'Cebula luzem', 3.99),
    ('Sklep Sąsiedzki', 'Cebula luzem', 4.49),
    ('Market Zielony', 'Soczewica czerwona 500 g', 7.99),
    ('Sklep Sąsiedzki', 'Soczewica czerwona 500 g', 7.49),
    ('Market Zielony', 'Marchew luzem', 3.49),
    ('Sklep Sąsiedzki', 'Marchew luzem', 3.99),
    ('Market Zielony', 'Oliwa z oliwek 500 ml', 24.99),
    ('Sklep Sąsiedzki', 'Oliwa z oliwek 500 ml', 22.99)
) AS v(location_name, product_name, price)
JOIN store_locations AS location ON location.name = v.location_name
JOIN stores AS s ON s.id = location.store_id
JOIN store_products AS product ON product.name = v.product_name
WHERE (s.name, location.name) IN (
    ('Market Zielony', 'Centrum'),
    ('Sklep Sąsiedzki', 'Północ')
)
AND NOT EXISTS (
    SELECT 1
    FROM store_product_offers AS existing
    WHERE existing.store_location_id = location.id
      AND existing.store_product_id = product.id
      AND existing.valid_to IS NULL
);

INSERT INTO product_availability (
    store_product_offer_id, is_available, available_quantity, checked_at
)
SELECT offer.id, TRUE, 12.000, CURRENT_TIMESTAMP
FROM store_product_offers AS offer
WHERE offer.valid_to IS NULL
ON CONFLICT (store_product_offer_id, checked_at) DO NOTHING;

INSERT INTO pantry_items (user_id, ingredient_id)
SELECT u.id, i.id
FROM users AS u
CROSS JOIN ingredients AS i
WHERE u.email = 'demo@smakplan.local'
  AND i.name IN (
      'Płatki owsiane', 'Mleko', 'Jabłko', 'Cynamon', 'Pomidory krojone', 'Cebula'
  )
ON CONFLICT (user_id, ingredient_id) DO NOTHING;

INSERT INTO pantry_batches (
    pantry_item_id,
    ingredient_id,
    store_product_id,
    purchase_date,
    expiration_date,
    storage_location
)
SELECT pantry_item.id, pantry_item.ingredient_id, product.id, batch.purchase_date,
       batch.expiration_date, batch.storage_location
FROM users AS u
JOIN pantry_items AS pantry_item ON pantry_item.user_id = u.id
JOIN ingredients AS ingredient ON ingredient.id = pantry_item.ingredient_id
JOIN (VALUES
    ('Płatki owsiane', 'Płatki owsiane 500 g', CURRENT_DATE - 4, CURRENT_DATE + 180, 'szafka'),
    ('Mleko', 'Mleko 1 l', CURRENT_DATE - 1, CURRENT_DATE + 3, 'lodówka'),
    ('Jabłko', 'Jabłka luzem', CURRENT_DATE - 2, CURRENT_DATE + 2, 'lodówka'),
    ('Cynamon', 'Cynamon mielony 30 g', CURRENT_DATE - 2, CURRENT_DATE + 100, 'szafka'),
    ('Pomidory krojone', 'Pomidory krojone 400 g', CURRENT_DATE - 5, CURRENT_DATE + 365, 'szafka'),
    ('Cebula', 'Cebula luzem', CURRENT_DATE - 1, CURRENT_DATE + 1, 'spiżarnia'),
    ('Cebula', 'Cebula luzem', CURRENT_DATE - 3, CURRENT_DATE + 14, 'spiżarnia')
) AS batch(ingredient_name, product_name, purchase_date, expiration_date, storage_location)
    ON batch.ingredient_name = ingredient.name
JOIN store_products AS product ON product.name = batch.product_name
WHERE u.email = 'demo@smakplan.local'
  AND NOT EXISTS (
      SELECT 1
      FROM pantry_batches AS existing
      WHERE existing.pantry_item_id = pantry_item.id
        AND existing.expiration_date = batch.expiration_date
        AND existing.purchase_date = batch.purchase_date
  );

INSERT INTO pantry_transactions (
    pantry_batch_id, ingredient_id, transaction_type, quantity_delta, shopping_trip_item_id
)
SELECT batch.id, batch.ingredient_id, 'adjustment', v.quantity, NULL
FROM (VALUES
    ('Płatki owsiane', CURRENT_DATE + 180, 120.000),
    ('Mleko', CURRENT_DATE + 3, 300.000),
    ('Jabłko', CURRENT_DATE + 2, 200.000),
    ('Cynamon', CURRENT_DATE + 100, 5.000),
    ('Pomidory krojone', CURRENT_DATE + 365, 200.000),
    ('Cebula', CURRENT_DATE + 1, 50.000),
    ('Cebula', CURRENT_DATE + 14, 200.000)
) AS v(ingredient_name, expiration_date, quantity)
JOIN ingredients AS ingredient ON ingredient.name = v.ingredient_name
JOIN pantry_items AS pantry_item ON pantry_item.ingredient_id = ingredient.id
JOIN users AS u ON u.id = pantry_item.user_id AND u.email = 'demo@smakplan.local'
JOIN pantry_batches AS batch
    ON batch.pantry_item_id = pantry_item.id
   AND batch.expiration_date = v.expiration_date
WHERE NOT EXISTS (
    SELECT 1
    FROM pantry_transactions AS existing
    WHERE existing.pantry_batch_id = batch.id
      AND existing.transaction_type = 'adjustment'
);

INSERT INTO pantry_transactions (
    pantry_batch_id, ingredient_id, transaction_type, quantity_delta
)
SELECT batch.id, batch.ingredient_id, 'waste', -5.000
FROM pantry_items AS pantry_item
JOIN users AS u ON u.id = pantry_item.user_id
JOIN ingredients AS ingredient ON ingredient.id = pantry_item.ingredient_id
JOIN pantry_batches AS batch ON batch.pantry_item_id = pantry_item.id
WHERE u.email = 'demo@smakplan.local'
  AND ingredient.name = 'Cebula'
  AND batch.expiration_date = CURRENT_DATE + 1
  AND NOT EXISTS (
      SELECT 1
      FROM pantry_transactions AS existing
      WHERE existing.pantry_batch_id = batch.id
        AND existing.transaction_type = 'waste'
        AND existing.quantity_delta = -5.000
  );

INSERT INTO food_waste_logs (pantry_transaction_id, reason, estimated_value)
SELECT pt.id, 'spoiled', 0.10
FROM pantry_transactions AS pt
JOIN pantry_batches AS batch ON batch.id = pt.pantry_batch_id
JOIN pantry_items AS pantry_item ON pantry_item.id = batch.pantry_item_id
JOIN users AS u ON u.id = pantry_item.user_id
JOIN ingredients AS ingredient ON ingredient.id = pantry_item.ingredient_id
WHERE u.email = 'demo@smakplan.local'
  AND ingredient.name = 'Cebula'
  AND pt.transaction_type = 'waste'
  AND pt.quantity_delta = -5.000
ON CONFLICT (pantry_transaction_id) DO NOTHING;

INSERT INTO meal_plans (user_id, name, start_date, end_date, servings, budget, status)
SELECT id, 'Plan na trzy dni', CURRENT_DATE + 1, CURRENT_DATE + 3, 2, 120.00, 'active'
FROM users
WHERE email = 'demo@smakplan.local'
  AND NOT EXISTS (
      SELECT 1 FROM meal_plans AS existing
      WHERE existing.user_id = users.id AND existing.name = 'Plan na trzy dni'
  );

INSERT INTO planned_meals (meal_plan_id, recipe_id, meal_type_code, planned_date, servings)
SELECT plan.id, recipe.id, v.meal_type_code, v.planned_date, 2
FROM (VALUES
    ('Owsianka jabłkowa', 'breakfast', CURRENT_DATE + 1),
    ('Makaron pomidorowy', 'lunch', CURRENT_DATE + 2),
    ('Zupa z czerwonej soczewicy', 'dinner', CURRENT_DATE + 3)
) AS v(recipe_name, meal_type_code, planned_date)
JOIN users AS u ON u.email = 'demo@smakplan.local'
JOIN meal_plans AS plan ON plan.user_id = u.id AND plan.name = 'Plan na trzy dni'
JOIN recipes AS recipe ON recipe.user_id = u.id AND recipe.name = v.recipe_name
WHERE NOT EXISTS (
    SELECT 1
    FROM planned_meals AS existing
    WHERE existing.meal_plan_id = plan.id
      AND existing.planned_date = v.planned_date
      AND existing.meal_type_code = v.meal_type_code
);

INSERT INTO planned_meal_ingredients (
    planned_meal_id, recipe_ingredient_id, ingredient_id, required_quantity
)
SELECT meal.id, recipe_ingredient.id, recipe_ingredient.ingredient_id,
       recipe_ingredient.quantity
FROM planned_meals AS meal
JOIN meal_plans AS plan ON plan.id = meal.meal_plan_id
JOIN recipes AS recipe ON recipe.id = meal.recipe_id
JOIN recipe_ingredients AS recipe_ingredient ON recipe_ingredient.recipe_id = recipe.id
JOIN users AS u ON u.id = plan.user_id AND u.email = 'demo@smakplan.local'
WHERE NOT EXISTS (
    SELECT 1
    FROM planned_meal_ingredients AS existing
    WHERE existing.planned_meal_id = meal.id
      AND existing.ingredient_id = recipe_ingredient.ingredient_id
);

INSERT INTO shopping_lists (user_id, meal_plan_id, name, status)
SELECT u.id, plan.id, 'Zakupy do planu na trzy dni', 'open'
FROM users AS u
JOIN meal_plans AS plan ON plan.user_id = u.id AND plan.name = 'Plan na trzy dni'
WHERE u.email = 'demo@smakplan.local'
  AND NOT EXISTS (
      SELECT 1 FROM shopping_lists AS existing
      WHERE existing.user_id = u.id AND existing.name = 'Zakupy do planu na trzy dni'
  );

INSERT INTO shopping_list_items (
    shopping_list_id, ingredient_id, required_quantity, pantry_quantity
)
SELECT list.id, demand.ingredient_id, demand.required_quantity,
       COALESCE(stock.available_quantity, 0)
FROM users AS u
JOIN shopping_lists AS list
    ON list.user_id = u.id AND list.name = 'Zakupy do planu na trzy dni'
JOIN (
    SELECT planned_meal.meal_plan_id, ingredient_id, SUM(required_quantity) AS required_quantity
    FROM planned_meals AS planned_meal
    JOIN planned_meal_ingredients AS planned_ingredient
        ON planned_ingredient.planned_meal_id = planned_meal.id
    GROUP BY planned_meal.meal_plan_id, ingredient_id
) AS demand ON demand.meal_plan_id = list.meal_plan_id
LEFT JOIN (
    SELECT pantry_item.user_id, pantry_item.ingredient_id,
           SUM(batch.remaining_quantity) AS available_quantity
    FROM pantry_items AS pantry_item
    JOIN pantry_batches AS batch ON batch.pantry_item_id = pantry_item.id
    WHERE batch.expiration_date IS NULL OR batch.expiration_date >= CURRENT_DATE
    GROUP BY pantry_item.user_id, pantry_item.ingredient_id
) AS stock
    ON stock.user_id = u.id
   AND stock.ingredient_id = demand.ingredient_id
WHERE u.email = 'demo@smakplan.local'
ON CONFLICT (shopping_list_id, ingredient_id) DO NOTHING;

INSERT INTO shopping_list_item_allocations (
    shopping_list_item_id,
    ingredient_id,
    store_product_offer_id,
    store_product_id,
    package_count,
    estimated_unit_price,
    currency
)
SELECT DISTINCT ON (list_item.id)
       list_item.id,
       list_item.ingredient_id,
       offer.id,
       offer.store_product_id,
       GREATEST(
           1,
           CEIL(
               list_item.quantity_to_buy
               / convert_quantity(
                   product.package_quantity,
                   product.package_unit_code,
                   ingredient.default_unit_code,
                   ingredient.id
               )
           )::INTEGER
       ),
       offer.price,
       offer.currency
FROM shopping_list_items AS list_item
JOIN shopping_lists AS list ON list.id = list_item.shopping_list_id
JOIN users AS u ON u.id = list.user_id AND u.email = 'demo@smakplan.local'
JOIN ingredients AS ingredient ON ingredient.id = list_item.ingredient_id
JOIN store_products AS product ON product.ingredient_id = ingredient.id AND product.is_active
JOIN store_product_offers AS offer
    ON offer.store_product_id = product.id
   AND offer.valid_from <= CURRENT_TIMESTAMP
   AND (offer.valid_to IS NULL OR offer.valid_to > CURRENT_TIMESTAMP)
WHERE list_item.quantity_to_buy > 0
  AND NOT EXISTS (
      SELECT 1
      FROM shopping_list_item_allocations AS existing
      WHERE existing.shopping_list_item_id = list_item.id
  )
ORDER BY list_item.id,
         offer.price / convert_quantity(
             product.package_quantity,
             product.package_unit_code,
             ingredient.default_unit_code,
             ingredient.id
         ),
         offer.price;

INSERT INTO shopping_trips (
    shopping_list_id, store_location_id, planned_at, status, estimated_total, currency
)
SELECT list.id,
       location.id,
       CURRENT_TIMESTAMP + INTERVAL '1 day',
       'planned',
       COALESCE(
           SUM(allocation.package_count * allocation.estimated_unit_price)
               FILTER (WHERE offer.id IS NOT NULL),
           0
       ),
       'PLN'
FROM users AS u
JOIN shopping_lists AS list
    ON list.user_id = u.id AND list.name = 'Zakupy do planu na trzy dni'
JOIN store_locations AS location ON location.name IN ('Centrum', 'Północ')
JOIN stores AS store ON store.id = location.store_id
LEFT JOIN shopping_list_items AS list_item ON list_item.shopping_list_id = list.id
LEFT JOIN shopping_list_item_allocations AS allocation
    ON allocation.shopping_list_item_id = list_item.id
LEFT JOIN store_product_offers AS offer
    ON offer.id = allocation.store_product_offer_id
   AND offer.store_location_id = location.id
WHERE u.email = 'demo@smakplan.local'
  AND (store.name, location.name) IN (
      ('Market Zielony', 'Centrum'),
      ('Sklep Sąsiedzki', 'Północ')
  )
GROUP BY list.id, location.id
HAVING COUNT(offer.id) > 0
   AND NOT EXISTS (
       SELECT 1
       FROM shopping_trips AS existing
       WHERE existing.shopping_list_id = list.id
         AND existing.store_location_id = location.id
         AND existing.status = 'planned'
   );

INSERT INTO shopping_trip_items (
    shopping_trip_id,
    shopping_list_id,
    shopping_list_item_id,
    ingredient_id,
    store_location_id,
    store_product_id,
    store_product_offer_id,
    package_quantity,
    package_unit_code,
    planned_package_count
)
SELECT trip.id,
       trip.shopping_list_id,
       list_item.id,
       list_item.ingredient_id,
       trip.store_location_id,
       product.id,
       offer.id,
       product.package_quantity,
       product.package_unit_code,
       allocation.package_count
FROM shopping_trips AS trip
JOIN shopping_lists AS list ON list.id = trip.shopping_list_id
JOIN users AS u ON u.id = list.user_id AND u.email = 'demo@smakplan.local'
JOIN shopping_list_items AS list_item ON list_item.shopping_list_id = list.id
JOIN shopping_list_item_allocations AS allocation
    ON allocation.shopping_list_item_id = list_item.id
JOIN store_product_offers AS offer ON offer.id = allocation.store_product_offer_id
JOIN store_products AS product ON product.id = allocation.store_product_id
WHERE offer.store_location_id = trip.store_location_id
  AND NOT EXISTS (
    SELECT 1
    FROM shopping_trip_items AS existing
    WHERE existing.shopping_trip_id = trip.id
      AND existing.shopping_list_item_id = list_item.id
      AND existing.store_product_id = product.id
);

COMMIT;
