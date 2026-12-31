// props.inc: an emote's own models as real objects in the world. EmoteHost hands the game our models under the names of stock props that are
// nowhere to be seen (models.txt). props3d\<emote>.rpl says which objects there are and how they move against the character, in the clip's own time.
// All or nothing: with one missing none are shown.   settings.ini: props=0 (or "Show props" on our Settings page) turns this off, glow_light=0..1000 is the blue light of I'm a Mystery (30)
#include "propcore.h"
namespace pp {
typedef uint8_t u8; typedef uint32_t u32; typedef uint64_t u64;
const u64 COORDS = 0x6C660BB25792A0F9, MOVE = 0x53E25C7ADC65CCAE, TURN = 0x0121BBE16337CEB2, FREEZE = 0x294E68AB82610485, AHEAD = 0xA44F6468DBED263F,      // needed: GET_ENTITY_COORDS, SET_ENTITY_COORDS_NO_OFFSET, SET_ENTITY_ROTATION, FREEZE_ENTITY_POSITION, GET_ENTITY_FORWARD_VECTOR
          LODFAR = 0x58378840A04BF80F, GLOW = 0xF206D80B2D261FB3, BONE_AT = 0xBF1794B1E83F8039, GROUND = 0x9CE61954D5D63565,                                // nice to have: SET_ENTITY_LOD_DIST, DRAW_LIGHT_WITH_RANGE, GET_PED_BONE_COORDS, GET_GROUND_Z_AND_NORMAL_FOR_3D_COORD
          DARK = 0x20D007B80AB8D37F, SCENE = 0x5729033625EDA6F2;                                                                                            // IS_SCREEN_FADED_OUT, IS_CUTSCENE_PLAYING
// npc.inc's functions, looked up together with ours
const u64 NPC[] = {0x73934974EDACB3CB, COORDS};
static const u32 &R_COPY = AT(0x381A110), &R_FREE = AT(0x205D410); const u32 MAX_FIG = 12, MAX_OBJ = 200;
bool g_on = false, c_far = false, c_glow = false, c_bone = false, c_ground = false, c_dark = false, c_scene = false;
struct V3 { float x = 0, y = 0, z = 0; };
V3 operator+(V3 a, V3 b) { return {a.x + b.x, a.y + b.y, a.z + b.z}; } V3 operator-(V3 a, V3 b) { return {a.x - b.x, a.y - b.y, a.z - b.z}; } V3 operator*(V3 a, float k) { return {a.x * k, a.y * k, a.z * k}; }
float dot(V3 a, V3 b) { return a.x * b.x + a.y * b.y + a.z * b.z; } float len(V3 a) { return std::sqrt(dot(a, a)); } bool finite(V3 a) { return std::isfinite(a.x) && std::isfinite(a.y) && std::isfinite(a.z); }

// ---- the crash guard: props-state.txt says "trying" until the first emote with props has run for two seconds. Left behind once: one more try. Twice: off, until the file is deleted
bool g_again = false;
std::wstring state_file() { return one::g_cache + L"props-state.txt"; }
void put(const char* s) { DWORD w; HANDLE f = CreateFileW(state_file().c_str(), GENERIC_WRITE, FILE_SHARE_READ, nullptr, CREATE_ALWAYS, 0, nullptr); if (f != INVALID_HANDLE_VALUE) { WriteFile(f, s, DWORD(strlen(s)), &w, nullptr); CloseHandle(f); } }
void danger(bool on) { static int n = 0; if (on ? n++ == 0 : n > 0 && --n == 0) put(!on ? "ok\r\n" : g_again ? "again\r\n" : "trying\r\n"); }
std::string slurp(const std::wstring& p) { std::string o; HANDLE f = CreateFileW(p.c_str(), GENERIC_READ, FILE_SHARE_READ | FILE_SHARE_WRITE, nullptr, OPEN_EXISTING, 0, nullptr); if (f == INVALID_HANDLE_VALUE) return o; const DWORD n = GetFileSize(f, nullptr); DWORD g = 0; if (n < (32u << 20)) { o.resize(n); ReadFile(f, o.data(), n, &g, nullptr); o.resize(g); } CloseHandle(f); return o; }

// ---- what propcore.h needs from the game
bool call(u64 h, const u64* a, u32 n, u64* r) { Call c; for (u32 i = 0; i < n; ++i) c.u(a[i]); if (!c.run(h)) return false; memcpy(r, c.c.returns, 32); return true; }
bool read(u64 a, void* o, size_t n) { return sr::read(a, o, n); }
u64 tls() { return __readgsqword(0x58); }
bool in_game(u64 p) { const u64 g = u64(EwGame()); return g && p >= g && p < g + gm::g_size; }
u64 program(u64 ctx) { const u64 vt = sr::get<u64>(ctx); if (!in_game(vt)) return 0; const u64 f = sr::get<u64>(vt + 0x20); return in_game(f) ? reinterpret_cast<u64 (*)(u64)>(f)(ctx) : 0; }
void copy(void* o, u64 t) { memset(o, 0, 32); reinterpret_cast<void (*)(void*, u64)>(u64(EwGame()) + R_COPY)(o, t); }
void drop(void* t) { reinterpret_cast<void (*)(void*, int)>(u64(EwGame()) + R_FREE)(t, 0); }
void text(const char* s) { mlog("%s", s); }

// ---- the file (RPL3): header, objects, per track the smallest place and the step, then for every frame and track 6 numbers of 16 bits: place, turn.
// Turn: the three smaller parts of the quaternion, 15 bits each, and in the top bits of the first two which one is left out. Place FFFF FFFF FFFF = parked.
struct Obj { std::string name; u32 track; float x, y; int fig; u64 hash; int kind = 0; V3 sole; };      // x, y: where its figure stands; fig: which figure, -1 = goes with the character
struct Key { float p[3], q[4]; bool parked; };
struct Range { float lo[3], step[3]; };
struct Clip { std::string name; std::vector<Obj> o; std::vector<Range> range; std::string raw; const uint16_t* key = nullptr; u32 nf = 0, nt = 0; float fps = 30, mid[2]{}, floor = -1; int glow = 8; };
struct Sent { float p[3], r[3]; bool any, turned; };                   // what the game was last told about an object
std::unique_ptr<props::Player> g_p; std::shared_ptr<const Clip> g_clip, g_last; std::vector<char> g_held; std::vector<Sent> g_sent; const std::vector<Obj> g_none; float g_mid[2]{}, g_floor = -1;
bool g_up = false, g_try = false, g_fine = false, g_lit = false; int g_shown = 0, g_glow = 8; size_t g_look = 0;
const std::vector<Obj>& objs() { return g_clip ? g_clip->o : g_none; }
bool parse(Clip& c) {                                         // the last track is the character's head, no object uses it
    const std::string& b = c.raw; struct { char m[4]; u32 nf; float fps; u32 nt, no; float mid[2], floor, spare; } h; if (b.size() < sizeof h) return false; memcpy(&h, b.data(), sizeof h);
    if (memcmp(h.m, "RPL3", 4) || h.nf < 2 || h.nf > 40000 || h.nt < 2 || h.nt > MAX_OBJ + 1 || h.no < 1 || h.no > MAX_OBJ || !(h.fps >= 1 && h.fps <= 240) || !(std::fabs(h.mid[0]) < 9 && std::fabs(h.mid[1]) < 9 && h.floor > -3 && h.floor < 0) || b.size() != sizeof h + h.no * 80ull + h.nt * sizeof(Range) + u64(h.nf) * h.nt * 12) return false;
    const char* p = b.data() + sizeof h;
    for (u32 i = 0; i < h.no; ++i, p += 80) {
        Obj o; if (p[63]) return false; o.name = p; memcpy(&o.track, p + 64, 4); memcpy(&o.x, p + 68, 4); memcpy(&o.y, p + 72, 4); memcpy(&o.fig, p + 76, 4);
        if (o.name.empty() || o.track + 1 >= h.nt || o.fig >= int(MAX_FIG) || !(std::fabs(o.x) < 50 && std::fabs(o.y) < 50)) return false;
        o.hash = props::model_hash(o.name); if (o.name.size() < 44) { memcpy(&o.kind, p + 44, 4); memcpy(&o.sole, p + 48, 12); if (o.kind < 0 || o.kind > 2 || !finite(o.sole) || len(o.sole) > 9) { o.kind = 0; o.sole = V3(); } }      // kind 1: a foot, 2: a whole figure, sole: its bottom
        c.o.push_back(o);
    }
    c.range.resize(h.nt); memcpy(c.range.data(), p, h.nt * sizeof(Range)); p += h.nt * sizeof(Range);
    for (const Range& r : c.range) for (int i = 0; i < 3; ++i) if (!(std::fabs(r.lo[i]) < 60 && r.step[i] >= 0 && r.step[i] < .002f)) return false;      // with that no number in the file can be a bad place or turn
    c.key = reinterpret_cast<const uint16_t*>(p); c.nf = h.nf; c.nt = h.nt; c.fps = h.fps; memcpy(c.mid, h.mid, 8); c.floor = h.floor; return true;
}
Key key_at(const Clip& c, u32 frame, u32 track) {
    const uint16_t* w = c.key + (size_t(frame) * c.nt + track) * 6; const Range& r = c.range[track]; Key k; k.parked = (w[0] & w[1] & w[2]) == 0xFFFF; for (int i = 0; i < 3; ++i) k.p[i] = r.lo[i] + r.step[i] * float(w[i]);
    const u32 out = (w[3] >> 15) | (w[4] >> 15) << 1; float s = 0; for (u32 i = 0, n = 0; i < 4; ++i) if (i != out) { const float v = (float(w[3 + n++] & 0x7FFF) - 16383.f) * (.70710678f / 16383.f); k.q[i] = v; s += v * v; } k.q[out] = std::sqrt(std::fmax(0.f, 1 - s)); return k;
}
struct At { u32 a, b; float u; };
At at_time(const Clip& c, float clip) { const float q = std::fmax(0.f, std::fmin(clip * c.fps, float(c.nf) - 1.001f)); const u32 k = u32(q); return {k, k + 1, q - float(k)}; }

// The file is read on a thread of its own, one per emote, so the game does not wait for it. The last one stays in memory: the same emote again starts at once.
std::mutex g_load_mu; u32 g_load_seq = 0; std::shared_ptr<const Clip> g_loaded; bool g_waiting = false;      // g_load_mu guards g_load_seq and g_loaded
DWORD WINAPI load_thread(LPVOID a) {
    std::unique_ptr<std::pair<u32, std::string>> job(static_cast<std::pair<u32, std::string>*>(a)); auto c = std::make_shared<Clip>(); c->name = job->second;
    c->raw = one::take("props3d/" + c->name + ".rpl"); if (!parse(*c)) c->o.clear();                                                                  // empty = not right
    c->glow = std::min(1000, int(GetPrivateProfileIntW(L"EmoteWheel", L"glow_light", 30, (g_dir + L"settings.ini").c_str())));
    std::lock_guard<std::mutex> l(g_load_mu); if (g_load_seq == job->first) g_loaded = c; return 0;
}

u64 two(float a, float b) { u32 x, y; memcpy(&x, &a, 4); memcpy(&y, &b, 4); return u64(y) << 32 | x; }
#include "feet.inc"

// ---- start and end of an emote
bool has(u64 h) { static auto* f = reinterpret_cast<int (*)(u64)>(reinterpret_cast<void*>(GetProcAddress(one::host(), "EmoteHost_HasNative"))); return f && f(h); }
void start() {                                                // the game functions are looked up in one go: EmoteHost does that only once
    std::vector<u64> need(std::begin(props::HASH), std::end(props::HASH)); for (u64 x : {COORDS, MOVE, TURN, FREEZE, AHEAD}) need.push_back(x); std::vector<u64> h = need; for (u64 x : {LODFAR, GLOW, BONE_AT, GROUND, DARK, SCENE}) h.push_back(x); for (u64 x : NPC) if (x != COORDS) h.push_back(x); for (u64 x : {0x4A3021953243129Dull, 0x32F80E5ECB9E97D7ull}) h.push_back(x);      // the last two: do you aim, do you shoot, for guns.inc
    for (u64 x : {0xEEACAC53A52DC2BFull, 0xF8453B7B0E991B7Bull, 0xC7E07B7D44331FF4ull, 0x9959D871B7A60E03ull, 0x516322E6F37A93FDull, 0xDB77266A4B13AB46ull, 0xA837DD93CB2953EEull,
        0x7F07AEBCA854B5CFull, 0xB0D524675C56D663ull, 0x1F7B846F1396CA14ull, 0xFF376882F3C34D19ull, 0x37863328D6A1C331ull}) h.push_back(x);      // react.inc
    auto* add = reinterpret_cast<int (*)(const u64*, int)>(reinterpret_cast<void*>(GetProcAddress(one::host(), "EmoteHost_AddNatives"))); if (!add) return; add(h.data(), int(h.size())); c_dark = has(DARK); c_scene = has(SCENE);
    const std::string was = slurp(state_file());
    if (!was.compare(0, 5, "again") || !was.compare(0, 3, "off")) { put("off\r\n"); mlog("props are off: the game stopped while making one last time. Delete props-state.txt to try again"); return; }
    if (!was.compare(0, 6, "trying")) { g_again = true; mlog("props: the game stopped while making one last time, one more try"); }      // could also have been closed in that moment
    for (u64 x : need) if (!has(x)) { mlog("props are off: the game has no function %016llX", (unsigned long long)x); return; }
    c_far = has(LODFAR); c_glow = has(GLOW); c_bone = has(BONE_AT); c_ground = has(GROUND); g_on = true; mlog("props are on");
}
void tried() { if (g_try) { g_try = false; danger(false); } }
int g_fix_n = 0; V3 g_e, g_ee, g_pm, g_pq, g_fix, g_ahead;
bool exists(const std::string& n) { return one::has("props3d/" + n + ".rpl"); }
void ready() {                                                // the file is in: ask the game for the objects
    const Clip& c = *g_clip; const char* n = c.name.c_str(); if (c.o.empty()) { mlog("props: %s.rpl is not right", n); g_clip = nullptr; return; }
    static auto* given = reinterpret_cast<int (*)(u64)>(reinterpret_cast<void*>(GetProcAddress(one::host(), "EmoteHost_ModelReady")));
    for (const Obj& o : c.o) if (!given || !given(o.hash)) { mlog("props: %s of %s did not go into the game", o.name.c_str(), n); g_clip = nullptr; return; }      // never put a trailer next to the player
    if (!g_p) g_p = std::make_unique<props::Player>(props::Env{call, read, tls, program, copy, drop, text, danger});
    std::vector<props::Def> d; for (const Obj& o : c.o) d.push_back({o.name, o.hash});
    memcpy(g_mid, c.mid, 8); g_floor = c.floor; g_lit = c_glow && c.name == "BAE_ImAMystery"; g_glow = c.glow;
    g_last = g_clip; g_held.assign(d.size(), 0); g_sent.assign(d.size(), Sent{}); g_up = false; g_look = 0; g_shown = g_fix_n = 0; g_e = g_ee = g_pm = g_pq = g_fix = V3(); feet_begin();
    g_p->begin(d); if (!g_fine && !g_try) { g_try = true; danger(true); } mlog("props: %s, asking for %d objects", n, int(d.size()));
}
void begin(const std::string& file) {
    if (!g_on || !gm::all(R_COPY, R_FREE)) return; const std::string n = file.substr(0, file.rfind('.')); 
    if (g_last && g_last->name == n) { g_clip = g_last; ready(); return; }
    if (!exists(n)) return; u32 seq; { std::lock_guard<std::mutex> l(g_load_mu); seq = ++g_load_seq; g_loaded = nullptr; }
    g_last = nullptr; auto* job = new std::pair<u32, std::string>(seq, n); HANDLE t = CreateThread(nullptr, 0, load_thread, job, 0, nullptr); if (!t) { delete job; return; } CloseHandle(t); g_waiting = true;
}
void wait_file() { std::lock_guard<std::mutex> l(g_load_mu); if (g_loaded) { g_clip = std::move(g_loaded); g_loaded = nullptr; g_waiting = false; } }
void end() { if (g_waiting) { g_waiting = false; std::lock_guard<std::mutex> l(g_load_mu); ++g_load_seq; g_loaded = nullptr; } g_clip = nullptr; g_up = false; if (g_p) g_p->end(); tried(); }
void lose(size_t i) { mlog("props: %s is missing, all taken away", objs()[i].name.c_str()); end(); }

// ---- every tick
bool vec(Call& c, u64 h, V3& o) { if (!c.run(h) || c.c.return_count < 2) return false; memcpy(&o.x, c.c.returns, 12); return finite(o); }
// atan2, good to a few millionths of a radian
float angle(float y, float x) {
    const float ay = std::fabs(y), ax = std::fabs(x), big = std::fmax(ax, ay); if (big < 1e-12f) return 0; const float a = std::fmin(ax, ay) / big, s = a * a;
    float r = ((((((((.0028662257f * s - .0161657367f) * s + .0429096138f) * s - .0752896400f) * s + .1065626393f) * s - .1420889944f) * s + .1999355085f) * s - .3333314528f) * s) * a + a;
    if (ay > ax) r = 1.57079633f - r; if (x < 0) r = 3.14159265f - r; return y < 0 ? -r : r;
}
// Where a track is right now, turned to the character's view. Several figures share a track, so it is worked out once a tick.
struct Pose { V3 p; float r[3], R[3][3]; bool parked; }; std::vector<Pose> g_pose;
void pose(const Clip& c, const At& t, u32 track, V3 right, V3 fwd, Pose& o) {      // r: x, y, z in radians; the game turns by z, then x, then y
    const Key A = key_at(c, t.a, track), B = key_at(c, t.b, track); const float u = t.u; o.parked = A.parked || B.parked; if (o.parked) return;      // no way there or back
    float w[4], s = 0, d = 0; o.p = {A.p[0] + (B.p[0] - A.p[0]) * u, A.p[1] + (B.p[1] - A.p[1]) * u, A.p[2] + (B.p[2] - A.p[2]) * u}; for (int i = 0; i < 4; ++i) d += A.q[i] * B.q[i];
    for (int i = 0; i < 4; ++i) { w[i] = A.q[i] + ((d < 0 ? -B.q[i] : B.q[i]) - A.q[i]) * u; s += w[i] * w[i]; } s = 1 / std::sqrt(std::fmax(s, 1e-9f)); for (float& x : w) x *= s;
    const float x = w[0], y = w[1], z = w[2], q = w[3]; const float M[3][3] = {{1 - 2 * (y * y + z * z), 2 * (x * y - z * q), 2 * (x * z + y * q)}, {2 * (x * y + z * q), 1 - 2 * (x * x + z * z), 2 * (y * z - x * q)}, {2 * (x * z - y * q), 2 * (y * z + x * q), 1 - 2 * (x * x + y * y)}};
    for (int j = 0; j < 3; ++j) { o.R[0][j] = right.x * M[0][j] + fwd.x * M[1][j]; o.R[1][j] = right.y * M[0][j] + fwd.y * M[1][j]; o.R[2][j] = M[2][j]; }
    const auto& R = o.R; const float sx = std::fmax(-1.f, std::fmin(1.f, R[2][1])); o.r[0] = angle(sx, std::sqrt(std::fmax(0.f, 1 - sx * sx))); if (std::fabs(sx) < .99995f) { o.r[1] = angle(-R[2][0], R[2][2]); o.r[2] = angle(-R[0][1], R[1][1]); } else { o.r[1] = 0; o.r[2] = angle(R[1][0], R[0][0]); }
}
// a = the character, floor: world height of the ground under a figure's object
V3 place(const Obj& o, const Pose& k, V3 a, V3 right, V3 fwd, float floor) {
    if (k.parked) return {a.x, a.y, a.z - 40}; const V3 at = a + right * (k.p.x + o.x) + fwd * (k.p.y + o.y); return {at.x, at.y, o.fig >= 0 ? floor + k.p.z - g_floor : a.z + k.p.z};
}
V3 bottom(const Obj& o, const Pose& k, V3 at) { return k.parked ? at : V3{at.x + k.R[0][0] * o.sole.x + k.R[0][1] * o.sole.y + k.R[0][2] * o.sole.z, at.y + k.R[1][0] * o.sole.x + k.R[1][1] * o.sole.y + k.R[1][2] * o.sole.z, at.z}; }      // where the object's lowest point is
float clip_time() {                                           // the loader's own time in the clip, so we can never drift away from it. -1: not playing
    const BYTE* play = mm::g_ca ? *reinterpret_cast<BYTE**>(mm::g_ca + mm::R_PLAY) : nullptr; if (!play) return -1;
    const float t = *reinterpret_cast<const float*>(play + 0x27C); return std::isfinite(t) && t >= 0 ? t : -1;
}
// Where the game says the head is, against where we think it is. If the difference stays the same while the head moves, it is a real offset and we take it over.
void head_fix(const props::Ent& me, V3 at, V3 ahead, V3 right, float clip) {
    V3 h; Call c; if (!vec(c.u(me.a).u(me.b).u(31086).u(0).u(0), BONE_AT, h) || std::fabs(h.x) + std::fabs(h.y) + std::fabs(h.z) < .01f || len(h - at) > 4) return;
    const Clip& c_ = *g_clip; const At t = at_time(c_, clip); const Key A_ = key_at(c_, t.a, c_.nt - 1), B_ = key_at(c_, t.b, c_.nt - 1); const float *A = A_.p, *B = B_.p; const V3 q{A[0] + (B[0] - A[0]) * t.u, A[1] + (B[1] - A[1]) * t.u, A[2] + (B[2] - A[2]) * t.u};
    const V3 rel = h - at, e = V3{dot(rel, right), dot(rel, ahead), rel.z} - q; const float k = 1.f / float(std::min(++g_fix_n, 90)); g_e = g_e + (e - g_e) * k; g_ee = g_ee + (V3{e.x * e.x, e.y * e.y, e.z * e.z} - g_ee) * k; g_pm = g_pm + (q - g_pm) * k; g_pq = g_pq + (V3{q.x * q.x, q.y * q.y, q.z * q.z} - g_pq) * k;
    const float ve = g_ee.x + g_ee.y + g_ee.z - dot(g_e, g_e), vp = g_pq.x + g_pq.y + g_pq.z - dot(g_pm, g_pm); if (g_fix_n > 45 && ve < .012f && ve < vp * .5f && len(g_e) < .6f) g_fix = g_fix + (g_e - g_fix) * .06f;
}
bool busy() { return g_waiting || (g_p && !g_p->idle()); }      // false: tick has nothing to do
void tick(double dt, bool paused, const props::Ent& me) {
    if (g_waiting) { wait_file(); if (!g_waiting && g_clip) ready(); } if (!g_p || g_p->idle()) return;
    V3 at; { Call c; if (!vec(c.u(me.a).u(me.b).u(0), COORDS, at)) return; }
    g_p->tick(dt, &at.x, paused); if (!g_clip) return; const std::shared_ptr<const Clip> keep = g_clip; const Clip& c = *keep; const std::vector<Obj>& obj = c.o; const size_t count = obj.size();
    if (!g_up) { size_t n = 0;
        for (size_t i = 0; i < count; ++i) { props::Ent e; const int s = g_p->state(i, e); if (s < 0) { lose(i); return; }
            if (s > 0) { ++n; if (!g_held[i]) { g_held[i] = 1; Call().u(e.a).u(e.b).u(1).run(FREEZE); if (c_far) Call().u(e.a).u(e.b).i(500).run(LODFAR); } } }
        if (n == count) { g_up = true; mlog("props: all %d objects are in the world", int(n)); } }
    if (paused || !g_up) return;
    if (!(g_shown & 3) && ((c_scene && Call().yes(SCENE)) || (c_dark && Call().yes(DARK)))) { end(); return; }
    const float clip = clip_time(); if (clip < 0) return;
    V3 ahead; { Call c2; if (!vec(c2.u(me.a).u(me.b), AHEAD, ahead)) return; } ahead.z = 0; if (len(ahead) < .05f) ahead = g_ahead; if (len(ahead) < .05f) return; ahead = ahead * (1 / len(ahead)); g_ahead = ahead; const V3 right{ahead.y, -ahead.x, 0};
    if (c_bone && g_shown > 20 && (g_shown < 400 || !(g_shown & 3))) head_fix(me, at, ahead, right, clip);
    const V3 a = at + right * g_fix.x + ahead * g_fix.y + V3{0, 0, g_fix.z};
    // The game takes them away all at once (a script ended, a save was loaded), so a few a tick are looked at. Moving one that is gone does nothing.
    for (size_t i = 0, n = 1 + count / 16; i < n; ++i) { if (g_look >= count) g_look = 0; if (!g_p->alive(g_look)) { lose(g_look); return; } ++g_look; }
    const At t = at_time(c, clip); g_pose.resize(c.nt); for (u32 i = 0; i + 1 < c.nt; ++i) pose(c, t, i, right, ahead, g_pose[i]);
    float floor[MAX_OBJ]; for (size_t i = 0; i < count; ++i) floor[i] = a.z + g_floor;
    if (!g_feet.empty()) { plane_now(a, a.z + g_floor); float body[MAX_FIG], foot[MAX_OBJ]; for (float& z : body) z = g_plane.at.z;
        for (Foot& f : g_feet) { const Obj& o = obj[f.obj]; const Pose& k = g_pose[o.track]; if (o.kind) f.last = bottom(o, k, place(o, k, a, right, ahead, 0)); else f.last = a + right * (o.x + g_mid[0]) + ahead * (o.y + g_mid[1]); }
        feet_tick(dt, body, foot); for (size_t i = 0; i < count; ++i) if (obj[i].fig >= 0) floor[i] = body[obj[i].fig]; for (size_t i = 0; i < g_feet.size(); ++i) if (obj[g_feet[i].obj].kind == 1) floor[g_feet[i].obj] = foot[i]; }
    if (++g_shown > 120) { g_fine = true; tried(); }
    V3 lit[4]; int nl = 0;                                    // up to four blue lights where the glowing pieces are, half a metre apart: they light up the character and the ground
    for (size_t i = 0; i < count; ++i) {
        props::Ent e; if (g_p->state(i, e) <= 0) continue; const Obj& o = obj[i]; const Pose& k = g_pose[o.track]; const V3 q = place(o, k, a, right, ahead, floor[i]); Sent& was = g_sent[i];
        const float dx = q.x - was.p[0], dy = q.y - was.p[1], dz = q.z - was.p[2], far2 = dx * dx + dy * dy + dz * dz;                        // the game only hears of what changed: a parked one stays until the character is 5 m on, others move by 0.2 mm, turn by 0.02 degrees
        if (!was.any || far2 > (k.parked ? 25.f : 4e-8f)) { Call().u(e.a).u(e.b).u(two(q.x, q.y)).u(two(q.z, 0)).u(0).u(0).u(0).u(0).run(MOVE); was.p[0] = q.x; was.p[1] = q.y; was.p[2] = q.z; }
        if (!k.parked && (!was.turned || std::fabs(k.r[0] - was.r[0]) + std::fabs(k.r[1] - was.r[1]) + std::fabs(k.r[2] - was.r[2]) > 3.5e-4f)) { Call().u(e.a).u(e.b).u(two(k.r[0], k.r[1])).u(two(k.r[2], 0)).i(2).u(1).run(TURN); memcpy(was.r, k.r, 12); was.turned = true; }
        was.any = true;
        if (g_lit && g_glow > 0 && nl < 4 && q.z > a.z - 5) { bool close = false; for (int j = 0; j < nl; ++j) close = close || len(q - lit[j]) < .5f; if (!close) lit[nl++] = q; }
    }
    for (int k = 0; k < nl; ++k) Call().u(two(lit[k].x, lit[k].y)).u(two(lit[k].z, 0)).i(70).i(130).i(255).u(two(2.5f, 0)).u(two(float(g_glow) / float(nl), 0)).run(GLOW);
}
}
