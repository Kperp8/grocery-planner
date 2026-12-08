<?php

declare(strict_types=1);

namespace App\models;

final class UserDietaryRestriction
{
    public function __construct(
        public int $userId,
        public string $restrictionCode,
        public ?string $notes = null,
        public ?string $createdAt = null,
    ) {
    }
}
