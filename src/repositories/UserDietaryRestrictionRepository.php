<?php

declare(strict_types=1);

namespace App\repositories;

use App\models\UserDietaryRestriction;

/** @extends AbstractRepository<UserDietaryRestriction> */
final class UserDietaryRestrictionRepository extends AbstractRepository
{
    protected const TABLE = 'user_dietary_restrictions';
    protected const MODEL = UserDietaryRestriction::class;
    protected const PRIMARY_KEY = ['user_id', 'restriction_code'];
}
