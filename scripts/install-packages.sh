#!/usr/bin/env bash
set -e

sudo apt update
sudo apt install -y \
  git \
  curl \
  wget \
  vim \
  tmux \
  ripgrep \
  fd-find \
  fzf \
  bat \
  eza \
  zoxide \
  unzip \
  p7zip-full \
  bzip2 \
  gzip \
  tar

# Ubuntu에서는 fd가 fdfind 이름으로 들어오므로 링크 생성
mkdir -p "$HOME/.local/bin"
if command -v fdfind >/dev/null 2>&1; then
  ln -sf "$(command -v fdfind)" "$HOME/.local/bin/fd"
fi

# batcat -> bat alias용 링크 (선택)
if command -v batcat >/dev/null 2>&1 && [ ! -e "$HOME/.local/bin/bat" ]; then
  ln -sf "$(command -v batcat)" "$HOME/.local/bin/bat"
fi