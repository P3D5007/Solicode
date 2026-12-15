<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <title>CinéTrack</title>
    <link rel="stylesheet" href="css/CinéTrack-home.css">
</head>

<body>
    <header>
        <div class="head">
            <h2 class="logoo">
                <a class="logo" href="index.php">Ciné<span>Track</span></a>
            </h2>
        </div>

        <nav class="nav">
            <a class="navigation" href="index.php">Accueil</a>
            <a class="navigation" href="ma-liste.html">Ma liste</a>
        </nav>
        <hr>
    </header>

    <main>
        <div class="cartes">
            <?php foreach ($movies as $movie): ?>
                <div class="carte">
                    <div class="content">
                        <a href="<?= htmlspecialchars((string) $movie["link"], ENT_QUOTES, 'UTF-8') ?>">
                            <img class="cart" src="<?= htmlspecialchars((string) $movie["poster"], ENT_QUOTES, 'UTF-8') ?>" alt="<?= htmlspecialchars((string) $movie["title"], ENT_QUOTES, 'UTF-8') ?> poster">
                        </a>
                        <p class="marque">Genre : <?= htmlspecialchars((string) $movie["genre"], ENT_QUOTES, 'UTF-8') ?></p>
                        <p class="phrase-carte"><?= htmlspecialchars((string) $movie["title"], ENT_QUOTES, 'UTF-8') ?></p>
                        <p class="annee">▦ <?= (int) $movie["year"] ?></p>
                        <p class="evaluation">Statut : <?= $movie["status"] === "watched" ? "Vu" : "À voir" ?></p>
                    </div>
                </div>
            <?php endforeach; ?>
        </div>
    </main>

    <footer class="footer">
        <div class="foooter">
            <div>
                <a class="logo" href="index.php">Ciné<span>Track</span></a>
                <p class="phrase-foot">© 2026 CinéTrack. Tous droits réservés.</p>
            </div>
        </div>
    </footer>
</body>

</html>
