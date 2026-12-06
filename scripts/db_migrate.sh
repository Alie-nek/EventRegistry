#!/bin/bash
# Использование: bash scripts/db_migrate.sh <IP_эталонной_БД> <IP_целевой_БД> <образ>
set -euo pipefail
REF=$1; TARGET=$2; IMAGE=$3
OUT=schema_check; mkdir -p "$OUT"

echo "=== Различия: целевая БД ($TARGET) и эталон ($REF) до миграции ==="
bash scripts/dump_schema.sh "$REF"    > "$OUT/reference.sql"
bash scripts/dump_schema.sh "$TARGET" > "$OUT/target_before.sql"
diff -u "$OUT/target_before.sql" "$OUT/reference.sql" || true

echo "=== Применяем миграции на $TARGET ==="
docker pull "$IMAGE"
docker run --rm \
  -e DATABASE_URL="postgresql://eventuser:eventpass@${TARGET}:5432/eventregistry" \
  "$IMAGE" flask db upgrade

echo "=== Сверка после миграции ==="
bash scripts/dump_schema.sh "$TARGET" > "$OUT/target_after.sql"
if diff -u "$OUT/reference.sql" "$OUT/target_after.sql"; then
  echo "OK: схемы идентичны"
else
  echo "ОШИБКА: схемы различаются"; exit 1
fi
