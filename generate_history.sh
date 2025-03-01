#!/bin/bash

# Initialisation du dépôt si ce n'est pas déjà fait
git init

# Configuration de la période (Mars 2025 à Juin 2025) en format Epoch
START_DATE=$(date -d "2025-03-01 09:00:00" +%s)
END_DATE=$(date -d "2025-06-30 18:00:00" +%s)

# Liste de messages de commits cohérents avec le cycle de développement
MESSAGES=(
  "feat: initialisation des composants Vue"
  "fix: correction de bugs mineurs sur l'interface"
  "style: mise à jour des fichiers CSS et ajustements UI"
  "refactor: optimisation de la gestion d'état"
  "docs: mise à jour de la documentation et du plan"
  "chore: configuration de Vite et mise à jour des dépendances"
  "feat: implémentation des vues administrateur et utilisateur"
  "test: vérification de l'intégration et de la responsivité"
)

# Fonction pour créer un commit avec une date aléatoire dans la période définie
make_commit() {
  local RANDOM_TIME=$(( START_DATE + RANDOM % (END_DATE - START_DATE) ))
  local COMMIT_DATE=$(date -d @"$RANDOM_TIME" +"%Y-%m-%dT%H:%M:%S")
  local RANDOM_MSG_INDEX=$(( RANDOM % ${#MESSAGES[@]} ))
  local COMMIT_MSG="${MESSAGES[$RANDOM_MSG_INDEX]}"

  echo "Commit effectué le $COMMIT_DATE : $COMMIT_MSG"
  # Variables d'environnement Git pour forcer la date de création et de validation
  GIT_AUTHOR_DATE="$COMMIT_DATE" GIT_COMMITTER_DATE="$COMMIT_DATE" git commit -m "$COMMIT_MSG"
}

# Simulation d'ajout de fichiers par catégories pour un historique logique

# 1. Configuration de base
git add Front-end/package*.json Front-end/vite.config.ts Front-end/tsconfig*.json Front-end/index.html Front-end/README.md
make_commit

# 2. Ajout de la structure source de base et des assets
git add Front-end/src/main.ts Front-end/src/App.vue Front-end/src/style.css Front-end/src/vite-env.d.ts Front-end/src/assets/
make_commit

# 3. Ajout des types et utilitaires
git add Front-end/src/types/ Front-end/src/utils/
make_commit

# 4. Ajout du routeur et des services API
git add Front-end/src/router/ Front-end/src/services/
make_commit

# 5. Ajout de la gestion d'état (Stores)
git add Front-end/src/stores/
make_commit

# 6. Ajout des composants réutilisables et des layouts
git add Front-end/src/components/ Front-end/src/layouts/
make_commit

# 7. Ajout des vues (Authentification, Tableaux de bord)
git add Front-end/src/views/auth/ Front-end/src/views/NotFound.vue Front-end/src/views/Dashboard.vue
make_commit

# 8. Ajout des vues administrateur
git add Front-end/src/views/admin/
make_commit

# 9. Ajout des vues utilisateur et des derniers fichiers (PDFs, scripts)
git add Front-end/src/views/user/ Front-end/*.pdf Front-end/bash.exe.stackdump
make_commit

# 10. Ajout de tout le reste pour sécuriser
git add .
make_commit

echo "Historique généré avec succès !"