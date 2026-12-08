<?php

declare(strict_types=1);

namespace App\repositories;

use App\models\RecipeDietaryAttribute;

/** @extends AbstractRepository<RecipeDietaryAttribute> */
final class RecipeDietaryAttributeRepository extends AbstractRepository
{
    protected const TABLE = 'recipe_dietary_attributes';
    protected const MODEL = RecipeDietaryAttribute::class;
    protected const PRIMARY_KEY = ['recipe_id', 'restriction_code'];
}
