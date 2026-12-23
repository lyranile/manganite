# ~/.bashrc: bash interactive configuration.
#
# zsh is the distro default shell; this file keeps bash behaving the same.

# --- System-wide bash settings ---------------------------------------------
if [ -f /etc/bashrc ]; then
	. /etc/bashrc
fi
if [ -f /usr/share/bash-prexec ]; then
	. /usr/share/bash-prexec
fi

# --- Environment -----------------------------------------------------------
# Same environment as sh/zsh login shells (PATH, XDG, Homebrew...).
if [ -f "$HOME/.profile" ]; then
	. "$HOME/.profile"
fi

# --- Shared interactive settings -------------------------------------------
# Aliases, prompt and tool hooks shared with zsh.
if [ -f "$HOME/.shellrc" ]; then
	. "$HOME/.shellrc"
fi
