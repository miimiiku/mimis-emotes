// gamemap.h: where things are in the running game. The mod knows every place by its number in the copy it was made with; AT(number) is where that place is here.
// Nothing goes by a version number, a date or a file size: gamemap.inc looks at the code itself, and finds what has moved by its fingerprint.
#pragma once
#include <cstdint>
namespace gm {
#include "gamemap_table.inc"
constexpr int N = int(sizeof kKnown / sizeof *kKnown);
constexpr int index(uint32_t k) { int a = 0, b = N; while (a < b) { const int m = (a + b) / 2; if (kKnown[m] < k) a = m + 1; else b = m; } return a < N && kKnown[a] == k ? a : -1; }
struct Places { uint32_t v[N]; constexpr Places() : v() { for (int i = 0; i < N; ++i) v[i] = kKnown[i]; } };
extern Places g_at;                                                     // 0: this copy of the game does not have it
extern bool g_moved;                                                    // not everything is where it was in the copy we know
extern uint32_t g_size;                                                 // of the game in memory
extern uint8_t* g_game;
template <uint32_t K> constexpr const uint32_t& place() { static_assert(index(K) >= 0, "not in the table, see map/gen.py"); return g_at.v[index(K)]; }
inline uint32_t at(uint32_t known) { const int i = index(known); return i < 0 ? 0 : g_at.v[i]; }      // for tables
bool same(uint32_t rva, const void* want, uint32_t n);                  // is this the code we know at this place (rva as AT() gives it). Distances to other places in it may differ once things have moved
bool sure(uint32_t rva);                                                // code elsewhere in the game still leads here, or enough of the code here is what we know: the place is right, whatever somebody did to its first bytes
template <class... T> bool all(T... rva) { return ((rva != 0) && ...); }
}
#define AT(known) gm::place<known>()
