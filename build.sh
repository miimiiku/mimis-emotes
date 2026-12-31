#!/bin/bash
# build.sh <1.0|1.1.0|1.1.1|1.2.0|1.2.1> [released mimis-emotes.asi]
# Builds that version and checks it is byte for byte the released one. Everything lands in out/<version>/.
#   KIT=folder made by kit.sh (default: kit/ next to this script)
#   PACK_ONLY=1  no Microsoft files needed: skips the DLL build and takes the DLL out of the released file
if grep -q $'\r' "$0"; then echo "build.sh has Windows line ends (CRLF). Clone the repo again, don't edit it with Notepad"; exit 1; fi # keep this
set -euo pipefail
unset CXX CL _CL_ LINK INCLUDE LIB CPATH C_INCLUDE_PATH CPLUS_INCLUDE_PATH COMPILER_PATH GCC_EXEC_PREFIX CCC_OVERRIDE_OPTIONS SOURCE_DATE_EPOCH CDPATH PYTHONPATH PYTHONHOME   # these change what the tools do
[ -z "${KIT:-}" ] || KIT=$(realpath -m "$KIT")
V=${1:-}; ASI=${2:-}; [ -z "$ASI" ] || { [ -f "$ASI" ] || { echo "$ASI not found"; exit 1; }; ASI=$(realpath "$ASI"); }; cd "$(dirname "$(realpath "$0")")"
PLAYER=9f0947e3a83663c7c9d0c1dc9b7789b02cb04b92f9253dd0db917a74d7b33aaf       # customanim.asi, the same in all of them
case $V in
1.0)   S=versions/1.0/source;   STAMP=0x6b2d26cc; DLL=eea61591e4d8d4977e209053196f470ea1768db061fbf2adf4ac42bc6f0aee63; ALL=02dd9ee8a76a684f251de2b688d1c0c4f1075edbe16ac01cfa262369a6b9cae8;;
1.1.0) S=versions/1.1.0/source; STAMP=0x6b2e5ac3; DLL=cebaf000ab8158b9c624c99ae0f5e7f4209c3e9b3f32b366e03f7c8e4ef68d6c; ALL=33370f55afe068113a4293ae4f5ca7ce43b27c9ce3f961939947ca6d815215b8;;
1.1.1) S=versions/1.1.1/source; STAMP=0x6b2f137b; DLL=8d620d616ba83a2c7c4ebbf8b7c9c68e6c3a0a5f276fd2463362b914b223009f; ALL=f7538b3ac501eed32a49eb97a251755d6fd77d52c7cae00701aa39fa8402ff16;;
1.2.0) S=versions/1.2.0/source; STAMP=0x6b359b37; DLL=38080c4fe337f9a460d603687f23a52580aa46514d96e0d20e6efdc49304fbf7; ALL=76fea96b233b3f2c2e6f20499c3f7d77968420707b0864643f9e188902430f14;;
1.2.1) S=source;                STAMP=0x6b361c00; DLL=f3af6e28f1d654c03a24f6ce009db93156012fc4bed875d769d260ece73adb66; ALL=f4a43e59a6a91a2fbfdd9742146670cdeee6e887a0eb6679eb341a3c72efacc2;;
*) sed -n '2,5s/^# *//p' "${0##*/}"; exit 1;;
esac
BAD=0; check() { if [ "$(sha256sum <"$1" | cut -d' ' -f1)" = "$2" ]; then echo "SAME       $1"; else echo "DIFFERENT  $1"; BAD=1; fi; }
[ -z "$ASI" ] || { check "$ASI" $ALL; [ $BAD = 0 ] || { echo "NOT identical: the file you gave is not the released $V"; exit 1; }; }
O=$PWD/out/$V; rm -rf "$O"; mkdir -p "$O/tmp"

# tool versions: "other" is not an error by itself, but it is the first thing to look at when a file is DIFFERENT
OFF=; tool() { local r=other; [[ $2 =~ ^($3)$ ]] && r=ok || OFF+="  $1: found ${2:-nothing}, need $4"$'\n'; printf 'tool %-5s  %-9s %s (need %s)\n' $r "$1" "${2:-nothing}" "$4"; }
num() { "$@" 2>/dev/null | grep -oE '[0-9]+(\.[0-9]+)+' | head -1 || true; }
if [ "${PACK_ONLY:-0}" != 1 ]; then
  B=${LLVM:-/usr/lib/llvm-18/bin}; C='18\.1\.[3-8]'
  tool clang-cl "$(num $B/clang-cl --version)" "$C" 18.1.3; tool lld-link "$(num $B/lld-link --version)" "$C" 18.1.3
  L=$( (cd "${KIT:-kit}/lib" && sha256sum --quiet -c "$OLDPWD/kit.sha256" | sed 's/:.*//' | tr '\n' ' ') 2>/dev/null || true); [ -d "${KIT:-kit}/lib" ] || L="no kit"
  tool MS-libs "${L:-same as the release}" 'same as the release' "the libs in kit.sha256"
