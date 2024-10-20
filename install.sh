# Install dependencies
./dependencies/general.sh
./dependencies/go.sh
./dependencies/k8s.sh
./dependencies/llm.sh
./dependencies/node.sh
./dependencies/rust.sh
./dependencies/sdkman.sh
./dependencies/git.sh
./dependencies/zsh.sh

# Prepare configuration
cp oh-my-zsh/.zshrc ~/
cp -r oh-my-zsh/custom $ZSH/
cp configuration/.p10k.zsh ~/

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