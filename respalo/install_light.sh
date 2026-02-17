#!/bin/bash
set -e

echo "Installing lightweight replication of dots-hyprland for Sway..."

# 1. Install Dependencies
# Checking for pacman.
if command -v pacman &> /dev/null; then
    echo "Detected Arch Linux. Installing packages..."
    
    # Core packages from official repos
    sudo pacman -S --needed --noconfirm sway swaybg swayidle swaylock waybar mako foot fuzzel \
        ttf-jetbrains-mono-nerd ttf-liberation noto-fonts-emoji \
        polkit-gnome grim slurp wl-clipboard network-manager-applet

    # Check for AUR helper
    if command -v yay &> /dev/null; then
        echo "Detected yay. Installing AUR packages..."
        # Explicitly remove conflicting swaylock if present
        sudo pacman -Rns --noconfirm swaylock || true
        yay -S --needed --noconfirm swaylock-effects-git swayosd-git ttf-google-sans
    elif command -v paru &> /dev/null; then
        echo "Detected paru. Installing AUR packages..."
        # Explicitly remove conflicting swaylock if present
        sudo pacman -Rns --noconfirm swaylock || true
        paru -S --needed --noconfirm swaylock-effects-git swayosd-git ttf-google-sans
    else 
        echo "No AUR helper found. Skipping AUR packages (swaylock-effects-git, swayosd-git, ttf-google-sans)."
        echo "You may need to install 'swaylock-effects-git', 'swayosd-git', and 'ttf-google-sans' manually from AUR for full functionality."
    fi

elif command -v apt &> /dev/null; then
     echo "Detected Debian/Ubuntu. Installing packages..."
     sudo apt update
     # Note: swayosd not standard in apt repos usually. May require manual build.
     sudo apt install -y sway swaybg swayidle swaylock waybar mako-notifier foot fuzzel \
        fonts-jetbrains-mono fonts-noto-color-emoji grim slurp wl-clipboard network-manager-gnome
else
    echo "Unsupported package manager. Please ensure the following are installed:"
    echo "sway, swaybg, swayidle, swaylock, waybar, mako, foot, fuzzel, grim, slurp, wl-clipboard"
fi

# 2. Setup Google Sans Font (Manual fallback)
if [ ! -d "$HOME/.local/share/fonts/GoogleSans" ] && ! fc-list | grep -i "Google Sans" >/dev/null; then
    echo "Installing Google Sans font manually..."
    mkdir -p "$HOME/.local/share/fonts/GoogleSans"
    # Download font files (using a reliable source or placeholder if not available)
    # Using a placeholder message strictly as direct downloads can be flaky.
    echo "NOTE: Google Sans font not found. Please install 'ttf-google-sans' from AUR or download manually to ~/.local/share/fonts."
fi

# 3. Reload Sway
echo "Reloading Sway configuration..."
swaymsg reload 2>/dev/null || echo "Sway not running, please start it with 'sway'."

echo "Installation Complete! Use Super+Shift+C to reload Sway if you are already in it."
