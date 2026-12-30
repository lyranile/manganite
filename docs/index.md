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
cosign verify-blob --key cosign.pub --signature manganite-x86_64.iso.zst.sha256.sig manganite-x86_64.iso.zst.sha256
zstd -d -o manganite-x86_64.iso manganite-x86_64.iso.zst
```

### Channels

**[Latest Releases](https://github.com/lyranile/manganite/releases)**L
- `ghcr.io/lyranile/manganite:latest`
- `ghcr.io/lyranile/manganite-nvidia-open:latest`
- 
**[Stable Releases](https://github.com/lyranile/manganite/releases/latest)**: 
- `ghcr.io/lyranile/manganite:stable`
- `ghcr.io/lyranile/manganite-nvidia-open:stable`

## Mission

- **Minimalism** - desktop-free base
- **Reliability** - atomic updates, one-command rollback
- **Tiling-first** - Umbriel + Noctalia, keyboard-driven
- **OCI image** - rebase, pin, reproduce as containers

## Base

Two variants are published from immutable Universal Blue's base:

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
