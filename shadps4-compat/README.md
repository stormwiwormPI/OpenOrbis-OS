# shadps4-compat (Modified shadPS4 v.0.21.0 — GPL-2.0-or-later)

This directory contains OpenOrbis-OS's modified universal x86-64 compatibility build of **[shadPS4](https://github.com/shadps4-emu/shadPS4)** (`v.0.21.0`, commit `11557f2eb60b3b00712c8887c30852de7615d6df`), along with the corresponding GPL-2.0 license text, exact source modifications (`shadps4-compat.patch` + `modified-files/`), and the reproducible build script (`build-shadps4-compat.sh`).

## License
`shadPS4` and `shadps4-compat` are distributed under the **GNU General Public License, Version 2.0 or later (`GPL-2.0-or-later`)**. See [COPYING](./COPYING) for the full license text.

## Modifications Made Over Upstream `v.0.21.0` (2026-12-03)
Upstream `shadPS4` Linux releases compile with `-march=x86-64-v3` (requiring AVX2/FMA/BMI/AVX-512), which causes `SIGILL` (`exit code -4`) on pre-AVX2 64-bit CPUs and certain VMs. OpenOrbis-OS includes `shadps4-compat` as an automatic fallback binary with two minimal source changes:

1. **`CMakeLists.txt`** — Changed `add_compile_options(-march=x86-64-v3)` to baseline `x86-64` (`-march=x86-64 -mtune=generic -mno-avx -mno-avx2 -mno-fma -mno-bmi -mno-bmi2 -mno-avx512f`) and replaced any `-march=x86-64-v3` / `-march=native` flags in subprojects with `-march=x86-64`.
2. **`src/core/libraries/audio/sdl_audio_out.cpp`** — Guarded the SIMD path (`_mm_cvtepi16_epi32`, an SSE4.1 intrinsic) with `#if defined(__SSE4_1__)` instead of `#if defined(__x86_64__) || defined(_M_X64)` so baseline `x86-64` builds fall back cleanly to the portable scalar audio conversion functions.

See [shadps4-compat.patch](./shadps4-compat.patch) for the exact unified diff.

## Contents
- `shadps4-compat` — Prebuilt stripped Linux x86-64 executable (`v.0.21.0`, universal non-AVX2 build).
- `shadps4-compat.patch` — Exact `git diff` against upstream `shadps4-emu/shadPS4` tag `v.0.21.0`.
- `modified-files/` — Complete modified copies of `CMakeLists.txt` and `src/core/libraries/audio/sdl_audio_out.cpp`.
- `build-shadps4-compat.sh` — Reproducible build script for Debian 13 (`trixie`).
- `COPYING` — Full GNU General Public License v2.0 text.

## Reproducing the Build
```bash
sudo bash build-shadps4-compat.sh
```
