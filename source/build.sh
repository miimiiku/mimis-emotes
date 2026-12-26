#!/bin/bash
# How to build mimis-emotes.asi. Needs clang, lld, python3 with numpy, and the MSVC + Windows SDK headers and libs.
#
#   KIT=/path/to/kit bash build.sh out.dll                 the code
#   python3 pack.py content out.dll mimis-emotes.asi       puts the emotes behind it
#
# KIT holds include/ (MSVC), Include/<sdk version>/{ucrt,shared,um} and lib/ (all x64 libs in one folder).
# The content folder (songs, dances, props and the animation player) is not in here, it is inside the released mimis-emotes.asi.
set -e
O=$(realpath -m "${1:?build.sh <out.dll>}"); K=${KIT:?set KIT to your MSVC + SDK folder}; I=$K/Include/${SDK:-10.0.26100.0}; B=${LLVM:-/usr/lib/llvm-18/bin}
cd "$(dirname "$(realpath "$0")")"; T=$(mktemp -d)
for f in EmoteHost EmoteWheel; do
  $B/clang-cl --target=x86_64-pc-windows-msvc /nologo /std:c++20 /O2 /MT /EHsc /GS- /DNDEBUG -D_ALLOW_COMPILER_AND_STL_VERSION_MISMATCH -fms-compatibility-version=19.44 -Wno-everything \
    -imsvc $K/include -imsvc $I/ucrt -imsvc $I/shared -imsvc $I/um /c $f.cpp /Fo$T/$f.obj
done
$B/llvm-rc /nologo /no-preprocess /fo $T/v.res version.rc
$B/lld-link /nologo /dll /out:"$O" $T/EmoteHost.obj $T/EmoteWheel.obj $T/v.res /libpath:$K/lib /opt:ref,icf /debug:none /dynamicbase /nxcompat \
  kernel32.lib user32.lib gdi32.lib winmm.lib ole32.lib uuid.lib advapi32.lib shell32.lib libcmt.lib libcpmt.lib libvcruntime.lib libucrt.lib oldnames.lib
rm -rf $T
