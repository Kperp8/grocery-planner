<?php

declare(strict_types=1);

namespace App\models;

final class RecipeIngredientSubstitution
{
    public function __construct(
        public int $recipeIngredientId,
        public int $substituteIngredientId,
        public string $substitutionRatio,
        public ?string $notes = null,
    ) {
    }
}
