# Utilise l'image officielle qui fournit Apache et PHP.
FROM php:8.4-apache

# Copie uniquement le site dans le dossier publié par Apache.
COPY site/ /var/www/html/

# Documente le port HTTP utilisé par Apache.
EXPOSE 80
