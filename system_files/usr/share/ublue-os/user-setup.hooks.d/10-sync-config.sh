#!/usr/bin/env bash
# Sync minimal shell shims from /etc/skel into $HOME.
#
# Canonical shell logic lives system-wide (/etc/profile.d/99-manganite.sh,
# /etc/zsh/zshrc.d/manganite.zsh) and updates with the image -- it needs
# no sync. This hook only pushes the thin per-user shims below to
# existing users; bump SYNC_VERSION when a shim changes. An unchanged
# version is skipped, so personal overrides added below the shim header
# survive until the next bump. Differing files are backed up to
# <file>.bak first.
#
# Deliberately not synced: other /etc/skel files (e.g.
# ~/.local/state/noctalia/settings.toml). Those seed new users only and
# are user state thereafter.

SKEL_DIR="${SKEL_DIR:-/etc/skel}"
VERSION_FILE="${HOME}/.local/share/ublue/sync-version"
SYNC_VERSION="3"
SHIMS=(.profile .zshrc .bashrc .bash_profile)

if [ -f "$VERSION_FILE" ] && [ "$(cat "$VERSION_FILE" 2>/dev/null)" = "$SYNC_VERSION" ]; then
	echo "Config sync already done for version $SYNC_VERSION, skipping."
	exit 0
fi

if [ ! -d "$SKEL_DIR" ]; then
	echo "Config sync: $SKEL_DIR not found, skipping." >&2
	exit 1
fi

echo "Syncing shell shims from $SKEL_DIR to $HOME (version $SYNC_VERSION)..."
mkdir -p "$(dirname "$VERSION_FILE")"

status=0
for f in "${SHIMS[@]}"; do
	src="$SKEL_DIR/$f"
	dest="$HOME/$f"

	if [ ! -f "$src" ]; then
		echo "Config sync: $src missing, skipping." >&2
		continue
	fi

	if [ -f "$dest" ] && cmp -s "$src" "$dest"; then
		continue
	fi

	if ! mkdir -p "$(dirname "$dest")"; then
		echo "Config sync: failed to create $(dirname "$dest")" >&2
		status=1
		continue
	fi

	had_existing=0
	if [ -e "$dest" ]; then
		had_existing=1
		if ! cp -a "$dest" "$dest.bak"; then
			echo "Config sync: failed to back up $dest to $dest.bak" >&2
			status=1
			continue
		fi
	fi

	if ! cp "$src" "$dest"; then
		echo "Config sync: failed to copy $src to $dest" >&2
		status=1
		continue
	fi

	if [ "$had_existing" -eq 1 ]; then
		echo "Updated $f (previous version saved to $f.bak)"
	else
		echo "Installed $f"
	fi
done

if [ "$status" -ne 0 ]; then
	echo "Config sync failed; version not recorded, will retry at next login." >&2
	exit 1
fi

echo "$SYNC_VERSION" >"$VERSION_FILE"
echo "Config sync complete."
