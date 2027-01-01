# Install

ISO installs Fedora, then switches to signed Manganite (`%post` bootc switch).

## Requirements

- **CPU** - 64-bit x86_64, dual-core minimum - quad-core recommended
- **RAM** - 4 GB minimum - 8 GB recommended
- **Storage** - 32 GB SSD minimum - 64 GB+ recommended
- **Graphics** - Intel/AMD, or NVIDIA RTX 20 / GTX 16-series or newer
- **Boot** - UEFI minimum - UEFI + Secure Boot recommended

## ISO

1. [Download](download.md) the ISO for your GPU, and verify/unpack it ([Verify](download.md#verify)).
2. Write it to a USB drive: `dd if=manganite-x86_64.iso of=/dev/sdX bs=4M status=progress`
3. Boot from the USB drive, install, and reboot.

## Secure Boot

Supported by default with the Universal Blue kernel key.
On first boot the MOK enrollment menu appears: select **Enroll MOK**, password `universalblue`.

Missed it, or enrolling before install/rebase:

```sh
# Automatic
ujust enroll-secure-boot-key

# Manual
sudo mokutil --timeout -1
sudo mokutil --import /etc/pki/akmods/certs/akmods-ublue.der
mokutil --list-enrolled   # Confirm the "ublue kernel" key is listed
```

If not present, download and import the public key from the [akmods repository](https://github.com/ublue-os/akmods/raw/main/certs/public_key.der).

## NVIDIA

Pick the NVIDIA variant on NVIDIA systems, the plain one otherwise - see [Download](download.md#iso).
With the NVIDIA stack, the kernel is pinned to the akmod build.

## Backups

The system image is reproducible - your home data is not.
`$HOME` is preserved across rebases and updates, but it is not part of the image.
Set up backups before reconfiguring, and test a restore before you need it:

- Rclone
- Pika Backup
- Deja Vu

## Rebase

On Fedora Atomic / Universal Blue? Switch in place - `$HOME` preserved.

### AMD/Intel

```sh
sudo bootc switch --enforce-container-sigpolicy ghcr.io/lyranile/manganite:latest
```

### NVIDIA

```sh
sudo bootc switch --enforce-container-sigpolicy ghcr.io/lyranile/manganite-nvidia-open:latest
```

Then reboot to apply:

```sh
sudo systemctl reboot
```

To mutate in place without queuing a separate deployment, run

```sh
sudo systemctl reboot --mutate-in-place --transport registry
```

After rebooting, confirm the running image with `sudo bootc status`.
Pin the last stable release instead of the rolling tag:

```sh
sudo bootc switch --enforce-container-sigpolicy ghcr.io/lyranile/manganite:stable
```

Verify the image signature:

```sh
cosign verify --key cosign.pub --new-bundle-format=false ghcr.io/lyranile/manganite
```

Changed your mind? See [Update](update.md#rollback).
