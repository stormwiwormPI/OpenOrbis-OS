# Changelog

All notable releases of **OpenOrbis-OS** are documented here.

## [v1.0.6] — Latest
- Updated console shell, Home Folders, Flow color picker, Share Menu, and System Apps.
- Updated backend daemon, emulator integration, audio setup, and ISO builder scripts.
- Bumped in-OS release version (`OPENORBIS_VERSION`) to `v1.0.6` for seamless **System Software Update** upgrades.
- Published `shadps4-compat` (`v.0.21.0`) binary, unified source patch, modified files, build script, and GNU GPL v2.0 license in [`shadps4-compat/`](./shadps4-compat/).

## [v1.0.5]
- Restored `inline_fetch_shader` and `fast_shader_math` defaults and fixed 1920x1080 PS4 display reporting (`shadPS4`).
- Added **Install PS4 System Modules** (user-supplied `.sprx`), **Disable Tessellation** Vulkan layer toggle, per-game **Graphics Accuracy**, and `D:\logs\` session reports.
- Added **Update OpenOrbis-OS** in-place SHA-256 updater, **Fan Control**, **Home Screen Folders**, **Flow Color Picker**, redesigned **What's New**, and GRUB video mode fixes.

## [v1.0.3]
- Added universal non-AVX2 `shadps4-compat` build and 3-stage self-healing launch fallback (`-4` `SIGILL` fix).
- Added automatic Hardware Driver Scanner (Live USB, Installed Disk, and `Ctrl+Alt+F2` `[y/n]` prompt) with Debian 13 Vulkan ICD detection and automatic reboot handling.
- Added full `.p3t` (`P3TF`), decrypted `.pkg`, and `.zip` custom & dynamic PS4 theme support.

## [v1.0.2]
- Added native PS4 Theme `.pkg` detection and installation into **Settings → Themes** (dynamic WebM backgrounds, custom icons, focus glow, and audio).

## [v1.0.1]
- Updated GPU/NVIDIA driver instructions and `Ctrl+Alt+F2` setup flow.
