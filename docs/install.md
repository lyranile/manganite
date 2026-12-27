# Install

The ISO boots the Fedora installer, then switches the installed system to the signed Manganite image (`%post` bootc switch) — first boot lands directly in the Manganite session.

UEFI, 64-bit.

## Requirements

- **CPU**

  64-bit x86_64, dual-core minimum — quad-core recommended

- **RAM**

  4 GB minimum — 8 GB recommended

- **Storage**

  32 GB SSD minimum — 64 GB+ recommended

- **Graphics**

  Intel/AMD Wayland GPU minimum — NVIDIA RTX 20 / GTX 16-series or newer (open variant) recommended

- **Boot**

  UEFI minimum — UEFI + Secure Boot recommended

## ISO

1. [Download the ISO](index.md#download)

2. Write it to a USB drive:

   ```sh
   sudo dd if=manganite-stable-x86_64.iso of=/dev/sdX bs=4M status=progress
   ```

3. Boot from the USB drive, install as Fedora Atomic, and reboot.

First boot unpacks Homebrew and installs the bundled Flatpaks in the background — give it a few minutes on a network connection before judging app availability.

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

<img src="assets/nvidia.svg" alt="NVIDIA logo" width="28" style="vertical-align:middle"> Two variants are published: the base image (`manganite`) and the NVIDIA open image (`manganite-nvidia-open`).

Pick the NVIDIA variant on systems with an NVIDIA GPU.

The default build enables the open NVIDIA stack (`NVIDIA_VARIANT="open"`). It layers prebuilt open NVIDIA akmods and pins the kernel to the version the modules were built against, so do not upgrade the kernel independently.

To build a plain (no-NVIDIA) image locally, set `NVIDIA_VARIANT="none"` before building — see [Build](build.md#building-locally).

## Backups

The system image is reproducible — your home data is not.

Set up backups before reconfiguring:

- **rclone** (Homebrew, from the bundled Brewfile) — sync to cloud/remotes

- **Your backup tool of choice** — `$HOME` is preserved across rebases and updates, but it is not part of the image

Test a restore before you need it.

## Rebase

Already on a `bootc`-based system (Bazzite, Bluefin, Aurora, Fedora Atomic, or another Universal Blue image)? Switch in place — user data in `$HOME` is preserved.

Two variants are published:

**Base**

```sh
sudo bootc switch --enforce-container-sigpolicy ghcr.io/lyranile/manganite:latest
```

**NVIDIA Open**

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

Pin an exact release instead of the rolling tag: `bootc switch ghcr.io/lyranile/manganite:stable-20261227`.

Changed your mind? See [Update](update.md#rollback).

---

**Next:** [Usage →](usage.md)
