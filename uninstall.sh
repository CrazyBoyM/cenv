#!/usr/bin/env bash
set -euo pipefail

BIN_DIR="${BIN_DIR:-$HOME/.local/bin}"

rm -f "$BIN_DIR/cenv"
rm -f "$BIN_DIR/claude-env"

echo "🗑️  Removed: $BIN_DIR/cenv"
echo "🗑️  Removed: $BIN_DIR/claude-env"
