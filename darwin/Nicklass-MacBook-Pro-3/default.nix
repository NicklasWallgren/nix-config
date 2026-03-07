# darwin/Nicklass-MacBook-Pro-3/default.nix
# Host-specific nix-darwin configuration for Nicklass-MacBook-Pro-3.
# Imports the common darwin base and adds machine-level settings.
{ username, hostname, pkgs, ... }:

{
  # The primary user managed by nix-darwin
  users.users.${username} = {
    name  = username;
    home  = "/Users/${username}";
    shell = pkgs.zsh;
  };

  # Required for user-level options (Dock, Finder, keyboard, Homebrew, etc.)
  system.primaryUser = username;

  # Machine identity
  networking.hostName     = hostname;
  networking.computerName = hostname;
}
