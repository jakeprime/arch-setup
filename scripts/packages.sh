#!/bin/bash

source "$(dirname "${BASH_SOURCE[0]}")/xdg.sh"

sudo pacman -S --needed --noconfirm \
  bat \
  bc \
  base-devel \
  cliphist \
  dnsutils \
  evtest \
  eza \
  git \
  hyprland \
  isync \
  jq \
  keychain \
  ripgrep \
  tmux \
  uwsm \
  wdiff \
  xorg-xeyes

if [[ ! $(which yay) ]]; then
  TMPDIR=/tmp/$(uuidgen)
  mkdir -p $TMPDIR
  pushd $TMPDIR

  git clone https://aur.archlinux.org/yay.git .
  makepkg -si

  popd
fi

yay -S --needed --noconfirm \
  google-chrome \
  vicinae-bin \
  wlr-which-key

if [[ ! $(~/.local/bin/mise --silent) ]]; then
  curl -fsSL https://mise.run | sh
fi
