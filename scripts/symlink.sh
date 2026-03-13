#!/usr/bin/env bash
set -e

mkdir -p "$HOME/.config"
mkdir -p "$HOME/.config/mise"

ln -sfn "$HOME/.dotfiles/bash/bashrc" "$HOME/.bashrc"
ln -sfn "$HOME/.dotfiles/git/gitconfig" "$HOME/.gitconfig"
ln -sfn "$HOME/.dotfiles/starship/starship.toml" "$HOME/.config/starship.toml"
ln -sfn "$HOME/.dotfiles/vim/vimrc" "$HOME/.vimrc"
ln -sfn "$HOME/.dotfiles/tmux/tmux.conf" "$HOME/.tmux.conf"
ln -sfn "$HOME/.dotfiles/mise/config.toml" "$HOME/.config/mise/config.toml"

echo "Symlinks created successfully."