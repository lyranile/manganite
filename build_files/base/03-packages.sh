#!/usr/bin/bash

echo "::group:: ===$(basename "$0")==="

set -eoux pipefail

# shellcheck source=/dev/null
source "$(dirname "$0")/../shared/packages.sh"

dnf5 -y install "${SYSTEM_PACKAGES[@]}" "${ENHANCEMENT_PACKAGES[@]}"

mkdir -p /boot/efi
cp -Ra /usr/lib/efi/*/*/EFI /boot/efi 2>/dev/null || true

mkdir -p /etc/skel/.config
rm -rf /var/roothome/.cache

echo "::endgroup::"
