<?php

declare(strict_types=1);

namespace App\repositories;

use App\models\ShoppingListItemAllocation;

/** @extends AbstractRepository<ShoppingListItemAllocation> */
final class ShoppingListItemAllocationRepository extends AbstractRepository
{
    protected const TABLE = 'shopping_list_item_allocations';
    protected const MODEL = ShoppingListItemAllocation::class;
}
