#!/usr/bin/env bash
# bootstrap.sh — Run ONCE on a fresh macOS machine.
#
# Installs: Xcode CLI tools → Homebrew → Nix (Determinate installer)
# Then applies the Nix flake configuration using the current hostname.
#
# Subsequent updates only need:
#   darwin-rebuild switch --flake ~/.dotfiles#$(hostname | cut -d. -f1)

set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
FLAKE_TARGET="$(hostname | cut -d. -f1)"

info()    { printf "\033[0;34m[INFO]\033[0m  %s\n" "$*"; }
success() { printf "\033[0;32m[OK]\033[0m    %s\n" "$*"; }

# ── 1. Xcode Command Line Tools ──────────────────────────────────────────────
if xcode-select -p &>/dev/null; then
  success "Xcode Command Line Tools already installed."
else
  info "Installing Xcode Command Line Tools..."
  xcode-select --install
  echo "Press any key once the Xcode CLI tools installation window finishes..."
  read -r -n 1
fi

# ── 2. Homebrew ──────────────────────────────────────────────────────────────
# Homebrew is still required for GUI casks and SDKMan.
# After bootstrap, nix-darwin's homebrew module manages its contents declaratively.
if command -v brew &>/dev/null; then
  success "Homebrew already installed."
else
  info "Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

# Ensure brew is on PATH for the rest of this script (Apple Silicon path)
if [[ -f /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# Install just so the justfile is usable before the first `darwin-rebuild switch`
if ! command -v just &>/dev/null; then
  info "Installing just (command runner)..."
  brew install just
fi

# ── 3. Nix ───────────────────────────────────────────────────────────────────
# Uses the Determinate Systems installer: multi-user install, daemon, clean uninstall.
if command -v nix &>/dev/null; then
  success "Nix already installed ($(nix --version))."
else
  info "Installing Nix via Determinate Systems installer..."
  curl --proto '=https' --tlsv1.2 -sSf \
    -L https://install.determinate.systems/nix \
    | sh -s -- install

  # Source nix for the remainder of this script
  # shellcheck source=/dev/null
  [[ -f /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh ]] && \
    source /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
fi

# ── 4. Apply Nix flake ───────────────────────────────────────────────────────
info "Applying Nix configuration for $FLAKE_TARGET..."
cd "$DOTFILES_DIR"

if command -v darwin-rebuild &>/dev/null; then
  darwin-rebuild switch --flake ".#$FLAKE_TARGET"
else
  # First-ever run: darwin-rebuild doesn't exist yet, bootstrap via nix run
  nix --extra-experimental-features 'nix-command flakes'  build ".#darwinConfigurations.$FLAKE_TARGET.system"
fi

success "Bootstrap complete!"
echo ""
echo "Next steps:"
echo "  1. Open a new terminal to pick up the new shell configuration."
echo "  2. Run 'rustup-init' to set up the Rust toolchain."
echo "  3. Run 'sdk install java <version>' to install a JDK via SDKMan."
echo "  4. Import iTerm2 settings from: configuration/iterm2.itermexport"
echo "  5. Create an SSH key if needed:"
echo "       ssh-keygen -t ed25519 -C nicklas.wallgren@gmail.com"
echo "       ssh-add --apple-use-keychain ~/.ssh/id_ed25519"
