// streamprops.inc - lets the game load our .zdr files under the names of stock props. No game file is touched, nothing is left behind when the game closes.
// How: every file in the game's archives goes through RegisterStreamingFile(out slot, handle) when its archive is mounted. handle = archive << 16 | entry.
//   The game also has a "raw" collection for loose files, whose handles are < 0x10000. We let it open our file (GetEntryIndex) and, when the archive
//   entry with the same type (2 = .zdr) and the same name comes by, pass on the loose file's handle instead. From then on the game itself reads, places,
//   uses and frees our file like its own; we never own any of that memory. Same way as VISE's stream_hook.cpp, whose replaced wheel rims showed up on this build.
// Too late for that (archive already mounted)? With "late = 1" the handle of an existing, not loaded slot is changed (SetObjectHandle). Never seen working, so off by default.
// models.txt (in the pack): "stock model | our file" (our file is models/ in the pack), "stock model | -" only reports what the game has under that name.
// models-state.txt: "trying X" is written before X is loaded the first time. Still there at the next start: one more try ("again", the game may just have been closed). There twice: all of this stays off until the file is deleted.
namespace models {
typedef uint16_t u16;
static const u32 &R_REG = AT(0x258E220), &R_RAW = AT(0x7BC7FC0), &R_RAWVT = AT(0x631CDD0), &R_REGISTRY = AT(0x98D4B30), &R_COLLECTION = AT(0x4EFC9F0), &R_HASH32 = AT(0x9ED480), &R_HASH64 = AT(0x1FBF160), &R_MODULE = AT(0x55AEC90), &R_SLOT = AT(0x4D9EDB0), &R_LOADED = AT(0x4E51F40), &R_SETHANDLE = AT(0x5561790), &R_SETRES = AT(0x55AEC40);
enum : u32 { DRAWABLE = 2, NOSLOT = 0x0FFFFFFF };
enum : u32 { V_INDEX = 0x2A8, V_HASH32 = 0x2B0, V_HASH64 = 0x2B8, V_TYPE = 0x2C0, V_RESOURCE = 0x308 };
const u8 P[16] = {0x41,0x57,0x41,0x56,0x41,0x55,0x41,0x54,0x56,0x57,0x55,0x53,0x48,0x83,0xEC,0x48};
struct Info { u32 type, h32; u64 h64; bool res; };
struct M { char stock[72], file[72]; u64 h64, mark; u32 h32, raw; bool give, extra, good, loaded, told; std::atomic<u64> seen; std::atomic<u32> given, slot; double at, calm; };
M g_m[160]; int g_n = 0; bool g_late = false; std::atomic<bool> g_on{false}, g_ready{false}; std::atomic<int> g_fault{0}; std::atomic<u32> g_calls{0};
typedef u32* (*RegFn)(u32*, u32); RegFn g_reg = nullptr;

u64 mm64(const char* p, size_t n) {                                     // the game's 64 bit name: first half of Murmur3 128
    const u64 a = 0x87c37b91114253d5ull, b = 0x4cf5ad432745937full; u64 x = 0, y = 0; const size_t all = n;
    const auto r = [](u64 v, int s) { return (v << s) | (v >> (64 - s)); }; const auto f = [](u64 k) { k ^= k >> 33; k *= 0xff51afd7ed558ccdull; k ^= k >> 33; k *= 0xc4ceb9fe1a85ec53ull; return k ^ (k >> 33); };
    for (; n >= 16; p += 16, n -= 16) { u64 k, l; memcpy(&k, p, 8); memcpy(&l, p + 8, 8); x ^= r(k * a, 31) * b; x = (r(x, 27) + y) * 5 + 0x52dce729; y ^= r(l * b, 33) * a; y = (r(y, 31) + x) * 5 + 0x38495ab5; }
    u8 t[16]{}; memcpy(t, p, n); u64 k, l; memcpy(&k, t, 8); memcpy(&l, t + 8, 8); if (n > 8) y ^= r(l * b, 33) * a; if (n) x ^= r(k * a, 31) * b;
    x ^= all; y ^= all; x += y; y += x; x = f(x); y = f(y); return x + y;
}
u32 joaat(const char* s) { u32 h = 0; for (; *s; ++s) { h += u8(*s); h += h << 10; h ^= h >> 6; } h += h << 3; h ^= h >> 11; return h + (h << 15); }
bool in_code(u64 p) { MEMORY_BASIC_INFORMATION m; return p >= u64(G) && p < u64(G) + gm::g_size && VirtualQuery(reinterpret_cast<void*>(p), &m, sizeof m) && m.State == MEM_COMMIT && (m.Protect & 0xF0) && !(m.Protect & PAGE_GUARD); }
bool function_at(u32 rva) { u8 b[18]; return in_code(u64(G) + rva) && rd(G + rva - 2, b, 18) && (b[1] == 0xCC || b[1] == 0xC3 || b[1] == 0x90 || !b[1]) && b[2] != 0xCC && b[2]; }   // looks like the start of a function

// ---- calls into the game. A fault in there is caught, and ends all of this
template <class F> F at(u32 rva) { return reinterpret_cast<F>(G + rva); }
int fault(u32) { ++g_fault; return EXCEPTION_EXECUTE_HANDLER; }
bool bind_file(u8* raw, const char* path, u32* idx, Info* o) {
    __try { u8* const vt = *reinterpret_cast<u8**>(raw);
        *idx = (*reinterpret_cast<u16 (**)(void*, const char*)>(vt + V_INDEX))(raw, path); if (*idx == 0xFFFF) return true;
        o->type = (*reinterpret_cast<u32 (**)(void*, u32)>(vt + V_TYPE))(raw, *idx); o->h32 = (*reinterpret_cast<u32 (**)(void*, u32)>(vt + V_HASH32))(raw, *idx);
        o->h64 = (*reinterpret_cast<u64 (**)(void*, u32)>(vt + V_HASH64))(raw, *idx); o->res = (*reinterpret_cast<u8 (**)(void*, u32)>(vt + V_RESOURCE))(raw, *idx) != 0; return true;
    } __except (fault(GetExceptionCode())) { return false; }
}
M* find(u64 h) { for (int i = 0; i < g_n; ++i) if (g_m[i].h64 == h) return g_m + i; return nullptr; }
M* ask(u32 handle, Info* o) {                                           // is this archive entry one of the names we care about
    __try { void* reg = *at<void**>(R_REGISTRY); if (!reg) return nullptr;
        u8* c = static_cast<u8*>(at<void* (*)(void*, u32)>(R_COLLECTION)(reg, handle)); if (!c) return nullptr; u8* const vt = *reinterpret_cast<u8**>(c); if (vt < G || vt >= G + gm::g_size) return nullptr;
        o->h64 = (*reinterpret_cast<u64 (**)(void*, u32)>(vt + V_HASH64))(c, handle); M* const m = find(o->h64); if (!m) return nullptr;
        o->type = (*reinterpret_cast<u32 (**)(void*, u32)>(vt + V_TYPE))(c, handle); o->h32 = (*reinterpret_cast<u32 (**)(void*, u32)>(vt + V_HASH32))(c, handle); return m;
    } __except (fault(GetExceptionCode())) { return nullptr; }
}
u32 slot_of(u32 type, const M& m) {
    __try { u8* const mod = at<u8* (*)(u32)>(R_MODULE)(type); if (!mod) return NOSLOT; u8* const vt = *reinterpret_cast<u8**>(mod); if (vt < G || vt >= G + gm::g_size) return NOSLOT;
        const bool wide = (*reinterpret_cast<u8 (**)(void*)>(vt + 0xC8))(mod) != 0; struct { u32 kind, pad; u64 h; } k = {wide ? 4u : 3u, 0, wide ? m.h64 : m.h32}; u32 local = ~0u, s = ~0u;
        (*reinterpret_cast<void (**)(void*, u32*, const void*)>(vt + 0x10))(mod, &local, &k); if ((local & 0x3FFFFF) == 0x3FFFFF) return NOSLOT;
        at<u32* (*)(u32, u32*, u32)>(R_SLOT)(*reinterpret_cast<u32*>(mod + 8), &s, local); return s < NOSLOT ? s : NOSLOT;
    } __except (fault(GetExceptionCode())) { return NOSLOT; }
}
bool is_loaded(u32 s) { __try { return at<u8 (*)(u32)>(R_LOADED)(s) != 0; } __except (fault(GetExceptionCode())) { return true; } }
bool set_handle(u32 s, u32 raw) { __try { u32 i = s; at<void (*)(u32*, u32)>(R_SETHANDLE)(&i, raw); at<void (*)(u32, u8)>(R_SETRES)(s, 1); return true; } __except (fault(GetExceptionCode())) { return false; } }

// ---- state file
char g_now[80] = "ok"; using one::slurp; using one::spit; std::wstring g_live; std::wstring state_file() { return one::g_cache + L"models-state.txt"; }
bool g_again = false;
bool put(const char* s) {                                               // first line: what we are doing; then the files that worked before
    snprintf(g_now, sizeof g_now, "%s", s); std::string o = std::string(s) + (g_again ? "\r\nagain\r\n" : "\r\n"); char b[140];
    for (int i = 0; i < g_n; ++i) if (g_m[i].good) { snprintf(b, sizeof b, "good %s %016llX\r\n", g_m[i].stock, (unsigned long long)g_m[i].mark); o += b; }
    return spit(state_file(), o);
}
bool trying(const M& m) { return !strncmp(g_now, "trying ", 7) && !strcmp(g_now + 7, m.stock); }
void about_to_load(M& m, double t) { if (m.good || trying(m) || strcmp(g_now, "ok")) return; char b[90]; snprintf(b, sizeof b, "trying %s", m.stock); put(b); m.at = t; }

// ---- start
const char* odd(const std::string& f) {                                 // "" = a drawable file as this build has them
    u32 h[4]; if (f.size() < 16 + 0x100) return "too short"; memcpy(h, f.data(), 16); const u64 v = h[2] & ~15u, p = h[3] & ~15u;
    if (memcmp(f.data(), "RSC8", 4) || h[1] != 0x1FB1) return "not a drawable of this game version"; if (v < 0x100 || 16 + v + p != f.size()) return "cut off"; if (p >= 16u << 20) return "too big";
    for (int o : {0x10, 0x50, 0xA8}) { u64 q; memcpy(&q, f.data() + 16 + o, 8); if (q < 0x50000000ull || q >= 0x50000000ull + v) return "damaged"; } return "";
}
bool plain(const std::string& s, bool dot) { if (s.empty() || s.size() > 64) return false; for (char c : s) if (!((c >= 'a' && c <= 'z') || (c >= '0' && c <= '9') || c == '_' || (dot && (c == '.' || c == '-' || (c >= 'A' && c <= 'Z'))))) return false; return s.find("..") == std::string::npos; }
void add(const std::string& stock, const std::string& file, bool extra) {
    if (g_n >= int(sizeof g_m / sizeof *g_m)) return; const u64 h = mm64(stock.data(), stock.size()); if (find(h)) return; M& m = g_m[g_n];
    snprintf(m.stock, sizeof m.stock, "%s", stock.c_str()); snprintf(m.file, sizeof m.file, "%s", file.c_str()); m.h64 = h; m.h32 = joaat(m.stock); m.raw = 0xFFFF; m.slot = NOSLOT; m.extra = extra; m.give = false; ++g_n;
}
bool read_list() {
    std::string all; if (!one::read("models.txt", all)) return false; int line = 0;
    const auto trim = [](std::string s) { while (!s.empty() && u8(s.back()) <= 32) s.pop_back(); size_t i = 0; while (i < s.size() && u8(s[i]) <= 32) ++i; return s.substr(i); };
    for (size_t i = 0; i < all.size();) { size_t e = all.find('\n', i); if (e == std::string::npos) e = all.size(); const std::string l = trim(all.substr(i, e - i)); i = e + 1; ++line; if (l.empty() || l[0] == '#') continue;
        if (l == "late = 1" || l == "late=1") { g_late = true; continue; }
        const size_t b = l.find('|'); const std::string s = trim(l.substr(0, b)), f = b == std::string::npos ? "" : trim(l.substr(b + 1)); if (!plain(s, false) || !(f == "-" || plain(f, true))) { say("models.txt line %d is not right, skipped", line); continue; }
        add(s, f == "-" ? "" : f, false); if (f != "-") { add(s + "_hi", f, true); add(s + "_mid", f, true); } }   // some models have a close and a middle version in files of their own
    return g_n > 0;
}
void prepare() {                                                       // our files, under the stock name: the game takes the name from the file name. Written once, looked over at every start
    if (!read_list()) return; g_live = one::model_folder(); if (g_live.empty()) { say("models: no folder with a plain name to put them in, the game keeps its own"); return; } std::string a; const char* had = "";
    for (int i = 0; i < g_n; ++i) { M& m = g_m[i]; if (!m.file[0]) continue;
        if (strcmp(had, m.file)) { had = m.file; if (!one::read(std::string("models/") + m.file, a)) { a.clear(); say("model %s: our file %s is not there, the game keeps its own", m.stock, m.file); continue; } if (const char* w = odd(a); *w) { say("model %s: our file %s is %s, the game keeps its own", m.stock, m.file, w); a.clear(); } } if (a.empty()) continue;
        if (!one::put_file(g_live + std::wstring(m.stock, m.stock + strlen(m.stock)) + L".zdr", a)) { say("model %s: could not write our copy, the game keeps its own", m.stock); continue; }
        m.mark = servezmt::fnv(reinterpret_cast<const u8*>(a.data()), a.size()); m.give = true; }
}
// Does the game look files of this type up by the long name? The archives do not give the short name (first real run: right type and long name, other short name).
int wide_names() { static std::atomic<int> k{-1}; if (k >= 0) return k; __try { u8* const mod = at<u8* (*)(u32)>(R_MODULE)(DRAWABLE); if (!mod) return 0; u8* const vt = *reinterpret_cast<u8**>(mod); if (vt < G || vt >= G + gm::g_size) return 0; k = (*reinterpret_cast<u8 (**)(void*)>(vt + 0xC8))(mod) != 0; return k; } __except (fault(GetExceptionCode())) { return 0; } }
u32* on_register(u32* out, u32 handle) {
    Info q{}; M* m = nullptr; ++g_calls; if (handle >> 16 && g_on.load(std::memory_order_acquire) && !g_fault && !g_dead) m = ask(handle, &q);
    if (m) { m->seen |= 1ull << (q.type < 63 ? q.type : 63); if (!m->give || q.type != DRAWABLE) m = nullptr;
        else if (q.h32 != m->h32 && !wide_names()) { if (!m->told) { m->told = true; say("model %s: the archive calls it %08X, not %08X, and the game goes by that, not used", m->stock, q.h32, m->h32); } m = nullptr; } }
    u32* r = g_reg(out, m ? m->raw : handle); if (!m || !out) return r;
    if (*out >= NOSLOT) { m->give = false; say("model %s: the game did not take ours, it gets its own back", m->stock); return g_reg(out, handle); }
    m->slot = *out; if (!m->given++) more("model %s: ours goes in, slot %u, was %08X, now %u (short name %08X)", m->stock, *out, handle, m->raw, q.h32); return r;
}
DWORD WINAPI arm(void*) {
    u8 b[16]; u8* raw = nullptr, *vt = nullptr; u64 fn; const double t0 = now();
    if (!gm::all(R_REG, R_RAW, R_RAWVT, R_REGISTRY, R_COLLECTION, R_HASH32, R_HASH64, R_MODULE, R_SLOT, R_LOADED, R_SETHANDLE, R_SETRES)) { say("models: the game's file part looks different here, the emote props stay off"); return 0; }
    while (!(rd(G + R_RAW, &raw, 8) && raw && rd(raw, &vt, 8) && vt == G + R_RAWVT)) { if (now() - t0 > 300) { say("models: the game's loose file part never came up, nothing was changed"); return 0; } Sleep(20); }
    for (int k = 0; k < 5 && !same_code(G, R_REG, P, 16); ++k) Sleep(10); if (!rd(G + R_REG, b, 16) || (!same_code(G, R_REG, P, 16) && !gm::sure(R_REG))) { say("models: the file register code is not what this was made for (%02X %02X %02X), nothing was changed", b[0], b[1], b[2]); return 0; }
    for (u32 o : {V_INDEX, V_HASH32, V_HASH64, V_TYPE, V_RESOURCE}) if (!rd(vt + o, &fn, 8) || !in_code(fn) || (o == V_HASH32 && fn != u64(G) + R_HASH32) || (o == V_HASH64 && fn != u64(G) + R_HASH64)) { say("models: function %X of the loose file part is not what this was made for, nothing was changed", o); return 0; }
    for (u32 f : {R_COLLECTION, R_MODULE, R_SLOT, R_LOADED, R_SETHANDLE, R_SETRES}) { if (!function_at(f)) { say("models: no function at +%08X, nothing was changed", f); return 0; }
        rd(G + f, b, 16); char h[40]; for (int i = 0; i < 16; ++i) snprintf(h + i * 2, 3, "%02X", b[i]); more("models: code at +%08X: %s", f, h); }      // written down, so a later version can check it to the byte
    if (!put("trying start")) { say("models: cannot write models-state.txt, so this stays off"); return 0; }
    int ours = 0;
    for (int i = 0; i < g_n; ++i) { M& m = g_m[i]; if (!m.give) continue; m.give = false; std::string p(g_live.begin(), g_live.end()); p += m.stock; p += ".zdr";
        Info q{}; u32 idx = 0xFFFF; if (!bind_file(raw, p.c_str(), &idx, &q)) { say("models: the game failed while opening %s, nothing was changed", m.stock); put("ok"); return 0; }
        if (idx == 0xFFFF || q.type != DRAWABLE || q.h32 != m.h32 || q.h64 != m.h64 || !q.res) { say("model %s: the game reads our file as entry %X type %u name %016llX resource %d, not used", m.stock, idx, q.type, (unsigned long long)q.h64, int(q.res)); continue; }
        m.raw = idx; m.give = true; ++ours; }
    g_on = true; if (!hook(R_REG, P, 8, reinterpret_cast<void*>(&on_register), reinterpret_cast<void**>(&g_reg))) { g_on = false; say("models: the hook could not go in, nothing was changed"); put("ok"); return 0; }
    put("ok"); g_ready = true; say("models: ready after %.1f s, %d of our files opened, %d names watched", now() - t0, ours, g_n); return 0;
}
void start() {
    if (!g_n || g_live.empty()) return;
    u64 mine[160]; for (int i = 0; i < g_n; ++i) { mine[i] = g_m[i].mark; g_m[i].mark = 0; } std::string s; slurp(state_file(), s, 1 << 16); const std::string first = s.substr(0, s.find_first_of("\r\n"));
    for (int i = 0; i < g_n; ++i) { char b[140]; const int n = snprintf(b, sizeof b, "good %s ", g_m[i].stock); const size_t at = s.find(b); if (at != std::string::npos) g_m[i].mark = strtoull(s.c_str() + at + n, nullptr, 16); }
    u64 old[160]; for (int i = 0; i < g_n; ++i) old[i] = g_m[i].mark;
    const bool again = s.find("\nagain") != std::string::npos; if (!first.compare(0, 7, "trying ") && !again) say("models: the game stopped last time at \"%s\", one more try", first.c_str() + 7); g_again = again || !first.compare(0, 7, "trying ");
    if ((again && !first.compare(0, 7, "trying ")) || !first.compare(0, 4, "off ")) { const std::string w = first.substr(first.find(' ') + 1); say("models are off: the game stopped last time at \"%s\". Delete the folder mimis-emotes\\cache to try again", w.c_str()); if (first[0] == 't') spit(state_file(), "off " + w + "\r\n"); return; }
    for (int i = 0; i < g_n; ++i) { g_m[i].mark = mine[i]; g_m[i].good = g_m[i].give && old[i] == g_m[i].mark; }
    if (HANDLE t = CreateThread(nullptr, 0, arm, nullptr, 0, nullptr)) CloseHandle(t);
}

// ---- while the game runs: only inside our tick
double g_t = 0, g_first = 0; bool g_reported = false;
void asked(u64 model) { if (!g_ready || g_fault) return; M* m = find(model); if (m && m->given && !m->loaded) about_to_load(*m, g_t); }      // right before a script call asks for a model
int ready(u64 h) { if (!g_ready || g_fault) return 0; const M* m = find(h); return m && m->given && m->give; }
void report(double t) {
    for (int i = 0; i < g_n; ++i) { M& m = g_m[i]; const u64 s = m.seen; if (m.given) continue;
        if (s & (1ull << DRAWABLE)) { if (!m.file[0]) say("model %s: a file of its own (.zdr), can be replaced", m.stock); else say("model %s: came by, but ours was not used", m.stock); continue; }
        if (s) { say("model %s: the game has it as file type %d%s, a .zdr cannot take its place", m.stock, __builtin_ctzll(s), s & 8 ? " (.zft)" : ""); continue; }
        int k = -1; if (slot_of(DRAWABLE, m) != NOSLOT) k = 2; for (u32 c = 0; c < 64 && k < 0 && !g_fault; ++c) if (slot_of(c, m) != NOSLOT) k = int(c);
        if (k == 2) say("model %s: a file of its own (.zdr), but it was registered before we came%s", m.stock, !m.file[0] ? "" : g_late ? ", changing it once it is not in use" : "; \"late = 1\" in models.txt changes it anyway");
        else if (!m.extra) more(k < 0 ? "model %s: no file of that name, probably packed inside another one, so this cannot replace it" : "model %s: only as file type %d, a .zdr cannot take its place", m.stock, k); }
    more("models: %u files registered since our hook went in", unsigned(g_calls));
}
void tick(double t) {
    if (!g_ready || g_dead) return; if (g_fault) { static bool said = false; if (!said) { said = true; say("models: a call into the game failed, no more changes this time"); if (strcmp(g_now, "ok")) put("ok"); } return; }
    if (!g_first) g_first = t; if (t - g_t < 0.1) return; g_t = t;
    if (!g_reported && t - g_first > 30) { g_reported = true; report(t); }
    static bool done = false; if (done) return;                              // all of them proved good: nothing left to watch
    bool good = false, open_ = false;
    for (int i = 0; i < g_n; ++i) { M& m = g_m[i]; if (!m.give) continue; if (!m.good || g_again || !m.given) open_ = true;
        if (!m.given) {                                                  // the late way
            if (!g_late || !g_reported || m.told) continue; const u32 s = slot_of(DRAWABLE, m); if (s == NOSLOT) { m.told = true; continue; }
            if (is_loaded(s)) { m.calm = 0; continue; } if (!m.calm) m.calm = t; if (t - m.calm < 5 || strcmp(g_now, "ok")) continue;     // 5 s not loaded: so it is not on its way in either
            put("trying start"); if (set_handle(s, m.raw)) { m.slot = s; ++m.given; say("model %s: ours (%s) put into slot %u, the late way", m.stock, m.file, s); } put("ok"); continue; }
        const bool l = is_loaded(m.slot); if (g_fault) break;
        if (l && !m.loaded) { about_to_load(m, t); m.loaded = true; m.at = t; if (!m.told) { m.told = true; more("model %s: ours is in memory now", m.stock); } }
        else if (!l && m.loaded) { m.loaded = false; if (trying(m)) put("ok"); }
        else if (l && (!m.good || g_again) && t - m.at > 10 && (trying(m) || !strcmp(g_now, "ok"))) { m.good = good = true; g_again = false; snprintf(g_now, sizeof g_now, "ok"); more("model %s: 10 s in memory and the game goes on, good", m.stock); }
        else if (!l && trying(m) && t - m.at > 15) { put("ok"); say("model %s: asked for, but the game did not load it", m.stock); } }
    if (!open_ && g_reported && !strcmp(g_now, "ok")) done = true;
    if (good) { char b[80]; memcpy(b, g_now, sizeof b); put(b); }      // one write for all of them
}
}
