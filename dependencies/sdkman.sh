#!/bin/bash
set -euo pipefail

# https://github.com/sdkman/homebrew-tap
brew tap sdkman/tap
brew install sdkman-cli

# Keep candidates between upgrades
brew pin sdkman-cli