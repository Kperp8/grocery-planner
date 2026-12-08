<?php

declare(strict_types=1);

namespace App\repositories;

use App\models\PlannedMeal;

/** @extends AbstractRepository<PlannedMeal> */
final class PlannedMealRepository extends AbstractRepository
{
    protected const TABLE = 'planned_meals';
    protected const MODEL = PlannedMeal::class;

    public function consume(int $id): void
    {
        $this->execute('SELECT consume_planned_meal(:id)', ['id' => $id]);
    }
}
