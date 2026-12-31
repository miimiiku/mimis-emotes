// servezmt.inc - gives the game our edited wheel view files. Plain Win32, no VISE, no other files needed (servezmt_table.inc comes from build_ui.py).
// Hook: 0x9DF920(ctx, void** out, const u8* raw, u32 size, name, info), the one place every raw streamed metadata file passes (RBF0 and PSIN).
//   (0x9DFD80 is too late: only PSIN files reach it, the wheel files are RBF0.)
// Match = exact original size + FNV-1a 64 of all original bytes. Anything else, or anything wrong with our files, goes through untouched.
// Memory: the RBF0 branch reads `raw` through a "memory:" stream with the own-buffer flag 0, builds a tree of copies, builds the objects, closes both.
//   It never stores raw/size in info (+0x20/+0x28 get those only in the PSIN branch), so unload never frees our buffer and the game still frees its own.
//   Our buffers therefore stay allocated until the process ends, also after serve_stop.
// Use: serve_start(EmoteHost_Game(), "ui/", one::read, logfn, EmoteHost_Hook) at the start; without the last one it puts its own jump in. Again later is fine.
//   The folder holds either the tab-only hud_quick_select_host.zmt (ui_stage1) or the full three files (ui); both are recognised.
//   serve_hits(i) = how many times file i was swapped: 0 host, 1 enter, 2 exit.
#pragma once
#include <windows.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <atomic>
#include <string>
#include "gamemap.h"
namespace servezmt {
struct File { const wchar_t* name; uint32_t key, size; uint64_t hash; uint32_t nsize; uint64_t nhash; uint32_t tsize; uint64_t thash; };   // n = full file, t = tab only (stage 1)
static const File kFiles[] = {
#include "servezmt_table.inc"
};
enum { N = sizeof kFiles / sizeof *kFiles };
static const uint32_t& RVA = AT(0x9DF920);
enum Result { OK = 0, ALREADY = 1, NOT_READY = 2, BAD_FILE = 3, BAD_CODE = 4, NO_MEMORY = 5 };
typedef void (*LogFn)(const char*);
typedef void* (__fastcall* LoadFn)(void* ctx, void** out, const uint8_t* raw, uint32_t size, void* name, void* info);
typedef int (*HostHook)(uint32_t rva, const uint8_t* want, uint32_t steal, void* to, void** tramp);   // EmoteHost_Hook
static const uint8_t kCode[] = {0x41,0x56,0x56,0x57,0x53,0x48,0x81,0xEC,0x38,0x01,0x00,0x00,0x41,0x81,0x38,0x50,0x53,0x49,0x4E};
static uint8_t* g_new[N]; static uint32_t g_len[N]; static std::atomic<uint32_t> g_hit[N]; static LoadFn g_orig; static uint8_t* g_at; static LogFn g_log; static std::atomic<bool> g_on{false}; static bool g_host;
inline uint64_t fnv(const uint8_t* p, size_t n) { uint64_t h = 0xcbf29ce484222325ull; for (size_t i = 0; i < n; ++i) h = (h ^ p[i]) * 0x100000001b3ull; return h; }
inline void say(const char* f, const wchar_t* w, uint32_t a, uint32_t b) { if (!g_log) return; char t[300]; snprintf(t, sizeof t, f, w, a, b); g_log(t); }
static void* __fastcall detour(void* ctx, void** out, const uint8_t* raw, uint32_t size, void* name, void* info) {
    if (g_on.load(std::memory_order_acquire) && raw) for (int i = 0; i < N; ++i)
        if (g_new[i] && size == kFiles[i].size && *reinterpret_cast<const uint32_t*>(raw) == 0x30464252 && fnv(raw, size) == kFiles[i].hash) {
            raw = g_new[i]; size = g_len[i]; if (!g_hit[i]++) say("view file %ls: ours given to the game (%u -> %u bytes)", kFiles[i].name, kFiles[i].size, size); break;
        }
    return g_orig(ctx, out, raw, size, name, info);
}
inline bool readable(const uint8_t* p, size_t n) {
    MEMORY_BASIC_INFORMATION m; const DWORD bad = PAGE_NOACCESS | PAGE_GUARD;
    return VirtualQuery(p, &m, sizeof m) && m.State == MEM_COMMIT && !(m.Protect & bad) && p + n <= static_cast<uint8_t*>(m.BaseAddress) + m.RegionSize;
}
inline bool swap8(uint8_t* at, const uint8_t* five) {                 // the function starts on 16 bytes, so 5 bytes change in one aligned write
    DWORD old; if (!VirtualProtect(at, 8, PAGE_EXECUTE_READWRITE, &old)) return false;
    LONG64 v; memcpy(&v, at, 8); memcpy(&v, five, 5); InterlockedExchange64(reinterpret_cast<volatile LONG64*>(at), v);
    VirtualProtect(at, 8, old, &old); FlushInstructionCache(GetCurrentProcess(), at, 8); return true;
}
typedef bool (*ReadFn)(const std::string& name, std::string& out);      // where our files come from
inline Result serve_start(uint8_t* game, const char* dir, ReadFn get, LogFn log, HostHook host = nullptr) {
    g_log = log; if (g_at) { if (g_on) return ALREADY; if (g_host) { g_on = true; return OK; } }
    uint8_t* at = game + RVA; if (!game || !RVA || !readable(at, sizeof kCode)) return NOT_READY;
    for (int i = 0; i < N; ++i) {                                      // file 0 (the view) must be exactly right or nothing is swapped; the two animations only go with the full view
        if (g_new[i]) continue; if (i && g_len[0] != kFiles[0].nsize) break;
        const File& k = kFiles[i]; std::string p = dir, s; for (const wchar_t* c = k.name; *c; ++c) p += char(*c); uint8_t* b = nullptr; uint32_t n = 0; bool ok = false;
        if (get(p, s) && !s.empty() && (s.size() == k.nsize || s.size() == k.tsize)) { n = uint32_t(s.size()); b = static_cast<uint8_t*>(VirtualAlloc(nullptr, n + 64, MEM_COMMIT | MEM_RESERVE, PAGE_READWRITE)); }
        if (b) { memcpy(b, s.data(), n); ok = fnv(b, n) == (n == k.nsize ? k.nhash : k.thash); }
        if (!ok) { if (b) VirtualFree(b, 0, MEM_RELEASE); say("view file %ls is missing or changed (want %u bytes, got %u): the game keeps its own", k.name, k.nsize, uint32_t(s.size())); if (i) continue; return BAD_FILE; }
        DWORD o; VirtualProtect(b, n + 64, PAGE_READONLY, &o); g_len[i] = n; g_new[i] = b;
    }
    if (!g_at && !gm::same(RVA, kCode, sizeof kCode) && !(host && gm::sure(RVA))) { say("view files: game code at %ls+%X is not the expected one (first byte %02X): stock wheel stays", L"game", RVA, at[0]); return BAD_CODE; }
    if (host) { g_on = true; if (g_host || host(RVA, kCode, 5, reinterpret_cast<void*>(&detour), reinterpret_cast<void**>(&g_orig))) { g_host = true; g_at = at; return OK; } g_on = false; return BAD_CODE; }
    if (!g_orig) {
        uint8_t* s = nullptr; SYSTEM_INFO si; GetSystemInfo(&si); const uintptr_t g = si.dwAllocationGranularity, a = reinterpret_cast<uintptr_t>(at) & ~(g - 1);
        for (uintptr_t d = g; d < 0x70000000 && !s; d += g) { if (a > d) s = static_cast<uint8_t*>(VirtualAlloc(reinterpret_cast<void*>(a - d), 64, MEM_COMMIT | MEM_RESERVE, PAGE_READWRITE)); if (!s) s = static_cast<uint8_t*>(VirtualAlloc(reinterpret_cast<void*>(a + d), 64, MEM_COMMIT | MEM_RESERVE, PAGE_READWRITE)); }
        if (!s) return NO_MEMORY;
        const uint8_t j[6] = {0xFF, 0x25, 0, 0, 0, 0}; void* to = reinterpret_cast<void*>(&detour); uint8_t* back = at + 5;
        memcpy(s, j, 6); memcpy(s + 6, &to, 8);                        // +0: to the detour
        memcpy(s + 16, kCode, 5); memcpy(s + 21, j, 6); memcpy(s + 27, &back, 8);   // +16: the 5 taken bytes (four pushes), then back
        DWORD o; if (!VirtualProtect(s, 64, PAGE_EXECUTE_READ, &o)) return NO_MEMORY; FlushInstructionCache(GetCurrentProcess(), s, 64); g_orig = reinterpret_cast<LoadFn>(s + 16);
    }
    uint8_t p[5] = {0xE9}; const int32_t rel = int32_t(reinterpret_cast<uint8_t*>(g_orig) - 16 - (at + 5)); memcpy(p + 1, &rel, 4);
    g_on = true; if (!swap8(at, p)) { g_on = false; return NO_MEMORY; } g_at = at; return OK;
}
inline void serve_stop() {                                             // the relay page and our buffers stay: a load may still be inside them
    if (!g_at) return; g_on = false; if (g_host) return;            // the host owns the jump; we only pass through
    const int32_t rel = int32_t(reinterpret_cast<uint8_t*>(g_orig) - 16 - (g_at + 5)); int32_t now; memcpy(&now, g_at + 1, 4);
    if (g_at[0] == 0xE9 && now == rel) { swap8(g_at, kCode); g_at = nullptr; }     // someone hooked on top of us: leave it, we just pass through
}
inline uint32_t serve_hits(int i) { return i >= 0 && i < N ? g_hit[i].load() : 0; }
}
