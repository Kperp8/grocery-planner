<?php

declare(strict_types=1);

namespace App\repositories;

use App\models\PantryItem;

/** @extends AbstractRepository<PantryItem> */
final class PantryItemRepository extends AbstractRepository
{
    protected const TABLE = 'pantry_items';
    protected const MODEL = PantryItem::class;
}
