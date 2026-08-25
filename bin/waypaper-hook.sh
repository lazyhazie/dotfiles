#!/bin/bash
# 1. Capture the absolute path of the wallpaper passed by Waypaper
WALLPAPER_PATH="$1"

# 2. Run Pywal using its absolute location (Swap path if yours is different)
/home/lazyhazie/.local/bin/wal -i "$WALLPAPER_PATH" -n -q

# 3. Copy Pywal's dedicated, clean Waybar stylesheet to your config
cp /home/lazyhazie/.cache/wal/colors-waybar.css /home/lazyhazie/.config/waybar/colors.css

# 4. Tells Waybar to immediately reload its style layer
/usr/bin/killall -SIGUSR2 waybar

# 5. Extract Hex codes cleanly from Pywal's output
P_HEX=$(/usr/bin/grep '"color4"' /home/lazyhazie/.cache/wal/colors.json | /usr/bin/awk -F '"' '{print $4}' | /usr/bin/sed 's/#//')
B_HEX=$(/usr/bin/grep '"color0"' /home/lazyhazie/.cache/wal/colors.json | /usr/bin/awk -F '"' '{print $4}' | /usr/bin/sed 's/#//')

# 6. Force Hyprland to update its window borders live using absolute hyprctl paths
/usr/bin/hyprctl eval "hl.config({ general = { ['col.active_border'] = 'rgba(${P_HEX}ff)' } })"
/usr/bin/hyprctl eval "hl.config({ general = { ['col.inactive_border'] = 'rgba(${B_HEX}ff)' } })"

