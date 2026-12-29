<?php
// Configuration PDO (Niveau N1)
$host = 'localhost';
$dbname = 'blog_n1';
$username = 'root';
$password = 'MUSTAPHA2004'; // Mot de passe root défini lors de l'installation de MySQL

try {
    $pdo = new PDO("mysql:host=$host;dbname=$dbname;charset=utf8mb4", $username, $password);
    
    // Configurer PDO pour lever des exceptions en cas d'erreur
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    
    // Configurer PDO pour renvoyer les résultats sous forme de tableau associatif
    $pdo->setAttribute(PDO::ATTR_DEFAULT_FETCH_MODE, PDO::FETCH_ASSOC);
echo " Data Base connected.";
}

 catch (PDOException $e) {
    die("Erreur de connexion à la base de données : " . $e->getMessage());
}

$sql = "select titre, nom , libelle
from article
inner join  auteur on article.auteur_id = auteur.id 
inner join categorie on article.categorie_id = categorie.id ;";
$stmt = $pdo->query($sql);
$articles = $stmt->fetchAll();
 print_r($articles);
