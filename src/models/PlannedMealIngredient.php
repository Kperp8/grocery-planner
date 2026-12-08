<?php

declare(strict_types=1);

namespace App\models;

final class PlannedMealIngredient
{
    public function __construct(
        public int $plannedMealId,
        public int $ingredientId,
        public string $requiredQuantity,
        public ?int $id = null,
        public ?int $recipeIngredientId = null,
    ) {
    }
}
