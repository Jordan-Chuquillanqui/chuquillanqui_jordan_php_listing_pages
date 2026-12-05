<?php

declare(strict_types=1);

require_once __DIR__ . '/../database.php';

function getGenresByBookId(int $bookId)
{
    if ($bookId < 1) {
        return null;
    }

    $queryResult = query(
        'SELECT genres.name FROM genres INNER JOIN books_genres ON genres.id = books_genres.genre_id WHERE books_genres.book_id = ?;',
        [$bookId]
    );

    if (!$queryResult) {
        return null;
    }

    return $queryResult;
}