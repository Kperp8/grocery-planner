CREATE TABLE recipes (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    category VARCHAR(150) NOT NULL,
    preparation_time_minutes INTEGER NOT NULL,
    servings INTEGER NOT NULL,
    description TEXT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX recipes_category_idx ON recipes (category);
CREATE INDEX recipes_created_at_idx ON recipes (created_at DESC);
