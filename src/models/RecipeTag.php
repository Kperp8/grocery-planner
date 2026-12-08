<?php

declare(strict_types=1);

namespace App\models;

final class RecipeTag
{
    public function __construct(
        public string $name,
        public ?int $id = null,
    ) {
    }
}
