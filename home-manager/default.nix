# home-manager/default.nix
# Common home-manager configuration imported by all users.
# User-specific settings live in home-manager/<username>/default.nix.
{ ... }:

{
  imports = [
    ./_mixins/git.nix
    ./_mixins/packages.nix
    ./_mixins/zsh.nix
  ];
}
