<?php

declare(strict_types=1);

namespace App\models;

final class PantryItem
{
    public function __construct(
        public int $userId,
        public int $ingredientId,
        public ?int $id = null,
        public ?string $createdAt = null,
    ) {
    }
}
