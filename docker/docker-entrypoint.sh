#!/bin/sh
set -e

# Wait for DB and sync schema before starting Symfony web server (Docker Compose).
if [ "$1" = "symfony" ] && [ "$2" = "server:start" ]; then
    echo "Waiting for MySQL..."
    until php bin/console dbal:run-sql "SELECT 1" >/dev/null 2>&1; do
        sleep 2
    done
    echo "Applying database schema..."
    php bin/console doctrine:schema:update --force --complete || true
fi

exec "$@"
