#!/usr/bin/env sh
# Brainstorm Installer for Linux & macOS
# Usage: curl -fsSL https://raw.githubusercontent.com/James-Danforth/brainstorm/master/install.sh | sh
set -eu

REPO="James-Danforth/brainstorm"
INSTALL_DIR="$HOME/.brainstorm"
BIN_DIR="$INSTALL_DIR/bin"

OS="$(uname -s)"
ARCH="$(uname -m)"
case "$OS:$ARCH" in
  Linux:x86_64|Linux:amd64)   ASSET="brainstorm-linux-x86_64.tar.gz" ;;
  Linux:aarch64|Linux:arm64)  ASSET="brainstorm-linux-arm64.tar.gz" ;;
  Darwin:arm64|Darwin:aarch64) ASSET="brainstorm-macos-arm64.tar.gz" ;;
  *) echo "Unsupported target: $OS ($ARCH)" >&2; exit 1 ;;
esac

URL="https://github.com/$REPO/releases/latest/download/$ASSET"
echo "Installing Brainstorm from $URL ..."
mkdir -p "$BIN_DIR"

TMP_TAR="$(mktemp)"
TMP_DIR="$(mktemp -d)"
curl -fsSL "$URL" -o "$TMP_TAR"
tar -xzf "$TMP_TAR" -C "$TMP_DIR"

cp "$TMP_DIR/brainstorm" "$BIN_DIR/brainstorm"
chmod +x "$BIN_DIR/brainstorm"
cp -r "$TMP_DIR/runtime" "$INSTALL_DIR/"
cp -r "$TMP_DIR/stdlib" "$INSTALL_DIR/"
[ -f "$TMP_DIR/SKILL.md" ] && cp "$TMP_DIR/SKILL.md" "$INSTALL_DIR/SKILL.md"

rm -rf "$TMP_TAR" "$TMP_DIR"

echo ""
echo "Brainstorm installed to $BIN_DIR/brainstorm"
echo "Add to PATH if needed: export PATH=\"\$HOME/.brainstorm/bin:\$PATH\""
if ! command -v clang >/dev/null 2>&1; then
  echo "NOTE: Clang/LLVM is required to compile native binaries (e.g., 'brew install llvm' or 'sudo apt install clang lld')."
fi
