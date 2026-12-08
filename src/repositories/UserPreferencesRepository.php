<?php

declare(strict_types=1);

namespace App\repositories;

use App\models\UserPreferences;

/** @extends AbstractRepository<UserPreferences> */
final class UserPreferencesRepository extends AbstractRepository
{
    protected const TABLE = 'user_preferences';
    protected const MODEL = UserPreferences::class;
    protected const PRIMARY_KEY = ['user_id'];
}
