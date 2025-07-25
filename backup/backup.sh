#!/bin/bash

set -e

# === Config ===
DB_CONTAINER=joomla_db
JOOMLA_CONTAINER=joomla_web
DB_NAME=joomla_db
DB_USER=root
DB_PASSWORD=my-secret-pw
TIMESTAMP=$(date +%F_%H-%M-%S)
BACKUP_DIR="./backup/backups"
TEMP_DIR="/tmp/joomla_backup_$TIMESTAMP"
SQL_FILE="joomla_db_backup.sql"
TAR_FILE="joomla_backup_$TIMESTAMP.tar.gz"

# === Prep ===
mkdir -p "$BACKUP_DIR"
mkdir -p "$TEMP_DIR"

echo "📦 Dumping MySQL database..."
docker exec "$DB_CONTAINER" \
  mysqldump -u "$DB_USER" -p"$DB_PASSWORD" "$DB_NAME" > "$TEMP_DIR/$SQL_FILE"

echo "📂 Copying Joomla site files..."
docker run --rm \
  --volumes-from "$JOOMLA_CONTAINER" \
  -v "$TEMP_DIR":/backup \
  alpine tar czf /backup/html.tar.gz -C /var/www/html .

echo "🗃️  Creating full backup archive..."
tar -czf "$BACKUP_DIR/$TAR_FILE" -C "$TEMP_DIR" .

echo "✅ Backup saved: $BACKUP_DIR/$TAR_FILE"

# Cleanup
rm -rf "$TEMP_DIR"
