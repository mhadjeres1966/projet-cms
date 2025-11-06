#!/bin/bash
set -e  # Stoppe le script en cas d’erreur
source .env
#cd $WORKDIR
# === Vérification du docker-compose.yml ===
if [ ! -f "docker-compose.yml" ]; then
  echo " ==> Erreur : docker-compose.yml introuvable dans le répertoire courant."
  echo " ==> Place ce script dans le même dossier que docker-compose.yml."
  exit 1
fi

if command -v docker >/dev/null 2>&1; then
    	echo "Docker déjà installé"
else
        echo " ==> Installation de Docker et Docker Compose..."

        sudo apt update -y
        sudo apt install -y ca-certificates curl gnupg lsb-release

        sudo install -m 0755 -d /etc/apt/keyrings
        curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg

        echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] \
  https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable" |  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

        sudo apt update -y
        sudo apt install -y docker-ce docker-ce-cli containerd.io docker-compose-plugin

        sudo systemctl enable docker
        sudo systemctl start docker

        sudo usermod -aG docker $USER || true
fi

echo " ==> Démarrage du push Docker Hub pour les services définis dans docker-compose.yml"
echo "==============================================="

# === Authentification Docker Hub ===
echo " ==> Connexion à Docker Hub..."
echo "$DOCKER_TOKEN" | docker login -u "$DOCKER_USER" --password-stdin

# === Construction des images locales (si non existantes) ===
echo " ==> Construction des images locales (si nécessaire)..."
docker compose build

# === Liste des services définis dans docker-compose.yml ===
SERVICES=$(docker compose config --services)

for SERVICE in $SERVICES; do
  LOCAL_IMAGE="$(basename "$PWD")-${SERVICE}:${TAG}"
  REMOTE_IMAGE="${DOCKER_USER}/${SERVICE}:${TAG}"

  echo ""
  echo " ==> Traitement du service : $SERVICE"
  echo "---------------------------------------"

  # Vérifie si l'image existe localement
  if docker image inspect "$LOCAL_IMAGE" >/dev/null 2>&1; then
    echo " ==> Image locale trouvée : $LOCAL_IMAGE"
  else
    echo " ==> Image locale absente, tentative de build..."
    docker compose build "$SERVICE"
  fi

  # Tag et push
  echo " ==> Retag en $REMOTE_IMAGE"
  docker tag "$LOCAL_IMAGE" "$REMOTE_IMAGE"

  echo " ==> Envoi vers Docker Hub..."
  docker push "$REMOTE_IMAGE"

  echo " ==> Poussé avec succès : https://hub.docker.com/r/${DOCKER_USER}/${SERVICE}"
done

echo ""
echo " ==> Toutes les images ont été poussées avec succès !"

cd ~/projet-cms
docker compose up -d --build
