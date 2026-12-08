<?php

declare(strict_types=1);

namespace App\models;

final class PlannedMeal
{
    public function __construct(
        public int $mealPlanId,
        public int $recipeId,
        public string $mealTypeCode,
        public string $plannedDate,
        public int $servings,
        public ?int $id = null,
        public string $status = 'planned',
        public ?string $preparedAt = null,
        public ?string $createdAt = null,
    ) {
    }
}
