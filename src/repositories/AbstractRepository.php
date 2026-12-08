<?php

declare(strict_types=1);

namespace App\repositories;

use InvalidArgumentException;
use PDO;
use PDOStatement;
use ReflectionClass;
use RuntimeException;

/**
 * @template T of object
 */
abstract class AbstractRepository
{
    protected const TABLE = '';
    protected const MODEL = '';
    protected const PRIMARY_KEY = ['id'];
    protected const GENERATED_COLUMNS = ['id', 'created_at', 'updated_at'];
    protected const DEFAULT_ON_INSERT = [];
    protected const READ_ONLY_COLUMNS = [];
    protected const IMMUTABLE = false;

    public function __construct(protected PDO $database)
    {
    }

    /** @return list<T> */
    public function findAll(): array
    {
        $sql = 'SELECT * FROM ' . static::TABLE;
        if ($this->readCondition() !== '') {
            $sql .= ' WHERE ' . $this->readCondition();
        }
        if ($this->readOrder() !== '') {
            $sql .= ' ORDER BY ' . $this->readOrder();
        }

        $rows = $this->database->query($sql)->fetchAll(PDO::FETCH_ASSOC);

        return array_map(fn (array $row): object => $this->hydrate($row), $rows);
    }

    /** @param int|string|array<string, int|string> $key
     *  @return T|null
     */
    public function find(int|string|array $key): ?object
    {
        [$where, $parameters] = $this->keyCondition($key);
        if ($this->readCondition() !== '') {
            $where .= ' AND ' . $this->readCondition();
        }

        $statement = $this->execute('SELECT * FROM ' . static::TABLE . ' WHERE ' . $where, $parameters);
        $row = $statement->fetch(PDO::FETCH_ASSOC);

        return $row === false ? null : $this->hydrate($row);
    }

    /** @param T $model */
    public function save(object $model): void
    {
        $this->assertModel($model);
        $values = $this->values($model);
        foreach (static::GENERATED_COLUMNS as $column) {
            unset($values[$column]);
        }
        foreach (static::READ_ONLY_COLUMNS as $column) {
            unset($values[$column]);
        }
        foreach (static::DEFAULT_ON_INSERT as $column) {
            if ($values[$column] === null) {
                unset($values[$column]);
            }
        }
        $values = $this->insertValues($model, $values);

        if ($values === []) {
            $sql = 'INSERT INTO ' . static::TABLE . ' DEFAULT VALUES RETURNING *';
        } else {
            $columns = array_keys($values);
            $sql = 'INSERT INTO ' . static::TABLE . ' (' . implode(', ', $columns)
                . ') VALUES (:' . implode(', :', $columns) . ') RETURNING *';
        }
        $row = $this->execute($sql, $values)->fetch(PDO::FETCH_ASSOC);
        if ($row === false) {
            throw new RuntimeException('Nie udało się pobrać zapisanego rekordu.');
        }
        $this->copyRow($model, $row);
    }

    /** @param T $model */
    public function update(object $model): void
    {
        if (static::IMMUTABLE) {
            throw new RuntimeException('Nie można zmieniać niezmiennego dziennika.');
        }
        $this->assertModel($model);
        $values = $this->values($model);
        $key = [];
        foreach (static::PRIMARY_KEY as $column) {
            if ($values[$column] === null) {
                throw new InvalidArgumentException('Nie można zaktualizować rekordu bez klucza.');
            }
            $key[$column] = $values[$column];
            unset($values[$column]);
        }
        foreach (array_merge(static::GENERATED_COLUMNS, static::READ_ONLY_COLUMNS) as $column) {
            unset($values[$column]);
        }
        if ($values === []) {
            throw new RuntimeException('Rekord nie ma pól do aktualizacji.');
        }

        [$where, $parameters] = $this->keyCondition($key);
        [$where, $parameters] = $this->updateCondition($model, $where, $parameters);
        $assignments = [];
        foreach ($values as $column => $value) {
            $assignments[] = $column . ' = :value_' . $column;
            $parameters['value_' . $column] = $value;
        }
        $row = $this->execute(
            'UPDATE ' . static::TABLE . ' SET ' . implode(', ', $assignments)
            . ' WHERE ' . $where . ' RETURNING *',
            $parameters,
        )->fetch(PDO::FETCH_ASSOC);
        if ($row === false) {
            throw new RuntimeException('Nie znaleziono rekordu lub jego stan uległ zmianie.');
        }
        $this->copyRow($model, $row);
    }

