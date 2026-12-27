# Install

The ISO boots the Fedora installer, then switches the installed system to the signed Manganite image (`%post` bootc switch) — first boot lands directly in the Manganite session below. UEFI, 64-bit.

## Requirements

| Component | Minimum | Recommended |
|---|---|---|
| CPU | 64-bit x86_64, dual-core | Quad-core |
| RAM | 4 GB | 8 GB |
| Storage | 32 GB SSD | 64 GB+ |
| Graphics | Intel/AMD Wayland GPU | NVIDIA RTX 20 / GTX 16-series or newer (open variant) |
| Boot | UEFI | UEFI + Secure Boot |

## ISO

1. [Download the ISO](index.md#download)
2. Write to USB:

```sh
sudo dd if=manganite-stable-x86_64.iso of=/dev/sdX bs=4M status=progress
```

3. Boot from USB, install as Fedora Atomic, reboot.

First boot unpacks Homebrew and installs the bundled Flatpaks in the background — give it a few minutes on a network connection before judging app availability.

## Secure Boot

Supported by default (Universal Blue kernel key). On first boot the MOK enrollment menu appears (QWERTY layout): select **Enroll MOK**, password `universalblue`.

Missed it, or enrolling before install/rebase:

```sh
# Automatic
ujust enroll-secure-boot-key

# Manual
sudo mokutil --timeout -1
sudo mokutil --import /etc/pki/akmods/certs/akmods-ublue.der
mokutil --list-enrolled   # Confirm the "ublue kernel" key is listed
```

## Backups

The system image is reproducible — your home data is not. Set up backups before reconfiguring:

- **Pika Backup** (preinstalled) — graphical backups
- **rclone** (Homebrew) — sync to cloud/remotes

Test a restore before you need it.

## Rebase

Already on Fedora Atomic (Silverblue/Kinoite/mkosi images)? Switch in place — user data in `$HOME` is preserved:

```sh
# AMD/Intel Variant
bootc switch --enforce-container-sigpolicy ghcr.io/lyranile/manganite:latest

# NVIDIA variant:
bootc switch --enforce-container-sigpolicy ghcr.io/lyranile/manganite-nvidia-open:latest
systemctl reboot
```

Pin an exact release instead of the rolling tag: `bootc switch ghcr.io/lyranile/manganite:stable-20261227`.

Changed your mind? `bootc rollback` before rebooting returns to the previous deployment.
