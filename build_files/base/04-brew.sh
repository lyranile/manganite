#!/usr/bin/bash

echo "::group:: ===$(basename "$0")==="

set -eoux pipefail

mkdir -p /var/home/linuxbrew
tar --zstd -xf /usr/share/homebrew.tar.zst -C /var/home/linuxbrew --strip-components=2
chown -R 1000:1000 /var/home/linuxbrew
rm /usr/share/homebrew.tar.zst
touch /etc/.linuxbrew

echo "::endgroup::"
