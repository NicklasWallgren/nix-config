# Dotfiles

This repository contains personal dotfiles and system configuration files for setting up a development environment on
macOS. It includes configuration for various tools, shell customizations, and appearance settings.

## Directory Structure

- `appearance/` - Theme and visual customization files
- `configuration/` - Application-specific configuration files
- `dependencies/` - Installation scripts and lists of required packages
- `oh-my-zsh/` - Custom Oh My Zsh configuration and plugins

## Prerequisites

- macOS
- Git
- Bash or Zsh shell

## Installation

To install all configurations and dependencies, run:

```bash 
./install.sh
```

## Manual Configuration Steps

Some applications require manual configuration steps after installation:

### iTerm2

1. Open iTerm2
2. Go to `iTerm2 > Settings`
3. Click on the "Import All Settings And Data" button
4. Navigate to `configuration/iterm2.itermexport` and import the file