#!/bin/bash

echo "🧹 Cleaning up Joomla Docker environment..."

# Try to find the Joomal-Project directory
if [ -d "./Joomal-Project" ]; then
  PROJECT_DIR="./Joomal-Project"
elif [ -d "../Joomal-Project" ]; then
  PROJECT_DIR="../Joomal-Project"
elif [ -d "$HOME/Joomal-Project" ]; then
  PROJECT_DIR="$HOME/Joomal-Project"
else
  echo "❌ Error: Could not find the Joomal-Project directory."
  exit 1
fi

# Go into the project folder
cd "$PROJECT_DIR" || {
  echo "❌ Failed to enter the Joomal-Project directory."
  exit 1
}

# Shut down containers and remove volumes
docker compose down --volumes --remove-orphans

# Clean up dangling volumes
docker volume prune -f

echo "✅ Cleanup complete in: $PROJECT_DIR"

