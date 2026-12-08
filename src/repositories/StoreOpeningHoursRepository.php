<?php

declare(strict_types=1);

namespace App\repositories;

use App\models\StoreOpeningHours;

/** @extends AbstractRepository<StoreOpeningHours> */
final class StoreOpeningHoursRepository extends AbstractRepository
{
    protected const TABLE = 'store_opening_hours';
    protected const MODEL = StoreOpeningHours::class;
}
