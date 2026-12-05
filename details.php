<?php

require_once __DIR__ . '/includes/scripts/entities/books.php';
require_once __DIR__ . '/includes/scripts/entities/genres.php';
require_once __DIR__ . '/includes/scripts/helpers.php';

$id   = array_key_exists('id', $_GET) ? intval($_GET['id']) : null;
$book = $id !== null ? getBookById($id) : null;

if (!$book) {
    throwEntityNotFoundError();
    exit;
}

$genresResult = getGenresByBookId($book['id']);

?>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link rel="stylesheet" type="text/css" href="css/main.css">
        <title>Book Catalog - <?php echo $book['title']; ?></title>
    </head>
    <body>
        <header>
            <h1><?php echo $book['title']; ?></h1>
        </header>
        <main>
            <article>
                <?php if ($book['image_url']): ?>
                    <img
                        src="<?php echo $book['image_url']; ?>"
                        alt="Full cover of <?php echo $book['title']; ?>"
                    >
                <?php endif; ?>
                <h2>Author</h2>
                <p><?php echo $book['author']; ?></p>
                <h2>Genres</h2>
                <ul aria-label="Book genres">
                    <?php while ($genre = mysqli_fetch_assoc($genresResult)) { ?>
                    <li><?php echo $genre['name']; ?></li>
                    <?php } ?>
                </ul>
                <h2>Synopsis</h2>
                <p><?php echo $book['synopsis']; ?></p>
            </article>
        </main>
        <footer>
            <a href="index.php">Home</a>
        </footer>
    </body>
</html>