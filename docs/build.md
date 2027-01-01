# Build

This page is for contributors and maintainers.

To install or use Manganite, see [Download](download.md) and [Install](install.md).

## Image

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

## Repository

- [Containerfile](https://github.com/lyranile/manganite/blob/main/Containerfile) - image build entrypoint.
- [tools/chunkah/Dockerfile](https://github.com/lyranile/manganite/blob/main/tools/chunkah/Dockerfile) - digest-pinned Chunkah image.
- [build_files/](https://github.com/lyranile/manganite/tree/main/build_files) - build scripts (shared + base).
- [system_files/](https://github.com/lyranile/manganite/tree/main/system_files) - files overlaid onto the image.
- [disk_config/](https://github.com/lyranile/manganite/tree/main/disk_config) - bootc-image-builder configs for ISO/raw.
- [Justfile](https://github.com/lyranile/manganite/blob/main/Justfile) - local build/run recipes.
- [docs/](https://github.com/lyranile/manganite/tree/main/docs) - this documentation (mdBook).
