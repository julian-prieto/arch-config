#!/usr/bin/env bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="$SCRIPT_DIR/config"
SOURCE_DIR="$HOME/.config"

SYNC_LIST=(
    "hypr"
    "waybar"
    "dunst"
    "wofi"
    "wlogout"
    "ghostty"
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

echo ""
echo "=== Sync complete ==="
