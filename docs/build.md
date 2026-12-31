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

### Cloudflare R2

Uploads are skipped until configured (`vars.R2_BUCKET` empty). To enable:

1. Create a Cloudflare R2 bucket (e.g. `manganite-downloads`) and enable public access.
2. Attach a public domain to the bucket (Cloudflare custom domain, e.g. `dl.manganite.dev`) - or use the bucket's `pub-….r2.dev` URL.
3. In repo settings, set variable `R2_BUCKET` to the bucket name and secrets `R2_ACCOUNT_ID`, `R2_ACCESS_KEY_ID`, `R2_SECRET_ACCESS_KEY` (R2 API token with Object Read & Write).
4. Point the download links at the public domain: search `dl.manganite.dev` in `docs/download.md`, `README.md`, and `.github/templates/release-body.md`, and replace it (one-time, ~1 minute).

R2 egress is free. Only stable uploads touch R2 (dev builds skip it): they
overwrite the fixed root objects and delete every other object in the bucket,
so only the latest stable pair of ISOs (~12.5 GB total, just over the free
tier) is ever stored.

Channels (user-facing downloads: [Download](download.md)):

- **Latest** - every push cuts a `vX.Y.0-dev.N` prerelease tag/release and moves the rolling `:latest`, `:iso`, and `:iso-nvidia-open` refs.
- **Stable** - a `release:` commit cuts a `vX.Y.Z` stable release (GitHub `latest`), moves the `:stable`/`-stable` aliases, and tags the commit. Until the first stable release, the `-stable` disk refs do not exist - use the rolling or pinned (`:iso-vX.Y.Z`) refs above.

## Repository

- [Containerfile](https://github.com/lyranile/manganite/blob/main/Containerfile) - image build entrypoint.
- [tools/chunkah/Dockerfile](https://github.com/lyranile/manganite/blob/main/tools/chunkah/Dockerfile) - digest-pinned Chunkah image.
- [build_files/](https://github.com/lyranile/manganite/tree/main/build_files) - build scripts (shared + base).
- [system_files/](https://github.com/lyranile/manganite/tree/main/system_files) - files overlaid onto the image.
- [disk_config/](https://github.com/lyranile/manganite/tree/main/disk_config) - bootc-image-builder configs for ISO/raw.
- [Justfile](https://github.com/lyranile/manganite/blob/main/Justfile) - local build/run recipes.
- [docs/](https://github.com/lyranile/manganite/tree/main/docs) - this documentation (mdBook).

## Community

- [GitHub Discussions](https://github.com/lyranile/manganite/discussions) - strongly recommended

- [GitHub Issues](https://github.com/lyranile/manganite/issues)

- [Universal Blue Forums](https://universal-blue.discourse.group/) · [Universal Blue Discord](https://discord.gg/8RZGC3uFzA)

- [bootc discussion forums](https://github.com/bootc-dev/bootc/discussions)

Contributions are welcome - see [Contributing](https://github.com/lyranile/manganite#contributing) in the README.
