# Dotfiles

Personal macOS development environment, managed declaratively with
[Nix flakes](https://nixos.wiki/wiki/Flakes), [nix-darwin](https://github.com/LnL7/nix-darwin),
and [home-manager](https://github.com/nix-community/home-manager).

## First-Time Setup

### Prerequisites

- macOS 14 (Sonoma) or later
- Internet connection

### Steps

```bash
git clone git@github.com:nicklaswallgren/nix-config.git ~/.nix-config
cd ~/.nix-config
./bootstrap.sh
```

`bootstrap.sh` installs Xcode CLI tools, Homebrew, and Nix (via the Determinate Systems
installer), then runs `darwin-rebuild switch` to apply the entire configuration in one step.

### iTerm2 Settings

1. Open iTerm2
2. Go to `iTerm2 > Settings > General > Preferences`
3. Click "Import All Settings And Data"
4. Select `configuration/iterm2.itermexport`

### SSH Key

```bash
ssh-keygen -t ed25519 -C <email>
eval "$(ssh-agent -s)"
ssh-add --apple-use-keychain ~/.ssh/id_ed25519
# Add the public key to GitHub: cat ~/.ssh/id_ed25519.pub
```

## Uninstall

```bash
# 1. Remove the nix-darwin configuration and home-manager state
darwin-rebuild --flake .#<hostname> --uninstall || true

# 2. Uninstall Nix (Determinate installer includes a clean uninstaller)
sudo /nix/nix-installer uninstall

# 3. Remove Homebrew (optional)
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/uninstall.sh)"
```

## Machine-Specific Overrides

Create `~/.local.zshrc` for settings that shouldn't be committed (work credentials,
machine-specific paths, etc.). It is sourced at the end of `.zshrc`.