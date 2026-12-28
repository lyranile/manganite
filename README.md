# Manganite

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="system_files/usr/share/icons/hicolor/scalable/apps/manganite.svg">
  <source media="(prefers-color-scheme: light)" srcset="system_files/usr/share/icons/hicolor/scalable/apps/manganite.svg">
  <img alt="Manganite" src="system_files/usr/share/icons/hicolor/scalable/apps/manganite.svg" width="128">
</picture>

[![Release](https://github.com/lyranile/manganite/actions/workflows/release.yml/badge.svg)](https://github.com/lyranile/manganite/actions/workflows/release.yml)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/lyranile/manganite/badge)](https://scorecard.dev/viewer/?uri=github.com/lyranile/manganite)
[![License: Apache-2.0](https://img.shields.io/badge/License-Apache_2.0-blue.svg)](LICENSE)

A minimal, cloud-native desktop operating system built on the [Universal Blue](https://universal-blue.org/) [base-main](https://github.com/ublue-os/main) image. It layers the [Umbriel](https://noctalia.dev/umbriel) Wayland compositor (nightly, from Terra) and the [Noctalia](https://noctalia.dev/) shell on top of a desktop-free Fedora base, giving you a tiling desktop with near-zero maintenance — comfortable Super-key shortcuts for launching, workspaces and window movement (press Mod+Shift+F1 anytime for the cheatsheet), plus a precise flat-acceleration mouse, tap-to-click touchpad and wheel-based window switching.

![Manganite launcher](./docs/assets/launcher.png)

![Keyboard shortcuts](./docs/assets/shortcuts.png)

**Packages:**

- AMD/Intel: [`ghcr.io/lyranile/manganite:latest`](https://github.com/lyranile/manganite/pkgs/container/manganite)
- Nvidia: [`ghcr.io/lyranile/manganite-nvidia-open:latest`](https://github.com/lyranile/manganite/pkgs/container/manganite-nvidia-open)
- Releases: [all releases](https://github.com/lyranile/manganite/releases) (dev prereleases + stable) · [latest stable](https://github.com/lyranile/manganite/releases/latest) - every latest/stable reference is tabled in the [docs](https://lyranile.github.io/manganite/#channels)

## Mission

Manganite's mission is to provide a small, reliable, and hackable desktop operating system for people who want a tiling Wayland compositor without the weight of a full desktop environment. We aim to deliver:

- **Minimalism**: A desktop-free base with only what you need to work and play.
- **Reliability**: Atomic, image-based updates via `bootc` / `rpm-ostree`, so your system stays consistent and rollback is always one command away.
- **Tiling-first UX**: Umbriel as the compositor and Noctalia as the shell, tuned for keyboard-driven workflows.
- **Cloud-native delivery**: The whole OS is an OCI image. Rebasing, pinning, and reproducing your system is a container operation.

## Download

One GHCR reference per image - no parts to reassemble:

```bash
oras pull ghcr.io/lyranile/manganite-disks:iso-stable             # AMD/Intel ISO
oras pull ghcr.io/lyranile/manganite-disks:iso-nvidia-open-stable # NVIDIA ISO
oras pull ghcr.io/lyranile/manganite-disks:qcow2-stable           # VM image
```

Verify and decompress:

```bash
sha256sum -c manganite-x86_64.iso.zst.sha256
cosign verify-blob --key cosign.pub --signature manganite-x86_64.iso.zst.sig manganite-x86_64.iso.zst
zstd -d -o manganite-x86_64.iso manganite-x86_64.iso.zst
```

Rolling `:iso` follows the latest build; exact versions are pinned as `:iso-<version>`.

`latest`: every push. `stable`: `release:` commits.

## Install

ISO installs Fedora, then switches to signed Manganite (`%post` bootc switch).

Requirements:

- **CPU** - 64-bit x86_64, dual-core minimum - quad-core recommended
- **RAM** - 4 GB minimum - 8 GB recommended
- **Storage** - 32 GB SSD minimum - 64 GB+ recommended
- **Graphics** - Intel/AMD Wayland GPU minimum - NVIDIA RTX 20 / GTX 16-series or newer
- **Boot** - UEFI minimum - UEFI + Secure Boot recommended

1. Download via [Download](#download) above.
2. Write it to a USB drive:

```bash
sudo dd if=manganite-x86_64.iso of=/dev/sdX bs=4M status=progress
```

3. Boot from the USB drive, install as Fedora Atomic, and reboot.

First boot: Homebrew + bundled Flatpaks install in background - allow a few minutes (network).

## Rebase

If you already run a `bootc`-based system (Bazzite, Bluefin, Aurora, Fedora Atomic, or another Universal Blue image), you can switch to Manganite in place:

**AMD/Intel**

```bash
ghcr.io/lyranile/manganite:latest
```

newest build

```bash
ghcr.io/lyranile/manganite:stable
```

last stable release

**Nvidia**

```bash
ghcr.io/lyranile/manganite-nvidia-open:latest
```

newest build

```bash
ghcr.io/lyranile/manganite-nvidia-open:stable
```

last stable release

```bash
# AMD/Intel
sudo bootc switch --enforce-container-sigpolicy ghcr.io/lyranile/manganite:latest

# Nvidia
sudo bootc switch --enforce-container-sigpolicy ghcr.io/lyranile/manganite-nvidia-open:latest

# Reboot to apply
sudo systemctl reboot
```

To mutate in place without queuing a separate deployment:

```bash
sudo bootc switch --mutate-in-place --enforce-container-sigpolicy --transport registry ghcr.io/lyranile/manganite:latest
sudo systemctl reboot
```

After rebooting, confirm the running image with `sudo bootc status`.

Pin the last stable release instead of the rolling tag: `bootc switch ghcr.io/lyranile/manganite:stable` (or an exact version tag such as `:v0.1.0`).

Verify the image signature:

```bash
cosign verify --key cosign.pub --new-bundle-format=false ghcr.io/lyranile/manganite
```

## Update

Bootc stages updates - they apply on reboot. Previous deployment stays bootable.

```bash
ujust changelogs   # Preview incoming changes
ujust upgrade      # Update the system including Flatpaks and Homebrew
systemctl reboot
```

Before rebooting, `bootc rollback` cancels the staged update.

Rollback:

```bash
sudo bootc rollback
sudo systemctl reboot
```

Bad update? Boot the previous deployment from the menu, or confirm deployments first with `ostree admin status`.

Switch back to any other `bootc` image the same way:

```bash
sudo bootc switch ghcr.io/ublue-os/bluefin:stable
sudo systemctl reboot
```

## Included

- [Base](https://github.com/ublue-os/main) - Universal Blue base
- [Noctalia](https://noctalia.dev/) - Desktop shell
- [Greeter](https://docs.noctalia.dev/greeter/) - Login screen
- [Umbriel](https://docs.noctalia.dev/umbriel/) - Wayland compositor
- [Luciole](https://docs.noctalia.dev/luciole/) - File manager
- [Homebrew](https://brew.sh/) - Package manager for CLI tools
- [Bazaar](https://flathub.org/apps/io.github.kolunmi.Bazaar) - Flatpak apps
- [Secure Boot](https://github.com/ublue-os/akmods/tree/main/certs) - Supported using the Universal Blue signing key
- [Updates](https://github.com/bootc-dev/bootc) - Automatic atomic updates
- [Graphics](https://github.com/ublue-os/akmods) - NVIDIA open akmods with a pinned kernel

## Secureboot

Secure Boot is supported using the Universal Blue signing key. After the first installation you will be prompted to enroll the key in your BIOS.

Enter the password `universalblue` when prompted.

Automatic:

```bash
ujust enroll-secure-boot-key
```

Manual:

```bash
sudo mokutil --timeout -1
sudo mokutil --import /etc/pki/akmods/certs/akmods-ublue.der
sudo mokutil --list-enrolled
```

If that key file is not present, download the public key from the akmods repository and import the downloaded file instead: <https://github.com/ublue-os/akmods/raw/main/certs/public_key.der>

## NVIDIA

Pick `manganite-nvidia-open` on NVIDIA systems, `manganite` otherwise.

The default build has no NVIDIA stack. Set `NVIDIA_VARIANT="open"` to layer prebuilt open NVIDIA akmods; the kernel is pinned to the version the modules were built against, so do not upgrade the kernel independently.

## Backups

The system image is reproducible - your home data is not. `$HOME` is preserved across rebases and updates, but it is not part of the image.

Set up backups before reconfiguring:

- **Pika Backup** - Encrypted backups
- **Deja Dup** - Simple Backups
- **Rclone** - Backup with sync

Test a restore before you need it.

## Build

See the [Justfile](./Justfile) and [Repository](#repository) for build recipes. Quick start:

```bash
just build
just rechunk
```

Published images are rechunked with [Chunkah](https://github.com/coreos/chunkah), which strips OSTree sysroot data and turns the result into a **plain bootc image** for smaller delta updates.

- **Intel/AMD:** `just build` (default) - plain base image, no NVIDIA drivers.
- **NVIDIA:** `NVIDIA_VARIANT="open" just build` - layers the open NVIDIA akmods.

Disk images are built automatically by the [`release.yml`](https://github.com/lyranile/manganite/blob/main/.github/workflows/release.yml) workflow - there is nothing to trigger by hand. Every push to `main` runs the full pipeline.

## Repository

- [Containerfile](./Containerfile) - image build entrypoint.
- [tools/chunkah/Dockerfile](./tools/chunkah/Dockerfile) - digest-pinned Chunkah image.
- [build_files/](./build_files/) - build scripts (shared + base).
- [system_files/](./system_files/) - files overlaid onto the image.
- [disk_config/](./disk_config/) - bootc-image-builder configs for ISO/qcow2/raw.
- [Justfile](./Justfile) - local build/run recipes.
- [docs/](./docs/) - documentation (mdBook), also at <https://lyranile.github.io/manganite/>

## Community

- [Documentation](https://lyranile.github.io/manganite/) - documentation
- [GitHub Discussions](https://github.com/lyranile/manganite/discussions) - questions and discussion
- [Issues](https://github.com/lyranile/manganite/issues) - bug reports
- [Contributing](#contributing) - contributing guide
- [Universal Blue Forums](https://universal-blue.discourse.group/) - Universal Blue community forums
- [Universal Blue Discord](https://discord.gg/8RZGC3uFzA) - Universal Blue Discord server
- [bootc discussion forums](https://github.com/bootc-dev/bootc/discussions) - bootc discussions

## Conduct

This project follows the [Universal Blue Community Guidelines](https://universal-blue.org/contributing.html). We are committed to providing a welcoming and inclusive environment for all contributors and users.

## Contributing

Contributions are welcome. Please open an issue or pull request on GitHub. This project follows the [Universal Blue Community Guidelines](https://universal-blue.org/contributing.html).

## License

This project is licensed under the Apache License 2.0 - see the [LICENSE](LICENSE) file for details.

### Components

Manganite builds upon several open source projects:

- **Fedora Linux** - base operating system foundation
- **Universal Blue** - cloud-native desktop infrastructure (`base-main`)
- **Umbriel** - Wayland compositor
- **Noctalia** - desktop shell
- **Various CNCF / Flatpak projects** - cloud-native tooling and applications

All incorporated components maintain their respective licenses and attributions.

## History

<a href="https://star-history.com/#lyranile/manganite&Date">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://api.star-history.com/svg?repos=lyranile/manganite&type=Date&theme=dark" />
    <source media="(prefers-color-scheme: light)" srcset="https://api.star-history.com/svg?repos=lyranile/manganite&type=Date" />
    <img alt="Star History Chart" src="https://api.star-history.com/svg?repos=lyranile/manganite&type=Date" />
  </picture>
</a>

---

Made with [Universal Blue](https://universal-blue.org/) and [bootc](https://github.com/bootc-dev/bootc).
