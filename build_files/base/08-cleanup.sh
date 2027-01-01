#!/usr/bin/bash

echo "::group:: ===$(basename "$0")==="

set -eoux pipefail

rm -rf /var/lib/dnf /var/lib/rpm-state /var/lib/xkb \
	/var/lib/power-profiles-daemon /var/lib/greetd /var/roothome/.cache || true

find /run /tmp /var/tmp -mindepth 1 -maxdepth 1 -exec rm -rf {} + 2>/dev/null || true

dnf5 remove -y 'google-noto-sans-*-fonts' julietaula-montserrat-fonts 'ibus*' 2>/dev/null || true
rm -rf /usr/share/fonts/google-noto-sans-*-fonts /usr/share/fonts/julietaula-montserrat-fonts /usr/share/fonts/dejavu /usr/share/fonts/liberation* /usr/share/ibus || true

dnf5 clean all || true
rm -rf /var/log/*

glib-compile-schemas /usr/share/glib-2.0/schemas/ 2>/dev/null || true
gtk-update-icon-cache -f /usr/share/icons/hicolor 2>/dev/null || true
gtk-update-icon-cache -f /usr/share/icons/Papirus 2>/dev/null || true
gtk-update-icon-cache -f /usr/share/icons/Papirus-Dark 2>/dev/null || true
gtk-update-icon-cache -f /usr/share/icons/Adwaita 2>/dev/null || true

echo "::endgroup::"
