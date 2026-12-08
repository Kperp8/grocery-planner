<?php

declare(strict_types=1);

namespace App\models;

final class PantryBatch
{
    public function __construct(
        public int $pantryItemId,
        public int $ingredientId,
        public ?int $id = null,
        public ?int $storeProductId = null,
        public string $remainingQuantity = '0',
        public ?string $purchaseDate = null,
        public ?string $expirationDate = null,
        public string $storageLocation = 'pantry',
        public ?string $createdAt = null,
    ) {
    }
}
