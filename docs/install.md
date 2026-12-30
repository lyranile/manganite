# Install

ISO installs Fedora, then switches to signed Manganite (`%post` bootc switch).

## Requirements

- **CPU** - 64-bit x86_64, dual-core minimum - quad-core recommended

- **RAM** - 4 GB minimum - 8 GB recommended

- **Storage** - 32 GB SSD minimum - 64 GB+ recommended

- **Graphics** - Intel/AMD Wayland GPU minimum - NVIDIA RTX 20 / GTX 16-series or newer

- **Boot** - UEFI minimum - UEFI + Secure Boot recommended

## ISO

1. [Download the ISO](index.md#download) - one GHCR reference, no parts to reassemble:

   ```sh
   oras pull ghcr.io/lyranile/manganite-disks:iso-stable
   ```

2. Verify and decompress:

   ```sh
   sha256sum -c manganite-x86_64.iso.zst.sha256
   cosign verify-blob --key cosign.pub --signature manganite-x86_64.iso.zst.sha256.sig manganite-x86_64.iso.zst.sha256
   zstd -d -o manganite-x86_64.iso manganite-x86_64.iso.zst
   ```

3. Write it to a USB drive:

   ```sh
   sudo dd if=manganite-x86_64.iso of=/dev/sdX bs=4M status=progress
   ```

4. Boot from the USB drive, install as Fedora Atomic, and reboot.

First boot: Homebrew + bundled Flatpaks install in background - allow a few minutes (network).

## Secure Boot

Supported by default (Universal Blue kernel key).

On first boot the MOK enrollment menu appears (QWERTY layout): select **Enroll MOK**, password `universalblue`.

Missed it, or enrolling before install/rebase:

```sh
# Automatic
ujust enroll-secure-boot-key

# Manual
sudo mokutil --timeout -1
sudo mokutil --import /etc/pki/akmods/certs/akmods-ublue.der
mokutil --list-enrolled   # Confirm the "ublue kernel" key is listed
```

If that key file is not present, download the public key from the [akmods repository](https://github.com/ublue-os/akmods/raw/main/certs/public_key.der) and import the downloaded file instead.

## NVIDIA

Pick `manganite-nvidia-open` on NVIDIA systems, `manganite` otherwise.

With the NVIDIA stack (`NVIDIA_VARIANT="open"`), the kernel is pinned to the akmod build - don't upgrade the kernel independently.

Plain image (default): `just build` - see [Build](build.md#build).

## Backups

The system image is reproducible - your home data is not. `$HOME` is preserved across rebases and updates, but it is not part of the image.

Set up backups before reconfiguring:

- **Pika Backup** - Encrypted backups 
- **Deja Dup** - Simple Backups
- **Rclone** - Backup with sync

Test a restore before you need it.

## Rebase

On Fedora Atomic / Universal Blue? Switch in place - `$HOME` preserved.

**AMD/Intel**

```sh
sudo bootc switch --enforce-container-sigpolicy ghcr.io/lyranile/manganite:latest
```

**Nvidia**

```sh
sudo bootc switch --enforce-container-sigpolicy ghcr.io/lyranile/manganite-nvidia-open:latest
```

Then reboot to apply:

```sh
sudo systemctl reboot
```

To mutate in place without queuing a separate deployment:

```sh
sudo bootc switch --mutate-in-place --enforce-container-sigpolicy --transport registry ghcr.io/lyranile/manganite:latest
sudo systemctl reboot
```

After rebooting, confirm the running image with `sudo bootc status`.

Pin the last stable release instead of the rolling tag: `bootc switch ghcr.io/lyranile/manganite:stable` (or an exact version tag such as `:v0.1.0`). All latest/stable references: [Download](index.md#channels).

Verify the image signature:

```sh
cosign verify --key cosign.pub --new-bundle-format=false ghcr.io/lyranile/manganite
```

Changed your mind? See [Update](update.md#rollback).
