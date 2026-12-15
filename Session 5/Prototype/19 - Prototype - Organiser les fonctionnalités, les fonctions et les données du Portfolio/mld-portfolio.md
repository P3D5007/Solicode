# MLD du portfolio

## Tables

### CATEGORIE

| Attribut | Description |
|---|---|
| `id_categorie` (PK) | Identifiant de la catégorie |
| `nom_categorie` | Nom de la catégorie |

### STATUT

| Attribut | Description |
|---|---|
| `id_statut` (PK) | Identifiant du statut |
| `libelle_statut` | Libellé du statut |

### TECHNOLOGIE

| Attribut | Description |
|---|---|
| `id_technologie` (PK) | Identifiant de la technologie |
| `nom_technologie` | Nom de la technologie |

### PROJET

| Attribut | Description |
|---|---|
| `id_projet` (PK) | Identifiant du projet |
| `titre_projet` | Titre du projet |
| `description_projet` | Description du projet |
| `image_projet` | Chemin de l'image du projet |
| `id_categorie` (FK) | Référence vers CATEGORIE |
| `id_statut` (FK) | Référence vers STATUT |

### UTILISE

| Attribut | Description |
|---|---|
| `id_projet` (PK, FK) | Référence vers PROJET |
| `id_technologie` (PK, FK) | Référence vers TECHNOLOGIE |