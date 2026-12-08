<?php

declare(strict_types=1);

namespace App\repositories;

use App\models\StoreProduct;

/** @extends AbstractRepository<StoreProduct> */
final class StoreProductRepository extends AbstractRepository
{
    protected const TABLE = 'store_products';
    protected const MODEL = StoreProduct::class;
}
