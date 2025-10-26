# PowerShell build script voor Desktop App met Docker

Write-Host "Building Electron Desktop App met Docker..." -ForegroundColor Cyan

# Clean dist folder
Write-Host "Cleaning dist folder..." -ForegroundColor Yellow
if (Test-Path "dist") {
    Remove-Item -Recurse -Force "dist"
}

# Build de Docker image
Write-Host "Building Docker image..." -ForegroundColor Yellow
docker build -f Dockerfile.builder -t cirkel-desktop-builder .

# Run de build
Write-Host "Running build..." -ForegroundColor Yellow
docker run --rm -v "${PWD}/dist:/app/dist" cirkel-desktop-builder npm run build

Write-Host "Build voltooid! Output in ./dist folder" -ForegroundColor Green


