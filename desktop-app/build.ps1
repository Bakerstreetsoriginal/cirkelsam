# PowerShell build script voor Desktop App met Docker

Write-Host "Building Electron Desktop App met Docker..." -ForegroundColor Cyan

# Clean dist folder thoroughly
Write-Host "Cleaning dist folder..." -ForegroundColor Yellow
if (Test-Path "dist") {
    try {
        # Try to set permissions and remove
        Get-ChildItem -Path "dist" -Recurse | ForEach-Object { $_.Attributes = 'Normal' }
        Remove-Item -Recurse -Force "dist" -ErrorAction Stop
    } catch {
        Write-Host "Warning: Could not fully clean dist folder, continuing..." -ForegroundColor Yellow
    }
}
New-Item -ItemType Directory -Force -Path "dist" | Out-Null

# Build de Docker image
Write-Host "Building Docker image..." -ForegroundColor Yellow
docker build -f Dockerfile.builder -t cirkel-desktop-builder .

# Run the build with proper cleanup inside container
Write-Host "Running build..." -ForegroundColor Yellow
docker run --rm -v "${PWD}/dist:/app/dist" cirkel-desktop-builder bash -c "rm -rf /app/dist/* && npm run build"

Write-Host "Build voltooid! Output in ./dist folder" -ForegroundColor Green


