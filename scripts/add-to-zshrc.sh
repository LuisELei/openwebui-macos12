#!/usr/bin/env bash
# Appends the openwebui functions to ~/.zshrc, only if they are not already there.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_FILE="${SCRIPT_DIR}/openwebui-functions.zsh"
ZSHRC="${HOME}/.zshrc"
MARKER="# ----- openwebui: start/stop the Open WebUI standalone server -----"

touch "$ZSHRC"

if grep -qF "$MARKER" "$ZSHRC"; then
  echo "The openwebui functions are already in ${ZSHRC}. Nothing to do."
  exit 0
fi

{
  echo ""
  cat "$SOURCE_FILE"
} >> "$ZSHRC"

echo "Added the openwebui functions to ${ZSHRC}."
echo "Open a new Terminal window, or run: source ~/.zshrc"
