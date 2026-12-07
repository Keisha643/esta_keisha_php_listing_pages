<?php
require_once 'includes/db_connect.php';

$bookSql = "SELECT * FROM books ORDER BY title ASC";
$result = $conn->query($bookSql);
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Book Collection</title>

    <link rel="stylesheet" href="css/main.css">
</head>
<body>

    <header>
        <h1>My Book Collection</h1>
    </header>

    <main>

        <section class="book-grid">

            <?php if ($result && $result->num_rows > 0): ?>

                <?php while ($book = $result->fetch_assoc()): ?>

                    <article class="book-card">

                        <img
                            src="images/<?php echo htmlspecialchars($book['image']); ?>"
                            alt="Cover of <?php echo htmlspecialchars($book['title']); ?>"
                            class="book-thumbnail">

                        <h2>
                            <?php echo htmlspecialchars($book['title']); ?>
                        </h2>

                        <p class="author">
                            <strong>Author:</strong>
                            <?php echo htmlspecialchars($book['author']); ?>
                        </p>

                        <p class="description">
                            <?php echo htmlspecialchars($book['description']); ?>
                        </p>

                        <a
                            href="details.php?id=<?php echo $book['id']; ?>"
                            class="details-link"
                            aria-label="View details for <?php echo htmlspecialchars($book['title']); ?>">
                            View Details
                        </a>

                    </article>

                <?php endwhile; ?>

            <?php else: ?>

                <p>No books found.</p>

            <?php endif; ?>

        </section>

    </main>

</body>
</html>