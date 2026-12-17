# Utilise l'image officielle PHP 8.4 avec le serveur Apache intégré.
FROM php:8.4-apache

# Copie les fichiers du site dans le répertoire web d'Apache.
COPY site/ /var/www/html/

# Indique que le conteneur utilise le port 80 pour HTTP.
EXPOSE 80

# Ajoute des informations sur le projet dans l'image Docker.
LABEL org.opencontainers.image.title="projet-final"
