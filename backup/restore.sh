#!/bin/bash

set -e

# === Config ===
DB_CONTAINER=joomla_db
JOOMLA_CONTAINER=joomla_web
DB_NAME=joomla_db
DB_USER=root
DB_PASSWORD=my-secret-pw
BACKUP_DIR="./backup/backups"
TEMP_DIR="/tmp/joomla_restore"

# === Auto-pick latest backup ===
LATEST_BACKUP=$(ls -t "$BACKUP_DIR"/joomla_backup_*.tar.gz 2>/dev/null | head -n 1)

if [[ -z "$LATEST_BACKUP" ]]; then
  echo "❌ No backup files found in $BACKUP_DIR"
  exit 1
fi

echo "🗃️ Restoring from latest backup: $LATEST_BACKUP"

# === Extract and restore ===
rm -rf "$TEMP_DIR"
mkdir -p "$TEMP_DIR"
tar -xzf "$LATEST_BACKUP" -C "$TEMP_DIR"

echo "📂 Restoring Joomla files to container..."
docker run --rm \
  --volumes-from "$JOOMLA_CONTAINER" \
  -v "$TEMP_DIR":/restore \
  alpine sh -c "rm -rf /var/www/html/* && tar xzf /restore/html.tar.gz -C /var/www/html"

echo "🛠️ Restoring MySQL database..."
docker exec -i "$DB_CONTAINER" \
  mysql -u "$DB_USER" -p"$DB_PASSWORD" "$DB_NAME" < "$TEMP_DIR/joomla_db_backup.sql"

echo "✅ Restore complete!"
