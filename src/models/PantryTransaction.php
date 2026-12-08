<?php

declare(strict_types=1);

namespace App\models;

final class PantryTransaction
{
    public function __construct(
        public int $pantryBatchId,
        public int $ingredientId,
        public string $transactionType,
        public string $quantityDelta,
        public ?int $id = null,
        public ?int $relatedPlannedMealId = null,
        public ?int $shoppingTripItemId = null,
        public ?string $idempotencyKey = null,
        public ?string $createdAt = null,
    ) {
    }
}
