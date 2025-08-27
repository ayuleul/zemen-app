#!/bin/bash

# Script to check if Zemen app is in startup items

echo "Checking startup items for Zemen app..."

# Check if the app exists
APP_PATH="/Applications/Zemen.app"
if [ ! -d "$APP_PATH" ]; then
    echo "❌ App not found at: $APP_PATH"
    echo ""
    echo "To build and install the app:"
    echo "1. Open the project in Xcode"
    echo "2. Select Product > Archive"
    echo "3. Click 'Distribute App'"
    echo "4. Choose 'Copy App' and save to Applications folder"
    echo ""
    echo "Or for development:"
    echo "1. In Xcode, select Product > Build"
    echo "2. Right-click on the app in Products folder"
    echo "3. Select 'Show in Finder'"
    echo "4. Copy the app to Applications folder"
    exit 1
fi

# Check if app is in login items
LOGIN_ITEMS=$(osascript -e 'tell application "System Events" to get the name of every login item')

if echo "$LOGIN_ITEMS" | grep -q "Zemen"; then
    echo "✅ Zemen is already in startup items!"
    echo "Current login items:"
    echo "$LOGIN_ITEMS"
else
    echo "❌ Zemen is not in startup items yet."
    echo "Run: ./add_to_startup.sh"
fi
