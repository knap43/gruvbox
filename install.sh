#!/bin/sh
# Link the gruvbox command into ~/.local/bin.
set -e
here=$(cd "$(dirname "$0")" && pwd)
mkdir -p "$HOME/.local/bin"
ln -sf "$here/gruvbox" "$HOME/.local/bin/gruvbox"
echo "installed: $HOME/.local/bin/gruvbox -> $here/gruvbox"
