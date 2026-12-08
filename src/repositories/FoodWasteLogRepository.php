<?php

declare(strict_types=1);

namespace App\repositories;

use App\models\FoodWasteLog;

/** @extends AbstractRepository<FoodWasteLog> */
final class FoodWasteLogRepository extends AbstractRepository
{
    protected const TABLE = 'food_waste_logs';
    protected const MODEL = FoodWasteLog::class;
}
