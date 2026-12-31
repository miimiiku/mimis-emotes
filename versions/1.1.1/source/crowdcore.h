// crowdcore.h: the sums behind crowd.inc: a clip packed small, a body read from the game's skeleton, one clip fitted to one body, the pose at a moment.
// Does what CustomAnim does for the player (compared bone for bone in crowdtest/), minus its fine correction of the feet; instead the whole body is lifted
// when a foot would go through the floor. No Windows and no game in here, so it can be tested on its own.
#pragma once
#include <cstdint>
#include <cstring>
#include <cmath>
#include <vector>
#include <string>
#include <memory>
#include <algorithm>
#include <xmmintrin.h>
namespace crowd {
struct V3 { float x = 0, y = 0, z = 0; }; struct Q4 { float x = 0, y = 0, z = 0, w = 1; };
inline V3 operator+(V3 a, V3 b) { return {a.x + b.x, a.y + b.y, a.z + b.z}; } inline V3 operator-(V3 a, V3 b) { return {a.x - b.x, a.y - b.y, a.z - b.z}; } inline V3 operator*(V3 a, float k) { return {a.x * k, a.y * k, a.z * k}; }
inline float dot(V3 a, V3 b) { return a.x * b.x + a.y * b.y + a.z * b.z; } inline V3 cross(V3 a, V3 b) { return {a.y * b.z - a.z * b.y, a.z * b.x - a.x * b.z, a.x * b.y - a.y * b.x}; } inline float len(V3 a) { return std::sqrt(dot(a, a)); }
inline Q4 mul(Q4 a, Q4 b) { return {a.w * b.x + a.x * b.w + a.y * b.z - a.z * b.y, a.w * b.y - a.x * b.z + a.y * b.w + a.z * b.x, a.w * b.z + a.x * b.y - a.y * b.x + a.z * b.w, a.w * b.w - a.x * b.x - a.y * b.y - a.z * b.z}; }
inline Q4 conj(Q4 a) { return {-a.x, -a.y, -a.z, a.w}; } inline float dot(Q4 a, Q4 b) { return a.x * b.x + a.y * b.y + a.z * b.z + a.w * b.w; }
inline Q4 norm(Q4 a) { const float n = std::sqrt(dot(a, a)); if (!(n > 1e-6f)) return {}; const float k = 1 / n; return {a.x * k, a.y * k, a.z * k, a.w * k}; }
inline V3 rot(Q4 q, V3 v) { const V3 u{q.x, q.y, q.z}, t = cross(u, v) * 2.f; return v + t * q.w + cross(u, t); }
inline Q4 mix(const Q4& a, const Q4& b, float t) {                      // from a to b the short way, length 1 again
    const __m128 x = _mm_loadu_ps(&a.x), y = _mm_loadu_ps(&b.x); const auto sum = [](__m128 v) { v = _mm_add_ps(v, _mm_movehl_ps(v, v)); return _mm_add_ss(v, _mm_shuffle_ps(v, v, 1)); };
    const float s = _mm_cvtss_f32(sum(_mm_mul_ps(x, y))) < 0 ? -t : t; __m128 r = _mm_add_ps(_mm_mul_ps(x, _mm_set1_ps(1 - t)), _mm_mul_ps(y, _mm_set1_ps(s))); const __m128 n = _mm_sqrt_ss(sum(_mm_mul_ps(r, r)));
    if (!(_mm_cvtss_f32(n) > 1e-6f)) return {}; Q4 o; r = _mm_div_ps(r, _mm_shuffle_ps(n, n, 0)); _mm_storeu_ps(&o.x, r); return o;
}
inline V3 mix(V3 a, V3 b, float t) { return a * (1 - t) + b * t; }
inline Q4 arc(V3 a, V3 b) {                                            // shortest turn from a to b, both of length 1
    const float d = dot(a, b); if (d < -.999f) return {}; const V3 c = cross(a, b); return norm({c.x, c.y, c.z, 1 + d});
}
inline bool fine(float f) { return f > -1e6f && f < 1e6f; }           // also false for NaN
constexpr uint32_t H(const char* s) { uint32_t h = 0; for (; *s; ++s) { h += uint8_t(*s >= 'A' && *s <= 'Z' ? *s + 32 : *s); h += h << 10; h ^= h >> 6; } h += h << 3; h ^= h >> 11; h += h << 15; return h; }   // joaat, the game's own

// ---- a clip. The file has 7 floats a bone and frame; only the turns, and the place of the pelvis, are used: 8 bytes a bone instead of 28
struct Clip {
    float fps = 30, hip = 1; int n = 0, b = 0, pel = -1; uint32_t hash[128]; V3 dir[128]; std::vector<int16_t> q; std::vector<V3> off;
    size_t bytes() const { return sizeof *this + q.capacity() * 2 + off.capacity() * sizeof(V3); }
    float length() const { return n > 1 ? float(n - 1) / fps : 0; }
    bool load(const void* data, size_t size) {
        const uint8_t* p = static_cast<const uint8_t*>(data); struct Head { uint32_t magic, ver; float fps; uint32_t n, b, flags; } h; if (size < sizeof h) return false; std::memcpy(&h, p, sizeof h);
        if (h.magic != 0x4E415745 || h.ver != 1 || !(h.fps >= 1 && h.fps <= 240) || !h.n || h.n > 20000 || !h.b || h.b > 128 || !(h.flags & 2)) return false;
        const uint64_t want = sizeof h + 36ull * h.b + 4 + 12ull * h.b + 28ull * h.b * h.n; if (want != size) return false;
        n = int(h.n); b = int(h.b); fps = h.fps; for (int i = 0; i < b; ++i) { char nm[33] = {}; std::memcpy(nm, p + 24 + 36 * i + 4, 32); hash[i] = H(nm); if (hash[i] == H("skel_pelvis")) pel = i; }
        p += 24 + 36 * b; std::memcpy(&hip, p, 4); p += 4; std::memcpy(dir, p, 12 * size_t(b)); p += 12 * b; if (!(hip > .1f && hip < 10) || pel < 0) return false;
        for (int i = 0; i < b; ++i) if (!fine(dir[i].x) || !fine(dir[i].y) || !fine(dir[i].z)) return false;
        q.resize(size_t(n) * b * 4); off.resize(n);
        for (int f = 0; f < n; ++f) for (int i = 0; i < b; ++i, p += 28) {
            float v[7]; std::memcpy(v, p, 28); for (float x : v) if (!fine(x)) return false; const Q4 r = norm({v[0], v[1], v[2], v[3]}); int16_t* o = &q[(size_t(f) * b + i) * 4];
            o[0] = int16_t(std::lround(r.x * 32767)); o[1] = int16_t(std::lround(r.y * 32767)); o[2] = int16_t(std::lround(r.z * 32767)); o[3] = int16_t(std::lround(r.w * 32767)); if (i == pel) off[f] = {v[4], v[5], v[6]};
        }
        return true;
    }
    struct At { int a, b; float u; };
    At at(float t) const {                                              // the clip goes round and round
        const float l = length(); if (!(l > 0) || !(t > -1e7f && t < 1e7f)) return {0, 0, 0}; t = std::fmod(t, l); if (t < 0) t += l; const float x = t * fps; int f = int(x); if (f > n - 1) f = n - 1; return {f, f + 1 < n ? f + 1 : n - 1, std::fmin(1.f, x - float(f))};
    }
    Q4 turn(const At& m, int i) const {
        const int16_t *p = &q[(size_t(m.a) * b + i) * 4], *r = &q[(size_t(m.b) * b + i) * 4]; const float k = 1.f / 32767; return mix({p[0] * k, p[1] * k, p[2] * k, p[3] * k}, {r[0] * k, r[1] * k, r[2] * k, r[3] * k}, m.u);
    }
};

#include "crowdbeast.h"

// ---- a body: the game's skeleton definition, as it stands in memory: 0x50 bytes a bone (rest turn, rest place, name hash) and a table of parents
struct Body {
    int n = 0; std::vector<Q4> rq, gq; std::vector<V3> rp, gp; std::vector<int> par; std::vector<uint32_t> hash; float hip = 0; bool back = false; int pel = -1, spine = -1, foot[2] = {-1, -1}, sole[2] = {-1, -1}; const char* why = ""; bool wild = false; Beast be;      // wild: not a person, crowdbeast.h does the rest
    int find(uint32_t h) const { for (int i = 0; i < n; ++i) if (hash[i] == h) return i; return -1; }
    bool no(const char* w) { why = w; return false; }
    bool read(const uint8_t* bones, const int16_t* parents, int count, int least) {
        n = count; if (n < least || n > 2048) return no("bone count"); rq.resize(n); gq.resize(n); rp.resize(n); gp.resize(n); par.resize(n); hash.resize(n);
        for (int i = 0; i < n; ++i) {
            const uint8_t* b = bones + size_t(i) * 0x50; float v[7]; std::memcpy(v, b, 28); std::memcpy(&hash[i], b + 0x1C, 4); for (float x : v) if (!(x > -20 && x < 20)) return no("rest pose");
            const Q4 r{v[0], v[1], v[2], v[3]}; const float l = dot(r, r); if (!(l > .9f && l < 1.1f)) return no("rest pose"); rq[i] = norm(r); rp[i] = {v[4], v[5], v[6]};
            par[i] = parents[i]; if (par[i] < -1 || par[i] >= n || par[i] == i || (!i && par[i] >= 0)) return no("parents");
        }
        std::vector<char> done(n, 0); std::vector<int> way;             // a few bones of the face stand before their parents
        for (int i = 0; i < n; ++i) {
            way.clear(); for (int j = i; j >= 0 && !done[j]; j = par[j]) { if (int(way.size()) >= n) return no("parents go round"); way.push_back(j); }
            for (size_t k = way.size(); k-- > 0;) { const int j = way[k], q = par[j]; if (q >= 0) { gq[j] = norm(mul(gq[q], rq[j])); gp[j] = gp[q] + rot(gq[q], rp[j]); } else { gq[j] = rq[j]; gp[j] = rp[j]; } done[j] = 1; }
        }
        return true;
    }
    bool creature(const uint8_t* bones, const int16_t* parents, int count) { wild = true; return read(bones, parents, count, 3) && beast_of(rq, gq, gp, par, hash, be); }
    bool load(const uint8_t* bones, const int16_t* parents, int count) {
        if (!read(bones, parents, count, 20)) return false;
        pel = find(H("skel_pelvis")); spine = find(H("skel_spine_root")); if (pel < 1 || par[pel] != 0) return no("pelvis"); if (spine >= 0 && (spine < pel || par[spine] != 0)) spine = -1;
        static const uint32_t f[2] = {H("skel_l_foot"), H("skel_r_foot")}, s[2] = {H("ik_l_foot"), H("ik_r_foot")}, t[2] = {H("skel_l_toe0"), H("skel_r_toe0")}; float low = 1e9f, toes = 0; int bare = 0;
        for (int i = 0; i < 2; ++i) {
            foot[i] = find(f[i]); const int toe = find(t[i]); if (foot[i] < 0) return no("feet"); low = std::fmin(low, gp[foot[i]].z); if (toe >= 0) low = std::fmin(low, gp[toe].z), toes += gp[toe].y - gp[foot[i]].y; else ++bare;
            sole[i] = find(s[i]); if (sole[i] < 0 || par[sole[i]] != foot[i]) sole[i] = toe >= 0 && par[toe] == foot[i] ? toe : foot[i];
        }
        hip = gp[pel].z - low; if (!(hip > .4f && hip < 1.6f)) return no("height of the hip"); const int l = find(H("skel_l_thigh")), r = find(H("skel_r_thigh")); if (l < 0 || r < 0) return no("legs");
        const float side = gp[l].x - gp[r].x; back = side > 0; if (std::fabs(side) < .02f || (!bare && (std::fabs(toes) < .04f || (toes < 0) != back))) return no("which way it faces");       // left is at -x when the face is at +y
        const int h = find(H("skel_head")); if (h >= 0 && gp[h].z - gp[pel].z < .7f * len(gp[h] - gp[pel])) return no("does not stand upright"); if (find(H("skel_tail0")) >= 0) return no("has a tail");
        return true;
    }
};

const int MAXB = 128;                                                  // bones of a body that take part (the player: 68)
struct Pose { Q4 q[MAXB]; V3 root, pel, spine, tail; };                     // turns against the parent, in the order of Fit::bone
// ---- one clip on one body
struct Fit {
    std::shared_ptr<BeastFit> wild; int n = 0, spine = -1, pelvis = -1, tail = -1; int bone[MAXB], up[MAXB]; int16_t clip[MAXB]; Q4 rest[MAXB], glob[MAXB], fix[MAXB]; V3 place[MAXB]; V3 root, dSpine, sole[2]; int foot[2] = {-1, -1}; uint32_t legs[MAXB / 32] = {}; Q4 rootq;
    float ratio = 1, lift = 0, floor = 0; bool back = false; const char* why = "";
    bool no(const char* w) { why = w; return false; }
    V3 offset(const Clip& c, const Clip::At& m) const { V3 o = mix(c.off[m.a], c.off[m.b], m.u) * ratio; if (back) o.x = -o.x, o.y = -o.y; const float l = len(o); return l > 1.5f ? o * (1.5f / l) : o; }
    Q4 turn(const Clip& c, const Clip::At& m, int i) const { Q4 d = c.turn(m, i); if (back) d.x = -d.x, d.y = -d.y; return d; }
    float feet(const Clip& c, const Clip::At& m) const {               // lowest point of the feet, before any lift; only the legs are worked out
        Q4 g[MAXB]; V3 p[MAXB]; g[0] = glob[0]; p[0] = root + offset(c, m); float low = 1e9f;
        for (int i = 1; i <= (foot[0] > foot[1] ? foot[0] : foot[1]); ++i) if (legs[i >> 5] >> (i & 31) & 1) { g[i] = clip[i] >= 0 ? norm(mul(turn(c, m, clip[i]), fix[i])) : mul(g[up[i]], rest[i]); p[i] = p[up[i]] + rot(g[up[i]], place[i]); }
        for (int k = 0; k < 2; ++k) low = std::fmin(low, p[foot[k]].z + rot(g[foot[k]], sole[k]).z); return low;
    }
    bool make(const Body& b, const Clip& c) {
        if (b.wild) {
            wild = std::make_shared<BeastFit>(); BeastFit& w = *wild; if (!w.make(b.be, b.rq, b.gq, b.rp, b.gp, b.par, c)) return no(w.why); n = w.n; pelvis = w.pel; spine = w.spine; tail = w.tail; std::memcpy(bone, w.bone, sizeof w.bone); std::memcpy(rest, w.rest, sizeof w.rest); return true;
        }
        std::vector<int> ci(b.n, -1); std::vector<char> in(b.n, 0); int hit = 0;
        for (int i = 0; i < b.n; ++i) for (int k = 0; k < c.b; ++k) if (b.hash[i] == c.hash[k]) { bool used = false; for (int j = 0; j < i; ++j) used |= ci[j] == k; if (used) break; ci[i] = k; ++hit; for (int j = i; j >= 0 && !in[j]; j = b.par[j]) in[j] = 1; break; }
        if (hit < 8 || ci[b.pel] != c.pel || ci[0] >= 0) return no("too few of the clip's bones"); if (b.spine >= 0) in[b.spine] = 1; in[0] = 1;
        std::vector<int> at(b.n, -1); n = 0; for (int i = 0; i < b.n; ++i) if (in[i]) { if (n == MAXB) return no("too many bones"); at[i] = n; bone[n] = i; up[n] = i ? b.par[i] < 0 ? -1 : at[b.par[i]] : -1; if (i && (up[n] < 0 || up[n] >= n)) return no("order of the bones"); clip[n] = int16_t(ci[i]); rest[n] = b.rq[i]; glob[n] = b.gq[i]; place[n] = b.rp[i]; ++n; }
        back = b.back; ratio = b.hip / c.hip; root = b.gp[0]; pelvis = at[b.pel]; spine = b.spine >= 0 ? at[b.spine] : -1; if (spine >= 0) dSpine = b.gp[b.spine] - b.gp[b.pel];
        rootq = back ? norm(mul({0, 0, 1, 0}, b.rq[0])) : b.rq[0];                                       // the body is drawn facing +y, whichever way it was built
        // arms and legs do not hang the same way in every rest pose: each is swung to where the clip's maker had it, and what hangs on it goes along
        static const uint32_t limb[10][2] = {{H("skel_l_upperarm"), H("skel_l_forearm")}, {H("skel_r_upperarm"), H("skel_r_forearm")}, {H("skel_l_forearm"), H("skel_l_hand")}, {H("skel_r_forearm"), H("skel_r_hand")}, {H("skel_l_hand"), H("skel_l_finger21")},
            {H("skel_r_hand"), H("skel_r_finger21")}, {H("skel_l_thigh"), H("skel_l_calf")}, {H("skel_r_thigh"), H("skel_r_calf")}, {H("skel_l_calf"), H("skel_l_foot")}, {H("skel_r_calf"), H("skel_r_foot")}};
        static const uint32_t part[2][16] = {{H("skel_l_hand"), H("skel_l_finger00"), H("skel_l_finger01"), H("skel_l_finger02"), H("skel_l_finger10"), H("skel_l_finger11"), H("skel_l_finger12"), H("skel_l_finger13"), H("skel_l_finger20"), H("skel_l_finger21"), H("skel_l_finger22"), H("skel_l_finger23"), H("skel_l_finger30"), H("skel_l_finger31"), H("skel_l_finger32"), H("skel_l_finger33")},
            {H("skel_r_hand"), H("skel_r_finger00"), H("skel_r_finger01"), H("skel_r_finger02"), H("skel_r_finger10"), H("skel_r_finger11"), H("skel_r_finger12"), H("skel_r_finger13"), H("skel_r_finger20"), H("skel_r_finger21"), H("skel_r_finger22"), H("skel_r_finger23"), H("skel_r_finger30"), H("skel_r_finger31"), H("skel_r_finger32"), H("skel_r_finger33")}};
        static const uint32_t part2[8] = {H("skel_l_finger40"), H("skel_l_finger41"), H("skel_l_finger42"), H("skel_l_finger43"), H("skel_r_finger40"), H("skel_r_finger41"), H("skel_r_finger42"), H("skel_r_finger43")};
        Q4 al[MAXB];
        for (int i = 0; i < n; ++i) {
            const Q4 pa = up[i] >= 0 ? al[up[i]] : Q4(); al[i] = Q4(); const uint32_t h = b.hash[bone[i]]; if (clip[i] < 0) { al[i] = pa; continue; }
            V3 d = c.dir[clip[i]]; if (len(d) < .5f) { bool hand = false; for (auto& s : part) for (uint32_t x : s) hand |= x == h; for (uint32_t x : part2) hand |= x == h; if (hand) al[i] = pa; continue; }
            al[i] = pa; int kid = -1; for (auto& l : limb) if (l[0] == h) kid = b.find(l[1]); if (kid < 0) continue; V3 w = b.gp[kid] - b.gp[bone[i]]; const float l = len(w); if (l <= .001f) continue;
            if (back) d.x = -d.x, d.y = -d.y; al[i] = norm(mul(arc(rot(pa, w * (1 / l)), d), pa));
        }
        for (int i = 0; i < n; ++i) fix[i] = mul(al[i], glob[i]);
        const int step = c.n < 400 ? 1 : c.n / 200;
        // The clip's elbows may bend about another side of the arm than this body's do. The upper arm is rolled about itself so that they agree, the forearm so that its twist stays near its rest.
        for (int s = 0; s < 2; ++s) {
            const int bu = b.find(limb[s][0]), bf = b.find(limb[s + 2][0]); if (bu < 0 || bf < 0 || b.par[bf] != bu || at[bu] < 0 || at[bf] < 0) continue; const int u = at[bu], f = at[bf]; if (clip[u] < 0 || clip[f] < 0) continue;
            const V3 o = place[f], e = rot(rest[f], {1, 0, 0}); if (std::fabs(o.y) + std::fabs(o.z) > .02f || o.x < .1f || e.y < .1f || std::fabs(e.z) > .5f * e.y) continue;
            std::vector<Q4> l; float sy = 0, sz = 0, sl = 0; for (int k = 0; k < c.n; k += step) { const Clip::At m{k, k, 0}; const Q4 r = norm(mul(conj(mul(turn(c, m, clip[u]), fix[u])), mul(turn(c, m, clip[f]), fix[f]))); const V3 v = rot(r, {1, 0, 0}); l.push_back(r); sy += v.y; sz += v.z; sl += std::sqrt(v.y * v.y + v.z * v.z); }
            const float r = std::sqrt(sy * sy + sz * sz), a = std::atan2(sz, sy); if (.15f * float(l.size()) > r || 0.7f * sl > r || std::fabs(a) > 1.3f) continue;
            const auto twist = [](Q4 q) { return 2 * std::atan2(q.w < 0 ? -q.x : q.x, std::fabs(q.w)); }; const Q4 un{std::sin(-a / 2), 0, 0, std::cos(-a / 2)}; float t = 0; for (const Q4& q : l) t += twist(mul(un, q)) - twist(rest[f]); t = -t / float(l.size());
            fix[u] = mul(fix[u], {std::sin(a / 2), 0, 0, std::cos(a / 2)}); fix[f] = mul(fix[f], {std::sin(t / 2), 0, 0, std::cos(t / 2)});
        }
        for (int k = 0; k < 2; ++k) { foot[k] = at[b.foot[k]]; if (foot[k] < 0) return no("feet"); if (b.sole[k] != b.foot[k]) sole[k] = b.rp[b.sole[k]]; for (int i = foot[k]; i >= 0; i = up[i]) legs[i >> 5] |= 1u << (i & 31); }
        floor = 1e9f; for (int k = 0; k < 2; ++k) floor = std::fmin(floor, b.gp[b.foot[k]].z + rot(b.gq[b.foot[k]], sole[k]).z);
        std::vector<float> z; for (int f = 0; f < c.n; f += step) z.push_back(feet(c, {f, f, 0}));
        std::sort(z.begin(), z.end()); lift = std::fmax(-.08f, std::fmin(.08f, floor - z[z.size() / 5]));                 // the feet stand on the floor for at least a fifth of any dance
        return true;
    }
    void pose(const Clip& c, float t, Pose& o) const {
        if (wild) { wild->pose(c, t, o.q, o.root, o.pel, o.spine, o.tail); return; }
        const Clip::At m = c.at(t); Q4 g[MAXB]; g[0] = glob[0]; const Q4 hips = turn(c, m, c.pel), home = conj(glob[0]); V3 p[MAXB]; p[0] = root + offset(c, m); p[0].z += lift; o.q[0] = rootq;
        for (int i = 1; i < n; ++i) {
            if (clip[i] >= 0) { g[i] = norm(mul(turn(c, m, clip[i]), fix[i])); o.q[i] = mul(conj(g[up[i]]), g[i]); }
            else if (i == spine) { g[i] = norm(mul(hips, glob[i])); o.q[i] = mul(conj(g[up[i]]), g[i]); } else { g[i] = mul(g[up[i]], rest[i]); o.q[i] = rest[i]; }
            if (legs[i >> 5] >> (i & 31) & 1) p[i] = p[up[i]] + rot(g[up[i]], place[i]);
        }
        float low = 1e9f; for (int k = 0; k < 2; ++k) low = std::fmin(low, p[foot[k]].z + rot(g[foot[k]], sole[k]).z); if (low < floor) p[0].z += std::fmin(.5f, floor - low);      // never through the floor
        o.root = p[0]; if (back) o.root.x = -o.root.x, o.root.y = -o.root.y; o.pel = place[pelvis]; if (spine >= 0) o.spine = rot(home, p[pelvis] + rot(hips, dSpine) - (p[pelvis] - rot(glob[0], place[pelvis])));
    }
};
}
