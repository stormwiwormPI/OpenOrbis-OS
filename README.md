<div align="center">

# OpenOrbis-OS

**A standalone PlayStation 4 Console Operating System for PC**  
*Created by **stormiewormie** (`s.edits.storm` on TikTok)*

<p>
  <a href="https://github.com/stormwiwormPI/OpenOrbis-OS/releases/latest">
    <img src="https://img.shields.io/badge/Release-v1.0.6-0070D1?style=for-the-badge&logo=playstation&logoColor=white" alt="Release v1.0.6">
  </a>
  <img src="https://img.shields.io/badge/Status-Early%20Beta%20(WIP)-D97706?style=for-the-badge" alt="Early Beta WIP">
  <a href="https://github.com/stormwiwormPI/OpenOrbis-OS/releases/latest">
    <img src="https://img.shields.io/badge/64--bit-x86__64%20(shadPS4%20%2B%20GoldHEN)-00439C?style=for-the-badge" alt="64-bit x86_64">
  </a>
  <a href="https://github.com/stormwiwormPI/OpenOrbis-OS/releases/latest">
    <img src="https://img.shields.io/badge/32--bit-i386%20PAE-4B5563?style=for-the-badge" alt="32-bit i386">
  </a>
  <a href="./shadps4-compat/">
    <img src="https://img.shields.io/badge/shadPS4%20Compat-GPL--2.0--or--later-10B981?style=for-the-badge&logo=gnu&logoColor=white" alt="shadPS4 GPL-2.0">
  </a>
  <img src="https://img.shields.io/badge/Base-Debian%2013%20Trixie%20%2F%2012-A81D33?style=for-the-badge&logo=debian&logoColor=white" alt="Debian Base">
</p>

Boot directly from USB or install permanently to your SSD/HDD — zero desktop clutter, zero browser chrome, and built-in **`shadPS4`** + **`GoldHEN`** support on 64-bit PCs.

