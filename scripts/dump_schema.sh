#!/bin/bash
# Использование: bash scripts/dump_schema.sh <IP_базы> [порт]
set -euo pipefail
HOST=$1; PORT=${2:-5432}
docker run --rm -e PGPASSWORD=eventpass postgres:15-alpine \
  pg_dump -h "$HOST" -p "$PORT" -U eventuser -d eventregistry \
  --schema-only --no-owner --no-privileges \
  | sed -e '/^\\restrict/d' -e '/^\\unrestrict/d' -e '/^--/d' | cat -s
