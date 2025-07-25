#!/bin/bash

# === Settings ===
DB_CONTAINER="joomla_db"
WEB_CONTAINER="joomla_web"
DB_USER="root"
DB_PASS="my-secret-pw"
DB_NAME="joomla_db"
PROJECT_DIR="$(dirname "$(realpath "$0")")"
BACKUP_DIR="$PROJECT_DIR/joomla_backups"
DATE=$(date +"%Y-%m-%d_%H-%M-%S")
TMP_DIR="/tmp/joomla_backup_$DATE"

# === Step 1: Create temp dir ===
mkdir -p "$TMP_DIR"

# === Step 2: Dump MySQL ===
echo "[+] Dumping database..."
docker exec "$DB_CONTAINER" \
  mysqldump -u "$DB_USER" -p"$DB_PASS" "$DB_NAME" > "$TMP_DIR/db.sql"

# === Step 3: Copy Joomla site files ===
echo "[+] Copying Joomla site files..."
docker cp "$WEB_CONTAINER":/var/www/html "$TMP_DIR/html"

# === Step 4: Archive everything ===
echo "[+] Creating archive..."
tar -czf "$BACKUP_DIR/joomla_backup_$DATE.tar.gz" -C "$TMP_DIR" .

# === Step 5: Clean up ===
rm -rf "$TMP_DIR"

echo "[✓] Backup completed: $BACKUP_DIR/joomla_backup_$DATE.tar.gz"
