# Cirkel met Driehoekjes - Desktop App

Een desktop applicatie (Windows .exe) voor het genereren van cirkels met driehoekjes aan de rand.

## Functionaliteit

- Voer een diameter in (mm)
- Genereer een cirkel met driehoekjes die naar binnen wijzen
- Driehoekjes: hoogte 2mm, breedte tussen 1.5-2mm (random)
- Opslaan als SVG bestand op je computer

## Installatie

### Optie 1: Met Docker (Aanbevolen - geen lokale dependencies nodig!)

**Vereisten:**
- Docker

**Build met Docker:**

Windows (PowerShell):
```powershell
.\build.ps1
```

Linux/macOS:
```bash
chmod +x build.sh
./build.sh
```

Of met docker compose:
```bash
docker compose run --rm builder
```

De .exe wordt aangemaakt in de `dist` folder.

### Optie 2: Lokaal (traditioneel)

**Vereisten:**
- Node.js (versie 22 LTS of hoger)
- npm (komt met Node.js)

**Stappen:**

1. Navigeer naar de desktop-app folder:
   ```bash
   cd desktop-app
   ```

2. Installeer dependencies:
   ```bash
   npm install
   ```

## Gebruik

### Development modus

Start de applicatie in development modus:
```bash
npm start
```

### Build naar .exe

**Met Docker (geen Node.js nodig):**

Portable versie (aanbevolen voor Docker):
```bash
.\build-portable.ps1 # Windows PowerShell
# of
./build-portable.sh  # Linux/macOS
```

NSIS Installer (kan problemen geven in Docker):
```bash
.\build.ps1          # Windows PowerShell
# of
./build.sh           # Linux/macOS
```

**Zonder Docker (lokaal):**
```bash
npm run build              # NSIS installer
# of
npm run build-portable     # Portable .exe
```

De .exe wordt aangemaakt in de `dist` folder.

> **Note:** Als je problemen hebt met NSIS builds in Docker, gebruik dan de portable versie. Deze werkt betrouwbaarder in Docker/Linux omgevingen.

### Build voor alle platforms

Build voor Windows, Linux en Mac:
```bash
npm run build-all
```

## Features

- 🖥️ Native desktop applicatie
- ⚡ Geoptimaliseerd voor snelle opstart (~400-600ms)
- 🔄 **Twee modi**: Alle tandjes OF afwisselend (tand, vlak, tand, vlak)
- ⚙️ **Configureerbare parameters**: Hoogte en breedte van tandjes aanpasbaar
- ✨ Modern en responsive design
- 🎨 Mooie gradient kleuren
- 💾 Native save dialog voor SVG bestanden
- 🔢 Real-time preview van de cirkel
- 📦 Compileert naar standalone .exe bestand
- 🐳 Docker build support (geen Node.js installatie nodig!)

## ⚡ Performance

Deze app is zwaar geoptimaliseerd voor snelheid:
- **V8 Code Caching**: 30% snellere opstart na eerste run
- **Ready-to-Show**: Geen witte flash bij opstarten
- **Minimal Preload**: Alleen essentiële code geladen
- **Menu Disabled**: ~50-100ms sneller
- **Asar Compression**: Snellere disk I/O

Zie [PERFORMANCE.md](PERFORMANCE.md) voor details.


