-- DevCourses - SQL pour débutants : la base du restaurant (MySQL)
-- Relancez ce script quand vous voulez repartir des données de départ.
SET NAMES utf8mb4;

-- IF NOT EXISTS : créer la base seulement si elle n'existe pas encore
CREATE DATABASE IF NOT EXISTS restaurant
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE restaurant;

-- IF EXISTS : supprimer la table seulement si elle existe
DROP TABLE IF EXISTS Comporte;
DROP TABLE IF EXISTS Commande;commandecommande
DROP TABLE IF EXISTS Plat;
DROP TABLE IF EXISTS Client;

CREATE TABLE Client (
  idClient    INT          PRIMARY KEY AUTO_INCREMENT,
  nomClient   VARCHAR(60)  NOT NULL,
  telephone   VARCHAR(15)  NOT NULL
);
CREATE TABLE Plat (
  idPlat        INT           PRIMARY KEY,
  nomPlat       VARCHAR(80)   NOT NULL,
  description   VARCHAR(255),
  categoriePlat VARCHAR(20)   NOT NULL
                CHECK (categoriePlat IN ('entrée', 'plat principal', 'dessert')),
  prixPlat      DECIMAL(6,2)  NOT NULL CHECK (prixPlat > 0)
);
CREATE TABLE Commande (
  numCommande  INT          PRIMARY KEY,
  dateCommande DATETIME     NOT NULL,
  statut       VARCHAR(10)  NOT NULL CHECK (statut IN ('en cours', 'servie', 'payée')),
  typeCommande VARCHAR(12)  NOT NULL CHECK (typeCommande IN ('salle', 'à emporter')),
  idClient     INT          NOT NULL,
  FOREIGN KEY (idClient) REFERENCES Client(idClient)
);
CREATE TABLE Comporte (
  numCommande INT,
  idPlat      INT,
  quantite    INT NOT NULL CHECK (quantite > 0),
  PRIMARY KEY (numCommande, idPlat),
  FOREIGN KEY (numCommande) REFERENCES Commande(numCommande),
  FOREIGN KEY (idPlat) REFERENCES Plat(idPlat)
);

INSERT INTO Client (idClient, nomClient, telephone) VALUES
(1, 'Amina Benali', '0612345678'),
(2, 'Youssef El Idrissi', '0623456789'),
(3, 'Salma Tazi', '0634567890'),
(4, 'Karim Alaoui', '0645678901'),
(5, 'Nadia Berrada', '0656789012');

INSERT INTO Plat (idPlat, nomPlat, description, categoriePlat, prixPlat) VALUES
(1, 'Harira', 'Soupe de tomates, lentilles et pois chiches', 'entrée', 25.00),
(2, 'Salade marocaine', 'Tomates, concombre, oignon et herbes fraîches', 'entrée', 30.00),
(3, 'Tajine de poulet aux citrons', 'Poulet, citrons confits et olives', 'plat principal', 85.00),
(4, 'Couscous aux sept légumes', NULL, 'plat principal', 90.00),
(5, 'Pastilla au poulet', 'Feuilleté sucré-salé aux amandes', 'plat principal', 95.00),
(6, 'Cornes de gazelle', 'Pâtisserie aux amandes et fleur d''oranger', 'dessert', 35.00),
(7, 'Salade d''oranges à la cannelle', NULL, 'dessert', 30.00),
(8, 'Briouates au fromage', 'Feuilles de brick farcies au fromage', 'entrée', 40.00);

INSERT INTO Commande (numCommande, dateCommande, statut, typeCommande, idClient) VALUES
(101, '2025-07-12 12:30:00', 'payée', 'salle', 1),
(102, '2025-07-12 13:15:00', 'payée', 'à emporter', 2),
(103, '2025-07-13 20:00:00', 'servie', 'salle', 1),
(104, '2025-07-14 19:45:00', 'en cours', 'salle', 3),
(105, '2025-07-14 21:10:00', 'payée', 'à emporter', 4),
(106, '2025-07-15 12:05:00', 'en cours', 'à emporter', 2);

INSERT INTO Comporte (numCommande, idPlat, quantite) VALUES
(101, 1, 2), (101, 3, 2), (101, 6, 2),
(102, 2, 1), (102, 4, 1),
(103, 3, 1), (103, 5, 1), (103, 7, 1),
(104, 1, 3), (104, 4, 3), (104, 6, 3),
(105, 5, 2),
(106, 3, 1), (106, 7, 2);

SELECT Client.nomClient,commande.*
FROM Commande 
INNER JOIN client
ON client.idClient = commande.idClient
WHERE Client.nomClient = 'Amina Benali';

SELECT comporte.numCommande , nomPlat
FROM Commande 
inner join Comporte
On comporte.numCommande=commande.numCommande
inner join Plat
on  comporte.idPlat = plat.idPlat
WHERE Comporte.numCommande = 101 ;


SELECT sum(prixPlat*comporte.quantite) as montantotal
FROM comporte
inner join plat
ON comporte.idPlat = plat.idPlat
WHERE comporte.numCommande = 101;

SELECT Plat.nomPlat, Commande.dateCommande, Comporte.quantite
FROM Plat
INNER JOIN Comporte
ON Plat.idPlat = Comporte.idPlat
INNER JOIN Commande
ON Comporte.numCommande = Commande.numCommande
WHERE Plat.nomPlat = 'Harira';
