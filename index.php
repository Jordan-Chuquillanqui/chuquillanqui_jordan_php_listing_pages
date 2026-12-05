<?php

require_once __DIR__ . '/includes/scripts/entities/books.php';

$queryResult = getAllBooks();

?>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link rel="stylesheet" type="text/css" href="css/main.css">
        <title>Book Catalog</title>
    </head>
    <body>
        <header>
            <h1>Book Catalog</h1>
        </header>
        <main>
            <h2>Books</h2>
            <ul aria-label="Book list">
                <?php while ($book = mysqli_fetch_array($queryResult)): ?>
                <li>
                    <article>
                        <?php if ($book['image_url']): ?>
                            <img
                                src="<?php echo $book['image_url']; ?>"
                                alt="Book cover of <?php echo $book['title']; ?>"
                            >
                        <?php endif; ?>
                        <h3>
                            <a href="details.php?id=<?php echo $book['id']; ?>">
                                <?php echo $book['title']; ?>
                            </a>
                        </h3>
                        <p><?php echo $book['author']; ?></p>
                        <p><?php echo $book['description']; ?></p>
                    </article>
                </li>
                <?php endwhile; ?>
            </ul>
        </main>
        <footer>
        </footer>
    </body>
</html>