# Update

Bootc stages updates apply on reboot with the previous deployment staying bootable.
Update, then reboot:

```sh
ujust changelogs   # Preview incoming changes
ujust upgrade      # Update the system including Flatpaks and Homebrew
systemctl reboot
```

## Rollback

Roll back anytime:

```sh
sudo bootc rollback
sudo systemctl reboot
```

Before rebooting, `bootc rollback` cancels the staged update.

Bad update? Boot the previous deployment from the menu, or check first:

```sh
ostree admin status # Confirm deployments, then reboot into the older entry
```

## Switch Back

Switch to any other `bootc` image:

```sh
sudo bootc switch ghcr.io/ublue-os/bluefin:stable
sudo systemctl reboot
```
