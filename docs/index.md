# Manganite

Manganite is a minimal desktop for people who want a reliable, hassle-free tiling setup. Built on Universal Blue's base-main image, it layers the Umbriel compositor and Noctalia shell onto a clean Fedora base. Zero maintenance included.

<img src="assets/background.svg" alt="Manganite desktop background" style="width:100%;border-radius:12px">

**[Download Manganite](download.md)** - AMD/Intel and NVIDIA ISO, plus a VM image.

## Mission

- **Minimalism** - desktop-free base
- **Reliability** - atomic updates, one-command rollback
- **Tiling-first** - Umbriel + Noctalia, keyboard-driven
- **OCI image** - rebase, pin, reproduce as containers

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
- [bootc](https://github.com/bootc-dev/bootc) - Atomic, rollback-able updates on a Universal Blue base
