CREATE DATABASE IF NOT EXISTS bibliotheque DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE bibliotheque ;
CREATE TABLE IF NOT EXISTS categories (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nom varchar(50) NOT NULL ,
  description varchar(150) 
);

CREATE TABLE IF NOT EXISTS livres (
  id INT AUTO_INCREMENT PRIMARY KEY,
  titre varchar(100) NOT NULL ,
  auteur varchar(100) NOT NULL ,
  annee_publication INT ,
  prix DECIMAL ,
  disponible BOOLEAN ,
  categorie_id INT,
  FOREIGN KEY (categorie_id) REFERENCES categories(id)
);
  
  
  

  INSERT INTO categories (nom , description ) VALUES
  ('Informatique' ,' Livres sur la programmation' ),
  ('Roman' ,' Romans et littérature' ),
  ('Science' ,'Livres scientifiques' );
  
   INSERT INTO livres (titre , auteur ,  annee_publication , prix , disponible , categorie_id ) VALUES
   ('PHP pour débutants' , 'Jean Martin' , 2022 , 120 , 1 , 1 ),
   ('Apprendre SQL' , 'Sara Ali' , 2023 , 150 , 1 , 1 ),
   ('Le Petit Prince' , 'Antoine de Saint-Exupéry' , 1943 , 80 , 1 , 2 ),
   ('Les Misérables' , 'Victor Hugo' , 1862 , 100 , 0 , 2 ),
   ('L’univers' , 'Marc Dupont' , 2021 , 200 , 1 , 3 ),
   ('JavaScript moderne' , 'Paul Bernard' , 2024 , 180 , 0 , 1 ),
   ('La science du vivant' , 'Nadia Karim' , 2020 , 130 , 1 , 3 );
   
   SELECT * FROM livres;
   
   SELECT titre, auteur FROM livres;
   
   SELECT * FROM livres
   WHERE prix > 120;
   
   SELECT * FROM livres
   WHERE disponible = TRUE;
   
   SELECT * FROM livres
   WHERE annee_publication > 2020;
   
   SELECT * FROM livres
   WHERE prix BETWEEN 100 AND 180;
   
   SELECT * FROM livres
   WHERE titre LIKE '%JavaScript%';
   
   SELECT * FROM livres
   ORDER BY prix DESC;
   
   SELECT * FROM livres
   ORDER BY prix DESC
   LIMIT 3;
   
   SELECT COUNT(*) FROM livres;
   
   SELECT AVG(prix) FROM livres;
   
   SELECT MAX(prix) FROM livres;
   
   SELECT categorie_id, MAX(prix)
   FROM livres
   GROUP BY categorie_id;
   
   SELECT COUNT(*) FROM livres
   WHERE disponible = TRUE;
   
   SELECT categorie_id, COUNT(*)
   FROM livres
   GROUP BY categorie_id;
   
 SELECT categorie_id, COUNT(*) 
 FROM livres
 GROUP BY categorie_id
 HAVING COUNT(*) > 2;
  

   
