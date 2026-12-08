<?php

declare(strict_types=1);

namespace App\repositories;

use App\models\RecipeTag;

/** @extends AbstractRepository<RecipeTag> */
final class RecipeTagRepository extends AbstractRepository
{
    protected const TABLE = 'recipe_tags';
    protected const MODEL = RecipeTag::class;
}
