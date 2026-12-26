#!/usr/bin/bash

echo "::group:: ===$(basename "$0")==="

set -eoux pipefail

# Canonical Manganite shell logic ships system-wide in system_files:
#   /etc/profile.d/99-manganite.sh   (shared env/aliases/tool init)
#   /etc/zsh/zshrc.d/manganite.zsh   (zsh-specific setup)
# Image upgrades therefore update shell setup for all users without
# touching $HOME; /etc/skel only holds thin per-user shims.
#
# Bash and zsh login shells need no activation here: /etc/profile and
# /etc/bashrc already source /etc/profile.d/*.sh, and /etc/zprofile
# sources /etc/profile. Interactive zsh has no .d mechanism in stock
# /etc/zsh/zshrc, so append a guarded sourcing loop to it. Note the
# stock /etc/zsh/zshenv sets NO_GLOBAL_RCS, which skips the global
# zshrc on this base -- there the skel ~/.zshrc shim is the primary
# activation for this same file, and the load guards in both files
# prevent double-loading where the global does run.
if [ -f /etc/zsh/zshrc ] && ! grep -q "# manganite-zshrc-d" /etc/zsh/zshrc; then
	cat >>/etc/zsh/zshrc <<'EOF'

# manganite-zshrc-d: source Manganite global zsh config (/etc/zsh/zshrc.d)
for _manganite_zshrc in /etc/zsh/zshrc.d/*.zsh; do
	[ -f "$_manganite_zshrc" ] && source "$_manganite_zshrc"
done
unset _manganite_zshrc
EOF
fi

echo "::endgroup::"
