# Sam's Flashlight Generator

Een Electron desktop applicatie voor het genereren van cirkels met tandjes/driehoekjes aan de rand, exporteerbaar als SVG bestand.

## 📋 Project Beschrijving

Deze desktop applicatie genereert een cirkel met driehoekjes die naar binnen wijzen - perfect voor het maken van patronen voor flashlights of andere projecten.

### Functionaliteit

- ✏️ Voer een diameter in (mm)
- 🔺 Genereer een cirkel met tandjes/driehoekjes die naar binnen wijzen
- 🔄 **Twee modi**:
  - **Alle Tandjes**: Doorlopende tandjes rondom de cirkel
  - **Afwisselend**: Tand, vlak, tand, vlak patroon
- ⚙️ **Configureerbare parameters**:
  - Hoogte van tandjes (0.5-10mm)
  - Minimale breedte (0.5-10mm)
  - Maximale breedte (0.5-10mm)
- 📐 Tandjes worden willekeurig gegenereerd binnen de ingestelde breedte range
- 💾 Opslaan als SVG bestand
- 🎨 Modern en gebruiksvriendelijk interface

## 📁 Project Structuur

```
cirkelsam/
├── desktop-app/         # Electron desktop app (.exe)
│   ├── package.json
│   ├── main.js
│   ├── preload.js
│   ├── index.html
│   ├── Dockerfile
│   ├── Dockerfile.builder
│   ├── docker-compose.yml
│   ├── build.ps1        # Windows build script
│   ├── build.sh         # Linux/macOS build script
│   ├── build-portable.ps1
│   ├── build-portable.sh
│   └── README.md
│
├── design.md            # Originele design specificaties
├── CHANGELOG.md         # Versie geschiedenis
└── README.md            # Dit bestand
```

## 🚀 Quick Start

### Optie 1: Met Docker (Aanbevolen - geen Node.js nodig!)

**Portable versie (direct uitvoerbaar):**
```powershell
cd desktop-app
.\build-portable.ps1     # Windows
```

```bash
cd desktop-app
./build-portable.sh      # Linux/macOS
```

**NSIS Installer:**
```powershell
cd desktop-app
.\build.ps1              # Windows
```

### Optie 2: Zonder Docker

**Vereisten:**
- Node.js 22 LTS
- npm

**Stappen:**
```bash
cd desktop-app
npm install
npm start                # Development modus

# Of build naar .exe:
npm run build            # NSIS installer
npm run build-portable   # Portable .exe
```

## 💻 Vereisten

### Met Docker (aanbevolen)
- 🐳 Alleen Docker

### Zonder Docker
- Node.js 22 LTS
- npm

### 🎉 Met Docker heb je geen lokale dependencies nodig!

## 🎯 Gebruik

1. **Start de applicatie**
2. **Voer een diameter in** in millimeters
3. **Klik op "Genereer Cirkel"** om de cirkel met tandjes te genereren
4. **Opslaan als SVG** - native file dialog voor lokale opslag

## 📊 Technische Details

### SVG Generatie Algoritme

Het algoritme werkt als volgt:

1. Bereken de straal uit de diameter
2. Bereken de binnenstraal (straal - driehoek hoogte)
3. Bereken de omtrek om het aantal driehoekjes te bepalen
4. Voor elke driehoek:
   - Genereer een willekeurige breedte tussen 1.5-2mm
   - Bereken drie punten:
     - Twee punten op de buitenste cirkel (basis van driehoek)
     - Een punt op de binnenste cirkel (top, wijzend naar binnen)
5. Render als SVG met passende kleuren en styling

### Technologieën

- Electron 33
- Node.js 22 LTS
- HTML/CSS/JavaScript
- electron-builder 25 voor .exe compilatie
- 🐳 Docker builder containers (optioneel)

### Versies (Oktober 2025)

- **Node.js**: 22 LTS (Bookworm)
- **Electron**: 33.0.0
- **electron-builder**: 25.1.7
- **Docker Base**: node:22-bookworm

## 🎨 Design Keuzes

- **Gradient achtergrond**: Modern en aantrekkelijk (#667eea → #764ba2)
- **Paarse driehoekjes**: Contrast met lichte achtergrond
- **Responsive layout**: Werkt op alle schermformaten
- **Real-time preview**: Direct zien wat je genereert
- **Native file dialog**: OS-specifieke save dialogs

## 🐳 Docker Build Support

Alle builds kunnen worden gedaan met Docker - geen lokale installatie van Node.js nodig!

**Voordelen:**
- ✅ Geen lokale dependencies (Node.js) nodig
- ✅ Consistente builds op elk platform
- ✅ Geïsoleerde build omgeving
- ✅ CI/CD ready

**Note:** Voor Docker builds werkt de portable versie het meest betrouwbaar. NSIS installers kunnen soms issues hebben met signing in Docker/Linux omgevingen.

## 📝 Licentie

MIT License - vrij te gebruiken voor eigen projecten

## 📞 Support

Zie de [Desktop App README](desktop-app/README.md) voor meer gedetailleerde instructies.

## 🔄 Changelog

Zie [CHANGELOG.md](CHANGELOG.md) voor versie geschiedenis en updates.
