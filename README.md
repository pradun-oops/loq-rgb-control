 Lenovo LOQ RGB Controller for Hyprland

This repository contains custom scripts to control the 4-zone RGB keyboard on a Lenovo LOQ laptop (NVIDIA 3050 model) running Fedora 43 with Hyprland.

## Features
- **Toggle Power**: Turn RGB on/off with state tracking.
- **Adaptive Theme**: Automatically syncs keyboard color with your Dank Material Shell (DMS) system theme.
- **Presets**: 9 built-in lighting presets (Static, Wave, Breathing, etc.).

## Prerequisites: Install legionaura
These scripts rely on `legionaura`, a CLI tool for Lenovo Legion/LOQ backlights.

### Installation on Fedora:
1. **Install dependencies:**
   ```bash
   sudo dnf install rust cargo hidapi-devel

    Clone and Build:
    Bash

2. git clone [https://github.com/4e6/legionaura.git](https://github.com/4e6/legionaura.git)
    cd legionaura
    cargo build --release

3. Move to Path:
    Bash
    sudo cp target/release/legionaura /usr/local/bin/

4. Set Permissions (Important):
    To run without sudo, create a udev rule:
    Bash
    echo 'KERNEL=="hidraw*", ATTRS{idVendor}=="048d", ATTRS{idProduct}=="c965", MODE="0666"' | sudo tee /etc/udev/rules.d/99-lenovo-backlight.rules
    sudo udevadm control --reload-rules && sudo udevadm trigger

5. Setup Instructions

    Clone this repo to ~/.config/scripts/.

    Make scripts executable: chmod +x *.sh.

    Update the CONFIG_FILE path in toggle_backlight.sh to point to your colors.conf.

6. Hyprland Integration

Add these to your hyprland.conf:
Bash

# Toggle Keybind
bind = , XF86KbdBrightnessToggle, exec, ~/.config/scripts/toggle_backlight.sh

# Auto-update on theme change (requires 'entr')
exec-once = find ~/.config/hypr/dms/colors.conf | entr -n ~/.config/scripts/toggle_backlight.sh refresh
