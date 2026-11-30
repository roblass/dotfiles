#!/bin/sh
cd "$(dirname "$0")"
for f in dot-*; do
  dest="$HOME/.${f#dot-}"
  if [ -e "$dest" ] && [ ! -L "$dest" ]; then
    echo "skipping $dest: a real file or folder is already there (move it aside first)"
    continue
  fi
  ln -sfn "$PWD/$f" "$dest"
done
