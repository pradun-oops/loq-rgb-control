#!/bin/bash

# 1. Setup Directories
SAVE_DIR="$HOME/Videos/Screencasts"
mkdir -p "$SAVE_DIR"
FILENAME="$SAVE_DIR/$(date +'%Y-%m-%d_%H-%M-%S').mp4"

# 2. Toggle Logic: If it's already recording, stop it.
if pkill -INT wf-recorder; then
    notify-send -u low "Screen Record" "Recording Saved" -i media-playback-stop
    exit 0
fi

# 3. Detect Active Monitor (Trimmed and Cleaned)
# This grabs the focused monitor name and removes any extra spaces/newlines
ACTIVE_MONITOR=$(hyprctl monitors -j | jq -r '.[] | select(.focused == true) | .name' | xargs)

# 4. Recording Modes
case $1 in
    area)
        # Area mode: select with mouse
        GEOM=$(slurp)
        if [ -z "$GEOM" ]; then exit 1; fi
        wf-recorder -g "$GEOM" -f "$FILENAME" &
        notify-send -u low "Screen Record" "Area Recording Started" -i media-record
        ;;
    full)
        # Full screen: Uses the exact -o syntax you verified
        wf-recorder -o "$ACTIVE_MONITOR" -f "$FILENAME" &
        notify-send -u low "Screen Record" "Started on $ACTIVE_MONITOR" -i media-record
        ;;
esac