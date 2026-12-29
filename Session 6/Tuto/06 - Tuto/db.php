<?php
// Configuration PDO (Niveau N1)
$host = 'localhost';
$dbname = 'gestion_stagiaires';
$username = 'root';
$password = 'admin'; // Mot de passe root défini lors de l'installation de MySQL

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
?>