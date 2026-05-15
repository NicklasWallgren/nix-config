# darwin/_mixins/homebrew.nix
# Declarative Homebrew management via nix-darwin's homebrew module.
# Homebrew itself is installed by bootstrap.sh; this module manages what's in it.
#
# GUI apps (casks) and SDKMan stay here because they are not available in nixpkgs
# for macOS as proper .app bundles. All Homebrew formulae that have a nixpkgs
# equivalent have been moved to home-manager/_mixins/packages.nix.
{ ... }:

{
  homebrew = {
    enable = true;

    onActivation = {
      autoUpdate = true;
      upgrade    = true;
      # "zap" removes unlisted casks and their associated data.
      # Change to "uninstall" for a safer first run if you have other casks.
      cleanup    = "zap";
    };

    taps = [
      "sdkman/tap" # Required for the sdkman-cli formula
    ];

    # SDKMan manages multiple JDK versions at runtime by mutating PATH and
    # writing to ~/.sdkman/. This is fundamentally at odds with Nix's immutable
    # store, so it remains a Homebrew formula rather than moving to nixpkgs.
    brews = [
      "sdkman/tap/sdkman-cli"
    ];

    # GUI applications distributed as macOS .app bundles
    casks = [
      "claude-code"
      "codex"
      "docker"
      "firefox"
      "google-chrome"
      "iterm2"
      "jetbrains-toolbox"
      "maccy"        # Clipboard manager
      "obsidian"
      "spacelauncher"
      "spotify"
      "deskpad"
      "bitwarden"
    ];

    # Mac App Store apps managed via `mas` (from nixpkgs, overlaid with unstable for the fix in
    # https://github.com/mas-cli/mas/issues/1221 — requires mas 6.0.1+)
    masApps = {
      "Xcode"  = 497799835;
      "Magnet" = 441258766;
      "Spark"  = 1176895641;
    };
  };
}
