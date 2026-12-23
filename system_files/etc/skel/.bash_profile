# ~/.bash_profile: bash login shells.
#
# zsh is the distro default shell; this keeps bash login shells consistent
# with interactive ones.

if [ -f "$HOME/.profile" ]; then
	. "$HOME/.profile"
fi

if [ -f "$HOME/.bashrc" ]; then
	. "$HOME/.bashrc"
fi
