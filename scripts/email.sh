#!/bin/bash

source "$(dirname "${BASH_SOURCE[0]}")/xdg.sh"

brew install --no-ask isync mu

mkdir -p $MAIL_DIR/personal

mu init \
   --maildir=$MAIL_DIR \
   --my-address=jake@jakeprime.com \
   --my-address=jake.prime@gmail.com
mu index

# this is going to take tiiiime, but it can be interrupted and resumed at any
# point, so just kick it off in a fork now
mbsync --all >/dev/null &
