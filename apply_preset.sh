#!/bin/bash

# Configuration paths
STATE_FILE="/tmp/rgb_power_state"
CONFIG_FILE="/home/pradun/.config/hypr/dms/colors.conf"

# Check state
if [ -f "$STATE_FILE" ]; then
    STATE=$(cat "$STATE_FILE")
else
    STATE=0
fi

if [ "$STATE" -ne "1" ]; then
    exit 0
fi

case $1 in
    0) # ADAPTIVE THEME PRESET
        if [ -f "$CONFIG_FILE" ]; then
            # Improved extraction: find $primary, get text between (), and strip spaces
            HEX_COLOR=$(grep -m 1 "\$primary" "$CONFIG_FILE" | cut -d'(' -f2 | cut -d')' -f1 | tr -d '[:space:]')
            
            # Debugging: Uncomment the line below to see the color in your terminal
            # echo "Detected Color: $HEX_COLOR"

            if [[ $HEX_COLOR =~ ^[0-9a-fA-F]{6}$ ]]; then
                # Apply to all 4 zones of the Lenovo LOQ
                legionaura static "$HEX_COLOR" "$HEX_COLOR" "$HEX_COLOR" "$HEX_COLOR"
            else
                # Fallback if the extracted string isn't a valid hex code
                legionaura static ffffff
            fi
        else
            legionaura static ffffff
        fi
        ;;
    1) legionaura static 00ff44 ;;
    2) legionaura static 0000ff ;;
    3) legionaura static ff0000 ;;
    4) legionaura static 00ffff ff00ff 00ffff ff00ff ;; 
    5) legionaura static ff0000 00ff00 0000ff ffff00 ;; 
    6) legionaura static ff4400 ff8800 ffaa00 ffff00 ;; 
    7) legionaura wave ltr --speed 2 ;;                 
    8) legionaura breath 00ff00 --speed 2 ;;            
    9) legionaura hue --speed 2 ;;                      
    *) echo "Usage: $0 {0-9}" ;;                         
esac
