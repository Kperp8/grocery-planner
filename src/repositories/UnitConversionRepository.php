<?php

declare(strict_types=1);

namespace App\repositories;

use App\models\UnitConversion;

/** @extends AbstractRepository<UnitConversion> */
final class UnitConversionRepository extends AbstractRepository
{
    protected const TABLE = 'unit_conversions';
    protected const MODEL = UnitConversion::class;
}
