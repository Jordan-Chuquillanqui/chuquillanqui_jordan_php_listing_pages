<?php

declare(strict_types=1);

require_once __DIR__ . '/../database.php';

function getAllBooks()
{
    return query('SELECT * FROM books;');
}

function getBookById(int $id)
{
    if ($id < 1) {
        return null;
    }

    $queryResult = query('SELECT * FROM books WHERE id = ?;', [$id]);
    if (!$queryResult) {
        return null;
    }

    return mysqli_fetch_assoc($queryResult);
}