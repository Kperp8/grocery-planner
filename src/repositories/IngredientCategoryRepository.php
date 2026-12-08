<?php

declare(strict_types=1);

namespace App\repositories;

use App\models\IngredientCategory;

/** @extends AbstractRepository<IngredientCategory> */
final class IngredientCategoryRepository extends AbstractRepository
{
    protected const TABLE = 'ingredient_categories';
    protected const MODEL = IngredientCategory::class;
    protected const PRIMARY_KEY = ['code'];
}
