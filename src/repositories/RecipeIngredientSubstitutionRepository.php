<?php

declare(strict_types=1);

namespace App\repositories;

use App\models\RecipeIngredientSubstitution;

/** @extends AbstractRepository<RecipeIngredientSubstitution> */
final class RecipeIngredientSubstitutionRepository extends AbstractRepository
{
    protected const TABLE = 'recipe_ingredient_substitutions';
    protected const MODEL = RecipeIngredientSubstitution::class;
    protected const PRIMARY_KEY = ['recipe_ingredient_id', 'substitute_ingredient_id'];
}
