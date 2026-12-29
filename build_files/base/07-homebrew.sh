#!/usr/bin/bash

echo "::group:: ===$(basename "$0")==="

set -eoux pipefail

# Bake Brewfile into the tarball extracted on first boot.
# Bottles are built for the canonical /home/linuxbrew/.linuxbrew prefix and
# most cannot be relocated to a longer prefix, so stage at that exact path.
# Staging under a temp prefix makes Homebrew build non-relocatable bottles
# (perl, openssl@4, python@3.15, ...) from source, which needs a compiler
# the image build does not have.
STAGE="/var/tmp/homebrew-build"
PREFIX="/home/linuxbrew/.linuxbrew"
BREWFILE="/usr/share/ublue-os/Brewfile"

if [[ -f "${BREWFILE}" && -f /usr/share/homebrew.tar.zst ]]; then
	id brewbuilder >/dev/null 2>&1 || useradd -M -d "${STAGE}/home/brewbuilder" -s /bin/bash brewbuilder
	mkdir -p /home/linuxbrew "${STAGE}/home/brewbuilder"
	tar --zstd -xf /usr/share/homebrew.tar.zst -C /
	chown -R brewbuilder:brewbuilder /home/linuxbrew "${STAGE}/home"
	runuser -u brewbuilder -- env \
		HOME="${STAGE}/home/brewbuilder" \
		HOMEBREW_NO_ANALYTICS=1 \
		HOMEBREW_NO_AUTO_UPDATE=1 \
		"${PREFIX}/bin/brew" bundle --file="${BREWFILE}"
	tar --zstd --owner=0 --group=0 --numeric-owner \
		-cf /usr/share/homebrew.tar.zst.new -C / home/linuxbrew/.linuxbrew
	mv /usr/share/homebrew.tar.zst.new /usr/share/homebrew.tar.zst
	du -sh /usr/share/homebrew.tar.zst
	userdel brewbuilder || true
	groupdel brewbuilder 2>/dev/null || true
fi

rm -rf "${STAGE}" /home/linuxbrew

echo "::endgroup::"
