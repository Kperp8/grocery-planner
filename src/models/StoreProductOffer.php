<?php

declare(strict_types=1);

namespace App\models;

final class StoreProductOffer
{
    public function __construct(
        public int $storeLocationId,
        public int $storeProductId,
        public string $price,
        public string $currency,
        public ?int $id = null,
        public ?string $validFrom = null,
        public ?string $validTo = null,
    ) {
    }
}
