#!/bin/bash
set -euo pipefail

# The behaviour of "recent path" changed after 23.07.13, use an old version to restore functionality, see https://github.com/marlonrichert/zsh-autocomplete/issues/752
brew extract --force --version=23.07.13 zsh-autocomplete NicklasWallgren/local-zsh-autocomplete
brew install zsh-autocomplete@23.07.13

brew install \
  zsh-autosuggestions \
  zsh-syntax-highlighting \
  zsh-autocomplete@23.07.13 \
  powerlevel10k