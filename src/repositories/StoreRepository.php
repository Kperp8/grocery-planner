<?php

declare(strict_types=1);

namespace App\repositories;

use App\models\Store;

/** @extends AbstractRepository<Store> */
final class StoreRepository extends AbstractRepository
{
    protected const TABLE = 'stores';
    protected const MODEL = Store::class;
}
