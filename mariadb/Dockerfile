# Utilise l'image officielle comme base
FROM mariadb:11

# Définition des variables d'environnement par défaut
ENV MARIADB_ROOT_PASSWORD=rootpass \
    MARIADB_DATABASE=wordpress \
    MARIADB_USER=wp_user \
    MARIADB_PASSWORD=wp_pass

# Copie du script SQL d'initialisation (optionnel)
# Il sera exécuté automatiquement à la création du conteneur
COPY init.sql /docker-entrypoint-initdb.d/

# Expose le port standard MariaDB
EXPOSE 3306

# Le CMD d'origine est déjà correct dans l'image officielle
# CMD ["mysqld"]

