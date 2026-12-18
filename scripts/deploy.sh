
#!/bin/bash

# Arrête le script si une commande échoue.
set -e

# Récupère le chemin du dossier du projet.
DOSSIER_PROJET="$(cd "$(dirname "$0")/.." && pwd)"

# Se place dans le dossier du projet.
cd "$DOSSIER_PROJET"

# Affiche le début du déploiement.
echo "Début du déploiement..."

# Récupère les dernières modifications depuis GitHub.
git pull --ff-only origin main

# Reconstruit l'image Docker du projet.
docker build -t projet-final .

# Supprime l'ancien conteneur s'il existe.
docker rm -f site 2>/dev/null || true

# Lance le nouveau conteneur sur le port 8081.
docker run -d --name site -p 8081:80 projet-final

# Vérifie que le site répond correctement.
if curl -fsS http://localhost:8081 > /dev/null; then
    echo "Déploiement réussi ! Le site est accessible."
else
    echo "Erreur : le site ne répond pas."
    exit 1
fi
