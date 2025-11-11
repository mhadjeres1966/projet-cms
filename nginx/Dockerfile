# --- Étape 1 : Image de base ---
FROM nginx:latest

# --- Étape 2 : Supprime la config par défaut et ajoute la tienne ---
RUN rm /etc/nginx/conf.d/default.conf
COPY conf.d/default.conf /etc/nginx/conf.d/default.conf

# --- Étape 3 : Copie optionnelle d’un dossier statique (si tu veux une page d’accueil perso) ---
# COPY static-html/ /usr/share/nginx/html

# --- Étape 4 : Définit les permissions ---
RUN chmod -R 755 /etc/nginx/conf.d

# --- Étape 5 : Expose le port 80 ---
EXPOSE 80

# --- Étape 6 : Démarre Nginx ---
CMD ["nginx", "-g", "daemon off;"]

