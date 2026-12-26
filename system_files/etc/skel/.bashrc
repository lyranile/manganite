# System (/etc/bashrc also sources /etc/profile.d/*.sh, which holds the
# canonical Manganite shell setup, for non-login shells)
if [ -f /etc/bashrc ]; then
	. /etc/bashrc
fi
if [ -f /usr/share/bash-prexec ]; then
	. /usr/share/bash-prexec
fi

# Personal overrides go below.
