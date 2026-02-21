#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
BIN_DIR="${BIN_DIR:-$HOME/.local/bin}"

mkdir -p "$BIN_DIR"
install -m 755 "$ROOT_DIR/bin/cenv" "$BIN_DIR/cenv"
ln -sf "$BIN_DIR/cenv" "$BIN_DIR/claude-env"

echo "✅ Installed: $BIN_DIR/cenv"
echo "✅ Alias:     $BIN_DIR/claude-env -> $BIN_DIR/cenv"

case ":$PATH:" in
  *":$BIN_DIR:"*)
    echo "✅ PATH already contains $BIN_DIR"
    ;;
  *)
    echo "⚠️  请将 $BIN_DIR 加入 PATH，例如："
    echo "    echo 'export PATH=\"$BIN_DIR:\$PATH\"' >> ~/.zshrc"
    ;;
esac
