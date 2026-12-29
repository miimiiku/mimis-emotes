#!/bin/bash
# kit.sh [folder]: collects the Microsoft headers and libs from your own Visual Studio 2022 + Windows SDK (run it in WSL). Default folder: kit/
# They belong to Microsoft, so they are not in this repo and must not be uploaded.
set -euo pipefail
HERE=$(dirname "$(realpath "$0")"); K=$(realpath -m "${1:-$HERE/kit}"); W=10.0.26100.0; M=14.44.35207
SDK=${SDK:-/mnt/c/Program Files (x86)/Windows Kits/10}
if [ -z "${MSVC:-}" ]; then for d in "/mnt/c/Program Files"*"/Microsoft Visual Studio/"*/*"/VC/Tools/MSVC/$M"; do [ ! -e "$d/lib/x64/libcmt.lib" ] || [ ! -d "$d/include" ] || MSVC=$d; done; fi
[ -d "${MSVC:-}/include" ] && [ -n "${MSVC:-}" ] || { echo "MSVC $M not found: add it in the Visual Studio Installer, or set MSVC=its folder"; exit 1; }
[ -d "$SDK/Include/$W/um" ] || { echo "Windows SDK $W not found: add it in the Visual Studio Installer, or set SDK=its folder"; exit 1; }
[ ! -e "$K" ] || { echo "$K is already there, delete it first"; exit 1; }
mkdir -p "$K/include" "$K/Include/$W" "$K/lib"
cp -r "$MSVC/include/." "$K/include/"
for d in ucrt shared um; do cp -r "$SDK/Include/$W/$d" "$K/Include/$W/"; done
chmod -R u+w "$K"
while read -r _ n; do                                                          # libs: found in any case, saved in lower case
  f=$(find "$MSVC/lib/x64" "$SDK/Lib/$W/um/x64" "$SDK/Lib/$W/ucrt/x64" -maxdepth 1 -iname "$n" | head -1)
  [ -n "$f" ] || { echo "$n not found"; exit 1; }; cp "$f" "$K/lib/$n"
done < "$HERE/kit.sha256"
# Windows does not care about upper and lower case in file names, Linux does: add links for the other spellings
cd "$K/Include/$W"
for d in shared um; do for f in "$d"/*; do b=${f##*/}; l=$d/${b,,}; [ -e "$l" ] || ln -s "$b" "$l"; done; done
grep -rhoE '#\s*include\s*[<"][^>"/\\]+' um shared ucrt | sed 's/.*[<"]//' | tr -d '\r' | sort -u | while read -r n; do
  for d in um shared; do if [ -e "$d/${n,,}" ] && [ ! -e "$d/$n" ]; then ln -s "${n,,}" "$d/$n"; fi; done; done
cd "$K/lib"
if sha256sum --quiet -c "$HERE/kit.sha256"; then echo "OK: $K, same libs as the release"
else echo "WARNING: Microsoft changed these libs since the release (an update of the same version). The DLL may not come out identical."; fi
cd "$K"
if sha256sum --quiet -c "$HERE/kit-headers.sha256" >/dev/null 2>&1; then echo "OK: same headers as the release"
else echo "WARNING: some Microsoft headers are not the ones of the release:"; sha256sum --quiet -c "$HERE/kit-headers.sha256" 2>/dev/null | sed 's/:.*//' | head -5 || true; fi
