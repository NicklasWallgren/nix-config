# darwin/default.nix
# Common darwin configuration imported by all hosts.
# Host-specific settings live in darwin/<hostname>/default.nix.
{ pkgs, ... }:

{
  imports = [
    ./_mixins/dock.nix
    ./_mixins/system.nix
    ./_mixins/homebrew.nix
  ];

  # Packages available to all users at the system level
  environment.systemPackages = with pkgs; [
    coreutils # GNU coreutils (consistent behaviour vs macOS BSD variants)
    curl
    git
  ];

  # Determinate Nix manages its own daemon — disable nix-darwin's Nix management
  # to avoid conflicts. Nix settings (trusted-users, substituters, etc.) are
  # configured directly by Determinate via /etc/nix/nix.conf instead.
  nix.enable = false;

  # Enable zsh at the system level so nix-darwin registers it as a valid shell
  programs.zsh.enable = true;

  # Allow packages with non-free licenses (e.g. some fonts, tools)
  nixpkgs.config.allowUnfree = true;

  # System state version — set once at initial deploy, do not change afterwards
  system.stateVersion = 5;

  # List zsh as an accepted login shell
  environment.shells = [ pkgs.zsh ];
}
