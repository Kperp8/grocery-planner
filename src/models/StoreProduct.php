<?php

declare(strict_types=1);

namespace App\models;

final class StoreProduct
{
    public function __construct(
        public int $ingredientId,
        public string $name,
        public string $packageQuantity,
        public string $packageUnitCode,
        public ?int $id = null,
        public ?string $brand = null,
        public ?string $barcode = null,
        public bool $isActive = true,
    ) {
    }
}
