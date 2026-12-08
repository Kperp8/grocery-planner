<?php

declare(strict_types=1);

namespace App\repositories;

use App\models\Unit;

/** @extends AbstractRepository<Unit> */
final class UnitRepository extends AbstractRepository
{
    protected const TABLE = 'units';
    protected const MODEL = Unit::class;
    protected const PRIMARY_KEY = ['code'];
}
