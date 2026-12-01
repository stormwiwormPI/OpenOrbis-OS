# PS4os

**Made by stormiewormie (`s.edits.storm` on TikTok)**

A standalone **PlayStation 4 console operating system** for x86_64 PCs — built on Debian 12 (Bookworm), **shadPS4**, **GoldHEN**, PipeWire audio, and a dedicated native **GTK3 + WebKit2GTK** console shell (zero browser chrome, zero Linux desktop flash, zero login screen).

---

## Features

- **Native Console Shell (`ps4os-shell`)** — Dedicated borderless fullscreen GTK3 + WebKit2GTK console host with transparent RGBA overlays (Quick Menu & Share Menu float directly over live `shadPS4` gameplay on hardware GPUs) and zero Chromium overhead.
- **60–120 FPS GPU & CPU Auto-Tuning** — Unlocks CPU `performance` governor + Turbo Boost, AMD/Intel high-performance GPU clocks, multi-threaded Mesa/Vulkan (`MESA_GLTHREAD`, `RADV_PERFTEST=gpl,nggc`), automatic high-refresh display selection (up to 120–144 Hz), and `shadPS4` 120 Hz `Mailbox` + FSR presets down to **4 GB RAM** PCs (`zstd` `zram0` + console swap).
- **Instant Live USB / ISO Setup & Disk Installer** — Booting from the ISO jumps straight into the PS4-styled **PS4os Installation & Setup** screen over the flowing PS4 Blue Wave:
  - **Install PS4os to Main Drive (SSD / HDD)**: Partitions GPT (BIOS + UEFI), extracts PS4os, sets up console virtual memory swap, installs GRUB + pure-black PlayStation boot splash, and boots directly into PS4os every time you power on.
  - **Test Now (Use PS4os Without Installing)**: Try PS4os live from USB/ISO without modifying your internal drive.
- **PlayStation 4 Emulation & PKG Support** — Pre-bundles **shadPS4** (Linux x86_64) and `pkgextract`, auto-detects internal & USB/extended drives for `.pkg` installation (`Library → Install PKG`), supports up to **4 local multiplayer / split-screen controllers** (`users.json` sync + real DUALSHOCK 4 / DualSense RGB Light Bar colors: Blue, Red, Green, Pink), and global in-game **PS** and **SHARE** buttons.
- **Authentic PS4 UI & System Apps** — Flowing PS4 Blue Wave (WebGL2 + fast Canvas 2D fallback), **GoldHEN** (FTP, BinLoader, Klog, Cheats, Patches, Plugins, Temp Overlay), **PlayStation Store** (homebrew & themes), **Capture Gallery**, **Internet Browser** (with adblock), **Music Player**, **What's New**, **Trophies / Friends / Messages / Communities / Events / Party / Profile**, **Remote Play**, **On-Screen Controller Keyboard (OSK)**, **Quick Menu**, and full real-hardware **Settings** (Wi-Fi/LAN, Bluetooth, Display, Audio, Storage, Extended USB SSDs, Themes, Language, Time, Power).
- **PipeWire Audio** — 48 kHz PipeWire + WirePlumber + PipeWire-Pulse + Web Audio BGM & UI sound effects + GStreamer & OpenAL support for games and media.
- **Windows Live Preview Mode** — Test PS4os and launch `shadPS4` games directly on Windows 10/11 without rebooting via [`Start-PS4os-Preview.bat`](Start-PS4os-Preview.bat).

---

## Controls

| Action | DUALSHOCK 4 / DualSense | Keyboard |
| :--- | :--- | :--- |
| Navigate | D-Pad / Left Stick | Arrow Keys / `W` `A` `S` `D` |
| Confirm (`×`) | Cross | `Enter` / `Space` |
| Back (`○`) | Circle | `Esc` / `Backspace` |
| Options | `OPTIONS` | `Tab` / `O` |
| Detail / Library (`□`) | Square | `Square` |
| Switch Row (`△`) | Triangle | `T` / `↑` `↓` |
| Jump First / Last (`L1`/`R1`) | `L1` / `R1` | `Q` / `E` / `Home` / `End` |
| Home / Suspend Game | Short-press `PS` | `Alt+Home` |
| Quick Menu Overlay | Hold `PS` | Hold `Win` / `F1` |
| Share Menu / Screenshot / Clip | `SHARE` (Tap / Hold / Double-tap) | `F9` / `PrintScreen` / `Shift+F9` |
| Install PKG Shortcut | Library → Install PKG | `F3` |
| GoldHEN Shortcut | Top Function Row | `F4` |
| Sign In Player 1–4 | Press `PS` on Controller 2–4 | `Alt+1` .. `Alt+4` |
| Mute / Unmute | Quick Menu → Sound | `M` |

