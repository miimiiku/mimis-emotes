// crowd.inc: plays our .ewan clips on other peds, animals too (crowdbeast.h). NOTE: a ped is the game's 16-byte script handle (two cells, as the natives take it), NOT a uint32.
// How: CustomAnim already stands in the two places where the game puts every character's pose together (+48B3530 and +4DA5740), and passes on to the game through two
// pointers of its own. While at least one ped dances here, those two pointers lead through us: for the skeletons we know, our pose goes into the game's scratch pose of
// that one job, right before the game uses it. Nothing in the game and nothing in CustomAnim's code is changed, and with no dancer the pointers are as CustomAnim left
// them, so then this costs nothing at all. What the game threads read is copied out and checked (Frame::seq); they never follow a pointer that we keep.
#pragma once
#include <cstdint>
#include <atomic>
#include <chrono>
#include <condition_variable>
#include <cstdio>
#include <map>
#include <memory>
#include <mutex>
#include <string>
#include <vector>
#include "one.inc"
#include "saferead.inc"
#include "crowdcore.h"
namespace crowd {
struct Ped { uint64_t a = 0, b = 0; };                                                               // the two cells GET_ALL_PEDS-style natives give and .u(a).u(b) passes on
typedef int (*HostHook)(uint32_t rva, const uint8_t* want, uint32_t steal, void* to, void** tramp);   // EmoteHost_Hook. Not needed any more, may be null
bool start(void* game, HostHook hook, void (*log)(const char*));                                     // script tick, ask again until ready() while CustomAnim is still coming up; cheap
bool ready();                                                                                        // false: something did not match, nothing is touched
int capacity();                                                                                      // peds at once
bool play(Ped ped, const char* ewan_file, float phase_seconds, float speed);                         // "BAE_X.ewan"; loads in the background, starts when loaded; again = other clip, with a blend. false: no room / not ready / not a body for this
bool follow(Ped ped, const char* ewan_file, const float* player_clip_time);                          // same clip, in step with *player_clip_time (seconds, read once per frame(); must stay readable until stop, or the next play/follow for this ped)
bool playing(Ped ped);                                                                               // has a place here (also while loading or blending out)
void stop(Ped ped);                                                                                  // blends out
void stop_all();
void frame(double dt);                                                                               // once per script tick; dt 0 while the game is paused. All of these: script tick only
void shutdown();                                                                                     // at once, no blending: plugin unload

// ---- what we know of the two builds
const uint32_t CA_DRIVERS = 0x553F8, CA_COMPOSE = 0x553F0;
static const uint32_t &G_PED = AT(0x526E340), &G_SKEL = AT(0x4E258A0), &G_OWNER = AT(0x5028560);      // OWNER: a ped's own getter for the thing that animates it (ped + 0xD8); that one's +0x80 -> +0x40 is the very skeleton the two pose jobs are handed
const int MAX = 48; const size_t CACHE = 48u << 20;
struct Frame {                                                         // what the game's threads see of one ped: two poses and when they are due
    std::atomic<uint32_t> seq{0}; uint64_t skel = 0, def = 0; uint32_t shared = 0, part = 0, end = 0; int n = 0, pelvis = 0, spine = -1, tail = -1; double t0 = 0, t1 = 0; float w0 = 0, w1 = 0; uint16_t bone[MAXB]; Q4 rest[MAXB]; Pose a, b;
};
struct Shelf { Frame ring[4]; };
Shelf* g_shelf = nullptr;                                              // [MAX], made once, never freed
alignas(64) std::atomic<uint64_t> g_key[MAX]; std::atomic<int> g_cur[MAX]; std::atomic<uint8_t> g_few[256]; std::atomic<double> g_seen[MAX];
std::atomic<uint32_t> g_writes{0};                                     // poses given to the game so far
extern "C" { void* crowd_next_drivers = nullptr; void* crowd_next_compose = nullptr; void crowd_drivers_in(); void crowd_compose_in(); }
inline uint8_t few(uint64_t p) { return uint8_t((p * 0x9E3779B97F4A7C15ull) >> 56); }
inline double now_s() { return std::chrono::duration<double>(std::chrono::steady_clock::now().time_since_epoch()).count(); }

// ---- on the game's threads
void write(int s, uint64_t skel, uint8_t* pool, const uint8_t* idx, bool compose) {
    const Frame& f = g_shelf[s].ring[g_cur[s].load(std::memory_order_acquire) & 3]; const uint32_t q1 = f.seq.load(std::memory_order_acquire); if (q1 & 1) return;
    const int n = f.n; if (n < 1 || n > MAXB || f.skel != skel) return; const double t = now_s(); float u = f.t1 > f.t0 ? float((t - f.t0) / (f.t1 - f.t0)) : 1; if (!(u > 0)) u = 0; if (u > 1) u = 1;
    uint16_t bone[MAXB]; Q4 q[MAXB], rest[MAXB]; std::memcpy(bone, f.bone, sizeof(uint16_t) * n); if (compose) std::memcpy(rest, f.rest, sizeof(Q4) * n); for (int i = 0; i < n; ++i) q[i] = mix(f.a.q[i], f.b.q[i], u);
    const float w = f.w0 + (f.w1 - f.w0) * u; const V3 root = mix(f.a.root, f.b.root, u), pel = f.b.pel, sp = mix(f.a.spine, f.b.spine, u), ta = mix(f.a.tail, f.b.tail, u); const int ipel = f.pelvis, isp = f.spine, ita = f.tail; const uint32_t shared = f.shared, part = f.part, end = f.end; const uint64_t def = f.def;
    std::atomic_thread_fence(std::memory_order_acquire); if (f.seq.load(std::memory_order_relaxed) != q1) return;                   // was being changed: leave the game's own pose this once
    if (!(w > 0 && w <= 1.001f)) return; uint32_t have = 0; uint64_t d = 0; if (!sr::read(skel + 0x1D0, &have, 4) || have != shared || !sr::read(skel + 0x18 + part * 8ull, &d, 8) || d != def) return;
    g_seen[s].store(t, std::memory_order_relaxed); int turns = 0;
    for (int i = 0; i < n; ++i) {
        uint16_t k[2]; if (bone[i] >= end || !sr::read(uint64_t(idx) + bone[i] * 12ull, k, 4)) continue;      // k: where this job keeps the bone's place and turn; top bit: it has none of its own
        if (!(k[1] & 0x8000)) {
            uint8_t* p = pool + k[1] * 4ull; float v[4]; uint32_t mark;
            if (sr::read(uint64_t(p), v, 16)) {
                std::memcpy(&mark, v, 4); Q4 was{v[0], v[1], v[2], v[3]}; bool go = true; if (mark == 0xFFFFFFFF) { go = compose; was = rest[compose ? i : 0]; }      // "as in rest": only the last stage may fill it in
                if (go) { const float l = dot(was, was); if (l > .8f && l < 1.2f) { const Q4 r = w >= .9999f ? q[i] : mix(was, q[i], w); std::memcpy(p, &r, 16); ++turns; } }
            }
        }
        if ((i == 0 || i == ipel || i == isp || i == ita) && !(k[0] & 0x8000)) {
            uint8_t* p = pool + k[0] * 4ull; V3 v; uint32_t mark; if (!sr::read(uint64_t(p), &v, 12)) continue; std::memcpy(&mark, &v, 4);
            if (mark == 0xFFFFFFFF || !fine(v.x) || !fine(v.y) || !fine(v.z) || len(v) >= 30) continue; const V3 r = mix(v, i == 0 ? root : i == ipel ? pel : i == isp ? sp : ta, w); std::memcpy(p, &r, 12);
        }
    }
    if (turns) g_writes.fetch_add(1, std::memory_order_relaxed);
}
inline void look(uint64_t skel, uint8_t* pool, const uint8_t* idx, bool compose) {
    if (!skel || !pool || !idx) return; if (!g_few[few(skel)].load(std::memory_order_relaxed)) return;
    for (int s = 0; s < MAX; ++s) if (g_key[s].load(std::memory_order_acquire) == skel) { write(s, skel, pool, idx, compose); return; }
}
#ifdef _WIN32
#define CROWD_CALL
#else
#define CROWD_CALL __attribute__((ms_abi))
#endif
extern "C" {
__attribute__((used)) CROWD_CALL void crowd_drivers(uint8_t* job) {     // the same steps to the skeleton as CustomAnim takes
    if (!job) return; uint64_t v[5]; if (!sr::read(uint64_t(job) + 0x28, v, 40)) return; uint64_t skel = 0, q = 0; if (!v[0] || !v[3] || !v[4] || !sr::read(v[3] + 0x40, &skel, 8) || !sr::read(v[4], &q, 8) || !q) return;
    look(skel, reinterpret_cast<uint8_t*>(v[0]), reinterpret_cast<const uint8_t*>(q + 0x20), false);
}
__attribute__((used)) CROWD_CALL void crowd_compose(uint64_t skel, uint8_t* pool, const uint8_t* idx) { look(skel, pool, idx, true); }
}
#ifdef _WIN32
// Called in place of the way on to the game, with the game's own arguments: keeps the four registers, leaves the stack as it was, and jumps on.
#define CROWD_WAY(in, fn, next) ".globl " in "\n.def " in "; .scl 2; .type 32; .endef\n.p2align 4\n.seh_proc " in "\n" in ":\n subq $72, %rsp\n .seh_stackalloc 72\n .seh_endprologue\n" \
    " movq %rcx, 32(%rsp)\n movq %rdx, 40(%rsp)\n movq %r8, 48(%rsp)\n movq %r9, 56(%rsp)\n callq " fn "\n movq 32(%rsp), %rcx\n movq 40(%rsp), %rdx\n movq 48(%rsp), %r8\n movq 56(%rsp), %r9\n addq $72, %rsp\n jmpq *" next "(%rip)\n .seh_endproc\n"
__asm__(".text\n" CROWD_WAY("crowd_drivers_in", "crowd_drivers", "crowd_next_drivers") CROWD_WAY("crowd_compose_in", "crowd_compose", "crowd_next_compose"));
#endif

// ---- the loader: clips and the fitting of them, on a thread of its own
struct Job { int s; uint32_t gen; std::string file; std::shared_ptr<const Body> body; std::shared_ptr<const Clip> clip; std::shared_ptr<const Fit> fit; };
struct Loader { std::mutex mu; std::condition_variable cv; std::vector<Job> todo, done; bool up = false; struct Held { std::shared_ptr<const Clip> c; uint64_t used; }; std::map<std::string, Held> held; uint64_t tick = 0; size_t bytes = 0; };
Loader* g_l = nullptr;                                                 // never freed: its thread may outlive us
std::shared_ptr<const Clip> clip_of(const std::string& file) {         // loader thread
    Loader& l = *g_l; { std::lock_guard<std::mutex> g(l.mu); auto i = l.held.find(file); if (i != l.held.end()) { i->second.used = ++l.tick; return i->second.c; } }
    std::string raw; if (!one::read("anims/" + file, raw)) return nullptr; auto c = std::make_shared<Clip>(); if (!c->load(raw.data(), raw.size())) return nullptr; std::string().swap(raw);
    std::lock_guard<std::mutex> g(l.mu); const size_t want = c->bytes();
    while (l.bytes + want > CACHE) { auto old = l.held.end(); for (auto i = l.held.begin(); i != l.held.end(); ++i) if (i->second.c.use_count() == 1 && (old == l.held.end() || i->second.used < old->second.used)) old = i; if (old == l.held.end()) return nullptr; l.bytes -= old->second.c->bytes(); l.held.erase(old); }
    l.bytes += want; l.held[file] = {c, ++l.tick}; return c;
}
struct Made { std::weak_ptr<const Body> b; std::weak_ptr<const Clip> c; std::weak_ptr<const Fit> f; };
std::vector<Made> g_made;                                              // loader thread: the same dance on the same body is fitted once, for as long as somebody does it
void work_one(Job& j) {
    j.clip = clip_of(j.file); if (!j.clip) return;
    for (size_t i = g_made.size(); i-- > 0;) { auto f = g_made[i].f.lock(); if (!f) { g_made[i] = std::move(g_made.back()); g_made.pop_back(); } else if (g_made[i].b.lock() == j.body && g_made[i].c.lock() == j.clip) { j.fit = f; return; } }
    auto f = std::make_shared<Fit>(); if (f->make(*j.body, *j.clip)) { j.fit = f; g_made.push_back({j.body, j.clip, f}); }
}
DWORD WINAPI work(void*) {
    Loader& l = *g_l; std::unique_lock<std::mutex> g(l.mu);
    for (;;) { while (l.todo.empty()) l.cv.wait(g); Job j = std::move(l.todo.front()); l.todo.erase(l.todo.begin()); g.unlock(); try { work_one(j); } catch (...) { j.fit = nullptr; } g.lock(); l.done.push_back(std::move(j)); }
}

// ---- on the script tick
struct Dancer {
    bool used = false, out = false, asked = false; Ped h; uint32_t gen = 0; uint64_t ped = 0, skel = 0, def = 0, bones = 0; uint32_t shared = 0, part = 0, base = 0; double gone = 0; std::shared_ptr<const Body> body; std::string want, now; std::shared_ptr<const Clip> clip, clip2; std::shared_ptr<const Fit> fit, fit2;
    double t = 0, t2 = 0, due = 0, since = 0; float phase = 0, speed = 1, rate = 1, w = 0, fade = 1, last = -1; const float* lead = nullptr; int ring = 0; bool still = false, spread = false; const Fit* had = nullptr; double had_t = 0;      // the pose the last step ends with: whose, and at what time of the clip
};
Dancer g_d[MAX]; int g_n = 0; uint8_t* g_game = nullptr; uint8_t* g_ca = nullptr; void (*g_log)(const char*) = nullptr; bool g_ready = false, g_in = false, g_dead = false; double g_empty = 0, g_first = 0, g_trial = 0; uint32_t g_before = 0; std::vector<std::pair<Ped, double>> g_no;
void say(const char* a, const char* b = "") { if (!g_log) return; char m[200]; snprintf(m, sizeof m, "crowd: %s%s", a, b); g_log(m); }
bool g_owner = false;
bool same(Ped a, Ped b) { return a.a == b.a && a.b == b.b; }
Dancer* of(Ped p) { for (auto& d : g_d) if (d.used && same(d.h, p)) return &d; return nullptr; }

// the crash guard: crowd-state.txt says "trying" from the first dancer until the game has taken poses for three seconds. Left behind once: one more try. Twice: off, until the file is deleted
bool g_again = false; std::wstring state_file() { return one::g_cache + L"crowd-state.txt"; } int g_guard = 0;      // 0 not yet, 1 on trial, 2 fine
void put(const char* s) { DWORD w; HANDLE f = CreateFileW(state_file().c_str(), GENERIC_WRITE, FILE_SHARE_READ, nullptr, CREATE_ALWAYS, 0, nullptr); if (f != INVALID_HANDLE_VALUE) { WriteFile(f, s, DWORD(std::strlen(s)), &w, nullptr); CloseHandle(f); } }
std::string was() { char b[16] = {}; DWORD n = 0; HANDLE f = CreateFileW(state_file().c_str(), GENERIC_READ, FILE_SHARE_READ, nullptr, OPEN_EXISTING, 0, nullptr); if (f == INVALID_HANDLE_VALUE) return ""; ReadFile(f, b, 15, &n, nullptr); CloseHandle(f); return b; }

std::atomic<void*>* way(uint32_t at) { return reinterpret_cast<std::atomic<void*>*>(g_ca + at); }
void* const kIn[2] = {reinterpret_cast<void*>(crowd_drivers_in), reinterpret_cast<void*>(crowd_compose_in)};
void step_out() { if (!g_in) return; void* a = kIn[0]; void* b = kIn[1]; way(CA_DRIVERS)->compare_exchange_strong(a, crowd_next_drivers); way(CA_COMPOSE)->compare_exchange_strong(b, crowd_next_compose); g_in = false; }      // the next_ pointers stay: a thread may still be on its way through
bool step_in() {
    if (g_in) return true; void* a = way(CA_DRIVERS)->load(); void* b = way(CA_COMPOSE)->load(); if (!a || !b || a == kIn[0] || b == kIn[1]) return false;
    crowd_next_drivers = a; crowd_next_compose = b; std::atomic_thread_fence(std::memory_order_seq_cst); way(CA_DRIVERS)->store(kIn[0]); way(CA_COMPOSE)->store(kIn[1]); return g_in = true;
}
// CustomAnim puts its two hooks in when the player dances for the first time. The others may be asked to dance before that, so then we have it done: by CustomAnim's own function (+3A70, null = fine),
// on a thread of its own as CustomAnim does it, while this one waits. Twice at the most: it counts its tries and gives up for good after eight, and the player's own emotes need them too
std::atomic<const char*> g_why{nullptr}; const char* const NOT_RUN = "it did not come back";
DWORD WINAPI prime_it(void*) { g_why = reinterpret_cast<const char* (*)()>(g_ca + 0x3A70)(); return 0; }
void prime() {
    static int tries = 0; static ULONGLONG next = 0; const ULONGLONG t = GetTickCount64(); if (tries >= 2 || t < next) return; static const uint8_t F[19] = {0x41, 0x57, 0x41, 0x56, 0x41, 0x55, 0x41, 0x54, 0x55, 0x57, 0x56, 0x53, 0x48, 0x81, 0xEC, 0x08, 0x01, 0x00, 0x00};
    uint8_t b[19]; ++tries; next = t + 15000; if (!sr::read(uint64_t(g_ca) + 0x3A70, b, 19) || std::memcmp(b, F, 19)) { tries = 2; return; }
    g_why = NOT_RUN; HANDLE h = CreateThread(nullptr, 0, prime_it, nullptr, 0, nullptr); if (!h) return; WaitForSingleObject(h, 1500); CloseHandle(h); if (const char* w = g_why) say("the animation player's hooks did not go in: ", w);
}
bool start(void* game, HostHook, void (*log)(const char*)) {
    if (g_ready || g_dead) return g_ready; g_log = log; g_game = static_cast<uint8_t*>(game); g_ca = reinterpret_cast<uint8_t*>(one::anim()); if (!g_game || !g_ca) return false;
    static const struct { uint8_t who; uint32_t at; uint8_t n, b[24]; } sig[] = {      // CustomAnim's two doors up to the jump through the pointer, its writer, and the game's way from a ped to its skeleton
        {0, 0x39A0, 16, {0x53, 0x48, 0x83, 0xEC, 0x20, 0x48, 0x89, 0xCB, 0x48, 0x8B, 0x0D, 0x71, 0x1A, 0x05, 0x00, 0x48}}, {0, 0x39DD, 15, {0x48, 0x89, 0xD9, 0x48, 0x83, 0xC4, 0x20, 0x5B, 0x48, 0xFF, 0x25, 0x0C, 0x1A, 0x05, 0x00}},
        {0, 0x3A10, 13, {0x53, 0x48, 0x83, 0xEC, 0x40, 0x4C, 0x89, 0xCB, 0x48, 0x85, 0xC9, 0x75, 0x13}}, {0, 0x3A1D, 15, {0x49, 0x89, 0xD9, 0x48, 0x83, 0xC4, 0x40, 0x5B, 0x48, 0xFF, 0x25, 0xC4, 0x19, 0x05, 0x00}},
        {1, G_PED, 24, {0x56, 0x48, 0x83, 0xEC, 0x20, 0xE8, 0x86, 0x8F, 0x1C, 0xFB, 0x48, 0x85, 0xC0, 0x74, 0x1E, 0x48, 0x89, 0xC6, 0x48, 0x8B, 0x00, 0xBA, 0x59, 0x16}},
        {1, G_SKEL, 24, {0x56, 0x48, 0x83, 0xEC, 0x20, 0x48, 0x89, 0xCE, 0xE8, 0x43, 0x00, 0x00, 0x00, 0x48, 0x85, 0xC0, 0x74, 0x1E, 0x48, 0x8B, 0x88, 0x70, 0x01, 0x00}}};
    for (auto& s : sig) { uint8_t b[24]; if (s.who ? !gm::same(s.at, s.b, s.n) && !gm::sure(s.at) : !sr::read(uint64_t(g_ca) + s.at, b, s.n) || std::memcmp(b, s.b, s.n)) { g_dead = true; say("off, ", s.who ? "the game's code differs here" : "this CustomAnim is a different build"); return false; } }
    { static const uint8_t own[8] = {0x48, 0x8B, 0x81, 0xD8, 0x00, 0x00, 0x00, 0xC3}; uint8_t b[8]; g_owner = G_OWNER && sr::read(uint64_t(g_game) + G_OWNER, b, 8) && !std::memcmp(b, own, 8); }
    if (!way(CA_DRIVERS)->load() || !way(CA_COMPOSE)->load()) { prime(); if (!way(CA_DRIVERS)->load() || !way(CA_COMPOSE)->load()) return false; }      // CustomAnim's hooks are not in yet
    const std::string s = was(); if (!s.compare(0, 5, "again") || !s.compare(0, 3, "off")) { put("off\r\n"); g_dead = true; say("off: the game stopped while people danced last time. Delete crowd-state.txt to try again"); return false; }
    if (!s.compare(0, 6, "trying")) { g_again = true; say("the game stopped while people danced last time, one more try"); }
    if (!g_shelf) g_shelf = new Shelf[MAX]; if (!g_l) g_l = new Loader; return g_ready = true;
}
bool ready() { return g_ready; } int capacity() { return MAX; }
void unlist(int s) { const uint64_t k = g_key[s].exchange(0); if (k) g_few[few(k)].fetch_sub(1); }
void list(int s, uint64_t skel) { const uint64_t k = g_key[s].load(); if (k == skel) return; unlist(s); if (skel) { g_few[few(skel)].fetch_add(1); g_key[s].store(skel); } }
void drop(Dancer& d) { if (!d.used) return; unlist(int(&d - g_d)); const uint32_t g = d.gen; const int r = d.ring; d = Dancer(); d.gen = g + 1; d.ring = r; --g_n; }
void refuse(Dancer& d, double rest) { if (g_no.size() > 200) g_no.clear(); g_no.push_back({d.h, now_s() + rest}); drop(d); }

struct Skel { uint64_t at = 0, def[48]; uint32_t n = 0, shared = 0; };
bool head(uint64_t at, Skel& k) {
    uint8_t b[0x1DC]; if (!at || !sr::read(at, b, sizeof b)) return false; std::memcpy(&k.n, b + 0x14, 4); std::memcpy(&k.shared, b + 0x1D0, 4); if (!k.n || k.n > 48 || !k.shared || k.shared > 0x1000) return false;
    std::memcpy(k.def, b + 0x18, 8ull * k.n); k.at = at; return true;
}
// The skeleton of a ped. First the one the game animates it with, read the way the pose jobs get theirs, so it is what they hand us whoever the ped is; if that is not there, the game's own "skeleton of this ped", which CustomAnim uses for the player
bool skeleton(uint64_t ped, uint64_t vt, Skel& k) {
    uint64_t f = 0, o = 0, c = 0, at = 0; if (g_owner && sr::read(vt + 0x120, &f, 8) && f == uint64_t(g_game) + G_OWNER && sr::read(ped + 0xD8, &o, 8) && o && sr::read(o + 0x80, &c, 8) && c && sr::read(c + 0x40, &at, 8) && head(at, k)) return true;
    return head(reinterpret_cast<uint64_t(CROWD_CALL*)(uint64_t)>(g_game + G_SKEL)(ped), k);
}
// Many people share one skeleton: it is worked out for the first of them, the others only have it compared, byte for byte
struct Known { std::vector<uint8_t> b; std::vector<int16_t> p; std::shared_ptr<Body> body; uint64_t used = 0; };
std::vector<Known> g_known; uint64_t g_uses = 0; std::vector<uint8_t> g_rb; std::vector<int16_t> g_rp;      // script tick only
std::shared_ptr<Body> body_of(int n, bool wild) {                                // of what stands in g_rb and g_rp. Null: nobody we can animate
    for (Known& k : g_known) if (k.body->wild == wild && k.p == g_rp && k.b.size() == g_rb.size() && !std::memcmp(k.b.data(), g_rb.data(), g_rb.size())) { k.used = ++g_uses; return k.body; } return nullptr;
}
void know(const std::shared_ptr<Body>& body) {
    Known k; k.b = g_rb; k.p = g_rp; k.body = body; k.used = ++g_uses; if (g_known.size() < 24) { g_known.push_back(std::move(k)); return; }
    size_t old = 0; for (size_t i = 1; i < g_known.size(); ++i) if (g_known[i].used < g_known[old].used) old = i; g_known[old] = std::move(k);
}
// 1 fine, 0 not there right now , -1 this body will not do
int bind(Dancer& d) {
    uint64_t h[2] = {d.h.a, d.h.b}; const uint64_t ped = reinterpret_cast<uint64_t(CROWD_CALL*)(uint64_t*)>(g_game + G_PED)(h); uint64_t probe[32]; if (!ped || !sr::read(ped, probe, sizeof probe)) return 0;
    Skel k; if (!skeleton(ped, probe[0], k)) return 0; uint8_t df[0x70]; uint64_t bones, table; uint16_t n;
    const auto part = [&](uint32_t i) { if (!sr::read(k.def[i], df, sizeof df)) return false; std::memcpy(&bones, df + 0x28, 8); std::memcpy(&table, df + 0x40, 8); std::memcpy(&n, df + 0x6C, 2); return true; };
    if (d.body && ped == d.ped && d.part < k.n && k.def[d.part] == d.def && k.shared == d.shared && part(d.part) && bones == d.bones && n == uint32_t(d.body->n)) {
        if (k.at != d.skel) { unlist(int(&d - g_d)); d.skel = k.at; d.due = 0; } return 1;                                         // the same body in another place (the game moves it between near and far): goes on where it was
    }
    std::shared_ptr<Body> body; uint32_t base = 0, at = 0; bool ok = false;                                                         // the body is the first part of the skeleton; hair, clothes and the like come after it. Should it ever not be, it is looked for
    for (int beast = 0; beast < 3 && !ok; ++beast) for (base = 0, at = 0; at < k.n && at < 8; ++at) {                              // a person? If not, an animal by its names, then anything with a few bones
        if (!part(at)) return 0; if (n >= (beast ? 3 : 20) && n <= 2048) { g_rb.resize(size_t(n) * 0x50); g_rp.resize(n); if (!sr::read(bones, g_rb.data(), g_rb.size()) || !sr::read(table, g_rp.data(), g_rp.size() * 2)) return 0;
            if ((body = body_of(n, beast > 0))) { ok = true; break; }
            body = std::make_shared<Body>(); ok = beast ? body->creature(g_rb.data(), g_rp.data(), n) : body->load(g_rb.data(), g_rp.data(), n); if (beast == 1 && body->be.named < 4) ok = false; if (ok) { know(body); break; } } base += n;
    }
    if (!ok) return -1;
    unlist(int(&d - g_d)); d.ped = ped; d.skel = k.at; d.def = k.def[at]; d.part = at; d.base = base; d.bones = bones; d.shared = k.shared; d.body = body; d.fit = d.fit2 = nullptr; d.clip = d.clip2 = nullptr; d.now.clear(); if (d.w > 0) d.phase = float(d.t); d.w = 0; ++d.gen; d.asked = false; return 1;
}
void order(Dancer& d) {                                                // have the loader make what d wants
    if (d.want.empty() || !d.body) return; Loader& l = *g_l; ++d.gen; Job j; j.s = int(&d - g_d); j.gen = d.gen; j.file = d.want; j.body = d.body;
    std::lock_guard<std::mutex> g(l.mu); for (size_t i = l.todo.size(); i-- > 0;) if (l.todo[i].s == j.s) l.todo.erase(l.todo.begin() + i);
    if (!l.up) { HANDLE t = CreateThread(nullptr, 0, work, nullptr, 0, nullptr); if (!t) return; SetThreadPriority(t, THREAD_PRIORITY_BELOW_NORMAL); CloseHandle(t); l.up = true; } l.todo.push_back(std::move(j)); l.cv.notify_one(); d.asked = true;
}
bool ask(Ped ped, const char* file, float phase, float speed, const float* lead) {
    if (!g_ready || !file || !*file) return false; const double t = now_s(); for (size_t i = g_no.size(); i-- > 0;) { if (g_no[i].second < t) g_no.erase(g_no.begin() + i); else if (same(g_no[i].first, ped)) return false; }
    Dancer* d = of(ped); if (!d) { for (auto& x : g_d) if (!x.used) { d = &x; break; } if (!d) return false; d->used = true; d->h = ped; d->since = t; ++g_n; }
    d->out = false; d->speed = speed > 0 && speed < 10 ? speed : 1; d->lead = lead; if (!lead) d->rate = d->speed; if (d->want == file) return true; d->want = file; d->phase = std::isfinite(phase) ? phase : 0; if (d->body) order(*d); return true;
}
bool play(Ped p, const char* f, float phase, float speed) { return ask(p, f, phase, speed, nullptr); }
bool follow(Ped p, const char* f, const float* lead) { return lead && ask(p, f, 0, 1, lead); }
bool playing(Ped p) { return of(p) != nullptr; }
void stop(Ped p) { if (Dancer* d = of(p)) { d->out = true; d->lead = nullptr; } }
void stop_all() { for (auto& d : g_d) if (d.used) d.out = true, d.lead = nullptr; }
void shutdown() { for (auto& d : g_d) drop(d); g_known.clear(); step_out(); if (g_guard == 1) put("ok\r\n"); g_guard = 0; }

void publish(Dancer& d, double t, double step, bool still) {
    const int s = int(&d - g_d); const Frame& last = g_shelf[s].ring[d.ring & 3]; Frame& f = g_shelf[s].ring[++d.ring & 3]; const Fit& k = *d.fit; const uint32_t q = f.seq.load(std::memory_order_relaxed) | 1; f.seq.store(q, std::memory_order_relaxed); std::atomic_thread_fence(std::memory_order_release);
    f.skel = d.skel; f.def = d.def; f.shared = d.shared; f.part = d.part; f.end = d.base + uint32_t(d.body->n); f.n = k.n; f.pelvis = k.pelvis; f.spine = k.spine; f.tail = k.tail; for (int i = 0; i < k.n; ++i) f.bone[i] = uint16_t(d.base + k.bone[i]), f.rest[i] = k.rest[i];
    const float ds = still ? 0 : float(step), go = d.rate * ds, in = ds / .35f; const auto sm = [](float x) { return x * x * (3 - 2 * x); }; float w1 = d.out ? d.w - in : d.w + in; w1 = std::fmin(1.f, std::fmax(0.f, w1)); f.w0 = sm(d.w); f.w1 = sm(w1); f.t0 = t; f.t1 = t + step;
    if (d.had == &k && std::fabs(d.t - d.had_t) < .006) f.a = last.b; else k.pose(*d.clip, float(d.t), f.a); k.pose(*d.clip, float(d.t) + go, f.b); d.had = &k; d.had_t = d.t + go;      // a step begins where the last one ended
    if (d.fade < 1 && d.fit2) { d.had = nullptr; Pose o; for (int e = 0; e < 2; ++e) { Pose& p = e ? f.b : f.a; const float x = sm(std::fmin(1.f, d.fade + (e ? in : 0))); d.fit2->pose(*d.clip2, float(d.t2) + (e ? go : 0), o); for (int i = 0; i < k.n; ++i) p.q[i] = mix(o.q[i], p.q[i], x); p.root = mix(o.root, p.root, x); p.spine = mix(o.spine, p.spine, x); p.tail = mix(o.tail, p.tail, x); } }
    f.seq.store(q + 1, std::memory_order_release); g_cur[s].store(d.ring & 3, std::memory_order_release); d.due = t + step; d.still = still;
}
void take(double t) {                                                  // what the loader has finished
    std::vector<Job> done; { std::lock_guard<std::mutex> g(g_l->mu); done.swap(g_l->done); }
    for (auto& j : done) {
        Dancer& d = g_d[j.s]; if (!d.used || d.gen != j.gen) continue; if (!j.fit) { refuse(d, j.clip ? 60 : 5); continue; }      // a clip that will not load is not the fault of the body
        const bool blend = d.fit && d.w > 0 && d.fit->n == j.fit->n && !std::memcmp(d.fit->bone, j.fit->bone, sizeof(int) * j.fit->n); d.fit2 = blend ? d.fit : nullptr; d.clip2 = blend ? d.clip : nullptr; d.t2 = d.t; d.fade = blend ? 0.f : 1.f;
        d.fit = j.fit; d.clip = j.clip; d.now = j.file; d.t = d.phase; d.last = -1; d.due = 0; d.spread = false; d.had = nullptr;
    }
}
void frame(double dt) {
    if (!g_ready) return; const double t = now_s();
    if (!g_n) { step_out(); if (g_guard == 1) put("ok\r\n"), g_guard = 0; if (g_empty == 0) g_empty = t; if (t - g_empty > 60 && t - g_empty < 1e8) { std::lock_guard<std::mutex> g(g_l->mu); g_l->held.clear(); g_l->bytes = 0; g_known.clear(); g_empty = t - 1e9; } return; }
    g_empty = 0; if (!(dt >= 0)) dt = 0; if (dt > .25) dt = .25; const bool still = dt == 0; take(t);
    if (g_in && (way(CA_DRIVERS)->load() != kIn[0] || way(CA_COMPOSE)->load() != kIn[1])) { say("off: somebody else took the way to the game"); g_dead = true; g_ready = false; for (auto& d : g_d) drop(d); step_out(); return; }
    bool dances = false;
    for (int s = 0; s < MAX; ++s) {
        Dancer& d = g_d[s]; if (!d.used) continue; const int ok = bind(d);
        if (ok < 0) { refuse(d, 60); continue; }
        if (!ok) { unlist(s); if (!d.gone) d.gone = t; if (t - d.gone > (d.body ? .5 : 2)) drop(d); continue; } d.gone = 0;      // gone, or its body is not there after two seconds. Half a second for a body that is only being changed
        if (!d.asked) order(d);
        if (!d.fit) { if (d.out) drop(d); continue; }
        d.t += dt * d.rate; d.t2 += dt * d.rate; const float l = d.clip->length();
        if (d.lead && l > 0) {                                          // in step with the player: his time is only looked at once a tick, so ours runs by itself and is pulled towards his
            float x = -1; if (sr::read(uint64_t(d.lead), &x, 4) && x >= 0 && x < 1e6f) {
                if (dt > 0 && d.last >= 0) { float v = x - d.last; if (v < -l / 2) v += l; const float r = v / float(dt); if (r >= 0 && r < 8) d.rate += (r - d.rate) * .1f; } d.last = x;
                double e = std::fmod(double(x) - d.t, double(l)); if (e > l / 2) e -= l; if (e < -l / 2) e += l; d.t += std::fabs(e) > .12 ? e : e * .15;
            }
        }
        if (l > 0 && d.t > 1e4) d.t = std::fmod(d.t, double(l)); const float in = float(dt) / .35f; d.w = std::fmin(1.f, std::fmax(0.f, d.out ? d.w - in : d.w + in)); if (d.fade < 1 && (d.fade += in) >= 1) d.fade = 1, d.fit2 = nullptr, d.clip2 = nullptr;
        if (d.out && d.w <= 0) { drop(d); continue; }
        const bool seen = t - g_seen[s].load(std::memory_order_relaxed) < .3 || t - d.since < 1; double step = seen ? 1. / 30 : .5; if (still ? !d.still : t + dt * .75 >= d.due || d.still) { if (still || d.still) d.spread = false; if (!still && !d.spread) step *= 1 + (s & 3) * .25, d.spread = true; publish(d, t, step, still); } list(s, d.skel); dances = true;      // nobody looks: twice a second is enough. The first step differs in length, so that those who began together are not all worked out in the same tick
    }
    if (dances && !g_in) {
        if (!step_in()) { say("off: CustomAnim is not in place"); g_ready = false; g_dead = true; for (auto& d : g_d) drop(d); return; }
        if (!g_guard) { put(g_again ? "again\r\n" : "trying\r\n"); g_guard = 1; g_first = 0; g_trial = t; g_before = g_writes; }
    }
    if (g_guard == 1) { if (g_first == 0 && g_writes.load() != g_before) g_first = t; if (g_first ? t - g_first > 3 : t - g_trial > 20) { g_guard = 2; put("ok\r\n"); } }      // twenty seconds and not one pose taken: then nothing was written that could hurt either, and closing the game now must not look like a crash
}
}
