// wheelfall.h: what wheel-state.txt from the last game means for this start
#pragma once
#include <cstdio>
#include <cstring>
namespace wheelfall {
struct Next { int falls; bool fell, off, proven; };                      // falls: in a row so far. off: leave our wheel out this once. proven: it opened and closed fine before
inline Next next(const char* text) {
    char st[16] = ""; int n = 0; if (sscanf(text, "%d %15s", &n, st) < 1 || n < 0 || n > 3) n = 0;
    Next r = {n, false, false, !strcmp(st, "good")}; if (r.proven) { r.falls = 0; return r; }
    if (!strcmp(st, "loading") || !strcmp(st, "opening")) { r.fell = true; if (++r.falls >= 3) { r.off = true; r.falls = 0; } }
    return r;
}
}
