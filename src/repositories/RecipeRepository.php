<?php

declare(strict_types=1);

namespace App\repositories;

use App\models\Recipe;

/** @extends AbstractRepository<Recipe> */
final class RecipeRepository extends AbstractRepository
{
    protected const TABLE = 'recipes';
    protected const MODEL = Recipe::class;

    protected function readCondition(): string
    {
        return 'is_public = TRUE';
    }

    protected function readOrder(): string
    {
        return 'created_at DESC';
    }
}
