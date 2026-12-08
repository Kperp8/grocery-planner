<?php

declare(strict_types=1);

namespace App\repositories;

use App\models\PantryTransaction;

/** @extends AbstractRepository<PantryTransaction> */
final class PantryTransactionRepository extends AbstractRepository
{
    protected const TABLE = 'pantry_transactions';
    protected const MODEL = PantryTransaction::class;
    protected const IMMUTABLE = true;
}
