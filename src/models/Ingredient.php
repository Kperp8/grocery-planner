<?php

declare(strict_types=1);

namespace App\models;

final class Ingredient
{
    public function __construct(
        public string $defaultUnitCode,
        public string $name,
        public ?int $id = null,
        public ?string $categoryCode = null,
        public ?string $description = null,
        public ?string $caloriesPer100g = null,
        public ?string $proteinPer100g = null,
        public ?string $carbohydratesPer100g = null,
        public ?string $fatPer100g = null,
        public ?string $fiberPer100g = null,
        public ?string $createdAt = null,
    ) {
    }
}
