# Download

Official downloads - pick your GPU and a channel.

## ISO

For installing on bare metal. See [Install](install.md) for writing it to USB and booting.

**Stable** (`vX.Y.Z`) - recommended for most users:

- **[AMD/Intel ISO](https://dl.manganite.dev/manganite-x86_64.iso.zst)**
- **[NVIDIA ISO](https://dl.manganite.dev/manganite-nvidia-open-x86_64.iso.zst)** (RTX 20-series / GTX 16-series or newer)

**Latest** (`vX.Y.0-dev.N`) - built on every push, for testing unreleased
builds (see [ORAS Pull](#oras-pull))

One file per link. See [Verify](#verify) to check and decompress it.

## Verify

Each download has a `.sha256` and `.sha256.sig` sidecar. Grab
[`cosign.pub`](https://github.com/lyranile/manganite/blob/main/cosign.pub) from the repo root, verify both, then unpack -
example for the AMD/Intel ISO:

```sh
sha256sum -c manganite-x86_64.iso.zst.sha256
cosign verify-blob --key cosign.pub --signature manganite-x86_64.iso.zst.sha256.sig manganite-x86_64.iso.zst.sha256
zstd -d -o manganite-x86_64.iso manganite-x86_64.iso.zst
```

For NVIDIA, substitute `manganite-nvidia-open-x86_64.iso.zst`.

## ORAS Pull

Prefer one command? The same files pull as a single ORAS artifact from GHCR:

```sh
oras pull ghcr.io/lyranile/manganite-disks:iso              # Latest (rolling) - AMD/Intel
oras pull ghcr.io/lyranile/manganite-disks:iso-nvidia-open  # Latest (rolling) - NVIDIA
oras pull ghcr.io/lyranile/manganite-disks:iso-v0.0.0-dev.0 # A specific build (pinned)
```
