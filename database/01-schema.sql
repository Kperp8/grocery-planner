BEGIN;

CREATE TABLE users (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT users_email_lowercase CHECK (email = LOWER(email))
);

CREATE TABLE units (
    code VARCHAR(20) PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE,
    abbreviation VARCHAR(15) NOT NULL UNIQUE,
    dimension VARCHAR(20) NOT NULL
        CHECK (dimension IN ('mass', 'volume', 'count')),
    CONSTRAINT units_code_trimmed CHECK (code = LOWER(TRIM(code)))
);

CREATE TABLE unit_conversions (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    from_unit_code VARCHAR(20) NOT NULL REFERENCES units (code) ON DELETE RESTRICT,
    to_unit_code VARCHAR(20) NOT NULL REFERENCES units (code) ON DELETE RESTRICT,
    conversion_factor NUMERIC(18, 8) NOT NULL CHECK (conversion_factor > 0),
    ingredient_id BIGINT,
    CONSTRAINT unit_conversions_distinct_units CHECK (from_unit_code <> to_unit_code),
    CONSTRAINT unit_conversions_unique UNIQUE NULLS NOT DISTINCT (
        from_unit_code,
        to_unit_code,
        ingredient_id
    )
);

CREATE TABLE ingredient_categories (
    code VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE ingredients (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_code VARCHAR(50) REFERENCES ingredient_categories (code) ON DELETE SET NULL,
    default_unit_code VARCHAR(20) NOT NULL REFERENCES units (code) ON DELETE RESTRICT,
    name VARCHAR(150) NOT NULL UNIQUE,
    description TEXT,
    calories_per_100g NUMERIC(10, 2) CHECK (calories_per_100g >= 0),
    protein_per_100g NUMERIC(10, 2) CHECK (protein_per_100g >= 0),
    carbohydrates_per_100g NUMERIC(10, 2) CHECK (carbohydrates_per_100g >= 0),
    fat_per_100g NUMERIC(10, 2) CHECK (fat_per_100g >= 0),
    fiber_per_100g NUMERIC(10, 2) CHECK (fiber_per_100g >= 0),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT ingredients_name_trimmed CHECK (name = TRIM(name)),
    CONSTRAINT ingredients_id_default_unit_unique UNIQUE (id, default_unit_code)
);

ALTER TABLE unit_conversions
    ADD CONSTRAINT unit_conversions_ingredient_fk
    FOREIGN KEY (ingredient_id) REFERENCES ingredients (id) ON DELETE CASCADE;

CREATE TABLE dietary_restrictions (
    code VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    restriction_kind VARCHAR(20) NOT NULL
        CHECK (restriction_kind IN ('diet', 'allergy', 'preference', 'other')),
    description VARCHAR(255)
);

CREATE TABLE user_dietary_restrictions (
    user_id BIGINT NOT NULL REFERENCES users (id) ON DELETE CASCADE,
    restriction_code VARCHAR(50) NOT NULL
        REFERENCES dietary_restrictions (code) ON DELETE RESTRICT,
    notes VARCHAR(255),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (user_id, restriction_code)
);

CREATE TABLE stores (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(150) NOT NULL UNIQUE,
    website TEXT
);

CREATE TABLE store_locations (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    store_id BIGINT NOT NULL REFERENCES stores (id) ON DELETE CASCADE,
    name VARCHAR(150) NOT NULL,
    address VARCHAR(255) NOT NULL,
    city VARCHAR(100) NOT NULL,
    postal_code VARCHAR(15),
    latitude NUMERIC(10, 7) CHECK (latitude BETWEEN -90 AND 90),
    longitude NUMERIC(10, 7) CHECK (longitude BETWEEN -180 AND 180),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT store_locations_store_name_unique UNIQUE (store_id, name),
    CONSTRAINT store_locations_id_store_unique UNIQUE (id, store_id)
);

CREATE TABLE user_preferences (
    user_id BIGINT PRIMARY KEY REFERENCES users (id) ON DELETE CASCADE,
    max_budget NUMERIC(10, 2) CHECK (max_budget >= 0),
    household_size INTEGER NOT NULL DEFAULT 1 CHECK (household_size > 0),
    preferred_store_location_id BIGINT
        REFERENCES store_locations (id) ON DELETE SET NULL,
    avoid_food_waste BOOLEAN NOT NULL DEFAULT TRUE,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE recipes (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_id BIGINT REFERENCES users (id) ON DELETE CASCADE,
    name VARCHAR(255) NOT NULL,
    category VARCHAR(150) NOT NULL DEFAULT 'Inne',
    description TEXT,
    preparation_time_minutes INTEGER NOT NULL DEFAULT 0
        CHECK (preparation_time_minutes >= 0),
    cooking_time_minutes INTEGER NOT NULL DEFAULT 0
        CHECK (cooking_time_minutes >= 0),
    servings INTEGER NOT NULL CHECK (servings > 0),
    difficulty VARCHAR(20) NOT NULL DEFAULT 'medium'
        CHECK (difficulty IN ('easy', 'medium', 'hard')),
    image_url TEXT,
    is_public BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT recipes_owner_name_unique UNIQUE (user_id, name),
    CONSTRAINT recipes_public_or_owned CHECK (user_id IS NOT NULL OR is_public)
);

CREATE TABLE recipe_steps (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    recipe_id BIGINT NOT NULL REFERENCES recipes (id) ON DELETE CASCADE,
    step_number INTEGER NOT NULL CHECK (step_number > 0),
    instruction TEXT NOT NULL,
    duration_minutes INTEGER CHECK (duration_minutes >= 0),
    CONSTRAINT recipe_steps_number_unique UNIQUE (recipe_id, step_number)
);

CREATE TABLE recipe_ingredients (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    recipe_id BIGINT NOT NULL REFERENCES recipes (id) ON DELETE CASCADE,
    ingredient_id BIGINT NOT NULL REFERENCES ingredients (id) ON DELETE RESTRICT,
    quantity NUMERIC(12, 3) NOT NULL CHECK (quantity > 0),
    unit_code VARCHAR(20) NOT NULL REFERENCES units (code) ON DELETE RESTRICT,
    is_optional BOOLEAN NOT NULL DEFAULT FALSE,
    notes VARCHAR(255),
    CONSTRAINT recipe_ingredients_id_recipe_unique UNIQUE (id, recipe_id),
    CONSTRAINT recipe_ingredients_id_ingredient_unique UNIQUE (id, ingredient_id)
);

CREATE TABLE recipe_tags (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE recipe_tag_assignments (
    recipe_id BIGINT NOT NULL REFERENCES recipes (id) ON DELETE CASCADE,
    tag_id BIGINT NOT NULL REFERENCES recipe_tags (id) ON DELETE CASCADE,
    PRIMARY KEY (recipe_id, tag_id)
);

CREATE TABLE recipe_ingredient_substitutions (
    recipe_ingredient_id BIGINT NOT NULL
        REFERENCES recipe_ingredients (id) ON DELETE CASCADE,
    substitute_ingredient_id BIGINT NOT NULL
        REFERENCES ingredients (id) ON DELETE RESTRICT,
    substitution_ratio NUMERIC(8, 3) NOT NULL CHECK (substitution_ratio > 0),
    notes VARCHAR(255),
    PRIMARY KEY (recipe_ingredient_id, substitute_ingredient_id)
);

CREATE TABLE recipe_dietary_attributes (
    recipe_id BIGINT NOT NULL REFERENCES recipes (id) ON DELETE CASCADE,
    restriction_code VARCHAR(50) NOT NULL
        REFERENCES dietary_restrictions (code) ON DELETE RESTRICT,
    is_suitable BOOLEAN NOT NULL,
    is_verified BOOLEAN NOT NULL DEFAULT FALSE,
    notes VARCHAR(255),
    PRIMARY KEY (recipe_id, restriction_code)
);

CREATE TABLE meal_types (
    code VARCHAR(30) PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE meal_plans (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES users (id) ON DELETE CASCADE,
    name VARCHAR(150) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    servings INTEGER NOT NULL CHECK (servings > 0),
    budget NUMERIC(10, 2) CHECK (budget >= 0),
    status VARCHAR(20) NOT NULL DEFAULT 'draft'
        CHECK (status IN ('draft', 'active', 'completed', 'cancelled')),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT meal_plans_dates_valid CHECK (end_date >= start_date),
    CONSTRAINT meal_plans_id_user_unique UNIQUE (id, user_id)
);

CREATE TABLE planned_meals (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    meal_plan_id BIGINT NOT NULL REFERENCES meal_plans (id) ON DELETE CASCADE,
    recipe_id BIGINT NOT NULL REFERENCES recipes (id) ON DELETE RESTRICT,
    meal_type_code VARCHAR(30) NOT NULL
        REFERENCES meal_types (code) ON DELETE RESTRICT,
    planned_date DATE NOT NULL,
    servings INTEGER NOT NULL CHECK (servings > 0),
    status VARCHAR(20) NOT NULL DEFAULT 'planned'
        CHECK (status IN ('planned', 'prepared', 'skipped')),
    prepared_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT planned_meals_prepared_at_consistent CHECK (
        (status = 'prepared' AND prepared_at IS NOT NULL)
        OR (status <> 'prepared' AND prepared_at IS NULL)
    ),
    CONSTRAINT planned_meals_id_plan_unique UNIQUE (id, meal_plan_id)
);

CREATE TABLE planned_meal_ingredients (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    planned_meal_id BIGINT NOT NULL
        REFERENCES planned_meals (id) ON DELETE CASCADE,
    recipe_ingredient_id BIGINT
        REFERENCES recipe_ingredients (id) ON DELETE SET NULL,
    ingredient_id BIGINT NOT NULL REFERENCES ingredients (id) ON DELETE RESTRICT,
    required_quantity NUMERIC(12, 3) NOT NULL CHECK (required_quantity > 0),
    CONSTRAINT planned_meal_ingredients_unique UNIQUE (planned_meal_id, ingredient_id),
    CONSTRAINT planned_meal_ingredients_id_ingredient_unique UNIQUE (id, ingredient_id)
);

CREATE TABLE store_products (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    ingredient_id BIGINT NOT NULL REFERENCES ingredients (id) ON DELETE RESTRICT,
    name VARCHAR(255) NOT NULL,
    brand VARCHAR(150),
    barcode VARCHAR(50),
    package_quantity NUMERIC(12, 3) NOT NULL CHECK (package_quantity > 0),
    package_unit_code VARCHAR(20) NOT NULL REFERENCES units (code) ON DELETE RESTRICT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT store_products_id_ingredient_unique UNIQUE (id, ingredient_id)
);

CREATE UNIQUE INDEX store_products_barcode_unique_idx
    ON store_products (barcode)
    WHERE barcode IS NOT NULL;

CREATE TABLE store_product_offers (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    store_location_id BIGINT NOT NULL
        REFERENCES store_locations (id) ON DELETE CASCADE,
    store_product_id BIGINT NOT NULL
        REFERENCES store_products (id) ON DELETE CASCADE,
    price NUMERIC(10, 2) NOT NULL CHECK (price >= 0),
    currency CHAR(3) NOT NULL CHECK (currency ~ '^[A-Z]{3}$'),
    valid_from TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    valid_to TIMESTAMPTZ,
    CONSTRAINT store_product_offers_dates_valid CHECK (
        valid_to IS NULL OR valid_to > valid_from
    ),
    CONSTRAINT store_product_offers_id_location_product_unique
        UNIQUE (id, store_location_id, store_product_id),
    CONSTRAINT store_product_offers_id_product_unique
        UNIQUE (id, store_product_id)
);

CREATE TABLE product_availability (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    store_product_offer_id BIGINT NOT NULL
        REFERENCES store_product_offers (id) ON DELETE CASCADE,
    is_available BOOLEAN NOT NULL,
    available_quantity NUMERIC(12, 3) CHECK (available_quantity >= 0),
    checked_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_availability_offer_checked_unique
        UNIQUE (store_product_offer_id, checked_at)
);

CREATE TABLE store_opening_hours (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    store_location_id BIGINT NOT NULL
        REFERENCES store_locations (id) ON DELETE CASCADE,
    day_of_week SMALLINT NOT NULL CHECK (day_of_week BETWEEN 1 AND 7),
    open_time TIME NOT NULL,
    close_time TIME NOT NULL,
    CONSTRAINT store_opening_hours_valid_interval CHECK (open_time <> close_time),
    CONSTRAINT store_opening_hours_interval_unique
        UNIQUE (store_location_id, day_of_week, open_time)
);

CREATE TABLE pantry_items (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES users (id) ON DELETE RESTRICT,
    ingredient_id BIGINT NOT NULL REFERENCES ingredients (id) ON DELETE RESTRICT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pantry_items_user_ingredient_unique UNIQUE (user_id, ingredient_id),
    CONSTRAINT pantry_items_id_ingredient_unique UNIQUE (id, ingredient_id)
);

CREATE TABLE pantry_batches (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    pantry_item_id BIGINT NOT NULL,
    ingredient_id BIGINT NOT NULL,
    store_product_id BIGINT,
    remaining_quantity NUMERIC(12, 3) NOT NULL DEFAULT 0
        CHECK (remaining_quantity >= 0),
    purchase_date DATE NOT NULL DEFAULT CURRENT_DATE,
    expiration_date DATE,
    storage_location VARCHAR(50) NOT NULL DEFAULT 'pantry',
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pantry_batches_expiration_valid CHECK (
        expiration_date IS NULL OR expiration_date >= purchase_date
    ),
    CONSTRAINT pantry_batches_pantry_item_fk
        FOREIGN KEY (pantry_item_id, ingredient_id)
        REFERENCES pantry_items (id, ingredient_id) ON DELETE RESTRICT,
    CONSTRAINT pantry_batches_store_product_fk
        FOREIGN KEY (store_product_id, ingredient_id)
        REFERENCES store_products (id, ingredient_id) ON DELETE RESTRICT,
    CONSTRAINT pantry_batches_id_ingredient_unique UNIQUE (id, ingredient_id)
);

CREATE TABLE shopping_lists (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES users (id) ON DELETE CASCADE,
    meal_plan_id BIGINT,
    name VARCHAR(150) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'open'
        CHECK (status IN ('open', 'in_progress', 'completed', 'cancelled')),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shopping_lists_id_user_unique UNIQUE (id, user_id),
    CONSTRAINT shopping_lists_plan_user_fk
        FOREIGN KEY (meal_plan_id, user_id)
        REFERENCES meal_plans (id, user_id) ON DELETE CASCADE
);

CREATE TABLE shopping_list_items (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    shopping_list_id BIGINT NOT NULL
        REFERENCES shopping_lists (id) ON DELETE CASCADE,
    ingredient_id BIGINT NOT NULL REFERENCES ingredients (id) ON DELETE RESTRICT,
    required_quantity NUMERIC(12, 3) NOT NULL CHECK (required_quantity > 0),
    pantry_quantity NUMERIC(12, 3) NOT NULL DEFAULT 0 CHECK (pantry_quantity >= 0),
    quantity_to_buy NUMERIC(12, 3) GENERATED ALWAYS AS (
        GREATEST(required_quantity - pantry_quantity, 0)
    ) STORED,
    is_purchased BOOLEAN NOT NULL DEFAULT FALSE,
    CONSTRAINT shopping_list_items_ingredient_unique
        UNIQUE (shopping_list_id, ingredient_id),
    CONSTRAINT shopping_list_items_id_ingredient_unique UNIQUE (id, ingredient_id),
    CONSTRAINT shopping_list_items_id_list_ingredient_unique
        UNIQUE (id, shopping_list_id, ingredient_id)
);

CREATE TABLE shopping_list_item_allocations (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    shopping_list_item_id BIGINT NOT NULL,
    ingredient_id BIGINT NOT NULL,
    store_product_offer_id BIGINT NOT NULL,
    store_product_id BIGINT NOT NULL,
    package_count INTEGER NOT NULL CHECK (package_count > 0),
    estimated_unit_price NUMERIC(10, 2) NOT NULL CHECK (estimated_unit_price >= 0),
    currency CHAR(3) NOT NULL CHECK (currency ~ '^[A-Z]{3}$'),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shopping_list_item_allocations_item_fk
        FOREIGN KEY (shopping_list_item_id, ingredient_id)
        REFERENCES shopping_list_items (id, ingredient_id) ON DELETE CASCADE,
    CONSTRAINT shopping_list_item_allocations_product_fk
        FOREIGN KEY (store_product_id, ingredient_id)
        REFERENCES store_products (id, ingredient_id) ON DELETE RESTRICT,
    CONSTRAINT shopping_list_item_allocations_offer_fk
        FOREIGN KEY (store_product_offer_id, store_product_id)
        REFERENCES store_product_offers (id, store_product_id) ON DELETE RESTRICT,
    CONSTRAINT shopping_list_item_allocations_unique
        UNIQUE (shopping_list_item_id, store_product_offer_id)
);

CREATE TABLE shopping_trips (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    shopping_list_id BIGINT NOT NULL
        REFERENCES shopping_lists (id) ON DELETE CASCADE,
    store_location_id BIGINT NOT NULL
        REFERENCES store_locations (id) ON DELETE RESTRICT,
    planned_at TIMESTAMPTZ,
    completed_at TIMESTAMPTZ,
    status VARCHAR(20) NOT NULL DEFAULT 'planned'
        CHECK (status IN ('planned', 'in_progress', 'completed', 'cancelled')),
    estimated_total NUMERIC(10, 2) CHECK (estimated_total >= 0),
    currency CHAR(3) CHECK (currency IS NULL OR currency ~ '^[A-Z]{3}$'),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shopping_trips_completion_consistent CHECK (
        (status = 'completed' AND completed_at IS NOT NULL)
        OR (status <> 'completed' AND completed_at IS NULL)
    ),
    CONSTRAINT shopping_trips_id_list_unique UNIQUE (id, shopping_list_id),
    CONSTRAINT shopping_trips_id_list_location_unique
        UNIQUE (id, shopping_list_id, store_location_id)
);

CREATE TABLE shopping_trip_items (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    shopping_trip_id BIGINT NOT NULL,
    shopping_list_id BIGINT NOT NULL,
    shopping_list_item_id BIGINT NOT NULL,
    ingredient_id BIGINT NOT NULL,
    store_location_id BIGINT NOT NULL,
    store_product_id BIGINT NOT NULL,
    store_product_offer_id BIGINT,
    package_quantity NUMERIC(12, 3) NOT NULL CHECK (package_quantity > 0),
    package_unit_code VARCHAR(20) NOT NULL REFERENCES units (code) ON DELETE RESTRICT,
    planned_package_count INTEGER NOT NULL DEFAULT 0 CHECK (planned_package_count >= 0),
    purchased_package_count INTEGER NOT NULL DEFAULT 0 CHECK (purchased_package_count >= 0),
    unit_price NUMERIC(10, 2) CHECK (unit_price >= 0),
    currency CHAR(3) CHECK (currency IS NULL OR currency ~ '^[A-Z]{3}$'),
    is_purchased BOOLEAN NOT NULL DEFAULT FALSE,
    CONSTRAINT shopping_trip_items_purchase_data_consistent CHECK (
        (purchased_package_count = 0 AND unit_price IS NULL AND NOT is_purchased)
        OR (purchased_package_count > 0 AND unit_price IS NOT NULL AND is_purchased)
    ),
    CONSTRAINT shopping_trip_items_trip_fk
        FOREIGN KEY (shopping_trip_id, shopping_list_id, store_location_id)
        REFERENCES shopping_trips (id, shopping_list_id, store_location_id)
        ON DELETE CASCADE,
    CONSTRAINT shopping_trip_items_list_item_fk
        FOREIGN KEY (shopping_list_item_id, shopping_list_id, ingredient_id)
        REFERENCES shopping_list_items (id, shopping_list_id, ingredient_id)
        ON DELETE RESTRICT,
    CONSTRAINT shopping_trip_items_product_fk
        FOREIGN KEY (store_product_id, ingredient_id)
        REFERENCES store_products (id, ingredient_id) ON DELETE RESTRICT,
    CONSTRAINT shopping_trip_items_offer_fk
        FOREIGN KEY (store_product_offer_id, store_location_id, store_product_id)
        REFERENCES store_product_offers (id, store_location_id, store_product_id)
        ON DELETE RESTRICT,
    CONSTRAINT shopping_trip_items_id_ingredient_unique UNIQUE (id, ingredient_id)
);

CREATE TABLE pantry_transactions (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    pantry_batch_id BIGINT NOT NULL,
    ingredient_id BIGINT NOT NULL,
    transaction_type VARCHAR(20) NOT NULL
        CHECK (transaction_type IN ('purchase', 'consumption', 'waste', 'adjustment')),
    quantity_delta NUMERIC(12, 3) NOT NULL,
    related_planned_meal_id BIGINT
        REFERENCES planned_meals (id) ON DELETE RESTRICT,
    shopping_trip_item_id BIGINT
        REFERENCES shopping_trip_items (id) ON DELETE RESTRICT,
    idempotency_key UUID UNIQUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pantry_transactions_quantity_by_type CHECK (
        (transaction_type = 'purchase' AND quantity_delta > 0)
        OR (transaction_type IN ('consumption', 'waste') AND quantity_delta < 0)
        OR (transaction_type = 'adjustment' AND quantity_delta <> 0)
    ),
    CONSTRAINT pantry_transactions_purchase_source CHECK (
        transaction_type <> 'purchase' OR shopping_trip_item_id IS NOT NULL
    ),
    CONSTRAINT pantry_transactions_batch_ingredient_fk
        FOREIGN KEY (pantry_batch_id, ingredient_id)
        REFERENCES pantry_batches (id, ingredient_id) ON DELETE RESTRICT
);

CREATE TABLE food_waste_logs (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    pantry_transaction_id BIGINT NOT NULL UNIQUE
        REFERENCES pantry_transactions (id) ON DELETE RESTRICT,
    reason VARCHAR(20) NOT NULL
        CHECK (reason IN ('expired', 'spoiled', 'excess', 'other')),
    estimated_value NUMERIC(10, 2) CHECK (estimated_value >= 0),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX ingredients_category_idx ON ingredients (category_code);
CREATE INDEX unit_conversions_ingredient_idx
    ON unit_conversions (ingredient_id, from_unit_code, to_unit_code);
CREATE INDEX user_dietary_restrictions_code_idx
    ON user_dietary_restrictions (restriction_code);
CREATE INDEX recipes_public_idx ON recipes (is_public, name);
CREATE INDEX recipe_ingredients_ingredient_idx
    ON recipe_ingredients (ingredient_id, recipe_id);
CREATE INDEX recipe_steps_recipe_idx ON recipe_steps (recipe_id, step_number);
CREATE INDEX recipe_tag_assignments_tag_idx ON recipe_tag_assignments (tag_id, recipe_id);
CREATE INDEX recipe_substitutions_ingredient_idx
    ON recipe_ingredient_substitutions (substitute_ingredient_id);
CREATE INDEX recipe_dietary_attributes_restriction_idx
    ON recipe_dietary_attributes (restriction_code, is_suitable, is_verified);
CREATE INDEX meal_plans_user_dates_idx ON meal_plans (user_id, start_date, end_date);
CREATE INDEX planned_meals_plan_date_idx ON planned_meals (meal_plan_id, planned_date);
CREATE INDEX planned_meals_recipe_idx ON planned_meals (recipe_id);
CREATE INDEX planned_meal_ingredients_ingredient_idx
    ON planned_meal_ingredients (ingredient_id, planned_meal_id);
CREATE INDEX store_locations_city_idx ON store_locations (city);
CREATE INDEX store_products_ingredient_active_idx
    ON store_products (ingredient_id, is_active);
CREATE INDEX store_product_offers_current_idx
    ON store_product_offers (store_product_id, store_location_id, valid_from DESC);
CREATE INDEX store_product_offers_location_idx
    ON store_product_offers (store_location_id, store_product_id, valid_from DESC);
CREATE INDEX product_availability_latest_idx
    ON product_availability (store_product_offer_id, checked_at DESC);
CREATE INDEX pantry_items_user_idx ON pantry_items (user_id, ingredient_id);
CREATE INDEX pantry_batches_fefo_idx
    ON pantry_batches (pantry_item_id, expiration_date, purchase_date)
    WHERE remaining_quantity > 0;
CREATE INDEX shopping_lists_user_created_idx
    ON shopping_lists (user_id, created_at DESC);
CREATE INDEX shopping_list_items_ingredient_idx
    ON shopping_list_items (ingredient_id);
CREATE INDEX shopping_list_item_allocations_offer_idx
    ON shopping_list_item_allocations (store_product_offer_id);
CREATE INDEX shopping_trips_list_idx ON shopping_trips (shopping_list_id);
CREATE INDEX shopping_trips_location_status_idx
    ON shopping_trips (store_location_id, status);
CREATE INDEX pantry_transactions_batch_history_idx
    ON pantry_transactions (pantry_batch_id, created_at DESC);
CREATE INDEX pantry_transactions_meal_idx
    ON pantry_transactions (related_planned_meal_id)
    WHERE related_planned_meal_id IS NOT NULL;
CREATE INDEX pantry_transactions_trip_item_idx
    ON pantry_transactions (shopping_trip_item_id)
    WHERE shopping_trip_item_id IS NOT NULL;
CREATE INDEX food_waste_logs_created_idx ON food_waste_logs (created_at DESC);

CREATE FUNCTION validate_unit_conversion_dimensions()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
DECLARE
    v_from_dimension VARCHAR(20);
    v_to_dimension VARCHAR(20);
BEGIN
    SELECT dimension INTO v_from_dimension
    FROM units
    WHERE code = NEW.from_unit_code;

    SELECT dimension INTO v_to_dimension
    FROM units
    WHERE code = NEW.to_unit_code;

    IF NEW.ingredient_id IS NULL AND v_from_dimension <> v_to_dimension THEN
        RAISE EXCEPTION 'Cross-dimension conversions must be ingredient-specific';
    END IF;

    RETURN NEW;
END;
$$;

CREATE TRIGGER unit_conversions_validate_dimensions
BEFORE INSERT OR UPDATE ON unit_conversions
FOR EACH ROW
EXECUTE FUNCTION validate_unit_conversion_dimensions();

CREATE FUNCTION convert_quantity(
    p_quantity NUMERIC,
    p_from_unit_code VARCHAR,
    p_to_unit_code VARCHAR,
    p_ingredient_id BIGINT DEFAULT NULL
) RETURNS NUMERIC
LANGUAGE plpgsql
STABLE
AS $$
DECLARE
    v_from_dimension VARCHAR(20);
    v_to_dimension VARCHAR(20);
    v_factor NUMERIC(18, 8);
BEGIN
    IF p_quantity IS NULL OR p_quantity < 0 THEN
        RAISE EXCEPTION 'Quantity must be non-negative';
    END IF;

    SELECT dimension INTO v_from_dimension FROM units WHERE code = p_from_unit_code;
    SELECT dimension INTO v_to_dimension FROM units WHERE code = p_to_unit_code;

    IF v_from_dimension IS NULL OR v_to_dimension IS NULL THEN
        RAISE EXCEPTION 'Unknown unit code';
    END IF;
    IF v_from_dimension <> v_to_dimension AND p_ingredient_id IS NULL THEN
        RAISE EXCEPTION 'Cross-dimension conversions require an ingredient';
    END IF;
    IF p_from_unit_code = p_to_unit_code THEN
        RETURN p_quantity;
    END IF;

    SELECT conversion_factor
    INTO v_factor
    FROM unit_conversions
    WHERE from_unit_code = p_from_unit_code
      AND to_unit_code = p_to_unit_code
      AND (ingredient_id = p_ingredient_id OR ingredient_id IS NULL)
    ORDER BY (ingredient_id IS NOT NULL) DESC
    LIMIT 1;

    IF FOUND THEN
        RETURN p_quantity * v_factor;
    END IF;

    SELECT conversion_factor
    INTO v_factor
    FROM unit_conversions
    WHERE from_unit_code = p_to_unit_code
      AND to_unit_code = p_from_unit_code
      AND (ingredient_id = p_ingredient_id OR ingredient_id IS NULL)
    ORDER BY (ingredient_id IS NOT NULL) DESC
    LIMIT 1;

    IF FOUND THEN
        RETURN p_quantity / v_factor;
    END IF;

    RAISE EXCEPTION 'No conversion from % to % for ingredient %',
        p_from_unit_code, p_to_unit_code, p_ingredient_id;
END;
$$;

CREATE FUNCTION apply_pantry_transaction_balance()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    UPDATE pantry_batches
    SET remaining_quantity = remaining_quantity + NEW.quantity_delta
    WHERE id = NEW.pantry_batch_id
      AND ingredient_id = NEW.ingredient_id
      AND remaining_quantity + NEW.quantity_delta >= 0;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Pantry batch % is missing or has insufficient stock',
            NEW.pantry_batch_id;
    END IF;

    RETURN NEW;
END;
$$;

CREATE TRIGGER pantry_transactions_apply_balance
AFTER INSERT ON pantry_transactions
FOR EACH ROW
EXECUTE FUNCTION apply_pantry_transaction_balance();

CREATE FUNCTION prevent_pantry_transaction_mutation()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    RAISE EXCEPTION 'Pantry transactions are immutable; record a correcting adjustment';
END;
$$;

CREATE TRIGGER pantry_transactions_immutable
BEFORE UPDATE OR DELETE ON pantry_transactions
FOR EACH ROW
EXECUTE FUNCTION prevent_pantry_transaction_mutation();

CREATE FUNCTION validate_pantry_transaction_source()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
DECLARE
    v_batch_user_id BIGINT;
    v_source_user_id BIGINT;
    v_source_ingredient_id BIGINT;
    v_source_purchased BOOLEAN;
BEGIN
    SELECT pantry_item.user_id
    INTO v_batch_user_id
    FROM pantry_batches AS batch
    JOIN pantry_items AS pantry_item ON pantry_item.id = batch.pantry_item_id
    WHERE batch.id = NEW.pantry_batch_id
      AND batch.ingredient_id = NEW.ingredient_id;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Pantry batch % does not match ingredient %',
            NEW.pantry_batch_id, NEW.ingredient_id;
    END IF;

    IF NEW.related_planned_meal_id IS NOT NULL THEN
        SELECT plan.user_id
        INTO v_source_user_id
        FROM planned_meals AS meal
        JOIN meal_plans AS plan ON plan.id = meal.meal_plan_id
        WHERE meal.id = NEW.related_planned_meal_id;

        IF NOT FOUND OR v_source_user_id <> v_batch_user_id
           OR NEW.transaction_type <> 'consumption'
           OR NOT EXISTS (
               SELECT 1
               FROM planned_meal_ingredients AS requirement
               WHERE requirement.planned_meal_id = NEW.related_planned_meal_id
                 AND requirement.ingredient_id = NEW.ingredient_id
           ) THEN
            RAISE EXCEPTION 'Planned meal is not a valid source for this transaction';
        END IF;
    END IF;

    IF NEW.shopping_trip_item_id IS NOT NULL THEN
        SELECT list.user_id, trip_item.ingredient_id, trip_item.is_purchased
        INTO v_source_user_id, v_source_ingredient_id, v_source_purchased
        FROM shopping_trip_items AS trip_item
        JOIN shopping_trips AS trip ON trip.id = trip_item.shopping_trip_id
        JOIN shopping_lists AS list ON list.id = trip.shopping_list_id
        WHERE trip_item.id = NEW.shopping_trip_item_id;

        IF NOT FOUND OR v_source_user_id <> v_batch_user_id
           OR v_source_ingredient_id <> NEW.ingredient_id
           OR NOT v_source_purchased
           OR NEW.transaction_type <> 'purchase' THEN
            RAISE EXCEPTION 'Shopping trip item is not a valid purchase source';
        END IF;
    ELSIF NEW.transaction_type = 'purchase' THEN
        RAISE EXCEPTION 'Purchase transactions must reference a purchased trip item';
    END IF;

    RETURN NEW;
END;
$$;

CREATE TRIGGER pantry_transactions_validate_source
BEFORE INSERT ON pantry_transactions
FOR EACH ROW
EXECUTE FUNCTION validate_pantry_transaction_source();

CREATE FUNCTION validate_food_waste_transaction()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM pantry_transactions
        WHERE id = NEW.pantry_transaction_id
          AND transaction_type = 'waste'
    ) THEN
        RAISE EXCEPTION 'Food waste log must reference a waste transaction';
    END IF;

    RETURN NEW;
END;
$$;

CREATE TRIGGER food_waste_logs_validate_transaction
BEFORE INSERT OR UPDATE ON food_waste_logs
FOR EACH ROW
EXECUTE FUNCTION validate_food_waste_transaction();

CREATE FUNCTION validate_planned_meal_recipe_visibility()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
DECLARE
    v_user_id BIGINT;
    v_recipe_user_id BIGINT;
    v_is_public BOOLEAN;
BEGIN
    SELECT user_id INTO v_user_id
    FROM meal_plans
    WHERE id = NEW.meal_plan_id;

    SELECT user_id, is_public
    INTO v_recipe_user_id, v_is_public
    FROM recipes
    WHERE id = NEW.recipe_id;

    IF NOT FOUND OR (v_recipe_user_id IS NOT NULL AND v_recipe_user_id <> v_user_id
                     AND NOT v_is_public) THEN
        RAISE EXCEPTION 'Recipe is not available to the owner of the meal plan';
    END IF;

    RETURN NEW;
END;
$$;

CREATE TRIGGER planned_meals_validate_recipe_visibility
BEFORE INSERT OR UPDATE OF meal_plan_id, recipe_id ON planned_meals
FOR EACH ROW
EXECUTE FUNCTION validate_planned_meal_recipe_visibility();

CREATE FUNCTION set_updated_at()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$;

CREATE TRIGGER users_set_updated_at
BEFORE UPDATE ON users
FOR EACH ROW
EXECUTE FUNCTION set_updated_at();

CREATE TRIGGER recipes_set_updated_at
BEFORE UPDATE ON recipes
FOR EACH ROW
EXECUTE FUNCTION set_updated_at();

CREATE TRIGGER meal_plans_set_updated_at
BEFORE UPDATE ON meal_plans
FOR EACH ROW
EXECUTE FUNCTION set_updated_at();

CREATE TRIGGER shopping_lists_set_updated_at
BEFORE UPDATE ON shopping_lists
FOR EACH ROW
EXECUTE FUNCTION set_updated_at();

CREATE FUNCTION consume_planned_meal(p_planned_meal_id BIGINT)
RETURNS VOID
LANGUAGE plpgsql
AS $$
DECLARE
    v_user_id BIGINT;
    v_status VARCHAR(20);
    v_requirement RECORD;
    v_batch RECORD;
    v_remaining NUMERIC(12, 3);
    v_quantity_to_take NUMERIC(12, 3);
BEGIN
    SELECT mp.user_id, pm.status
    INTO v_user_id, v_status
    FROM planned_meals AS pm
    JOIN meal_plans AS mp ON mp.id = pm.meal_plan_id
    WHERE pm.id = p_planned_meal_id
    FOR UPDATE OF pm;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Planned meal % does not exist', p_planned_meal_id;
    END IF;
    IF v_status <> 'planned' THEN
        RAISE EXCEPTION 'Planned meal % is not in planned status', p_planned_meal_id;
    END IF;

    FOR v_requirement IN
        SELECT ingredient_id, required_quantity
        FROM planned_meal_ingredients
        WHERE planned_meal_id = p_planned_meal_id
        ORDER BY ingredient_id
    LOOP
        v_remaining := v_requirement.required_quantity;

        FOR v_batch IN
            SELECT pb.id, pb.remaining_quantity
            FROM pantry_items AS pi
            JOIN pantry_batches AS pb ON pb.pantry_item_id = pi.id
            WHERE pi.user_id = v_user_id
              AND pi.ingredient_id = v_requirement.ingredient_id
              AND pb.remaining_quantity > 0
              AND (pb.expiration_date IS NULL OR pb.expiration_date >= CURRENT_DATE)
            ORDER BY pb.expiration_date NULLS LAST, pb.purchase_date, pb.id
            FOR UPDATE OF pb
        LOOP
            EXIT WHEN v_remaining <= 0;
            v_quantity_to_take := LEAST(v_remaining, v_batch.remaining_quantity);

            INSERT INTO pantry_transactions (
                pantry_batch_id,
                ingredient_id,
                transaction_type,
                quantity_delta,
                related_planned_meal_id
            ) VALUES (
                v_batch.id,
                v_requirement.ingredient_id,
                'consumption',
                -v_quantity_to_take,
                p_planned_meal_id
            );

            v_remaining := v_remaining - v_quantity_to_take;
        END LOOP;

        IF v_remaining > 0 THEN
            RAISE EXCEPTION 'Insufficient non-expired stock for ingredient %',
                v_requirement.ingredient_id;
        END IF;
    END LOOP;

    UPDATE planned_meals
    SET status = 'prepared', prepared_at = CURRENT_TIMESTAMP
    WHERE id = p_planned_meal_id;
END;
$$;

COMMIT;
