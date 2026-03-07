# darwin/_mixins/system.nix
# Declarative macOS system defaults
# Reference: https://daiderd.com/nix-darwin/manual/index.html#opt-system.defaults
{ ... }:

{
  system.defaults = {
    finder = {
      ShowPathbar          = true;   # Show the path bar at the bottom
      FXDefaultSearchScope = "SCcf"; # Search current folder by default
      QuitMenuItem         = true;   # Allow quitting Finder with Cmd+Q
      AppleShowAllExtensions = true; # Show file extensions
    };

    NSGlobalDomain = {
      # Keyboard repeat speed (lower = faster)
      KeyRepeat        = 2;
      InitialKeyRepeat = 20;

      # Enable full keyboard access for all controls (Tab in modal dialogs)
      AppleKeyboardUIMode = 3;
    };

    # Require password immediately when the screen locks (e.g. lid close → sleep)
    screensaver = {
      askForPassword      = true;
      askForPasswordDelay = 0;
    };
  };

  # Set the time zone
  time.timeZone = "Europe/Stockholm";

  # Enable Touch ID for sudo in the terminal
  security.pam.services.sudo_local.touchIdAuth = true;

  # Reattach sudo to the user namespace so macOS services (clipboard, Keychain, etc.)
  # work correctly when running sudo inside tmux or screen
  security.pam.services.sudo_local.reattach = true;

  # nix-darwin doesn't have a typed option for arbitrary app preferences,
  # so iTerm2's quit behaviour is set via an activation script.
  system.activationScripts.extraActivation.text = ''
    echo "Setting iTerm2 preferences..."
    defaults write com.googlecode.iterm2 PromptOnQuit -bool false

    echo "Setting desktopservices preferences..."
    defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true
    defaults write com.apple.desktopservices DSDontWriteUSBStores -bool true

    # Require password immediately when the screen locks (e.g. lid close → sleep)
    echo "Require password immediately when the screen locks"
    sysadminctl -screenLock immediate -password -
  '';
}
