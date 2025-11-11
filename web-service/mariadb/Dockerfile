# Utilise l'image officielle comme base
FROM mariadb:11
# On part de l’image officielle MariaDB version 11


# Définition des variables d'environnement par défaut
# Ces variables configurent automatiquement la base lors du premier démarrage :
#   - MARIADB_ROOT_PASSWORD : mot de passe de l’administrateur
#   - MARIADB_DATABASE : nom de la base à créer automatiquement
#   - MARIADB_USER / MARIADB_PASSWORD : identifiants pour WordPress
ENV MARIADB_ROOT_PASSWORD=rootpass \	
    MARIADB_DATABASE=wordpress \	
    MARIADB_USER=wp_user \
    MARIADB_PASSWORD=wp_pass


# Copie du script SQL d'initialisation (optionnel)
# Il sera exécuté automatiquement à la création du conteneur
#   MariaDB exécutera tous les fichiers .sql ou .sh placés dans ce dossier
#   lors du premier lancement, si la base est vide.
#   on peurt créer  créer ta base, tes utilisateurs, etc.
COPY init.sql /docker-entrypoint-initdb.d/


# Expose le port standard MariaDB
#   Indique que le service écoute sur le port 3306 (MySQL/MariaDB).
#   Ce n’est pas une ouverture directe, mais une indication pour Docker.
EXPOSE 3306
