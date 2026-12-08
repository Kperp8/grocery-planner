<?php

declare(strict_types=1);

namespace App\models;

final class RecipeTagAssignment
{
    public function __construct(
        public int $recipeId,
        public int $tagId,
    ) {
    }
}
