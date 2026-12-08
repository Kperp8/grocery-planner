<?php

declare(strict_types=1);

namespace App\repositories;

use App\models\Ingredient;

/** @extends AbstractRepository<Ingredient> */
final class IngredientRepository extends AbstractRepository
{
    protected const TABLE = 'ingredients';
    protected const MODEL = Ingredient::class;
}
