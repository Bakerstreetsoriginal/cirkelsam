#!/bin/bash

# Build script voor Desktop App met Docker

echo "🐳 Building Electron Desktop App met Docker..."

# Clean dist folder thoroughly
echo "Cleaning dist folder..."
if [ -d "dist" ]; then
    chmod -R 777 dist 2>/dev/null || true
    rm -rf dist
fi
mkdir -p dist

# Build de Docker image
docker build -f Dockerfile.builder -t cirkel-desktop-builder .

# Run de build with proper cleanup
docker run --rm \
  -v "$(pwd)/dist:/app/dist" \
  cirkel-desktop-builder \
  bash -c "rm -rf /app/dist/* && npm run build"

echo "✅ Build voltooid! Output in ./dist folder"


