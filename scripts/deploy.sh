#!/usr/bin/env bash
set -e

echo "[DEPLOY] Launching continuous deployment pipeline step..."

CONTAINER_NAME="devops-lab1-app-container"
PORT=3000

if command -v docker-compose >/dev/null 2>&1 || docker compose version >/dev/null 2>&1; then
    echo "[DEPLOY] Using Docker Compose to deploy container stack..."
    docker compose down --remove-orphans || true
    docker compose up -d --build
else
    echo "[DEPLOY] Using direct Docker CLI to run deployment..."
    docker stop "${CONTAINER_NAME}" 2>/dev/null || true
    docker rm "${CONTAINER_NAME}" 2>/dev/null || true
    docker run -d --name "${CONTAINER_NAME}" -p "${PORT}:${PORT}" --restart unless-stopped devops-lab1-app:latest
fi

echo "[DEPLOY] Deployment executed successfully. Verifying application health..."
./scripts/healthcheck.sh
