# Build

This page is for contributors and maintainers.

To install or use Manganite, see [Download](index.md) and [Install](install.md).

## Build

See the [Justfile](https://github.com/lyranile/manganite/blob/main/Justfile) for build recipes.

Quick start:

```bash
just build
just rechunk
```

Published images are rechunked with Chunkah as a plain bootc image, smaller deltas.

- **Intel/AMD** `just build` (default) - plain base image, no NVIDIA drivers.
- **NVIDIA** `NVIDIA_VARIANT="open" just build` - layers the open NVIDIA akmods.

## Disk

Disk images are built automatically by the [`release.yml`](https://github.com/lyranile/manganite/blob/main/.github/workflows/release.yml) workflow - there is nothing to trigger by hand. Every push to `main` runs the full pipeline.

Channels (canonical table: [Download](index.md#channels)):

- **Latest** - every push cuts a `vX.Y.0-dev.N` prerelease tag/release and moves the rolling `:latest`/`:iso` refs.
- **Stable** - a `release:` commit cuts a `vX.Y.Z` stable release (GitHub `latest`), moves `:stable`/`-stable` refs, and tags the commit.

## Repository

- [Containerfile](https://github.com/lyranile/manganite/blob/main/Containerfile) - image build entrypoint.

- [tools/chunkah/Dockerfile](https://github.com/lyranile/manganite/blob/main/tools/chunkah/Dockerfile) - digest-pinned Chunkah image.

- [build_files/](https://github.com/lyranile/manganite/tree/main/build_files) - build scripts (shared + base).

- [system_files/](https://github.com/lyranile/manganite/tree/main/system_files) - files overlaid onto the image.

- [disk_config/](https://github.com/lyranile/manganite/tree/main/disk_config) - bootc-image-builder configs for ISO/qcow2/raw.

- [Justfile](https://github.com/lyranile/manganite/blob/main/Justfile) - local build/run recipes.

- [docs/](https://github.com/lyranile/manganite/tree/main/docs) - this documentation (mdBook).

## Community

- [GitHub Discussions](https://github.com/lyranile/manganite/discussions) - strongly recommended

- [GitHub Issues](https://github.com/lyranile/manganite/issues)

- [Universal Blue Forums](https://universal-blue.discourse.group/) · [Universal Blue Discord](https://discord.gg/8RZGC3uFzA)

- [bootc discussion forums](https://github.com/bootc-dev/bootc/discussions)

Contributions are welcome - see [Contributing](https://github.com/lyranile/manganite#contributing) in the README.
