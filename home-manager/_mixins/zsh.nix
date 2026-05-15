# home-manager/_mixins/zsh.nix
# Zsh + Oh My Zsh configuration
# and all files under configuration/oh-my-zsh/custom/{aliases,general}/.
#
# Plugin sourcing order:
#   1. p10k instant prompt        (initContent + lib.mkBefore — must be first)
#   2. Oh My Zsh + all plugins    (zsh-autocomplete first, zsh-syntax-highlighting last)
#   3. Go / fnm / SDKMan env      (initContent — at the end)
#   4. Local overrides            (initContent — last)
{ pkgs, lib, ... }:

let
  # Expose all external/custom plugins under a single ZSH_CUSTOM tree so that
  # oh-my-zsh's plugin loader handles every plugin uniformly.
  ohmyzshCustom = pkgs.runCommand "oh-my-zsh-custom" {} ''
    mkdir -p $out/plugins/zsh-autosuggestions
    ln -s ${pkgs.zsh-autosuggestions}/share/zsh-autosuggestions/zsh-autosuggestions.zsh \
          $out/plugins/zsh-autosuggestions/zsh-autosuggestions.plugin.zsh

    mkdir -p $out/plugins/zsh-syntax-highlighting
    ln -s ${pkgs.zsh-syntax-highlighting}/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh \
          $out/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.plugin.zsh

    ln -s ${pkgs.zsh-autocomplete}/share/zsh-autocomplete          $out/plugins/zsh-autocomplete
    ln -s ${../../configuration/oh-my-zsh/custom/plugins/awd}     $out/plugins/awd
    ln -s ${../../configuration/oh-my-zsh/custom/plugins/process}  $out/plugins/process
  '';
in

{
  programs.zsh = {
    enable = true;

    # ── History ──────────────────────────────────────────────────────────
    history = {
      size                  = 50000;
      save                  = 50000;
      share                 = true;   # Share history between all zsh sessions
      extended              = true;   # Save timestamps
      ignoreDups            = true;
      ignoreSpace           = true;
      expireDuplicatesFirst = true;
      findNoDups            = true;   # Skip duplicates when searching history
    };

    # ── Oh My Zsh ────────────────────────────────────────────────────────
    oh-my-zsh = {
      enable  = true;
      custom  = "${ohmyzshCustom}";
      # zsh-autocomplete must be first (before compinit); zsh-syntax-highlighting must be last.
      plugins = [
        "zsh-autocomplete"
        "git"
        "docker"
        "helm"
        "kubectl"
        "zsh-autosuggestions"
        "awd"
        "process"
        "zsh-syntax-highlighting"
      ];
      # We load Powerlevel10k ourselves in initContent, so no theme is set here.
      theme = "";
    };

    # ── Aliases ───────────────────────────────────────────────────────────
    shellAliases = {
      # AWDL interface control (functions defined in the awd plugin)
      awdld = "disable_awdl";
      awdlu = "enable_awdl";

      # Pause/resume heavy apps to free up CPU (functions from process plugin)
      pi = ''pause_processes "IntelliJ IDEA"'';
      pf = ''pause_processes "Firefox"'';
      ri = ''resume_processes "IntelliJ IDEA"'';
      rf = ''resume_processes "Firefox"'';

      # Maven code quality check
      cq = "./mvnw clean generate-sources io.github.finoid:codequality-maven-plugin:code-quality@maven-code-quality";
    };

    # ── Session variables ─────────────────────────────────────────────────
    sessionVariables = {
      LANG = "en_US.UTF-8";

      # Go: set GOPATH only. Do NOT set GOROOT — the nix-built `go` binary
      # knows its own root and setting it manually causes conflicts.
      GOPATH = "$HOME/golang";
      GOBIN  = "$HOME/golang/bin";
    };

    # ── initContent ───────────────────────────────────────────────────────
    # lib.mkBefore prepends content before home-manager's generated lines,
    # which is required for the p10k instant prompt block.
    # The regular string is appended after Oh My Zsh and plugins are loaded.
    initContent = lib.mkMerge [
      (lib.mkBefore ''
        if [[ -r "''${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-''${(%):-%n}.zsh" ]]; then
          source "''${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-''${(%):-%n}.zsh"
        fi
      '')
      ''
        # Go: add GOPATH/bin to PATH (sessionVariables alone may not propagate in time)
        export PATH="$PATH:$GOPATH/bin"

        # Rust: cargo installs binaries here
        export PATH="$PATH:$HOME/.cargo/bin"

        # fnm (Fast Node Manager)
        # fnm is a single binary; this activates automatic version switching.
        eval "$(fnm env --use-on-cd --shell zsh)"

        # SDKMan — managed via Homebrew (sdkman/tap/sdkman-cli).
        # Must be sourced at the end of .zshrc (SDKMan requirement).
        # Guarded so this doesn't fail in non-Homebrew environments (e.g. CI).
        if command -v brew &>/dev/null; then
          export SDKMAN_DIR="$(brew --prefix sdkman-cli)/libexec"
          [[ -s "$SDKMAN_DIR/bin/sdkman-init.sh" ]] && source "$SDKMAN_DIR/bin/sdkman-init.sh"
        fi

        # Restore recent path search - https://github.com/marlonrichert/zsh-autocomplete/issues/752
        zstyle -e ':completion:*:directories' fake '[[ -z $PREFIX$SUFFIX || -d $PREFIX$SUFFIX ]] || +autocomplete:recent-directories'
        zstyle ':completion:*:directories' sort no

        # Powerlevel10k theme
        source "${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k/powerlevel10k.zsh-theme"
        [[ -f ~/.p10k.zsh ]] && source ~/.p10k.zsh

        # Machine-specific overrides not tracked in git
        [[ -f ~/.local.zshrc ]] && source ~/.local.zshrc
      ''
    ];
  };

  # Export Go and Rust bin dirs to launchd so GUI apps also see them
  home.sessionPath = [
    "$HOME/golang/bin"
    "$HOME/.cargo/bin"
  ];
}
