#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR=$(cd "$(dirname "$0")/.." && pwd)
DB_PATH="$ROOT_DIR/data/ledger.db"

mkdir -p "$ROOT_DIR/data"

if command -v sqlite3 >/dev/null 2>&1; then
  sqlite3 "$DB_PATH" < "$ROOT_DIR/sql/init.sql"
  echo "SQLite initialized at $DB_PATH"
else
  echo "sqlite3 not found. Please install sqlite3 to initialize the database." >&2
  exit 1
fi
