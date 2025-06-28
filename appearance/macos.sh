#!/bin/bash
set -euo pipefail

# Inspiration from https://github.com/skwp/dotfiles/blob/master/bin/macos

defaults write com.apple.dock tilesize -int 35
defaults write com.apple.dock magnification -bool false

# Don’t show recent applications in Dock
defaults write com.apple.dock show-recents -bool false

# Enable full keyboard access for all controls (e.g. enable Tab in modal dialogs)
defaults write NSGlobalDomain AppleKeyboardUIMode -int 3

# Allow quitting Finder via ⌘ + Q; doing so will also hide desktop icons
defaults write com.apple.finder QuitMenuItem -bool true

# Finder: show path bar
defaults write com.apple.finder ShowPathbar -bool true

# When performing a search, search the current folder by default
defaults write com.apple.finder FXDefaultSearchScope -string "SCcf"

# Avoid creating .DS_Store files on network or USB volumes
defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true
defaults write com.apple.desktopservices DSDontWriteUSBStores -bool true

# Don’t display the annoying prompt when quitting iTerm
defaults write com.googlecode.iterm2 PromptOnQuit -bool false

defaults write -g InitialKeyRepeat -int 20
defaults write -g KeyRepeat -int 2

# Kill affected applications
for app in Finder Dock SystemUIServer; do killall "$app" > /dev/null 2>&1; done
echo "Applying macos appearance changes done. Note that some of these changes require a logout/restart to take effect."
