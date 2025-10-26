const { app, BrowserWindow, ipcMain, dialog, Menu } = require('electron');
const path = require('path');
const fs = require('fs');

// Disable menu for faster startup
Menu.setApplicationMenu(null);

// Optimize app flags for faster startup
app.commandLine.appendSwitch('disable-features', 'OutOfBlinkCors');
app.commandLine.appendSwitch('disable-background-timer-throttling');
app.commandLine.appendSwitch('disable-renderer-backgrounding');

let mainWindow;

function createWindow() {
    mainWindow = new BrowserWindow({
        width: 1000,
        height: 800,
        show: false, // Don't show until ready
        backgroundColor: '#667eea', // Match gradient for smooth appearance
        webPreferences: {
            nodeIntegration: false,
            contextIsolation: true,
            preload: path.join(__dirname, 'preload.js'),
            enableRemoteModule: false,
            spellcheck: false, // Disable spellcheck for faster startup
            v8CacheOptions: 'code' // Enable V8 code caching
        }
    });

    mainWindow.loadFile('index.html');

    // Show window when ready to prevent flash
    mainWindow.once('ready-to-show', () => {
        mainWindow.show();
    });

    // Open DevTools in development
    // mainWindow.webContents.openDevTools();
}

app.whenReady().then(createWindow);

app.on('window-all-closed', () => {
    if (process.platform !== 'darwin') {
        app.quit();
    }
});

app.on('activate', () => {
    if (BrowserWindow.getAllWindows().length === 0) {
        createWindow();
    }
});

// Handle SVG save
ipcMain.handle('save-svg', async (event, svgContent, diameter) => {
    const result = await dialog.showSaveDialog(mainWindow, {
        title: 'SVG Opslaan',
        defaultPath: `cirkel_${diameter}mm.svg`,
        filters: [
            { name: 'SVG Files', extensions: ['svg'] },
            { name: 'All Files', extensions: ['*'] }
        ]
    });

    if (!result.canceled && result.filePath) {
        try {
            fs.writeFileSync(result.filePath, svgContent, 'utf-8');
            return { success: true, path: result.filePath };
        } catch (error) {
            return { success: false, error: error.message };
        }
    }

    return { success: false, canceled: true };
});


