<?php

declare(strict_types=1);

namespace App\models;

final class StoreLocation
{
    public function __construct(
        public int $storeId,
        public string $name,
        public string $address,
        public string $city,
        public ?int $id = null,
        public ?string $postalCode = null,
        public ?string $latitude = null,
        public ?string $longitude = null,
        public bool $isActive = true,
    ) {
    }
}
