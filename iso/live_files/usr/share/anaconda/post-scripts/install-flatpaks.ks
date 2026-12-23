%post --erroronfail --nochroot
if [ -d /var/lib/flatpak ]; then
  deployment="$(ostree rev-parse --repo=/mnt/sysimage/ostree/repo ostree/1/1/0)"
  target="/mnt/sysimage/ostree/deploy/default/deploy/$deployment.0/var/lib/"
  mkdir -p "$target"
  systemctl stop var-lib-flatpak.mount || true
  rsync -aAXUHKP /var/lib/flatpak "$target"
  sync
fi
%end
