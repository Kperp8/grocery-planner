<?php

declare(strict_types=1);

namespace App\repositories;

use App\models\RecipeIngredient;

/** @extends AbstractRepository<RecipeIngredient> */
final class RecipeIngredientRepository extends AbstractRepository
{
    protected const TABLE = 'recipe_ingredients';
    protected const MODEL = RecipeIngredient::class;
}
