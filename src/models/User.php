<?php

declare(strict_types=1);

namespace App\models;

final class User
{
    public function __construct(
        public string $firstName,
        public string $lastName,
        public string $email,
        public string $passwordHash,
        public ?int $id = null,
        public ?string $createdAt = null,
        public ?string $updatedAt = null,
    ) {
    }
}
