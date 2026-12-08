<?php

declare(strict_types=1);

namespace App\repositories;

use App\models\RecipeStep;

/** @extends AbstractRepository<RecipeStep> */
final class RecipeStepRepository extends AbstractRepository
{
    protected const TABLE = 'recipe_steps';
    protected const MODEL = RecipeStep::class;
}
