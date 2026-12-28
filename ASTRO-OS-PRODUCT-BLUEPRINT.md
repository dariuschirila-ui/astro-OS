# Astro OS — Product & Engineering Blueprint
**Research snapshot:** 28 December 2026  
**Project direction:** a polished, gaming-friendly Debian desktop that is reliable for everyday use.

> This is a product and engineering plan, not a claim that every feature has already been implemented or tested. Linux game compatibility and hardware support vary. The ISO must pass the release checklist before it should be recommended for installation.

## 1. Product vision

Astro OS should feel like a complete desktop operating system from first boot: recognizable desktop, taskbar, Start-style launcher, settings, file manager, software center, updates, installer, recovery options and clear support. It should be fast, predictable, privacy-respecting and free of bundled AI assistants, Copilot-style panels, ads and forced accounts.

**Who it is for**
- People moving from Windows who want a familiar desktop.
- PC gamers who want a Linux system with Steam/Proton and other launchers.
- Students and everyday users who need browsers, documents, media and file tools.
- People who want a clean OS without unnecessary extras.

**What makes Astro worth installing**
1. A clear, polished KDE desktop with sensible defaults.
2. A proper try-before-install experience and a safe, understandable installer.
3. One place to find and update apps.
4. A transparent gaming compatibility guide.
5. Good hardware detection, firmware and driver guidance.
6. Strong recovery and backup choices.
7. No forced cloud account, ads, bundled AI or hidden telemetry.
8. Honest support information and published test results.

## 2. Recommended technical foundation

| Area | Recommended decision | Reason |
|---|---|---|
| Base | Debian 13 “Trixie”, stable; track security and point updates | Predictable package base and long support window |
| First architecture | amd64 (64-bit Intel/AMD PCs) | Best fit for desktop PCs and PC gaming |
| Desktop | KDE Plasma 6 | Flexible, modern and configurable; can be arranged like Windows |
| Display | Wayland default, retain an X11 fallback where supported | Modern desktop path plus compatibility option |
| Session/display manager | SDDM | Natural fit for KDE |
| Kernel | Debian-supported kernel; no custom kernel initially | Easier security and hardware maintenance |
| ISO | Debian Live `live-build` | Standard Debian tooling for customized live images |
| Installer | Calamares with Astro-specific settings | Friendly graphical installation from the live desktop |
| Package manager | APT for base/system software | Uses signed Debian repositories |
| App delivery | KDE Discover + Flatpak/Flathub for desktop apps | Familiar graphical app store and app isolation |
| Filesystem | ext4 default; Btrfs optional/advanced | Simple default; snapshots can be offered as an informed option |
| Boot | UEFI first; keep Secure Boot support using Debian-signed boot components | Avoid making users disable a standard security feature |
| Updates | Debian security updates + Discover/manual system updates | Keep system updates clear and user-controlled |
| Release model | Stable base, refreshed ISO images periodically | Avoid a rolling-release support burden |

Debian 13’s official release information describes its five-year support period through 30 June 2030. Recheck the current Debian stable release before each future Astro major release rather than assuming Trixie should be the base forever.

## 3. The desktop experience

### Desktop and navigation
- Bottom panel with Astro launcher, pinned apps, open windows, tray, network, sound, battery and clock.
- Familiar application menu with search and categories.
- Dolphin file manager with Downloads, Documents, Pictures, Music, Videos and removable drives.
- System Settings with network, display, sound, Bluetooth, keyboard, mouse, power, users, printers and accessibility.
- Konsole terminal available but not required for ordinary tasks.
- Dark/light themes, wallpaper picker, accent colours and readable defaults.
- Desktop shortcuts only for useful tasks; no clutter or misleading fake Windows branding.

### Astro Welcome
A first-run setup should:
- Explain live mode vs installation.
- Let users select language, keyboard and time zone.
- Offer Wi-Fi connection and updates.
- Explain graphics drivers and Secure Boot in plain language.
- Offer optional gaming launchers.
- Link to backup and recovery instructions.
- Never ask for a cloud account or phone number.

### Astro Control Center
Build this only after the standard KDE settings are working. Astro Control Center can later provide one simple home screen for:
- Updates and restart-needed status.
- Graphics driver status.
- Storage and backup status.
- Game launcher installation.
- Support information and bug-report preparation.
- Optional privacy settings.

