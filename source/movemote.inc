// movemote.inc - "Move while emoting" (the whole emote keeps playing while the player slides around) and freezing the emote while the game is paused.
// Include in EmoteWheel.cpp right after anim_ready() (inside namespace ew). Works on the exact CustomAnim.asi build we ship.
// The loader is left alone except for two small things: its key check goes through key_filter (one import pointer), and its
// "is in the air" check is taken away while moving is on. The pose is written relative to the character, so it turns and slides with him.
namespace mm {
BYTE* g_ca = nullptr; BYTE* g_gm = nullptr; bool g_tried = false; void** g_iat = nullptr;
typedef SHORT(WINAPI* KeyFn)(int); KeyFn g_key_real = nullptr; std::atomic<bool> g_free{false};
const DWORD R_PLAY = 0x51388, R_AIR = 0x51398, R_KEY_IAT = 0xC8740;
// The game's own "clock stands still" flags: +ABBE2E1 pause menu or alt-tab, +ABBE2E0 a script paused the game. Its clock +A943768 (ms, never
// slowed down by the wheel) stops exactly with them. Plain memory: fine from any thread.
static const uint32_t &G_USER = AT(0xABBE2E1), &G_SCRIPT = AT(0xABBE2E0), &G_CLOCK = AT(0xA943768), &G_THIRD = AT(0x7446278); const DWORD R_WRITES = 0x5541C;   // third: the same timer update stops for this one too (0x4F7B6A0)
BYTE* game() {
    static std::atomic<int> state{0}; static BYTE* found = nullptr;                       // 0 = not looked yet, 1 = good, 2 = other build
    if (state == 1) return found; if (state == 2) return nullptr;
    HMODULE h = one::host(); auto* f = h ? reinterpret_cast<BYTE* (*)()>(reinterpret_cast<void*>(GetProcAddress(h, "EmoteHost_Game"))) : nullptr;
    BYTE* g = f ? f() : nullptr; if (!g) return nullptr;
    // the timer update copies the pause byte, tests it, and a getter reads the clock: these name all three addresses
    static const struct { DWORD at; BYTE n, b[13]; } code[] = {{0x22265C9, 8, {0x38, 0x05, 0x12, 0x7D, 0x99, 0x08, 0x74, 0x06}}, {0x2226710, 7, {0x40, 0x8A, 0x3D, 0xC9, 0x7B, 0x99, 0x08}},
                                                              {0x2226729, 8, {0x8A, 0x05, 0xB2, 0x7B, 0x99, 0x08, 0x34, 0x01}}, {0x708D0, 7, {0x8B, 0x05, 0x92, 0x2E, 0x8D, 0x0A, 0xC3}},
                                                              {0x4F7B6A0, 11, {0x80, 0x3D, 0xD1, 0xAB, 0x4C, 0x02, 0x00, 0x0F, 0x95, 0xC0, 0xC3}}};
    bool fine = gm::all(G_USER, G_SCRIPT, G_CLOCK, G_THIRD); for (auto& c : code) fine = fine && gm::same(gm::at(c.at), c.b, c.n);
    if (!fine) { if (state.exchange(2) != 2) mlog("pause: the game's code differs here, emotes run on in the pause menu"); return nullptr; }
    found = g; state = 1; return g;
}
std::atomic<bool> g_seen{false};                                // a pause was seen since the last tick, by whoever asked: covers a pause without any ticks
// Any of these means paused: one of the three flags, the game's clock standing still, or nobody taking our pose any more (the player is not animated).
std::atomic<uint32_t> g_clk{0}, g_wr{0}; std::atomic<unsigned long long> g_clk_t{0}, g_wr_t{0}; std::atomic<bool> g_live{false}; std::atomic<int> g_why{0};
bool (*g_menu)() = nullptr;                                     // set by the plugin: is the pause menu, map or settings app running
int why() {                                                     // 0 = running; bits: 1 user, 2 script, 4 third flag, 8 clock, 16 pose not taken, 32 a pause menu is up
    const BYTE* g = game(); if (!g) return 0;
    const auto flag = [g](DWORD a) { return *const_cast<const volatile BYTE*>(g + a) != 0; };
    int w = (flag(G_USER) ? 1 : 0) | (flag(G_SCRIPT) ? 2 : 0) | (flag(G_THIRD) ? 4 : 0) | (g_menu && g_menu() ? 32 : 0);
    const unsigned long long t = GetTickCount64(); const uint32_t c = *reinterpret_cast<const volatile uint32_t*>(g + G_CLOCK);
    if (g_clk.exchange(c) != c || !g_clk_t) g_clk_t = t; else if (t - g_clk_t > 200) w |= 8;
    if (g_live && g_ca) { const uint32_t n = *reinterpret_cast<const volatile uint32_t*>(g_ca + R_WRITES); if (g_wr.exchange(n) != n || !g_wr_t) g_wr_t = t; else if (t - g_wr_t > 300) w |= 16; }
    return w;
}
bool paused() {                                                 // any thread, any time
    const int w = why(); if (w) g_seen = true;
    const int old = g_why.exchange(w); if ((old != 0) != (w != 0)) mlog(w ? "game paused, emote and music wait (%d)" : "game goes on (%d)", w ? w : old);
    return w != 0;
}
uint32_t clock_ms() { const BYTE* g = game(); return g ? *reinterpret_cast<const volatile uint32_t*>(g + G_CLOCK) : 0; }
SHORT WINAPI key_filter(int k) { return g_free.load() || paused() ? SHORT(0) : g_key_real(k); }      // walking, or W/A/S/D/Space in the pause menu, must not end the clip
// The loader looks which way the body faces at the moment an emote starts and keeps that. Started while the last emote has the body turned round, everything after it
// ran the wrong way round (and the props stood behind). Forward is always +Y for the character, so that is what it gets.   mov eax,[r15+1D8h] -> mov eax,1
void forward(BYTE* m) {
    static const BYTE was[14] = {0x41, 0x8B, 0x87, 0xD8, 1, 0, 0, 0x41, 0x89, 0x87, 0xC8, 0, 0, 0}, now[7] = {0xB8, 1, 0, 0, 0, 0x66, 0x90}; BYTE* p = m + 0x99E3; DWORD old = 0;
    if (!std::memcmp(p, now, 7)) return; if (std::memcmp(p, was, 14)) { mlog("emotes may face the wrong way: the loader is another build"); return; }
    if (!VirtualProtect(p, 7, PAGE_EXECUTE_READWRITE, &old)) return; std::memcpy(p, now, 7); VirtualProtect(p, 7, old, &old); FlushInstructionCache(GetCurrentProcess(), p, 7); mlog("emotes always face forward");
}
// "Emote speed". The loader adds the time since its last tick to the clip's time and, for the frames until the next one, works out 25 poses ahead at 1/60 s steps.
// Four small detours multiply the CLIP time in both by our number; the fades keep their real length. The code goes into the unused end of the loader's own
// code page, the number into the unused end of its data page. At 1 the sums are the same to the last bit.
const DWORD R_CAVE = 0x40800, R_PACE = 0x41800; std::atomic<bool> g_paced{false}; float g_k = 1, g_used = 1;      // g_used: what the loader's last tick went by
bool pace_in(BYTE* m) {
    static const BYTE pack[] = {0x0F, 0xC6, 0xC9, 0xE0, 0x0F, 0x59, 0x0D}, one[] = {0x41, 0x0F, 0x28, 0xCA, 0xF3, 0x0F, 0x59, 0x0D};      // shufps xmm1,xmm1,E0 / mulps xmm1,[number,1,1,1]      movaps xmm1,xmm10 / mulss xmm1,[number]
    static const struct { DWORD at; BYTE n, was[7], end[5], e; const BYTE* head; BYTE hn; } S[4] = {
        {0x7399, 7, {0x0F, 0xC6, 0xC9, 0xE0, 0x0F, 0x58, 0xC1}, {0x0F, 0x58, 0xC1}, 3, pack, 7},                       // the clip's time and the fade in, together
        {0x73C9, 5, {0xF3, 0x41, 0x0F, 0x58, 0xC2}, {0xF3, 0x0F, 0x58, 0xC1}, 4, one, 8},                             // the last emote while it blends out
        {0x7E93, 5, {0xF3, 0x45, 0x0F, 0x58, 0xE2}, {0xF3, 0x44, 0x0F, 0x58, 0xE1}, 5, one, 8},                       // poses ahead
        {0x7F51, 5, {0xF3, 0x41, 0x0F, 0x58, 0xC2}, {0xF3, 0x0F, 0x58, 0xC1}, 4, one, 8}};                            // and those of the last emote
    float* num = reinterpret_cast<float*>(m + R_PACE); BYTE* cave = m + R_CAVE; const float unit[4] = {1, 1, 1, 1};
    if (g_paced) return true; if (!std::memcmp(num, unit, 16) && m[0x7399] == 0xE9) return g_paced = true;                                    // still in from before
    for (auto& c : S) if (std::memcmp(m + c.at, c.was, c.n)) { mlog("emote speed: this CustomAnim.asi is a different build"); return false; }
    for (int i = 0; i < 160; ++i) if (cave[i] || reinterpret_cast<BYTE*>(num)[i % 16]) { mlog("emote speed: no room in the loader"); return false; }
    DWORD a = 0, b = 0; if (!VirtualProtect(cave, 160, PAGE_EXECUTE_READWRITE, &a)) return false; if (!VirtualProtect(m + 0x7399, 0xBC0, PAGE_EXECUTE_READWRITE, &b)) { VirtualProtect(cave, 160, a, &a); return false; }
    std::memcpy(num, unit, 16); const auto rel = [](BYTE* at, const BYTE* to) { const int32_t d = int32_t(to - (at + 4)); std::memcpy(at, &d, 4); };
    for (int i = 0; i < 4; ++i) { auto& c = S[i]; BYTE* p = cave + i * 40; std::memcpy(p, c.head, c.hn); p += c.hn; rel(p, m + R_PACE); p += 4; std::memcpy(p, c.end, c.e); p += c.e; *p++ = 0xE9; rel(p, m + c.at + c.n);
        BYTE j[7] = {0xE9, 0, 0, 0, 0, 0x66, 0x90}; const int32_t d = int32_t(cave + i * 40 - (m + c.at + 5)); std::memcpy(j + 1, &d, 4); std::memcpy(m + c.at, j, c.n); }
    VirtualProtect(cave, 160, a, &a); VirtualProtect(m + 0x7399, 0xBC0, b, &b); FlushInstructionCache(GetCurrentProcess(), cave, 160); FlushInstructionCache(GetCurrentProcess(), m + 0x7399, 0xBC0); return g_paced = true;
}
bool ready() {
    if (g_tried) return g_ca != nullptr;
    BYTE* m = reinterpret_cast<BYTE*>(one::anim()); if (!m) return false;
    g_tried = true;
    auto* nt = reinterpret_cast<IMAGE_NT_HEADERS*>(m + reinterpret_cast<IMAGE_DOS_HEADER*>(m)->e_lfanew);
    static const struct { DWORD at; BYTE b[16]; } sig[] = {{0x7351, {0xE8, 0x3A, 0xA0, 0xFF, 0xFF, 0x66, 0x44, 0x0F, 0x10, 0xD0, 0x66, 0x44, 0x0F, 0x10, 0xC0, 0xF2}},
        {0x73A0, {0x0F, 0x13, 0x87, 0x7C, 0x02, 0x00, 0x00, 0xF3, 0x0F, 0x10, 0x87, 0x88, 0x02, 0x00, 0x00, 0xF3}},
        {0x7C64, {0x8B, 0x4D, 0x00, 0xFF, 0x15, 0xD3, 0x0A, 0x0C, 0x00, 0x66, 0x85, 0xC0, 0x78, 0x18, 0x48, 0x8B}},
        {0x7C8A, {0xF3, 0x0F, 0x10, 0x87, 0x84, 0x02, 0x00, 0x00, 0x66, 0x0F, 0xEF, 0xC9, 0x0F, 0x2F, 0xC8, 0x0F}},
        {0x2BC8, {0x48, 0x8B, 0x15, 0xC9, 0xE7, 0x04, 0x00, 0xB9, 0x26, 0x00, 0x00, 0x00, 0x31, 0xC0, 0x4C, 0x89}}};
    bool same = nt->OptionalHeader.SizeOfImage >= 0xCD000; for (auto& s : sig) same = same && !std::memcmp(m + s.at, s.b, 16);
    if (!same) { mlog("move while emoting: this CustomAnim.asi is a different build"); return false; }
    void** iat = reinterpret_cast<void**>(m + R_KEY_IAT); DWORD old = 0;
    // Whoever sits in this place already (an overlay, a controller tool, Windows' own compatibility layer) is asked through ours, so it need not be Windows' own function.
    // Without it only the keyboard ends the emote as before; the time of the dance, which the props, the others who dance and the song go by, does not hang on it.
    if (*iat && VirtualProtect(iat, 8, PAGE_READWRITE, &old)) {
        if (*iat != reinterpret_cast<void*>(GetProcAddress(GetModuleHandleW(L"user32.dll"), "GetAsyncKeyState"))) mlog("slide: another program is in the key check too, going through it");
        g_key_real = reinterpret_cast<KeyFn>(*iat); g_iat = iat;
        InterlockedExchangePointer(iat, reinterpret_cast<void*>(key_filter)); VirtualProtect(iat, 8, old, &old);
    } else mlog("slide: the key check could not be changed, error %lu, the keyboard still ends emotes", GetLastError());
    g_ca = m; forward(m); pace_in(m); mlog("move while emoting is ready"); return true;
}
uint64_t g_air = 0;                                             // the loader's "is in the air" check
void air(bool off) {
    if (!g_ca) return; auto* p = reinterpret_cast<uint64_t*>(g_ca + R_AIR);
    if (off && *p) { g_air = *p; *p = 0; } else if (!off && g_air) { *p = g_air; g_air = 0; }
}
BYTE* g_prev = nullptr; double g_at = 0; uint32_t g_ms = 0; bool g_was = false;
// How far the dance has come since the emote began, in clip seconds and without the loops; the song goes by it. t: when that was, by the loader's clock.
std::mutex g_far_mu; double g_far = -1, g_far_t = 0;
double clock_s() { static const double f = [] { LARGE_INTEGER q; QueryPerformanceFrequency(&q); return double(q.QuadPart); }(); LARGE_INTEGER c; QueryPerformanceCounter(&c); return double(c.QuadPart) / f; }
void far_is(double x) { std::lock_guard<std::mutex> l(g_far_mu); g_far = x; g_far_t = clock_s(); }
double danced(double speed) { std::lock_guard<std::mutex> l(g_far_mu); return g_far < 0 ? -1 : g_far + std::fmax(0., std::fmin(.1, clock_s() - g_far_t)) * speed; }      // any thread
void pace(int pct) { if (!g_paced || !g_ca) return; const float k = float(pct) / 100.f; g_used = g_k; if (k != g_k) { g_k = k; *reinterpret_cast<volatile float*>(g_ca + R_PACE) = k; } }      // tick only
void reset() { far_is(-1); g_live = false; g_wr_t = 0; g_free = false; air(false); g_prev = nullptr; }
void begin() { ready(); g_prev = nullptr; far_is(-1); }           // right before CustomAnim_Play
void uninstall() {                                              // plugin shutdown
    pace(100); reset(); if (!g_ca) return; DWORD old = 0;
    if (g_iat && VirtualProtect(g_iat, 8, PAGE_READWRITE, &old)) { InterlockedExchangePointer(g_iat, reinterpret_cast<void*>(g_key_real)); VirtualProtect(g_iat, 8, old, &old); }
    g_ca = nullptr;
}
void back(BYTE* p, float s) {                                   // p: a clip that is playing. Takes its time back by s seconds.
    float& t = *reinterpret_cast<float*>(p + 0x27C); t -= s;
    if (t < 0) { const BYTE* c = *reinterpret_cast<BYTE**>(p); const int n = *reinterpret_cast<const int*>(c + 8); const float len = n > 1 ? float(n - 1) / *reinterpret_cast<const float*>(c) : 0; t = p[0x278] && len > 0 ? std::fmax(0.f, t + len) : 0; }
}
// Every tick while a file emote plays (its State is 1), ALSO WHILE PAUSED, after the loader's own tick. on: the toggle.
void tick(bool on) {
    if (!ready()) return;
    g_free = on; air(on);
    BYTE* play = *reinterpret_cast<BYTE**>(g_ca + R_PLAY); if (!play) { g_prev = nullptr; return; }
    // The loader counts real time between its ticks, and scripts tick on while the game is paused. Whatever it counted while the
    // game's clock stood still is taken back, so the clip stands still too and goes on from the same spot.
    const bool now = paused(); const double at = *reinterpret_cast<double*>(play + 0x298); const uint32_t ms = clock_ms();
    const bool seen = g_seen.exchange(false); double gone = std::fmax(0., std::fmin(at - g_at, 0.4166667)); if (play == g_prev && (now || g_was || seen)) {
        const double real = std::fmin(at - g_at, 0.4166667), game = now ? 0.0 : (ms - g_ms) / 1000.0;      // the loader never counts more than 0.417 s at once
        const float s = float(real - game);
        if (s > 0) {
            back(play, s * g_used); gone = std::fmax(0., gone - s);
            for (DWORD o : {0x280, 0x288}) { float& f = *reinterpret_cast<float*>(play + o); f = std::fmax(0.f, f - s); }                             // fade in, blend from the last emote
            float& out = *reinterpret_cast<float*>(play + 0x284); if (out >= 0) out = std::fmax(0.f, out - s);                                         // fade out
            if (BYTE* old = *reinterpret_cast<BYTE**>(play + 0x2A0)) back(old, s * g_used);
        }
    }
    if (!g_live && *reinterpret_cast<const float*>(play + 0x280) > 1.f) { g_wr_t = GetTickCount64(); g_live = true; }   // from here on a pose is taken every frame
    far_is(play == g_prev ? g_far + gone * g_used : 0); g_prev = play; g_at = at; g_ms = ms; g_was = now;
}
} // namespace mm
