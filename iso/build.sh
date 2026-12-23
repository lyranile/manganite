#!/usr/bin/bash

set -eoux pipefail

# Configure the live environment inside the live image.
# TARGET_IMAGE is the published manganite image embedded as the offline
# install payload (e.g. ghcr.io/lyranile/manganite-nvidia-open:latest).
if [ -z "${TARGET_IMAGE:-}" ]; then
	echo "TARGET_IMAGE must be set (the image to embed and install)" >&2
	exit 1
fi

PACKAGES=(
	anaconda-live
	anaconda-webui
	bootc
	dracut-live
	dracut-squash
	gettext
	libblockdev-btrfs
	libblockdev-dm
	libblockdev-lvm
	livesys-scripts
	rsync
	skopeo
	slitherer
)

case "$(uname -m)" in
x86_64)
	PACKAGES+=(grub2-efi-x64-cdboot memtest86+)
	;;
aarch64)
	PACKAGES+=(grub2-efi-aa64-modules)
	;;
esac

dnf5 install -y "${PACKAGES[@]}"

# Embed the install payload so installs work offline.
mkdir -p /usr/lib/manganite/install
skopeo copy "docker://${TARGET_IMAGE}" "oci:/usr/lib/manganite/install/manganite-oci"

# Pre-install the system flatpaks declared by the base image. Non-fatal:
# the installed system runs flatpak-preinstall.service on first boot.
flatpak remote-add --system --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo || true
if [ -d /usr/share/flatpak/preinstall.d ]; then
	preinstall_ids="$(grep -h -Fe 'Flatpak Preinstall' /usr/share/flatpak/preinstall.d/*.preinstall 2>/dev/null | sed 's/.*Flatpak Preinstall//' | tr -d ']' | sort -u || true)"
	# shellcheck disable=SC2086
	flatpak install -y --system $preinstall_ids || echo "::warning:: flatpak preinstall failed, continuing"
fi

# Render the post-install origin rewrite with the embedded target ref.
# shellcheck disable=SC2016 # single-quoted: envsubst expands it, not the shell
envsubst '${TARGET_IMAGE}' \
	</usr/share/anaconda/post-scripts/install-configure-upgrade.ks.tmpl \
	>/usr/share/anaconda/post-scripts/install-configure-upgrade.ks

# Anaconda branding.
if [ -f /usr/share/icons/hicolor/scalable/apps/manganite.svg ]; then
	mkdir -p /usr/share/cockpit/branding/fedora
	cp /usr/share/icons/hicolor/scalable/apps/manganite.svg /usr/share/cockpit/branding/fedora/logo.svg
fi
# Firefox is an anaconda dependency but is not used by the installer.
rm -f /usr/share/applications/org.mozilla.firefox.desktop

# Stop tmpfiles from resetting the live greetd config on boot, so the
# autologin session written by livesys-umbriel survives. The baked config
# in /etc/greetd/config.toml already has the same content.
grep -rl '/etc/greetd' /usr/lib/tmpfiles.d/ 2>/dev/null |
	while IFS= read -r file; do
		sed -i '/\/etc\/greetd/d' "$file"
	done || true

# Create liveuser now (sysusers.d entry) so it exists before greetd starts,
# with an empty password for autologin, and a populated home directory.
systemd-sysusers
passwd -d liveuser || true
mkdir -p /home/liveuser
cp -a /etc/skel/. /home/liveuser/ 2>/dev/null || true
chown -R liveuser:liveuser /home/liveuser

# EFI assets for the ISO builder (titanoboa expects /boot/efi/EFI).
mkdir -p /boot/efi
cp -R --preserve=all /usr/lib/efi/*/*/EFI /boot/efi/ 2>/dev/null || true

# Rebuild the initramfs with live squashfs support.
kernel_path="$(find /usr/lib/modules -maxdepth 1 -type d | grep -v '.*\.img' | tail -n 1)"
DRACUT_NO_XATTR=1 dracut -v --force --add "dmsquash-live dmsquash-live-autooverlay" \
	"${kernel_path}/initramfs.img" --kver "$(basename "${kernel_path}")"

# Services for the live environment.
systemctl enable livesys.service livesys-late.service greetd.service var-tmp.mount var-lib-flatpak.mount
systemctl disable flatpak-preinstall.service systemd-firstboot.service \
	brew-setup.service brew-bundle.service \
	rpm-ostreed-automatic.timer flatpak-system-update.timer flatpak-user-update.timer || true
systemctl set-default graphical.target

systemd-firstboot --timezone UTC || true

dnf5 clean all
rm -rf /var/cache/libdnf5 /var/cache/dnf 2>/dev/null || true

# Verify the pieces the boot path depends on.
id liveuser
test -x /usr/bin/start-umbriel
grep -q '^\[initial_session\]' /etc/greetd/config.toml
grep -q 'user = "liveuser"' /etc/greetd/config.toml
test -f /usr/lib/manganite/install/manganite-oci/oci-layout
test -f /usr/share/anaconda/post-scripts/install-configure-upgrade.ks
test -f /etc/anaconda/profile.d/manganite.conf
