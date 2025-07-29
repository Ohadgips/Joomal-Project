#!/bin/bash

echo "🧹 Cleaning up Docker environment..."

# Stop and remove all containers defined in docker-compose.yml
docker compose down --volumes --remove-orphans

# Optional: Remove all Docker images (commented out to avoid full cleanup)
# docker rmi $(docker images -q)

# Optional: Remove dangling volumes (if any remain)
docker volume prune -f

echo "✅ Cleanup complete. Environment is now clean."
