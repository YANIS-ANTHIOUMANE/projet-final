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

# Lit le journal du conteneur et garde les lignes de requêtes (2>/dev/null écarte les messages de démarrage d'Apache)
JOURNAL=$(docker logs "$CONTENEUR" 2>/dev/null | grep ' HTTP/')

# Compte le nombre de lignes de requêtes
TOTAL=$(echo "$JOURNAL" | grep -c ' HTTP/')

# Vérifie que le site a reçu au moins une visite
if [ "$TOTAL" -eq 0 ]; then
    # Message d'erreur clair pour l'utilisateur
    echo "Erreur : le conteneur '$CONTENEUR' n'a reçu aucune visite."
    # Arrêt du script avec un code d'échec
    exit 1
fi

# Affiche le nombre total de requêtes
echo "Requêtes : $TOTAL"
