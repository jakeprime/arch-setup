#!/bin/bash

source "$(dirname "${BASH_SOURCE[0]}")/xdg.sh"

mkdir -p /tmp/arch-install

if [[ ! -f "/tmp/arch-install/emacs" ]]; then
  brew install --no-ask autoconf gcc gnutls libgccjit pkg-config texinfo tree-sitter

  export PKG_CONFIG_PATH="$(brew --prefix gnutls)/lib/pkgconfig:${PKG_CONFIG_PATH}"
  export PKG_CONFIG_PATH="$(brew --prefix tree-sitter)/lib/pkgconfig:${PKG_CONFIG_PATH}"
  LIBGCCJIT_PREFIX="$(brew --prefix libgccjit)"
  GCC_PREFIX="$(brew --prefix gcc)"
  GCC_TARGET_DIR="$(echo "${GCC_PREFIX}"/lib/gcc/current/gcc/*/*)"

  export CPATH="${LIBGCCJIT_PREFIX}/include:${CPATH}"
  export LIBRARY_PATH="${LIBGCCJIT_PREFIX}/lib/gcc/current:${GCC_PREFIX}/lib/gcc/current:${GCC_TARGET_DIR}:${LIBRARY_PATH}"

  DIR=/tmp/$(uuidgen)
  mkdir -p $DIR
  pushd $DIR

  git init
  git remote add origin https://github.com/jakeprime/emacs
  git fetch origin jakeprime --depth=1
  git checkout jakeprime

  ./autogen.sh
  CFLAGS="-O2 -mcpu=native" ./configure \
    --with-native-compilation=aot \
    --with-ns \
    --with-tree-sitter \
    --with-gnutls \
    --with-modules \
    --without-compress-install \
    --without-dbus \
    --disable-silent-rules

  sudo make install -j $(nproc)
  make -j"$(sysctl -n hw.ncpu)"
  make install

  rm -rf /Applications/Emacs.app && ditto nextstep/Emacs.app /Applications/Emacs.app
  mkdir -p ~/.local/bin
  ln -s /Applications/Emacs.app/Contents/MacOS/bin/emacsclient ~/.local/bin/emacsclient

  popd

  rm -rf ~HOME/.emacs.d

  git clone https://github.com/syl20bnr/spacemacs $XDG_CONFIG_HOME/emacs
  mkdir -p $XDG_CONFIG_HOME/emacs/autosaves

  touch /tmp/arch-install/emacs
fi
