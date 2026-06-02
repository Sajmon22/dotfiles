#!/bin/bash
# Directory with your wallpapers
WALLPAPER_DIR="$HOME/Pictures/Wallpapers"

# Get the list of files and pass them to Rofi
# -dmenu makes Rofi act like a selector for the list we pipe in
SELECTED=$(ls "$WALLPAPER_DIR" | rofi -dmenu -p "Select Wallpaper" -i)

# If something was selected, set it
if [ -n "$SELECTED" ]; then
  awww img "$WALLPAPER_DIR/$SELECTED" --transition-type center
fi
