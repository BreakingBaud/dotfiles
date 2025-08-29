#!/usr/bin/env sh

WALLPAPER_DIR=~/Wallpapers/
SELECTED_WALL=$(hellpaper "$WALLPAPER_DIR")

# Exit if no wallpaper was selected (e.g., user pressed ESC)
if [ -z "$SELECTED_WALL" ]; then
    echo "No wallpaper selected."
    exit 1
fi

swww img "$SELECTED_WALL"

# hellwal -i "$SELECTED_WALL"
