<?php

require_once 'includes/db_connect.php';


/*
* Get and Validate Book ID
*/

$id = filter_input(
    INPUT_GET,
    'id',
    FILTER_VALIDATE_INT
);

if (!$id) {
    die("Book not found.");
}

/*
* Get Book Information
*/

$bookSql = "SELECT * FROM books WHERE id = ?";

$stmt = $conn->prepare($bookSql);
$stmt->bind_param("i", $id);
$stmt->execute();

$result = $stmt->get_result();

$book = $result->fetch_assoc();

/* 
* Check if Book exists
*/

if (!$book) {
    die("Book not found.");
}

/*
* Get Genres
*/

$genreSql = "
    SELECT genres.name
    FROM genres
    JOIN book_genres
    ON genres.id = book_genres.genre_id
    WHERE book_genres.book_id = ?
";

$genreStmt = $conn->prepare($genreSql);
$genreStmt->bind_param("i", $id);
$genreStmt->execute();
$genres = $genreStmt->get_result();

?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>
        <?php echo htmlspecialchars($book['title']); ?>
    </title>

    <link rel="stylesheet" href="css/main.css">
</head>
<body>

<header>
    <h1>
        <?php echo htmlspecialchars($book['title']); ?>
    </h1>

    <a href="index.php">
        ← Back to Book Collection
    </a>
</header>

<main>

    <section class="book-details">

        <img
            src="images/<?php echo htmlspecialchars($book['image']); ?>"
            alt="Cover of <?php echo htmlspecialchars($book['title']); ?>"
            class="detail-image">

        <h2>Author</h2>

        <p>
            <?php echo htmlspecialchars($book['author']); ?>
        </p>

        <h2>Sypnopsis</h2>

        <p>
            <?php echo htmlspecialchars($book['sypnosis']); ?>
        </p>

        <h2>Genres</h2>

        <ul>

            <?php while ($genre = $genres->fetch_assoc()): ?>

                <li>
                    <?php echo htmlspecialchars($genre['name']); ?>
                </li>

            <?php endwhile; ?>

        </ul>

    </section>

</main>

</body>
</html>