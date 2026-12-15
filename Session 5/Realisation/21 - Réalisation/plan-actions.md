# Plan d'actions

1. Préparer les données externes : créer `data/movies.json` à partir du catalogue actuel.
2. Séparer l'accès aux données : ajouter `fonctions.php` avec le chargement JSON et les fonctions de filtrage.
3. Adapter la page PHP : rendre `index.php` responsable du chargement des données et utiliser le template pour l'affichage.
4. Sécuriser le rendu : échapper les données dynamiques avant insertion dans le HTML.
5. Modéliser l'application : produire le MLD des utilisateurs, films, genres, statuts et listes.
6. Vérifier les fichiers PHP/JSON : contrôler la syntaxe, le décodage JSON et le rendu local.

## Organisation Git proposée

1. `feat: move movie data to JSON`
2. `feat: add reusable PHP movie functions`
3. `feat: render movie catalog dynamically`
4. `docs: add CinéTrack MLD and action plan`
