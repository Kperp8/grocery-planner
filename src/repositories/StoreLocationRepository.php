<?php

declare(strict_types=1);

namespace App\repositories;

use App\models\StoreLocation;

/** @extends AbstractRepository<StoreLocation> */
final class StoreLocationRepository extends AbstractRepository
{
    protected const TABLE = 'store_locations';
    protected const MODEL = StoreLocation::class;
}
