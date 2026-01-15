#!/usr/bin/env bash

find "$(dirname "$0")/.ssh" -type f -name "id*" -exec chmod 600 {} \;

rsync -av --exclude ".git" --exclude "$0" "$(dirname "$0")/" "${HOME}/"

dir=$(mktemp -d)
git clone git@github.com:johnstairs/dotfiles.git "$dir"
cd "$dir"
./install.sh
