# Dotfiles

Personal macOS development environment for Nicklas Wallgren, managed declaratively with
[Nix flakes](https://nixos.wiki/wiki/Flakes), [nix-darwin](https://github.com/LnL7/nix-darwin),
and [home-manager](https://github.com/nix-community/home-manager).

## Directory Structure

```
.dotfiles/
├── flake.nix                              # Entry point — inputs and darwinConfigurations
├── flake.lock                             # Pinned dependency versions (commit to git)
├── bootstrap.sh                           # Run once on a fresh Mac to install prerequisites
├── justfile                               # Common ops: switch, update, gc, fmt, check
├── darwin/
│   ├── default.nix                        # Common darwin base (system packages, enables zsh)
│   ├── _mixins/
│   │   ├── system.nix                     # macOS system defaults (Dock, Finder, keyboard)
│   │   └── homebrew.nix                   # Casks, MAS apps, SDKMan formula
│   └── Nicklass-MacBook-Pro-3/
│       └── default.nix                    # Host: nix settings, users, hostname, stateVersion
├── home-manager/
│   ├── default.nix                        # Common home base (imports _mixins)
│   ├── _mixins/
│   │   ├── git.nix                        # Git user config and aliases
│   │   ├── packages.nix                   # User packages (Go, Node, Rust, Helm, etc.)
│   │   └── zsh.nix                        # Zsh + Oh My Zsh + plugins + aliases
│   └── nicklaswallgren/
│       └── default.nix                    # User: home dir, stateVersion, p10k link
├── overlays/
│   └── default.nix                        # Package overlays (placeholder)
└── configuration/
    ├── .p10k.zsh                          # Powerlevel10k theme (linked by home-manager)
    ├── oh-my-zsh/
    │   └── custom/
    │       └── plugins/
    │           ├── awd/                   # Custom AWDL interface control plugin
    │           └── process/               # Custom process pause/resume plugin
    └── iterm2.itermexport                 # Import manually into iTerm2
```

## First-Time Setup

### Prerequisites

- macOS 14 (Sonoma) or later
- Apple Silicon (M-series chip)
- Internet connection

### Steps

```bash
git clone git@github.com:nicklaswallgren/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
./bootstrap.sh
```

`bootstrap.sh` installs Xcode CLI tools, Homebrew, and Nix (via the Determinate Systems
installer), then runs `darwin-rebuild switch` to apply the entire configuration in one step.

## Day-to-Day Workflow

```bash
# Apply changes after editing any .nix file
darwin-rebuild switch --flake ~/.dotfiles#Nicklass-MacBook-Pro-3

# Update all flake inputs to latest (nixpkgs, nix-darwin, home-manager)
nix flake update

# Update a single input
nix flake update nixpkgs

# Roll back to the previous generation
darwin-rebuild --rollback

# Garbage collect old generations
nix-collect-garbage --delete-older-than 30d
```

## Manual Steps After First Install

### Rust
```bash
rustup-init
```

### SDKMan (Java)
```bash
sdk install java 21.0.5-tem
sdk default java 21.0.5-tem
```

### iTerm2 Settings
1. Open iTerm2
2. Go to `iTerm2 > Settings > General > Preferences`
3. Click "Import All Settings And Data"
4. Select `configuration/iterm2.itermexport`

### SSH Key
```bash
ssh-keygen -t ed25519 -C nicklas.wallgren@gmail.com
eval "$(ssh-agent -s)"
ssh-add --apple-use-keychain ~/.ssh/id_ed25519
# Add the public key to GitHub: cat ~/.ssh/id_ed25519.pub
```

## Uninstall

```bash
# 1. Remove the nix-darwin configuration and home-manager state
darwin-rebuild --flake .#Nicklass-MacBook-Pro-3 --uninstall || true

# 2. Uninstall Nix (Determinate installer includes a clean uninstaller)
sudo /nix/nix-installer uninstall

# 3. Remove Homebrew (optional)
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/uninstall.sh)"
```

## Machine-Specific Overrides

Create `~/.local.zshrc` for settings that shouldn't be committed (work credentials,
machine-specific paths, etc.). It is sourced at the end of `.zshrc`.

## What Stays in Homebrew

| Item | Reason |
|------|--------|
| GUI casks (Docker, Firefox, Chrome, iTerm2, etc.) | No `.app` bundles in nixpkgs for macOS |
| SDKMan | Manages JDK versions at runtime; incompatible with Nix's immutable store |
| MAS apps (Xcode, Magnet) | Mac App Store only |

Everything else (Go, Node, Rust, kubectl, helm, ollama, …) is managed by Nix.

## Notes

**nvm → fnm:** `nvm` conflicts with Nix's PATH management. `fnm` (Fast Node Manager)
is a single binary that handles multiple Node versions cleanly. The base version is
`nodejs_22` (LTS); use `fnm install <version>` for project-specific versions.

**zsh-autocomplete pinned:** The flake pins `zsh-autocomplete` to tag `23.07.13`
(matching the original install.sh) due to a breaking change in newer releases.
