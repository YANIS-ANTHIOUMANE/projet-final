#!/bin/bash
# Affiche la fréquentation du site à partir du journal du conteneur Docker

# Nom du conteneur à analyser
CONTENEUR="site"

# Vérifie que le conteneur existe (docker inspect échoue sinon)
if ! docker inspect "$CONTENEUR" > /dev/null 2>&1; then
    # Message d'erreur clair pour l'utilisateur
    echo "Erreur : le conteneur '$CONTENEUR' n'existe pas."
    # Arrêt du script avec un code d'échec
    exit 1
fi