---

## Building `PS4os-x86_64.iso`

### On Windows (via WSL2 Debian)

1. Install WSL2 Debian once in an **Administrator PowerShell** and restart if prompted:
   ```powershell
   wsl --install -d Debian
   ```
2. Run the Windows ISO build helper:
   ```powershell
   .\build-iso-windows.ps1
   ```
   This builds the hybrid BIOS + UEFI bootable image at `dist/PS4os-x86_64.iso` (~920 MB).

### On Linux

```bash
sudo bash iso-builder/build-iso.sh
```

---

## Flashing to USB & Installing on a PC

1. Flash `dist/PS4os-x86_64.iso` to a USB drive using **[Rufus](https://rufus.ie/)** (DD Image mode recommended) or **[balenaEtcher](https://etcher.balena.io/)**.
2. Boot your PC from the USB drive (BIOS or UEFI — Secure Boot off).
3. On the **PS4os Installation & Setup** screen:
   - Choose **Install PS4os to Main Drive (SSD / HDD)** to wipe a target drive and install PS4os permanently, then remove the USB drive and restart.
   - Or choose **Test Now (Use PS4os Without Installing)** to try PS4os live from USB.

---

## Testing in VirtualBox

Recommended VM settings:
- **Type / Version**: Linux → Debian (64-bit)
- **RAM**: `4096 MB` (4 GB minimum)
- **CPU**: `4–6` cores, `100%` execution cap, KVM paravirtualization
- **Display**: `VMSVGA`, `128–256 MB` VRAM, **Enable 3D Acceleration**
- **Storage**: `32 GB+` virtual SSD (SATA/AHCI) + attach `dist/PS4os-x86_64.iso` to optical drive
- **Audio**: Windows Host WASAPI + Intel HDA (Output enabled)
- **Optional Shared Folders** (auto-mounted under `/media/openps4/`): `WindowsDrive`, `Downloads`, `PS4Games`

---

## Running Windows Preview Mode (No VM or Reboot Required)

Double-click [`Start-PS4os-Preview.bat`](Start-PS4os-Preview.bat) (or run `.\run-ps4os-preview.ps1`) on Windows 10/11 to launch PS4os locally with live `shadPS4` game launching, global `PS`/`SHARE` button support, and 1–4 player `users.json` multiplayer sync.

---

## Project Structure

```text
openPS4-os/
├── host/                        # ps4osd Python system daemon (HTTP + WebSocket + evdev + shadPS4 + GoldHEN)
│   ├── openps4d.py              # Local daemon, WebSocket bridge, boot-mode API, global gamepad watcher
│   ├── linux_system.py          # Hardware settings (Wi-Fi, Bluetooth, PipeWire, Display, Storage, Disk Installer)
│   ├── pkg_manager.py           # PS4 .pkg metadata parser, pkgextract, shadPS4 launcher & hardware auto-tuner
│   ├── goldhen_manager.py       # GoldHEN FTP, BinLoader, Klog, Cheats, Patches, Plugins
│   └── social_and_store.py      # PlayStation Store, Trophies, Captures, Music, Friends/LAN discovery
├── iso-builder/                 # Bootable hybrid BIOS + UEFI ISO builder
│   ├── build-iso.sh             # Full Debian 12 + Mesa Vulkan + PipeWire + shadPS4 + Plymouth ISO generator
│   ├── ps4os-shell.py           # Native GTK3 + WebKit2GTK console shell host
│   ├── openps4-session.sh       # Xorg + Openbox borderless fullscreen + PipeWire + GPU/refresh setup
│   ├── openps4-install-disk.sh  # GPT BIOS+UEFI permanent SSD/HDD installer
│   └── ps4os-adblock/           # Built-in browser adblock rules
├── shell/                       # PS4os UI (Wave renderer, Home, Quick Menu, Share Menu, Settings, Setup, Installer)
├── build-iso-windows.ps1        # One-click WSL2 Debian ISO builder for Windows
├── run-ps4os-preview.ps1        # Windows live preview host + shadPS4 bridge
└── Start-PS4os-Preview.bat      # Double-click launcher for Windows preview
```

---

## Credits & Legal Notice

- **Creator**: Made by **stormiewormie** (`s.edits.storm` on TikTok).
- **Emulator**: Integrates the open-source [shadPS4](https://github.com/shadps4-emu/shadPS4) project for Linux/Windows x86_64.
- PS4os does **not** include copyrighted Sony firmware, BIOS, encryption keys, or commercial PS4 games. Users must supply their own legally obtained homebrew or game dumps.
