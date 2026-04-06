#!/bin/bash

# 1. Get the path and strip the trailing colon and whitespace
# We use 'sed' to remove the last character if it is a colon
CURRENT_WALLPAPER=$(swww query | awk -F 'currently displaying: image: ' '{print $2}' | head -n 1 | sed 's/:$//' | xargs)

# 2. Path to WhiteSur script
THEME_DIR="/home/pradun/Pictures/Wallpapers/WhiteSur-gtk-theme"

# 3. Validation & Execution
if [ -f "$CURRENT_WALLPAPER" ]; then
    echo "Found clean path: '$CURRENT_WALLPAPER'"
    cd "$THEME_DIR" || exit
    sudo ./tweaks.sh -g -b "$CURRENT_WALLPAPER"
    notify-send "GDM Sync" "Login screen updated successfully."
else
    echo "ERROR: Image not found at '$CURRENT_WALLPAPER'"
    notify-send "GDM Error" "Invalid path: $CURRENT_WALLPAPER"
    exit 1
fi