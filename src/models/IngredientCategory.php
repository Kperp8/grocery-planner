<?php

declare(strict_types=1);

namespace App\models;

final class IngredientCategory
{
    public function __construct(
        public string $code,
        public string $name,
    ) {
    }
}
