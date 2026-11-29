#!/usr/bin/env bash
set -Eeuo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."

if [[ ! -f .env ]]; then
  echo "Missing .env in the repository root." >&2
  exit 1
fi

# This project generates hexadecimal credentials, which are safe to place in SQL.
MYSQL_ROOT_PASSWORD="$(sed -n 's/^MYSQL_ROOT_PASSWORD=//p' .env | head -n 1 | tr -d '\r')"
if [[ ! "$MYSQL_ROOT_PASSWORD" =~ ^[A-Fa-f0-9]{32,128}$ ]]; then
  echo "MYSQL_ROOT_PASSWORD in .env must be 32–128 hexadecimal characters." >&2
  exit 1
fi

compose_project="$(docker compose config --format json | python3 -c 'import json,sys; print(json.load(sys.stdin)["name"])')"
recovery_container="${compose_project}-mysql-root-reset"
sql_file="$(mktemp /tmp/mysql-root-reset.XXXXXX.sql)"
chmod 600 "$sql_file"
chown 999:999 "$sql_file"
cleanup() {
  docker rm -f "$recovery_container" >/dev/null 2>&1 || true
  rm -f "$sql_file"
}
trap cleanup EXIT

cat > "$sql_file" <<SQL
CREATE USER IF NOT EXISTS 'root'@'%' IDENTIFIED BY '${MYSQL_ROOT_PASSWORD}';
ALTER USER 'root'@'%' IDENTIFIED BY '${MYSQL_ROOT_PASSWORD}';
CREATE USER IF NOT EXISTS 'root'@'localhost' IDENTIFIED BY '${MYSQL_ROOT_PASSWORD}';
ALTER USER 'root'@'localhost' IDENTIFIED BY '${MYSQL_ROOT_PASSWORD}';
SQL

echo "Stopping Compose services without removing their volumes..."
docker compose stop

echo "Starting a one-time MySQL password reset against the existing data volume..."
docker compose run -d --no-deps --name "$recovery_container" \
  -v "$sql_file:/tmp/mysql-root-reset.sql:ro" \
  mysql --init-file=/tmp/mysql-root-reset.sql >/dev/null

verified=false
for _ in $(seq 1 60); do
  if docker exec -e MYSQL_PWD="$MYSQL_ROOT_PASSWORD" "$recovery_container" \
    mysql --protocol=socket --user=root --batch --skip-column-names \
    --execute='SELECT 1' >/dev/null 2>&1; then
    verified=true
    break
  fi
  if [[ "$(docker inspect -f '{{.State.Running}}' "$recovery_container" 2>/dev/null || true)" != "true" ]]; then
    echo "MySQL recovery container exited. Recent logs:" >&2
    docker logs --tail=80 "$recovery_container" >&2 || true
    exit 1
  fi
  sleep 2
done

if [[ "$verified" != true ]]; then
  echo "Could not verify the reset. Recent logs:" >&2
  docker logs --tail=80 "$recovery_container" >&2 || true
  exit 1
fi

docker rm -f "$recovery_container" >/dev/null
echo "MySQL root password now matches MYSQL_ROOT_PASSWORD in .env. Starting the application..."
docker compose up -d
echo "Recovery complete. Check status with: docker compose ps"
