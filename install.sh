#!/bin/sh
# Set up a Mac from this repo. Safe to re-run.
# Agent rules and skills are in github.com/enesgules/stack.
set -e
D="$(cd "$(dirname "$0")" && pwd)"

# Homebrew, then everything in the Brewfile.
if ! [ -x /opt/homebrew/bin/brew ]; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
/opt/homebrew/bin/brew bundle --file "$D/Brewfile"

# Link a file into place. A real file already there is moved to <name>.backup first.
link() {
  if [ -e "$2" ] && ! [ -L "$2" ]; then
    mv "$2" "$2.backup"
    echo "Moved your old $2 to $2.backup"
  fi
  ln -sfn "$1" "$2"
}

link "$D/zsh/zprofile" ~/.zprofile
link "$D/zsh/zshrc" ~/.zshrc

# OBS replaces its files when it saves, which breaks symlinks, so copy. Existing config is kept.
OBS="$HOME/Library/Application Support/obs-studio"
mkdir -p "$OBS"
rsync -a --ignore-existing "$D/obs/basic" "$OBS/"

echo "Done. Open a new terminal to load the shell config."
