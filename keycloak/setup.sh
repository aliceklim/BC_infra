#!/bin/sh
# Creates .env with random passwords. Safe to run again: it never replaces an existing file.
set -eu
cd "$(dirname "$0")"
if [ -f .env ]; then
  echo ".env already exists, nothing to do."
  exit 0
fi
umask 077
{
  echo "KEYCLOAK_DB_PASSWORD=$(openssl rand -hex 24)"
  echo "KEYCLOAK_ADMIN_PASSWORD=$(openssl rand -hex 16)"
} > .env
echo "Created .env with random passwords. It is ignored by Git."
