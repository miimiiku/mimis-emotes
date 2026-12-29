// pack.inc: reads the files packed behind a DLL (made by pack.py). Only the list is kept in memory; a file is read, unpacked and checked when it is asked for.
// Last 32 bytes: 'MIMIPAK1', u64 list offset, u32 list size, u32 count, u32 crc32 of the list, u32 0.
// List entry: u16 name length, name (lower case, /), u8 method, u64 offset, u32 packed, u32 raw, u32 crc32 of raw. Method 0 as it is, 1 deflate, 2 tables of floats (see filt.py).
#pragma once
#include <cstdint>
#include <cstring>
#include <cmath>
#include <string>
#include <vector>
#include <memory>
#include <mutex>
#include <atomic>
#include <algorithm>
#include <unordered_map>
namespace pack {
typedef uint8_t u8; typedef uint16_t u16; typedef uint32_t u32; typedef uint64_t u64;
namespace in {
template <class T> inline T get(const u8* p) { T v; memcpy(&v, p, sizeof v); return v; }
inline u32 crc(const u8* p, size_t n) {
    static const auto T = [] { std::vector<u32> t(8 * 256); for (u32 i = 0; i < 256; ++i) { u32 c = i; for (int k = 0; k < 8; ++k) c = c >> 1 ^ (c & 1 ? 0xEDB88320u : 0); t[i] = c; } for (u32 i = 0; i < 256; ++i) for (int k = 1; k < 8; ++k) t[k * 256 + i] = t[(k - 1) * 256 + i] >> 8 ^ t[t[(k - 1) * 256 + i] & 255]; return t; }();
    const u32* t = T.data(); u32 c = ~0u;
    for (; n >= 8; p += 8, n -= 8) { const u32 a = get<u32>(p) ^ c, b = get<u32>(p + 4); c = t[7 * 256 + (a & 255)] ^ t[6 * 256 + (a >> 8 & 255)] ^ t[5 * 256 + (a >> 16 & 255)] ^ t[4 * 256 + (a >> 24)] ^ t[3 * 256 + (b & 255)] ^ t[2 * 256 + (b >> 8 & 255)] ^ t[256 + (b >> 16 & 255)] ^ t[b >> 24]; }
    for (; n; ++p, --n) c = c >> 8 ^ t[(c ^ *p) & 255]; return ~c;
}
// ---- deflate. true only if the data is sound and gives exactly `out` bytes
struct Huff {                                                    // codes up to 11 bits come straight from a table, longer ones are counted down
    static const int W = 11; u16 fast[1 << W]; u16 count[16], sym[320];
    bool make(const u8* len, int n) {
        memset(count, 0, sizeof count); for (int i = 0; i < n; ++i) ++count[len[i]]; count[0] = 0;
        int left = 1; for (int l = 1; l < 16; ++l) { left = left * 2 - count[l]; if (left < 0) return false; }
        u16 at[16], code[16]; at[1] = 0; code[1] = 0; for (int l = 1; l < 15; ++l) { at[l + 1] = u16(at[l] + count[l]); code[l + 1] = u16((code[l] + count[l]) << 1); }
        memset(fast, 0, sizeof fast);
        for (int i = 0; i < n; ++i) if (const int l = len[i]) { sym[at[l]++] = u16(i); u32 c = code[l]++, r = 0; if (l > W) continue; for (int k = 0; k < l; ++k) r |= (c >> k & 1) << (l - 1 - k); for (; r < 1u << W; r += 1u << l) fast[r] = u16(i << 4 | l); }
        return true;
    }
};
inline bool inflate(const u8* p, size_t n, u8* out, size_t size) {
    static const u16 LB[29] = {3,4,5,6,7,8,9,10,11,13,15,17,19,23,27,31,35,43,51,59,67,83,99,115,131,163,195,227,258}, DB[30] = {1,2,3,4,5,7,9,13,17,25,33,49,65,97,129,193,257,385,513,769,1025,1537,2049,3073,4097,6145,8193,12289,16385,24577};
    static const u8 LX[29] = {0,0,0,0,0,0,0,0,1,1,1,1,2,2,2,2,3,3,3,3,4,4,4,4,5,5,5,5,0}, DX[30] = {0,0,0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7,8,8,9,9,10,10,11,11,12,12,13,13}, ORD[19] = {16,17,18,0,8,7,9,6,10,5,11,4,12,3,13,2,14,1,15};
    u64 b = 0; int k = 0; size_t at = 0, o = 0; int over = 0; auto L = std::make_unique<Huff>(), D = std::make_unique<Huff>();
    const auto fill = [&] { if (at + 8 <= n) { b |= get<u64>(p + at) << k; at += size_t(63 - k) >> 3; k |= 56; } else while (k <= 56) { if (at < n) b |= u64(p[at++]) << k; else ++over; k += 8; } };
    const auto take = [&](int c) { const u32 v = u32(b & ((u64(1) << c) - 1)); b >>= c; k -= c; return v; };
    const auto next = [&](const Huff& h) -> int { const u16 f = h.fast[b & ((1 << Huff::W) - 1)]; if (f) { b >>= f & 15; k -= f & 15; return f >> 4; }
        int c = 0, first = 0, i = 0; for (int l = 1; l < 16; ++l) { c |= int(b >> (l - 1) & 1); const int m = h.count[l]; if (c - first < m) { b >>= l; k -= l; return h.sym[i + c - first]; } i += m; first = (first + m) << 1; c <<= 1; } return -1; };
    for (bool last = false; !last;) {
        fill(); if (over > 8) return false; last = take(1); const u32 type = take(2);
        if (type == 0) { take(k & 7); fill(); const u32 z = take(16), c = take(16); if ((z ^ c) != 0xFFFF) return false; const size_t back = size_t(k >> 3); if (over > int(back)) return false; at -= back - size_t(over); over = 0; b = 0; k = 0; if (z > n - at || z > size - o) return false; memcpy(out + o, p + at, z); at += z; o += z; continue; }
        if (type == 3) return false; u8 len[320];
        if (type == 1) { for (int i = 0; i < 288; ++i) len[i] = i < 144 ? 8 : i < 256 ? 9 : i < 280 ? 7 : 8; if (!L->make(len, 288)) return false; memset(len, 5, 30); if (!D->make(len, 30)) return false; }
        else { const int nl = int(take(5)) + 257, nd = int(take(5)) + 1, nc = int(take(4)) + 4; if (nl > 286 || nd > 30) return false; u8 c[19]{}; for (int i = 0; i < nc; ++i) { if (k < 3) fill(); c[ORD[i]] = u8(take(3)); } if (!L->make(c, 19)) return false;
            for (int i = 0; i < nl + nd;) { fill(); if (over > 8) return false; const int s = next(*L); if (s < 0) return false; if (s < 16) { len[i++] = u8(s); continue; } if (s == 16 && !i) return false; const u8 v = s == 16 ? len[i - 1] : u8(0); int r = s == 16 ? 3 + int(take(2)) : s == 17 ? 3 + int(take(3)) : 11 + int(take(7)); if (i + r > nl + nd) return false; while (r--) len[i++] = v; }
            if (!len[256] || !D->make(len + nl, nd) || !L->make(len, nl)) return false; }
        for (;;) {
            if (k < 48) { fill(); if (over > 8) return false; } int s = next(*L);
            if (s < 256) { if (s < 0 || o >= size) return false; out[o++] = u8(s); if (k < 48) continue; s = next(*L); if (s < 256) { if (s < 0 || o >= size) return false; out[o++] = u8(s); continue; } fill(); }
            if (s == 256) break; s -= 257; if (s > 28) return false; size_t m = LB[s] + take(LX[s]); if (k < 32) fill(); const int d = next(*D); if (d < 0 || d > 29) return false; const size_t w = DB[d] + take(DX[d]); if (w > o || m > size - o) return false;
            u8* q = out + o; const u8* f = q - w; o += m; if (w >= 8 && o + 8 <= size) { for (size_t i = 0; i < m; i += 8) memcpy(q + i, f + i, 8); } else if (w == 1) memset(q, *f, m); else while (m--) *q++ = *f++;
        }
    }
    return o == size && over * 8 <= k;                           // nothing was taken from behind the end
}
// ---- method 2: back from the misses to the numbers
#pragma clang fp contract(off)
inline bool table_rows(const u8* z, size_t nz, const u8* mode, u32 c, u32 rows, u8* out, std::vector<u8>& tmp) {
    tmp.resize(size_t(c) * rows * 4); if (!inflate(z, nz, tmp.data(), tmp.size())) return false; const size_t plane = size_t(c) * rows; u32* const t = reinterpret_cast<u32*>(out);
    const auto miss = [&](u32 col, u32 r) { const u8* q = tmp.data() + size_t(col) * rows + r; const u32 v = u32(q[0]) << 24 | u32(q[plane]) << 16 | u32(q[plane * 2]) << 8 | q[plane * 3]; return v >> 1 ^ (0u - (v & 1)); };
    for (int pass = 0; pass < 2; ++pass) for (u32 i = 0; i < c; ++i) { const u8 m = mode[i]; u32* w = t + i;
        if (m < 4) { if (pass) continue; u32 a = 0, b = 0, d = 0;
            for (u32 r = 0; r < rows; ++r, w += c) { u32 v = miss(i, r); const int k = (std::min<int>)(m, int(r)); if (k == int(m)) v += m == 0 ? 0 : m == 1 ? a : m == 2 ? 2 * a - b : 3 * a - 3 * b + d; else if (k) v += k == 1 ? a : 2 * a - b; d = b; b = a; a = v; *w = v; } }
        else if (pass) { const u32 j = m & 3, q = i - j; u32 o[3], k = 0; for (u32 x = 0; x < 4; ++x) if (x != j) o[k++] = q + x; u32 sign = 0;      // checked by the caller: q..q+3 are columns
            for (u32 r = 0; r < rows; ++r, w += c) { const u32* l = t + size_t(r) * c; float f[3]; for (int x = 0; x < 3; ++x) memcpy(f + x, l + o[x], 4); const double x = f[0], y = f[1], s = f[2]; const double e = 1.0 - x * x - y * y - s * s; const float g = float(std::sqrt(e > 0.0 ? e : 0.0)); u32 v; memcpy(&v, &g, 4); v = (v + miss(i, r)) ^ sign; sign = v & 0x80000000u; *w = v; } } }
    return true;
}
inline bool table(const u8* p, size_t n, u8* out, size_t size) {
    if (n < 24) return false; const u32 h = get<u32>(p), c = get<u32>(p + 4), rows = get<u32>(p + 8), step = get<u32>(p + 12), nb = get<u32>(p + 16), nh = get<u32>(p + 20);
    if (!c || c > 100000 || !rows || !step || nb != (u64(rows) + step - 1) / step || u64(c) * rows * 4 + h > size || u64(step) * c * 4 > (64u << 20)) return false;
    const size_t body = size_t(c) * rows * 4, tail = size - h - body; u64 at = 24 + u64(c) + u64(nb) * 4; if (at + nh > n) return false; const u8* const mode = p + 24;
    for (u32 i = 0; i < c; ++i) { const u8 m = mode[i]; if (m < 4) continue; if (m < 16 || m > 19 || (m & 3u) > i || i - (m & 3u) + 4 > c) return false; for (u32 x = 0; x < 4; ++x) if (x != (m & 3u) && mode[i - (m & 3u) + x] >= 4) return false; }
    std::vector<u8> ht(h + tail); if (!inflate(p + at, nh, ht.data(), ht.size())) return false; memcpy(out, ht.data(), h); memcpy(out + h + body, ht.data() + h, tail); at += nh;
    std::vector<size_t> from(nb + 1); for (u32 i = 0; i < nb; ++i) { from[i] = size_t(at); at += get<u32>(p + 24 + c + i * 4); if (at > n) return false; } from[nb] = size_t(at); if (at != n) return false;
    std::vector<u8> own; u8* to = out + h; if (h & 3) { own.resize(body); to = own.data(); }          // the table is worked on as whole numbers
    std::atomic<u32> job{0}; std::atomic<bool> ok{true};
    const auto work = [&] { try { std::vector<u8> tmp; for (u32 i; ok && (i = job++) < nb;) if (!table_rows(p + from[i], from[i + 1] - from[i], mode, c, (std::min)(step, rows - i * step), to + size_t(i) * step * c * 4, tmp)) ok = false; } catch (...) { ok = false; } };
    work();                                                           // on the caller's thread only: the game needs the other cores more
    if (ok && to != out + h) memcpy(out + h, to, body); return ok;
}
}
struct Entry { u64 at; u32 packed, raw, crc; u8 method; };
struct Book { std::unordered_map<std::string, Entry> e; u64 id = 0; HANDLE f = INVALID_HANDLE_VALUE; ~Book() { if (f != INVALID_HANDLE_VALUE) CloseHandle(f); } };
inline std::shared_ptr<Book>& slot() { static std::shared_ptr<Book> b; return b; }
inline std::mutex& lock() { static std::mutex m; return m; }
inline std::shared_ptr<Book> book() { std::lock_guard<std::mutex> l(lock()); return slot(); }
inline bool at(HANDLE f, u64 where, void* to, u32 n) { OVERLAPPED o{}; o.Offset = DWORD(where); o.OffsetHigh = DWORD(where >> 32); DWORD g = 0; return ReadFile(f, to, n, &g, &o) && g == n; }
inline std::string plain(const char* n) { std::string s = n ? n : ""; for (char& c : s) { if (c == '\\') c = '/'; else if (c >= 'A' && c <= 'Z') c += 32; } return s; }

inline bool open(const wchar_t* file) { try {
    auto b = std::make_shared<Book>(); b->f = CreateFileW(file, GENERIC_READ, FILE_SHARE_READ | FILE_SHARE_DELETE, nullptr, OPEN_EXISTING, FILE_FLAG_RANDOM_ACCESS, nullptr); LARGE_INTEGER z{}; if (b->f == INVALID_HANDLE_VALUE || !GetFileSizeEx(b->f, &z) || z.QuadPart < 32) return false;
    const u64 size = u64(z.QuadPart); u8 t[32]; if (!at(b->f, size - 32, t, 32) || memcmp(t, "MIMIPAK1", 8)) return false;
    const u64 where = in::get<u64>(t + 8); const u32 n = in::get<u32>(t + 16), count = in::get<u32>(t + 20), sum = in::get<u32>(t + 24); if (n > (8u << 20) || where > size - 32 || n > size - 32 - where || count > 100000) return false;
    std::vector<u8> v(n); if (n && !at(b->f, where, v.data(), n)) return false; if (in::crc(v.data(), n) != sum) return false;
    size_t p = 0; for (u32 i = 0; i < count; ++i) { if (p + 2 > n) return false; const size_t l = in::get<u16>(&v[p]); p += 2; if (p + l + 21 > n) return false; std::string name(reinterpret_cast<char*>(&v[p]), l); const u8* q = &v[p + l]; const Entry e{in::get<u64>(q + 1), in::get<u32>(q + 9), in::get<u32>(q + 13), in::get<u32>(q + 17), q[0]}; p += l + 21;
        if (e.at > where || e.packed > where - e.at || e.method > 2 || e.raw > (256u << 20) || (!e.method && e.raw != e.packed)) return false; b->e[std::move(name)] = e; }
    b->id = u64(sum) << 32 | (u64(size) ^ u64(count) << 20 & 0xFFFFFFFFu); std::lock_guard<std::mutex> l(lock()); slot() = b; return true; } catch (...) { return false; }
}
inline bool has(const char* name) { const auto b = book(); return b && b->e.count(plain(name)); }
inline u32 count() { const auto b = book(); return b ? u32(b->e.size()) : 0; }
inline u64 id() { const auto b = book(); return b ? b->id : 0; }                                                   // another one for every other content
inline bool read(const char* name, std::vector<u8>& out) { out.clear(); try {
    const auto b = book(); if (!b) return false; const auto i = b->e.find(plain(name)); if (i == b->e.end()) return false; const Entry e = i->second;
    std::vector<u8> z; if (!e.method) { out.resize(e.raw); if (e.raw && !at(b->f, e.at, out.data(), e.raw)) { out.clear(); return false; } }
    else { z.resize(e.packed); out.resize(e.raw); if (!e.packed || !at(b->f, e.at, z.data(), e.packed) || !(e.method == 1 ? in::inflate(z.data(), z.size(), out.data(), out.size()) : in::table(z.data(), z.size(), out.data(), out.size()))) { out.clear(); return false; } }
    if (in::crc(out.data(), out.size()) != e.crc) { out.clear(); return false; } return true; } catch (...) { out.clear(); return false; }
}
}
