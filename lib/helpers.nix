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