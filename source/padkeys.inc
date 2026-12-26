// padkeys.inc - the controller: which buttons are held, their names, and hiding buttons from the game for a moment. Works whatever started the game:
//   XInput  through the launcher's own import slot when there is one (we see what it sees, and can hide buttons). If nobody asks XInput there, we read it ourselves
//   SDL3    by asking for the state of the controllers the launcher has opened (SDL's own pointer table gets us in the middle)
//   Sony    straight over USB / Bluetooth (HID, like VODKA does it), through winmm if that can't be opened. Not when SDL has it
// Our own reading runs on a thread of its own and only while somebody wants to know (pk::want). All sources are held together, so one press never counts twice.
//   pk::start(log, more)  once, late enough that the launcher has loaded SDL. more() is called now and then until it says true
//   pk::want(bool)        the answers matter now (the wheel is up, an emote plays, a button is set for the last emote)
//   pk::now()             everything held or tilted right now, all controllers together. Any thread
//   pk::kbm()             keyboard or mouse were really used. pk::device(): 0 keyboard and mouse, 1 controller, 2 PlayStation controller, whichever was used last
//   pk::name(mask, o, z)  "LB + B", PlayStation names when a PlayStation controller was used last
//   pk::hide_all()        the game sees no controller for the next 0.3 s, and after that until everything was let go (2 s at most)
//   pk::hide_updown(bool) the game does not see D-pad up and down. Hiding does not reach a Sony controller the launcher reads over HID
#include <psapi.h>
namespace pk {
enum : uint32_t { A = 1u << 0, B = 1u << 1, X = 1u << 2, Y = 1u << 3, BACK = 1u << 4, GUIDE = 1u << 5, START = 1u << 6, LS = 1u << 7, RS = 1u << 8, LB = 1u << 9, RB = 1u << 10, UP = 1u << 11, DOWN = 1u << 12, LEFT = 1u << 13, RIGHT = 1u << 14,
                  TOUCH = 1u << 20, LT = 1u << 24, RT = 1u << 25, USABLE = 0x031FFFDFu };      // bit = SDL's button number; the guide button belongs to Windows
struct State { uint32_t held = 0; int lx = 0, ly = 0; };
struct XPad { DWORD packet; WORD buttons; BYTE lt, rt; SHORT lx, ly, rx, ry; };
typedef DWORD(WINAPI* XGet)(DWORD, XPad*); typedef bool (*SBtn)(void*, int); typedef int16_t (*SAxis)(void*, int);
inline XGet o_xget = nullptr; inline SBtn o_btn = nullptr; inline SAxis o_axis = nullptr; inline void (*g_say)(const char*) = nullptr;
inline std::atomic<ULONGLONG> g_xt[4], g_hide{0}, g_hide_end{0}; inline std::atomic<uint64_t> g_xs[4]; inline std::atomic<bool> g_updown{false}, g_sony{false};
inline std::atomic<void*> g_sdl[4]; inline std::atomic<int> g_joy{-1};
inline std::atomic<ULONGLONG> g_pad_t{0}, g_kbm_t{0}, g_asked{0}; inline std::atomic<bool> g_want{false}, g_own_on[4]; inline std::atomic<uint64_t> g_own[4]; inline XGet g_own_get = nullptr;
struct Hid { std::atomic<HANDLE> h{nullptr}; int len = 0; bool ds5 = false; std::atomic<uint32_t> held{0}, stick{0}; }; inline Hid g_ps; inline HANDLE g_ev = nullptr;
inline uint32_t from_x(WORD w, BYTE lt, BYTE rt) {
    static const struct { WORD x; uint32_t b; } T[] = {{0x1000, A}, {0x2000, B}, {0x4000, X}, {0x8000, Y}, {0x0020, BACK}, {0x0010, START}, {0x0040, LS}, {0x0080, RS}, {0x0100, LB}, {0x0200, RB}, {1, UP}, {2, DOWN}, {4, LEFT}, {8, RIGHT}};
    uint32_t m = 0; for (const auto& t : T) if (w & t.x) m |= t.b; return m | (lt > 60 ? LT : 0) | (rt > 60 ? RT : 0);
}
inline void kbm() { g_kbm_t.store(GetTickCount64(), std::memory_order_relaxed); }
inline int device() { return g_pad_t.load() > g_kbm_t.load() ? (g_sony.load() ? 2 : 1) : 0; }
inline void want(bool on) { if (g_want.load(std::memory_order_relaxed) == on) return; g_want = on; if (on && g_ev) SetEvent(g_ev); }
inline State now() {
    State s; const ULONGLONG t = GetTickCount64();
    const auto stick = [&](int x, int y) { if (abs(x) > abs(s.lx)) s.lx = x; if (abs(y) > abs(s.ly)) s.ly = y; };
    for (int i = 0; i < 4; ++i) if (t - g_xt[i].load() < 1000) { const uint64_t v = g_xs[i].load(); const uint32_t m = from_x(WORD(v), BYTE(v >> 16), BYTE(v >> 24)); s.held |= m; if (m) g_sony = false; stick(SHORT(v >> 32), SHORT(v >> 48)); }
    for (int i = 0; i < 4; ++i) if (g_own_on[i].load(std::memory_order_relaxed)) if (const uint64_t v = g_own[i].load()) { const uint32_t m = from_x(WORD(v), BYTE(v >> 16), BYTE(v >> 24)); s.held |= m; if (m) g_sony = false; stick(SHORT(v >> 32), SHORT(v >> 48)); }
    if (g_ps.h.load(std::memory_order_relaxed)) { const uint32_t m = g_ps.held.load(), k = g_ps.stick.load(); if (m) g_sony = true; s.held |= m; stick(SHORT(k), SHORT(k >> 16)); }
    if (o_btn && o_axis) for (auto& g : g_sdl) if (void* p = g.load()) { for (int b = 0; b <= 20; ++b) if (o_btn(p, b)) s.held |= 1u << b; if (o_axis(p, 4) > 7700) s.held |= LT; if (o_axis(p, 5) > 7700) s.held |= RT; stick(o_axis(p, 0), o_axis(p, 1)); }
    const int j = g_joy.load(); if (j >= 0) {
        JOYINFOEX e{}; e.dwSize = sizeof e; e.dwFlags = JOY_RETURNALL; if (joyGetPosEx(UINT(j), &e) != JOYERR_NOERROR) g_joy = -1; else {
            static const uint32_t T[] = {X, A, B, Y, LB, RB, LT, RT, BACK, START, LS, RS, GUIDE, TOUCH}; uint32_t m = 0; for (int i = 0; i < 14; ++i) if (e.dwButtons >> i & 1) m |= T[i];
            if (e.dwPOV <= 35900) { const DWORD a = e.dwPOV / 4500; if (a == 7 || a <= 1) m |= UP; if (a >= 1 && a <= 3) m |= RIGHT; if (a >= 3 && a <= 5) m |= DOWN; if (a >= 5 && a <= 7) m |= LEFT; }
            if (m) g_sony = true; s.held |= m; stick(int(e.dwXpos) - 32767, int(e.dwYpos) - 32767); } }
    s.held &= USABLE; if (s.held || abs(s.lx) > 12000 || abs(s.ly) > 12000) g_pad_t.store(t, std::memory_order_relaxed); return s;      // a drifting stick is not "used"
}
inline uint32_t held() { return now().held; }
inline bool hiding() {
    const ULONGLONG t = GetTickCount64(); if (t < g_hide.load()) return true; if (t >= g_hide_end.load()) return false;
    if (!held()) { g_hide_end = 0; return false; } return true;                   // whoever asks here is the host itself, reading its controller
}
inline void hide_all() { const ULONGLONG t = GetTickCount64(); g_hide = t + 300; g_hide_end = t + 2000; }
inline void hide_updown(bool on) { g_updown = on; }
inline DWORD WINAPI h_xget(DWORD i, XPad* p) {
    const DWORD r = o_xget(i, p); g_asked.store(GetTickCount64(), std::memory_order_relaxed); if (r || !p || i > 3) { if (i < 4) g_xt[i] = 0; return r; }
    g_xs[i] = uint64_t(p->buttons) | uint64_t(p->lt) << 16 | uint64_t(p->rt) << 24 | uint64_t(uint16_t(p->lx)) << 32 | uint64_t(uint16_t(p->ly)) << 48; g_xt[i] = GetTickCount64();
    if (hiding()) { const DWORD n = p->packet; memset(p, 0, sizeof *p); p->packet = n ^ 0x40000000; } else if (g_updown && p->buttons & 3) { p->buttons &= ~3; p->packet ^= 0x20000000; }
    return r;
}
inline bool h_btn(void* p, int b) { if (!o_btn(p, b)) return false; return !((g_updown && (b == 11 || b == 12)) || hiding()); }
inline int16_t h_axis(void* p, int a) { const int16_t v = o_axis(p, a); return v && hiding() ? int16_t(0) : v; }
inline bool swap(void** slot, void* to, void** was) { DWORD o; if (!VirtualProtect(slot, 8, PAGE_READWRITE, &o)) return false; *was = *slot; InterlockedExchangePointer(slot, to); VirtualProtect(slot, 8, o, &o); return true; }
// Import entries of the launcher for one function, wherever it keeps its input code: the exe itself or a DLL of its own. Windows, VISE, overlays and we ourselves are left out
inline bool ours_to_touch(HMODULE m) {
    if (m == GetModuleHandleW(nullptr)) return true; wchar_t p[MAX_PATH]{}; const DWORD n = GetModuleFileNameW(m, p, MAX_PATH - 1); if (!n) return false; CharLowerBuffW(p, n);
    wchar_t w[MAX_PATH]{}; const UINT k = GetWindowsDirectoryW(w, MAX_PATH - 1); CharLowerBuffW(w, k); if (k && !wcsncmp(p, w, k)) return false;
    const wchar_t* f = wcsrchr(p, L'\\'); f = f ? f + 1 : p; for (const wchar_t* x : {L"vise", L"xinput", L"sdl", L"steam", L"gameoverlay", L"mimis-emotes", L"player.bin", L"discord", L"nv", L"rtss"}) if (!wcsncmp(f, x, wcslen(x))) return false;
    HMODULE me = nullptr; GetModuleHandleExW(GET_MODULE_HANDLE_EX_FLAG_FROM_ADDRESS | GET_MODULE_HANDLE_EX_FLAG_UNCHANGED_REFCOUNT, reinterpret_cast<LPCWSTR>(&ours_to_touch), &me); return m != me;
}
__declspec(noinline) inline void** slot_raw(HMODULE m, const char* const* dlls, const char* fn) {
    auto* b = reinterpret_cast<uint8_t*>(m); const auto* nt = reinterpret_cast<IMAGE_NT_HEADERS64*>(b + reinterpret_cast<IMAGE_DOS_HEADER*>(b)->e_lfanew); const DWORD d = nt->OptionalHeader.DataDirectory[1].VirtualAddress; if (!d) return nullptr;
    for (auto* i = reinterpret_cast<IMAGE_IMPORT_DESCRIPTOR*>(b + d); i->Name; ++i) { bool hit = false; for (const char* const* x = dlls; *x; ++x) hit |= !lstrcmpiA(reinterpret_cast<char*>(b + i->Name), *x); if (!hit || !i->OriginalFirstThunk) continue;
        auto* n = reinterpret_cast<uint64_t*>(b + i->OriginalFirstThunk); auto* a = reinterpret_cast<void**>(b + i->FirstThunk); for (; *n; ++n, ++a) if (!(*n >> 63) && !strcmp(reinterpret_cast<char*>(b + *n + 2), fn)) return a; }
    return nullptr;
}
inline void** slot_in(HMODULE m, const char* const* dlls, const char* fn) { __try { return slot_raw(m, dlls, fn); } __except (EXCEPTION_EXECUTE_HANDLER) { return nullptr; } }      // some DLLs wipe their own headers
inline int import_slots(const char* const* dlls, const char* fn, void*** out, int room) {      // several only when they all lead to the same function: one of ours stands in front of one of theirs
    HMODULE m[512]; DWORD got = 0; m[0] = GetModuleHandleW(nullptr); int n = 0; if (void** s = slot_in(m[0], dlls, fn)) out[n++] = s;
    if (!K32EnumProcessModules(GetCurrentProcess(), m, sizeof m, &got)) return n; got = got / sizeof *m < 512 ? DWORD(got / sizeof *m) : 512;
    for (DWORD i = 0; i < got && n < room; ++i) if (m[i] != GetModuleHandleW(nullptr) && ours_to_touch(m[i])) if (void** s = slot_in(m[i], dlls, fn)) if (!n || *s == *out[0]) out[n++] = s;
    return n;
}
inline void** jump_slot(HMODULE m, const char* fn) { auto* p = reinterpret_cast<uint8_t*>(reinterpret_cast<void*>(GetProcAddress(m, fn))); if (!p) return nullptr; if (*p == 0x48) ++p; if (p[0] != 0xFF || p[1] != 0x25) return nullptr; int32_t r; memcpy(&r, p + 2, 4); return reinterpret_cast<void**>(p + 6 + r); }
// ---- our own reading
inline XGet own_xinput() {
    static const wchar_t* const N[] = {L"xinput1_4.dll", L"xinput1_3.dll", L"xinput9_1_0.dll"}; const auto fn = [](HMODULE m) { return m ? reinterpret_cast<XGet>(reinterpret_cast<void*>(GetProcAddress(m, "XInputGetState"))) : nullptr; };
    for (auto* n : N) if (XGet f = fn(GetModuleHandleW(n))) return f; for (auto* n : N) if (XGet f = fn(LoadLibraryExW(n, nullptr, LOAD_LIBRARY_SEARCH_SYSTEM32))) return f; return nullptr;
}
// One input report of a DualShock 4 / DualSense. USB and full Bluetooth reports, and the short one Bluetooth sends until somebody asks for more
inline bool sony_report(const uint8_t* b, int n, bool ds5, bool usb, uint32_t& held, uint32_t& sticks) {
    int s, k, l; if (n < 10) return false;                                        // first byte of sticks, buttons, triggers
    if (b[0] == 1 && usb) { s = 1; k = ds5 ? 8 : 5; l = ds5 ? 5 : 8; } else if (b[0] == 1) { s = 1; k = 5; l = 8; } else if (ds5 && b[0] == 0x31) { s = 2; k = 9; l = 6; } else if (!ds5 && b[0] >= 0x11 && b[0] <= 0x19) { s = 3; k = 7; l = 10; } else return false;
    if (n < k + 3 || n < l + 2) return false;
    static const uint32_t hat[9] = {UP, UP | RIGHT, RIGHT, RIGHT | DOWN, DOWN, DOWN | LEFT, LEFT, LEFT | UP, 0}; uint32_t m = hat[(b[k] & 15) > 8 ? 8 : b[k] & 15];
    static const uint32_t f[4] = {X, A, B, Y}, g[8] = {LB, RB, 0, 0, BACK, START, LS, RS}; for (int i = 0; i < 4; ++i) if (b[k] >> (4 + i) & 1) m |= f[i]; for (int i = 0; i < 8; ++i) if (b[k + 1] >> i & 1) m |= g[i];
    if (b[k + 2] & 1) m |= GUIDE; if (b[k + 2] & 2) m |= TOUCH; if (b[l] > 60) m |= LT; if (b[l + 1] > 60) m |= RT;
    const auto ax = [](int v, bool up) { v = (v - 128) * 256; if (up) v = -v; return uint16_t(int16_t(v > 32767 ? 32767 : v < -32768 ? -32768 : v)); }; held = m; sticks = ax(b[s], false) | uint32_t(ax(b[s + 1], true)) << 16; return true;
}
inline bool g_sony_there = false;
inline HANDLE open_sony() {                                      // the first Sony gamepad that lets us read along
    typedef ULONG(WINAPI* Size)(PULONG, LPGUID, PWSTR, ULONG); typedef ULONG(WINAPI* Get)(LPGUID, PWSTR, PWCHAR, ULONG, ULONG); struct Attr { ULONG size; USHORT vid, pid, ver; }; typedef BOOLEAN(WINAPI* Attrs)(HANDLE, Attr*);
    static Size size = nullptr; static Get get = nullptr; static Attrs attrs = nullptr; static bool once = false; g_sony_there = false;
    if (!once) { once = true; HMODULE c = LoadLibraryExW(L"cfgmgr32.dll", nullptr, LOAD_LIBRARY_SEARCH_SYSTEM32), h = LoadLibraryExW(L"hid.dll", nullptr, LOAD_LIBRARY_SEARCH_SYSTEM32);
        if (c && h) { size = reinterpret_cast<Size>(reinterpret_cast<void*>(GetProcAddress(c, "CM_Get_Device_Interface_List_SizeW"))); get = reinterpret_cast<Get>(reinterpret_cast<void*>(GetProcAddress(c, "CM_Get_Device_Interface_ListW"))); attrs = reinterpret_cast<Attrs>(reinterpret_cast<void*>(GetProcAddress(h, "HidD_GetAttributes"))); } }
    GUID hid = {0x4D1E55B2, 0xF16F, 0x11CF, {0x88, 0xCB, 0x00, 0x11, 0x11, 0x00, 0x00, 0x30}}; ULONG n = 0; if (!size || !get || !attrs) { g_sony_there = true; return nullptr; } if (size(&n, &hid, nullptr, 0) || n < 2 || n > 1u << 20) return nullptr;
    std::vector<wchar_t> list(n + 1); if (get(&hid, nullptr, list.data(), n, 0)) return nullptr;
    for (const wchar_t* p = list.data(); *p; p += wcslen(p) + 1) {
        std::wstring q = p; CharLowerBuffW(q.data(), DWORD(q.size())); if (q.find(L"054c") == q.npos) continue;
        HANDLE h = CreateFileW(p, 0, FILE_SHARE_READ | FILE_SHARE_WRITE, nullptr, OPEN_EXISTING, 0, nullptr); if (h == INVALID_HANDLE_VALUE) continue; Attr a{sizeof(Attr)}; const bool ok = attrs(h, &a) && a.vid == 0x054C; CloseHandle(h); if (!ok) continue; g_sony_there = true;
        const bool ds5 = a.pid == 0x0CE6 || a.pid == 0x0DF2, ds4 = a.pid == 0x05C4 || a.pid == 0x09CC || a.pid == 0x0BA0; if (!ds5 && !ds4) continue;
        h = CreateFileW(p, GENERIC_READ, FILE_SHARE_READ | FILE_SHARE_WRITE, nullptr, OPEN_EXISTING, FILE_FLAG_OVERLAPPED, nullptr); if (h == INVALID_HANDLE_VALUE) continue;
        g_ps.ds5 = ds5; g_ps.len = q.find(L"{00001124") != q.npos ? 0 : 64; return h;                                                                   // 0: over Bluetooth
    }
    return nullptr;
}
inline DWORD WINAPI reader(void*) {                              // sleeps until somebody wants to know
    OVERLAPPED o{}; o.hEvent = CreateEventW(nullptr, TRUE, FALSE, nullptr); uint8_t buf[600]; HANDLE busy = nullptr; bool live = false;      // live: the reports Windows had kept for us are through
    const auto lost = [&](HANDLE h) { busy = nullptr; g_ps.held = 0; g_ps.stick = 0; g_ps.h = nullptr; CloseHandle(h); };
    for (;;) {
        if (!g_want.load()) { for (auto& v : g_own) v = 0; g_ps.held = 0; g_ps.stick = 0; live = false; WaitForSingleObject(g_ev, INFINITE); continue; }
        bool any = false; if (g_own_get) for (int i = 0; i < 4; ++i) if (g_own_on[i].load()) { any = true; XPad p{}; if (g_own_get(DWORD(i), &p)) { g_own_on[i] = false; g_own[i] = 0; } else g_own[i] = uint64_t(p.buttons) | uint64_t(p.lt) << 16 | uint64_t(p.rt) << 24 | uint64_t(uint16_t(p.lx)) << 32 | uint64_t(uint16_t(p.ly)) << 48; }
        const HANDLE h = g_ps.h.load(); if (!h) { Sleep(any ? 8 : 50); continue; }
        for (int k = 0; k < 64; ++k) {                           // everything that has come in, the newest counts
            DWORD n = 0; if (!busy) { ResetEvent(o.hEvent); if (!ReadFile(h, buf, sizeof buf, nullptr, &o)) { if (GetLastError() != ERROR_IO_PENDING) { lost(h); break; } live = true; } busy = h; }
            if (WaitForSingleObject(o.hEvent, 0) != WAIT_OBJECT_0) break; busy = nullptr; if (!GetOverlappedResult(h, &o, &n, FALSE)) { lost(h); break; }
            uint32_t m, a; if (live && sony_report(buf, int(n), g_ps.ds5, g_ps.len != 0, m, a)) { g_ps.held = m; g_ps.stick = a; }
        }
        Sleep(8);
    }
}
inline const char* const kX[] = {"xinput1_4.dll", "xinput1_3.dll", "xinput9_1_0.dll", "xinputuap.dll", nullptr}; inline bool (*g_more)() = nullptr; inline const char* (*g_mouse)() = nullptr;
inline void take_xinput() { void** s[8]; const int n = o_xget ? 0 : import_slots(kX, "XInputGetState", s, 8); if (!n) return; o_xget = reinterpret_cast<XGet>(*s[0]); void* t; for (int i = 0; i < n; ++i) swap(s[i], reinterpret_cast<void*>(&h_xget), &t); }
inline DWORD WINAPI finder(void*) {                              // now and then: which controllers are there
    typedef uint32_t* (*List)(int*); typedef void* (*Of)(uint32_t); typedef int (*Type)(void*); typedef void (*Free)(void*); typedef uint32_t (*Was)(uint32_t);
    List list = nullptr; Of of = nullptr; Type type = nullptr; Free fr = nullptr; Was was = nullptr; bool sdl = false; std::string said; int told = 0;
    for (int round = 0;; ++round, Sleep(round < 20 ? 2000 : 5000)) {
        if (round < 20) { take_xinput(); if (g_more && g_more()) g_more = nullptr; }
        if (!sdl) if (HMODULE m = GetModuleHandleW(L"SDL3.dll")) {
            const auto f = [&](const char* n) { return reinterpret_cast<void*>(GetProcAddress(m, n)); };
            list = reinterpret_cast<List>(f("SDL_GetGamepads")); of = reinterpret_cast<Of>(f("SDL_GetGamepadFromID")); type = reinterpret_cast<Type>(f("SDL_GetGamepadType")); fr = reinterpret_cast<Free>(f("SDL_free")); was = reinterpret_cast<Was>(f("SDL_WasInit"));
            if (list && of && type && fr && was && was(0x2000)) {      // SDL_INIT_GAMEPAD: the launcher has it running, so its pointer table is filled
                sdl = true; void **b = jump_slot(m, "SDL_GetGamepadButton"), **a = jump_slot(m, "SDL_GetGamepadAxis"); void* t = nullptr;
                if (b && a) { o_btn = reinterpret_cast<SBtn>(*b); o_axis = reinterpret_cast<SAxis>(*a); swap(a, reinterpret_cast<void*>(&h_axis), &t); swap(b, reinterpret_cast<void*>(&h_btn), &t); }
                else { o_btn = reinterpret_cast<SBtn>(f("SDL_GetGamepadButton")); o_axis = reinterpret_cast<SAxis>(f("SDL_GetGamepadAxis")); }
            }
        }
        int n = 0, k = 0; bool ps = false; if (sdl) { uint32_t* l = list(&n); for (int i = 0; l && i < n && k < 4; ++i) if (void* p = of(l[i])) { const int y = type(p); ps |= y >= 4 && y <= 6; g_sdl[k++] = p; } if (l) fr(l); } for (int i = k; i < 4; ++i) g_sdl[i] = nullptr; if (ps) g_sony = true;
        const ULONGLONG t = GetTickCount64(); int x = 0, own = 0; for (auto& g : g_xt) x += t - g.load() < 1000;
        if (o_xget && t - g_asked.load() < 3000) { for (auto& g : g_own_on) g = false; }                                                                                  // the launcher asks XInput itself, that is enough
        else if (round) { if (!g_own_get) g_own_get = own_xinput(); if (g_own_get) for (DWORD i = 0; i < 4; ++i) { if (!g_own_on[i]) { XPad p{}; if (!g_own_get(i, &p)) g_own_on[i] = true; } own += g_own_on[i]; } }      // empty ports are slow to ask, so only here
        if (!ps && !g_ps.h.load()) if (HANDLE h = open_sony()) g_ps.h = h; const bool hid = g_ps.h.load() != nullptr;
        int j = -1; if (!ps && !hid && g_sony_there) for (UINT i = 0; i < 16 && j < 0; ++i) { JOYCAPSW c; if (joyGetDevCapsW(i, &c, sizeof c) != JOYERR_NOERROR || c.wMid != 0x054C || c.wNumButtons < 13) continue; JOYINFOEX e{}; e.dwSize = sizeof e; e.dwFlags = JOY_RETURNBUTTONS; if (joyGetPosEx(i, &e) == JOYERR_NOERROR) j = int(i); }
        g_joy = j; std::string d; const auto add = [&](int c, const char* w) { if (c) d += (d.empty() ? "" : ", ") + std::to_string(c) + " " + w; };
        add(x, "XInput from the launcher"); add(own, "XInput read by us"); add(k, "SDL"); add(hid, "PlayStation read by us"); add(j >= 0, "PlayStation through Windows"); d = "input: controllers: " + (d.empty() ? std::string("none") : d) + (g_mouse ? std::string(". Mouse wheel ") + g_mouse() : std::string());
        if (round && d != said && told < 12 && g_say) { said = d; ++told; g_say(d.c_str()); }
    }
}
inline void start(void (*say)(const char*), bool (*more)() = nullptr, const char* (*mouse)() = nullptr) {
    static bool once = false; if (once) return; once = true; g_say = say; g_more = more; g_mouse = mouse; take_xinput(); g_ev = CreateEventW(nullptr, FALSE, FALSE, nullptr);
    if (HANDLE h = CreateThread(nullptr, 0, finder, nullptr, 0, nullptr)) { SetThreadPriority(h, THREAD_PRIORITY_LOWEST); CloseHandle(h); }
    if (HANDLE h = CreateThread(nullptr, 0, reader, nullptr, 0, nullptr)) CloseHandle(h);
}
inline void name(uint32_t m, char* o, size_t z) {
    static const char* const N[2][26] = {{"A", "B", "X", "Y", "View", "Guide", "Menu", "L3", "R3", "LB", "RB", "D-Pad Up", "D-Pad Down", "D-Pad Left", "D-Pad Right", "Share", "Paddle 1", "Paddle 2", "Paddle 3", "Paddle 4", "Touchpad", "", "", "", "LT", "RT"},
        {"Cross", "Circle", "Square", "Triangle", "Create", "PS", "Options", "L3", "R3", "L1", "R1", "D-Pad Up", "D-Pad Down", "D-Pad Left", "D-Pad Right", "Mute", "Paddle 1", "Paddle 2", "Paddle 3", "Paddle 4", "Touchpad", "", "", "", "L2", "R2"}};
    static const uint8_t order[] = {9, 10, 24, 25, 7, 8, 11, 12, 13, 14, 4, 6, 20, 15, 16, 17, 18, 19, 0, 1, 2, 3}; size_t n = 0; o[0] = 0;
    for (uint8_t b : order) if (m >> b & 1 && n + 16 < z) n += size_t(snprintf(o + n, z - n, n ? " + %s" : "%s", N[g_sony.load()][b])); if (!n) snprintf(o, z, "None");
}
}
