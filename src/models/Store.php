<?php

declare(strict_types=1);

namespace App\models;

final class Store
{
    public function __construct(
        public string $name,
        public ?int $id = null,
        public ?string $website = null,
    ) {
    }
}
