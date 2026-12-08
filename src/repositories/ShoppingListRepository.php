<?php

declare(strict_types=1);

namespace App\repositories;

use App\models\ShoppingList;

/** @extends AbstractRepository<ShoppingList> */
final class ShoppingListRepository extends AbstractRepository
{
    protected const TABLE = 'shopping_lists';
    protected const MODEL = ShoppingList::class;
}
