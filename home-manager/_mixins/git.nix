# home-manager/_mixins/git.nix
# Declarative git configuration
{ ... }:

{
  programs.git = {
    enable = true;

    settings = {
      user = {
        name  = "Nicklas Wallgren";
        email = "nicklas.wallgren@gmail.com";
      };

      alias = {
        # Push safely: only overwrite remote if it still matches what we last fetched
        pushf = "push --force-with-lease";
      };

      core.autocrlf = "input";

      # Transparently rewrite HTTPS GitHub URLs to SSH
      "url \"git@github.com:\"".insteadOf = "https://github.com/";

      rerere.enabled = true;

      # Show branches sorted by most recent commit (newest first)
      branch.sort = "-committerdate";

      pull.rebase = true;
    };

    # Ignore macOS noise files in every repository
    ignores = [
      ".DS_Store"
      ".AppleDouble"
      ".LSOverride"
    ];
  };
}
