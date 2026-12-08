<?php

declare(strict_types=1);

namespace App\repositories;

use App\models\MealPlan;

/** @extends AbstractRepository<MealPlan> */
final class MealPlanRepository extends AbstractRepository
{
    protected const TABLE = 'meal_plans';
    protected const MODEL = MealPlan::class;
}
