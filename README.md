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

## System Requirements

| Component | Minimum | Recommended |
| :--- | :--- | :--- |
| **CPU** | 64-bit x86_64 (4+ threads) | Modern Intel / AMD 6+ threads |
| **RAM** | **4 GB** (auto-tuned with `zram` + swap) | **8–16 GB+** |
| **GPU** | Vulkan 1.3 capable (Intel UHD / AMD / NVIDIA) | Dedicated Vulkan GPU (RX / GTX / RTX / Arc) |
| **Storage** | 8 GB USB drive (Live) / 32 GB+ SSD/HDD (Install) | 128 GB+ SSD / NVMe |
| **Boot Mode** | Legacy BIOS or UEFI (64-bit, **Secure Boot Off**) | UEFI 64-bit (**Secure Boot Off**) |

---

## GPU, Wi-Fi & NVIDIA GTX / RTX Drivers (Automatic Scanner)

- **Intel (HD / UHD / Iris Xe / Arc)** and **AMD (Radeon RX / Vega / RDNA / ATI)** drivers + full **Vulkan 1.3** (`ANV` / `RADV`) are **preinstalled** and work at full speed out of the box (including HDMI / DisplayPort TVs & monitors).
- **Automatic In-OS Driver Scanner (Live USB & Installed Disk):** Whenever your PC is connected to Wi-Fi or Ethernet, OpenOrbis-OS automatically scans your GPU, Vulkan ICD, Wi-Fi, Bluetooth, and Audio firmware. If any drivers are missing (such as proprietary NVIDIA GTX/RTX drivers or laptop Wi-Fi/SOF firmware), a popup asks if you want to **Install Remaining Drivers** right inside the PS4 UI (you can also scan anytime in **Settings → System → Hardware Drivers**).
- **`Ctrl + Alt + F2` Driver Console (`[y/n]` Prompt):** Pressing **`Ctrl + Alt + F2`** (`tty2`, login `openps4` / `openps4`) automatically scans your hardware and prompts **`Install the required missing drivers now? [y/n]`**, automatically enabling Debian non-free repositories and installing NVIDIA (`nvidia-driver`) or missing firmware for you (with an optional reboot prompt).
  - *NVIDIA tip:* Make sure **Secure Boot** is turned **Off** in BIOS/UEFI so the NVIDIA kernel module loads cleanly.
  - *Older Kepler GPUs (GTX 600 / 700 series):* Work for display output and OpenOrbis-OS menus, though Vulkan 1.3 games require Maxwell (GTX 750/900+) or newer (otherwise OpenOrbis-OS uses automatic safe fallback rendering).

---

## How to Install & Use OpenOrbis-OS

### 1. Download `OpenOrbis-OS-x86_64.iso`
Download the latest **`OpenOrbis-OS-x86_64.iso`** from the **Releases** section of this repository.

