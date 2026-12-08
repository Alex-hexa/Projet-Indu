FROM dunglas/frankenphp:1-php8.5

RUN apt-get update \
    && apt-get install -y --no-install-recommends git unzip \
    && rm -rf /var/lib/apt/lists/*

RUN install-php-extensions intl zip opcache apcu pdo_pgsql

COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

ENV COMPOSER_ALLOW_SUPERUSER=1

ENV SERVER_NAME=:80

WORKDIR /app

COPY composer.json composer.lock symfony.lock* ./
RUN composer install --no-interaction --prefer-dist --no-scripts

COPY . .

# Script de démarrage : installe les dépendances si besoin, puis lance le serveur
COPY --chmod=755 docker-entrypoint.sh /usr/local/bin/docker-entrypoint
# Retire les fins de ligne Windows (CRLF) si le projet a été cloné sous Windows
RUN sed -i 's/\r$//' /usr/local/bin/docker-entrypoint
ENTRYPOINT ["docker-entrypoint"]

EXPOSE 80

# À redéfinir : changer ENTRYPOINT efface la commande par défaut de l'image
CMD ["frankenphp", "run", "--config", "/etc/frankenphp/Caddyfile"]