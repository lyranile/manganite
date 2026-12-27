# Update

Images rebuild daily; stable releases are cut from them and published with ISO/QCOW2 downloads.

Updates are staged by bootc and only take effect on reboot — your previous deployment stays bootable until then.

`bootc-fetch-apply-updates.timer` and `flatpak-user-update.timer` are enabled by default (`rpm-ostreed-automatic.timer` is disabled in the image), so Flatpak updates are applied automatically in the background.

Update, then reboot:

```sh
ujust changelogs   # Preview incoming changes
ujust upgrade      # Update the system including Flatpaks and Homebrew
systemctl reboot
```

## Rollback

If something goes wrong, roll back to the previous deployment at any time:

```sh
sudo bootc rollback
sudo systemctl reboot
```

Before rebooting, `bootc rollback` cancels the staged update.

After rebooting into a bad update, roll back from the boot menu (previous deployment) — or confirm the deployments first:

```sh
ostree admin status # Confirm deployments, then reboot into the older entry
```

## Switch Back

You can leave Manganite the same way you arrived — just switch to any other `bootc` image:

```sh
sudo bootc switch ghcr.io/ublue-os/bluefin:stable
sudo systemctl reboot
```

---

**Next:** [Configure →](configure.md)
