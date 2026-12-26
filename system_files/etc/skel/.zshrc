# Manganite shell setup is canonical and system-wide in
# /etc/zsh/zshrc.d/manganite.zsh + /etc/profile.d/99-manganite.sh
# (updated with the image). Stock /etc/zsh/zshenv sets NO_GLOBAL_RCS,
# so the global /etc/zsh/zshrc is skipped on this base and this shim
# is the primary activation; where the global does run, the load
# guard prevents duplicates.
if [ -z "${_MANGANITE_ZSHRC_LOADED:-}" ] && [ -f /etc/zsh/zshrc.d/manganite.zsh ]; then
	source /etc/zsh/zshrc.d/manganite.zsh
fi

# Personal overrides go below.
