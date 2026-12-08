<?php

declare(strict_types=1);

namespace App\models;

final class ShoppingList
{
    public function __construct(
        public int $userId,
        public string $name,
        public ?int $id = null,
        public ?int $mealPlanId = null,
        public string $status = 'open',
        public ?string $createdAt = null,
        public ?string $updatedAt = null,
    ) {
    }
}
