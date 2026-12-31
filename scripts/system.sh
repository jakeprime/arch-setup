#!/bin/bash

source "$(dirname "${BASH_SOURCE[0]}")/xdg.sh"

if [[ ! -f "/tmp/arch-install/system" ]]; then
  sudo ln -sf /usr/share/zoneinfo/Europe/London /etc/localtime
  sudo sed -i 's/#en_GB.UTF-8/en_GB.UTF-8/g' /etc/locale/gen
  sudo locale-gen
  sudo echo LANG=en_GB.UTF-8 > /etc/locale.conf

  mkdir -p /tmp/arch-install
  touch /tmp/arch-install/system
fi
