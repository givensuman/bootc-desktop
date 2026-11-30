#!/usr/bin/env bash

echo "::group:: ===$(basename "$0")==="
set -euo pipefail

dnf5 -y install --nogpgcheck \
    --repofrompath "terra,https://repos.fyralabs.com/terra\$releasever" \
    terra-release

dnf5 -y copr enable awood/bat-extras

CLI_PACKAGES=(
    direnv
    neovim
    chezmoi
    bat
    bat-extras
    bottom
    eza
    fd-find
    fish
    gh
    lazygit
    opencode
    ripgrep
    tmux
    zoxide
)

GUI_PACKAGES=(
    ghostty
)

dnf5 -y install "${CLI_PACKAGES[@]}" "${GUI_PACKAGES[@]}"

dnf5 -y copr disable awood/bat-extras

tee /etc/yum.repos.d/claude-code.repo <<'EOF'
[claude-code]
name=Claude Code
baseurl=https://downloads.claude.ai/claude-code/rpm/stable
enabled=1
gpgcheck=1
gpgkey=https://downloads.claude.ai/keys/claude-code.asc
EOF

dnf5 -y install claude-code

sudo curl -fLo \
    /etc/yum.repos.d/claude-desktop.repo \
    https://muneeb-i-khan.github.io/claude-desktop-fedora/claude-desktop.repo

dnf5 -y install claude-desktop


echo "::endgroup::"
