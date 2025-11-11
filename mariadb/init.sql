-- ------------------------------------------------------------
-- Création des bases de données pour WordPress et PrestaShop
-- ------------------------------------------------------------

-- Crée la base "wordpress"  si elle n’existe pas encore 
-- On force l’utilisation du jeu de caractères UTF-8 complet (utf8mb4)

CREATE DATABASE IF NOT EXISTS wordpress CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;


-- ------------------------------------------------------------
-- Création de l’utilisateur dédié à WordPress
-- ------------------------------------------------------------

-- Crée un utilisateur MySQL nommé "wp_user"
-- Le symbole '%' signifie que cet utilisateur peut se connecter depuis n’importe quelle adresse IP
-- Le mot de passe est "wp_pass"
CREATE USER IF NOT EXISTS 'wp_user'@'%' IDENTIFIED BY 'wp_pass';

-- Accorde tous les privilèges à "wp_user" sur la base "wordpress"
-- Cela inclut : SELECT, INSERT, UPDATE, DELETE, CREATE, DROP, ALTER, etc.
GRANT ALL PRIVILEGES ON wordpress.* TO 'wp_user'@'%';


-- ------------------------------------------------------------
-- Création de l’utilisateur dédié à PrestaShop
-- ------------------------------------------------------------

-- Crée un utilisateur MySQL nommé "ps_user" avec le mot de passe "ps_pass"
-- Lui aussi pourra se connecter depuis n’importe quelle adresse IP
CREATE USER IF NOT EXISTS 'ps_user'@'%' IDENTIFIED BY 'ps_pass';



-- ------------------------------------------------------------
-- Application des modifications
-- ------------------------------------------------------------

-- Recharge les privilèges depuis les tables système de MySQL
-- C’est nécessaire après la création ou modification d’utilisateurs et de permissions
FLUSH PRIVILEGES;

