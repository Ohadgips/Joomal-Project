#!/bin/bash

# Check if we're inside the "Joomal-Project" folder
if [ "${PWD##*/}" == "backup" ]; then
    cd ..
elif [ "${PWD##*/}" != "Joomal-Project" ]; then
    if [ -d "Joomal-Project" ]; then
        cd Joomal-Project
    else
        echo "❌ 'Joomal-Project' folder not found. Please run this script from the right location."
        exit 1
    fi
fi

echo "🚀 Starting Joomla with Docker..."
docker compose up -d

echo "⏳ Waiting for containers to start..."
sleep 10

echo "🔁 Restoring backup..."
chmod +x ./backup/restore.sh
./backup/restore.sh

echo "✅ Joomla is ready at: http://localhost:8080"
echo "🛠 Admin page: http://localhost:8080/administrator"
