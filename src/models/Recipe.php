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
        public ?int $userId = null,
        public int $cookingTimeMinutes = 0,
        public string $difficulty = 'medium',
        public ?string $imageUrl = null,
        public bool $isPublic = true,
        public ?string $createdAt = null,
        public ?string $updatedAt = null,
    ) {
    }
}
