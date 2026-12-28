#!/usr/bin/bash

echo "::group:: ===$(basename "$0")==="

set -eoux pipefail

# Bake Brewfile into the tarball extracted on first boot.
STAGE="/var/tmp/homebrew-build"
PREFIX="${STAGE}/home/linuxbrew/.linuxbrew"
BREWFILE="/usr/share/ublue-os/Brewfile"

if [[ -f "${BREWFILE}" && -f /usr/share/homebrew.tar.zst ]]; then
	id brewbuilder >/dev/null 2>&1 || useradd -M -d "${STAGE}/home/brewbuilder" -s /bin/bash brewbuilder
	mkdir -p "${STAGE}/home/linuxbrew" "${STAGE}/home/brewbuilder"
	tar --zstd -xf /usr/share/homebrew.tar.zst -C "${STAGE}"
	chown -R brewbuilder:brewbuilder "${STAGE}/home"
	runuser -u brewbuilder -- env \
		HOME="${STAGE}/home/brewbuilder" \
		HOMEBREW_NO_ANALYTICS=1 \
		HOMEBREW_NO_AUTO_UPDATE=1 \
		"${PREFIX}/bin/brew" bundle --file="${BREWFILE}"
	tar --zstd --owner=0 --group=0 --numeric-owner \
		-cf /usr/share/homebrew.tar.zst.new -C "${STAGE}" home/linuxbrew/.linuxbrew
	mv /usr/share/homebrew.tar.zst.new /usr/share/homebrew.tar.zst
	du -sh /usr/share/homebrew.tar.zst
	userdel brewbuilder || true
	groupdel brewbuilder 2>/dev/null || true
fi

rm -rf "${STAGE}"

echo "::endgroup::"
