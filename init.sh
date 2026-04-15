#!/usr/bin/env bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "=== Arch Linux Setup ==="
echo ""

echo "Installing packages..."
bash "$SCRIPT_DIR/scripts/install-packages.sh"

echo ""
echo "Configuring shell..."
bash "$SCRIPT_DIR/scripts/setup-shell.sh"

echo ""
echo "=== Setup complete ==="
