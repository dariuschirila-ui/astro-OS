#!/usr/bin/env bash
set -Eeuo pipefail
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"
if [[ "$EUID" -ne 0 ]]; then
  echo "Run with: sudo ./scripts/build-local.sh" >&2
  exit 1
fi
export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install -y --no-install-recommends live-build debootstrap squashfs-tools xorriso
chmod +x auto/config scripts/*.sh config/includes.chroot/usr/local/bin/astro-*
./scripts/check-source.sh
lb clean --purge || true
lb config
lb build 2>&1 | tee build.log
ISO="live-image-amd64.hybrid.iso"
if [[ ! -s "$ISO" ]]; then
  echo "Build failed: expected $ISO was not created." >&2
  exit 1
fi
cp "$ISO" astro-os-5.0-amd64.iso
sha256sum astro-os-5.0-amd64.iso > astro-os-5.0-amd64.iso.sha256
echo "ISO created: $ROOT_DIR/astro-os-5.0-amd64.iso"
