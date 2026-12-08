<?php

declare(strict_types=1);

namespace App\repositories;

use App\models\PantryBatch;
use InvalidArgumentException;

/** @extends AbstractRepository<PantryBatch> */
final class PantryBatchRepository extends AbstractRepository
{
    protected const TABLE = 'pantry_batches';
    protected const MODEL = PantryBatch::class;
    protected const DEFAULT_ON_INSERT = ['purchase_date'];
    protected const READ_ONLY_COLUMNS = ['remaining_quantity'];

    protected function insertValues(object $model, array $values): array
    {
        if (!$model instanceof PantryBatch || !preg_match('/^\+?0+(?:\.0+)?$/D', $model->remainingQuantity)) {
            throw new InvalidArgumentException('Nowa partia musi mieć zerowe saldo; zapisz ruch spiżarni.');
        }

        return $values;
    }

    protected function updateCondition(object $model, string $where, array $parameters): array
    {
        if (!$model instanceof PantryBatch) {
            throw new InvalidArgumentException('Nieprawidłowy typ modelu.');
        }
        $parameters['original_remaining_quantity'] = $model->remainingQuantity;

        return [$where . ' AND remaining_quantity = :original_remaining_quantity', $parameters];
    }
}
