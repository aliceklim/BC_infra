#!/bin/sh
# Adds random passwords to .env. Safe to run again: it keeps the ones that are already there.
set -eu
cd "$(dirname "$0")"
umask 077
touch .env
for name in KEYCLOAK_DB_PASSWORD KEYCLOAK_ADMIN_PASSWORD GATEWAY_CLIENT_SECRET POST_SERVICE_CLIENT_SECRET; do
  if ! grep -q "^$name=" .env; then
    echo "$name=$(openssl rand -hex 24)" >> .env
    echo "Added $name"
  fi
done
echo ".env is ready. It is ignored by Git."
