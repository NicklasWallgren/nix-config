#!/bin/bash

# Fail fast on errors (-e), catch undefined variables (-u), detect pipeline failures (-o pipefail)
set -euo pipefail

export LANG=en_US.UTF-8

# Install all dependency scripts in the dependencies directory
echo "Installing dependencies..."
for script in ./dependencies/*.sh; do
  echo "Running $script..."
  bash "$script"
done

# Prepare configuration
cp oh-my-zsh/.zshrc ~/
cp -r oh-my-zsh/custom $ZSH/
cp configuration/.p10k.zsh ~/
cp configuration/.gitconfig ~/

# Install applications
brew install --cask \
  docker \
  firefox \
  google-chrome \
  iterm2 \
  jetbrains-toolbox \
  maccy \
  obsidian \
  spacelauncher \
  spotify \
  deskpad

echo "Setup complete."