<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
</head>
<body>
    <?php foreach ($articles as $article): ?>
    <h1> <?= $article["titre"] ?></h1>
    <?php foreach ($categories as $categorie): ?>
        <span> <?= $categorie["libelle"] ?></span>
    <?php endforeach ; ?>
    <?php endforeach ; ?>
</body>
</html>