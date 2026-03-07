# overlays/default.nix
# Package overlays — add custom package modifications or pins here.
{ ... }:

{
  # Example: pin an unstable package
  # nixpkgs.overlays = [
  #   (final: prev: {
  #     somePackage = prev.somePackage.override { ... };
  #   })
  # ];
}
