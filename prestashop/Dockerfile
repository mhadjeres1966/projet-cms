FROM php:8.2-apache

# Installer les dépendances système et PHP requises
RUN apt-get update && apt-get install -y \
    git unzip curl libzip-dev libpng-dev libjpeg-dev libfreetype6-dev \
    libicu-dev zip && \
    docker-php-ext-configure gd --with-freetype --with-jpeg && \
    docker-php-ext-install pdo pdo_mysql zip gd intl && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

# Installer Composer
RUN curl -sS https://getcomposer.org/installer | php && \
    mv composer.phar /usr/local/bin/composer && \
    composer --version

# Définir le répertoire de travail
WORKDIR /var/www/html

# Cloner le dépôt PrestaShop
RUN git config --global --add safe.directory /var/www/html && \
    git clone --depth=1 --branch 8.1.5 https://github.com/PrestaShop/PrestaShop.git /tmp/prestashop && \
    cp -R /tmp/prestashop/* /var/www/html && rm -rf /tmp/prestashop

# Installer les dépendances PHP requises
RUN composer install --no-dev --no-interaction --optimize-autoloader --ignore-platform-reqs || true

# Corriger les permissions
RUN chown -R www-data:www-data /var/www/html

EXPOSE 80

CMD ["apache2-foreground"]

