# MLD complet — CinéTrack

## Tables

### UTILISATEUR

| Attribut | Description |
|---|---|
| `id_utilisateur` (PK) | Identifiant unique |
| `nom_utilisateur` | Nom d'affichage |
| `email` | Adresse électronique unique |
| `mot_de_passe_hash` | Mot de passe sécurisé |
| `date_creation` | Date de création du compte |

### FILM

| Attribut | Description |
|---|---|
| `id_film` (PK) | Identifiant unique du film ou de la série |
| `titre` | Titre |
| `annee_sortie` | Année de sortie |
| `synopsis` | Résumé |
| `affiche_url` | URL de l'affiche |
| `page_detail_url` | URL optionnelle de la page de détail |
| `source_affiche` | Nom de la source de l'affiche |
| `source_affiche_url` | URL de crédit de la source |

### GENRE

| Attribut | Description |
|---|---|
| `id_genre` (PK) | Identifiant du genre |
| `nom_genre` | Nom du genre |

### STATUT_LISTE

| Attribut | Description |
|---|---|
| `id_statut` (PK) | Identifiant du statut |
| `libelle_statut` | Valeur lisible (`À voir`, `Vu`) |
| `code_statut` | Code stable (`to-watch`, `watched`) |

### LISTE_FILM

| Attribut | Description |
|---|---|
| `id_utilisateur` (PK, FK) | Référence vers UTILISATEUR |
| `id_film` (PK, FK) | Référence vers FILM |
| `id_statut` (FK) | Référence vers STATUT_LISTE |
| `note` | Note entre 1 et 5 |
| `date_ajout` | Date d'ajout à la liste |
| `date_consultation` | Date à laquelle le contenu a été vu |

### FILM_GENRE

| Attribut | Description |
|---|---|
| `id_film` (PK, FK) | Référence vers FILM |
| `id_genre` (PK, FK) | Référence vers GENRE |

## Cardinalités

- Un UTILISATEUR possède 0 à plusieurs entrées dans LISTE_FILM.
- Chaque FILM peut apparaître dans 0 à plusieurs entrées de LISTE_FILM.
- Chaque entrée de LISTE_FILM appartient à un UTILISATEUR, référence un FILM et utilise un STATUT_LISTE.
- Un FILM peut avoir plusieurs GENRE, et un GENRE peut concerner plusieurs FILM.
