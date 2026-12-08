<?php

declare(strict_types=1);

namespace App\repositories;

use App\models\StoreProductOffer;

/** @extends AbstractRepository<StoreProductOffer> */
final class StoreProductOfferRepository extends AbstractRepository
{
    protected const TABLE = 'store_product_offers';
    protected const MODEL = StoreProductOffer::class;
    protected const DEFAULT_ON_INSERT = ['valid_from'];
}
