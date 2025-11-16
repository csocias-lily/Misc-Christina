# Raycast Clipboard Screenshot Saver

Scripts to save screenshots from your Raycast clipboard history to a folder in Finder.

## 📋 Features

- **Save Current Clipboard Screenshot**: Quickly save the current clipboard image
- **Save All Clipboard Images**: Export all images from Raycast clipboard history
- Automatic timestamped filenames
- Opens destination folder in Finder after saving
- Organized storage in `~/Pictures/Clipboard Screenshots`

## 🚀 Installation

### Prerequisites

1. **Install Homebrew** (if not already installed):
   ```bash
   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
   ```

2. **Install pngpaste**:
   ```bash
   brew install pngpaste
   ```

### Setup Raycast Scripts

1. **Clone or download this repository**

2. **Add scripts to Raycast**:
   - Open Raycast preferences (⌘,)
   - Go to "Extensions" → "Add Script Directory"
   - Select the `raycast-scripts` folder from this repository
   - Or copy the scripts to your existing Raycast scripts directory

3. **Alternative: Manual Installation**
   ```bash
   # Create Raycast scripts directory if it doesn't exist
   mkdir -p ~/Documents/Raycast/Scripts

   # Copy scripts
   cp raycast-scripts/*.sh ~/Documents/Raycast/Scripts/

   # Make executable
   chmod +x ~/Documents/Raycast/Scripts/*.sh
   ```

## 📖 Usage

### Save Current Clipboard Screenshot

1. Copy an image to your clipboard (⌘C on any screenshot or image)
2. Open Raycast (⌘Space or your custom hotkey)
3. Type "Save Clipboard Screenshot"
4. Press Enter
5. The image will be saved and the folder will open in Finder

### Save All Clipboard Images

1. Open Raycast
2. Type "Save All Clipboard Images"
3. Press Enter
4. All images from your clipboard history will be saved

## 📁 Output Location

All screenshots are saved to:
```
~/Pictures/Clipboard Screenshots/
```

Files are named with timestamps:
```
Screenshot_2025-11-16_14-30-45.png
```

## 🎯 Keyboard Shortcuts

You can assign custom keyboard shortcuts in Raycast:

1. Open Raycast preferences
2. Go to "Extensions"
3. Find "Save Clipboard Screenshot"
4. Click on it and press "⌘K" → "Add Hotkey"
5. Set your preferred shortcut (e.g., ⌘⇧S)

## 🔧 Customization

### Change Output Folder

Edit the scripts and modify the `SCREENSHOTS_FOLDER` variable:

```bash
SCREENSHOTS_FOLDER="$HOME/Pictures/Clipboard Screenshots"
```

Change to your preferred location:
```bash
SCREENSHOTS_FOLDER="$HOME/Desktop/Screenshots"
# or
SCREENSHOTS_FOLDER="$HOME/Documents/My Screenshots"
```

### Change Filename Format

Modify the `FILENAME` variable in the scripts:

```bash
# Current format
FILENAME="Screenshot_${TIMESTAMP}.png"

# Alternative formats
FILENAME="clipboard_${TIMESTAMP}.png"
FILENAME="IMG_${TIMESTAMP}.png"
FILENAME="$(date +"%Y%m%d_%H%M%S").png"
```

## 🐛 Troubleshooting

### "pngpaste is not installed"

Install pngpaste:
```bash
brew install pngpaste
```

### "No image found in clipboard"

Make sure you have an image in your clipboard:
- Take a screenshot (⌘⇧4 or ⌘⇧3)
- Copy an image from a browser or app (⌘C)
- Use Raycast's clipboard history to copy an image

### Scripts don't appear in Raycast

1. Make sure scripts have the `#!/bin/bash` shebang at the top
2. Ensure scripts are executable: `chmod +x *.sh`
3. Check that Raycast has access to the script directory
4. Restart Raycast

### Permission Issues

Grant Raycast necessary permissions:
1. Open System Preferences → Security & Privacy
2. Go to "Privacy" tab
3. Grant Raycast access to "Accessibility" and "Files and Folders"

## 💡 Tips

- Use Raycast's clipboard history (⌘⇧C) to browse past clipboard items
- Assign a hotkey for quick access
- The folder automatically opens after saving, so you can preview your screenshots
- Images are saved as PNG format for best quality

## 📝 Notes

- The "Save All Clipboard Images" script attempts to access Raycast's internal database
- Raycast's clipboard database structure may change with updates
- For most reliable usage, use the "Save Current Clipboard Screenshot" command
- Images are automatically timestamped to prevent overwriting

## 🤝 Contributing

Feel free to modify these scripts for your needs or submit improvements!

## 📄 License

Free to use and modify as needed.
