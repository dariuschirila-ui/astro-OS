#!/usr/bin/env bash
set -Eeuo pipefail
test -s auto/config
bash -n auto/config
for f in config/includes.chroot/usr/local/bin/astro-*; do
  test -s "$f"
  sh -n "$f"
done
test -s config/package-lists/astro-desktop.list.chroot
test -s config/includes.chroot/usr/share/applications/astro-welcome.desktop
test -s config/includes.chroot/usr/share/applications/astro-game-hub.desktop
echo "Astro OS source checks passed."
