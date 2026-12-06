#!/usr/bin/env bash
set -euo pipefail

DEST="/mnt/c/Users/storm/Downloads/openPS4/openPS4-os/iso-builder/prebuilt"
BUILD_ROOT="/var/tmp/shadps4-compat-build"
mkdir -p "$DEST" "$BUILD_ROOT"

echo "=== [1/4] Installing shadPS4 Debian 13 build dependencies ==="
export DEBIAN_FRONTEND=noninteractive
apt-get update -qq
apt-get install -y -qq --no-install-recommends \
  build-essential g++ git cmake ninja-build pkg-config \
  libasound2-dev libpulse-dev libopenal-dev libssl-dev zlib1g-dev \
  libedit-dev libudev-dev libevdev-dev libsdl2-dev libjack-dev libsndio-dev \
  libvulkan-dev libpng-dev uuid-dev libcap-dev libx11-dev libxext-dev \
  libxcursor-dev libxi-dev libxrandr-dev libxss-dev libxtst-dev libxkbcommon-dev \
  libpipewire-0.3-dev libwayland-dev wayland-protocols \
  libdrm-dev libgl-dev libibus-1.0-dev libdbus-1-dev libdecor-0-dev \
  glslang-tools spirv-tools libxxhash-dev libzstd-dev liblz4-dev

echo "=== [1b/4] Ensuring temporary 6 GB build swap to prevent C++23 OOM ==="
BUILD_SWAP="/var/tmp/shadps4_build_swap"
if [[ "$(free -m | awk '/Swap:/ {print $2}')" -lt 4096 ]]; then
  if [[ ! -f "$BUILD_SWAP" ]]; then
    fallocate -l 6G "$BUILD_SWAP" 2>/dev/null || dd if=/dev/zero of="$BUILD_SWAP" bs=1M count=6144 status=none
    chmod 600 "$BUILD_SWAP"
    mkswap "$BUILD_SWAP" >/dev/null
  fi
  swapon "$BUILD_SWAP" 2>/dev/null || true
fi
free -h

echo "=== [2/4] Cloning shadPS4 v.0.21.0 (shallow + submodules) ==="
SRC_DIR="$BUILD_ROOT/shadPS4"
if [[ ! -d "$SRC_DIR/.git" ]]; then
  rm -rf "$SRC_DIR"
  git clone --depth 1 --branch v.0.21.0 --recurse-submodules --shallow-submodules https://github.com/shadps4-emu/shadPS4.git "$SRC_DIR"
fi

echo "=== [3/4] Patching CMakeLists.txt for universal x86-64 baseline (ZERO AVX2/FMA/BMI2 SIGILL!) ==="
python3 - "$SRC_DIR" <<'PY'
import pathlib, sys
src = pathlib.Path(sys.argv[1])
cm = src / "CMakeLists.txt"
txt = cm.read_text(encoding="utf-8")
old = "add_compile_options(-march=x86-64-v3)"
new = "add_compile_options(-march=x86-64 -mtune=generic -mno-avx -mno-avx2 -mno-fma -mno-bmi -mno-bmi2 -mno-avx512f)"
if old in txt:
    txt = txt.replace(old, new)
    cm.write_text(txt, encoding="utf-8")
    print("  Patched root CMakeLists.txt:", new)
else:
    print("  NOTE: root CMakeLists.txt already patched or different:", [l for l in txt.splitlines() if "march=" in l])

# Also inspect externals for any forced -march=x86-64-v3 / -march=native
for f in src.rglob("CMakeLists.txt"):
    t = f.read_text(encoding="utf-8", errors="ignore")
    if "-march=x86-64-v3" in t or "-march=native" in t:
        t2 = t.replace("-march=x86-64-v3", "-march=x86-64").replace("-march=native", "-march=x86-64")
        f.write_text(t2, encoding="utf-8")
        print("  Patched:", f.relative_to(src))

# Fix upstream sdl_audio_out.cpp bug: ConvertS16_*_SIMD calls _mm_cvtepi16_epi32 (SSE4.1), not baseline SSE2!
sdl_aud = src / "src/core/libraries/audio/sdl_audio_out.cpp"
st = sdl_aud.read_text(encoding="utf-8")
if "#if defined(__x86_64__) || defined(_M_X64)" in st:
    st = st.replace("#if defined(__x86_64__) || defined(_M_X64)", "#if defined(__SSE4_1__)")
    sdl_aud.write_text(st, encoding="utf-8")
    print("  Guarded sdl_audio_out.cpp SSE4.1 intrinsics cleanly with __SSE4_1__")
PY

echo "=== [4/4] Building shadps4-compat (Release, SDL, universal x86-64) ==="
cmake -S "$SRC_DIR" -B "$BUILD_ROOT/build" -G Ninja \
  -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_C_COMPILER=gcc \
  -DCMAKE_CXX_COMPILER=g++ \
  -DENABLE_UPDATER=OFF \
  -DENABLE_DISCORD_RPC=OFF \
  -DENABLE_TESTS=OFF \
  -DWITH_NATIVE_INSTRUCTIONS=OFF \
  -DWITH_AVX2=OFF \
  -DWITH_AVX512=OFF \
  -DWITH_AVX512VNNI=OFF \
  -DWITH_VPCLMULQDQ=OFF \
  -DWITH_PCLMULQDQ=OFF \
  -DSDL_AVX=OFF \
  -DSDL_AVX2=OFF \
  -DSDL_AVX512F=OFF

# Use 3 jobs so peak RAM stays ~1.8 GB (zero OOM kills inside WSL!)
cmake --build "$BUILD_ROOT/build" --parallel 3

OUT_BIN="$BUILD_ROOT/build/shadps4"
test -x "$OUT_BIN"
strip --strip-unneeded "$OUT_BIN" || true
ls -lh "$OUT_BIN"

swapoff "$BUILD_SWAP" 2>/dev/null || true
rm -f "$BUILD_SWAP"

echo "=== Verifying ZERO AVX/AVX2/FMA/BMI/AVX512 instructions in shadps4-compat ==="
objdump -d "$OUT_BIN" 2>/dev/null | awk '
  /zmm[0-9]/ { avx512++ }
  /vfmadd|vfnmadd|vfmsub|vfnmsub/ { fma++ }
  /vpblendd|vperm2i128|vpbroadcast|vpgather/ { avx2++ }
  /tzcnt|bzhi|shlx|sarx|shrx|mulx|pdep|pext|andn|bextr|blsi|blsr/ { bmi++ }
  /ymm[0-9]/ { avx++ }
  END { printf "shadps4-compat ISA check: avx=%d avx2=%d fma=%d bmi=%d avx512=%d\n", avx+0, avx2+0, fma+0, bmi+0, avx512+0 }
'
cp -f "$OUT_BIN" "$DEST/shadps4-compat"
chmod 0755 "$DEST/shadps4-compat"
echo "SHADPS4_COMPAT_BUILT_OK: $DEST/shadps4-compat"
