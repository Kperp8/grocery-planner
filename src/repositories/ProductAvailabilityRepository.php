<?php

declare(strict_types=1);

namespace App\repositories;

use App\models\ProductAvailability;

/** @extends AbstractRepository<ProductAvailability> */
final class ProductAvailabilityRepository extends AbstractRepository
{
    protected const TABLE = 'product_availability';
    protected const MODEL = ProductAvailability::class;
    protected const DEFAULT_ON_INSERT = ['checked_at'];
}
