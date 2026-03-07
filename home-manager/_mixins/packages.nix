# home-manager/_mixins/packages.nix
# User packages installed via home-manager
{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # ── General tools ──────────────────────────────────────────────────
    inetutils     # Provides telnet (pkgs.telnet was removed from nixpkgs)
    just          # Command runner (justfile)
    wget
    mas           # Mac App Store CLI (called by nix-darwin's homebrew module)
    jq            # JSON processor
    yq            # YAML processor
    ripgrep       # Fast grep (rg)
    tree

    # ── Go toolchain ───────────────────────────────────────────────────
    go
    gofumpt       # Stricter gofmt formatter
    golangci-lint # Multi-linter runner
    # mockery — not available in nixpkgs 25.11; install via: go install github.com/vektra/mockery/v2@latest

    # ── Node.js ────────────────────────────────────────────────────────
    # nodejs_22 is the current LTS release.
    # fnm (Fast Node Manager)
    # handles multiple Node versions without fighting Nix's PATH management.
    nodejs_22
    pnpm
    fnm

    # ── Rust ───────────────────────────────────────────────────────────
    # rustup manages the Rust toolchain (stable/nightly, targets, components).
    # After first `darwin-rebuild switch`, run `rustup-init` once.
    rustup

    # ── Kubernetes / Helm ──────────────────────────────────────────────
    kubernetes-helm
    kubectl

    # ── AI / LLM ───────────────────────────────────────────────────────
    ollama
  ];
}
