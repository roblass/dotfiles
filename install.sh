#!/bin/sh
cd "$(dirname "$0")"
for f in dot-*; do
      ln -sfn "$PWD/$f" "$HOME/.${f#dot-}"
done
