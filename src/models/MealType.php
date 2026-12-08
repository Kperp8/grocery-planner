<?php

declare(strict_types=1);

namespace App\models;

final class MealType
{
    public function __construct(
        public string $code,
        public string $name,
    ) {
    }
}
