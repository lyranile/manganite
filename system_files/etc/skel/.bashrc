# System
if [ -f /etc/bashrc ]; then
	. /etc/bashrc
fi
if [ -f /usr/share/bash-prexec ]; then
	. /usr/share/bash-prexec
fi

# Environment
if [ -f "$HOME/.profile" ]; then
	. "$HOME/.profile"
fi

# Shared
if [ -f "$HOME/.shellrc" ]; then
	. "$HOME/.shellrc"
fi
