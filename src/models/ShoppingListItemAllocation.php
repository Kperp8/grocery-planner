<?php

declare(strict_types=1);

namespace App\models;

final class ShoppingListItemAllocation
{
    public function __construct(
        public int $shoppingListItemId,
        public int $ingredientId,
        public int $storeProductOfferId,
        public int $storeProductId,
        public int $packageCount,
        public string $estimatedUnitPrice,
        public string $currency,
        public ?int $id = null,
        public ?string $createdAt = null,
    ) {
    }
}
