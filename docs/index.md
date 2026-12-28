# Manganite

Manganite is a minimal desktop for people who want a reliable, hassle-free tiling setup. Built on Universal Blue's base-main image, it layers the Umbriel compositor and Noctalia shell onto a clean Fedora base. Zero maintenance included.

<img src="assets/background.svg" alt="Manganite desktop background" style="width:100%;border-radius:12px">

## Download

Pick your hardware, then download the matching image:

One GHCR reference per image - no parts to reassemble. Stable:

**AMD/Intel ISO**

```sh
oras pull ghcr.io/lyranile/manganite-disks:iso-stable
```

**NVIDIA ISO**

```sh
oras pull ghcr.io/lyranile/manganite-disks:iso-nvidia-open-stable
```

**VM image**

```sh
oras pull ghcr.io/lyranile/manganite-disks:qcow2-stable
```

**Verify and decompress**

```sh
sha256sum -c manganite-x86_64.iso.zst.sha256
cosign verify-blob --key cosign.pub --signature manganite-x86_64.iso.zst.sig manganite-x86_64.iso.zst
zstd -d -o manganite-x86_64.iso manganite-x86_64.iso.zst
```

### Channels

- **Latest (dev, every push):** tag `vX.Y.0-dev.N` (GitHub prerelease), containers `ghcr.io/lyranile/manganite:latest` and `ghcr.io/lyranile/manganite-nvidia-open:latest`, disks `manganite-disks:iso`, `manganite-disks:iso-nvidia-open`, `manganite-disks:qcow2` - [All releases](https://github.com/lyranile/manganite/releases)
- **Stable (`release:` commits):** tag `vX.Y.Z`, containers `ghcr.io/lyranile/manganite:stable` and `ghcr.io/lyranile/manganite-nvidia-open:stable`, disks `manganite-disks:iso-stable`, `manganite-disks:iso-nvidia-open-stable`, `manganite-disks:qcow2-stable` - [Latest stable](https://github.com/lyranile/manganite/releases/latest)

## Mission

- **Minimalism** - desktop-free base
- **Reliability** - atomic updates, one-command rollback
- **Tiling-first** - Umbriel + Noctalia, keyboard-driven
- **OCI image** - rebase, pin, reproduce as containers

## Base

Immutable Fedora Atomic (bootc) from Universal Blue `base-main`.

Two variants are published:

- **[manganite](https://github.com/lyranile/manganite/pkgs/container/manganite)** - Stock Fedora kernel modules
- **[manganite-nvidia-open](https://github.com/lyranile/manganite/pkgs/container/manganite-nvidia-open)** - NVIDIA open modules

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
