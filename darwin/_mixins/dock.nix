# darwin/_mixins/dock.nix
# Declarative macOS system defaults
# Reference: https://github.com/nix-darwin/nix-darwin/blob/master/modules/system/defaults/dock.nix
{ username, ... }:

{
  system.defaults = {
    dock = {
      tilesize      = 35;      # Dock icon size in pixels
      magnification = false;   # No magnification on hover
      show-recents  = false;   # Don't show recently used apps in Dock
      orientation   = "bottom";

      persistent-apps = [
          { spacer = { small = false; }; }
          { app = "/System/Cryptexes/App/System/Applications/Safari.app"; }
          { app = "/Applications/Google Chrome.app"; }
          { app = "/Applications/Firefox.app"; }
          { app = "/Applications/Spotify.app"; }
          { spacer = { small = false; }; }
          { app = "/Users/${username}/Applications/IntelliJ IDEA.app"; }
          { app = "/Users/${username}/Applications/GoLand.app"; }
          { app = "/Users/${username}/Applications/RustRover.app"; }
          { app = "/Applications/iTerm.app"; }
          { spacer = { small = false; }; }
          { app = "/Applications/Obsidian.app"; }
          { app = "/Applications/Spark.app"; }
          { app = "/Applications/Bitwarden.app"; }
      ];
    };
  };
}
