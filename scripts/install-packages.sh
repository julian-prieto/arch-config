#!/usr/bin/env bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PACKAGES=(
    "bluetui"
    "wofi"
    "btop"
    "ghostty"
    "git"
    "base-devel"
    "grim"
    "hyprpaper"
    "hyprpicker"
    "hyprpolkitagent"
    "jq"
    "libnotify"
    "opencode"
    "impala"
    "pavucontrol"
    "satty"
    "slurp"
    "waybar"
    "wf-recorder"
    "wiremix"
    "wl-clipboard"
    "google-chrome"
    "cursor-bin"
    "spotify"
    "ttf-jetbrains-mono-nerd"
)

echo "Installing packages with yay..."
for pkg in "${PACKAGES[@]}"; do
    if pacman -Qi "$pkg" &>/dev/null; then
        echo "  $pkg already installed, skipping..."
    else
        echo "  Installing $pkg..."
        yay -S --noconfirm "$pkg"
    fi
done

echo "Done!"
