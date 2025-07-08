#!/bin/sh

# Fail fast on errors (-e), catch undefined variables (-u), detect pipeline failures (-o pipefail)
set -euo pipefail

export LANG=en_US.UTF-8

# Backup files
files_to_backup=(".zshrc" ".gitconfig" ".oh-my-zsh" ".p10k.zsh")
backup_suffix="-pre-dotfiles-install"

for file in "${files_to_backup[@]}"; do
  if [ -e "$HOME/$file" ]; then
    echo "Backing up $file"
    cp -rf "$HOME/$file" "$HOME/${file}${backup_suffix}"
  else
    echo "Skipping $file (not found)"
  fi
done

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

# Install
rm -rf $HOME/.zsh-plugins
# The behaviour of "recent path" changed after 23.07.13, use an old version to restore functionality, see https://github.com/marlonrichert/zsh-autocomplete/issues/752
git clone --branch 23.07.13 https://github.com/marlonrichert/zsh-autocomplete.git $HOME/.zsh-plugins/zsh-autocomplete

apps=(
  "Docker.app"
  "Firefox.app"
  "Google Chrome.app"
  "iTerm.app"
  "JetBrains Toolbox.app"
  "Maccy.app"
  "Obsidian.app"
  "SpaceLauncher.app"
  "Spotify.app"
  "Deskpad.app"
  "Bitwarden.app"
)

casks=(
  docker
  firefox
  google-chrome
  iterm2
  jetbrains-toolbox
  maccy
  obsidian
  spacelauncher
  spotify
  deskpad
  bitwarden
)

# Install applications
for i in "${!apps[@]}"; do
  app="${apps[$i]}"
  cask="${casks[$i]}"

  if [ -d "/Applications/$app" ]; then
    echo "✅ $app already installed, skipping..."
  else
    echo "📦 Installing $cask..."
    brew install --cask "$cask"
  fi
done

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