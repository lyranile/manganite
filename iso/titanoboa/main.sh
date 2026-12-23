#!/usr/bin/env -S bash -eo pipefail
#
# Project Titanoboa: create a bootable live ISO from a container image.
# The live image at /rootfs is packed as LiveOS/squashfs.img; the kernel,
# initramfs and boot menu come from /usr/lib/bootc-image-builder/iso.yaml
# inside that image.
# Usage: main.sh <live-image> [output-dir]

{
	# Image to be injected on the iso as squashfs. Example: localhost/manganite-live:latest
	TITANOBOA_CTR_IMAGE=${1:-${TITANOBOA_CTR_IMAGE:-}}

	# Directory where the ISO will be stored
	TITANOBOA_OUTPUT_DIR=${2:-${TITANOBOA_OUTPUT_DIR:-./output}}

	SCRIPT_DIR=$(cd "$(dirname "$0")" && pwd)

	mkdir -p "$TITANOBOA_OUTPUT_DIR"

	if [ -z "$TITANOBOA_CTR_IMAGE" ]; then
		echo "Error: container image in param 1 or TITANOBOA_CTR_IMAGE environment variable" >&2
		exit 1
	fi

	sudo podman run --rm -i \
		--cap-add sys_admin --security-opt label=disable \
		-v "$SCRIPT_DIR"/build_iso.sh:/src/build_iso.sh:ro \
		--mount type=image,source="$TITANOBOA_CTR_IMAGE",dst=/rootfs \
		-v "$(realpath "$TITANOBOA_OUTPUT_DIR")":/output \
		quay.io/fedora/fedora:latest /src/build_iso.sh
} >&2

realpath "$TITANOBOA_OUTPUT_DIR"/*.iso | head -1
