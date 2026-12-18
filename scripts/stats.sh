#!/bin/bash
# Affiche la fréquentation du site à partir du journal du conteneur Docker

# Nom du conteneur à analyser (premier argument, "site" par défaut)
CONTENEUR="${1:-site}"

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

# Compte les réponses 404 (le champ 9 de chaque ligne est le code de réponse)
ERREURS=$(echo "$JOURNAL" | cut -d' ' -f9 | grep -c '^404$')
# Affiche le nombre d'erreurs 404
echo "Erreurs 404 : $ERREURS"

# Cherche l'IP la plus active : champ 1, tri, comptage, tri décroissant, première ligne, puis on garde seulement l'IP
IP=$(echo "$JOURNAL" | cut -d' ' -f1 | sort | uniq -c | sort -rn | head -n 1 | tr -s ' ' | cut -d' ' -f3)
# Affiche l'IP la plus active
echo "IP la plus active : $IP"

# Cherche la page la plus demandée : champ 7, même enchaînement de commandes
PAGE=$(echo "$JOURNAL" | cut -d' ' -f7 | sort | uniq -c | sort -rn | head -n 1 | tr -s ' ' | cut -d' ' -f3)
# Affiche la page la plus demandée
echo "Page la plus demandée : $PAGE"
