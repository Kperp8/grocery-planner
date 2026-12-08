<?php

declare(strict_types=1);

namespace App\models;

final class RecipeStep
{
    public function __construct(
        public int $recipeId,
        public int $stepNumber,
        public string $instruction,
        public ?int $id = null,
        public ?int $durationMinutes = null,
    ) {
    }
}
