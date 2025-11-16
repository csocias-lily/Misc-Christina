#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Save All Clipboard Images
# @raycast.mode fullOutput

# Optional parameters:
# @raycast.icon 🖼️
# @raycast.packageName Clipboard Utils

# Documentation:
# @raycast.description Saves all images from Raycast clipboard history to a Screenshots folder
# @raycast.author Your Name
# @raycast.authorURL https://github.com/yourusername

# Set the destination folder for screenshots
SCREENSHOTS_FOLDER="$HOME/Pictures/Clipboard Screenshots"

# Create the folder if it doesn't exist
mkdir -p "$SCREENSHOTS_FOLDER"

# Raycast stores clipboard history in SQLite database
RAYCAST_DB="$HOME/Library/Application Support/com.raycast.macos/clipboard.db"

# Check if Raycast database exists
if [ ! -f "$RAYCAST_DB" ]; then
    echo "❌ Error: Raycast clipboard database not found"
    echo "Make sure Raycast is installed and clipboard history is enabled"
    exit 1
fi

# Check if sqlite3 is available
if ! command -v sqlite3 &> /dev/null; then
    echo "❌ Error: sqlite3 is not installed"
    exit 1
fi

echo "🔍 Searching for images in Raycast clipboard history..."
echo ""

# Query the database for image entries
# Note: This is a simplified approach - the actual schema may vary
SAVED_COUNT=0

# Get clipboard items (this accesses Raycast's internal database)
# The actual implementation may need to be adjusted based on Raycast's current schema
sqlite3 "$RAYCAST_DB" "SELECT content FROM clipboard_items WHERE type LIKE '%image%' ORDER BY created_at DESC LIMIT 50;" 2>/dev/null | while IFS= read -r content; do
    if [ -n "$content" ]; then
        TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S-%N")
        FILENAME="Screenshot_${TIMESTAMP}.png"
        FILEPATH="$SCREENSHOTS_FOLDER/$FILENAME"

        # Try to decode and save the image
        echo "$content" | base64 -D > "$FILEPATH" 2>/dev/null

        if [ $? -eq 0 ] && [ -s "$FILEPATH" ]; then
            echo "✅ Saved: $FILENAME"
            SAVED_COUNT=$((SAVED_COUNT + 1))
        else
            rm -f "$FILEPATH"
        fi
    fi
done

if [ $SAVED_COUNT -eq 0 ]; then
    echo "ℹ️  No images found in clipboard history or unable to access Raycast database"
    echo ""
    echo "📝 Note: Raycast's clipboard database structure may have changed."
    echo "Use the 'Save Clipboard Screenshot' command instead to save the current clipboard image."
else
    echo ""
    echo "✅ Saved $SAVED_COUNT images to: $SCREENSHOTS_FOLDER"
    # Open the folder in Finder
    open "$SCREENSHOTS_FOLDER"
fi
