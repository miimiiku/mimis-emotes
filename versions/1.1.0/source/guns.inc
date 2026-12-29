// guns.inc: shooting while an emote plays. Inside namespace ew.
// Why a shot was often lost: before every shot the game measures the angle between where the muzzle really points (the gun hangs on the hand, and the hand dances)
// and the place aimed at. More than 22.5 degrees (10 in a few cases) and the gun is not fired: reason 0x1E of the list at +1403497A0, asked from the gun task's +450AA9E0.
// What is done, only while an emote plays and only for you:
//   1. while you aim or shoot, chest, arms, neck and head are where the game wants them, hips and legs go on dancing, the spine between them turns bit by bit.
//      CustomAnim writes its pose in two of the game's steps through one function (its +3110). Before it does, the game's own pose is still there: it is kept and put back.
//      In the second step that is the first one's result plus the game's own aiming of the arm, which is kept that way too.
//   2. that one reason does not count, so that a shot right at the start, while the arms are still on their way, goes off as well. The bullet goes where the crosshair is, as always.
// Nothing runs without an emote: one compare per question, and CustomAnim's function is only entered while it plays.
namespace guns {
typedef uint8_t u8; typedef uint32_t u32; typedef uint64_t u64; using crowd::Q4; using crowd::V3; using crowd::mul; using crowd::conj; using crowd::mix; using crowd::norm;
const u64 AIMING = 0x4A3021953243129D, SHOOTING = 0x32F80E5ECB9E97D7;                  // _IS_PED_AIMING (set by the gun task itself), IS_PED_SHOOTING
const u32 R_ASK = 0x3497A0, R_PED = 0x526E340; const u32 C_WRITE = 0x3110, C_SKEL = 0x55420, C_NOW = 0x410E0, C_FRAMES = 0x55440, C_FRAME = 0x1C328, C_CAVE = 0x408C0;      // R: the game, C: CustomAnim
const u32 OFF_TARGET = 0x1E; const float OVER = .18f, HOLD = .4f; const int SPINE = 9;      // seconds for the arms to go over; how long they stay after the last shot
std::atomic<u64> g_ped{0}; std::atomic<double> g_z{0};                                  // you, while you dance, else 0; see part()
struct Plan { std::atomic<u32> seq{0}; u64 skel = 0, def = 0; int spines = 0, n = 0; uint16_t spine[SPINE], bone[160]; Q4 srest[SPINE], rest[160]; V3 place[160]; };
Plan g_plan[4]; std::atomic<int> g_cur{-1};
double now() { static const double f = [] { LARGE_INTEGER q; QueryPerformanceFrequency(&q); return double(q.QuadPart); }(); LARGE_INTEGER c; QueryPerformanceCounter(&c); return double(c.QuadPart) / f; }
// 0 the emote has the arms, 1 the game has. One number for all threads: z > 0 it goes up since z, z < 0 it is down at -z, 0 nothing to do
float part(double z, double t) { if (z == 0) return 0; float x = float((z > 0 ? t - z : -z - t) / OVER); x = x < 0 ? 0 : x > 1 ? 1 : x; return x * x * (3 - 2 * x); }

// ---- on the game's threads
struct Slot { u8* p; Q4 q; bool own; };                                               // where this step keeps a turn; own: it had one, else it was "as in rest"
bool turn(u8* pool, const u8* idx, int bone, const Q4& rest, Slot& s) {
    uint16_t k[2]; if (!sr::read(u64(idx) + bone * 12ull, k, 4) || k[1] & 0x8000) return false; s.p = pool + k[1] * 4ull; float v[4]; if (!sr::read(u64(s.p), v, 16)) return false;
    u32 m; std::memcpy(&m, v, 4); s.own = m != 0xFFFFFFFF; if (!s.own) { s.q = rest; return true; } const float l = v[0] * v[0] + v[1] * v[1] + v[2] * v[2] + v[3] * v[3]; if (!(l > .8f && l < 1.2f)) return false; s.q = {v[0], v[1], v[2], v[3]}; return true;
}
struct Kept { int spines = 0, n = 0; Q4 chest; Slot spine[SPINE], q[160]; struct { u8* p; V3 v; } at[160]; Q4 srest[SPINE], rest[160]; uint16_t sb[SPINE], bone[160]; };
bool keep(u64 skel, u8* pool, const u8* idx, Kept& k) {
    const int c = g_cur.load(std::memory_order_acquire); if (c < 0 || !pool || !idx) return false; const Plan& p = g_plan[c]; const u32 s = p.seq.load(std::memory_order_acquire); if (s & 1 || p.skel != skel) return false;
    k.spines = p.spines; k.n = p.n; if (k.spines < 2 || k.spines > SPINE || k.n < 0 || k.n > 160) return false; const u64 def = p.def; static_assert(sizeof k.at[0] == 24);
    std::memcpy(k.sb, p.spine, sizeof k.sb); std::memcpy(k.srest, p.srest, sizeof k.srest); std::memcpy(k.bone, p.bone, 2 * k.n); std::memcpy(k.rest, p.rest, 16 * k.n); V3 place[160]; std::memcpy(place, p.place, 12 * k.n);
    std::atomic_thread_fence(std::memory_order_acquire); if (p.seq.load(std::memory_order_relaxed) != s) return false; u64 d = 0; if (!sr::read(skel + 0x18, &d, 8) || d != def) return false;      // another body meanwhile
    k.chest = Q4(); for (int i = 0; i < k.spines; ++i) { if (!turn(pool, idx, k.sb[i], k.srest[i], k.spine[i])) return false; k.chest = i ? mul(k.chest, k.spine[i].q) : k.spine[i].q; }
    for (int i = 0; i < k.n; ++i) {
        if (!turn(pool, idx, k.bone[i], k.rest[i], k.q[i])) k.q[i].p = nullptr; k.at[i].p = nullptr;
        uint16_t w; V3 v; u32 m; if (!sr::read(u64(idx) + k.bone[i] * 12ull, &w, 2) || w & 0x8000 || !sr::read(u64(pool) + w * 4ull, &v, 12)) continue; std::memcpy(&m, &v, 4); if (m == 0xFFFFFFFF) v = place[i]; if (!crowd::fine(v.x) || !crowd::fine(v.y) || !crowd::fine(v.z)) continue; k.at[i] = {pool + w * 4ull, v};
    }
    return true;
}
void put(u8* pool, const u8* idx, const Kept& k, float w) {      // the emote's pose is in now: w of the game's own over it. The chest first, as it stands in the room; what hangs on it then as it was
    Slot d[SPINE]; Q4 g[SPINE]; for (int i = 0; i < k.spines; ++i) { if (!turn(pool, idx, k.sb[i], k.srest[i], d[i])) return; g[i] = i ? mul(g[i - 1], d[i].q) : d[i].q; }
    const Q4 by = norm(mul(mix(g[k.spines - 1], k.chest, w), conj(g[k.spines - 1]))); Q4 up = g[0];      // spine[0] is the root: it stays the emote's
    for (int i = 1; i < k.spines; ++i) { const Q4 to = norm(mul(mix(Q4(), by, float(i) / float(k.spines - 1)), g[i])), q = norm(mul(conj(up), to)); std::memcpy(d[i].p, &q, 16); up = to; }
    for (int i = 0; i < k.n; ++i) {
        Slot e; if (k.q[i].p && turn(pool, idx, k.bone[i], k.rest[i], e)) { const Q4 q = w >= .9999f ? norm(k.q[i].q) : mix(e.q, k.q[i].q, w); if (e.own || k.q[i].own) std::memcpy(e.p, &q, 16); }
        if (!k.at[i].p) continue; V3 v; u32 m; if (!sr::read(u64(k.at[i].p), &v, 12)) continue; std::memcpy(&m, &v, 4); if (m == 0xFFFFFFFF || !crowd::fine(v.x) || !crowd::fine(v.y) || !crowd::fine(v.z)) continue; v = mix(v, k.at[i].v, w); std::memcpy(k.at[i].p, &v, 12);
    }
}
typedef void (*Write)(u64 skel, u8* pool, const u8* idx, int last); Write g_write = nullptr;      // CustomAnim's own
void write(u64 skel, u8* pool, const u8* idx, int last) {
    const double z = g_z.load(std::memory_order_acquire); float w = z == 0 ? 0 : part(z, now()); if (!(w > .001f)) return g_write(skel, pool, idx, last);
    if (last & 0xFF) w = w > 1.f / 3 ? 1 : w * 3;                                         // what is there now has our first step in it already; the aiming the game did on top must not come or go in one jump
    Kept k; const bool ok = keep(skel, pool, idx, k); g_write(skel, pool, idx, last); if (ok) put(pool, idx, k, w);
}
typedef u8 (*Ask)(u64* what, u32 why); Ask g_ask = nullptr;                              // "does this reason stand against it?" what[0]: the ped
u8 ask(u64* what, u32 why) {
    if (why != OFF_TARGET) return g_ask(what, why); const u64 me = g_ped.load(std::memory_order_relaxed); if (!me || what[0] != me) return g_ask(what, why);
    return 0;
}

// ---- on the script tick
u8* g_ca = nullptr; bool g_tried = false; u64 g_def = 0; crowd::Body g_body; int g_under[2048]; bool g_good = false;      // g_under: what is written of a body hangs on its chest
int g_spine[SPINE], g_spines = 0; double g_last = -100, g_from = 0; bool g_up = false, g_nats = false;
void start(int (*hook)(u32, const u8*, u32, void*, void**)) {                            // once, when the game starts
    static const u8 A[14] = {0x41, 0x57, 0x41, 0x56, 0x56, 0x57, 0x53, 0x48, 0x81, 0xEC, 0x60, 0x01, 0x00, 0x00};
    if (!hook || !R_ASK || !hook(R_ASK, A, 14, reinterpret_cast<void*>(ask), reinterpret_cast<void**>(&g_ask))) { g_ask = nullptr; mlog("guns: the game's code differs, some shots may not go off while you dance"); }
    g_nats = pp::has(AIMING) && pp::has(SHOOTING); if (!g_nats) mlog("guns: the game was not found to tell whether you aim, the arms go on dancing then");      // AIMING is asked for in props.inc, with the rest
}
void step_in() {                                               // before an emote starts, for as long as it is not done. CustomAnim's function is not entered then: it leaves at once without a skeleton
    if (g_tried) return; u8* m = reinterpret_cast<u8*>(one::anim()); if (!m || sr::get<u64>(u64(m) + C_SKEL, 1)) return; g_tried = true;
    static const u8 A[7] = {0x41, 0x57, 0xB8, 0x38, 0x24, 0x00, 0x00}, F[18] = {0x48, 0x8B, 0x0D, 0x71, 0x1A, 0x05, 0x00, 0x48, 0x85, 0xC9, 0x74, 0x29, 0x48, 0x85, 0xDB, 0x74, 0x24, 0x48};      // its start; the look at C_SKEL in +39A0
    u8* f = m + C_WRITE; u8* cave = m + C_CAVE; DWORD a = 0, b = 0; bool same = !std::memcmp(f, A, 7) && !std::memcmp(m + 0x39A8, F, 18); for (int i = 0; i < 40; ++i) same = same && !cave[i]; if (!same) { mlog("guns: this CustomAnim is a different build, the arms go on dancing while you aim"); return; }
    if (!VirtualProtect(cave, 40, PAGE_EXECUTE_READWRITE, &a)) return; const u8 far_[6] = {0xFF, 0x25, 0, 0, 0, 0}; const u64 to = u64(reinterpret_cast<void*>(write)), back = u64(f + 7);
    std::memcpy(cave, far_, 6); std::memcpy(cave + 6, &to, 8); std::memcpy(cave + 14, A, 7); std::memcpy(cave + 21, far_, 6); std::memcpy(cave + 27, &back, 8); VirtualProtect(cave, 40, a, &a); FlushInstructionCache(GetCurrentProcess(), cave, 40);
    g_write = reinterpret_cast<Write>(cave + 14); u64 v; std::memcpy(&v, f, 8); u8* p = reinterpret_cast<u8*>(&v); const int32_t rel = int32_t(cave - (f + 5)); p[0] = 0xE9; std::memcpy(p + 1, &rel, 4);
    if (!VirtualProtect(f, 8, PAGE_EXECUTE_READWRITE, &b)) return; InterlockedExchange64(reinterpret_cast<volatile LONG64*>(f), LONG64(v)); VirtualProtect(f, 8, b, &b); FlushInstructionCache(GetCurrentProcess(), f, 8); g_ca = m;
}
bool body(u64 skel) {                                          // the bones of the body on this skeleton: which make up the spine, which hang on the chest
    u64 def = 0, bones = 0, table = 0; uint16_t n = 0; if (!sr::read(skel + 0x18, &def, 8) || !def) return false; if (def == g_def) return g_good; g_def = def; g_good = false;
    if (!sr::read(def + 0x28, &bones, 8) || !sr::read(def + 0x40, &table, 8) || !sr::read(def + 0x6C, &n, 2) || n < 20 || n > 2048) return false; std::vector<u8> b(size_t(n) * 0x50); std::vector<int16_t> p(n); if (!sr::read(bones, b.data(), b.size()) || !sr::read(table, p.data(), p.size() * 2) || !g_body.load(b.data(), p.data(), n)) return false;
    static const u32 want[8] = {crowd::H("skel_spine_root"), crowd::H("skel_spine0"), crowd::H("skel_spine1"), crowd::H("skel_spine2"), crowd::H("skel_spine3"), crowd::H("skel_spine4"), crowd::H("skel_spine5"), crowd::H("skel_spine6")};
    const int arm = g_body.find(crowd::H("skel_r_upperarm")), collar = arm >= 0 ? g_body.par[arm] : -1; int at = collar >= 0 ? g_body.par[collar] : -1; if (at <= 0) return false; const int chest = at; g_spines = 0;      // up from the chest: every bone between must be one of the spine's
    for (; at > 0; at = g_body.par[at]) { bool is = false; for (u32 h : want) is = is || g_body.hash[at] == h; if (!is || g_spines >= SPINE - 1) return false; g_spine[g_spines++] = at; } if (at != 0) return false; g_spine[g_spines++] = 0; std::reverse(g_spine, g_spine + g_spines);
    for (int i = 0; i < n; ++i) { int j = g_body.par[i]; while (j > 0 && j != chest) j = g_body.par[j]; g_under[i] = j == chest; } return g_good = g_spines >= 2;
}
bool plan() {                                                  // what the game's threads need to know; written again only when something in it is new
    const u64 skel = sr::get<u64>(u64(g_ca) + C_SKEL); if (!skel) return g_cur >= 0; if (!body(skel)) { g_cur = -1; return false; } const int f = sr::get<int>(u64(g_ca) + C_NOW, -1); if (f < 0 || f > 3) return g_cur >= 0;
    const u64 at = u64(g_ca) + C_FRAMES + u64(f) * C_FRAME; int n = 0, bone[160]; if (!sr::read(at + 0x10, &n, 4) || n < 1 || n > 160 || !sr::read(at + 0x84, bone, 4 * n)) return g_cur >= 0; uint16_t b[160]; int k = 0; for (int i = 0; i < n; ++i) if (bone[i] > 0 && bone[i] < g_body.n && g_under[bone[i]]) b[k++] = uint16_t(bone[i]);
    static int ring = 0; const int c = g_cur; if (c >= 0 && g_plan[c].skel == skel && g_plan[c].def == g_def && g_plan[c].n == k && !std::memcmp(g_plan[c].bone, b, 2 * k)) return true;
    ring = (ring + 1) & 3; Plan& p = g_plan[ring]; const u32 s = p.seq.load(std::memory_order_relaxed) | 1; p.seq.store(s, std::memory_order_relaxed); std::atomic_thread_fence(std::memory_order_release); p.skel = skel; p.def = g_def; p.spines = g_spines; p.n = k;
    for (int i = 0; i < g_spines; ++i) p.spine[i] = uint16_t(g_spine[i]), p.srest[i] = g_body.rq[g_spine[i]]; for (int i = 0; i < k; ++i) p.bone[i] = b[i], p.rest[i] = g_body.rq[b[i]], p.place[i] = g_body.rp[b[i]];
    p.seq.store(s + 1, std::memory_order_release); g_cur.store(ring, std::memory_order_release); return true;
}
void off() {                                                   // the emote is over
    if (!g_ped.load(std::memory_order_relaxed) && g_z.load(std::memory_order_relaxed) == 0) return; g_ped = 0; g_z = 0; g_cur = -1; g_up = false; g_last = -100;
}
void tick(const Handle& me) {                                  // each tick while an emote plays
    static const u8 A[18] = {0x56, 0x48, 0x83, 0xEC, 0x20, 0xE8, 0x86, 0x8F, 0x1C, 0xFB, 0x48, 0x85, 0xC0, 0x74, 0x1E, 0x48, 0x89, 0xC6}; static int known = -1; const u64 fn = u64(EwGame()) + R_PED; if (known < 0) { u8 b[18]; known = sr::read(fn, b, 18) && !std::memcmp(b, A, 18); }
    if (known && g_ask) { u64 h[2] = {me.a, me.b}; g_ped = reinterpret_cast<u64 (*)(u64*)>(fn)(h); }
    if (!g_nats) return; const double t = now(); const bool shot = Call().h(me).yes(SHOOTING), aims = Call().h(me).yes(AIMING); if (shot || aims) g_last = t; const bool up = t - g_last < (aims ? 1. : double(HOLD));
    const double z = g_z; const bool ok = g_ca && (up || z != 0) && plan(); if (up != g_up || (z == 0 && up && ok)) {
        const float x = z == 0 ? 0 : float(std::fmin(1., std::fmax(0., (z > 0 ? t - z : -z - t) / OVER))); g_up = up; if (up ? ok : z != 0) g_z = up ? t - x * OVER : -(t + x * OVER); }      // from where it is now
    if (!up && z < 0 && t > -z) g_z = 0;
}
}