Do not duplicate KDE System Settings just to make the OS look proprietary.

## 4. Applications users expect

### Core software
- Firefox ESR and Chromium.
- LibreOffice.
- VLC.
- Archive manager and PDF viewer.
- Screenshot tool, calculator, text editor and terminal.
- File manager, disk utility and partition editor.
- Discover software center.
- Printer and scanner setup.

### Optional creative and productivity apps
Offer through Discover/Flathub rather than preinstalling everything:
- GIMP, Krita and Inkscape for image/design work.
- Blender for 3D work.
- Audacity for audio editing.
- OBS Studio for screen recording and streaming.
- Kdenlive for video editing.
- Visual Studio Code or VSCodium as optional developer tools, with publisher and licensing clearly identified.

The default ISO should stay reasonably small. A curated software page is better than a huge collection of applications most people will never open.

## 5. Gaming strategy

### Steam and Proton
- Prefer the Debian `steam-installer` package from Debian `contrib` as the primary documented route. Steam needs 32-bit library support on amd64; Astro should implement and test a guided multiarch enable/install action instead of silently assuming it works.
- Offer the Flathub Steam build only as an alternative and label its current publisher-verification status accurately.
- Enable Proton through Steam settings and show users how to check per-game compatibility.
- Include GameMode and MangoHud as optional tools, not compulsory overlays.
- Do not promise that every anti-cheat game works. Proton support for Easy Anti-Cheat and BattlEye depends on the game developer enabling/configuring support.

### Other launchers
Offer optional installs for:
- Heroic Games Launcher: Epic/GOG/Amazon libraries.
- Lutris: game library and installation scripts.
- Prism Launcher: Minecraft Java Edition.
- Bottles: selected Windows applications and games.

### Minecraft
Prism Launcher is a sensible optional route for Minecraft Java. Users need a legitimate Minecraft account and game entitlement. Do not promise official Linux support for Minecraft Bedrock unless its support status changes.

### Roblox
Roblox does not provide an official Linux desktop client. Sober is a community project and its own site describes it as experimental, closed-source and unsupported by Roblox. Astro may document it as an optional experiment, but it must never market Roblox as guaranteed or officially supported. Keep it separate from core system software and do not install it by default.

### Windows `.exe` programs
Bottles/Wine can run some Windows software, but compatibility is application-specific. Some apps, drivers, anti-cheat systems and games will not work. Astro must say “some Windows apps”, not “all Windows apps”.

## 6. Drivers and hardware

### Graphics
- Intel and AMD: use Debian’s kernel, firmware and Mesa stack.
- NVIDIA: provide a guided path to Debian’s packaged proprietary driver for supported GPUs; do not bundle a one-size-fits-all driver into the live image.
- Explain that proprietary DKMS modules can require Machine Owner Key (MOK) enrollment with Secure Boot.
- Keep a fallback boot/session option for graphics troubleshooting.
- Collect GPU model and driver version in bug reports only with user consent.

### Firmware and devices
- Include Debian `non-free-firmware` firmware where allowed by Debian packaging.
- Test Wi-Fi, Ethernet, Bluetooth, audio, webcams, touchpads, keyboards, mice, USB and removable storage.
- Include printer/scanner support, but explain that some manufacturers require separate drivers.
- Add `fwupd` support only where the hardware vendor publishes firmware through supported channels; not every PC can update firmware from Linux.

### Power and laptops
- Sleep/resume, brightness, battery reporting and power profiles must be tested on laptops.
- Avoid enabling multiple conflicting power-management services.
- Test both AC and battery behaviour.

## 7. Security, privacy and maintenance

- Use signed Debian repositories and preserve the Debian Secure Boot chain.
- Keep AppArmor enabled and verify profiles at release time.
- Provide a firewall settings page; do not silently block useful local-network services.
- Offer automatic security updates as a clearly explained setting, with the user choosing whether installation is automatic.
- Keep the system free of ads, behavioural tracking and bundled telemetry.
- Do not require Astro accounts.
- Use Flatpak permissions to explain app access to files, camera, microphone and devices.
- Do not ship third-party repository keys or scripts without review.
- Keep a supported update path and publish known issues for every release.
- Backups are more important than a flashy “optimizer”. Provide a clear backup guide and optionally support Btrfs snapshots for users who choose Btrfs.

