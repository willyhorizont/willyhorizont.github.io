#!/bin/bash

set -e

mkdir -p "$HOME/willyhorizont.github.io"
REPO_DIR="$HOME/willyhorizont.github.io/linux-debian-lxde"

sudo apt update
sudo apt install --no-install-recommends -y git

rm -rf "$REPO_DIR"
git clone https://github.com/willyhorizont/linux-debian-lxde.git "$REPO_DIR"

exec bash "$REPO_DIR/install.sh"
