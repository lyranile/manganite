# vim: set ft=make :

# Manganite copy of upstream update.just (Bluefin 45); shipping this file
# replaces the base image's copy at build time. Keep it in sync with
# upstream -- the only local change is the user-setup re-run at the end
# of `update` below. (A 60-custom.just override cannot work: in just,
# the first duplicate recipe wins and aliases cannot be redefined.)
#
# Note: `bootc upgrade`/`rpm-ostree upgrade` only stage the new
# deployment, so skel changes from the new image are picked up by
# ublue-user-setup.service at the next login after rebooting into it.
# The re-run in `update` covers syncs pending in the booted system.

alias upgrade := update

# Update system, flatpaks and homebrew packages all at once, then re-run user setup
update:
    #!/usr/bin/bash
    if systemctl cat -- uupd.timer &> /dev/null; then
        SERVICE="uupd.service"
    else
        SERVICE="rpm-ostreed-automatic.service"
    fi
    if systemctl is-active --quiet "$SERVICE"; then
        echo "automatic updates are currently running, use \`journalctl -fexu $SERVICE\` to see logs"
        exit 1
    fi
    if grep -q -E -e "LockLayering=false" /etc/rpm-ostreed.conf ; then
        rpm-ostree upgrade
    else
        sudo bootc upgrade
    fi
    # rpm-ostree used due to bootc upgrade not supporting local layered packages
    # Updates system Flatpaks
    if flatpak remotes | grep -q system; then
        flatpak update -y
    fi
    # Update user Flatpaks
    if flatpak remotes | grep -q user; then
        flatpak update --user -y
    fi
    # Guard Brew if the user does not own brew/doesn't exist
    if [[ -O /var/home/linuxbrew/.linuxbrew/bin/brew ]]; then
        # Upgrade will run brew update if needed
        /var/home/linuxbrew/.linuxbrew/bin/brew upgrade
    fi
    # Re-run user setup hooks (e.g. the /etc/skel sync) for the booted system;
    # hooks/skel from the upgraded image apply after reboot, at next login.
    if systemctl --user restart ublue-user-setup.service; then
        echo "User setup re-run requested; reboot to apply the upgraded image and finish config sync."
    else
        echo "Warning: could not re-run user setup; config sync will run at next login." >&2
    fi

alias auto-update := toggle-updates

# Turn automatic updates on or off
toggle-updates ACTION="prompt":
    #!/usr/bin/bash
    CURRENT_STATE="disabled"
    if systemctl is-enabled -q rpm-ostreed-automatic.timer; then
        CURRENT_STATE="enabled"
    elif systemctl is-enabled -q uupd.timer; then
        CURRENT_STATE="enabled"
    fi

    echo "Automatic updates are currently ${CURRENT_STATE}"
    SELECTED_OPTION="$(gum choose --header="Toggle automatic updates?" "Enable" "Disable" "Cancel")"
    [[ "${SELECTED_OPTION}" == "Cancel" || "${SELECTED_OPTION}" == "" ]] && exit 0

    if systemctl cat -- uupd.timer &> /dev/null; then
        TIMER="uupd.timer"
    else
        TIMER="rpm-ostreed-automatic.timer"
    fi
    if [ "${SELECTED_OPTION}" == "Enable" ] ; then
        sudo systemctl enable "$TIMER"
        echo "Updates have been enabled"
    elif [ "${SELECTED_OPTION}" == "Disable" ] ; then
        sudo systemctl disable "$TIMER"
        echo "Updates have been disabled"
    fi
