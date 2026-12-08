<?php

declare(strict_types=1);

namespace App\models;

final class ShoppingTripItem
{
    public function __construct(
        public int $shoppingTripId,
        public int $shoppingListId,
        public int $shoppingListItemId,
        public int $ingredientId,
        public int $storeLocationId,
        public int $storeProductId,
        public string $packageQuantity,
        public string $packageUnitCode,
        public ?int $id = null,
        public ?int $storeProductOfferId = null,
        public int $plannedPackageCount = 0,
        public int $purchasedPackageCount = 0,
        public ?string $unitPrice = null,
        public ?string $currency = null,
        public bool $isPurchased = false,
    ) {
    }
}
