<?php

declare(strict_types=1);

namespace App\repositories;

use App\models\RecipeTagAssignment;

/** @extends AbstractRepository<RecipeTagAssignment> */
final class RecipeTagAssignmentRepository extends AbstractRepository
{
    protected const TABLE = 'recipe_tag_assignments';
    protected const MODEL = RecipeTagAssignment::class;
    protected const PRIMARY_KEY = ['recipe_id', 'tag_id'];
}
