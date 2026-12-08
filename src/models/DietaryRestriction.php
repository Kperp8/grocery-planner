<?php

declare(strict_types=1);

namespace App\models;

final class DietaryRestriction
{
    public function __construct(
        public string $code,
        public string $name,
        public string $restrictionKind,
        public ?string $description = null,
    ) {
    }
}
