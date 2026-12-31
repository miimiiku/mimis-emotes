// EmoteHost.cpp: the start of mimis-emotes.asi, one file with everything in it, for GTA VI.
// The launcher loads it from its "mods" folder before the game starts. It opens the pack at its own end (onefile.inc), waits for the game,
// finds its way around in it by its code (gamemap.inc), hooks the script interpreter for a tick, calls natives directly, and starts the animation player and the wheel (EmoteWheel.cpp).
#include <windows.h>
#include <tlhelp32.h>
#include <intrin.h>
#include <atomic>
#include <cstdarg>
#include <cstdio>
#include <cstring>
#include <string>
#include <vector>
#include "vise.h"
#include "gamemap.inc"
#include "servezmt.inc"
#include "onefile.inc"
vise_status_t VISE_CALL wheel_start(const vise_host_api_v1*, vise_plugin_info_v1*, HMODULE);      // EmoteWheel.cpp
HMODULE g_one_me = nullptr;
typedef unsigned char u8; typedef uint32_t u32; typedef uint64_t u64;
extern "C" __declspec(dllexport) int EmoteHost_Hook(u32 rva, const u8* want, u32 steal, void* to, void** tramp);
extern "C" { void sr_r4(); void sr_fail(); }                              // saferead.inc, in the other half
namespace {
static const u32 &R_TICK = AT(0x3DE2550), &R_CHECK = AT(0xA54D90);
u8* G = nullptr; HMODULE g_me; bool g_loud = false; HANDLE g_log = INVALID_HANDLE_VALUE; CRITICAL_SECTION g_logcs;
std::atomic<bool> g_dead{false};

void say(const char* f, ...) {
    char b[1100]; SYSTEMTIME t; GetLocalTime(&t);
    int n = snprintf(b, sizeof b, "%02d:%02d:%02d.%03d ", t.wHour, t.wMinute, t.wSecond, t.wMilliseconds);
    va_list a; va_start(a, f); int k = vsnprintf(b + n, sizeof b - n - 2, f, a); va_end(a);
    if (k < 0) return;
    n += k > int(sizeof b) - n - 3 ? int(sizeof b) - n - 3 : k; b[n++] = '\r'; b[n++] = '\n';
    EnterCriticalSection(&g_logcs); DWORD w; if (g_log != INVALID_HANDLE_VALUE) WriteFile(g_log, b, DWORD(n), &w, nullptr); LeaveCriticalSection(&g_logcs);
}
#define more(...) (g_loud ? say(__VA_ARGS__) : void())                  // only with log=1 in settings.ini
void hello() {                                                          // the one line in the console; everything else goes to log.txt
    static const char t[] = "\r\nthanks for using my mod - mimi :)  v1.2.1\r\n\r\n"; DWORD w = 0;
    HANDLE h = CreateFileW(L"CONOUT$", GENERIC_READ | GENERIC_WRITE, FILE_SHARE_READ | FILE_SHARE_WRITE, nullptr, OPEN_EXISTING, 0, nullptr);
    if (h != INVALID_HANDLE_VALUE) { WriteFile(h, t, sizeof t - 1, &w, nullptr); CloseHandle(h); return; }
    h = GetStdHandle(STD_OUTPUT_HANDLE); if (h && h != INVALID_HANDLE_VALUE) WriteFile(h, t, sizeof t - 1, &w, nullptr);      // no window: the launcher may collect the text
}
bool rd(const void* p, void* o, size_t n) {                             // copies only from memory that can be read
    for (u64 a = u64(p), e = a + n; a < e;) {
        MEMORY_BASIC_INFORMATION m; if (!VirtualQuery(reinterpret_cast<void*>(a), &m, sizeof m) || m.State != MEM_COMMIT || (m.Protect & (PAGE_NOACCESS | PAGE_GUARD))) return false;
        a = u64(m.BaseAddress) + m.RegionSize;
    }
    memcpy(o, p, n); return true;
}

bool vise_loaded() { return GetModuleHandleW(L"vise_core.dll") != nullptr; }

// ---------------------------------------------------------------- natives
struct Nat { const char* name; u64 hash; u32 rva; u8 head[12]; bool ok; };
#define H1 {0x56,0x48,0x83,0xEC,0x30,0x83,0x79,0x10,0,0x48,0x89,0xCE}
#define H2 {0x56,0x57,0x48,0x83,0xEC,0x38,0x83,0x79,0x10,0,0x48,0x89}
#define H3 {0x56,0x57,0x48,0x83,0xEC,0x28,0x83,0x79,0x10,0,0x48,0x89}
Nat g_nat[] = {
    {"PLAYER::PLAYER_PED_ID", 0x6471F11FF69D8A77, 0x04504480, {0x56,0x57,0x53,0x48,0x83,0xEC,0x30,0x83,0x79,0x10,0,0x48}, false},
    {"PED::IS_PED_ON_FOOT", 0x4C80A64DFE011982, 0x04BD1280, H1, false},
    {"PED::IS_PED_DEAD_OR_DYING", 0x7736AFC7CCE82124, 0x04BD0030, H2, false},
    {"PED::IS_PED_RAGDOLL", 0xA7E3A4AAB81B1688, 0x04BD1410, H2, false},
    {"ENTITY::IS_ENTITY_IN_AIR", 0xB68DFF497791C813, 0x03C0DED0, H2, false},
    {"ENTITY::GET_ENTITY_SPEED", 0x5ACC207E04945AEF, 0x03C0A900, H2, false},
    {"PED::IS_PED_GETTING_INTO_A_VEHICLE", 0xA8DDB87144F9D4D4, 0x04BF5B70, H1, false},
    {"PED::IS_PED_FALLING", 0x0E3B205C046D5EFD, 0x04BD0500, H1, false},
    {"PED::IS_PED_SWIMMING", 0xED6A4B3D621CD89C, 0x04BD1AB0, H1, false},
    {"PED::IS_PED_CLIMBING", 0xB74019DCAC1734B0, 0x04BCFF40, H1, false},
    {"PED::IS_PED_IN_PARACHUTE_FREE_FALL", 0xF0E3EDFF82317425, 0x04BD0BF0, H1, false},
    {"PAD::DISABLE_CONTROL_ACTION", 0xF863094301664992, 0x04BC94F0, H3, false},
    {"TASK::CLEAR_PED_TASKS", 0xE9500D321E10C3ED, 0x044BD630, H2, false},
    {"TASK::TASK_START_SCENARIO_IN_PLACE_HASH", 0xEDD6EAB0ADB4ABC9, 0x044C85F0, {0x56,0x57,0x48,0x83,0xEC,0x58,0x83,0x79,0x10,0,0x48,0x89}, false},
    {"PED::IS_PED_USING_ANY_SCENARIO", 0x7F07AEBCA854B5CF, 0x0445FC30, H2, false},
};
struct NativeCtx { u64* args; u64* ret; u32 nargs, nret; };
int check_natives(bool tell, bool loose = false) {                     // loose: whatever stands at their start, as long as their own number is in them
    int ok = 0; static u8 b[0x400];
    for (Nat& n : g_nat) {
        n.ok = false;
        if (!n.rva || !rd(G + n.rva, b, sizeof b) || (!loose && memcmp(b, n.head, 12) && !gm::jump_here(b))) { if (tell) say("native check failed: %s", n.name); continue; }      // a jump of another mod at its start is fine, we only call it
        for (size_t i = 12; i + 8 <= sizeof b && !n.ok; ++i) n.ok = !memcmp(b + i, &n.hash, 8);   // every handler carries its own hash
        if (n.ok) ++ok; else if (tell) say("native check failed: %s", n.name);
    }
    return ok;
}

// Other natives, by hash: every handler holds its own hash as a constant (48/49 B8+r imm64), so one walk through the code finds them.
// The 15 above are looked up the same way as a test: those that turn up must be where we have them, or nothing is added.
struct More { u64 hash; u32 rva; int hits; }; More g_more[64]; std::atomic<int> g_nm{0};
u32 handler_start(const u8* page, size_t at, u32 base) {               // the start before `at`: 56 [57|53..] 48 83 EC xx 83 79 10 00, 16-aligned
    for (size_t s = at & ~size_t(15), k = 0; k < 0x40; ++k, s -= 16) {
        if (s + 24 <= at) { const u8* b = page + s; size_t i = 0; while (i < 9 && (b[i] == 0x55 || b[i] == 0x53 || b[i] == 0x56 || b[i] == 0x57 || (b[i] == 0x41 && b[i + 1] >= 0x54 && b[i + 1] <= 0x57 && ++i))) ++i;
            const size_t sub = b[i] == 0x48 && b[i + 1] == 0x83 && b[i + 2] == 0xEC ? 4 : b[i] == 0x48 && b[i + 1] == 0x81 && b[i + 2] == 0xEC ? 7 : 0;
            if (i && sub && b[i + sub] == 0x83 && b[i + sub + 1] == 0x79 && b[i + sub + 2] == 0x10 && !b[i + sub + 3]) return base + u32(s);
            if (s >= 2 && b[-1] == 0xCC && (b[-2] == 0xCC || b[-2] == 0xC3)) {                    // a function starts here: ours with another mod's jump on it, or another one
                if (b[0] == 0xE9 || (b[0] == 0xFF && b[1] == 0x25) || (b[0] == 0x48 && b[1] == 0xB8)) for (size_t j = 5; j < 20; ++j) if (b[j] == 0x83 && b[j + 1] == 0x79 && b[j + 2] == 0x10 && !b[j + 3]) return base + u32(s);
                return 0; } }
        if (s < 16) break;
    }
    return 0;
}
void walk_natives(More* m, int c) {
    MEMORY_BASIC_INFORMATION r;
    for (u64 a = u64(G), e = a + gm::g_size; a < e && VirtualQuery(reinterpret_cast<void*>(a), &r, sizeof r); a = u64(r.BaseAddress) + r.RegionSize) {
        if (r.State != MEM_COMMIT || !(r.Protect & 0xF0) || (r.Protect & PAGE_GUARD)) continue;      // code only
        const u8* p = static_cast<const u8*>(r.BaseAddress); const u64 end = u64(r.BaseAddress) + r.RegionSize < e ? r.RegionSize : e - u64(r.BaseAddress); const u32 base = u32(u64(p) - u64(G));
        for (size_t i = 0; i + 10 <= end; ++i) if ((p[i] == 0x48 || p[i] == 0x49) && (p[i + 1] & 0xF8) == 0xB8) { u64 v; memcpy(&v, p + i + 2, 8);
            for (int k = 0; k < c; ++k) if (m[k].hash == v) { const u32 s = handler_start(p, i, base); if (s && s != m[k].rva) { m[k].rva = s; ++m[k].hits; } } }
    }
}
int add_natives(const u64* h, int n) {
    static More m[80]; int c = 0; const int known = int(sizeof g_nat / sizeof *g_nat); if (n < 1 || n > 60 || g_nm) return 0;
    for (const Nat& k : g_nat) m[c++] = {k.hash, 0, 0}; for (int i = 0; i < n; ++i) m[c++] = {h[i], 0, 0};
    const double t0 = double(GetTickCount64()); walk_natives(m, c);
    int right = 0; for (int i = 0; i < known; ++i) { if (m[i].hits == 1 && m[i].rva == g_nat[i].rva) { ++right; continue; }
        say("looking up natives: %s came out at +%08X (%d places), known is +%08X", g_nat[i].name, m[i].rva, m[i].hits, g_nat[i].rva); if (m[i].hits == 1) right = -100; }
    if (right < known / 2) { say("looking up natives does not work here, none are added"); return 0; }
    int ok = 0; for (int i = known; i < c; ++i) { if (m[i].hits == 1) { g_more[ok++] = m[i]; more("native %016llX at +%08X", (unsigned long long)m[i].hash, m[i].rva); } else say("native %016llX not found (%d places)", (unsigned long long)m[i].hash, m[i].hits); }
    g_nm = ok; more("looked up %d natives in %.0f ms, %d of the %d known ones came out right", ok, double(GetTickCount64()) - t0, right, known); return ok;
}

// ---------------------------------------------------------------- hooks
u8* g_pool = nullptr; size_t g_used = 0; const size_t POOL = 0x10000; CRITICAL_SECTION g_hookcs;
bool pool() {
    if (g_pool) return true;
    for (u64 d = 0x10000; d < 0x70000000ull; d += 0x10000) for (int up = 1; up >= 0; --up) {
        const u64 a = (up ? ((u64(G) + gm::g_size + 0xFFFF) & ~0xFFFFull) + d : u64(G) - d - POOL) & ~0xFFFFull;
        MEMORY_BASIC_INFORMATION m;
        if (!VirtualQuery(reinterpret_cast<void*>(a), &m, sizeof m) || m.State != MEM_FREE || m.RegionSize < POOL) continue;
        if ((g_pool = static_cast<u8*>(VirtualAlloc(reinterpret_cast<void*>(a), POOL, MEM_RESERVE | MEM_COMMIT, PAGE_EXECUTE_READWRITE)))) return true;
    }
    return false;
}
// ---- VISE in the same game. Four of our places are also VISE's (the script tick, two of the Settings page, and the file list for its vise-vfs plugin). VISE looks
// at the first 16 or 19 bytes there, swaps them for a jump and comes back right behind them. So with VISE around we leave those bytes alone and sit right behind
// them: the few registers the game had put away by then are put back and our function starts as if it had been called. VISE may come before us, after us or leave again.
struct Behind { u32 rva; u8 n; u8 head[19]; u8 steal; u8 next[10]; u8 rip; u8 npre; u8 pre[3]; u32 frame; u8 npop; u8 pop[12]; };      // n: VISE's part. rip: where in next a 4 byte distance sits (0 = none). pre, frame, pop: how to get back to the start
const Behind g_behind[] = {
    {0x03DE2550, 19, {0x41,0x57,0x41,0x56,0x41,0x55,0x41,0x54,0x56,0x57,0x55,0x53,0x48,0x81,0xEC,0xD8,0x04,0,0}, 9, {0xC5,0xF9,0x7F,0xB4,0x24,0xC0,0x04,0,0}, 0, 0, {}, 0x4D8, 12, {0x5B,0x5D,0x5F,0x5E,0x41,0x5C,0x41,0x5D,0x41,0x5E,0x41,0x5F}},
    {0x0258E220, 16, {0x41,0x57,0x41,0x56,0x41,0x55,0x41,0x54,0x56,0x57,0x55,0x53,0x48,0x83,0xEC,0x48}, 10, {0x49,0x89,0xCE,0x48,0x8B,0x0D,0xF6,0x68,0x34,0x07}, 6, 0, {}, 0x48, 12, {0x5B,0x5D,0x5F,0x5E,0x41,0x5C,0x41,0x5D,0x41,0x5E,0x41,0x5F}},
    {0x0239E0A0, 19, {0x41,0x56,0x56,0x57,0x53,0x48,0x83,0xEC,0x28,0x48,0x89,0xCF,0x48,0x8B,0x89,0x20,0x02,0,0}, 10, {0x48,0x89,0xD6,0x44,0x8B,0x87,0x1C,0x02,0,0}, 0, 3, {0x48,0x89,0xF9}, 0x28, 5, {0x5B,0x5F,0x5E,0x41,0x5E}},
    {0x023A7A20, 19, {0x41,0x57,0x41,0x56,0x41,0x55,0x41,0x54,0x56,0x57,0x55,0x53,0x48,0x81,0xEC,0x38,0x07,0,0}, 7, {0x48,0x8D,0x59,0x10,0x48,0x89,0xD7}, 0, 0, {}, 0x738, 12, {0x5B,0x5D,0x5F,0x5E,0x41,0x5C,0x41,0x5D,0x41,0x5E,0x41,0x5F}},
};
const Behind* behind(u32 rva) { const u32 k = gm::known(rva); for (const Behind& b : g_behind) if (b.rva == k) return &b; return nullptr; }
// Is VISE in this game, or about to be? It comes in as a xinput1_4.dll next to the launcher, sometimes only once a controller is looked for, and that brings vise_core.dll from
// the same folder. So the file lying there counts too: sitting behind its places works just as well when it never turns up.
bool vise() {
    static std::atomic<bool> yes{false}; static std::atomic<int> looked{0}; if (yes) return true; if (vise_loaded()) return yes = true; if (looked == 2) return false;
    const auto lies = [](std::wstring d) { d = d.substr(0, d.find_last_of(L"\\/") + 1) + L"vise_core.dll"; const DWORD a = GetFileAttributesW(d.c_str()); return a != INVALID_FILE_ATTRIBUTES && !(a & FILE_ATTRIBUTE_DIRECTORY); };
    const auto of = [](HMODULE m) { std::vector<wchar_t> p(4096); const DWORD n = GetModuleFileNameW(m, p.data(), 4095); return std::wstring(p.data(), n < 4095 ? n : 0); };
    if (!looked) { looked = 1; if (lies(of(nullptr)) || (!one::g_root.empty() && lies(one::g_root))) return yes = true; }      // the launcher's folder, and the one that holds mods
    if (HMODULE x = GetModuleHandleW(L"xinput1_4.dll")) { looked = 2; const std::wstring p = of(x); if (!p.empty() && lies(p)) return yes = true; }      // Windows' own has no such neighbour
    return false;
}
// Does this code lead away right at its start? Then *to is where, and the result how many bytes the jump takes. 0: no.
u32 leads_away(const u8* f, u64* to) {
    u8 b[14]; if (!rd(f, b, 14)) return 0; u64 t = 0; u32 n = 0;
    if (b[0] == 0xE9) { int32_t r; memcpy(&r, b + 1, 4); t = u64(f) + 5 + int64_t(r); n = 5; } else if (b[0] == 0xFF && b[1] == 0x25) { int32_t r; memcpy(&r, b + 2, 4); if (!rd(f + 6 + r, &t, 8)) return 0; n = r ? 6 : 14; } else if ((b[0] & 0xFE) == 0x48 && (b[1] & 0xF8) == 0xB8 && (b[0] == 0x48 ? b[10] == 0xFF && b[11] == (0xE0 | (b[1] & 7)) : b[10] == 0x41 && b[11] == 0xFF && b[12] == (0xE0 | (b[1] & 7)))) { memcpy(&t, b + 2, 8); n = b[0] == 0x48 ? 12 : 13; }      // mov any register, address; jmp to it
    else if (b[0] == 0x48 && b[1] == 0xFF && b[2] == 0x25) { int32_t r; memcpy(&r, b + 3, 4); if (!rd(f + 7 + r, &t, 8)) return 0; n = r ? 7 : 15; } else if (b[0] == 0xEB) { t = u64(f) + 2 + int64_t(int8_t(b[1])); n = 2; }
    else if (b[0] == 0x68 && b[5] == 0xC7 && b[6] == 0x44 && b[7] == 0x24 && b[8] == 4 && b[13] == 0xC3) { u32 lo, hi; memcpy(&lo, b + 1, 4); memcpy(&hi, b + 9, 4); t = u64(hi) << 32 | lo; n = 14; } else return 0;
    MEMORY_BASIC_INFORMATION m; if (!t || !VirtualQuery(reinterpret_cast<void*>(t), &m, sizeof m) || m.State != MEM_COMMIT || !(m.Protect & 0xF0)) return 0; if (to) *to = t; return n;
}
bool next_ok(const Behind& h, const u8* b) { for (int i = 0; i < h.steal; ++i) if (b[i] != h.next[i] && !(gm::g_moved && h.rip && i >= h.rip && i < h.rip + 4)) return false; return true; }
// Is this the code we were made for? A jump of another mod at the start is fine as long as what follows is right.
bool same_code(const u8* g, u32 rva, const u8* want, u32 n) {
    u8 b[32]; if (!rva || n > 32 || !rd(g + rva, b, n)) return false; if (gm::fits(rva, b, want, n)) return true;
    const u32 k = leads_away(g + rva, nullptr); if (!k) return false;
    if (const Behind* h = vise() ? behind(rva) : nullptr) return !memcmp(want, h->head, n < h->n ? n : h->n) && rd(g + rva + h->n, b, h->steal) && (next_ok(*h, b) || b[0] == 0xE9);
    for (u32 i = k; i < n; ++i) if (b[i] != want[i] && b[i] != 0x90 && b[i] != 0xCC) return false; return true;
}
// How long is the instruction at p, and where in it is a 4 byte distance (0 = none)? Only what functions start with; 0 = not known, or a jump we do not move.
u32 op_length(const u8* p, u32* dist) {
    u32 i = 0; bool wide = false, small_ = false; *dist = 0; const auto modrm = [&](u32 imm) -> u32 { const u8 m = p[i++]; const u8 mod = m >> 6, rm = m & 7; if (mod != 3 && rm == 4) { const u8 s = p[i++]; if (!mod && (s & 7) == 5) i += 4; } if (!mod && rm == 5) { *dist = i; i += 4; } else if (mod == 1) ++i; else if (mod == 2) i += 4; return i + imm; };
    while (p[i] == 0x66 || p[i] == 0xF2 || p[i] == 0xF3) small_ |= p[i++] == 0x66; if ((p[i] & 0xF0) == 0x40) wide = (p[i++] & 8) != 0; const u8 o = p[i++]; const u32 imm = small_ ? 2 : 4;
    if ((o >= 0x50 && o <= 0x5F) || o == 0x90) return i; if (o == 0x68) return i + 4; if (o == 0x6A) return i + 1; if (o == 0xE8) { *dist = i; return i + 4; } if (o >= 0xB8 && o <= 0xBF) return i + (wide ? 8 : imm); if (o >= 0xB0 && o <= 0xB7) return i + 1;
    if (o < 0x40 && (o & 7) < 4) return modrm(0); if (o == 0x63 || (o >= 0x84 && o <= 0x8B) || o == 0x8D || (o >= 0xD0 && o <= 0xD3)) return modrm(0); if (o == 0x80 || o == 0x83 || o == 0xC0 || o == 0xC1 || o == 0xC6 || o == 0x6B) return modrm(1); if (o == 0x81 || o == 0xC7 || o == 0x69) return modrm(imm);
    if (o == 0xF6 || o == 0xF7) return modrm((p[i] >> 3 & 7) < 2 ? (o == 0xF6 ? 1 : imm) : 0); if (o == 0xFF && ((p[i] >> 3 & 7) < 3 || (p[i] >> 3 & 7) == 6)) return modrm(0);
    if (o == 0x0F) { const u8 q = p[i++]; if (q == 0x1F || q == 0x10 || q == 0x11 || q == 0x28 || q == 0x29 || q == 0x57 || q == 0x6E || q == 0x6F || q == 0x7E || q == 0x7F || q == 0xAF || q == 0xEF || q == 0xB6 || q == 0xB7 || q == 0xBE || q == 0xBF || (q >= 0x40 && q <= 0x4F) || (q >= 0x90 && q <= 0x9F)) return modrm(0); return 0; }
    if (o == 0xC5) { const u8 q = p[++i]; ++i; if (q == 0x10 || q == 0x11 || q == 0x28 || q == 0x29 || q == 0x57 || q == 0x6E || q == 0x6F || q == 0x7E || q == 0x7F || q == 0xEF) return modrm(0); }
    return 0;
}
// Code at f that is not what we know, though the place is right (gm::sure): ours goes first, and what stood there goes on from t. Whole instructions, at least 5 bytes; distances in them are set right. 0 = cannot be done.
u32 carry(const u8* f, u8* t) {
    u8 b[48]; if (!rd(f, b, sizeof b)) return 0; u32 n = 0; while (n < 5) { u32 d; const u32 l = op_length(b + n, &d); if (!l || n + l > 24) return 0; memcpy(t + n, b + n, l);
        if (d) { int32_t r; memcpy(&r, b + n + d, 4); const int64_t far_ = int64_t(r) + (f - t); if (far_ != int32_t(far_)) return 0; r = int32_t(far_); memcpy(t + n + d, &r, 4); } n += l; }
    return n;
}
// Writes 8 bytes of code. With VISE around it may be changing the protection of the same page in this very moment: then once more, and the page stays writable so we never lock it out.
bool write8(u8* f, u64 v) {
    for (int k = 0; k < 20; ++k) { DWORD old; if (!VirtualProtect(f, 8, PAGE_EXECUTE_READWRITE, &old)) return false;
        __try { if (u64(f) % 64 <= 56) InterlockedExchange64(reinterpret_cast<volatile LONG64*>(f), LONG64(v)); else memcpy(f, &v, 8); FlushInstructionCache(GetCurrentProcess(), f, 8); return true; } __except (EXCEPTION_EXECUTE_HANDLER) { Sleep(1); } }
    return false;
}
u8* far_jump(u8* o, u64 to) { const u8 j[6] = {0xFF, 0x25, 0, 0, 0, 0}; memcpy(o, j, 6); memcpy(o + 6, &to, 8); return o + 14; }
bool put_jump(u8* f, u8* s) { u64 v; if (!rd(f, &v, 8)) return false; const int32_t rel = int32_t(s - (f + 5)); u8* p = reinterpret_cast<u8*>(&v); p[0] = 0xE9; memcpy(p + 1, &rel, 4); return write8(f, v); }
// Ours in front of whatever is there now. Only for places that are certain.
int hook_over(u32 rva, void* to, void** tramp) {
    u8* f = G + rva; if (!pool() || g_used + 96 > POOL) return 0; u8* s = g_pool + g_used; u8* t = s + 16; u64 there = 0; far_jump(s, u64(to));
    if (leads_away(f, &there)) far_jump(t, there); else { const u32 n = carry(f, t); if (!n) return 0; far_jump(t + n, u64(f + n)); }
    g_used += 96; *tramp = t; if (!put_jump(f, s)) return 0; more("hook at +%08X goes before what somebody else put there", rva); return 1;
}
// The hook where somebody else may sit already. Lock is held. 1 = in, 0 = refused, -1 = nothing special here, the usual way will do.
int hook_beside(u32 rva, const u8* want, u32 steal, void* to, void** tramp) {
    u8* f = G + rva; const Behind* h = vise() ? behind(rva) : nullptr; u8 cur[32]; if (g_used + 96 > POOL) return 0;
    if (h) { u8* at = f + h->n; for (int k = 0; k < 5 && !same_code(G, rva, want, steal); ++k) Sleep(10);      /* VISE may be writing its jump right now */ if (!same_code(G, rva, want, steal) || !rd(at, cur, h->steal) || !next_ok(*h, cur) || !pool()) return gm::sure(rva) && leads_away(f, nullptr) ? hook_over(rva, to, tramp) : 0;
        u8* s = g_pool + g_used; g_used += 96; u8* o = s; memcpy(o, h->pre, h->npre); o += h->npre; *o++ = 0x48; *o++ = 0x81; *o++ = 0xC4; memcpy(o, &h->frame, 4); o += 4; memcpy(o, h->pop, h->npop); o += h->npop; far_jump(o, u64(to));
        u8* t = s + 48; o = t; memcpy(o, h->head, h->n); o += h->n; memcpy(o, cur, h->steal);
        if (h->rip) { int32_t d; memcpy(&d, cur + h->rip, 4); const int64_t far_ = int64_t(d) + (at - o); if (far_ != int32_t(far_)) return 0; d = int32_t(far_); memcpy(o + h->rip, &d, 4); }
        far_jump(o + h->steal, u64(at + h->steal)); *tramp = t; if (!put_jump(at, s)) return 0; more("hook at +%08X sits behind VISE's part", rva); return 1; }
    u64 there = 0; if (!rd(f, cur, steal) || gm::fits(rva, cur, want, steal)) return -1; if (!leads_away(f, &there) || !same_code(G, rva, want, steal) || !pool()) return gm::sure(rva) ? hook_over(rva, to, tramp) : 0;      // somebody else's jump: ours goes first and hands on to it
    u8* s = g_pool + g_used; g_used += 96; far_jump(s, u64(to)); far_jump(s + 16, there); *tramp = s + 16; if (!put_jump(f, s)) return 0; more("hook at +%08X goes before another mod's", rva); return 1;
}
// Moves the first `steal` bytes (checked against `want`, no rip-relative code allowed in them) and sends the function to `to`.
// *tramp is filled before the jump goes live. The 8 byte write is atomic, so running threads see either the old or the new code.
bool hook(u32 rva, const u8* want, u32 steal, void* to, void** tramp) {
    if (g_dead || !G || !rva || steal < 5 || steal > 32) return false;
    EnterCriticalSection(&g_hookcs);
    { const int r = hook_beside(rva, want, steal, to, tramp); if (r >= 0) { LeaveCriticalSection(&g_hookcs); return r > 0; } }
    bool ok = false; u8* f = G + rva; u8 cur[32]; DWORD old;
    if (rd(f, cur, steal) && gm::fits(rva, cur, want, steal) && pool() && g_used + 80 <= POOL) {
        u8* s = g_pool + g_used; g_used += 80;
        const u8 jmp[6] = {0xFF, 0x25, 0, 0, 0, 0}; const u64 back = u64(f + steal), dst = u64(to);
        memcpy(s, jmp, 6); memcpy(s + 6, &dst, 8);                       // s: far jump to our function
        u8* t = s + 16; memcpy(t, cur, steal); memcpy(t + steal, jmp, 6); memcpy(t + steal + 6, &back, 8);
        *tramp = t;
        u64 v; memcpy(&v, cur, steal >= 8 ? 8 : steal); if (steal < 8) rd(f, &v, 8);
        const int32_t rel = int32_t(s - (f + 5)); u8* p = reinterpret_cast<u8*>(&v); p[0] = 0xE9; memcpy(p + 1, &rel, 4);
        if (VirtualProtect(f, 8, PAGE_EXECUTE_READWRITE, &old)) {
            if (u64(f) % 8 == 0) InterlockedExchange64(reinterpret_cast<volatile LONG64*>(f), LONG64(v)); else memcpy(f, &v, 8);
            VirtualProtect(f, 8, old, &old); FlushInstructionCache(GetCurrentProcess(), f, 8); ok = true;
        }
    }
    LeaveCriticalSection(&g_hookcs);
    return ok;
}

// Our wheel, always the whole of it. wheel-state.txt holds "<how many games in a row ended while it loaded or first opened> <loading|opening|ok|good>".
// After three in a row one start goes without our wheel, the next one tries again: a game that was closed or crashed at a bad moment must never cost anybody the EMOTES tab for good.
#include "wheelfall.h"
bool g_proven = false; int g_falls = 0; char g_state[16] = "";
void put_state(const char* s) {
    if (g_proven || !strcmp(g_state, s)) return;
    snprintf(g_state, sizeof g_state, "%s", s); char b[32]; const int n = snprintf(b, sizeof b, "%d %s\r\n", g_falls, s); DWORD w;
    HANDLE f = CreateFileW((one::g_cache + L"wheel-state.txt").c_str(), GENERIC_WRITE, FILE_SHARE_READ, nullptr, CREATE_ALWAYS, 0, nullptr);
    if (f != INVALID_HANDLE_VALUE) { WriteFile(f, b, DWORD(n), &w, nullptr); CloseHandle(f); }
}
void serve_files() {
    char b[33]{}; DWORD n = 0;
    HANDLE f = CreateFileW((one::g_cache + L"wheel-state.txt").c_str(), GENERIC_READ, FILE_SHARE_READ, nullptr, OPEN_EXISTING, 0, nullptr);
    if (f != INVALID_HANDLE_VALUE) { ReadFile(f, b, 32, &n, nullptr); CloseHandle(f); }
    const wheelfall::Next w = wheelfall::next(b); g_falls = w.falls; g_proven = w.proven;
    if (w.fell) { say("the last game ended while our wheel was loading or opening (%d in a row)", w.off ? 3 : w.falls); put_state("ok"); g_state[0] = 0; }
    if (w.off) { say("wheel files: off for this one start, the next start tries again"); return; }
    const auto sr = servezmt::serve_start(G, "ui/", one::read, [](const char* m) { more("%s", m); if (servezmt::serve_hits(0) == 1 && !g_state[0]) put_state("loading"); }, EmoteHost_Hook);
    say(sr == servezmt::OK ? "wheel files: ready" : "wheel files: not used, the game keeps its own wheel");
    if (g_state[0]) g_state[0] = 0;
}
double now();
#include "streamprops.inc"
// ---------------------------------------------------------------- tick
struct Tick { vise_tick_fn fn; void* user; double last; };
Tick g_tick[8]; std::atomic<int> g_nt{0}; std::atomic_flag g_busy = ATOMIC_FLAG_INIT; std::atomic<u32> g_owner{0};
double g_freq = 1; std::atomic<u64> g_ticks{0}; std::atomic<bool> g_started{false}; double g_lasttick = 0, g_first = 0, g_worst = 0, g_rep = 0, g_every = 3; u64 g_repn = 0;
double now() { LARGE_INTEGER q; QueryPerformanceCounter(&q); return double(q.QuadPart) / g_freq; }
typedef void (*RunFn)(void*); RunFn g_run = nullptr;
// The interpreter is entered thousands of times a second, on several threads. All but a few leave after one clock read and one compare.
volatile u64 g_next = 0; u64 g_wait = 0, g_cost[8]{};                    // cycles in 8 ms; cycles spent per plugin
void tick_once() {
    const double t = now(); if (t - g_lasttick < 1.0 / 125) return;
    g_next = __rdtsc() + g_wait / 20;                                   // not ready on this script: ask again a bit later
    if (!reinterpret_cast<u64 (*)()>(G + R_CHECK)()) return;           // this script thread cannot run natives
    if (!g_first) { g_first = g_rep = t; say("first game tick"); }
    g_lasttick = t; g_next = __rdtsc() + g_wait;
    for (int i = 0, n = g_nt; i < n; ++i) if (g_tick[i].fn) { const double dt = g_tick[i].last ? t - g_tick[i].last : 0.016; g_tick[i].last = t; const u64 c = __rdtsc(); g_tick[i].fn(g_tick[i].user, dt > 0.25 ? 0.25 : dt); g_cost[i] += __rdtsc() - c; }
    const double ms = (now() - t) * 1000; if (ms > g_worst) g_worst = ms;
    if (!strcmp(g_state, "loading")) { static double since = 0; if (!since) since = t; if (t - since > 20) put_state("ok"); }   // loaded and the game goes on
    models::tick(t);
    ++g_ticks; ++g_repn;
    if (t - g_rep > g_every) { g_every = 120; const double k = g_wait * 0.125 * double(g_repn); more("%.0f ticks a second, average ms: animation %.3f, emotes %.3f, slowest %.2f", double(g_repn) / (t - g_rep), double(g_cost[0]) / k, double(g_cost[1]) / k, g_worst); g_cost[0] = g_cost[1] = 0; g_rep = t; g_repn = 0; g_worst = 0; }
}
void on_run(void* vm) {
    if (g_started && __rdtsc() >= g_next && !g_dead && g_owner != GetCurrentThreadId() && !g_busy.test_and_set(std::memory_order_acquire)) {
        const DWORD e = GetLastError();
        g_owner = GetCurrentThreadId(); tick_once(); g_owner = 0;
        g_busy.clear(std::memory_order_release); SetLastError(e);
    }
    g_run(vm);
}

// ---------------------------------------------------------------- what the player and the wheel get
bool dull(const char* m, size_t n) {                                    // lines that only help when looking for a problem
    const std::string s(m, n); if (!s.compare(0, 12, "[CustomAnim]")) return s.find("can't") == s.npos && s.find("not playing") == s.npos && s.find("not found") == s.npos && s.find("not in yet") == s.npos;
    for (const char* k : {"] EMOTES tab: ", "] sound playing", "] sound waits", "] sound goes on", "] game paused", "] game goes on", "] props: BAE_", "] props: all ", ": made", "] emotes always", "] move while emoting is", "] input filter ready", "] controller: ", "] settings: ready", "] settings: our", "] settings: category"}) if (s.find(k) != s.npos) return s.find("missing") == s.npos && s.find("not ") == s.npos;
    return false;
}
void VISE_CALL h_log(void*, vise_log_level_t, vise_str_view_t m) { if (g_loud || !m.data || !dull(m.data, m.len)) say("%.*s", int(m.len > 1000 ? 1000 : m.len), m.data ? m.data : ""); }
vise_status_t VISE_CALL h_reg(void*, vise_tick_fn fn, void* user, vise_handle_t* out) {
    const int i = g_nt; if (!fn || !out) return VISE_ERR_INVALID_ARG; if (i >= 8) return VISE_ERR_OUT_OF_MEMORY;
    g_tick[i] = {fn, user, 0}; *out = {u32(i + 1), 1}; g_nt = i + 1; return VISE_OK;
}
vise_status_t VISE_CALL h_unreg(void*, vise_handle_t h) { if (!h.id || h.id > 8) return VISE_ERR_NOT_FOUND; g_tick[h.id - 1].fn = nullptr; return VISE_OK; }
vise_status_t VISE_CALL h_cap(void*, vise_str_view_t, int32_t* o) { if (o) *o = 0; return VISE_OK; }
vise_status_t VISE_CALL h_ui(void*, vise_str_view_t, vise_ui_fn, void*, vise_handle_t*) { return VISE_ERR_NOT_SUPPORTED; }
vise_status_t VISE_CALL h_unui(void*, vise_handle_t) { return VISE_ERR_NOT_FOUND; }
vise_status_t VISE_CALL h_iface(void*, u32, u32, vise_native_ctx_v1*) { return VISE_ERR_NOT_SUPPORTED; }
vise_status_t VISE_CALL h_name(void*, vise_str_view_t s, u64* out) {
    for (const Nat& n : g_nat) if (n.ok && strlen(n.name) == s.len && !memcmp(n.name, s.data, s.len)) { *out = n.hash; return VISE_OK; }
    return VISE_ERR_NOT_FOUND;
}
vise_status_t VISE_CALL h_native(void*, u64 hash, vise_native_ctx_v1* c) {
    if (!c || c->arg_count > VISE_NATIVE_MAX_ARGS) return VISE_ERR_INVALID_ARG;
    if (g_owner != GetCurrentThreadId()) return VISE_ERR_UNAVAILABLE;   // only inside a tick
    static struct { u64 hash; u32 rva; } seen[64]; auto& k = seen[(hash * 0x9E3779B97F4A7C15ull) >> 58];      // where a function is, by its number. Ticks only, one at a time
    if (k.hash != hash || !k.rva) { u32 at = 0; for (const Nat& n : g_nat) if (n.ok && n.hash == hash) { at = n.rva; break; } for (int i = 0, n = g_nm; i < n && !at; ++i) if (g_more[i].hash == hash) at = g_more[i].rva; if (!at) return VISE_ERR_NOT_FOUND; k = {hash, at}; }
    if (hash == 0x9DB903CF05D701C5 && c->arg_count) models::asked(c->args[0]);       // REQUEST_MODEL
    u64 a[VISE_NATIVE_MAX_ARGS], r[16]{}; memcpy(a, c->args, c->arg_count * 8); for (u32 i = c->arg_count; i < c->arg_count + 4 && i < VISE_NATIVE_MAX_ARGS; ++i) a[i] = 0;
    NativeCtx x{a, r, c->arg_count, 0}; reinterpret_cast<void (*)(NativeCtx*)>(G + k.rva)(&x); c->return_count = 4; memcpy(c->returns, r, 32); return VISE_OK;
}
vise_host_api_v1 g_api = {sizeof(vise_host_api_v1), 1, 1, nullptr, h_log, h_reg, h_unreg, h_cap, h_ui, h_unui, h_native, h_iface, h_name};

// ---------------------------------------------------------------- start
const u8 T[19] = {0x41,0x57,0x41,0x56,0x41,0x55,0x41,0x54,0x56,0x57,0x55,0x53,0x48,0x81,0xEC,0xD8,0x04,0,0};      // the script tick
// Finds the game and our way around in it. Called again and again until it says yes: the launcher may still be copying, unpacking or decrypting it.
bool g_seen = false;                                                    // there was a game to look at
bool find_game() {
    static u32 first[sizeof g_nat / sizeof *g_nat]; if (!first[0]) for (size_t i = 0; i < sizeof g_nat / sizeof *g_nat; ++i) first[i] = g_nat[i].rva;
    static struct { u8* base; int good; double since, tried; } w{}; const double t = now(); auto all = gm::images(); if (!all.empty()) g_seen = true; const gm::Image* best = nullptr; int good = -1, of = 1;
    for (const auto& g : all) { int o; const int k = gm::at_home(g, &o); if (k > good) { good = k; of = o; best = &g; } } if (!best) return false;
    if (best->base != w.base || good != w.good) { w = {best->base, good, t, w.tried}; }
    if (good * 10 >= of * 9 || (good * 2 >= of && t - w.since > 60)) { gm::take(*best, nullptr); G = best->base; for (size_t i = 0; i < sizeof g_nat / sizeof *g_nat; ++i) g_nat[i].rva = first[i]; more("the game is at %p, %d of %d fingerprints where we know them", static_cast<void*>(G), good, of); return true; }
    if (t - w.since < 6 || t - w.tried < 8) return false; w.tried = t;      // it holds still, and things are elsewhere: look for them
    static u32 at[gm::N]; for (const auto& g : all) {
        const int got = gm::search(g, at); static u8* who = nullptr; static int before = -1, times = 0; const int a = gm::index(0x3DE2550), b = gm::index(0xA54D90); int same = 0; for (int i = 0; i < gm::N; ++i) same += at[i] && at[i] == gm::kKnown[i];
        if (!at[a] || !at[b] || same * 4 > got * 3) continue;           // nothing yet, or the layout we know with a part still missing: it is being unpacked
        if (who != g.base || before != got) { who = g.base; before = got; times = 0; } if (++times < (got * 10 >= gm::N * 9 ? 2 : 8)) continue;      // the same twice in a row, so all of it is there. With much of it missing: the same for a minute
        say("the game's code is laid out differently here, %d of %d places found", got, gm::N);
        gm::take(g, at); G = g.base; More m[sizeof g_nat / sizeof *g_nat]; int c = 0; for (size_t i = 0; i < sizeof g_nat / sizeof *g_nat; ++i) { g_nat[i].rva = gm::at(first[i]); m[c++] = {g_nat[i].hash, 0, 0}; }
        walk_natives(m, c); for (int i = 0; i < c; ++i) if (m[i].hits == 1) g_nat[i].rva = m[i].rva;      // their own number inside them beats everything
        if (check_natives(true) && g_nat[0].ok) { for (int i = 0; i < gm::N; ++i) if (!at[i]) more("not here: %X", gm::kKnown[i]); return true; } G = nullptr; }
    return false;
}
// The animation player knows four places in the game and wants the exact file it was made with. We tell it where the game is and where these four are.
bool aim(HMODULE h) {
    u8* m = reinterpret_cast<u8*>(h); const auto* nt = reinterpret_cast<IMAGE_NT_HEADERS*>(m + reinterpret_cast<IMAGE_DOS_HEADER*>(m)->e_lfanew); if (nt->OptionalHeader.SizeOfImage < 0xCD000) return false;
    const auto put = [](u8* at, const void* v, size_t n) { DWORD o; if (!VirtualProtect(at, n, PAGE_EXECUTE_READWRITE, &o)) return false; memcpy(at, v, n); VirtualProtect(at, n, o, &o); FlushInstructionCache(GetCurrentProcess(), at, n); return true; };
    if (gm::g_moved) {
        static const struct { u32 in, was; } U[] = {{0x41060, 0x48B3530}, {0x410A0, 0x4DA5740}, {0x5170, 0x526E340}, {0x7696, 0x526E340}, {0x24829, 0x526E340}, {0x51C4, 0x4E258A0}, {0x7A30, 0x4E258A0}, {0x248C5, 0x4E258A0}};
        for (const auto& u : U) { const u32 to = gm::at(u.was); if (!to || memcmp(m + u.in, &u.was, 4)) return false; } for (const auto& u : U) { const u32 to = gm::at(u.was); if (!put(m + u.in, &to, 4)) return false; }
        for (u32 d : {0x41060u, 0x410A0u}) { u8* want = *reinterpret_cast<u8**>(m + d + 8); u8 b[19]; if (want < m || want >= m + 0xCD000 || !rd(G + *reinterpret_cast<u32*>(m + d), b, 19)) return false; if (b[0] != 0xE9 && !put(want, b, 19)) return false; }      // the code it wants to see there
    }
    static const struct { u32 was; u8 b[16]; u32 in[2]; } L[] = {{0x526E340, {0x56,0x48,0x83,0xEC,0x20,0xE8,0x86,0x8F,0x1C,0xFB,0x48,0x85,0xC0,0x74,0x1E,0x48}, {0x518C, 0x519B}}, {0x4E258A0, {0x56,0x48,0x83,0xEC,0x20,0x48,0x89,0xCE,0xE8,0x43,0,0,0,0x48,0x85,0xC0}, {0x51E0, 0x51EF}}};
    for (const auto& l : L) { u8 b[16]; const u32 at = gm::at(l.was); if (!at || !rd(G + at, b, 16) || !gm::same(at, l.b, 16)) return false; for (int k = 0; k < 2; ++k) { if (memcmp(m + l.in[k], l.b + 8 * k, 8)) return false; if (!put(m + l.in[k], b + 8 * k, 8)) return false; } }      // it only calls these two; what it compares them with is part of its code
    InterlockedExchange64(reinterpret_cast<volatile LONG64*>(m + 0x41350), LONG64(G)); return true;
}
bool start_player() {
    const char* w = one::player(); if (*w) { say("%s", w); return false; } if (!aim(one::g_player)) { say("the animation player does not fit this copy of the game, no emotes"); return false; }
    const auto f = reinterpret_cast<vise_plugin_entry_fn>(reinterpret_cast<void*>(GetProcAddress(one::g_player, "vise_plugin_init"))); vise_plugin_info_v1 info{}; info.size = sizeof info;
    const vise_status_t r = f ? f(&g_api, &info) : VISE_ERR_NOT_FOUND; if (r != VISE_OK) say("the animation player did not start (%d)", int(r)); return r == VISE_OK;
}
// One message box, once for each reason and version, on a thread of its own. The log always says it.
DWORD WINAPI box(LPVOID t) { MessageBoxW(nullptr, static_cast<const wchar_t*>(t), L"mimi's emotes", MB_OK | MB_ICONINFORMATION | MB_SETFOREGROUND | MB_TOPMOST); return 0; }
void tell(const char* key, const char* log, const wchar_t* text) {
    say("%s", log); const std::wstring p = one::g_cache + L"told.txt"; std::string s; one::slurp(p, s, 4096); const std::string k = std::string(key) + "\r\n"; if (s.find(k) != s.npos) return; one::spit(p, s + k);
    if (HANDLE t = CreateThread(nullptr, 0, box, const_cast<wchar_t*>(text), 0, nullptr)) CloseHandle(t);
}
bool old_copy() {
    for (const wchar_t* m : {L"EmoteHost.asi", L"EmoteWheel.asi", L"CustomAnim.asi"}) if (GetModuleHandleW(m)) {
        tell("old", "an older install of this mod is running too, so this one stays off. Delete mods\\EmoteHost.asi, plugins\\EmoteWheel.asi and plugins\\CustomAnim.asi", L"An older version of mimi's emotes is still installed, so the new one stays off this time.\n\nDelete these from the launcher's folder and start the game again:\n\nmods\\EmoteHost.asi\nplugins\\EmoteWheel.asi\nplugins\\CustomAnim.asi\n\nYour settings are kept."); return true; }
    return false;
}
// Last in line, so it only hears of errors nobody else dealt with. Writes down where, changes nothing.
LONG CALLBACK crash_note(EXCEPTION_POINTERS* e) {
    static std::atomic<int> n{0}; const auto* r = e->ExceptionRecord; const DWORD c = r->ExceptionCode;
    if ((c != EXCEPTION_ACCESS_VIOLATION && c != EXCEPTION_PRIV_INSTRUCTION && c != EXCEPTION_IN_PAGE_ERROR && c != EXCEPTION_INT_DIVIDE_BY_ZERO && c != EXCEPTION_BREAKPOINT) || n >= 12) return EXCEPTION_CONTINUE_SEARCH;
    const u64 ip = u64(r->ExceptionAddress); if (ip >= u64(&sr_r4) && ip < u64(&sr_fail)) return EXCEPTION_CONTINUE_SEARCH;      // our own careful reads: they expect this and deal with it
    ++n; const u64 at = r->NumberParameters > 1 ? u64(r->ExceptionInformation[1]) : 0;
    const auto where = [](u64 a, char* o) {
        if (G && a >= u64(G) && a < u64(G) + gm::g_size) { snprintf(o, 80, "game+%llX", (unsigned long long)(a - u64(G))); return true; }
        if (g_pool && a >= u64(g_pool) && a < u64(g_pool) + POOL) { snprintf(o, 80, "our jumps+%llX", (unsigned long long)(a - u64(g_pool))); return true; }
        MEMORY_BASIC_INFORMATION m; char p[260];
        if (VirtualQuery(reinterpret_cast<void*>(a), &m, sizeof m) && m.Type == MEM_IMAGE && GetModuleFileNameA(static_cast<HMODULE>(m.AllocationBase), p, 260)) { const char* s = strrchr(p, '\\'); snprintf(o, 80, "%.50s+%llX", s ? s + 1 : p, (unsigned long long)(a - u64(m.AllocationBase))); return true; }
        snprintf(o, 80, "%llX", (unsigned long long)a); return false;
    };
    char w[80], line[700]; where(ip, w); if (!_strnicmp(w, "vise", 4)) { --n; return EXCEPTION_CONTINUE_SEARCH; }      // VISE deals with its own the same way
    int k = snprintf(line, sizeof line, "ERROR %08lX in %s, address %llX, thread %lu; callers:", c, w, (unsigned long long)at, GetCurrentThreadId());
    u64 st[256]; const u64 sp = e->ContextRecord->Rsp; size_t cnt = 256; while (cnt && !rd(reinterpret_cast<void*>(sp), st, cnt * 8)) cnt /= 2;
    for (size_t i = 0, got = 0; i < cnt && got < 12 && k < 600; ++i) {
        MEMORY_BASIC_INFORMATION m; if (st[i] < 0x10000 || !VirtualQuery(reinterpret_cast<void*>(st[i]), &m, sizeof m) || m.State != MEM_COMMIT || !(m.Protect & 0xF0)) continue;
        if (where(st[i], w)) { k += snprintf(line + k, sizeof line - k, " %s", w); ++got; }
    }
    say("%s", line); return EXCEPTION_CONTINUE_SEARCH;
}
int threads() {
    int n = 0; HANDLE s = CreateToolhelp32Snapshot(TH32CS_SNAPTHREAD, 0); if (s == INVALID_HANDLE_VALUE) return 0;
    THREADENTRY32 t; t.dwSize = sizeof t; for (BOOL ok = Thread32First(s, &t); ok; ok = Thread32Next(s, &t)) n += t.th32OwnerProcessID == GetCurrentProcessId();
    CloseHandle(s); return n;
}
// VODKA puts dozens of its own hooks into the game right after mapping it. Touching the code (or pausing threads, as CustomAnim does) in that
// moment kills the start. So wait until the game is really running: enough threads, its code pages set to run, and quiet for a while.
void wait_until_running() {
    const double t0 = now(); double calm = 0; int most = 0;
    while (now() - t0 < 45) {
        MEMORY_BASIC_INFORMATION m; const bool runs = VirtualQuery(G + R_TICK, &m, sizeof m) && (m.Protect & 0xF0); const int n = threads(); if (n > most) most = n;
        if (runs && n >= 24) { if (!calm) calm = now(); if (now() - calm >= 4) break; } else calm = 0;
        Sleep(100);
    }
    more("waited %.1f s for the game to get going, %d threads", now() - t0, most);
}
DWORD WINAPI boot(void*) {
    wchar_t id[60]; swprintf(id, 60, L"Local\\mimis-emotes-%lu", GetCurrentProcessId()); CreateMutexW(nullptr, FALSE, id); if (GetLastError() == ERROR_ALREADY_EXISTS) return 0;      // a second copy of the file: the first one does it
    const bool ok = one::begin(g_me); MoveFileExW((one::g_data + L"log.txt").c_str(), (one::g_cache + L"log-before.txt").c_str(), MOVEFILE_REPLACE_EXISTING);
    g_log = CreateFileW((one::g_data + L"log.txt").c_str(), GENERIC_WRITE, FILE_SHARE_READ | FILE_SHARE_DELETE, nullptr, CREATE_ALWAYS, 0, nullptr); g_loud = GetPrivateProfileIntW(L"EmoteWheel", L"log", 0, (one::g_data + L"settings.ini").c_str()) != 0;
    say("mimi's emotes 1.2.1"); if (ok) hello(); if (!ok) { std::wstring t = L"mimi's emotes can't start: "; for (const char* c = one::g_why; *c; ++c) t += wchar_t(*c); static std::wstring keep; keep = t + L".\n\nDownload the file again and put it in the mods folder."; tell("broken", (std::string(one::g_why) + ", nothing was changed").c_str(), keep.c_str()); return 0; }
    if (one::g_carried) say("settings taken over from the older install in plugins\\EmoteWheel"); if (one::g_updated) say("updated");
    models::prepare();                                                  // files first, while the game is still getting ready
    static const u8 C[13] = {0x56,0x48,0x83,0xEC,0x30,0x48,0x8D,0x74,0x24,0x2C,0x48,0x89,0xF1};
    const double t0 = now(); double got = 0, seen = 0, wait = 0; bool told = false; const int all = int(sizeof g_nat / sizeof *g_nat);
    for (;; Sleep(DWORD(wait))) {                                      // however long the game takes to load. Nothing is changed in it before all this has come out right
        const double t = now(); wait = t - t0 < 120 ? 30 : t - t0 < 900 ? 500 : 3000;
        if (!got && find_game()) got = t; if (g_seen && !seen) seen = t;
        if (got) { const bool late = t - got > 15; const int n = check_natives(false, late); if ((n == all || (late && g_nat[0].ok)) && (gm::same(R_CHECK, C, 13) || late)) { if (n < all) check_natives(true, true); break; } }      // code may still be being copied in
        if (t - t0 > 1800) { say(seen ? "the game's code could not be made out, nothing was changed" : "the game never showed up, nothing was changed"); return 0; }
        if (seen && !told && t - seen > 1200) { told = true; say("the game is there, but its code can't be made out yet (%s)", got ? "functions missing" : "layout not known");
            tell("lost", "nothing was changed in the game", L"mimi's emotes can't find its way around this copy of the game, so there are no emotes this time.\n\nThe game itself is not touched."); }
    }
    more("game found at %p, %d of %d natives checked%s", static_cast<void*>(G), check_natives(false, true), all, gm::g_moved ? ", laid out differently" : "");
    if (old_copy()) return 0;
    AddVectoredExceptionHandler(0, crash_note);
    const double c0 = now(); const u64 k0 = __rdtsc();
    wait_until_running(); if (old_copy()) return 0;
    g_wait = u64(double(__rdtsc() - k0) / (now() - c0) / 125);
    if (!hook(R_TICK, T, 19, reinterpret_cast<void*>(&on_run), reinterpret_cast<void**>(&g_run))) { say("the tick hook could not go in, another mod may sit there. Nothing was changed"); return 0; }
    models::start();
    // VISE loads its plugins first and takes the script tick last: from then on we know who else is here, and it is done looking at the game's code. Our wheel files can't wait for ever.
    const auto done = [](double most) { u64 to; const double v0 = now(); while (!leads_away(G + R_TICK, &to) && now() - v0 < (vise_loaded() ? most : 2)) Sleep(50); return leads_away(G + R_TICK, &to) != 0; };
    told = false; const auto here = [&told] { if (!told && vise_loaded()) { told = true; say("VISE is here too, sharing the game with it"); } };
    if (vise()) { here(); done(15); here(); if (old_copy()) { g_dead = true; return 0; } }
    serve_files();
    if (told) { if (!done(45)) say("VISE has not started its scripts, going on without waiting for it"); if (old_copy()) { g_dead = true; return 0; } }
    if (start_player()) Sleep(1500);                                    // it puts its hooks in from its own thread, let it finish
    vise_plugin_info_v1 info{}; info.size = sizeof info; const vise_status_t r = wheel_start(&g_api, &info, g_me);
    g_started = true; say(r == VISE_OK ? "ready" : "the wheel did not start (%d)", int(r));
    return 0;
}
}

