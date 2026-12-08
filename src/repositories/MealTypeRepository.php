<?php

declare(strict_types=1);

namespace App\repositories;

use App\models\MealType;

/** @extends AbstractRepository<MealType> */
final class MealTypeRepository extends AbstractRepository
{
    protected const TABLE = 'meal_types';
    protected const MODEL = MealType::class;
    protected const PRIMARY_KEY = ['code'];
}