[Downloads](#available-iso-downloads) · [Screenshots](#screenshots) · [System Requirements](#system-requirements--minimum-specs) · [Unsupported Hardware](#unsupported-hardware--chips) · [ISO Setup](#how-to-set-up-flash--install-the-isos) · [Drivers](#gpu-wi-fi--nvidia-drivers-automatic-scanner) · [Games](#how-to-install--play-ps4-games-pkg) · [Themes](#custom--dynamic-ps4-themes-pkg--p3t--zip) · [Security](#security-privacy--closed-source-faq) · [Legal](#licensing-gpl-compliance--legal-notice)

</div>

> [!WARNING]
> **Early Beta Notice:** OpenOrbis-OS is **very early in beta and is not finished yet**. Expect bugs, missing or incomplete features, hardware quirks, and breaking changes between updates. Back up important data and test in **Live USB ("Test Now")** or **VirtualBox** before installing to a main drive.

---

## Available ISO Downloads

| Edition | File | Architecture | What's Included |
| :--- | :--- | :--- | :--- |
| **64-bit (Recommended)** | [`OpenOrbis-OS-x86_64.iso`](https://github.com/stormwiwormPI/OpenOrbis-OS/releases/latest) | `x86_64` (BIOS + 64-bit UEFI) | Full OpenOrbis-OS + pre-bundled **`shadPS4`**, universal **`shadps4-compat`**, `pkgextract`, & **`GoldHEN`** |
| **32-bit (Legacy PCs)** | [`OpenOrbis-OS-i386.iso`](https://github.com/stormwiwormPI/OpenOrbis-OS/releases/latest) | `i386 PAE` (BIOS + 32-bit UEFI) | Full OpenOrbis-OS console shell, Flow, apps, browser, themes & P2P social *(PS4 emulation requires 64-bit)* |

> [!TIP]
> Always download the newest ISOs and verify their **SHA-256** checksums on the **[Latest Release](https://github.com/stormwiwormPI/OpenOrbis-OS/releases/latest)** page.

---

## Highlights

- **Dedicated Native Console Shell** — Boots straight into a PS4-style interface with the flowing Wave, boot splash, Quick Menu, Share Menu, Home Folders, Flow color picker, and On-Screen Keyboard (OSK).
- **60–120 FPS Auto-Performance Tuning** — Automatically enables CPU `performance` mode + Turbo Boost, high-performance Intel/AMD GPU clocks, multi-threaded Mesa/Vulkan drivers, HDMI/TV auto-switching, and `zstd` `zram` + swap down to **4 GB RAM**.
- **Pre-Bundled `shadPS4` & `GoldHEN`** — Ready out of the box with `shadPS4`, universal non-AVX2 `shadps4-compat` (with 3-stage self-healing Vulkan fallback), `pkgextract`, FTP / BinLoader / Klog / Cheats / Patches / Plugins, and PlayStation Store homebrew/themes.
- **1–4 Player Local Multiplayer & Controller LEDs** — Plug-and-play USB & Bluetooth support for **DUALSHOCK 4** and **DualSense** controllers with Player 1–4 RGB Light Bar colors (**Blue**, **Red**, **Green**, **Pink**) and global in-game **PS** & **SHARE** buttons.
- **Full Console Apps & Hardware Settings** — Wi-Fi & LAN, Bluetooth pairing, Display Resolution, PipeWire Audio, Fan Control, Internal & USB Extended SSD Storage, Capture Gallery, Internet Browser (with adblock), Music Player, Trophies, Social, Themes, and in-OS **System Software Update**.

---

## System Architecture

```mermaid
flowchart LR
    Boot["GRUB2 / Plymouth\n(BIOS & UEFI)"] --> Session["OpenOrbis-OS Session\n(Xorg + Openbox + PipeWire + BlueZ)"]
    Session --> Shell["Proprietary Console UI\n(Home, Themes, Settings, Store, Library)"]
    Shell <-->|WebSocket / Local IPC| Daemon["System Host Daemon\n(Hardware, Drivers, Storage, Networking)"]
    Daemon -->|Process Exec| Emu["shadPS4 / shadps4-compat\n(GPL-2.0-or-later, Standalone Process)"]
    Emu --> Vulkan["Mesa ANV / RADV / NVIDIA / Lavapipe\n(Vulkan 1.3 + No-Tessellation Layer)"]
```

---

## Screenshots

| Installer & Live Boot Setup | Console Welcome Screen |
| :---: | :---: |
| ![OpenOrbis-OS Installation & Setup](./screenshots/01-installer.png) | ![OpenOrbis-OS Welcome Screen](./screenshots/02-welcome.png) |
| **Home Screen & Function Bar** | **System Settings** |
| ![OpenOrbis-OS Home Screen](./screenshots/03-home.png) | ![OpenOrbis-OS System Settings](./screenshots/04-settings.png) |

---

## System Requirements & Minimum Specs

### 64-bit Edition (`OpenOrbis-OS-x86_64.iso` — Recommended)
| Component | Minimum | Recommended |
| :--- | :--- | :--- |
| **CPU** | 64-bit `x86_64` (2+ cores; pre-AVX2 supported via `shadps4-compat`) | Modern Intel Core (4th Gen+) / AMD Ryzen 4–6+ cores (with AVX2) |
| **RAM** | **4 GB** (auto-tuned with `zstd` `zram` + swapfile) | **8–16 GB+** *(required for heavier PS4 titles)* |
| **GPU** | Display GPU for UI; **Vulkan 1.3** GPU for `shadPS4` PS4 games | AMD Radeon RX / Vega / RDNA, Intel Iris Xe / Arc, or NVIDIA GTX 900+ / RTX |
| **Storage** | 4 GB+ USB drive (8 GB+ recommended) / 32 GB+ SSD/HDD | 128 GB+ internal SSD / NVMe |
| **Boot Mode** | Legacy BIOS or 64-bit UEFI (**Secure Boot Off**) | 64-bit UEFI (**Secure Boot Off**) |

### 32-bit Legacy Edition (`OpenOrbis-OS-i386.iso`)
- **CPU / RAM:** Any 32-bit `x86` **PAE**-capable CPU with **2–4 GB RAM** (Legacy BIOS or 32-bit UEFI).
- **Features:** Runs the full console shell, Flow, themes, Internet Browser, Music Player, Capture Gallery, and P2P Social. *(`shadPS4` PS4 game emulation requires a 64-bit CPU and `OpenOrbis-OS-x86_64.iso`.)*

---

## Unsupported Hardware & Chips

<details>
<summary><b>Click to view hardware, GPUs, and chips not supported yet</b></summary>

<br>

- **Non-x86 Architectures:** **ARM / ARM64** devices (Apple Silicon M1/M2/M3/M4 Macs, Raspberry Pi, Qualcomm Snapdragon laptops) are **not supported**.
- **Pre-PAE 32-bit CPUs:** Older CPUs without PAE (Physical Address Extension) are not supported by the `i386` PAE kernel.
- **GPUs Without Vulkan 1.3 (`shadPS4` cannot run hardware-accelerated PS4 games):**
  - **NVIDIA:** Fermi/Tesla (GTX 400/500 & older) and **Kepler** (GTX 600 / 700 series such as GTX 660, 680, 760, 770, 780). Display output and OpenOrbis-OS menus work, but Vulkan 1.3 and Debian 13 proprietary NVIDIA drivers do not support them *(Maxwell GTX 750/900+ and newer are supported)*.
  - **Intel:** Intel GMA and older Intel HD **1st–4th Gen** (HD 2000 / 2500 / 3000 / 4000 / 4400 / 4600). Menus work smoothly, but hardware Vulkan 1.3 games are unsupported.
  - **AMD / ATI:** Older pre-GCN Radeon **HD 5000 / 6000** (Terascale) and legacy ATI chips work for menus, but lack Vulkan 1.3 support.
- **Certain Wi-Fi, Audio & Laptop Chips:**
  - Bleeding-edge **Wi-Fi 7** chips lacking Debian 6.12 kernel/firmware support (e.g., some MediaTek MT7925/MT7927 or Realtek RTL8922AE revisions) and proprietary **Apple T2** MacBook audio/Wi-Fi/touchbar controllers may not work out of the box *(a USB Ethernet adapter or Intel AX200/AX210 card works reliably)*.
- **UEFI Secure Boot Enabled:** Proprietary NVIDIA kernel drivers cannot load while **Secure Boot** is turned On.

</details>

---

## How to Set Up, Flash & Install the ISOs

### Step 1 — Pick & Download Your ISO
- Choose **`OpenOrbis-OS-x86_64.iso`** for all 64-bit desktops/laptops, or **`OpenOrbis-OS-i386.iso`** for older 32-bit PCs, from **[Releases](https://github.com/stormwiwormPI/OpenOrbis-OS/releases/latest)**.

### Step 2 — Flash the ISO to a USB Drive (4 GB+ / Recommended 8 GB+)
> [!CAUTION]
> Flashing will **erase all existing files** on the selected USB flash drive.

<details open>
<summary><b>Choose your flashing tool (Windows Rufus, balenaEtcher, or Linux <code>dd</code>)</b></summary>

- **Windows — [Rufus](https://rufus.ie/) (Recommended):**
  1. Plug in your USB drive and open Rufus.
  2. Click **SELECT** and pick `OpenOrbis-OS-x86_64.iso` (or `i386`).
  3. Click **START**. If prompted between *ISO Image mode* and *DD Image mode*, pick **Write in DD Image mode**.
- **Windows / macOS / Linux — [balenaEtcher](https://etcher.balena.io/):**
  1. Click **Flash from file** → select the `.iso`.
  2. Click **Select target** → pick your USB drive → **Flash!**.
- **Linux Terminal (`dd`):**
  ```bash
  sudo dd if=OpenOrbis-OS-x86_64.iso of=/dev/sdX bs=4M status=progress oflag=sync
  ```
  *(Replace `/dev/sdX` with your whole USB device such as `/dev/sdb`, never `/dev/sdb1`.)*

</details>

### Step 3 — BIOS / UEFI Prep & Boot from USB
1. Enter BIOS/UEFI (`Del`, `F2`, `F10`, or `Esc` on startup) and turn **Secure Boot OFF**.
2. **Dual-booting with Windows?** Disable **Windows Fast Startup** first (*Control Panel → Power Options → Choose what the power buttons do → uncheck Turn on fast startup*) so Windows doesn't leave shared partitions locked.
3. Plug in your USB drive, press your PC's **Boot Menu** key (`F12`, `F11`, `F8`, `Esc`, or `Del`), and select the USB drive.

### Step 4 — Install to Main Drive or Test Live
- **Install OpenOrbis-OS to Main Drive (SSD / HDD)** *(Recommended)*
  1. Select **Install OpenOrbis-OS to Main Drive (SSD / HDD)** using Arrow Keys / D-Pad + `Enter` / `×`.
  2. Pick your internal SSD/HDD *(warning: erases all data on that target drive)*.
  3. Confirm **Install OpenOrbis-OS Now** (1–4 minutes), unplug the USB when prompted, and select **Restart Console Now**.
- **Test Now (Live USB)** — Boots straight from USB into RAM without modifying your internal drive *(changes in Live RAM mode reset on reboot)*.

### Step 5 — First-Time Console Setup
Select your **Language**, connect **Wi-Fi / LAN** (if any drivers are missing, OpenOrbis-OS offers to install them automatically), set your **Time Zone**, create your **Profile**, and select **Start Now**.

---

## GPU, Wi-Fi & NVIDIA Drivers (Automatic Scanner)

- **Intel (UHD / Iris Xe / Arc)** and **AMD (Radeon RX / Vega / RDNA / ATI)** drivers + **Vulkan 1.3** (`ANV` / `RADV`) are **preinstalled** out of the box.
- **Automatic In-OS Driver Popup:** Once connected to Wi-Fi or Ethernet, OpenOrbis-OS scans your GPU, Vulkan ICDs, Wi-Fi, Bluetooth, and SOF Audio firmware and offers **Install Remaining Drivers** right in the PS4 UI (also under **Settings → System → Hardware Drivers**), automatically restarting installed disks once finished.
- **`Ctrl + Alt + F2` Driver Console (`[y/n]` Prompt):** Switch to `tty2` (`Ctrl + Alt + F2`, login `openps4` / `openps4`) to trigger the automatic scanner and **`Install the required missing drivers now? [y/n]`** prompt (including `nvidia-driver` for GTX 750/900/10/16 & RTX 20/30/40).

> [!IMPORTANT]
> For **NVIDIA GTX / RTX** proprietary drivers to load, **Secure Boot** must be **Off** in BIOS/UEFI.

---

## How to Install & Play PS4 Games (`.pkg`)

1. Copy decrypted PS4 `.pkg` files (or extracted game folders with `eboot.bin`) onto a **FAT32 / exFAT / NTFS** USB drive.
2. Plug the USB drive in — it auto-mounts automatically.
3. Open **Library → Install PKG** (or press `F3`), select your `.pkg`, and press `×` / `Enter`.
4. Return Home and launch your game tile.

> [!NOTE]
> Only decrypted PS4 homebrew / FPKG packages or extracted folders (`eboot.bin`) can run in `shadPS4` (with `shadps4-compat` + 3-stage fallback handling pre-AVX2 CPUs cleanly). If a game requires a missing PS4 `.sprx` module (e.g., `libSceUlt.sprx`), import your own PS4 dump via **Settings → shadPS4 → Install PS4 System Modules**.

---

## Custom & Dynamic PS4 Themes (`.pkg` / `.p3t` / `.zip`)

1. Copy decrypted PS4 Theme `.pkg` / `.zip` packages or Sony `.p3t` themes (such as themes from [PlayStation Universe PS4 Themes](https://www.psu.com/themes/)) onto your USB drive.
2. Open **Library → Install PKG** (`F3`) and select the theme file.
3. Themes install directly into **Settings → Themes** *(never into your game row)* with Home & Function wallpapers, dynamic WebM backgrounds, custom icons, focus glow/colors, and custom UI sound effects / BGM.

---

## Reference & Guides

<details>
<summary><b>Controls (DUALSHOCK 4 / DualSense & Keyboard)</b></summary>

<br>

| Action | DUALSHOCK 4 / DualSense | Keyboard |
| :--- | :--- | :--- |
| Navigate Menus | D-Pad / Left Stick | Arrow Keys / `W` `A` `S` `D` |
| Confirm (`×`) | Cross | `Enter` / `Space` |
| Back (`○`) | Circle | `Esc` / `Backspace` |
| Options Menu | `OPTIONS` | `Tab` / `O` |
| Game Details / Library (`□`) | Square | `R` / `Delete` |
| Switch Top / Game Row (`△`) | Triangle | `T` / `↑` `↓` |
| Jump First / Last (`L1` / `R1`) | `L1` / `R1` | `PageUp` / `PageDown` / `Q` / `E` |
| Triggers (`L2` / `R2`) | `L2` / `R2` | `Z` / `C` |
| Suspend Game / Return Home | Short-press `PS` | `Home` / Short-press `Win` |
| Quick Menu Overlay | Hold `PS` | Hold `Win` / `F1` |
| Share Menu / Screenshot / Clip | `SHARE` (Tap / Hold / Double-tap) | `F9` / `PrintScreen` / `Shift+F9` |
| Install PKG Shortcut | Library → Install PKG | `F3` |
| GoldHEN Menu | Top Row → GoldHEN | `F4` |
| Controls Help | — | `?` / `F12` |
| Add / Switch Player 1–4 | Press `PS` on Controller 2–4 | `Alt+1` .. `Alt+4` |
| Mute / Unmute Audio | Quick Menu → Sound | `M` |

</details>

<details>
<summary><b>Testing in Oracle VirtualBox (Optional)</b></summary>

<br>

1. Create a VM: **Type: Linux**, **Version: Debian (64-bit)**.
2. **Memory:** `4096 MB` (4 GB minimum) · **CPU:** `4–6` cores, **KVM** paravirtualization.
3. **Display:** **`VMSVGA`**, **`128–256 MB`** VRAM, check **Enable 3D Acceleration**.
4. **Storage:** **`32 GB+`** virtual SSD (SATA/AHCI) + attach **`OpenOrbis-OS-x86_64.iso`**.
5. **Audio:** **Windows WASAPI** + **`ICH AC97`** *(recommended in VirtualBox 7; locked to 48000 Hz)*.
6. **Optional USB & Shared Folders:** Pass through controllers under **Devices → USB**, or add Shared Folders named `WindowsDrive`, `Downloads`, or `PS4Games` (auto-mounted under `/media/openps4/`).
7. After installing to the virtual SSD, power off, eject the ISO, and boot from the virtual hard disk.

> *VirtualBox is ideal for testing menus, audio, settings, and installation; full 60–120 FPS Vulkan gameplay requires booting directly on real PC hardware.*

</details>

<details>
<summary><b>Troubleshooting</b></summary>

<br>

- **PC won't boot the USB:** Turn **Secure Boot Off** in BIOS/UEFI or re-flash with Rufus in **DD Image mode**.
- **Pairing DUALSHOCK 4 / DualSense wirelessly:** Hold **SHARE + PS** (or **Create + PS**) until the light bar blinks rapidly, then open **Settings → Devices → Bluetooth Devices → Scan**.
- **Switching Audio Output (HDMI / Speakers / Bluetooth):** Open **Settings → Sound and Screen → Audio Output Settings**.
- **Older / Legacy GPU issues:** OpenOrbis-OS automatically falls back to its fast 2D PS4 Blue Wave so menus stay smooth.

</details>

---

## Security, Privacy & Closed-Source FAQ

<details open>
<summary><b>Why is the shell closed-source, and how do I know the ISOs are safe?</b></summary>

<br>

- **Nothing Malicious or Hidden:** OpenOrbis-OS contains **no malware, spyware, telemetry, crypto-miners, keyloggers, or hidden remote access**. The base OS is built cleanly from official **Debian GNU/Linux** (`trixie` / `bookworm`) packages, and modified GPL components (`shadps4-compat`) have their full source diff and build scripts published right here in [`shadps4-compat/`](./shadps4-compat/).
- **Zero Background Tracking:** Works offline out of the box and collects **no analytics, usage stats, or personal data**. Network traffic only happens when you connect Wi-Fi, use the Browser, install Linux drivers via Debian `apt`, use P2P social, or check GitHub Releases in **System Software Update**.
- **Why Only the Shell UI Is Closed-Source:** Only the custom console shell interface and launcher scripts are closed-source, solely to protect `stormiewormie`'s original UI work and prevent low-effort rebrands/clones.
- **Verify & Test Risk-Free:** Verify every download using its **SHA-256 checksum** on **[Releases](https://github.com/stormwiwormPI/OpenOrbis-OS/releases/latest)**, and test safely inside **VirtualBox** or **Live USB ("Test Now")** without touching your internal drive.

</details>

---

## Licensing, GPL Compliance & Legal Notice

- **Created by:** **stormiewormie** (`s.edits.storm` on TikTok)
- **Modified `shadPS4` Emulator (`GPL-2.0-or-later`):**
  - OpenOrbis-OS bundles upstream [shadPS4](https://github.com/shadps4-emu/shadPS4) (`v.0.21.0`) and OpenOrbis-OS's modified universal x86-64 build (`shadps4-compat`, compiled without AVX/AVX2/FMA/BMI/AVX-512 to prevent `SIGILL` `-4` startup crashes on older CPUs).
  - In full compliance with **GNU GPL v2.0 or later**, the compiled `shadps4-compat` binary, exact unified diff (`shadps4-compat.patch`), modified source files, reproducible build script, and full GPL-2.0 license text (`COPYING`) are published in **[`shadps4-compat/`](./shadps4-compat/)**.
- **Process Separation / Mere Aggregation (`GPL-2.0`):**
  - OpenOrbis-OS launches `shadps4` and `shadps4-compat` strictly as standalone user-space executables via OS process execution with **no static or dynamic linking** into OpenOrbis-OS's proprietary shell UI or host daemon. Under GPL-2.0 mere aggregation, the custom shell UI, branding assets, and host software remain closed-source under **[LICENSE](./LICENSE)**, while `shadps4` and `shadps4-compat` remain open-source under GPL-2.0-or-later. Nothing in `LICENSE` restricts rights granted under the GPL or other FOSS licenses.

<details>
<summary><b>Full Debian FOSS packages, Sony UI assets & trademark disclaimer</b></summary>

<br>

- **Other Open-Source Components:** OpenOrbis-OS aggregates standard Debian GNU/Linux packages (`GPL-2.0`, `GPL-3.0`, `LGPL`, `MIT`, `BSD`, `Apache-2.0`), including the Linux kernel, GRUB2, Mesa, PipeWire, WirePlumber, FFmpeg, Chromium, Openbox, and BlueZ. Full package license notices reside in `/usr/share/doc/` inside the OS, and source packages are available via [Debian Packages](https://www.debian.org/distrib/packages) or by opening an issue in this repository.
- **PlayStation Firmware, Games & UI Assets Notice:**
  - OpenOrbis-OS does **not** include any Sony PlayStation system firmware, BIOS, cryptographic keys, `.sprx` system modules, retail games, or paid commercial themes. Users are solely responsible for supplying legally obtained homebrew, self-dumped `.sprx` modules from their own console, or legal backups of games they own.
  - The user interface includes PlayStation-style icons, logos, artwork, and UI sound effects for visual/audio familiarity. All PlayStation-related trademarks, logos, UI artwork, and sound effects remain the property of **Sony Interactive Entertainment Inc.**, are not claimed as OpenOrbis-OS's own work or licensed under open-source terms, and any specific asset will be promptly removed or replaced upon valid rightsholder request.
  - *"PlayStation", "PS4", "DUALSHOCK", "DualSense", and "Orbis" are trademarks or registered trademarks of Sony Interactive Entertainment Inc. OpenOrbis-OS is an independent community project and is not affiliated with, endorsed by, or sponsored by Sony Interactive Entertainment Inc., Debian, or the shadPS4 project.*

</details>
