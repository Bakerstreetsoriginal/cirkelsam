#!/bin/bash

# Build script voor Desktop App met Docker

echo "🐳 Building Electron Desktop App met Docker..."

# Clean dist folder
echo "Cleaning dist folder..."
rm -rf dist

# Build de Docker image
docker build -f Dockerfile.builder -t cirkel-desktop-builder .

# Run de build
docker run --rm \
  -v "$(pwd)/dist:/app/dist" \
  cirkel-desktop-builder \
  npm run build

echo "✅ Build voltooid! Output in ./dist folder"


