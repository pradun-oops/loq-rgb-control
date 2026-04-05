#!/bin/bash

LAPTOP="eDP-1"
EXTERNAL=$(hyprctl monitors -j | jq -r '.[] | select(.name != "eDP-1") | .name' | head -n 1)

if [ -z "$EXTERNAL" ]; then
    notify-send -u low "Monitor System" "No external monitor to toggle."
    exit 1
fi

# Check if laptop is currently off
IS_OFF=$(hyprctl monitors -j | jq -r ".[] | select(.name == \"$LAPTOP\")" | wc -l)

if [ "$IS_OFF" -eq 0 ]; then
    # --- ACTIVATE DUAL MONITOR (Laptop on Left) ---
    notify-send -u low "Monitor System" "Dual Mode: Laptop on Left (144Hz)"
    
    # External stays at 0,0 (Center)
    hyprctl keyword monitor "$EXTERNAL, 1920x1080@144, 0x0, 1"
    # Laptop goes to -1920,0 (Left)
    hyprctl keyword monitor "$LAPTOP, 1920x1080@144, -1920x0, 1"
else
    # --- RETURN TO EXTERNAL ONLY ---
    notify-send -u low "Monitor System" "Returning to External Only"
    
    for i in {1..10}; do
        hyprctl dispatch moveworkspacetoactivemonitor "$i" "$EXTERNAL"
    done
    
    hyprctl keyword monitor "$LAPTOP, disable"
fi