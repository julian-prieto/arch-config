#!/usr/bin/env bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PACKAGES=(
    "bluetui"
    "cliphist"
    "btop"
    "elephant"
    "elephant-calc"
    "elephant-desktopapplications"
    "elephant-providerlist"
    "elephant-websearch"
    "ghostty"
    "git"
    "gnome-themes-extra"
    "base-devel"
    "grim"
    "hypridle"
    "hyprpaper"
    "hyprpicker"
    "hyprpolkitagent"
    "jq"
    "libnotify"
    "mako"
    "nautilus"
    "nwg-look"
    "oh-my-zsh-git"
    "opencode"
    "impala"
    "pavucontrol"
    "satty"
    "slurp"
    "swayosd"
    "waybar"
    "wf-recorder"
    "wiremix"
    "walker-bin"
    "wl-clipboard"
    "xdg-desktop-portal-gtk"
    "yaru-icon-theme"
    "google-chrome"
    "cursor-bin"
    "spotify"
    "starship"
    "ttf-jetbrains-mono-nerd"
    "zsh"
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
