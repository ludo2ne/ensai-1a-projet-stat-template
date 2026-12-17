# ensai-1a-projet-stat-template

Modèle de dépôt git pour le projet statistique de première année (ENSAI).

## Environnement de travail

### 1. Initialiser l'environnement

```r
# Créer l'environnement de travail
renv::init()

# Activer les librairies et configurer le projet
source("src/01_initialisation.R")
```

### 2. Ajouter un nouveau package

Si vous avez besoin d'une librairie supplémentaire :

1. Ajoutez `library("<nom_du_package>")` dans *src/01_initialisation.R*
2. Dans la console, lancez : `renv::snapshot()` (choisissez l'option pour installer le package)
3. Relancez `source("src/01_initialisation.R")` pour vérifier que tout fonctionne

## 🔄 Workflow de travail
* **Données** : Ne modifiez jamais rien dans `data/raw/`.
* **Import** : Lancez `source("src/02_import.R")` pour récupérer les données.
* **Analyse** : Travaillez dans les scripts de `src/`.
* **Résultats** : Vos graphiques et tableaux iront dans `output/`.

## 📂 Structure du projet
* `data/raw/` : Données brutes (lecture seule).
* `data/processed/` : Données nettoyées et prêtes pour l'analyse.
* `src/` : Scripts R de l'analyse.
* `output/` : Résultats (figures et tableaux).
* `docs/` : Documentation complémentaire.
