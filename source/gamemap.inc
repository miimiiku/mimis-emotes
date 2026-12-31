// gamemap.inc: finds the game in memory and everything in it that the mod uses. Included by EmoteHost.cpp only.
// 1. A big image in memory with the code we know at the places we know: that is it. A few places may look different, other mods put jumps there.
// 2. Else each fingerprint (gamemap_table.inc) is searched for in the whole code, once. A place counts when it came out the same way everywhere.
#define GM_TABLE
#include "gamemap.h"
namespace gm {
constinit Places g_at; bool g_moved = false; uint32_t g_size = 0; uint8_t* g_game = nullptr;
constexpr int NS = int(sizeof kSig / sizeof *kSig);
struct Part { uint8_t* p; size_t n; bool code; };
struct Image { uint8_t* base; size_t size; size_t code; std::vector<Part> part; };
inline bool bit(const uint8_t* m, uint32_t i) { return m[i >> 3] >> (i & 7) & 1; }
bool matches(const uint8_t* at, const Sig& s) { const uint8_t *b = kBytes + s.at, *m = b + s.n; for (uint32_t i = 0; i < s.n; ++i) if (at[i] != b[i] && bit(m, i)) return false; return true; }
bool look(const uint8_t* p, void* o, size_t n) { __try { memcpy(o, p, n); return true; } __except (EXCEPTION_EXECUTE_HANDLER) { return false; } }
// Every image in this process that could be the game: 90 MB or more of it, 30 of them code. However it got there, whatever it is called
std::vector<Image> images() {
    std::vector<Image> r; Image c{}; MEMORY_BASIC_INFORMATION m; HMODULE own = nullptr; GetModuleHandleExW(GET_MODULE_HANDLE_EX_FLAG_FROM_ADDRESS | GET_MODULE_HANDLE_EX_FLAG_UNCHANGED_REFCOUNT, reinterpret_cast<LPCWSTR>(&images), &own);
    const auto done = [&] { if (c.base && c.base != reinterpret_cast<uint8_t*>(own) && c.size >= 90u << 20 && c.size < 0x40000000 && c.code >= 30u << 20) r.push_back(c); c = Image{}; };
    for (uint64_t a = 0x10000; a < 0x7FFFFFFEFFFFull && VirtualQuery(reinterpret_cast<void*>(a), &m, sizeof m); a = uint64_t(m.BaseAddress) + m.RegionSize) {
        if (m.State == MEM_FREE) { done(); continue; } auto* b = static_cast<uint8_t*>(m.AllocationBase); if (b != c.base) { done(); c.base = b; }
        c.size = uint64_t(m.BaseAddress) + m.RegionSize - uint64_t(b); if (m.State != MEM_COMMIT || m.Protect & (PAGE_NOACCESS | PAGE_GUARD)) continue; const bool code = (m.Protect & 0xF0) != 0; if (code) c.code += m.RegionSize;
        if (!c.part.empty() && c.part.back().code == code && c.part.back().p + c.part.back().n == m.BaseAddress) c.part.back().n += m.RegionSize; else c.part.push_back({static_cast<uint8_t*>(m.BaseAddress), m.RegionSize, code});
    }
    done();
    for (Image& i : r) { uint8_t h[0x400]; if (!look(i.base, h, sizeof h) || h[0] != 'M' || h[1] != 'Z') continue; uint32_t e, n; memcpy(&e, h + 0x3C, 4); if (e > 0x380 || memcmp(h + e, "PE", 3)) continue; memcpy(&n, h + e + 0x50, 4);
        if (n >= 90u << 20 && n < i.size) { i.size = n; while (!i.part.empty() && i.part.back().p >= i.base + n) i.part.pop_back(); if (!i.part.empty() && i.part.back().p + i.part.back().n > i.base + n) i.part.back().n = size_t(i.base + n - i.part.back().p); } }      // its own word for where it ends, when it has one
    return r;
}
bool jump_here(const uint8_t* p) { uint8_t b[12]; return look(p, b, 12) && (b[0] == 0xE9 || (b[0] == 0xFF && b[1] == 0x25) || (b[0] == 0x48 && b[1] == 0xB8 && b[10] == 0xFF && b[11] == 0xE0)); }
// How many of the places we know are right where we know them, of how many. Somebody's jump at a function's start is left out of the count
int at_home(const Image& g, int* of) {
    int good = 0, all = 0; uint8_t b[256];
    for (int i = 0; i < NS; ++i) { const Sig& s = kSig[i]; if (uint64_t(s.home) + s.n > g.size || !look(g.base + s.home, b, s.n)) { ++all; continue; } if (matches(b, s)) { ++good; ++all; } else if (s.dist >= 0 || s.text || !jump_here(g.base + s.home)) ++all; }
    *of = all; return good;
}
struct Hit { uint32_t value[4]; int n; };
void walk(const uint8_t* p, size_t n, const uint8_t* lo, size_t size, const uint32_t* key, const uint8_t* bits, const std::vector<uint16_t>* bucket, bool code, Hit* hit) {
    const auto h = [](uint32_t k) { return k * 0x9E3779B1u >> 16; };
    __try { for (size_t i = 0; i + 4 <= n; ++i) { uint32_t k; memcpy(&k, p + i, 4); const uint32_t q = h(k); if (!(bits[q >> 3] >> (q & 7) & 1)) continue;
        for (const uint16_t si : bucket[q & 1023]) { const Sig& s = kSig[si]; if (key[si] != k || i < s.key || (!s.text && !code) || i - s.key + s.n > n) continue; const uint8_t* at = p + i - s.key; if (!matches(at, s)) continue;
            int64_t v = at - lo; if (s.dist >= 0) { int32_t d; memcpy(&d, at + s.dist, 4); v += s.dist + 4 + s.after + d; } v += s.add; Hit& r = hit[si]; if (v <= 0 || uint64_t(v) >= size) continue;
            bool had = false; for (int j = 0; j < r.n && j < 4; ++j) had |= r.value[j] == uint32_t(v); if (had) continue; if (r.n < 4) r.value[r.n] = uint32_t(v); ++r.n; } } }
    __except (EXCEPTION_EXECUTE_HANDLER) {}
}
int search(const Image& g, uint32_t* out) {                             // fills out with where each place is, 0 for the ones that did not come out. Returns how many did
    static uint32_t key[NS]; static uint8_t bits[8192]; std::vector<uint16_t> bucket[1024]; std::vector<Hit> hit(NS); memset(bits, 0, sizeof bits); memset(hit.data(), 0, sizeof(Hit) * NS);
    for (int i = 0; i < NS; ++i) { memcpy(&key[i], kBytes + kSig[i].at + kSig[i].key, 4); const uint32_t q = key[i] * 0x9E3779B1u >> 16; bits[q >> 3] |= 1 << (q & 7); bucket[q & 1023].push_back(uint16_t(i)); }
    for (const Part& p : g.part) walk(p.p, p.n, g.base, g.size, key, bits, bucket, p.code, hit.data());
    int got = 0;
    for (int k = 0; k < N; ++k) { uint32_t v = 0; int votes = 0; bool clash = false;
        for (int i = 0; i < NS; ++i) if (kSig[i].of == k) { const Hit& h = hit[i]; if (!h.n || (h.n > 1 && !kSig[i].text)) continue;       // settings records may be there more than once, all alike
            if (!votes || h.value[0] == v) { v = h.value[0]; ++votes; } else clash = true; }
        if (clash) { int best = 0, second = 0; for (int i = 0; i < NS; ++i) if (kSig[i].of == k && hit[i].n == 1) { int c = 0; for (int j = 0; j < NS; ++j) c += kSig[j].of == k && hit[j].n == 1 && hit[j].value[0] == hit[i].value[0]; if (c > best) { best = c; v = hit[i].value[0]; } else if (hit[i].value[0] != v && c > second) second = c; } if (best <= second) v = 0; }
        out[k] = v; got += v != 0; }
    return got;
}
void take(const Image& g, const uint32_t* v) { g_moved = v != nullptr; for (int i = 0; i < N; ++i) g_at.v[i] = v ? v[i] : kKnown[i]; g_size = uint32_t(g.size); g_game = g.base; }
int entry_of(uint32_t rva) { static thread_local int last = 0; if (rva - g_at.v[last] < 96 && g_at.v[last]) { bool nearer = false; for (int i = 0; i < N; ++i) nearer |= g_at.v[i] && g_at.v[i] <= rva && g_at.v[i] > g_at.v[last]; if (!nearer) return last; }
    int b = -1; for (int i = 0; i < N; ++i) if (g_at.v[i] && g_at.v[i] <= rva && rva - g_at.v[i] < 96 && (b < 0 || g_at.v[i] > g_at.v[b])) b = i; if (b >= 0) last = b; return b; }
uint32_t known(uint32_t rva) { if (!g_moved) return rva; for (int i = 0; i < N; ++i) if (g_at.v[i] == rva && rva) return kKnown[i]; return 0; }
bool fits(uint32_t rva, const uint8_t* have, const void* want, uint32_t n) {      // have: the bytes from there
    const uint8_t* w = static_cast<const uint8_t*>(want); if (!memcmp(have, w, n)) return true; if (!g_moved || !rva) return false; const int e = entry_of(rva); if (e < 0) return false; const uint32_t o = rva - g_at.v[e];
    for (uint32_t i = 0; i < n; ++i) if (have[i] != w[i] && (o + i >= 96 || bit(kCodeMask[e], o + i))) return false; return true;
}
bool same(uint32_t rva, const void* want, uint32_t n) {
    uint8_t b[96]; if (!rva || n > 96 || !g_game || !look(g_game + rva, b, n)) return false; if (fits(rva, b, want, n)) return true;
    if (!known(rva) || !jump_here(g_game + rva)) return false; if (n > 16) memcpy(b, want, 16); return n <= 16 || fits(rva, b, want, n);      // another mod sits at its start, what follows is right
}
// Mods and launchers patch the start of a function in many ways, and some patch a call or jump further in. What counts is that the place is right:
// one of the game's own calls still goes there, or what comes after the first 16 bytes is the code we know.
bool sure(uint32_t rva) {
    if (!rva || !g_game) return false; int k = -1; for (int i = 0; i < N; ++i) if (g_at.v[i] == rva) { k = i; break; } if (k < 0) return false;
    MEMORY_BASIC_INFORMATION m; if (!VirtualQuery(g_game + rva, &m, sizeof m) || m.State != MEM_COMMIT || !(m.Protect & 0xF0) || (m.Protect & PAGE_GUARD)) return false;
    if (g_moved) return true;                                          // it was found by its fingerprints a moment ago
    for (int i = 0; i < NS; ++i) { const Sig& s = kSig[i]; if (s.of != k || s.text) continue; uint8_t b[256]; if (uint64_t(s.home) + s.n > g_size || !look(g_game + s.home, b, s.n)) continue;
        if (s.dist >= 0) { int32_t d; memcpy(&d, b + s.dist, 4); if (matches(b, s) && s.home + s.dist + 4 + s.after + d + s.add == rva) return true; continue; }
        if (s.home != rva || s.n < 24) continue; const uint8_t *w = kBytes + s.at, *e = w + s.n; bool good = true; for (uint32_t j = 16; j < s.n && good; ++j) good = b[j] == w[j] || !bit(e, j); if (good) return true; }
    return false;
}
}
