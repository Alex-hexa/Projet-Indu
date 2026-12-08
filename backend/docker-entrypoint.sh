#!/bin/sh
set -e

# Au démarrage du conteneur : installe ou met à jour les dépendances PHP (vendor/).
# Très rapide quand tout est déjà à jour.
if [ "$1" = 'frankenphp' ] || [ "$1" = 'php' ] || [ "$1" = 'bin/console' ]; then
    composer install --prefer-dist --no-progress --no-interaction
fi

exec docker-php-entrypoint "$@"
