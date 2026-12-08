<?php

declare(strict_types=1);

namespace App\repositories;

use App\models\ShoppingListItem;

/** @extends AbstractRepository<ShoppingListItem> */
final class ShoppingListItemRepository extends AbstractRepository
{
    protected const TABLE = 'shopping_list_items';
    protected const MODEL = ShoppingListItem::class;
    protected const READ_ONLY_COLUMNS = ['quantity_to_buy'];
}