fi
X=${CXX:-x86_64-w64-mingw32-g++-win32}
tool mingw-gcc "$($X -dumpfullversion 2>/dev/null || true)" 13-win32 13-win32; tool mingw-ld "$(num $X -Wl,--version)" '2\.41\.90\.20240122' 2.41.90.20240122
tool mingw-w64 "$(printf '#include <_mingw.h>\nV=__MINGW64_VERSION_MAJOR.__MINGW64_VERSION_MINOR.__MINGW64_VERSION_BUGFIX\n' | $X -E -P -x c - 2>/dev/null | sed -n 's/^V=//p' | tr -d ' ' || true)" '11\.0\.1' 11.0.1

# 1. the DLL. Its name (one.dll) and time are part of the file, so both are set to what the release had.
if [ "${PACK_ONLY:-0}" = 1 ]; then
  [ -n "$ASI" ] || { echo "PACK_ONLY needs the released file"; exit 1; }; echo "PACK_ONLY: the DLL is NOT built, it comes out of the released file"
else
  [ -e $S/EmoteHost.cpp ] || { echo "$S is empty"; exit 1; }
  K=$(realpath "${KIT:-kit}"); I=$K/Include/10.0.26100.0; B=${LLVM:-/usr/lib/llvm-18/bin}
  [ -d "$I" ] || { echo "no kit in $K, run kit.sh first"; exit 1; }
  ( cd $S
    for f in EmoteHost EmoteWheel; do
      $B/clang-cl --target=x86_64-pc-windows-msvc /nologo /std:c++20 /O2 /MT /EHsc /GS- /DNDEBUG -D_ALLOW_COMPILER_AND_STL_VERSION_MISMATCH -fms-compatibility-version=19.44 -Wno-everything \
        -imsvc "$K/include" -imsvc "$I/ucrt" -imsvc "$I/shared" -imsvc "$I/um" /c $f.cpp "/Fo$O/tmp/$f.obj"
    done
    $B/llvm-rc /nologo /no-preprocess /fo "$O/tmp/v.res" version.rc
    $B/lld-link /nologo /timestamp:$STAMP /dll "/out:$O/one.dll" "/implib:$O/tmp/one.lib" "$O/tmp/EmoteHost.obj" "$O/tmp/EmoteWheel.obj" "$O/tmp/v.res" "/libpath:$K/lib" /opt:ref,icf /debug:none /dynamicbase /nxcompat \
      kernel32.lib user32.lib gdi32.lib winmm.lib ole32.lib uuid.lib advapi32.lib shell32.lib libcmt.lib libcpmt.lib libvcruntime.lib libucrt.lib oldnames.lib )
  check "$O/one.dll" $DLL
fi

# 2. the animation player
ALLOW_CHANGES=1 bash source/customanim/build.sh "$O/tmp/player" >/dev/null; mv "$O/tmp/player/CustomAnim.asi" "$O/customanim.asi"; check "$O/customanim.asi" $PLAYER

# 3. the whole file: songs, dances and models come out of the released file, the code comes from here
if [ -n "$ASI" ]; then
  PY=${PY:-python3}; [ ! -x .venv/bin/python ] || PY=.venv/bin/python
  [ "$($PY -c 'from zlib_ng import zlib_ng as z;print(z.ZLIBNG_VERSION)')" = 2.3.3 ] || { echo "needs zlib-ng 2.3.3: pip install -r requirements.txt"; exit 1; }
  $PY unpack.py "$ASI" "$O/content" "$O/tmp/released.dll"
  [ "${PACK_ONLY:-0}" != 1 ] || cp "$O/tmp/released.dll" "$O/one.dll"
  cp "$O/customanim.asi" "$O/content/customanim/customanim.asi"
  $PY repack.py source "$O/content" "$O/one.dll" "$O/mimis-emotes.asi"; check "$O/mimis-emotes.asi" $ALL
  rm -rf "$O/content"
fi
rm -rf "$O/tmp"
if [ $BAD = 0 ] && [ "${PACK_ONLY:-0}" = 1 ]; then echo "OK: $V, player and pack are identical to the release. The DLL was NOT built or checked"
elif [ $BAD = 0 ] && [ -z "$ASI" ]; then echo "OK: $V, the DLL and customanim.asi are identical to the release. The whole mimis-emotes.asi was NOT checked, no released file was given"
elif [ $BAD = 0 ]; then echo "OK: $V, everything built here is identical to the release"; else echo "NOT identical, see above"
  if [ -n "$OFF" ]; then printf 'These tools are not the ones of the release, that is most likely why:\n%s' "$OFF"; else echo "Tools and libs are the right ones. Left: the source, or the Microsoft headers (kit.sh checks those)"; fi; exit 1; fi
