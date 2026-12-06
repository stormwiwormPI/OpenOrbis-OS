# OpenOrbis-OS

**Made by stormiewormie (`s.edits.storm` on TikTok)**

A standalone **PlayStation 4 console operating system** available in **64-bit** (`OpenOrbis-OS-x86_64.iso`) and **32-bit** (`OpenOrbis-OS-i386.iso`) editions — boot straight from USB or install permanently to your SSD/HDD with zero desktop clutter, zero browser chrome, and built-in **shadPS4** + **GoldHEN** support (64-bit).

---

## Available ISO Downloads

| Edition | File | Architecture | Notes |
| :--- | :--- | :--- | :--- |
| **64-bit (Recommended)** | `OpenOrbis-OS-x86_64.iso` | x86_64 (BIOS + 64-bit UEFI) | Full OpenOrbis-OS + pre-bundled **shadPS4** PS4 game emulator & **GoldHEN** |
| **32-bit (Legacy PCs)** | `OpenOrbis-OS-i386.iso` | i386 PAE (BIOS + 32-bit UEFI) | Full OpenOrbis-OS console shell, Flow, apps, browser, themes & P2P social for 32-bit PCs *(PS4 emulation requires 64-bit)* |

---

## Highlights

- **Dedicated Native Console Shell** — Boots straight into an authentic PS4 interface with the flowing PS4 Blue Wave, PlayStation boot splash, Quick Menu, Share Menu, and On-Screen Keyboard (OSK).
- **60–120 FPS Auto-Performance Tuning** — Automatically enables CPU `performance` mode + Turbo Boost, high-performance Intel/AMD GPU clocks, multi-threaded Mesa/Vulkan drivers, universal HDMI/TV auto-switching, and `shadPS4` max-FPS Vulkan tuning (`Immediate` present mode, persistent shader cache, 60 Hz vblank) down to **4 GB RAM** PCs (`zstd` compressed `zram` + console virtual memory swap).
- **Pre-Bundled `shadPS4` & `GoldHEN`** — Ready out of the box with `shadPS4`, `pkgextract`, GoldHEN FTP / BinLoader / Klog / Cheats / Patches / Plugins / Temp Overlay, and PlayStation Store homebrew/themes.
- **1–4 Player Local Multiplayer & Real Controller LEDs** — Plug-and-play USB & Bluetooth support for **DUALSHOCK 4** and **DualSense** controllers with real Player 1–4 RGB Light Bar colors (**Blue**, **Red**, **Green**, **Pink**) and global in-game **PS** & **SHARE** buttons.
- **Full PS4 System Apps & Real Hardware Settings** — Wi-Fi & LAN, Bluetooth pairing, Display Resolution, PipeWire Audio, Internal & USB Extended SSD Storage, Capture Gallery (screenshots & clips), Internet Browser (with built-in adblock), Music Player, Trophies, Friends/Messages/Party/Profile, Themes, and Remote Play.

---

## System Requirements & Minimum Specs

### 64-bit Edition (`OpenOrbis-OS-x86_64.iso` — Recommended)
| Component | Minimum | Recommended |
| :--- | :--- | :--- |
| **CPU** | 64-bit `x86_64` (2+ cores; pre-AVX2 CPUs supported via `shadps4-compat`) | Modern Intel Core (4th Gen+) / AMD Ryzen 4–6+ cores (with AVX2) |
| **RAM** | **4 GB** (auto-tuned with `zstd` `zram` + swapfile) | **8–16 GB+** (required for heavier PS4 titles) |
| **GPU** | Display GPU for UI; **Vulkan 1.3** GPU for `shadPS4` PS4 games | AMD Radeon RX/Vega/RDNA, Intel Iris Xe/Arc, or NVIDIA GTX 900+/RTX |
| **Storage** | 4 GB+ USB drive (8 GB+ recommended) / 32 GB+ SSD/HDD for install | 128 GB+ internal SSD / NVMe |
| **Boot Mode** | Legacy BIOS or 64-bit UEFI (**Secure Boot Off**) | 64-bit UEFI (**Secure Boot Off**) |

### 32-bit Legacy Edition (`OpenOrbis-OS-i386.iso`)
- **CPU / RAM:** Any 32-bit `x86` **PAE**-capable CPU with **2–4 GB RAM** (Legacy BIOS or 32-bit UEFI).
- **Features:** Runs the full OpenOrbis-OS console shell, Flow, themes, Internet Browser, Music Player, Capture Gallery, and P2P Social. *(`shadPS4` PS4 game emulation requires a 64-bit CPU and `OpenOrbis-OS-x86_64.iso`.)*

---

