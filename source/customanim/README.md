# CustomAnim source

This builds `CustomAnim.asi`, the animation player inside mimis-emotes.asi.

The original C++ was lost, so this was rebuilt from the released file. It is assembly, with labels, strings and number values filled in. It is not the original source text.

`build.sh` makes the exact same file as the released one and stops with an error if even one byte is different:

    sha256 9f0947e3a83663c7c9d0c1dc9b7789b02cb04b92f9253dd0db917a74d7b33aaf

## Build

Ubuntu 24.04, or WSL with Ubuntu 24.04 on Windows:

    sudo apt install g++-mingw-w64-x86-64-win32
    bash build.sh

The file ends up in `build/CustomAnim.asi`. Another compiler version can still build it, but the file will not be identical, because the compiler's own library code is part of it.

## Editing

After changing `customanim.s` on purpose, build with:

    ALLOW_CHANGES=1 bash build.sh

Careful: `onefile.inc`, `movemote.inc` and `crowd.inc` look for code and data at fixed places inside CustomAnim.asi (for example +0x6DB0 and +0x51388). If an edit moves those, the numbers there have to be updated too.

## Finding things

Every function starts with a `# ----` line.

| name | what it does |
| --- | --- |
| `CustomAnim_Play`, `CustomAnim_Stop`, `CustomAnim_State` | what the emote mod calls |
| `vise_plugin_init`, `vise_plugin_shutdown` | start and stop |
| `play_file` | loads and starts one .ewan |
| `ewan_fit` | fits a dance to the player's skeleton |
| `ewan_sample` | works out the pose for one moment of the dance |
| `fn_xxxx` | not named yet, the number is its place in the file |
