#!/bin/bash

# Build script voor Desktop App met Docker (portable versie - makkelijker in Docker)

echo "🐳 Building Electron Desktop App met Docker (Portable)..."

# Clean dist folder thoroughly
echo "Cleaning dist folder..."
if [ -d "dist" ]; then
    chmod -R 777 dist 2>/dev/null || true
    rm -rf dist
fi
mkdir -p dist

# Build de Docker image
docker build -f Dockerfile.builder -t cirkel-desktop-builder .

# Run de build voor portable versie with proper cleanup
docker run --rm \
  -v "$(pwd)/dist:/app/dist" \
  cirkel-desktop-builder \
  bash -c "rm -rf /app/dist/* && npx electron-builder --win portable --x64"

echo "✅ Build voltooid! Portable .exe in ./dist folder"
echo "📦 Portable .exe kan direct worden uitgevoerd zonder installatie"