## 8. Installer and recovery

### Installer requirements
The installer is a release blocker, not a decorative desktop shortcut. It must:
- Start from the live desktop and identify the correct installer.
- Explain the difference between “try Astro” and “install Astro”.
- Support UEFI/GPT and tested legacy boot where feasible.
- Offer safe erase-disk and manual partitioning flows with explicit warnings.
- Support user account creation, language, keyboard, time zone and hostname.
- Offer disk encryption with clear recovery-key instructions.
- Install a bootloader that works with the chosen firmware setup.
- Handle installation failure without leaving the user with confusing partial instructions.

### Recovery requirements
- A bootable live environment for file backup and repair.
- Documented GRUB recovery and previous-kernel boot where available.
- A simple way to gather system diagnostics.
- Backup/restore instructions before major upgrades.
- Never claim the OS can recover every failed disk or broken system.

## 9. Installation and update model

**Live USB:** boot and try Astro without modifying the internal disk.  
**Install:** run Calamares from the live desktop.  
**Updates:** use Debian APT for system components and Discover/Flatpak for supported desktop apps.  
**New ISO releases:** publish refreshed images periodically with current Debian point updates and tested packages.  
**Major upgrades:** follow Debian-supported upgrade paths; do not invent an in-place major-version updater until it has been tested thoroughly.

The ISO itself is not the update mechanism. Once installed, the computer should receive normal signed Debian package updates and Flatpak updates.

## 10. Compatibility and minimum hardware targets

These are Astro project targets to validate, not universal Debian requirements:

| Target | Initial project target |
|---|---|
| CPU | 64-bit Intel/AMD, 2 cores minimum; 4 cores recommended |
| RAM | 4 GB minimum for basic desktop; 8 GB recommended; 16 GB for gaming |
| Storage | 40 GB minimum for basic install; 80 GB+ recommended; games need much more |
| Graphics | GPU with working Linux kernel/Mesa or supported NVIDIA driver |
| Firmware | UEFI preferred; Secure Boot tested |
| Internet | Needed for updates and most online game launchers |

Astro 1.x should target ordinary desktop PCs first. ARM devices, tablets, unusual hybrid graphics and specialist hardware should be separate compatibility projects.

## 11. What earns user trust and makes people stay

A polished OS is not only the desktop wallpaper. People keep an OS when it:
- Installs without surprises.
- Boots reliably and resumes from sleep.
- Finds Wi-Fi and sound without terminal commands.
- Makes updates understandable.
- Has a software center with known app sources.
- Does not break after routine updates.
- Explains limitations before the user loses time.
- Offers a useful support page and a way to report bugs.
- Publishes a tested hardware list, known issues and release notes.
- Provides clear privacy choices and does not nag for accounts.

Astro should publish:
- Official download page and installation guide.
- Checksums and signed release metadata.
- Supported hardware and tested PC list.
- Known issues and game-compatibility notes.
- Changelog and support policy.
- Bug-report template that asks for consent before including logs or device details.

## 12. Build and release engineering

1. Keep all ISO configuration in version control.
2. Build from Debian live-build in a pinned, documented build environment.
3. Run package-resolution checks before full ISO builds.
4. Build the ISO automatically in CI.
5. Check ISO file type, size, boot entries and SHA-256 checksum.
6. Boot-test UEFI and Secure Boot in a virtual machine where possible.
7. Test a real PC with Intel/AMD and NVIDIA graphics.
8. Test installation to a disposable disk or virtual disk.
9. Publish the ISO as a versioned GitHub Release or durable download, not only a short-lived workflow artifact.
10. Publish build logs, checksums, release notes and known issues together.

Do not call a build “working” until the image has booted, installed and passed the test matrix.

## 13. Milestone plan

### Milestone A — Reliable bootable base
- Debian 13 amd64 live ISO.
- KDE desktop, networking, audio, firmware and browsers.
- Correct live session user and usable desktop defaults.
- CI build and ISO validation.
- QEMU/VirtualBox boot test.

