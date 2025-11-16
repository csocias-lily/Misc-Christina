#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Save Clipboard Screenshot
# @raycast.mode compact

# Optional parameters:
# @raycast.icon 📸
# @raycast.packageName Clipboard Utils

# Documentation:
# @raycast.description Saves the current clipboard image to a Screenshots folder in your home directory
# @raycast.author Your Name
# @raycast.authorURL https://github.com/yourusername

# Set the destination folder for screenshots
SCREENSHOTS_FOLDER="$HOME/Pictures/Clipboard Screenshots"

# Create the folder if it doesn't exist
mkdir -p "$SCREENSHOTS_FOLDER"

# Generate filename with timestamp
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
FILENAME="Screenshot_${TIMESTAMP}.png"
FILEPATH="$SCREENSHOTS_FOLDER/$FILENAME"

# Check if pngpaste is installed
if ! command -v pngpaste &> /dev/null; then
    echo "❌ Error: pngpaste is not installed"
    echo "Install it with: brew install pngpaste"
    exit 1
fi

# Try to save clipboard image
if pngpaste "$FILEPATH" 2>/dev/null; then
    echo "✅ Screenshot saved: $FILENAME"
    # Open the folder in Finder
    open "$SCREENSHOTS_FOLDER"
else
    echo "❌ No image found in clipboard"
    echo "Copy an image first, then run this command"
    exit 1
fi