### 2. Flash to a USB Drive
1. Insert a USB flash drive (**4 GB or larger** — all data on the USB will be erased).
2. Open **[Rufus](https://rufus.ie/)** (Windows) or **[balenaEtcher](https://etcher.balena.io/)** (Windows / macOS / Linux).
3. Select **`OpenOrbis-OS-x86_64.iso`** and your USB drive, then flash it (in Rufus, **DD Image mode** is recommended if prompted).

### 3. Boot Your PC from the USB
1. Plug the USB drive into the PC and power it on.
2. Press your PC's **Boot Menu** key (`F12`, `F11`, `F8`, `Esc`, or `Del` depending on motherboard/laptop) and choose your USB drive.
   - *Tip:* Make sure **Secure Boot** is turned **Off** in BIOS/UEFI settings.

### 4. Choose Install or Test Live
When booting from the USB/ISO, OpenOrbis-OS opens straight into the **OpenOrbis-OS Installation & Setup** screen:

- **Install OpenOrbis-OS to Main Drive (SSD / HDD)** *(Recommended for a dedicated console)*
  1. Select **Install OpenOrbis-OS to Main Drive (SSD / HDD)** using Arrow Keys / D-Pad + `Enter` / `×` (or click).
  2. Pick your internal SSD/HDD (⚠️ **all existing data and OS on the selected drive will be erased**).
  3. Confirm **Install OpenOrbis-OS Now** and wait 1–4 minutes while OpenOrbis-OS partitions the drive (GPT BIOS + UEFI), installs system files + swap, and configures the PlayStation bootloader.
  4. When **OpenOrbis-OS Installation Complete!** appears, remove your USB drive and press **Restart Console Now**.
  5. From now on, your PC boots directly into OpenOrbis-OS every time you turn it on!
- **Test Now (Use OpenOrbis-OS Without Installing)**
  - Try OpenOrbis-OS live directly from the USB/ISO without modifying your internal hard drive.

### 5. First-Time OpenOrbis-OS Setup
On first boot into OpenOrbis-OS, walk through the quick PS4 Initial Setup wizard:
- Choose your **Language**, connect to **Wi-Fi / LAN** (or skip for later), set your **Time Zone**, pick your **Profile Name & Avatar**, and press **Start Now** to enter the PS4 Home screen.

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

## Licensing, GPL Compliance & Legal Notice

- **Created by:** **stormiewormie** (`s.edits.storm` on TikTok)
- **Modified `shadPS4` Emulator (`GPL-2.0-or-later`):**
  - OpenOrbis-OS invokes the open-source [shadPS4](https://github.com/shadps4-emu/shadPS4) emulator (`v.0.21.0`) as a standalone user-space executable, bundling both upstream Linux `shadPS4` and OpenOrbis-OS's modified universal x86-64 build (`shadps4-compat`, compiled without AVX/AVX2/FMA/BMI/AVX-512 so older 64-bit CPUs launch without `SIGILL` `-4` crashes).
  - In full compliance with the **GNU General Public License v2.0 or later (`GPL-2.0-or-later`)**, the compiled `shadps4-compat` binary, exact source diff (`shadps4-compat.patch`), modified source files, reproducible build script, and full GPL-2.0 license text (`COPYING`) are published in [`shadps4-compat/`](./shadps4-compat/) of this repository (upstream repository: https://github.com/shadps4-emu/shadPS4).
- **Other Open-Source Components:**
  - OpenOrbis-OS aggregates standard Debian GNU/Linux packages (`GPL-2.0`, `GPL-3.0`, `LGPL`, `MIT`, `BSD`, `Apache-2.0`), including the Linux kernel, GRUB2, Mesa, PipeWire, WirePlumber, FFmpeg, Chromium, Openbox, and BlueZ. Package license notices reside in `/usr/share/doc/` on the OS, and corresponding source packages are available via [Debian Packages](https://www.debian.org/distrib/packages) or by opening an issue in this repository.
- **Proprietary Shell & OS Configuration (Process Separation / Mere Aggregation):**
  - OpenOrbis-OS launches `shadps4` and `shadps4-compat` strictly as standalone user-space executables via OS process execution (command-line arguments and environment variables), with **no static or dynamic linking** into OpenOrbis-OS's proprietary shell UI or host daemon. Under GPL-2.0 mere aggregation, the custom OpenOrbis-OS shell UI, branding assets, and host software remain closed-source proprietary software under [LICENSE](./LICENSE), while `shadps4` and `shadps4-compat` remain fully open-source under GPL-2.0-or-later in [`shadps4-compat/`](./shadps4-compat/). Nothing in `LICENSE` restricts any rights granted under the GNU GPL or other open-source licenses for third-party FOSS components.
- **No Copyrighted Sony Content & Trademark Disclaimer:**
  - OpenOrbis-OS does **not** include any copyrighted Sony PlayStation firmware, BIOS, cryptographic keys, `.sprx` system modules, retail games, or commercial themes. Users are solely responsible for supplying legally obtained homebrew, self-dumped `.sprx` modules, or legal backups of games they own.
  - *"PlayStation", "PS4", "DUALSHOCK", "DualSense", and "Orbis" are trademarks or registered trademarks of Sony Interactive Entertainment Inc. OpenOrbis-OS is an independent community project and is not affiliated with, endorsed by, or sponsored by Sony Interactive Entertainment Inc., Debian, or the shadPS4 project.*
