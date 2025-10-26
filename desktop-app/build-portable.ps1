# PowerShell build script voor Desktop App met Docker (portable versie)

Write-Host "Building Electron Desktop App met Docker (Portable)..." -ForegroundColor Cyan

# Clean dist folder
Write-Host "Cleaning dist folder..." -ForegroundColor Yellow
if (Test-Path "dist") {
    Remove-Item -Recurse -Force "dist"
}

# Build de Docker image
Write-Host "Building Docker image..." -ForegroundColor Yellow
docker build -f Dockerfile.builder -t cirkel-desktop-builder .

# Run de build voor portable versie
Write-Host "Running build (portable)..." -ForegroundColor Yellow
docker run --rm -v "${PWD}/dist:/app/dist" cirkel-desktop-builder npx electron-builder --win portable --x64

Write-Host "Build voltooid! Portable .exe in ./dist folder" -ForegroundColor Green
Write-Host "Portable .exe kan direct worden uitgevoerd zonder installatie" -ForegroundColor Cyan

