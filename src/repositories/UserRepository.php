<?php

declare(strict_types=1);

namespace App\repositories;

use App\models\User;

/** @extends AbstractRepository<User> */
final class UserRepository extends AbstractRepository
{
    protected const TABLE = 'users';
    protected const MODEL = User::class;
}