extern "C" __declspec(dllexport) void EmoteHost_Mark(int what) { put_state(what == 1 ? "opening" : "good"); }   // our wheel is opening for the first time / it closed again fine
// For EmoteWheel: the same hook and game base, so everything goes through one place.
extern "C" __declspec(dllexport) int EmoteHost_InTick() { return g_owner == GetCurrentThreadId(); }     // is this thread inside a game tick of ours right now
extern "C" __declspec(dllexport) int EmoteHost_ModelReady(u64 h) { return models::ready(h); }      // is our model in the game under this stock name
extern "C" __declspec(dllexport) int EmoteHost_AddNatives(const u64* h, int n) { return add_natives(h, n); }      // the plugin may then call these too
extern "C" __declspec(dllexport) int EmoteHost_HasNative(u64 h) { for (const Nat& n : g_nat) if (n.hash == h) return n.ok; for (int i = 0; i < g_nm; ++i) if (g_more[i].hash == h) return 1; return 0; }      // can this one be called
extern "C" __declspec(dllexport) u8* EmoteHost_Game() { return G; }
extern "C" __declspec(dllexport) int EmoteHost_Hook(u32 rva, const u8* want, u32 steal, void* to, void** tramp) { const bool ok = hook(rva, want, steal, to, tramp); if (!ok) say("hook at +%08X refused", rva); return ok; }

BOOL WINAPI DllMain(HINSTANCE i, DWORD r, LPVOID) {
    if (r != DLL_PROCESS_ATTACH) return TRUE;
    g_me = g_one_me = i; DisableThreadLibraryCalls(i); InitializeCriticalSection(&g_logcs); InitializeCriticalSection(&g_hookcs);
    LARGE_INTEGER q; QueryPerformanceFrequency(&q); g_freq = double(q.QuadPart);
    HMODULE pin; GetModuleHandleExW(GET_MODULE_HANDLE_EX_FLAG_FROM_ADDRESS | GET_MODULE_HANDLE_EX_FLAG_PIN, reinterpret_cast<LPCWSTR>(&boot), &pin);
    if (HANDLE t = CreateThread(nullptr, 0, boot, nullptr, 0, nullptr)) CloseHandle(t);      // everything else, files too, happens there
    return TRUE;
}
extern "C" __declspec(dllexport) int EmoteHost_SameCode(u32 rva, const u8* want, u32 n) { return same_code(G, rva, want, n); }      // the expected code, VISE's jump at its start allowed
