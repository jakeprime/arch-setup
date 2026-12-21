#!/bin/bash

source "$(dirname "${BASH_SOURCE[0]}")/xdg.sh"

brew install --no-ask \
  bat \
  coreutils \
  delta \
  eza \
  fzf \
  gitleaks \
  rg \
  tmux
