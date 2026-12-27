# Update

Images rebuild daily; stable releases are cut from them and published with ISO/QCOW2 downloads. Updates are staged by bootc and only take effect on reboot — your previous deployment stays bootable until then.

```sh
ujust changelogs   # preview incoming changes
ujust upgrade      # system + Flatpaks + Homebrew, staged
systemctl reboot
```

## Rollback

Before rebooting, `bootc rollback` cancels the staged update. After rebooting into a bad update, roll back from the boot menu (previous deployment) or:

```sh
ostree admin status   # confirm deployments, then reboot into the older entry
```
