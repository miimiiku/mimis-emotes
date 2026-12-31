# Building mimi's emotes

One script builds any version and checks that it is byte for byte the released file.

## Read this first

- **1.2.1, 1.2.0 and 1.1.1**: `source/`, `versions/1.2.0/source` and `versions/1.1.1/source` are the original source.
- **1.0 and 1.1.0**: the original source was lost. `versions/1.0/source` and `versions/1.1.0/source` were rebuilt later from the released files. A match means the code does the same thing as the release. It does not mean the text of the source is what was there back then.
- **customanim.asi** (the animation player, the same file in all versions): the original C++ was lost too. `source/customanim/customanim.s` was rebuilt from the released file. It is assembly, not the original source, and it includes the compiler's own library code.
- **Songs, dances, models, props and the edited game menu files (`ui/`)** are not in this repo, they are big or belong to other people. The script takes them out of the released file you give it. So the whole-file check proves the code and the packing. It does not show where those files come from.
- **Byte tables**: `gamemap_table.inc` and the short hex lists hold small pieces of the game's own code. The mod only compares them with the running game to find places in it.

## What you need

Ubuntu 24.04, or WSL with Ubuntu 24.04 on Windows. About 4 GB free.

    sudo apt update
    sudo apt install git unzip clang-18 clang-tools-18 lld-18 llvm-18 g++-mingw-w64-x86-64-win32 python3-venv
    python3 -m venv .venv
    .venv/bin/pip install -r requirements.txt

For the DLL you also need Visual Studio 2022 with **MSVC 14.44.35207** and **Windows SDK 10.0.26100.0** (both are in the Visual Studio Installer). Copy the needed files into `kit/` (run in WSL):

    bash kit.sh

They belong to Microsoft. Don't upload them. `kit.sh` warns you if your libs are not the same as the ones used for the release.

## Build and check

Get `mimis-emotes.asi` of that version from Releases, then:

    bash build.sh 1.2.1 path/to/mimis-emotes.asi

Same for `1.0`, `1.1.0`, `1.1.1` and `1.2.0`. It says SAME or DIFFERENT for each file, and stops with an error if anything is different. The files land in `out/<version>/`.

- Without the released file it builds and checks only the DLL (`one.dll`) and `customanim.asi`.
- No Visual Studio? `PACK_ONLY=1 bash build.sh 1.2.1 path/to/mimis-emotes.asi` checks the player and the packing. The DLL then comes out of the released file and is **not** checked.

## sha256

| version | file | sha256 |
| --- | --- | --- |
| 1.0 | DLL | `eea61591e4d8d4977e209053196f470ea1768db061fbf2adf4ac42bc6f0aee63` |
| 1.0 | mimis-emotes.asi | `02dd9ee8a76a684f251de2b688d1c0c4f1075edbe16ac01cfa262369a6b9cae8` |
| 1.1.0 | DLL | `cebaf000ab8158b9c624c99ae0f5e7f4209c3e9b3f32b366e03f7c8e4ef68d6c` |
| 1.1.0 | mimis-emotes.asi | `33370f55afe068113a4293ae4f5ca7ce43b27c9ce3f961939947ca6d815215b8` |
| 1.1.1 | DLL | `8d620d616ba83a2c7c4ebbf8b7c9c68e6c3a0a5f276fd2463362b914b223009f` |
| 1.1.1 | mimis-emotes.asi | `f7538b3ac501eed32a49eb97a251755d6fd77d52c7cae00701aa39fa8402ff16` |
| 1.2.0 | DLL | `38080c4fe337f9a460d603687f23a52580aa46514d96e0d20e6efdc49304fbf7` |
| 1.2.0 | mimis-emotes.asi | `76fea96b233b3f2c2e6f20499c3f7d77968420707b0864643f9e188902430f14` |
| 1.2.1 | DLL | `f3af6e28f1d654c03a24f6ce009db93156012fc4bed875d769d260ece73adb66` |
| 1.2.1 | mimis-emotes.asi | `f4a43e59a6a91a2fbfdd9742146670cdeee6e887a0eb6679eb341a3c72efacc2` |
| all | customanim.asi | `9f0947e3a83663c7c9d0c1dc9b7789b02cb04b92f9253dd0db917a74d7b33aaf` |

## If it is not the same

- **DLL**: 18.1.3 was used. clang 18.1.3 to 18.1.8 give the same file, other versions do not. Another MSVC or SDK can give other bytes too, `kit.sh` warns about that. The script already sets the DLL's inside name (`one.dll`) and link time to those of the release.
- **mimis-emotes.asi**: the release was packed with zlib-ng 2.3.3. Normal zlib, and older zlib-ng, make a file that is a bit different. `repack.py` uses the right one.
- **customanim.asi**: needs the mingw compiler of Ubuntu 24.04 (13.2.0).

## What is where

| | |
| --- | --- |
| `build.sh` | builds and checks a version |
| `kit.sh` | collects the Microsoft files from your PC |
| `unpack.py` | takes a released file apart |
| `repack.py` | runs `source/pack.py` with zlib-ng |
| `source/` | 1.2.1, plus the packer used for all versions |
| `source/customanim/` | the animation player |
| `versions/` | 1.0, 1.1.0, 1.1.1 and 1.2.0 |
