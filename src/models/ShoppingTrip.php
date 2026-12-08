<?php

declare(strict_types=1);

namespace App\models;

final class ShoppingTrip
{
    public function __construct(
        public int $shoppingListId,
        public int $storeLocationId,
        public ?int $id = null,
        public ?string $plannedAt = null,
        public ?string $completedAt = null,
        public string $status = 'planned',
        public ?string $estimatedTotal = null,
        public ?string $currency = null,
        public ?string $createdAt = null,
    ) {
    }
}
