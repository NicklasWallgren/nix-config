#!/bin/sh

# Fail fast on errors (-e), catch undefined variables (-u), detect pipeline failures (-o pipefail)
set -euo pipefail

export LANG=en_US.UTF-8

# Install brew
if test ! $(which brew); then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
else
  echo "Brew is already installed. Skipping..."
fi

# Install all dependency scripts in the dependencies directory
echo "Installing dependencies..."
for script in ./dependencies/*.sh; do
  echo "Running $script..."
  bash "$script"
done

# Install oh-my-zsh
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  RUNZSH=no ZSH= sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
else
  echo "Oh-my-zsh is already installed. Skipping..."
fi

# Prepare configuration
cp configuration/oh-my-zsh/.zshrc ~/
cp -r configuration/oh-my-zsh/custom $ZSH/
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
  deskpad \
  bitwarden

# Prompt for SSH key creation
read -rp "Do you want to create a new SSH key? (y/n): " CREATE_SSH
if [[ "$CREATE_SSH" =~ ^[Yy]$ ]]; then
  read -rp "Enter email for SSH key: " SSH_EMAIL
  ssh-keygen -t ed25519 -C "$SSH_EMAIL"
  eval "$(ssh-agent -s)"
  ssh-add --apple-use-keychain ~/.ssh/id_ed25519
  echo "SSH key created and added to the agent."
else
  echo "Skipping SSH key creation."
fi

# Run all scripts in the appearance directory
echo "Running appearance scripts..."
for script in ./appearance/*.sh; do
  echo "Running $script..."
  bash "$script"
done

# Install and upgrade application via App Store
mas install 497799835 # Xcode
mas install 441258766 # Magnet
mas upgrade

echo "Setup complete."

exec zsh -l