### Milestone B — Real installation
- Calamares integration and Astro branding/settings.
- UEFI partitioning, users, locale, time zone and bootloader.
- Install and first-boot tests.
- Disk encryption test.
- Recovery documentation.

### Milestone C — Everyday OS experience
- Astro Welcome.
- Discover + Flathub setup.
- Clear update workflow.
- Drivers and firmware guidance.
- Printer, Bluetooth, power and accessibility tests.

### Milestone D — Gaming edition
- Tested Steam install route and 32-bit library setup.
- Proton setup guide.
- Heroic, Lutris, Prism Launcher and Bottles optional installs.
- GameMode/MangoHud optional integration.
- Published tested-game list and anti-cheat caveats.

### Milestone E — Release quality
- Security review and Secure Boot checks.
- Backup/recovery instructions.
- At least two different physical PC test reports.
- Installation, upgrade and rollback/recovery testing.
- Versioned release, checksums, changelog and support process.

### Later, only after the above works
- Custom Astro Control Center.
- Branded theme and polished first-run wizard.
- Btrfs snapshot interface.
- More architectures or editions.
- Astro-maintained package repository (only when there is a real maintenance/security process).

## 14. Definition of “Astro OS is ready”

A release cannot be called ready until all of these are true:

- [ ] ISO builds successfully from a clean checkout.
- [ ] ISO checksum is generated and verified.
- [ ] UEFI boot works.
- [ ] Secure Boot behaviour is documented and tested.
- [ ] Live KDE desktop loads.
- [ ] Network, sound, USB and display work on target hardware.
- [ ] Installer launches, completes and reboots into the installed system.
- [ ] System updates work after installation.
- [ ] Discover can install and update a Flatpak app.
- [ ] Steam installation path is tested.
- [ ] Graphics driver instructions work on supported test hardware.
- [ ] Backup and recovery docs are accurate.
- [ ] No bundled AI, ads, telemetry or forced sign-in.
- [ ] Known limitations and supported hardware are published.

## 15. Current Astro OS 5.0 starter: known gaps

The existing 5.0 source ZIP is a useful prototype, but it is not release-ready:

- It does not install Calamares or a complete Astro Calamares settings package, so the desktop installer shortcut cannot be trusted to work.
- The current `auto/config` enables a Debian Installer integration path, but that is not a substitute for testing the desktop graphical installer.
- The welcome screen and Game Hub are minimal scripts, not a full settings/app-store experience.
- The Game Hub offers only a small menu and does not yet implement a robust native Debian Steam installation flow with 32-bit libraries.
- The current source has no complete hardware test matrix, real installation test, recovery workflow or release verification.
- The build has not yet been run end-to-end on GitHub or tested on physical hardware.

These should be fixed in order; adding more wallpaper, icons or launchers before the installer and update path work would be the wrong priority.

## 16. Research references

- Debian 13 release information: https://www.debian.org/releases/stable/
- Debian live install images and Calamares: https://www.debian.org/CD/live/
- Debian Live Manual: https://live-team.pages.debian.net/live-manual/html/live-manual.en.html
- Debian `live-build` package: https://packages.debian.org/trixie/live-build
- Debian Calamares package: https://packages.debian.org/trixie/calamares
- Debian Calamares settings example: https://packages.debian.org/trixie/calamares-settings-debian
- Debian Steam installer package: https://packages.debian.org/trixie/steam-installer
- Flathub setup on Debian: https://flathub.org/en/setup/Debian
- Flathub Steam listing and publisher-verification status: https://flathub.org/en/apps/com.valvesoftware.Steam
- Valve Proton documentation and anti-cheat notes: https://partner.steamgames.com/doc/steamhardware/proton
- Sober project's own compatibility disclaimer: https://sober.vinegarhq.org/
- Debian Secure Boot information: https://wiki.debian.org/SecureBoot/
- Debian unattended-upgrades package: https://packages.debian.org/trixie/unattended-upgrades
- Debian UFW GUI package: https://packages.debian.org/trixie/gufw

---
**Bottom line:** Build a dependable Debian desktop first, then add a great gaming experience. A trustworthy installer, updates, hardware support, security and recovery matter more than a long feature checklist.
