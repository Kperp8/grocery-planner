<?php

declare(strict_types=1);

namespace App\models;

final class RecipeDietaryAttribute
{
    public function __construct(
        public int $recipeId,
        public string $restrictionCode,
        public bool $isSuitable,
        public bool $isVerified = false,
        public ?string $notes = null,
    ) {
    }
}
