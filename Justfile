set shell := ["bash", "-euo", "pipefail", "-c"]

export DOCKER_HOST := env("DOCKER_HOST", "unix://" + env("XDG_RUNTIME_DIR", "/run/user/1000") + "/podman/podman.sock")

default:
    @just --list

_go-sudo:
    #!/usr/bin/env bash
    sudo --validate

# Lint build files
lint:
    #!/usr/bin/env bash
    hadolint Containerfile
    shellcheck build/*.sh

# Build the image
build:
    #!/usr/bin/env bash
    podman build -t fedora-desktop-image:development .

# Update the system
update: _go-sudo
    #!/usr/bin/env bash
    sudo bootc upgrade

# Layer a temporary mutable filesystem
overlay: _go-sudo
    #!/usr/bin/env bash
    sudo bootc usr-overlay


# Build the locally modified image
build-locally:
    #!/usr/bin/env bash
    podman --cgroup-manager=cgroupfs build -t fedora-desktop-image:localhost -f Containerfile.local

# Rebase to the locally modified image
switch-locally: _go-sudo
    #!/usr/bin/env bash
    sudo podman --cgroup-manager=cgroupfs build -t fedora-desktop-image:localroot -f Containerfile.local
    sudo bootc switch --transport containers-storage localhost/fedora-desktop-image:localroot

# Rebase to the remote image
switch-remote: _go-sudo
    #!/usr/bin/env/bash
    sudo bootc switch ghcr.io/givensuman/fedora-desktop-image:latest

# Run the GitHub workflow
ci: _go-sudo
    #!/usr/bin/env bash
    systemctl --user start podman.socket
    act pull_request -j build
