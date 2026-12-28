# Update

Every push to `main` builds a dev prerelease and moves `:latest`; a `release:` commit cuts a stable release and moves `:stable`. Disk images ship with every release - see [Build](build.md#disk). All latest/stable references: [Download](index.md#channels).

Bootc stages updates - they apply on reboot. Previous deployment stays bootable.

Timers on by default: `bootc-fetch-apply-updates`, `flatpak-user-update`.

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
