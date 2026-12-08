<?php

declare(strict_types=1);

namespace App\models;

final class ProductAvailability
{
    public function __construct(
        public int $storeProductOfferId,
        public bool $isAvailable,
        public ?int $id = null,
        public ?string $availableQuantity = null,
        public ?string $checkedAt = null,
    ) {
    }
}
