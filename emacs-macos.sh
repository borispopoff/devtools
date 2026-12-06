#!/bin/bash

## xcode-select --install
## brew install autoconf automake pkg-config texinfo gnutls jansson libxml2 libgccjit gcc tree-sitter imagemagick webp librsvg libpng jpeg giflib libtiff sqlite3 

export PATH="/opt/homebrew/opt/texinfo/bin:$PATH"
export PKG_CONFIG_PATH="/opt/homebrew/opt/libxml2/lib/pkgconfig:/opt/homebrew/lib/pkgconfig:$PKG_CONFIG_PATH"

SDK_PATH=$(xcrun --sdk macosx26.5 --show-sdk-path)
BREW_PREFIX=$(brew --prefix)

## git clone git://git.savannah.gnu.org/emacs.git
git clone https://github.com/borispopoff/emacs.git

cd emacs
./autogen.sh
./configure \
  --with-ns \
  --with-native-compilation \
  --with-tree-sitter \
  --with-gnutls \
  --with-rsvg \
  CFLAGS="-O2 -isysroot $SDK_PATH -mmacosx-version-min=26.0 -I$BREW_PREFIX/include" \
  OBJCFLAGS="-O2 -isysroot $SDK_PATH -mmacosx-version-min=26.0" \
  LDFLAGS="-isysroot $SDK_PATH -mmacosx-version-min=26.0 -L$BREW_PREFIX/lib"

make -j12
make install
