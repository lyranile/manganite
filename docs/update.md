# Update

Images rebuild daily; stable releases are cut from them and published with ISO/QCOW2 downloads. Updates are staged by bootc and only take effect on reboot — your previous deployment stays bootable until then.

```sh
ujust changelogs   # Preview incoming changes
ujust upgrade      # Update the system including Flatpaks and Homebrew
systemctl reboot
```

## Rollback

Before rebooting, `bootc rollback` cancels the staged update. After rebooting into a bad update, roll back from the boot menu (previous deployment) or:

```sh
ostree admin status # Confirm deployments, then reboot into the older entry
```
