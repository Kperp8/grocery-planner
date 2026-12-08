<?php

declare(strict_types=1);

namespace App\repositories;

use App\models\PlannedMealIngredient;

/** @extends AbstractRepository<PlannedMealIngredient> */
final class PlannedMealIngredientRepository extends AbstractRepository
{
    protected const TABLE = 'planned_meal_ingredients';
    protected const MODEL = PlannedMealIngredient::class;
}
