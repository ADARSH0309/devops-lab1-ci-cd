#!/usr/bin/env bash
set -e

echo "[BUILD] Starting build process for DevOps Lab 1 Application..."

IMAGE_NAME="devops-lab1-app"
BUILD_TAG=${1:-"latest"}

echo "[BUILD] Building Docker image: ${IMAGE_NAME}:${BUILD_TAG}"
docker build -t "${IMAGE_NAME}:${BUILD_TAG}" -t "${IMAGE_NAME}:latest" .

echo "[BUILD] Docker image successfully built:"
docker images | grep "${IMAGE_NAME}"
