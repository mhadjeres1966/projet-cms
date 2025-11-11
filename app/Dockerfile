# Utilise l'image officielle WordPress avec Apache
FROM wordpress:php8.2-apache

# Fixe les permissions pour éviter les erreurs 403
RUN chown -R www-data:www-data /var/www/html

# Expose le port 80
EXPOSE 80

