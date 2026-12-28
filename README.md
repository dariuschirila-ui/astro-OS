# Astro OS 5.0 — Debian Gaming Desktop

Astro OS is a community Debian 13 (Trixie) live-system project for 64-bit Intel/AMD PCs. Version 5.0 focuses on a usable everyday desktop rather than a mock-up: KDE Plasma, hardware firmware, networking, audio, Bluetooth, printing, browsers, office tools, Flatpak, gaming utilities, a welcome app, and a live installer entry point.

**This ZIP is buildable source, not a prebuilt or hardware-tested ISO.** GitHub Actions builds the ISO. A successful build still needs VM and real-hardware testing before installation.

## Design goals

- Familiar desktop layout: bottom panel, application launcher, pinned apps, system tray and file manager.
- No bundled AI assistant, Copilot clone, AI sidebar, or AI-generated content.
- Debian package management (`apt`) plus Flatpak for optional apps.
- Gaming-ready foundations, while being honest about game compatibility.
- No forced online account, telemetry service, or subscription.

## Included desktop and applications

- Debian 13 Trixie, amd64
- KDE Plasma desktop, SDDM, Dolphin, Konsole, System Settings, Discover
- Firefox ESR and Chromium
- NetworkManager, Wi-Fi utilities, Bluetooth, PipeWire/WirePlumber
- Common firmware from Debian's `non-free-firmware` component
- VLC, LibreOffice, GParted, Synaptic, Kate, Ark, Spectacle
- Mesa/Vulkan tools, GameMode and MangoHud
- CUPS printing and SANE network scanning support
- Flatpak and Astro Welcome / Astro Game Hub

## Gaming

Astro Game Hub offers optional Flathub installs for Steam, Heroic, Lutris, Prism Launcher and Bottles. They are not all preinstalled; this keeps the ISO smaller and lets you choose what you need.

- **Steam:** Proton works for many games, but not every game or anti-cheat system.
- **Minecraft:** Prism Launcher supports Minecraft Java; a valid account and game ownership are required.
- **Roblox:** no officially supported Linux desktop client. Astro OS does not promise Roblox compatibility.
- **Windows `.exe`:** Bottles/Wine can run some apps, not all. It is not a Windows replacement.
- **NVIDIA:** the live system uses available open drivers. Install the appropriate Debian NVIDIA driver after installation if needed; test Secure Boot and driver compatibility.

## Build with GitHub

1. Extract the ZIP.
2. Create a GitHub repository, e.g. `astro-os`.
3. Upload the **contents** of this folder to the repository root. Keep `.github`, `auto`, and `config`.
4. Open **Actions → Build Astro OS 5.0 ISO → Run workflow**.
5. Download the artifact `astro-os-5.0-amd64`.
6. Test the ISO in a virtual machine first.

Pushes to `main` or `master` also start a build. The workflow retains artifacts for 14 days.

## Build locally

On a Debian 13 amd64 machine with internet and sufficient free disk space:

```bash
chmod +x auto/config scripts/*.sh config/includes.chroot/usr/local/bin/*
sudo ./scripts/build-local.sh
```

## Test checklist before installing

- [ ] ISO boots in UEFI mode
- [ ] ISO boots in legacy BIOS mode (if supported by the test machine)
- [ ] Live desktop starts at a usable resolution
- [ ] Wi-Fi/Ethernet connects
- [ ] Audio output and microphone work
- [ ] Keyboard, mouse, USB and Bluetooth work
- [ ] AMD/NVIDIA graphics behave acceptably
- [ ] Suspend/resume and brightness work where applicable
- [ ] Installer detects disks correctly
- [ ] Installation and first boot succeed

Writing an ISO to a USB drive erases that USB drive. Installing an OS can erase the selected internal drive. Back up files and get help from a knowledgeable adult before partitioning or installing.

## Updates

```bash
sudo apt update
sudo apt full-upgrade
flatpak update
```

## Limitations

This is a Debian remix, not an official Debian, Valve, Microsoft, Mojang, Epic or Roblox product. Hardware support varies. Not every Windows app or game works on Linux. No source ZIP can guarantee a fully working OS on every computer; the generated ISO must be built and tested.

## License

Project configuration and scripts are GPL-3.0-or-later. Debian packages and third-party applications retain their own licenses and trademarks.
