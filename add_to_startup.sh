#!/bin/bash

# Script to add Zemen app to macOS startup items

echo "Adding Zemen app to startup items..."

# Get the current user
CURRENT_USER=$(whoami)

# Path to the app (assuming it's in the Applications folder)
APP_PATH="/Applications/Zemen.app"

# Check if the app exists in Applications
if [ ! -d "$APP_PATH" ]; then
    echo "App not found in Applications folder."
    echo "Please build and install the app first, or provide the correct path."
    echo "Current app path: $APP_PATH"
    exit 1
fi

# Add to login items using osascript
osascript << EOF
tell application "System Events"
    make login item at end with properties {path:"$APP_PATH", hidden:false}
end tell
EOF

if [ $? -eq 0 ]; then
    echo "✅ Successfully added Zemen to startup items!"
    echo "The app will now launch automatically when you log in."
else
    echo "❌ Failed to add app to startup items."
    echo "You may need to grant accessibility permissions to Terminal."
fi

echo ""
echo "To remove from startup later, go to:"
echo "System Preferences > Users & Groups > Login Items"
