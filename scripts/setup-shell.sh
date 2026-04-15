#!/usr/bin/env bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_USER="${SUDO_USER:-$USER}"
ZSH_BIN="$(command -v zsh)"

if [ -z "$ZSH_BIN" ]; then
    echo "Could not find zsh in PATH"
    exit 1
fi

if [ "$(getent passwd "$TARGET_USER" | cut -d: -f7)" != "$ZSH_BIN" ]; then
    echo "Setting default shell to zsh for $TARGET_USER..."
    if [ "$EUID" -eq 0 ]; then
        usermod --shell "$ZSH_BIN" "$TARGET_USER"
    else
        sudo usermod --shell "$ZSH_BIN" "$TARGET_USER"
    fi
fi

echo "Shell setup complete."
