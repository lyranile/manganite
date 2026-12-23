# System
if [ -f /etc/bashrc ]; then
	. /etc/bashrc
fi
if [ -f /usr/share/bash-prexec ]; then
	. /usr/share/bash-prexec
fi

# Profile
if [ -f "$HOME/.profile" ]; then
	. "$HOME/.profile"
fi
