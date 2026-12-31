#!/bin/bash

source "$(dirname "${BASH_SOURCE[0]}")/xdg.sh"

mkdir -p /tmp/arch-install

if [[ ! -f "/tmp/arch-install/homesick" ]]; then
  ~/.local/bin/mise exec ruby -- gem install specific_install
  ~/.local/bin/mise exec ruby -- gem specific_install -l https://github.com/jakeprime/homesick

  if [[ $(ssh git@github.com 2>&1 | grep denied) ]]; then
    eval $(ssh-agent -s)
    ssh-add $HOME/.ssh/id_archibald
  fi

  ~/.local/bin/mise exec ruby -- homesick clone git@github.com:jakeprime/dotfiles main
  ~/.local/bin/mise exec ruby -- homesick link main --force

  touch /tmp/arch-install/homesick

  # finally make sure we're loading it
  #  CUSTOM_LOAD="require(\"~/.config/hypr/custom/custom.lua\")"

  # grep "$CUSTOM_LOAD" $HOME/.config/hypr/hyprland.lua >/dev/null ||
  #   echo "$CUSTOM_LOAD" >>$HOME/.config/hypr/hyprland.lua
fi
