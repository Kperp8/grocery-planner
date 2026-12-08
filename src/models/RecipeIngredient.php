<?php

declare(strict_types=1);

namespace App\models;

final class RecipeIngredient
{
    public function __construct(
        public int $recipeId,
        public int $ingredientId,
        public string $quantity,
        public string $unitCode,
        public ?int $id = null,
        public bool $isOptional = false,
        public ?string $notes = null,
    ) {
    }
}
