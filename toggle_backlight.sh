#!/bin/bash

# Define paths for your specific setup
SCRIPT_DIR="/home/pradun/.config/scripts"
STATE_FILE="/tmp/rgb_power_state"

# Initialize state file if it doesn't exist
if [ ! -f "$STATE_FILE" ]; then 
    echo 0 > "$STATE_FILE"
fi

STATE=$(cat "$STATE_FILE")

if [ "$STATE" -eq "0" ]; then
    # Update state to ON
    echo 1 > "$STATE_FILE"
    
    # Execute the adaptive preset from your scripts folder
    if [ -f "$SCRIPT_DIR/apply_preset.sh" ]; then
        bash "$SCRIPT_DIR/apply_preset.sh" 0
    else
        # Fallback to white if apply_preset.sh is missing
        legionaura static ffffff
    fi
else
    # Kill the lights and update state to OFF
    legionaura off
    echo 0 > "$STATE_FILE"
fi
