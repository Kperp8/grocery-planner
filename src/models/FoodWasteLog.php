<?php

declare(strict_types=1);

namespace App\models;

final class FoodWasteLog
{
    public function __construct(
        public int $pantryTransactionId,
        public string $reason,
        public ?int $id = null,
        public ?string $estimatedValue = null,
        public ?string $createdAt = null,
    ) {
    }
}
