<?php

declare(strict_types=1);

namespace App\models;

final class StoreOpeningHours
{
    public function __construct(
        public int $storeLocationId,
        public int $dayOfWeek,
        public string $openTime,
        public string $closeTime,
        public ?int $id = null,
    ) {
    }
}
