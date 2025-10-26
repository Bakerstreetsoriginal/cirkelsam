const { contextBridge, ipcRenderer } = require('electron');

// Minimal preload - only expose what's needed for faster startup
contextBridge.exposeInMainWorld('electronAPI', {
    saveSVG: (svgContent, diameter) => ipcRenderer.invoke('save-svg', svgContent, diameter)
});


