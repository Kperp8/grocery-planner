<?php

declare(strict_types=1);

namespace App\models;

final class Recipe
{
    public function __construct(
        public string $name,
        public string $category,
        public int $preparationTimeMinutes,
        public int $servings,
        public ?string $description = null,
        public ?int $id = null,
    ) {
    }
}
