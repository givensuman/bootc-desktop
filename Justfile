set shell := ["bash", "-euo", "pipefail", "-c"]

export DOCKER_HOST := env("DOCKER_HOST", "unix://" + env("XDG_RUNTIME_DIR", "/run/user/1000") + "/podman/podman.sock")

default:
    @just --list

_go-sudo:
    #!/usr/bin/env bash
    sudo --validate

# Lint the Containerfile and shell scripts
lint:
    #!/usr/bin/env bash
    hadolint Containerfile
    shellcheck build/*.sh

# Build the image
build:
    #!/usr/bin/env bash
    podman build -t fedora-desktop-image:dev .

# Build the locally modified image
build-locally: _go-sudo
    #!/usr/bin/env bash
    sudo podman --cgroup-manager=cgroupfs build -t fedora-desktop-image:local -f Containerfile.local

# Rebase to the locally modified image
switch-locally: _go-sudo build-locally
    #!/usr/bin/env bash
    # Build with `sudo` for now
    # sudo podman image scp $(whoami)@localhost::fedora-desktop-image:local root@localhost::
    sudo bootc switch --transport containers-storage localhost/fedora-desktop-image:local

# Run the GitHub workflow
ci: _go-sudo
    #!/usr/bin/env bash
    systemctl --user start podman.socket
    act pull_request -j build
