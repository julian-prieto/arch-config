#!/usr/bin/env bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="$SCRIPT_DIR/config"
SOURCE_DIR="$HOME/.config"

DOTFILES_LIST=(
    ".gitconfig"
    ".zshrc"
)

SYNC_LIST=(
    "btop"
    "ghostty"
    "gtk3.0"
    "gtk4.0"
    "hypr"
    "mako"
    "swayosd"
    "theme"
    "walker"
    "waybar"
    "xsettingsd"
    "yay"
)

echo "=== Syncing configs to repo ==="
echo ""

mkdir -p "$CONFIG_DIR"

for item in "${SYNC_LIST[@]}"; do
    src="$SOURCE_DIR/$item"
    dst="$CONFIG_DIR/$item"

    if [ -e "$src" ]; then
        echo "Syncing $item..."
        rm -rf "$dst"
        cp -r "$src" "$dst"
    else
        echo "Warning: $src does not exist, skipping..."
    fi
done

for item in "${DOTFILES_LIST[@]}"; do
    src="$HOME/$item"
    dst="$CONFIG_DIR/$item"

    if [ -e "$src" ]; then
        echo "Syncing $item..."
        cp "$src" "$dst"
    else
        echo "Warning: $src does not exist, skipping..."
    fi
done

echo ""
echo "=== Sync complete ==="
