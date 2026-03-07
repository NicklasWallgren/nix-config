{
  description = "Nicklas Wallgren's macOS nix configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/release-25.11";
    # nixpkgs-unstable has the most current packages and best macOS support.
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

    # nix-darwin: macOS system configuration (Dock, Finder, Homebrew, etc.)
    nix-darwin = {
      url = "github:LnL7/nix-darwin/nix-darwin-25.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # home-manager: user environment and dotfiles management
    home-manager = {
      url = "github:nix-community/home-manager/release-25.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    { self, nixpkgs, ... }@inputs:
    let
      system = "aarch64-darwin";
      libx = import ./lib { inherit inputs; };
    in
    {
      darwinConfigurations = {
        "Nicklass-MacBook-Pro-3" = libx.mkDarwin { hostname = "Nicklass-MacBook-Pro-3"; };
      };

      # `nix fmt` formats all .nix files in the repo
      formatter.${system} = nixpkgs.legacyPackages.${system}.nixfmt-rfc-style;
    };
}