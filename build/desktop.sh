#!/usr/bin/env bash

echo "::group:: ===$(basename "$0")==="
set -euo pipefail

dnf5 -y install @cosmic-desktop-environment
systemctl enable cosmic-greeter.service
systemctl mask com.system76.Scheduler.service

flatpak remote-add \
    --system \
    --if-not-exists \
    --ostree-verbose \
    "flathub" "https://dl.flathub.org/repo/flathub.flatpakrepo"
flatpak install \
    --system \
    --assumeyes \
    --noninteractive \
    --ostree-verbose \
    "flathub" "runtime/org.freedesktop.Platform/x86_64/25.08"

flatpak remote-add \
    --system \
    --if-not-exists \
    --ostree-verbose \
    "cosmic" "https://apt.pop-os.org/cosmic/cosmic.flatpakrepo"
flatpak install \
    --system \
    --assumeyes \
    --noninteractive \
    --ostree-verbose \
    "cosmic" "io.github.cosmic_utils.weather-applet"

DESKTOP_PACKAGES=(
    wl-clipboard
    age

    rsms-inter-fonts
    jetbrains-mono-fonts
    google-noto-fonts-all
)

dnf5 -y install "${DESKTOP_PACKAGES[@]}"

EXCLUDED_PACKAGES=(
    cosmic-store  # Prefer GTK alternatives
    cosmic-player # ""
    cosmic-reader # ""
    # cosmic-edit # Removal breaks COSMIC at the moment
    # Prefer flatpak version
    firefox
    firefox-langpacks
)

for pkg in "${EXCLUDED_PACKAGES[@]}"; do
    if rpm -q "${pkg}" >/dev/null 2>&1; then
        dnf5 remove -y "${pkg}"
    fi
done

echo "::endgroup::"
