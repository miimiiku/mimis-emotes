# CustomAnim recovery

This folder contains buildable C++ source for inspecting and sampling the EWAN clips used by Mimi’s Emotes. It does not require CustomAnim, VISE, the game, or any bundled clips. The original CustomAnim source has not been located. This project does not produce a game-loadable ASI.

## Build and run

Install Visual Studio 2022 with Desktop development with C++. Run these commands from this folder.

```bat
build.cmd
out\ewan-check.exe "path\to\your\anims"
```

The checker accepts a single EWAN file or a directory. It checks the clip structure and samples each bone’s quaternion at the midpoint. The current build accepted all 160 local clips. The tool reads the clips and prints metadata without changing them.

`crowdcore.h` and `crowdbeast.h` are the existing headers in the parent source folder. They contain the existing offline parser, skeleton fitting, interpolation, and pose calculation. `ewan-check.cpp` drives the clip-reading and sampling code.

## Verified original binary

The 326,144-byte backup of CustomAnim.asi matches the 1.1.1 payload at `customanim/customanim.asi`.

SHA256 `9F0947E3A83663C7C9D0C1DC9B7789B02CB04B92F9253DD0DB917A74D7B33AAF`.

The PE header declares no debug directory and no COFF symbol table. Its five exports are listed below. These RVAs are for identification and inspection of this particular binary.

| Export | RVA |
|---|---|
| CustomAnim_Play | 0x6390 |
| CustomAnim_State | 0x4070 |
| CustomAnim_Stop | 0x5580 |
| vise_plugin_init | 0x4100 |
| vise_plugin_shutdown | 0x5700 |

The wheel's source passes a UTF-16 name and an integer to Play. It calls Stop and State with no arguments. The wheel treats State 1 as active and State -1 as a refusal. Disassembly confirms the EWAN magic and version 1 check in the original file loader.

Mimi’s Emotes 1.1.1 depends on more than these exports. Its `onefile.inc` redirects file reads to the packed clips, and `movemote.inc` and `crowd.inc` check the original binary’s internal instructions and access runtime data and hook pointers. A replacement needs a game-side pose integration and coordinated changes to those callers before it can be tested as part of Mimi’s Emotes.
