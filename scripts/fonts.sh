#!/bin/bash

source "$(dirname "${BASH_SOURCE[0]}")/xdg.sh"

sudo pacman -S --needed --noconfirm \
     awesome-terminal-fonts \
     fontconfig \
     otf-monaspace-nerd \
     nerd-fonts \
     noto-fonts \
     noto-fonts-emoji \
     powerline-fonts

if [[ ! -f "/tmp/arch-install/fonts" ]]; then
  mkdir -p ~/.local/share/fonts
  curl -L https://raw.githubusercontent.com/jakeprime/arch-setup/main/fonts/SourceSans3-VariableFont_wght.ttf > ~/.local/share/fonts/SourceSans3-VariableFont_wght.ttf
  curl -L https://raw.githubusercontent.com/jakeprime/arch-setup/main/fonts/SourceSans3-Italic-VariableFont_wght.ttf > ~/.local/share/fonts/SourceSans3-Italic-VariableFont_wght.ttf
  curl -L https://raw.githubusercontent.com/jakeprime/arch-setup/main/fonts/Baumans-Regular.ttf > ~/.local/share/fonts/Baumans-Regular.ttf
  fc-cache -f -v

  mkdir -p /tmp/arch-setup
  touch /tmp/arch-install/fonts
fi
