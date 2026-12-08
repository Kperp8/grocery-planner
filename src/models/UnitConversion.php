<?php

declare(strict_types=1);

namespace App\models;

final class UnitConversion
{
    public function __construct(
        public string $fromUnitCode,
        public string $toUnitCode,
        public string $conversionFactor,
        public ?int $id = null,
        public ?int $ingredientId = null,
    ) {
    }
}