## Unsupported Hardware & Chips (Not Supported Yet)

- **Non-x86 Architectures:** **ARM / ARM64** devices (Apple Silicon M1/M2/M3/M4 Macs, Raspberry Pi, Qualcomm Snapdragon laptops) are **not supported**.
- **Pre-PAE 32-bit CPUs:** Very old CPUs without PAE (Physical Address Extension) are not supported by the `i386` PAE kernel.
- **GPUs Without Vulkan 1.3 (`shadPS4` will not run hardware-accelerated PS4 games):**
  - **NVIDIA:** Fermi/Tesla (GTX 400/500 & older) and **Kepler** (GTX 600 / 700 series such as GTX 660, 680, 760, 770, 780). Display output and OpenOrbis-OS menus work, but Vulkan 1.3 and Debian 13 proprietary NVIDIA drivers do not support them *(Maxwell GTX 750/900+ and newer are supported)*.
  - **Intel:** Intel GMA and older Intel HD **1st–4th Gen** (HD 2000 / 2500 / 3000 / 4000 / 4400 / 4600). Menus work smoothly, but hardware Vulkan 1.3 games are unsupported.
  - **AMD / ATI:** Older pre-GCN Radeon **HD 5000 / 6000** (Terascale) and legacy ATI chips work for menus, but lack Vulkan 1.3 support.
- **Certain Wi-Fi, Audio & Laptop Chips:**
  - Bleeding-edge **Wi-Fi 7** chips lacking Debian 6.12 kernel/firmware support (e.g., some MediaTek MT7925/MT7927 or Realtek RTL8922AE revisions) and proprietary **Apple T2** MacBook audio/Wi-Fi/touchbar controllers may not work out of the box (a USB Ethernet adapter or Intel AX200/AX210 card works as a reliable fallback).
  - Turning **Secure Boot** On in BIOS/UEFI blocks proprietary NVIDIA kernel drivers from loading.

---

## GPU, Wi-Fi & NVIDIA GTX / RTX Drivers (Automatic Scanner)

- **Intel (HD / UHD / Iris Xe / Arc)** and **AMD (Radeon RX / Vega / RDNA / ATI)** drivers + full **Vulkan 1.3** (`ANV` / `RADV`) are **preinstalled** and work at full speed out of the box (including HDMI / DisplayPort TVs & monitors).
- **Automatic In-OS Driver Scanner (Live USB & Installed Disk):** Whenever your PC is connected to Wi-Fi or Ethernet, OpenOrbis-OS automatically scans your GPU, Vulkan ICD, Wi-Fi, Bluetooth, and Audio firmware. If any drivers are missing (such as proprietary NVIDIA GTX/RTX drivers or laptop Wi-Fi/SOF firmware), a popup asks if you want to **Install Remaining Drivers** right inside the PS4 UI (you can also scan anytime in **Settings → System → Hardware Drivers**).
- **`Ctrl + Alt + F2` Driver Console (`[y/n]` Prompt):** Pressing **`Ctrl + Alt + F2`** (`tty2`, login `openps4` / `openps4`) automatically scans your hardware and prompts **`Install the required missing drivers now? [y/n]`**, automatically enabling Debian non-free repositories and installing NVIDIA (`nvidia-driver`) or missing firmware for you (with an optional reboot prompt).
  - *NVIDIA tip:* Make sure **Secure Boot** is turned **Off** in BIOS/UEFI so the NVIDIA kernel module loads cleanly.
  - *Older Kepler GPUs (GTX 600 / 700 series):* Work for display output and OpenOrbis-OS menus, though Vulkan 1.3 games require Maxwell (GTX 750/900+) or newer (otherwise OpenOrbis-OS uses automatic safe fallback rendering).

---

## How to Set Up, Flash & Install the ISOs

