// padkeys.inc - the controller: which buttons are held, their names, and hiding buttons from the game for a moment.
// The game host reads controllers through SDL3.dll or xinput1_4.dll, PlayStation ones often straight over HID. We look at all three:
//   XInput  through the host's own import slot, so we see exactly what the host sees and never ask an empty port ourselves
//   SDL3    by asking for the state of the controllers the host has opened (SDL's own pointer table gets us in the middle)
//   Sony    through winmm, only when a Sony controller (054C) is there and SDL does not have it
//   pk::start(log)        once, late enough that the host has loaded SDL
//   pk::now()             everything held or tilted right now, all controllers together. Any thread
//   pk::name(mask, o, z)  "LB + B", PlayStation names when a PlayStation controller was used last
//   pk::hide_all()        the game sees no controller for the next 0.3 s, and after that until everything was let go (2 s at most)
//   pk::hide_updown(bool) the game does not see D-pad up and down. Hiding does not reach a Sony controller the host reads over HID
namespace pk {
enum : uint32_t { A = 1u << 0, B = 1u << 1, X = 1u << 2, Y = 1u << 3, BACK = 1u << 4, GUIDE = 1u << 5, START = 1u << 6, LS = 1u << 7, RS = 1u << 8, LB = 1u << 9, RB = 1u << 10, UP = 1u << 11, DOWN = 1u << 12, LEFT = 1u << 13, RIGHT = 1u << 14,
                  TOUCH = 1u << 20, LT = 1u << 24, RT = 1u << 25, USABLE = 0x031FFFDFu };      // bit = SDL's button number; the guide button belongs to Windows
struct State { uint32_t held = 0; int lx = 0, ly = 0; };
struct XPad { DWORD packet; WORD buttons; BYTE lt, rt; SHORT lx, ly, rx, ry; };
typedef DWORD(WINAPI* XGet)(DWORD, XPad*); typedef bool (*SBtn)(void*, int); typedef int16_t (*SAxis)(void*, int);
inline XGet o_xget = nullptr; inline SBtn o_btn = nullptr; inline SAxis o_axis = nullptr; inline void (*g_say)(const char*) = nullptr;
inline std::atomic<ULONGLONG> g_xt[4], g_hide{0}, g_hide_end{0}; inline std::atomic<uint64_t> g_xs[4]; inline std::atomic<bool> g_updown{false}, g_sony{false};
inline std::atomic<void*> g_sdl[4]; inline std::atomic<int> g_joy{-1};
inline uint32_t from_x(WORD w, BYTE lt, BYTE rt) {
    static const struct { WORD x; uint32_t b; } T[] = {{0x1000, A}, {0x2000, B}, {0x4000, X}, {0x8000, Y}, {0x0020, BACK}, {0x0010, START}, {0x0040, LS}, {0x0080, RS}, {0x0100, LB}, {0x0200, RB}, {1, UP}, {2, DOWN}, {4, LEFT}, {8, RIGHT}};
    uint32_t m = 0; for (const auto& t : T) if (w & t.x) m |= t.b; return m | (lt > 60 ? LT : 0) | (rt > 60 ? RT : 0);
}
inline State now() {
    State s; const ULONGLONG t = GetTickCount64();
    const auto stick = [&](int x, int y) { if (abs(x) > abs(s.lx)) s.lx = x; if (abs(y) > abs(s.ly)) s.ly = y; };
    for (int i = 0; i < 4; ++i) if (t - g_xt[i].load() < 1000) { const uint64_t v = g_xs[i].load(); const uint32_t m = from_x(WORD(v), BYTE(v >> 16), BYTE(v >> 24)); s.held |= m; if (m) g_sony = false; stick(SHORT(v >> 32), SHORT(v >> 48)); }
    if (o_btn && o_axis) for (auto& g : g_sdl) if (void* p = g.load()) { for (int b = 0; b <= 20; ++b) if (o_btn(p, b)) s.held |= 1u << b; if (o_axis(p, 4) > 7700) s.held |= LT; if (o_axis(p, 5) > 7700) s.held |= RT; stick(o_axis(p, 0), o_axis(p, 1)); }
    const int j = g_joy.load(); if (j >= 0) {
        JOYINFOEX e{}; e.dwSize = sizeof e; e.dwFlags = JOY_RETURNALL; if (joyGetPosEx(UINT(j), &e) != JOYERR_NOERROR) g_joy = -1; else {
            static const uint32_t T[] = {X, A, B, Y, LB, RB, LT, RT, BACK, START, LS, RS, GUIDE, TOUCH}; uint32_t m = 0; for (int i = 0; i < 14; ++i) if (e.dwButtons >> i & 1) m |= T[i];
            if (e.dwPOV <= 35900) { const DWORD a = e.dwPOV / 4500; if (a == 7 || a <= 1) m |= UP; if (a >= 1 && a <= 3) m |= RIGHT; if (a >= 3 && a <= 5) m |= DOWN; if (a >= 5 && a <= 7) m |= LEFT; }
            if (m) g_sony = true; s.held |= m; stick(int(e.dwXpos) - 32767, int(e.dwYpos) - 32767); } }
    s.held &= USABLE; return s;
}
inline uint32_t held() { return now().held; }
inline bool hiding() {
    const ULONGLONG t = GetTickCount64(); if (t < g_hide.load()) return true; if (t >= g_hide_end.load()) return false;
    if (!held()) { g_hide_end = 0; return false; } return true;                   // whoever asks here is the host itself, reading its controller
}
inline void hide_all() { const ULONGLONG t = GetTickCount64(); g_hide = t + 300; g_hide_end = t + 2000; }
inline void hide_updown(bool on) { g_updown = on; }
inline DWORD WINAPI h_xget(DWORD i, XPad* p) {
    const DWORD r = o_xget(i, p); if (r || !p || i > 3) { if (i < 4) g_xt[i] = 0; return r; }
    g_xs[i] = uint64_t(p->buttons) | uint64_t(p->lt) << 16 | uint64_t(p->rt) << 24 | uint64_t(uint16_t(p->lx)) << 32 | uint64_t(uint16_t(p->ly)) << 48; g_xt[i] = GetTickCount64();
    if (hiding()) { const DWORD n = p->packet; memset(p, 0, sizeof *p); p->packet = n ^ 0x40000000; } else if (g_updown && p->buttons & 3) { p->buttons &= ~3; p->packet ^= 0x20000000; }
    return r;
}
inline bool h_btn(void* p, int b) { if (!o_btn(p, b)) return false; return !((g_updown && (b == 11 || b == 12)) || hiding()); }
inline int16_t h_axis(void* p, int a) { const int16_t v = o_axis(p, a); return v && hiding() ? int16_t(0) : v; }
inline bool swap(void** slot, void* to, void** was) { DWORD o; if (!VirtualProtect(slot, 8, PAGE_READWRITE, &o)) return false; *was = *slot; InterlockedExchangePointer(slot, to); VirtualProtect(slot, 8, o, &o); return true; }
inline void** import_slot(const char* dll, const char* fn) {
    auto* b = reinterpret_cast<uint8_t*>(GetModuleHandleW(nullptr)); const auto* nt = reinterpret_cast<IMAGE_NT_HEADERS64*>(b + reinterpret_cast<IMAGE_DOS_HEADER*>(b)->e_lfanew); const DWORD d = nt->OptionalHeader.DataDirectory[1].VirtualAddress; if (!d) return nullptr;
    for (auto* i = reinterpret_cast<IMAGE_IMPORT_DESCRIPTOR*>(b + d); i->Name; ++i) { if (lstrcmpiA(reinterpret_cast<char*>(b + i->Name), dll) || !i->OriginalFirstThunk) continue;
        auto* n = reinterpret_cast<uint64_t*>(b + i->OriginalFirstThunk); auto* a = reinterpret_cast<void**>(b + i->FirstThunk); for (; *n; ++n, ++a) if (!(*n >> 63) && !strcmp(reinterpret_cast<char*>(b + *n + 2), fn)) return a; }
    return nullptr;
}
inline void** jump_slot(HMODULE m, const char* fn) { auto* p = reinterpret_cast<uint8_t*>(reinterpret_cast<void*>(GetProcAddress(m, fn))); if (!p) return nullptr; if (*p == 0x48) ++p; if (p[0] != 0xFF || p[1] != 0x25) return nullptr; int32_t r; memcpy(&r, p + 2, 4); return reinterpret_cast<void**>(p + 6 + r); }
inline DWORD WINAPI finder(void*) {                              // every 2 s: which controllers are there
    typedef uint32_t* (*List)(int*); typedef void* (*Of)(uint32_t); typedef int (*Type)(void*); typedef void (*Free)(void*); typedef uint32_t (*Was)(uint32_t);
    List list = nullptr; Of of = nullptr; Type type = nullptr; Free fr = nullptr; Was was = nullptr; bool sdl = false; int said = -1;
    for (;; Sleep(2000)) {
        if (!sdl) if (HMODULE m = GetModuleHandleW(L"SDL3.dll")) {
            const auto f = [&](const char* n) { return reinterpret_cast<void*>(GetProcAddress(m, n)); };
            list = reinterpret_cast<List>(f("SDL_GetGamepads")); of = reinterpret_cast<Of>(f("SDL_GetGamepadFromID")); type = reinterpret_cast<Type>(f("SDL_GetGamepadType")); fr = reinterpret_cast<Free>(f("SDL_free")); was = reinterpret_cast<Was>(f("SDL_WasInit"));
            if (list && of && type && fr && was && was(0x2000)) {      // SDL_INIT_GAMEPAD: the host has it running, so its pointer table is filled
                sdl = true; void **b = jump_slot(m, "SDL_GetGamepadButton"), **a = jump_slot(m, "SDL_GetGamepadAxis"); void* t = nullptr;
                if (b && a) { o_btn = reinterpret_cast<SBtn>(*b); o_axis = reinterpret_cast<SAxis>(*a); swap(a, reinterpret_cast<void*>(&h_axis), &t); swap(b, reinterpret_cast<void*>(&h_btn), &t); }
                else { o_btn = reinterpret_cast<SBtn>(f("SDL_GetGamepadButton")); o_axis = reinterpret_cast<SAxis>(f("SDL_GetGamepadAxis")); }
            }
        }
        int n = 0, k = 0; bool ps = false; if (sdl) { uint32_t* l = list(&n); for (int i = 0; l && i < n && k < 4; ++i) if (void* p = of(l[i])) { const int y = type(p); ps |= y >= 4 && y <= 6; g_sdl[k++] = p; } if (l) fr(l); } for (int i = k; i < 4; ++i) g_sdl[i] = nullptr; if (ps) g_sony = true;
        int x = 0; for (auto& t : g_xt) x += GetTickCount64() - t.load() < 1000;
        int j = -1; if (!ps && !k && !x) for (UINT i = 0; i < 16 && j < 0; ++i) { JOYCAPSW c; if (joyGetDevCapsW(i, &c, sizeof c) != JOYERR_NOERROR || c.wMid != 0x054C || c.wNumButtons < 13) continue; JOYINFOEX e{}; e.dwSize = sizeof e; e.dwFlags = JOY_RETURNBUTTONS; if (joyGetPosEx(i, &e) == JOYERR_NOERROR) j = int(i); }
        g_joy = j; const int sum = x * 100 + k * 10 + (j >= 0);
        if (sum != said && g_say) { said = sum; char t[120]; snprintf(t, sizeof t, "controller: %d over XInput, %d over SDL, %d Sony over Windows", x, k, int(j >= 0)); g_say(t); }
    }
}
inline void start(void (*say)(const char*)) {
    static bool once = false; if (once) return; once = true; g_say = say; if (void** s = import_slot("xinput1_4.dll", "XInputGetState")) { o_xget = reinterpret_cast<XGet>(*s); void* t; swap(s, reinterpret_cast<void*>(&h_xget), &t); }
    if (HANDLE h = CreateThread(nullptr, 0, finder, nullptr, 0, nullptr)) { SetThreadPriority(h, THREAD_PRIORITY_LOWEST); CloseHandle(h); }
}
inline void name(uint32_t m, char* o, size_t z) {
    static const char* const N[2][26] = {{"A", "B", "X", "Y", "View", "Guide", "Menu", "L3", "R3", "LB", "RB", "D-Pad Up", "D-Pad Down", "D-Pad Left", "D-Pad Right", "Share", "Paddle 1", "Paddle 2", "Paddle 3", "Paddle 4", "Touchpad", "", "", "", "LT", "RT"},
        {"Cross", "Circle", "Square", "Triangle", "Create", "PS", "Options", "L3", "R3", "L1", "R1", "D-Pad Up", "D-Pad Down", "D-Pad Left", "D-Pad Right", "Mute", "Paddle 1", "Paddle 2", "Paddle 3", "Paddle 4", "Touchpad", "", "", "", "L2", "R2"}};
    static const uint8_t order[] = {9, 10, 24, 25, 7, 8, 11, 12, 13, 14, 4, 6, 20, 15, 16, 17, 18, 19, 0, 1, 2, 3}; size_t n = 0; o[0] = 0;
    for (uint8_t b : order) if (m >> b & 1 && n + 16 < z) n += size_t(snprintf(o + n, z - n, n ? " + %s" : "%s", N[g_sony.load()][b])); if (!n) snprintf(o, z, "None");
}
}
