<?php

declare(strict_types=1);

namespace App\repositories;

use App\models\ShoppingTrip;

/** @extends AbstractRepository<ShoppingTrip> */
final class ShoppingTripRepository extends AbstractRepository
{
    protected const TABLE = 'shopping_trips';
    protected const MODEL = ShoppingTrip::class;
}
