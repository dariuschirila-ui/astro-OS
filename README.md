# 🌌 ASTRO OS 5.0

**A Debian-based desktop for everyday computing, customization and gaming.**

ASTRO OS is an independent Debian 13 (Trixie) live-system project for 64-bit Intel/AMD PCs. It uses KDE Plasma and aims to provide a familiar desktop without bundled AI assistants, advertising, forced accounts or telemetry services.

> **Development status:** This repository contains build source, not a prebuilt ISO. The ISO build has not yet been verified on physical hardware. Treat this as an experimental development image.

## Features

- Debian 13 Trixie, amd64
- KDE Plasma desktop and SDDM
- Firefox ESR and Chromium
- Discover, APT and Flatpak support
- NetworkManager, PipeWire, Bluetooth and printing support
- Debian firmware packages
- LibreOffice, VLC, GParted and Synaptic
- Mesa/Vulkan tools, GameMode and MangoHud
- Astro Welcome and Astro Game Hub

## Gaming

Astro Game Hub can offer optional installs of Steam, Heroic, Lutris, Prism Launcher and Bottles through Flathub.

- Steam/Proton supports many games, but not every game or anti-cheat system.
- Prism Launcher is for Minecraft Java; a valid account and game ownership are required.
- Roblox has no officially supported Linux desktop client. ASTRO OS does not promise Roblox compatibility.
- Wine/Bottles can run some Windows applications, not all.
- NVIDIA driver support may require installing the appropriate Debian driver after boot/installation.

## Build the ISO on Windows 11

The local build uses **WSL 2 with Debian 13**. No GitHub Actions tab is required.

1. Open PowerShell as Administrator and install Debian:
   `wsl --install -d Debian`
2. Restart Windows if requested, then open Debian from the Start menu.
3. Create your Linux username and password.
4. In the Debian terminal, install the build tools:

   ```bash
   sudo apt update
   sudo apt install -y git live-build debootstrap squashfs-tools xorriso
   ```

5. Download the source:

   ```bash
   git clone https://github.com/dariuschirila-ui/astro-OS.git
   cd astro-OS
   ```

6. Check the source and build:

   ```bash
   chmod +x auto/config scripts/*.sh config/includes.chroot/usr/local/bin/astro-*
   ./scripts/check-source.sh
   sudo ./scripts/build-local.sh
   ```

7. When the build succeeds, the ISO and checksum will be in the repository folder:

   - `astro-os-5.0-amd64.iso`
   - `astro-os-5.0-amd64.iso.sha256`

The first build downloads many Debian packages and can take a while. Keep the PC connected to the internet and leave plenty of free disk space.

## Boot and test

Use a virtual machine first. Do not install on your main Windows disk until you have tested booting, networking, audio, graphics, and the installer. Writing an ISO to a USB drive erases that USB drive. Installing an OS can erase the selected internal drive.

The build configuration requests the Debian live installer boot-menu integration. A separate branded graphical installer is not included or verified in this version. Do not assume a desktop installer shortcut exists.

## Update an installed system

```bash
sudo apt update
sudo apt full-upgrade
flatpak update
```

## Limitations

ASTRO OS is a Debian remix, not an official Debian, Valve, Microsoft, Mojang, Epic or Roblox product. Hardware support and game compatibility vary. Not every Windows app or game works on Linux. A successful ISO build does not prove that the image boots or installs correctly on every PC.

## License

Project configuration and scripts are GPL-3.0-or-later. Debian packages and third-party applications retain their own licenses and trademarks.

**ASTRO OS — Built for freedom. Designed for everyone.**
