#!/bin/bash

# === Config ===
DB_CONTAINER="joomla_db"
WEB_CONTAINER="joomla_web"
DB_USER="root"
DB_PASS="my-secret-password"
DB_NAME="joomla_db"
BACKUP_DIR="./volumes_backups"
DATE=$(date +"%Y-%m-%d_%H-%M-%S")
TMP_DIR="/tmp/joomla_backup_$DATE"

# === Prepare ===
mkdir -p "$TMP_DIR"
mkdir -p "$BACKUP_DIR"

# === Step 1: Dump MySQL database ===
echo "[+] Dumping database to $TMP_DIR/db.sql"
docker exec "$DB_CONTAINER" \
  mysqldump -u "$DB_USER" -p"$DB_PASS" "$DB_NAME" > "$TMP_DIR/db.sql"

# === Step 2: Copy Joomla site files ===
echo "[+] Copying Joomla site files to $TMP_DIR/html"
docker cp "$WEB_CONTAINER":/var/www/html "$TMP_DIR/html"

# === Step 3: Compress backup ===
echo "[+] Creating compressed backup..."
tar -czf "$BACKUP_DIR/joomla_backup_${DATE}.tar.gz" -C "$TMP_DIR" .

# === Step 4: Clean up ===
rm -rf "$TMP_DIR"

echo "[✓] Backup completed: $BACKUP_DIR/joomla_backup_${DATE}.tar.gz"