    /** @param int|string|array<string, int|string> $key */
    public function delete(int|string|array $key): void
    {
        if (static::IMMUTABLE) {
            throw new RuntimeException('Nie można usuwać wpisów niezmiennego dziennika.');
        }
        [$where, $parameters] = $this->keyCondition($key);
        $statement = $this->execute('DELETE FROM ' . static::TABLE . ' WHERE ' . $where, $parameters);
        if ($statement->rowCount() !== 1) {
            throw new RuntimeException('Nie znaleziono rekordu do usunięcia.');
        }
    }

    protected function readCondition(): string
    {
        return '';
    }

    protected function readOrder(): string
    {
        return '';
    }

    /** @param array<string, mixed> $values
     *  @return array<string, mixed>
     */
    protected function insertValues(object $model, array $values): array
    {
        return $values;
    }

    /** @param array<string, mixed> $parameters
     *  @return array{string, array<string, mixed>}
     */
    protected function updateCondition(object $model, string $where, array $parameters): array
    {
        return [$where, $parameters];
    }

    /** @param array<string, mixed> $parameters */
    protected function execute(string $sql, array $parameters): PDOStatement
    {
        $statement = $this->database->prepare($sql);
        foreach ($parameters as $name => $value) {
            $type = match (true) {
                $value === null => PDO::PARAM_NULL,
                is_bool($value) => PDO::PARAM_BOOL,
                is_int($value) => PDO::PARAM_INT,
                default => PDO::PARAM_STR,
            };
            $statement->bindValue(':' . $name, $value, $type);
        }
        $statement->execute();

        return $statement;
    }

    private function assertModel(object $model): void
    {
        if (!$model instanceof (static::MODEL)) {
            throw new InvalidArgumentException('Nieprawidłowy typ modelu.');
        }
    }

    /** @return array<string, mixed> */
    private function values(object $model): array
    {
        $values = [];
        foreach (get_object_vars($model) as $property => $value) {
            $values[$this->columnName($property)] = $value;
        }

        return $values;
    }

    private function columnName(string $property): string
    {
        $column = strtolower((string) preg_replace('/[A-Z]/', '_$0', $property));

        return (string) preg_replace('/(?<=[a-z])(?=[0-9])/', '_', $column);
    }

    /** @param int|string|array<string, int|string> $key
     *  @return array{string, array<string, int|string>}
     */
    private function keyCondition(int|string|array $key): array
    {
        if (!is_array($key)) {
            if (count(static::PRIMARY_KEY) !== 1) {
                throw new InvalidArgumentException('Wymagany jest pełny klucz złożony.');
            }
            $key = [static::PRIMARY_KEY[0] => $key];
        }
        if (count($key) !== count(static::PRIMARY_KEY)
            || array_diff(static::PRIMARY_KEY, array_keys($key)) !== []) {
            throw new InvalidArgumentException('Nieprawidłowy klucz główny.');
        }

        $conditions = [];
        $parameters = [];
        foreach (static::PRIMARY_KEY as $column) {
            if (!is_int($key[$column]) && !is_string($key[$column])) {
                throw new InvalidArgumentException('Nieprawidłowa wartość klucza głównego.');
            }
            $conditions[] = $column . ' = :key_' . $column;
            $parameters['key_' . $column] = $key[$column];
        }

        return [implode(' AND ', $conditions), $parameters];
    }

    /** @param array<string, mixed> $row
     *  @return T
     */
    private function hydrate(array $row): object
    {
        $reflection = new ReflectionClass(static::MODEL);
        $model = $reflection->newInstanceWithoutConstructor();
        $this->copyRow($model, $row);

        return $model;
    }

    /** @param array<string, mixed> $row */
    private function copyRow(object $model, array $row): void
    {
        $reflection = new ReflectionClass($model);
        foreach ($reflection->getProperties() as $property) {
            $column = $this->columnName($property->getName());
            if (!array_key_exists($column, $row)) {
                throw new RuntimeException('Brak kolumny w wyniku zapytania: ' . $column);
            }
            $value = $row[$column];
            if ($value !== null) {
                $type = $property->getType();
                $value = match ($type->getName()) {
                    'int' => (int) $value,
                    'bool' => match ($value) {
                        true, 1, '1', 't', 'true' => true,
                        false, 0, '0', 'f', 'false' => false,
                        default => throw new RuntimeException('Nieprawidłowa wartość logiczna z bazy.'),
                    },
                    'string' => (string) $value,
                    default => throw new RuntimeException('Nieobsługiwany typ pola modelu.'),
                };
            }
            $property->setValue($model, $value);
        }
    }
}
