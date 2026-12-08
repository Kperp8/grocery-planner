<?php

declare(strict_types=1);

namespace App\repositories;

use App\models\ShoppingTripItem;

/** @extends AbstractRepository<ShoppingTripItem> */
final class ShoppingTripItemRepository extends AbstractRepository
{
    protected const TABLE = 'shopping_trip_items';
    protected const MODEL = ShoppingTripItem::class;
}
