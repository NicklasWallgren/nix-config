{ inputs }:

let
  mkDarwin =
    {
      hostname,
      username ? "nicklaswallgren",
      system ? "aarch64-darwin",
    }:
    let
      hostPath = ../darwin/${hostname};
      hostModules = if builtins.pathExists hostPath then [ hostPath ] else [ ];
    in
    inputs.nix-darwin.lib.darwinSystem {
      inherit system;
      modules =
        [
          ../darwin/default.nix
          {
            # Overlay mas with the unstable version (6.0.1+) to fix the
            # MASError 5 download failure caused by the old bundled version.
            # https://github.com/mas-cli/mas/issues/1221
            nixpkgs.overlays = [
              (final: _prev: {
                inherit ((import inputs.nixpkgs-unstable {
                  inherit (final.stdenv.hostPlatform) system;
                })) mas;
              })
            ];
          }
        ]
        ++ hostModules
        ++ [
          inputs.home-manager.darwinModules.home-manager
          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              backupFileExtension = "hm-backup";
              users.${username} = import ../home-manager/${username};
              extraSpecialArgs = { inherit username; };
            };
          }
        ];

      specialArgs = { inherit username hostname; };
    };
in
{
  inherit mkDarwin;
}