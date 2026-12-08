<?php

declare(strict_types=1);

namespace App\repositories;

use App\models\DietaryRestriction;

/** @extends AbstractRepository<DietaryRestriction> */
final class DietaryRestrictionRepository extends AbstractRepository
{
    protected const TABLE = 'dietary_restrictions';
    protected const MODEL = DietaryRestriction::class;
    protected const PRIMARY_KEY = ['code'];
}
