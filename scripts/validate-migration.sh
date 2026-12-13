#!/usr/bin/env bash
set -euo pipefail

WEB_URL="http://localhost"
DB_HOST="10.0.2.4"
DB_PORT="5432"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --web-url) WEB_URL="$2"; shift 2 ;;
    --db-host) DB_HOST="$2"; shift 2 ;;
    --db-port) DB_PORT="$2"; shift 2 ;;
    *) echo "Unknown argument: $1"; exit 1 ;;
  esac
done

echo "[1/3] Checking HTTP health on ${WEB_URL}..."
HTTP_CODE=$(curl -s -o /dev/null -w "%{http_code}" "${WEB_URL}")
if [[ "${HTTP_CODE}" != "200" ]]; then
  echo "ERROR: Expected HTTP 200, got ${HTTP_CODE}"
  exit 1
fi

echo "[2/3] Checking TCP connectivity to PostgreSQL (${DB_HOST}:${DB_PORT})..."
if ! timeout 5 bash -c "cat < /dev/null > /dev/tcp/${DB_HOST}/${DB_PORT}"; then
  echo "ERROR: Cannot reach ${DB_HOST}:${DB_PORT}"
  exit 1
fi

echo "[3/3] Checking local NGINX config syntax (if installed)..."
if command -v nginx >/dev/null 2>&1; then
  nginx -t
fi

echo "Migration validation succeeded."
