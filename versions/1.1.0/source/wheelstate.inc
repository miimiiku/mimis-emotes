// wheelstate.inc: reads the game's own weapon wheel state from memory. Read only, no hooks. Build 1.0.2.1 only.
// No system calls: loads go through saferead.inc. What is remembered is only WHERE in a table an entry was; it is checked again on every call.
// Include once; needs <windows.h>, <cstdint>, <cstring>. No plugin host needed.
//   ws_init(exe_base)   false = not this build, everything below then answers "unknown"
//   ws::open()          the wheel (on foot or driving, not the trunk or radio one) is up
//   ws_ok()             false = not this build. Nothing that is read later switches this off: the wheel's script ends and starts again when you die, load or
//                       change character, and for a moment, or longer, what is found in its old place is somebody else's. Then the tabs on screen are asked instead
// Where it comes from: script object WeaponWheelRoot, found like the game finds it: binding manager table -> source -> script handle -> object.
#include "saferead.inc"
namespace ws {
typedef uint8_t u8; typedef uint16_t u16; typedef uint32_t u32; typedef uint64_t u64;
enum : u32 { STAMP = 0x6AF783D4, G_APPS = 0x999ABD8, G_BIND = 0x9E24DA8, G_HEAP = 0xABC3C30, H_APP = 0x2C790E9C, H_ROOT = 0xAAE9639C, H_STATE = 0x8A0C3AE7,
             O_FOCUS = 8 + 0xF4, O_WEAPON = 8 + 0x100, O_VEHVIS = 8 + 0x101, O_VEH = 8 + 0x102, O_ITEM = 8 + 0x103 };
inline u8* G = nullptr; inline volatile bool good = false; inline volatile LONG strikes = 0;      // strikes: impossible values in a row from the script's object
inline bool rd(u64 p, void* o, size_t n) { return sr::read(p, o, n); }
template <class T> inline T get(u64 p) { return sr::get<T>(p); }
inline bool code(u32 rva, const void* want, size_t n) { u8 b[32]; return n <= 32 && rd(u64(G) + rva, b, n) && !memcmp(b, want, n); }
// the game's hash tables: one byte of tag per entry, 16 entries a group
inline volatile u32 src_at = 0, app_at = 0;        // hints: group * 16 + entry, list index
inline u64 source(u32 name) {
    const u64 m = get<u64>(u64(G) + G_BIND); const u32 n = get<u32>(m + 0x18); const u64 t = get<u64>(m + 0x20);
    if (!m || !t || !n || n > 4096 || (n & (n - 1))) return 0;
    { const u32 c = src_at, g = c >> 4, k = c & 15; const u64 b = t + u64(g) * 0x190; if (g < n && get<u8>(b + k) == (name & 127) && get<u32>(b + 16 + k * 24) == name) return get<u64>(b + 16 + k * 24 + 8); }
    for (u32 i = 0, g = (name >> 7) & (n - 1); i < n; ++i, g = (g + 1) & (n - 1)) {
        u8 b[0x190]; if (!rd(t + u64(g) * 0x190, b, sizeof b)) return 0;
        bool gap = false;
        for (int k = 0; k < 16; ++k) { if (b[k] == 0x80) gap = true; u32 h; memcpy(&h, b + 16 + k * 24, 4); if (b[k] == (name & 127) && h == name) { u64 p; memcpy(&p, b + 16 + k * 24 + 8, 8); src_at = g * 16 + u32(k); return p; } }
        if (gap) return 0;
    }
    return 0;
}
inline u64 object(u32 h) {                         // script handle -> where the object is right now (the script memory manager may move it)
    if (!(h >> 31)) return 0;
    const u64 H = get<u64>(u64(G) + G_HEAP), p = H + u64(h & 15) * 0x40; if (!H) return 0;
    const u64 t = get<u64>(p + 0x1590); const u32 z = get<u32>(p + 0x159C); if (!t || z < 8 || z > 64) return 0;
    return get<u64>(t + u64((h >> 4) & 0xFFFF) * z) & 0xFFFFFFFFFFFFFFull;
}
struct State { bool ok, two; int page, slot; };
inline State state_script() {
    State s = {false, false, -1, -1}; if (!good) return s;
    const u64 src = source(H_ROOT); if (!src || get<u32>(src + 0x4A8) != H_ROOT) return s;
    const u32 h = get<u32>(src + 0x4C0); const u64 o = object(h); u8 b[4]; u32 f;   // the four page flags lie side by side
    static_assert(O_VEHVIS == O_WEAPON + 1 && O_VEH == O_WEAPON + 2 && O_ITEM == O_WEAPON + 3, "");
    if (!o || !rd(o + O_WEAPON, b, 4) || !rd(o + O_FOCUS, &f, 4) || object(h) != o) return s;          // moved while we read: next call gets it
    const u8 w = b[0], y = b[1], v = b[2], i = b[3];
    if (w > 1 || v > 1 || i > 1 || y > 1 || w + v + i > 1 || f > 64) { if (strikes < 1000) InterlockedIncrement(&strikes); return s; }
    if (!(w + v + i)) return s;                    // no page at all: not started yet, or not the wheel's any more
    if (strikes) InterlockedExchange(&strikes, 0); s.ok = true; s.two = !y; s.page = w ? 0 : v ? 1 : i ? 2 : -1; s.slot = f < 8 ? int(f) : -1; return s;
}
// The script's own object first. If that cannot be found, what the game's tabs show on screen (page only, no tile).
inline volatile bool stale = false;                // the script's object has long said another page than the screen shows: a leftover
inline State state() {
    State s = state_script(); if (s.ok && !stale) return s;
    if (good && RT_find() && RT_wheel_visible() && RT_stock_tab() >= 0) { s.ok = true; s.two = !RT_vehicle_tab(); s.page = RT_stock_tab(); s.slot = -1; }
    return s;
}
inline void compare(u64 t) {                       // once a tick while the wheel is up and our page is not
    static u64 from = 0; const State s = state_script(); if (!s.ok || !RT_find() || !RT_wheel_visible() || RT_stock_tab() < 0) { from = 0; return; }
    static int stuck = -1; const bool same = s.page == RT_stock_tab(); if (stale) { if (same && s.page != stuck) stale = false; return; }      // it moves again
    if (same) { from = 0; return; } if (!from) from = t; if (t - from > 600) { stale = true; stuck = s.page; }
}
inline bool open_app() {                           // the game's own list of running screens. The wheel may stand in it twice for a while (an old one that ends, a new one)
    if (!good) return false;
    const u64 m = get<u64>(u64(G) + G_APPS), a = get<u64>(m + 0x20); const u32 n = get<u16>(m + 0x28); if (!a || !n || n > 512) return false;
    const auto up = [](u64 app) { const u64 st = app ? get<u64>(app + 0x20) : 0; const u32 k = get<u32>(st + 4); return st && k && k <= 16 && get<u32>(get<u64>(get<u64>(st + 8) + (k - 1) * 8ull) + 8) == H_STATE; };
    static volatile u64 looked = 0; const u32 c = app_at; if (c < n && get<u32>(a + c * 16ull) == H_APP) { if (up(get<u64>(a + c * 16ull + 8))) return true; const u64 t = GetTickCount64(); if (t - looked < 50) return false; looked = t; }
    for (u32 i = 0; i < n; ++i) if (i != c && get<u32>(a + i * 16ull) == H_APP) { const bool y = up(get<u64>(a + i * 16ull + 8)); if (y || c >= n || get<u32>(a + c * 16ull) != H_APP) app_at = i; if (y) return true; }
    return false;
}
// Should that list not know of a wheel that has been on screen for a while, the screen is believed. Asked once a tick by ts_tick; never after the list has known it in the same showing, so closing is noticed as fast as ever.
inline volatile bool by_screen = false;
inline void watch(bool app, bool vis, u64 t) {
    static bool known = false; static u64 from = 0; if (!vis) { known = false; from = 0; by_screen = false; return; } if (app) { known = true; by_screen = false; return; }
    if (known) return; if (!from) from = t; if (t - from > 600) by_screen = good;
}
inline bool open() { return by_screen || open_app(); }
} // namespace ws
static bool ws_init(void* exe) {
    ws::G = (ws::u8*)exe; ws::good = false; ws::strikes = 0; if (!exe) return false;
    // the functions this copies its way of looking from: handle -> object, register object, name lookup
    const ws::u32 pe = ws::get<ws::u32>(ws::u64(exe) + 0x3C); if (!pe || pe > 0x1000 || ws::get<ws::u32>(ws::u64(exe) + pe + 8) != ws::STAMP) return false;
    return ws::good = ws::code(0x1540FD0, "\x56\x48\x83\xEC\x30\x85\xC9\x0F\x84\x8D\x00\x00\x00\x89\xCE\x48", 16)
                   && ws::code(0x59D4340, "\x41\x57\x41\x56\x56\x57\x53\x48\x83\xEC\x70\x89\x4C\x24\x2C\x85", 16);
}
static bool ws_ok() { return ws::good; }
