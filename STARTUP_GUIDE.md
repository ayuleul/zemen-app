# Adding Zemen App to Startup Menu

## Overview

This guide shows you how to make your Zemen Ethiopian Calendar app launch automatically when you log into your Mac.

## Prerequisites

Before adding to startup, you need to build and install the app:

### Option 1: Build for Development

1. Open the project in Xcode
2. Select **Product > Build** (⌘+B)
3. Right-click on the app in the Products folder
4. Select **"Show in Finder"**
5. Copy the app to your **Applications** folder

### Option 2: Archive and Install

1. Open the project in Xcode
2. Select **Product > Archive**
3. Click **"Distribute App"**
4. Choose **"Copy App"**
5. Save to **Applications** folder

## Method 1: GUI Method (Recommended)

### Step 1: Open System Preferences

- Click the Apple menu (🍎) in the top-left corner
- Select **"System Preferences"** (or **"System Settings"** on newer macOS)

### Step 2: Navigate to Login Items

- Click on **"Users & Groups"**
- Select your user account
- Click the **"Login Items"** tab

### Step 3: Add Your App

- Click the **"+"** button
- Navigate to **Applications** folder
- Select **"Zemen.app"**
- Make sure the checkbox next to it is **checked**

## Method 2: Terminal Method

### Step 1: Make Scripts Executable

```bash
chmod +x add_to_startup.sh check_startup_status.sh
```

### Step 2: Check Current Status

```bash
./check_startup_status.sh
```

### Step 3: Add to Startup

```bash
./add_to_startup.sh
```

## Method 3: Manual Terminal Command

If you prefer to do it manually:

```bash
# Add to startup
osascript -e 'tell application "System Events" to make login item at end with properties {path:"/Applications/Zemen.app", hidden:false}'

# Check current login items
osascript -e 'tell application "System Events" to get the name of every login item'

# Remove from startup (if needed)
osascript -e 'tell application "System Events" to delete login item "Zemen"'
```

## Verification

After adding to startup:

1. Log out and log back in
2. The app should launch automatically
3. Check **System Preferences > Users & Groups > Login Items** to confirm

## Troubleshooting

### App Not Found

- Make sure the app is in the **Applications** folder
- Check the app name is exactly **"Zemen.app"**

### Permission Issues

- Go to **System Preferences > Security & Privacy > Privacy**
- Select **"Accessibility"** from the left sidebar
- Add **Terminal** to the list if using terminal method

### App Doesn't Start

- Check if the app launches normally when double-clicked
- Verify the app path in Login Items
- Try removing and re-adding the app

## Removing from Startup

### GUI Method:

1. Go to **System Preferences > Users & Groups > Login Items**
2. Select **"Zemen"** from the list
3. Click the **"-"** button

### Terminal Method:

```bash
osascript -e 'tell application "System Events" to delete login item "Zemen"'
```

## Notes

- The app will start hidden by default (you can change this in Login Items)
- Startup apps launch after your desktop appears
- You can have multiple startup items
- Changes take effect on the next login
