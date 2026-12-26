# Manganite shell setup is canonical and system-wide in
# /etc/profile.d/99-manganite.sh (updated with the image); login shells
# normally load it via /etc/profile already. This shim covers shells
# that read ~/.profile without /etc/profile, and is load-guarded there
# against duplicates.
if [ -f /etc/profile.d/99-manganite.sh ]; then
	. /etc/profile.d/99-manganite.sh
fi

# Personal overrides go below.
