<?php

declare(strict_types=1);

namespace App\models;

final class MealPlan
{
    public function __construct(
        public int $userId,
        public string $name,
        public string $startDate,
        public string $endDate,
        public int $servings,
        public ?int $id = null,
        public ?string $budget = null,
        public string $status = 'draft',
        public ?string $createdAt = null,
        public ?string $updatedAt = null,
    ) {
    }
}
