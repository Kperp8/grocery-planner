<?php

declare(strict_types=1);

namespace App\models;

final class Unit
{
    public function __construct(
        public string $code,
        public string $name,
        public string $abbreviation,
        public string $dimension,
    ) {
    }
}
