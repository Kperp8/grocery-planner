<?php

declare(strict_types=1);

namespace App\repositories;

use App\models\Recipe;
use InvalidArgumentException;
use PDO;
use RuntimeException;

final class RecipeRepository
{
    public function __construct(private PDO $database)
    {
    }

    /** @return list<Recipe> */
    public function findAll(): array
    {
        $statement = $this->database->query(
            'SELECT id, name, category, preparation_time_minutes, servings, description
             FROM recipes
             WHERE is_public = TRUE
             ORDER BY created_at DESC'
        );

        $recipes = [];
        foreach ($statement->fetchAll(PDO::FETCH_ASSOC) as $row) {
            $recipes[] = $this->mapRowToRecipe($row);
        }

        return $recipes;
    }

    public function find(int $id): ?Recipe
    {
        $statement = $this->database->prepare(
            'SELECT id, name, category, preparation_time_minutes, servings, description
             FROM recipes
             WHERE id = :id
               AND is_public = TRUE'
        );
        $statement->execute(['id' => $id]);

        $row = $statement->fetch(PDO::FETCH_ASSOC);

        return $row === false ? null : $this->mapRowToRecipe($row);
    }

    public function save(Recipe $recipe): void
    {
        $statement = $this->database->prepare(
            'INSERT INTO recipes (name, category, preparation_time_minutes, servings, description)
             VALUES (:name, :category, :preparation_time_minutes, :servings, :description)
             RETURNING id'
        );
        $statement->execute([
            'name' => $recipe->name,
            'category' => $recipe->category,
            'preparation_time_minutes' => $recipe->preparationTimeMinutes,
            'servings' => $recipe->servings,
            'description' => $recipe->description,
        ]);

        $id = $statement->fetchColumn();
        if ($id === false) {
            throw new RuntimeException('Nie udało się pobrać identyfikatora przepisu.');
        }

        $recipe->id = (int) $id;
    }

    public function update(Recipe $recipe): void
    {
        if ($recipe->id === null) {
            throw new InvalidArgumentException('Nie można zaktualizować przepisu bez id.');
        }

        $statement = $this->database->prepare(
            'UPDATE recipes
             SET name = :name,
                 category = :category,
                 preparation_time_minutes = :preparation_time_minutes,
                 servings = :servings,
                 description = :description,
                 updated_at = CURRENT_TIMESTAMP
             WHERE id = :id'
        );
        $statement->execute([
            'id' => $recipe->id,
            'name' => $recipe->name,
            'category' => $recipe->category,
            'preparation_time_minutes' => $recipe->preparationTimeMinutes,
            'servings' => $recipe->servings,
            'description' => $recipe->description,
        ]);
    }

    public function delete(int $id): void
    {
        $statement = $this->database->prepare(
            'DELETE FROM recipes WHERE id = :id'
        );
        $statement->execute(['id' => $id]);
    }

    /** @param array<string, mixed> $row */
    private function mapRowToRecipe(array $row): Recipe
    {
        return new Recipe(
            (string) $row['name'],
            (string) $row['category'],
            (int) $row['preparation_time_minutes'],
            (int) $row['servings'],
            $row['description'] === null ? null : (string) $row['description'],
            (int) $row['id'],
        );
    }
}
