<?php

declare(strict_types=1);

namespace App\models;

final class UserPreferences
{
    public function __construct(
        public int $userId,
        public ?string $maxBudget = null,
        public int $householdSize = 1,
        public ?int $preferredStoreLocationId = null,
        public bool $avoidFoodWaste = true,
        public ?string $updatedAt = null,
    ) {
    }
}
