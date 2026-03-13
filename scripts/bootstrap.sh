#!/usr/bin/env bash
set -e

bash "$HOME/.dotfiles/scripts/install-packages.sh"
bash "$HOME/.dotfiles/scripts/symlink.sh"

echo "Bootstrap completed."
echo "Run: source ~/.bashrc"