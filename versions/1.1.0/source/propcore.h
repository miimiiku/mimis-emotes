// propcore.h: makes the objects of an emote and removes them again. The caller moves them. No Windows in here, so it can be tested on its own.
// The game makes objects in the background: the call wants a number ("token") of a record in the running script's program that says what
// kind of job this is. Only some scripts have the record for objects, so we wait for a tick that runs inside one of those.
#pragma once
#include <cstdint>
#include <cstring>
#include <cmath>
#include <string>
#include <vector>
namespace props {
typedef uint8_t u8; typedef uint32_t u32; typedef uint64_t u64;
enum N { REQUEST, LOADED, VALID, UNNEED, CREATE, EXISTS, MISSION, COLLIDE, DEL, NCOUNT };
const u64 HASH[NCOUNT] = {0x9DB903CF05D701C5, 0x622A2E49ED7C4747, 0xF848F103C6D37271, 0xD742B065B5269106, 0xB5D931480F975EE7,
                          0xD1F0E9882BD42914, 0xF7D1A79123E63D77, 0xF6BAC47309907DF6, 0x42E65B68B32C7387};
const u64 T_OBJECT = 0x5A67CA801EB43EC7;                      // the record type of "make an object"
struct Env {                                                  // what the game gives us
    bool (*call)(u64 hash, const u64* a, u32 n, u64* r);       // r: 4 values
    bool (*read)(u64 at, void* out, size_t n);
    u64 (*tls)();                                             // gs:[0x58]
    u64 (*program)(u64 context);                               // the script context's own "which program" function; 0 if it is not the game's
    void (*task_copy)(void* out32, u64 task); void (*task_free)(void* task32);
    void (*log)(const char* text); void (*danger)(bool on);     // danger(true) right before the first risky call of a game, false once it worked
};
struct Def { std::string model; u64 hash = 0; };
struct Ent { u64 a = 0, b = 0; bool ok() const { return a || b; } };
inline u64 rotl(u64 x, int r) { return (x << r) | (x >> (64 - r)); }
inline u64 fmix(u64 k) { k ^= k >> 33; k *= 0xff51afd7ed558ccdull; k ^= k >> 33; k *= 0xc4ceb9fe1a85ec53ull; return k ^ (k >> 33); }
inline u64 model_hash(std::string s) {                         // first half of Murmur3 128 of the lower case name (checked on three cars)
    for (char& c : s) if (c >= 'A' && c <= 'Z') c += 32;
    const u64 c1 = 0x87c37b91114253d5ull, c2 = 0x4cf5ad432745937full; u64 h1 = 0, h2 = 0; const size_t n = s.size(); size_t i = 0;
    for (; i + 16 <= n; i += 16) { u64 k1, k2; memcpy(&k1, s.data() + i, 8); memcpy(&k2, s.data() + i + 8, 8);
        k1 *= c1; k1 = rotl(k1, 31); k1 *= c2; h1 ^= k1; h1 = rotl(h1, 27); h1 += h2; h1 = h1 * 5 + 0x52dce729;
        k2 *= c2; k2 = rotl(k2, 33); k2 *= c1; h2 ^= k2; h2 = rotl(h2, 31); h2 += h1; h2 = h2 * 5 + 0x38495ab5; }
    u8 t[16]{}; memcpy(t, s.data() + i, n - i); u64 k1, k2; memcpy(&k1, t, 8); memcpy(&k2, t + 8, 8);
    if (n - i > 8) { k2 *= c2; k2 = rotl(k2, 33); k2 *= c1; h2 ^= k2; }
    if (n - i) { k1 *= c1; k1 = rotl(k1, 31); k1 *= c2; h1 ^= k1; }
    h1 ^= n; h2 ^= n; h1 += h2; h2 += h1; h1 = fmix(h1); h2 = fmix(h2); return h1 + h2;
}

class Player {
    enum S { LOAD, SEND, WAIT, ON, GONE };
    struct Item { Def d; S s = LOAD; u8 task[32]{}; Ent e; double since = 0; int slot = -1; };
    struct Left { Ent e; u8 task[32]; int slot; bool waiting; double since; };        // no longer wanted, still to be removed
    Env g; std::vector<Item> it; std::vector<Left> left; double clock = 0; bool proven = false, risky = false, all_on = false; struct Ask { u64 hash; int have; }; std::vector<Ask> asked; int slot = -1;
    struct Seen { u64 prog, table; u32 count, token; }; Seen seen[32]{}; int nseen = 0;
    template <class T> T rd(u64 at, T d = T()) { T v; return g.read(at, &v, sizeof v) ? v : d; }
    void say(const char* f, const std::string& a, long long v = 0) { char b[300]; snprintf(b, sizeof b, f, a.c_str(), v); g.log(b); }
    bool call(N n, std::initializer_list<u64> a, u64* r = nullptr) { u64 x[4]{}; return g.call(HASH[n], a.begin(), u32(a.size()), r ? r : x); }
    static u64 f1(float v) { u32 x; memcpy(&x, &v, 4); return x; }
    static u64 f2(float a, float b) { return f1(a) | f1(b) << 32; }
    u64 program_at(int k) {
        const u64 block = rd<u64>(g.tls() + u64(k) * 8); if (block < 0x10000) return 0;
        const u64 ctx = rd<u64>(block + 0x1478); if (ctx < 0x10000) return 0;
        const u64 p = g.program(ctx); if (p < 0x10000) return 0;
        const u32 n = rd<u32>(p + 0x144); return n >= 1 && n <= 64 && rd<u64>(p + 0x148) >= 0x10000 ? p : 0;
    }
    u32 token() {                                               // 0: this script has no record for objects
        u64 p = slot >= 0 ? program_at(slot) : 0;
        for (int k = 0; !p && k < 128; ++k) if ((p = program_at(k))) slot = k;
        if (!p) return 0;
        const u64 table = rd<u64>(p + 0x148); const u32 n = rd<u32>(p + 0x144);
        for (const Seen& s : seen) if (s.prog == p && s.table == table && s.count == n) return s.token;
        u32 found = 0; static u8 b[136 * 64];
        for (u32 i = 0; i < n && !found; ++i) {
            const u64 e = table + i * 24, rec = rd<u64>(rd<u64>(e) + 0x30); const u32 a = rd<u32>(e + 0x10), z = rd<u32>(e + 0x14);
            if (rec < 0x10000 || z <= a || z - a > 200000) continue;
            for (u32 k = a; k < z && !found; k += 64) { const u32 m = z - k < 64 ? z - k : 64; if (!g.read(rec + u64(k - a) * 136, b, m * 136)) break;
                for (u32 j = 0; j < m; ++j) { u64 h; memcpy(&h, b + j * 136 + 0x10, 8); if (h == T_OBJECT) { found = k + j; break; } } }
        }
        seen[nseen++ % 32] = {p, table, n, found}; return found;
    }
    int poll(const u8* task, int sl, Ent& out) {                  // 0 not yet, 1 made, -1 refused
        u32 id; memcpy(&id, task, 4); if (!id) return -1;
        const u64 m = rd<u64>(rd<u64>(g.tls() + u64(sl) * 8) + 0x1470); if (m < 0x10000) return 0;
        const u64 pool = rd<u64>(m + 0x1610); const u32 size = rd<u32>(m + 0x161c); if (pool < 0x10000 || size < 8 || size > 0x1000) return 0;
        const u64 q = rd<u64>(pool + u64((id >> 4) & 0xFFFFFF) * size) & 0xFFFFFFFFFFFFFFull; u8 b[0x40];
        if (q < 0x10000 || !g.read(q, b, 0x40) || b[0x12] < 5) return 0;
        u64 err; memcpy(&err, b + 0x20, 8); memcpy(&out.a, b + 0x28, 8); memcpy(&out.b, b + 0x30, 8);
        return b[0x12] == 5 && !err && out.ok() ? 1 : -1;
    }
    bool exists(const Ent& e) { u64 r[4]{}; return e.ok() && call(EXISTS, {e.a, e.b}, r) && (r[0] & 0xFF); }
    void remove(Ent e) {
        if (!exists(e)) return;
        call(MISSION, {e.a, e.b, 1, 1}); alignas(16) u64 ref[2] = {e.a, e.b}; call(DEL, {u64(ref)});
    }
    void calm() { if (!risky) return; for (const Item& i : it) if (i.s == WAIT) return; for (const Left& l : left) if (l.waiting) return; risky = false; g.danger(false); }      // nothing is being made any more and the game still runs
    void sweep() {
        for (size_t k = 0; k < left.size();) { Left& l = left[k];
            if (l.waiting) { Ent e; const int s = poll(l.task, l.slot, e); if (!s && clock - l.since < 12) { ++k; continue; } if (s) g.task_free(l.task); if (s == 1) remove(e); }
            else remove(l.e);
            left.erase(left.begin() + long(k)); }
        calm();
    }
public:
    explicit Player(const Env& e) : g(e) {}
    bool idle() const { return it.empty() && left.empty(); }
    int state(size_t k, Ent& e) const { if (k >= it.size()) return -1; const Item& i = it[k]; e = i.e; return i.s == ON ? 1 : i.s == GONE ? -1 : 0; }      // 1 there, 0 not yet, -1 it will not come
    bool alive(size_t k) { return k < it.size() && it[k].s == ON && exists(it[k].e); }      // still there: the game may take an object away (a script ended, a save was loaded)
    void begin(const std::vector<Def>& d) { end(); all_on = false; for (const Def& x : d) { Item i; i.d = x; i.since = clock; it.push_back(i); } }
    void end() {
        for (Item& i : it) { Left l{}; l.e = i.e; memcpy(l.task, i.task, 32); l.slot = i.slot; l.waiting = i.s == WAIT; l.since = clock; if (i.s == WAIT || i.e.ok()) left.push_back(l); if (i.d.hash && i.s != GONE) call(UNNEED, {i.d.hash}); }
        it.clear(); calm();
    }
    void tick(double dt, const float* at, bool frozen) {   // at: where the player is; only inside a game tick
        if (!frozen) clock += dt; sweep();      /* paused: the game makes nothing, so nothing is late */ if (it.empty() || all_on) return; int asks = 4;      // not all in one go
        asked.clear(); all_on = true; for (const Item& i : it) if (i.s != ON) all_on = false; if (all_on) return;
        for (Item& i : it) {
            if (i.s == GONE) continue;
            if (i.s == LOAD) {                                    // many items share a model: the game is asked once a tick for each
                int have = -1; for (const Ask& q : asked) if (q.hash == i.d.hash) { have = q.have; break; }
                if (have < 0) { u64 r[4]{}; if (call(VALID, {i.d.hash}, r) && !(r[0] & 0xFF)) have = 2; else { r[0] = 0; call(REQUEST, {i.d.hash}); have = call(LOADED, {i.d.hash}, r) && (r[0] & 0xFF) ? 1 : 0; } asked.push_back({i.d.hash, have}); }
                if (have == 2) { say("prop %s: the game has no such model", i.d.model); i.d.hash = 0; i.s = GONE; continue; }
                if (have) { i.s = SEND; i.since = clock; }
                else if (clock - i.since > 8) { say("prop %s: the game has no such model", i.d.model); i.s = GONE; }
            }
            if (i.s == SEND) {
                if (asks <= 0) { i.since = clock; continue; } --asks;
                const u32 tok = token();
                if (!tok) { if (clock - i.since > 8) { say("prop %s: no script that may make objects came by", i.d.model); i.s = GONE; } continue; }
                if (!proven && !risky) { risky = true; g.danger(true); }
                u64 r[4]{}; const bool ran = call(CREATE, {i.d.hash, f2(at[0], at[1]), f1(at[2] - 20), 0, 1, 0, 0, 0, 0, 0, tok}, r); u8 probe[0x40];
                if (!ran || r[0] < 0x10000 || !g.read(r[0], probe, 0x40)) { say("prop %s: the game refused (%llX)", i.d.model, (long long)r[0]); i.s = GONE; calm(); continue; }
                g.task_copy(i.task, r[0]); i.slot = slot; i.s = WAIT; i.since = clock; continue;
            }
            if (i.s == WAIT) {
                const int p = poll(i.task, i.slot, i.e);
                if (!p) { if (clock - i.since > 8) { say("prop %s: it never appeared", i.d.model); Left l{}; memcpy(l.task, i.task, 32); l.slot = i.slot; l.waiting = true; l.since = clock; left.push_back(l); i.s = GONE; } continue; }
                g.task_free(i.task); if (p < 0 || !exists(i.e)) { say("prop %s: the game made nothing", i.d.model); i.e = Ent(); i.s = GONE; calm(); continue; }
                call(MISSION, {i.e.a, i.e.b, 1, 1}); call(COLLIDE, {i.e.a, i.e.b, 0, 0, 0});
                i.s = ON; if (!proven) { proven = true; calm(); say("prop %s: made", i.d.model); }
            }
        }
    }
};
}
