<?php

declare(strict_types=1);

namespace App\models;

final class ShoppingListItem
{
    public function __construct(
        public int $shoppingListId,
        public int $ingredientId,
        public string $requiredQuantity,
        public ?int $id = null,
        public string $pantryQuantity = '0',
        public ?string $quantityToBuy = null,
        public bool $isPurchased = false,
    ) {
    }
}
