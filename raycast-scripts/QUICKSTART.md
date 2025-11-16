# Quick Start Guide

## Installation (5 minutes)

### Step 1: Install pngpaste
Open Terminal and run:
```bash
brew install pngpaste
```

If you don't have Homebrew, install it first:
```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

### Step 2: Add to Raycast

**Option A: Via Raycast Settings**
1. Open Raycast → Preferences (⌘,)
2. Go to "Extensions" tab
3. Click "+" → "Add Script Directory"
4. Select the `raycast-scripts` folder

**Option B: Copy to Raycast Scripts**
```bash
# Copy scripts to Raycast
cp -r raycast-scripts ~/Documents/Raycast/Scripts/clipboard-tools
chmod +x ~/Documents/Raycast/Scripts/clipboard-tools/*.sh
```

### Step 3: Use It!

1. Copy any screenshot or image (⌘C)
2. Open Raycast (⌘Space)
3. Type "Save Clipboard Screenshot"
4. Press Enter

Done! Your screenshot is saved to `~/Pictures/Clipboard Screenshots/`

## Recommended Setup

### Add a Hotkey
1. Open Raycast → Preferences
2. Go to Extensions
3. Find "Save Clipboard Screenshot"
4. Press ⌘K → "Add Hotkey"
5. Set to ⌘⇧S (or your preference)

Now you can save any clipboard image with a single hotkey!

## Common Workflow

```
1. Take screenshot (⌘⇧4)
2. Press your hotkey (⌘⇧S)
3. Screenshot saved!
```

Or browse clipboard history:
```
1. Open Raycast clipboard history (⌘⇧C)
2. Find an image
3. Press Enter to copy it
4. Run "Save Clipboard Screenshot"
```

## Need Help?

See the full [README.md](README.md) for detailed documentation and troubleshooting.
