#!/usr/bin/env bash
# Builds CustomAnim.asi and checks it is byte for byte the released file.
# Needs Ubuntu 24.04 (or WSL with it):  sudo apt install g++-mingw-w64-x86-64-win32
set -euo pipefail
cd "$(dirname "$0")"
CXX=${CXX:-x86_64-w64-mingw32-g++-win32}
OUT=${1:-build}
WANT=9f0947e3a83663c7c9d0c1dc9b7789b02cb04b92f9253dd0db917a74d7b33aaf
mkdir -p "$OUT"
export SOURCE_DATE_EPOCH=1797943215   # link time stamped in the released file
"$CXX" -c customanim.s -o "$OUT/customanim.o"
"$CXX" -shared -static -s -Wl,--image-base,0x27eed0000 -o "$OUT/CustomAnim.asi" "$OUT/customanim.o"
GOT=$(sha256sum "$OUT/CustomAnim.asi" | cut -d' ' -f1)
if [ "$GOT" = "$WANT" ]; then echo "OK: identical to the released CustomAnim.asi"
elif [ "${ALLOW_CHANGES:-0}" = 1 ]; then echo "Built, but different from the released file ($GOT)"
else echo "NOT identical: $GOT (set ALLOW_CHANGES=1 if you edited it on purpose)"; exit 1; fi