### 1. Choose & Download the Right ISO
Download the latest release from the **[Releases](https://github.com/stormwiwormPI/OpenOrbis-OS/releases)** page:
- **`OpenOrbis-OS-x86_64.iso`** — For all 64-bit desktops/laptops (includes `shadPS4` + `shadps4-compat` + `GoldHEN`).
- **`OpenOrbis-OS-i386.iso`** — Only for older 32-bit PCs (menus, apps, themes, browser & media; no PS4 emulation).

### 2. Flash the ISO to a USB Drive (4 GB+ Recommended: 8 GB+)
> ⚠️ **All existing data on the USB flash drive will be erased.**

- **Windows ([Rufus](https://rufus.ie/) — Recommended):**
  1. Insert your USB drive and open Rufus.
  2. Click **SELECT** and pick `OpenOrbis-OS-x86_64.iso` (or `i386`).
  3. Click **START**. If Rufus asks between *ISO Image mode* and *DD Image mode*, choose **Write in DD Image mode**.
- **Windows / macOS / Linux ([balenaEtcher](https://etcher.balena.io/)):**
  1. Open balenaEtcher → **Flash from file** → select the `.iso`.
  2. **Select target** → choose your USB drive → **Flash!**.
- **Linux Terminal (`dd`):**
  ```bash
  sudo dd if=OpenOrbis-OS-x86_64.iso of=/dev/sdX bs=4M status=progress oflag=sync
  ```
  *(Replace `/dev/sdX` with your whole USB device such as `/dev/sdb`, never a partition like `/dev/sdb1`.)*

### 3. Prepare BIOS / UEFI & Boot from USB
1. Enter your PC's BIOS/UEFI setup (`Del`, `F2`, `F10`, or `Esc` at power-on) and turn **Secure Boot OFF** (required for unsigned/NVIDIA drivers).
2. If you plan to **dual-boot** alongside Windows, disable **Windows Fast Startup** first (*Control Panel → Power Options → Choose what the power buttons do → uncheck Turn on fast startup*) so Windows doesn't lock or corrupt shared partitions.
3. Plug in the USB drive, power on the PC, press your **Boot Menu** key (`F12`, `F11`, `F8`, `Esc`, or `Del`), and select your USB drive.

### 4. Choose Install to Drive or Test Live
When OpenOrbis-OS boots from USB, you'll see the **OpenOrbis-OS Installation & Setup** screen:

- **Install OpenOrbis-OS to Main Drive (SSD / HDD)** *(Recommended for a dedicated console)*
  1. Select **Install OpenOrbis-OS to Main Drive (SSD / HDD)** using Arrow Keys / D-Pad + `Enter` / `×`.
  2. Pick your internal SSD/HDD (⚠️ **all existing data and OS on the selected drive will be erased**).
  3. Confirm **Install OpenOrbis-OS Now** and wait 1–4 minutes while OpenOrbis-OS creates GPT BIOS/UEFI partitions, writes the system + swap, and configures GRUB.
  4. When **OpenOrbis-OS Installation Complete!** appears, unplug your USB drive and select **Restart Console Now**.
  5. Your PC now boots straight into OpenOrbis-OS automatically every time you turn it on!
- **Test Now (Use OpenOrbis-OS Without Installing)**
  - Boots directly from the USB into RAM without modifying your internal drive *(settings/games installed in Live RAM mode are not saved after reboot unless installed to a drive)*.

### 5. First-Time Console Setup
Walk through the quick PS4 Initial Setup wizard: pick your **Language**, connect to **Wi-Fi / LAN** (if missing drivers are detected, OpenOrbis-OS will offer to install them automatically), set your **Time Zone**, create your **Profile**, and press **Start Now**.

---

## How to Install & Play PS4 Games (`.pkg`)

1. Copy decrypted PS4 `.pkg` files (or extracted game folders containing `eboot.bin`) onto a **FAT32 / exFAT / NTFS** USB drive.
2. Plug the USB drive into your OpenOrbis-OS PC — it auto-mounts automatically.
3. On the PS4 Home screen, open **Library → Install PKG** (or press `F3` on keyboard).
4. Browse your USB drive, select a `.pkg`, and press `×` / `Enter` to install it directly onto internal storage (or a USB Extended Storage SSD configured in **Settings → Devices → USB Storage Devices**).
5. Return to the Home screen, select your game tile, and press `×` / `Enter` to launch via **shadPS4**.

> **Note:** Only decrypted PS4 homebrew / FPKG packages or extracted game folders (`eboot.bin`) can run in `shadPS4` (OpenOrbis-OS includes a universal non-AVX2 compatibility build + 3-stage self-healing Vulkan fallback so all 64-bit PCs launch cleanly without exit code `-4` crashes). Retail Sony-encrypted `.pkg` files cannot be decrypted on PC. If a game needs a newer `shadPS4` build, update it anytime in **Settings → System Software Update**.

---

## Custom & Dynamic PS4 Themes (`.pkg` / `.p3t` / `.zip`)

1. Copy decrypted PS4 Theme `.pkg` / `.zip` packages or Sony `.p3t` themes (such as themes from [PlayStation Universe PS4 Themes](https://www.psu.com/themes/)) onto your USB drive.
2. Open **Library → Install PKG** (or press `F3`) and select the theme file.
3. OpenOrbis-OS installs it directly into **Settings → Themes** *(never into your game row!)* with full custom wallpapers (Home + Function screens), animated/dynamic backgrounds, custom Function & App icons, focus lighting/glow, colors, and custom UI sound effects / BGM.

---

## Controls

| Action | DUALSHOCK 4 / DualSense | Keyboard |
| :--- | :--- | :--- |
| Navigate Menus | D-Pad / Left Stick | Arrow Keys / `W` `A` `S` `D` |
| Confirm (`×`) | Cross | `Enter` / `Space` |
| Back (`○`) | Circle | `Esc` / `Backspace` |
| Options Menu | `OPTIONS` | `Tab` / `O` |
| Game Details / Library (`□`) | Square | `Square` |
| Switch Top / Game Row (`△`) | Triangle | `T` / `↑` `↓` |
| Jump First / Last (`L1` / `R1`) | `L1` / `R1` | `Q` / `E` / `Home` / `End` |
| Suspend Game / Return Home | Short-press `PS` | Short-press `Win` |
| Quick Menu Overlay | Hold `PS` | Hold `Win` / `F1` |
| Share Menu / Screenshot / Clip | `SHARE` (Tap / Hold / Double-tap) | `F9` / `PrintScreen` / `Shift+F9` |
| Install PKG Shortcut | Library → Install PKG | `F3` |
| GoldHEN Menu | Top Row → GoldHEN | `F4` |
| Add / Switch Player 1–4 | Press `PS` on Controller 2–4 | `Alt+1` .. `Alt+4` |
| Mute / Unmute Audio | Quick Menu → Sound | `M` |

---

## Testing in VirtualBox (Optional)

You can test the ISO and full SSD installation safely inside **Oracle VirtualBox**:

1. Create a new VM: **Type: Linux**, **Version: Debian (64-bit)**.
2. **Memory**: `4096 MB` (4 GB minimum).
3. **CPU**: `4–6` cores, `100%` execution cap, **KVM** paravirtualization.
4. **Display**: Graphics Controller **`VMSVGA`**, **`128–256 MB`** VRAM, check **Enable 3D Acceleration**.
5. **Storage**: Create a **`32 GB+`** virtual SSD (SATA/AHCI) and attach **`OpenOrbis-OS-x86_64.iso`** to the virtual optical drive.
6. **Audio**: Enable Audio Output (**Windows WASAPI** + Audio Controller: **`ICH AC97`** — recommended over Intel HDA in VirtualBox 7; OpenOrbis-OS locks AC97 to exact `48000 Hz` for crackle-free, zero-dropout audio).
7. **Optional USB Controller in VirtualBox**: While the VM is running, click **Devices → USB → [Your DUALSHOCK 4 / DualSense / Xbox Controller]** in the VirtualBox menu bar to pass it directly to OpenOrbis-OS.
8. **Optional Shared Folders** *(to access `.pkg` files on your host PC)*:
   Add VirtualBox Shared Folders named `WindowsDrive` (read-only), `Downloads`, or `PS4Games` — OpenOrbis-OS automatically mounts them under `/media/openps4/` so they show right up in **Library → Install PKG**!
9. After installing OpenOrbis-OS onto the virtual SSD, power off the VM, **remove the ISO** from the optical drive (or set **Hard Disk** first in Boot Order), and start the VM to boot straight from the installed OpenOrbis-OS SSD.

> *Note:* VirtualBox is great for testing menus, audio, settings, and installation, while full 60–120 FPS Vulkan PS4 gameplay via `shadPS4` requires booting OpenOrbis-OS directly on real PC hardware with a Vulkan GPU.

---

## Troubleshooting

- **PC won't boot the USB:** Disable **Secure Boot** in BIOS/UEFI and verify USB boot is enabled (or re-flash using Rufus in **DD Image mode**).
- **Pairing a DUALSHOCK 4 / DualSense wirelessly:** Hold **SHARE + PS** (or **Create + PS**) until the light bar blinks rapidly, then open **Settings → Devices → Bluetooth Devices → Scan** in OpenOrbis-OS.
- **Switching Audio Output (HDMI / Speakers / Bluetooth):** Open **Settings → Sound and Screen → Audio Output Settings** and choose your active output device.
- **Older / Legacy GPU graphics issues:** At the GRUB boot prompt (or on older non-Vulkan GPUs), OpenOrbis-OS automatically falls back to its fast 2D PS4 Blue Wave so menus stay smooth.

---

## Security, Privacy & Closed-Source FAQ

We completely understand being cautious about running an OS image whose custom shell isn't open-source. Here is what OpenOrbis-OS actually does and how you can verify it yourself:

- **Nothing Malicious or Hidden:** OpenOrbis-OS contains **no malware, spyware, telemetry, crypto-miners, keyloggers, or hidden remote access**. The base operating system is built cleanly from standard official **Debian GNU/Linux** (`trixie` / `bookworm`) packages, and all modified GPL components (`shadps4-compat`) have their full source diff and build scripts published right here in [`shadps4-compat/`](./shadps4-compat/).
- **No Background Tracking:** OpenOrbis-OS works offline out of the box and does not collect analytics, usage stats, or personal data. Network connections only happen when you connect to Wi-Fi, open the Internet Browser, install Linux drivers via Debian `apt`, use P2P social features, or check GitHub Releases in **System Software Update**.
- **Why the Shell UI Is Closed-Source:** Only the custom console shell interface and launcher integration are kept closed-source, solely to protect the creator's (`stormiewormie`) original UI work and discourage unauthorized clones/rebrands.
- **Verify & Test Risk-Free:** Every release ISO publishes its **SHA-256 checksum** on the [Releases](https://github.com/stormwiwormPI/OpenOrbis-OS/releases) page so you can verify your download isn't tampered with, and you can test OpenOrbis-OS safely inside **VirtualBox** or in **Live USB ("Test Now")** mode without modifying your internal drive.

---

## Licensing, GPL Compliance & Legal Notice

- **Created by:** **stormiewormie** (`s.edits.storm` on TikTok)
- **Modified `shadPS4` Emulator (`GPL-2.0-or-later`):**
  - OpenOrbis-OS invokes the open-source [shadPS4](https://github.com/shadps4-emu/shadPS4) emulator (`v.0.21.0`) as a standalone user-space executable, bundling both upstream Linux `shadPS4` and OpenOrbis-OS's modified universal x86-64 build (`shadps4-compat`, compiled without AVX/AVX2/FMA/BMI/AVX-512 so older 64-bit CPUs launch without `SIGILL` `-4` crashes).
  - In full compliance with the **GNU General Public License v2.0 or later (`GPL-2.0-or-later`)**, the compiled `shadps4-compat` binary, exact source diff (`shadps4-compat.patch`), modified source files, reproducible build script, and full GPL-2.0 license text (`COPYING`) are published in [`shadps4-compat/`](./shadps4-compat/) of this repository (upstream repository: https://github.com/shadps4-emu/shadPS4).
- **Other Open-Source Components:**
  - OpenOrbis-OS aggregates standard Debian GNU/Linux packages (`GPL-2.0`, `GPL-3.0`, `LGPL`, `MIT`, `BSD`, `Apache-2.0`), including the Linux kernel, GRUB2, Mesa, PipeWire, WirePlumber, FFmpeg, Chromium, Openbox, and BlueZ. Package license notices reside in `/usr/share/doc/` on the OS, and corresponding source packages are available via [Debian Packages](https://www.debian.org/distrib/packages) or by opening an issue in this repository.
- **Proprietary Shell & OS Configuration (Process Separation / Mere Aggregation):**
  - OpenOrbis-OS launches `shadps4` and `shadps4-compat` strictly as standalone user-space executables via OS process execution (command-line arguments and environment variables), with **no static or dynamic linking** into OpenOrbis-OS's proprietary shell UI or host daemon. Under GPL-2.0 mere aggregation, the custom OpenOrbis-OS shell UI, branding assets, and host software remain closed-source proprietary software under [LICENSE](./LICENSE), while `shadps4` and `shadps4-compat` remain fully open-source under GPL-2.0-or-later in [`shadps4-compat/`](./shadps4-compat/). Nothing in `LICENSE` restricts any rights granted under the GNU GPL or other open-source licenses for third-party FOSS components.
- **PlayStation Firmware, Games & UI Assets Notice:**
  - OpenOrbis-OS does **not** include any Sony PlayStation system firmware, BIOS, cryptographic keys, `.sprx` system modules, retail games, or paid commercial themes. Users are solely responsible for supplying legally obtained homebrew, self-dumped `.sprx` modules from their own console, or legal backups of games they own.
  - The user interface includes PlayStation-style icons, logos, artwork, and UI sound effects for visual/audio familiarity. All PlayStation-related trademarks, logos, UI artwork, and sound effects remain the property of **Sony Interactive Entertainment Inc.**, are not claimed as OpenOrbis-OS's own work or licensed under open-source terms, and any specific asset will be promptly removed or replaced upon valid rightsholder request.
  - *"PlayStation", "PS4", "DUALSHOCK", "DualSense", and "Orbis" are trademarks or registered trademarks of Sony Interactive Entertainment Inc. OpenOrbis-OS is an independent community project and is not affiliated with, endorsed by, or sponsored by Sony Interactive Entertainment Inc., Debian, or the shadPS4 project.*
