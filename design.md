Desktop applicatie - Sam's Flashlight Generator / Tandencirkel to svg

Een Electron desktop app die compileert naar een .exe

Aan de hand van een diameter, in mm, wil ik een cirkel getekend hebben.
de rand van de cirkel is bedekt met driehoekjes/tandjes die naar binnen wijzen.

Configureerbare parameters:
- Hoogte van de tandjes (0.5-10mm, default 2mm)
- Min. breedte (0.5-10mm, default 1.5mm)
- Max. breedte (0.5-10mm, default 2mm)
- Modus: alle tandjes OF afwisselend (tand, vlak, tand, vlak)

Alleen de tandjes zichtbaar, geen binnenste cirkel lijn.

deze cirkel moet dan als svg bestand beschikbaar zijn om op te slaan op de lokale computer.

Build opties:
- Docker build support (geen Node.js installatie nodig)
- Portable .exe (aanbevolen voor Docker)
- NSIS installer .exe


