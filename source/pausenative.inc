// pausenative.inc - our own category "mimi's emotes" as the LAST entry of the game's Settings list, with sliders "Emote volume" 0-100 and "Emote speed" 50-150 (step 5), "Slide while emoting", "Show props", the same two for NPCs and for animals ("... copy your emote", "... do random emotes") On/Off, "Stop emote key" and "Controller stop button": pick the row (left, right, Enter or click), it shows PRESS A KEY / PRESS BUTTONS; hold one or several, letting go of the first one takes them all.
// No VISE, no overlay: the game's own category list, page builder, row factory, list code and label lookup do the work.  every function we call or
// hook and both stock records are byte-checked (vtables, attribute keys and the row pool pointer are plain addresses).
//   pause_start(EmoteHost_Game(), EmoteHost_Hook, get, set, logfn)   once, as early as the game image is there; true = the rows will be in the menu
//     int  get(int id)              what the row shows when the page opens     id 0 = volume 0..100, id 1 = speed 50..150, id 2 = slide 0/1, id 3 = props 0/1, 4-7 = NPCs copy, NPCs random, animals copy, animals random 0/1, id 8 = NPCs react 0/1, id 9 = stop keys, up to three Windows key codes, one a byte, lowest first (nonsense: shows Z)
//                                                                            id 10 = controller buttons, a bit mask (nonsense: B), named by pause_pad's second function
//   bool pause_listening()          any thread, cheap: true while a key row waits (until a choice, 8 s, or the page/Settings closes)
//   bool pause_key(int vk, down)    any thread, every key down and up while listening. true = taken, hide it from the game, its repeats and release too. Esc = keep the old choice
//                                   the new keys go out through set(9, keys) on the game's UI thread, one menu frame later; buttons through set(10, mask)
//   pause_pad(buttons, name, hide)  before pause_start: u32 buttons() = held now, name(mask, text, size), hide() = called every menu frame while the game must not see the controller
//     void set(int id, int value)   the player changed it in the menu (game UI thread, also while paused: only store it, save the file elsewhere)
//   pause_poll()                    optional, any tick: hands over a change if the game's change event was missed; one flag test while Settings is closed
//   pause_stop()                    category and rows no longer appear, labels keep working for a page that is still open
// Hooks: 0x23A5590 list builder (after the game added all of its own, ACCOUNT is not always there, ours goes in), 0x239E0A0 page finish (our rows), 0x23A7A20 "setting changed"
//   (ours are taken out, the game's own go through), 0x375D280 label hash -> text, 0x23A5BF0 Settings frame update (UI thread, only while
//   Settings is open: key row state), 0x23A70B0 "confirm" on the selected row.
// Key names: the list row turns its number into a label through the game's table of converters (singleton at +74FA5C0, sorted by key). We add one dictionary of our own to it, made
//   with the game's constructor and allocator. If any part of that differs, only the key row is left out.
// If the category cannot be used (code differs, hook refused, or the game did not take it), the same rows appear as section "mimi's emotes" at the end of Settings > Audio.
#pragma once
#include <windows.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <atomic>
#ifndef PAUSENATIVE_PAGE
#define PAUSENATIVE_PAGE 0xB86613FFu      // fallback only: AudioSetting
#endif
#ifndef PAUSENATIVE_TEST                   // the test drives time and keys itself
#define PAUSENATIVE_TEST 0
#define PAUSENATIVE_TICK() GetTickCount64()
#define PAUSENATIVE_DOWN(vk) (GetAsyncKeyState(vk) < 0)
#endif
namespace pausenative {
enum : unsigned { OWN_PAGE = 0x16C6CA54u,     // "GeneralSetting": a page id the game knows, but no category uses it and no stock setting is on it
                  FIRST_PAGE = 0x1B243ADFu,   // ControlsSetting, the first category 0x23A5590 adds
                  LAYOUT_DEFAULT = 0xE4DF46D5u }; // "default", as every category except CONTROLS and ACCOUNT
typedef uint8_t u8; typedef uint16_t u16; typedef uint32_t u32; typedef uint64_t u64;
typedef int (*HostHook)(u32 rva, const u8* want, u32 steal, void* to, void** tramp); typedef int (*GetFn)(int); typedef void (*SetFn)(int, int); typedef void (*LogFn)(const char*);
struct Code { u32 rva; u8 b[16]; };
static const Code kCode[] = {
    {0x239E0A0, {0x41,0x56,0x56,0x57,0x53,0x48,0x83,0xEC,0x28,0x48,0x89,0xCF,0x48,0x8B,0x89,0x20}},   // int  page_finish(page, int* rows): sorts sections, counts rows
    {0x23A7A20, {0x41,0x57,0x41,0x56,0x41,0x55,0x41,0x54,0x56,0x57,0x55,0x53,0x48,0x81,0xEC,0x38}},   // void changed(controller, void* value)
    {0x375D280, {0x56,0x57,0x53,0x48,0x83,0xEC,0x40,0x45,0x31,0xC9,0x31,0xF6,0xE8,0x3F,0xAE,0xFF}},   // const char* label(context, u32 hash, bool)
    {0x239E120, {0x56,0x57,0x53,0x48,0x83,0xEC,0x20,0x48,0x85,0xD2,0x74,0x0B,0x48,0x89,0xD0,0x8B}},   // section* find_or_add(page, {u32 title, u32 order}*)
    {0x23A1050, {0x56,0x57,0x53,0x48,0x83,0xEC,0x20,0x48,0x8B,0x01,0x48,0x89,0xCE,0x48,0x85,0xC0}},   // row* make_row(Desc*)
    {0x22BE480, {0x41,0x56,0x56,0x57,0x53,0x48,0x83,0xEC,0x28,0x4C,0x8D,0x74,0x24,0x20,0x89,0xD3}},   // void grow(list*, u32 capacity)
    // the category list, only needed for our own category
    {0x23A5790, {0x41,0x57,0x41,0x56,0x41,0x54,0x56,0x57,0x55,0x53,0x48,0x83,0xEC,0x40,0x48,0x8B}},   // void add_category(settings, u32* page, u32 name, u32 text, u32 layout)
    {0x23A5590, {0x56,0x57,0x48,0x83,0xEC,0x58,0x48,0x89,0xCE,0x48,0x81,0xC1,0xD8,0x0E,0x00,0x00}},   // the only caller: empties the list, then adds all
    {0x23A55F1, {0xC7,0x02,0xDF,0x3A,0x24,0x1B,0xE8,0x94,0x01,0x00,0x00,0x48,0x8D,0x54,0x24,0x4C}},   // its first add: ControlsSetting
    {0x23A5830, {0x41,0x57,0x41,0x56,0x41,0x54,0x56,0x57,0x55,0x53,0x48,0x83,0xEC,0x20,0x40,0x8A}},  // category constructor (page +0x30, name +0x34, text +0x38, layout +0x3C)
    // the key row
    {0x18748B0, {0x56,0x48,0x8B,0x05,0x08,0x5D,0xC8,0x05,0x48,0x85,0xC0,0x74,0x57,0x0F,0xB7,0x50}},   // converter* find_converter(u32 key), reads the table at +74FA5C0
    {0x22EAF80, {0x41,0x57,0x41,0x56,0x41,0x55,0x41,0x54,0x56,0x57,0x55,0x53,0x48,0x81,0xEC,0x88}},   // number -> label dictionary, the layout make_dict() writes
    {0x13C2ED0, {0x56,0x48,0x83,0xEC,0x20,0xB9,0x28,0x00,0x00,0x00,0xBA,0x08,0x00,0x00,0x00,0xE8}},   // dictionary* new_dictionary()
    {0x4D9C140, {0x48,0x89,0xC8,0x48,0x89,0xD1,0x48,0x89,0xC2,0xE9,0x12,0x00,0x00,0x00,0xCC,0xCC}},   // void* alloc(align, size)
    {0x23ACC70, {0x48,0x83,0xEC,0x48,0x48,0x8D,0x44,0x24,0x27,0x4C,0x8D,0x44,0x24,0x28,0x4C,0x8D}},   // void refresh_selected_row(settings), the last step of 0x23A7A20
    {0x23A5515, {0x48,0x89,0x35,0x24,0x9A,0x50,0x05,0xE8,0x6F,0x00,0x00,0x00,0x48,0x8D,0x05,0xE8}},   // Settings opens: writes +78AEF40, which pause_poll reads
    {0x23A3550, {0x41,0x57,0x41,0x56,0x56,0x57,0x55,0x53,0x48,0x83,0xEC,0x58,0x48,0x8B,0x41,0x40}},   // list row: load value and limits
    {0x23A5BF0, {0x56,0x48,0x83,0xEC,0x20,0x80,0xB9,0x8C,0x1B,0x00,0x00,0x01,0x48,0x89,0xCE,0x75}},   // void frame(settings)
    {0x23A70B0, {0x56,0x57,0x48,0x83,0xEC,0x58,0x48,0x8D,0x44,0x24,0x28,0x4C,0x8D,0x44,0x24,0x38}},   // void confirm(settings): runs the selected row's action, does nothing for rows without one
    {0x4EED230, {0x48,0x8B,0x41,0x08,0x0F,0xB6,0x40,0x1D,0x48,0x83,0xF8,0x03,0x77,0x0C,0x48,0x8D}},   // size of an enum member, the class of our list record
    {0x23A3370, {0x41,0x57,0x41,0x56,0x41,0x54,0x56,0x57,0x55,0x53,0x48,0x83,0xEC,0x60,0x8B,0x41}}};  // list row: the player changed it
enum { BASE_CODES = 6, TAB_CODES = 10, ALL_CODES = sizeof kCode / sizeof *kCode };
static const u32 &kVtNumber = AT(0x61CAD60), &kVtBool = AT(0x61CAE80), &kVtList = AT(0x61CAF90), &kVtMember = AT(0x659E6C0), &kVtMemberEnum = AT(0x659E730), &kVtDict = AT(0x61AE530), &REC_NUMBER = AT(0x6C332A9), &REC_BOOL = AT(0x6C35917), &REC_LIST = AT(0x6C35232), &KEY_LABEL = AT(0x98D5348), &KEY_KIND = AT(0x98D5378), &KEY_MIN = AT(0x98D4AC0), &KEY_MAX = AT(0x98D4AC4), &KEY_STEP = AT(0x98D4AD0), &KEY_LMIN = AT(0x98D4AB8), &KEY_LMAX = AT(0x98D4ABC), &KEY_LSTEP = AT(0x98D4AD4), &SETTINGS_OPEN = AT(0x78AEF40);
struct Desc { void* member; void* parent; void* value; }; struct List { u32 cap, count; void** rows; u32 title, order; u8 shown; };
struct Label { u32 hash; const char* text; };
static const Label kText[] = {{0xE307E001u, "Emotes"}, {0xE307E002u, "Emote volume"}, {0xE307E008u, "Emote speed"}, {0xE307E003u, "Slide while emoting"},
    {0xE307E005u, "Show props"}, {0xE307E00Bu, "NPCs copy your emote"}, {0xE307E00Cu, "NPCs do random emotes"}, {0xE307E00Du, "Animals copy your emote"}, {0xE307E00Eu, "Animals do random emotes"}, {0xE307E00Fu, "NPCs react to emotes"}, {0xE307E006u, "Stop emote key"}, {0xE307E007u, "Controller stop button"},
    {0xE307E009u, "Last emote key"}, {0xE307E00Au, "Controller last emote button"}, {0xE307E004u, "mimi's emotes"}};      // 0 section on our own page, 1-13 rows, 14 category name and fallback section
enum { ROWS = 13, NUMBERS = 2, KEYROW = 9, KEYROWS = 4, CAT = 14 };      // rows 0-1 are numbers, 2-8 On/Off, 9-12 wait for keys (always last on the page): stop, last emote; the odd ones for controller buttons, the last two may be "Not set" (0)
// The key row is a list of three: 0 and 2 = PRESS A KEY, 1 = the key's name in the middle, so left and right both start it. Label of key vk = KEY_TEXT + vk, KEY_TEXT itself = PRESS A KEY.
enum : u32 { KEY_TEXT = 0xE307E100u, KEY_CONV = 0xE307E0F0u, PAD_PRESS = 0xE307E0F8u, NOT_SET = 0xE307E0F9u, NEW_PRESS = 0xE307E0FAu, NONE = 0xFFFFFFFFu, COMBO_TEXT = 0xE307E200u, STOCK_CONV = 0xD614855Du, SHOW_KEY = 1, SHOW_PRESS = 2 };      // STOCK_CONV: the dictionary the copied list row uses
enum : u32 { IDLE = 0, LISTEN = 1, PICKED = 2, CANCELLED = 3, LISTEN_MS = 8000, GUARD_MS = 150, QUIET_MS = 400 };                       // g_state; what was picked is in g_pick
static char g_name[256][32];
static const u32 kZero = 0, kOne = 1, kLast = 2, kSlider[2] = {1, 0}; static const struct { u32 lo, hi, step; double normal; } kNumber[NUMBERS] = {{0, 100, 5, 70.0}, {50, 150, 5, 100.0}};
static u8* G; static GetFn g_get; static SetFn g_set; static LogFn g_log; static std::atomic<bool> g_on{false}; static bool g_once; static int g_rows = ROWS; static std::atomic<bool> g_open{false};
static std::atomic<u32> g_state{IDLE}, g_held{0}, g_pick{0}, g_chord{0}, g_which{0}; static std::atomic<u64> g_since{0};                                   // shared with the key threads; the rest of the key row lives on the UI thread
static int g_bind[KEYROWS] = {'Z', 2, 0, 0}, g_index = -1; static u64 g_quiet; static u8* g_dict[KEYROWS]; static u32* g_label_slot[KEYROWS]; static u32 g_combo[KEYROWS]; static char g_combo_text[KEYROWS][8][96]; static u32 g_pad_skip, g_pad_acc;
static u32 (*g_pad)(); static void (*g_pad_name)(u32, char*, size_t); static void (*g_pad_hide)();      static bool g_focus, g_enter, g_click;      // g_index: place of the first key row on the page, the second one follows it
alignas(8) static volatile u32 g_val[ROWS];                          // the rows write here: [0] and [1] numbers, [2] to [8]: low byte = bool
static std::atomic<int> g_seen[ROWS]; static std::atomic<bool> g_tab{false}; static bool g_tab_said;
typedef int (*FinishFn)(u8*, int*); typedef void (*ChangedFn)(void*, void*); typedef const char* (*LabelFn)(void*, u32, u8); typedef void (*AddFn)(u8*, const u32*, u32, u32, u32); typedef u64 (*BuildFn)(u8*);
static FinishFn o_finish; static ChangedFn o_changed; static LabelFn o_label; static BuildFn o_build; static void (*o_frame)(u8*); static void (*o_confirm)(u8*);
inline void say(const char* t) { if (g_log) g_log(t); }
inline bool readable(const void* p, size_t n) { MEMORY_BASIC_INFORMATION m; const u8* q = static_cast<const u8*>(p); return VirtualQuery(p, &m, sizeof m) && m.State == MEM_COMMIT && !(m.Protect & (PAGE_NOACCESS | PAGE_GUARD)) && q + n <= static_cast<u8*>(m.BaseAddress) + m.RegionSize; }
template <class T> inline T at(u32 rva) { T v; memcpy(&v, G + rva, sizeof v); return v; }

// Member descriptions of our own, in the game's format: a copy of a stock record with our attribute table in front (label, slider look, limits).
struct Attr { const void* const* vt; int id; };
static void* attr_none(void*, u32) { return nullptr; }
static const void* attr_find(Attr* a, u32 key) {
    if (!key) return nullptr; if (key == at<u32>(KEY_LABEL)) return &kText[1 + a->id].hash; if (a->id >= KEYROW) return key == at<u32>(KEY_LMIN) ? &kZero : key == at<u32>(KEY_LMAX) ? &kLast : key == at<u32>(KEY_LSTEP) ? &kOne : nullptr; if (a->id >= NUMBERS) return nullptr;
    const auto& n = kNumber[a->id]; return key == at<u32>(KEY_KIND) ? kSlider : key == at<u32>(KEY_MIN) ? &n.lo : key == at<u32>(KEY_MAX) ? &n.hi : key == at<u32>(KEY_STEP) ? &n.step : nullptr;
}
static const void* const kAttrVt[6] = {(const void*)&attr_none, (const void*)&attr_find, (const void*)&attr_none, (const void*)&attr_none, (const void*)&attr_none, (const void*)&attr_none};
static Attr g_attr[ROWS] = {{kAttrVt, 0}, {kAttrVt, 1}, {kAttrVt, 2}, {kAttrVt, 3}, {kAttrVt, 4}, {kAttrVt, 5}, {kAttrVt, 6}, {kAttrVt, 7}, {kAttrVt, 8}, {kAttrVt, 9}, {kAttrVt, 10}, {kAttrVt, 11}, {kAttrVt, 12}}; alignas(16) static u8 g_rec[ROWS][0x40]; static struct { void* vt; void* rec; } g_member[ROWS];

static int clampv(int id, int v) { if (id == KEYROW + 2) { if (v < 3 || v > 0xFFFFFF) return 0; for (int k = v; k; k >>= 8) if ((k & 0xFF) < 3 || (k & 0xFF) == VK_ESCAPE) return 0; return v; } if (id == KEYROW + 3) return v <= 0 ? 0 : v; if (id == KEYROW) { if (v < 3 || v > 0xFFFFFF) return 'Z'; for (int k = v; k; k >>= 8) if ((k & 0xFF) < 3 || (k & 0xFF) == VK_ESCAPE) return 'Z'; return v; } if (id > KEYROW) return v <= 0 ? 2 : v; if (id >= NUMBERS) return v != 0; const int lo = int(kNumber[id].lo), hi = int(kNumber[id].hi); return v < lo ? lo : v > hi ? hi : v; }
static int now(int id) { return id >= NUMBERS ? (g_val[id] & 0xFF) != 0 : int(g_val[id]); }
static std::atomic<u32> g_redraw{0};                                  // On/Off rows we changed ourselves: h_frame sends them to the menu again
static void take(int id) { const int v = now(id); if (v == g_seen[id].load(std::memory_order_relaxed) || v != clampv(id, v)) return; if (g_seen[id].exchange(v) == v) return; g_set(id, v);
    if (v) for (int o : {4, 5, 8}) if (o != id && (id == 8 ? o != 8 : (id == 4 || id == 5) && o == 8) && g_val[o]) { g_val[o] = 0; g_redraw |= 1u << o; take(o); }      // people react, or they copy / do random ones: never both
}      // not for the key row

// Our number -> label dictionary in the game's converter table. Game UI thread only (page build), before the row that needs it exists.
struct Conv { u32 key, pad; void* conv; }; struct Table { void* vt; Conv* list; u16 count, cap; };
static void* find_conv(u32 key) { return reinterpret_cast<void* (*)(u32)>(G + AT(0x18748B0))(key); }
static u32 press_text(int w) { return w & 1 ? u32(PAD_PRESS) : w ? u32(NEW_PRESS) : u32(KEY_TEXT); }
static u8* make_dict(int w) {                                            // one group of 16: a tag byte per slot (0x80 = free), then {number, label} pairs
    u8* d = reinterpret_cast<u8* (*)()>(G + AT(0x13C2ED0))(); u8* g = static_cast<u8*>(reinterpret_cast<void* (*)(size_t, size_t)>(G + AT(0x4D9C140))(16, 0x90)); if (!d || !g || (uintptr_t(g) & 15)) return nullptr;
    memset(g, 0, 0x90); memset(g, 0x80, 16);
    for (u32 i = 0; i < 3; ++i) { u32 h = i * 0x85EBCA6Bu; h = (h ^ h >> 13) * 0xC2B2AE35u; h ^= h >> 16; const u32 pair[2] = {i, press_text(w)}; g[i] = u8(h & 0x7F); memcpy(g + 0x10 + i * 8, pair, 8); }
    const u32 z = press_text(w), groups = 1, n = 3; d[0x10] = 1; memcpy(d + 0x14, &z, 4); memcpy(d + 0x1C, &n, 4); memcpy(d + 0x20, &g, 8); memcpy(d + 0x18, &groups, 4);
    g_label_slot[w] = reinterpret_cast<u32*>(g + 0x10 + SHOW_KEY * 8 + 4); return d;
}
static bool dicts_in() { for (int w = 0; w < KEYROWS; ++w) if (!g_dict[w] || find_conv(KEY_CONV + u32(w)) != g_dict[w]) return false; return true; }
static bool key_names() {
    if (find_conv(KEY_CONV)) return dicts_in(); static int tries; if (tries >= 3) return false; ++tries;                  // later tries only if the game made its table anew
    Table* t = at<Table*>(AT(0x74FA5C0)); if (!t || !readable(t, sizeof *t)) return false; const u32 n = t->count; if (n < 100 || n > 2000 || t->cap < n || !readable(t->list, n * sizeof(Conv))) return false;
    for (u32 i = 1; i < n; ++i) if (t->list[i - 1].key >= t->list[i].key) return false;
    void** stock = static_cast<void**>(find_conv(STOCK_CONV)); if (!stock || !readable(stock, 0x28) || *stock != G + kVtDict) return false;
    u8* d[KEYROWS]; for (int w = 0; w < KEYROWS; ++w) { d[w] = make_dict(w); if (!d[w] || *reinterpret_cast<void**>(d[w]) != G + kVtDict) return false; }
    Conv* l = static_cast<Conv*>(reinterpret_cast<void* (*)(size_t, size_t)>(G + AT(0x4D9C140))(16, (n + KEYROWS) * sizeof(Conv))); if (!l) return false;
    u32 k = 0; while (k < n && t->list[k].key < KEY_CONV) ++k;
    memcpy(l, t->list, k * sizeof(Conv)); if (k < n && t->list[k].key < KEY_CONV + KEYROWS) return false; for (u32 w = 0; w < KEYROWS; ++w) l[k + w] = {KEY_CONV + w, 0, d[w]}; memcpy(l + k + KEYROWS, t->list + k, (n - k) * sizeof(Conv));
    *reinterpret_cast<Conv* volatile*>(&t->list) = l; std::atomic_thread_fence(std::memory_order_seq_cst); t->cap = u16(n + KEYROWS); *reinterpret_cast<volatile u16*>(&t->count) = u16(n + KEYROWS);      // list first, then count: a reader never runs past the end. The old list stays allocated
    for (int w = 0; w < KEYROWS; ++w) g_dict[w] = d[w]; return dicts_in();
}
static bool add_row(List* s, int id) {
    Desc d{&g_member[id], nullptr, const_cast<u32*>(&g_val[id])}; u8* r = static_cast<u8*>(reinterpret_cast<void* (*)(Desc*)>(G + AT(0x23A1050))(&d)); if (!r) return false;
    if (*reinterpret_cast<u8**>(r) != G + (id >= KEYROW ? kVtList : id >= NUMBERS ? kVtBool : kVtNumber)) return false;
    if (id >= KEYROW) { const u32 k = KEY_CONV + u32(id - KEYROW); memcpy(r + 0x58, &k, 4); }                                                                  // which dictionary turns the number into text
    void** vt = *reinterpret_cast<void***>(r); reinterpret_cast<void (*)(void*)>(vt[7])(r); reinterpret_cast<void (*)(void*)>(vt[8])(r);      // same two calls the game makes on every new row
    if (s->count == s->cap) reinterpret_cast<void (*)(List*, u32)>(G + AT(0x22BE480))(s, s->cap + (s->cap >= 2 ? s->cap / 2 : 1));
    if (!s->rows) return false; s->rows[s->count++] = r; return true;
}
static bool room(int rows) {                                               // the game stops hard when its row pool is empty: only add when enough rows are free
    u8* p = at<u8*>(AT(0x75277B8)); if (!p) return false; const u32 h = *reinterpret_cast<volatile u32*>(p + 0x20); const u32* link = *reinterpret_cast<u32**>(p + 0x28);
    if (!link) return false; u32 f = h; for (int i = 0; i < rows; ++i) { if (f >= 0x1FFFE) return false; f = link[f] & 0x1FFFF; } return true;
}
// ---- key row, UI thread ----
static bool our_page(const u8* o) { return *reinterpret_cast<const u32*>(o + 0x1008 + 0x22C) == (g_tab ? u32(OWN_PAGE) : u32(PAUSENATIVE_PAGE)); }
static int key_focus(const u8* o) { if (g_index < 0 || !our_page(o)) return -1; const int d = *reinterpret_cast<const int*>(o + 0x1B70) - g_index; return d >= 0 && d < KEYROWS ? d : -1; }      // which key row is selected
static void keys_name(u32 keys, char* o, size_t z) { size_t n = 0; o[0] = 0; for (; keys && n + 34 < z; keys >>= 8) n += size_t(snprintf(o + n, z - n, n ? " + %s" : "%s", g_name[keys & 0xFF])); }
static void key_label(int w) {
    if (!g_dict[w] || find_conv(KEY_CONV + u32(w)) != g_dict[w]) return; const u32 v = u32(g_bind[w]); if (!v) { *g_label_slot[w] = NOT_SET; return; } if (!(w & 1) && v < 256) { *g_label_slot[w] = KEY_TEXT + v; return; }
    const u32 n = ++g_combo[w] & 0x7F; char* t = g_combo_text[w][n & 7];      // a new number each time, so the menu never shows an old text under it
    if (w & 1) { t[0] = 0; if (g_pad_name) g_pad_name(v, t, sizeof g_combo_text[w][0]); } else keys_name(v, t, sizeof g_combo_text[w][0]);
    *g_label_slot[w] = COMBO_TEXT + u32(w) * 0x80 + n;
}
static void key_show(u8* o, int w, u32 v) {                         // the game's own "send this row to the menu again", pointed at our row for the call
    key_label(w); g_val[KEYROW + w] = v; if (g_index < 0 || !our_page(o)) return;
    int* sel = reinterpret_cast<int*>(o + 0x1B70); const int keep = *sel; *sel = g_index + w; reinterpret_cast<void (*)(void*)>(G + AT(0x23ACC70))(o); *sel = keep;
}
static bool down(int vk) { return PAUSENATIVE_DOWN(vk); }
static const int kStart[] = {VK_RETURN, VK_LEFT, VK_RIGHT, VK_SPACE, 'A', 'D', 'E'};      // may still be held from starting: not taken before they were let go
static void key_start(u8* o, int w) {
    const u64 t = PAUSENATIVE_TICK(); if (g_state.load() != IDLE) return; if (t < g_quiet) { if (g_val[KEYROW + w] != SHOW_KEY) key_show(o, w, SHOW_KEY); return; }
    u32 held = 0; for (u32 i = 0; i < sizeof kStart / sizeof *kStart; ++i) if (down(kStart[i])) held |= 1u << i;
    g_held = held; g_since = t; g_chord = 0; g_which = u32(w); g_pad_skip = g_pad ? g_pad() : 0; g_pad_acc = 0; key_show(o, w, SHOW_PRESS); g_state = LISTEN;
}
static void key_end(u8* o) { g_quiet = PAUSENATIVE_TICK() + QUIET_MS; key_show(o, int(g_which.load()), SHOW_KEY); }
static bool key_commit() {                                          // hands a choice over exactly once
    u32 s = g_state.load(); if ((s != PICKED && s != CANCELLED) || !g_state.compare_exchange_strong(s, IDLE)) return false; const int w = int(g_which.load()); int v = int(g_pick.load());
    const bool off = w > 1 && (v == int(NONE) || (w == 3 && v == g_bind[w])); if (off) v = 0;                        // Backspace, or the same buttons once more: back to "Not set"
    if (s == PICKED && (v || off) && v != g_bind[w]) { g_bind[w] = v; g_set(KEYROW + w, v); } return true;
}
static void pad_watch() {                                           // the controller row while it waits: collect what is held, the first release ends it
    if (!(g_which.load() & 1) || !g_pad) return; const u32 now = g_pad(); g_pad_skip &= now; const u32 m = now & ~g_pad_skip; if (PAUSENATIVE_TICK() - g_since.load() < GUARD_MS) return;
    if (g_pad_acc & ~m) { u32 s = LISTEN; g_pick = g_pad_acc; g_state.compare_exchange_strong(s, PICKED); return; }
    if (__builtin_popcount(m) <= 4) g_pad_acc |= m;
}
static void key_leave() { if (g_state.load() == LISTEN && (g_which.load() & 1) && g_pad_acc) { g_pick = g_pad_acc; g_state = PICKED; } key_commit(); g_state = IDLE; }      // the button that is being chosen may also be the one that closes the page
static bool front() { if (PAUSENATIVE_TEST) return true; DWORD p = 0; GetWindowThreadProcessId(GetForegroundWindow(), &p); return p == GetCurrentProcessId(); }
static void h_frame(u8* o) {
    if (g_state.load() == LISTEN) { if (g_pad_hide) g_pad_hide(); pad_watch(); }                  // before the menu looks at its input
    o_frame(o); if (g_index < 0 || !o) return;
    if (!our_page(o)) { key_leave(); g_index = -1; g_focus = false; return; }      // the page was left
    if (const u32 m = g_redraw.exchange(0)) for (int i = NUMBERS; i < KEYROW; ++i) if (m >> i & 1) {      // as key_show does; the rows stand right before the key rows
        int* sel = reinterpret_cast<int*>(o + 0x1B70); const int keep = *sel, at_ = g_index - KEYROW + i; if (at_ < 0) continue; *sel = at_; reinterpret_cast<void (*)(void*)>(G + AT(0x23ACC70))(o); *sel = keep;
    }
    if (key_commit()) { key_end(o); return; }
    u32 s = g_state.load(); if (s == LISTEN) {
        if (PAUSENATIVE_TICK() - g_since.load() >= LISTEN_MS) { if (g_state.compare_exchange_strong(s, IDLE)) key_end(o); return; }
        const u32 h = g_held.load(); u32 n = h; for (u32 i = 0; n >> i; ++i) if (n >> i & 1 && !down(kStart[i])) n &= ~(1u << i); if (n != h) g_held = n; return;
    }
    if (g_on && s == IDLE) for (int w = 0; w < KEYROWS; ++w) if (g_val[KEYROW + w] != SHOW_KEY) { key_start(o, w); return; }                  // changed without the event
    static int was = -1; const int w = g_on ? key_focus(o) : -1; if (w < 0) { g_focus = false; return; } if (w != was) g_focus = false; was = w;
    const bool e = down(VK_RETURN), c = down(VK_LBUTTON), go = g_focus && ((e && !g_enter) || (!c && g_click)); g_focus = true; g_enter = e; g_click = c;      // Enter pressed, or a click let go while the row is still selected
    if (go && front()) key_start(o, w);
}
static void h_confirm(u8* o) { const int w = g_on && o ? key_focus(o) : -1; if (w >= 0) key_start(o, w); else o_confirm(o); }
static int h_finish(u8* page, int* rows) {
    bool ours = false, key_row = false; g_index = -1;
    if (page && *reinterpret_cast<u32*>(page + 0x22C) == (g_tab ? u32(OWN_PAGE) : u32(PAUSENATIVE_PAGE)) && g_on && at<u32>(KEY_LABEL) && at<u32>(KEY_KIND) && at<u32>(KEY_MIN) && at<u32>(KEY_MAX) && at<u32>(KEY_STEP)) {
        ours = true; int want = g_rows; if (want > KEYROW && !(at<u32>(KEY_LMIN) && at<u32>(KEY_LMAX) && at<u32>(KEY_LSTEP) && key_names())) want = KEYROW;
        if (!room(want)) want = KEYROW;                                                      // short of rows: better without the key rows than none at all
        if (room(want)) {
            for (int i = 0; i < KEYROW; ++i) { const int v = clampv(i, g_get(i)); g_val[i] = u32(v); g_seen[i] = v; }
            if (want > KEYROW) { key_commit(); for (int w = 0; w < KEYROWS; ++w) { g_bind[w] = clampv(KEYROW + w, g_get(KEYROW + w)); key_label(w); g_val[KEYROW + w] = g_state.load() == LISTEN && int(g_which.load()) == w ? SHOW_PRESS : SHOW_KEY; } }
            const u32 key[2] = {g_tab ? kText[0].hash : kText[CAT].hash, 0};                   // sections are sorted by the second number, high first; equal ones keep their order: ours goes last
            List* s = reinterpret_cast<List* (*)(u8*, const u32*)>(G + AT(0x239E120))(page, key);
            bool all = s != nullptr; for (int i = 0; i < want && all; ++i) all = add_row(s, i);
            key_row = all && want > KEYROW; g_open.store(true, std::memory_order_relaxed);
            if (!g_once) { g_once = true; say(!all ? "settings: the game refused a row" : want == KEYROW ? "settings: our rows are in, without the key row" : g_tab ? "settings: our rows are on our own page" : "settings: our rows are on the Audio page"); }
        }
    }
    const int r = o_finish(page, rows); if (!ours) { if (g_state.load() != IDLE) key_leave(); return r; }
    const u32 n = *reinterpret_cast<u32*>(page + 0x21C); const List* s = *reinterpret_cast<List**>(page + 0x220);
    if (key_row && rows && n && s && s[n - 1].title == (g_tab ? kText[0].hash : kText[CAT].hash) && s[n - 1].count == ROWS) g_index = *rows - KEYROWS;      // the last rows of the last section
    return r;
}
// The category list sits in the settings object at +0xED8 (count +0xEF4, entries +0xEF8). The game rebuilds it every time Settings opens; index 0 is only used as "first entry".
static u64 h_build(u8* o) {
    g_state = IDLE; g_index = -1; const u64 r = o_build(o); if (!o) return r; if (!g_on) { g_tab = false; return r; }
    const u32 n = *reinterpret_cast<u32*>(o + 0xEF4), own = OWN_PAGE, h = kText[CAT].hash; bool ok = false;
    if (n > 0 && n < 32) {
        reinterpret_cast<AddFn>(G + AT(0x23A5790))(o, &own, h, h, LAYOUT_DEFAULT);
        u8** e = *reinterpret_cast<u8***>(o + 0xEF8); ok = *reinterpret_cast<u32*>(o + 0xEF4) == n + 1 && e && e[n] && *reinterpret_cast<u32*>(e[n] + 0x30) == own;
    }
    g_tab = ok; if (!g_tab_said) { g_tab_said = true; say(ok ? "settings: category \"mimi's emotes\" is last in the list" : "settings: the game did not take our category, rows go to Audio"); }
    return r;
}
static void h_changed(void* c, void* value) {
    const uintptr_t i = (static_cast<u8*>(value) - reinterpret_cast<u8*>(const_cast<u32*>(g_val))) / sizeof *g_val;
    if (value < const_cast<u32*>(g_val) || i >= ROWS) { o_changed(c, value); return; }
    if (i < KEYROW) { take(int(i)); return; } if (!c) return; u8* o = static_cast<u8*>(c); u32 s = LISTEN; const int w = int(i) - KEYROW;
    if (g_state.load() == IDLE) { if (g_val[i] != SHOW_KEY) key_start(o, w); }
    else if (g_val[i] == SHOW_KEY && int(g_which.load()) == w && !((w & 1) && g_pad_acc | (g_pad ? g_pad() : 0)) && g_state.compare_exchange_strong(s, IDLE)) key_end(o);      // moved back while waiting: keep the old choice
}
static const char* our_text(u32 hash) { if (hash - KEY_TEXT < 256) return g_name[hash - KEY_TEXT]; if (hash == PAD_PRESS) return "PRESS BUTTONS"; if (hash == NOT_SET) return "Not set"; if (hash == NEW_PRESS) return "PRESS A KEY (BACKSPACE = NONE)"; if (hash - COMBO_TEXT < 0x80 * KEYROWS) return g_combo_text[(hash - COMBO_TEXT) >> 7][hash & 7]; for (const Label& l : kText) if (l.hash == hash) return l.text; return nullptr; }
static const char* h_label(void* c, u32 hash, u8 x) { if (__builtin_expect(hash >> 12 == 0xE307Eu, 0)) if (const char* t = our_text(hash)) return t; return o_label(c, hash, x); }

static void key_names_init() {                                       // UTF-8 names for every key code, once
    static const struct { u8 vk; const char* name; } N[] = {{VK_LBUTTON,"Mouse 1"},{VK_RBUTTON,"Mouse 2"},{VK_MBUTTON,"Middle Mouse"},{VK_XBUTTON1,"Mouse 4"},{VK_XBUTTON2,"Mouse 5"},{VK_BACK,"Backspace"},{VK_TAB,"Tab"},{VK_RETURN,"Enter"},
        {VK_SHIFT,"Shift"},{VK_CONTROL,"Ctrl"},{VK_MENU,"Alt"},{VK_LSHIFT,"Left Shift"},{VK_RSHIFT,"Right Shift"},{VK_LCONTROL,"Left Ctrl"},{VK_RCONTROL,"Right Ctrl"},{VK_LMENU,"Left Alt"},{VK_RMENU,"Right Alt"},{VK_PAUSE,"Pause"},
        {VK_CAPITAL,"Caps Lock"},{VK_ESCAPE,"Esc"},{VK_SPACE,"Space"},{VK_PRIOR,"Page Up"},{VK_NEXT,"Page Down"},{VK_END,"End"},{VK_HOME,"Home"},{VK_LEFT,"Left Arrow"},{VK_UP,"Up Arrow"},{VK_RIGHT,"Right Arrow"},{VK_DOWN,"Down Arrow"},
        {VK_SNAPSHOT,"Print Screen"},{VK_INSERT,"Insert"},{VK_DELETE,"Delete"},{VK_LWIN,"Left Win"},{VK_RWIN,"Right Win"},{VK_APPS,"Menu"},{VK_MULTIPLY,"Num *"},{VK_ADD,"Num +"},{VK_SUBTRACT,"Num -"},{VK_DECIMAL,"Num ."},{VK_DIVIDE,"Num /"},
        {VK_NUMLOCK,"Num Lock"},{VK_SCROLL,"Scroll Lock"}};
    snprintf(g_name[0], sizeof *g_name, "PRESS A KEY"); for (const auto& e : N) snprintf(g_name[e.vk], sizeof *g_name, "%s", e.name);
    for (int k = 1; k < 256; ++k) { char* o = g_name[k]; if (*o) continue; const size_t z = sizeof *g_name;
        if ((k >= 'A' && k <= 'Z') || (k >= '0' && k <= '9')) snprintf(o, z, "%c", k); else if (k >= VK_F1 && k <= VK_F24) snprintf(o, z, "F%d", k - VK_F1 + 1); else if (k >= VK_NUMPAD0 && k <= VK_NUMPAD9) snprintf(o, z, "Num %d", k - VK_NUMPAD0);
        else { wchar_t w[16]; const UINT c = MapVirtualKeyW(UINT(k), MAPVK_VK_TO_VSC_EX); const int n = c ? GetKeyNameTextW(LONG((c & 0xFF) << 16 | (c >> 8 ? 1u << 24 : 0)), w, 16) : 0;
            const int b = n > 0 && w[0] > L' ' ? WideCharToMultiByte(CP_UTF8, 0, w, n, o, int(z) - 1, nullptr, nullptr) : 0; if (b > 0) o[b] = 0; else snprintf(o, z, "Key %d", k); } }
}
inline bool pause_start(void* game, HostHook hook, GetFn get, SetFn set, LogFn log) {
    g_log = log; if (o_finish) { g_on = o_label && o_changed; return g_on; }
    G = static_cast<u8*>(game); if (!G || !hook || !get || !set) return false; g_get = get; g_set = set;
    static auto* same = reinterpret_cast<int (*)(u32, const u8*, u32)>(reinterpret_cast<void*>(GetProcAddress(one::host(), "EmoteHost_SameCode")));      // VISE may have a jump of its own there
    if (!gm::all(kVtNumber, kVtBool, kVtMember, REC_NUMBER, REC_BOOL, KEY_LABEL, KEY_KIND, KEY_MIN, KEY_MAX, KEY_STEP, SETTINGS_OPEN, AT(0x75277B8))) { say("settings: the game's own settings look different here, no menu rows"); return false; }
    if (!gm::all(kVtList, kVtMemberEnum, kVtDict, REC_LIST, KEY_LMIN, KEY_LMAX, KEY_LSTEP, AT(0x74FA5C0))) { g_rows = KEYROW; say("settings: the game's list rows look different here, no key rows"); }
    bool tab = true; for (int i = 0; i < ALL_CODES; ++i) {
        const Code& c = kCode[i]; const u32 rva = gm::at(c.rva); if (rva && readable(G + rva, 16) && (gm::same(rva, c.b, 16) || (same && same(rva, c.b, 16)))) continue;
        if (rva) { u8 b[24] = {}; const bool in = readable(G + rva, 24); if (in) memcpy(b, G + rva, 24); char l[200]; int n = snprintf(l, sizeof l, "settings: other code at +%X (here +%X):", c.rva, rva); for (int j = 0; j < 24 && in; ++j) n += snprintf(l + n, sizeof l - n, " %02X", b[j]); say(l); }
        if (gm::sure(rva)) continue;                                       // somebody changed it, but it is the right place: we call it, or go before what is there
        char t[120]; snprintf(t, sizeof t, i < BASE_CODES ? "settings: game code at +%X is not the expected one, no menu rows" : i >= TAB_CODES ? "settings: game code at +%X is not the expected one, no key row" : "settings: game code at +%X is not the expected one, rows go to Audio", c.rva); say(t);
        if (i < BASE_CODES) return false; if (i >= TAB_CODES) g_rows = KEYROW; else tab = false; }
    static const struct { u32 rva, name; u8 type; } R[ROWS] = {{REC_NUMBER, 0xCB0DB478, 6}, {REC_NUMBER, 0xCB0DB478, 6}, {REC_BOOL, 0x3E8DB8DA, 0}, {REC_BOOL, 0x3E8DB8DA, 0}, {REC_BOOL, 0x3E8DB8DA, 0}, {REC_BOOL, 0x3E8DB8DA, 0}, {REC_BOOL, 0x3E8DB8DA, 0}, {REC_BOOL, 0x3E8DB8DA, 0}, {REC_BOOL, 0x3E8DB8DA, 0}, {REC_LIST, 0x3C65DDF2, 14}, {REC_LIST, 0x3C65DDF2, 14}, {REC_LIST, 0x3C65DDF2, 14}, {REC_LIST, 0x3C65DDF2, 14}};
    for (int i = 0; i < ROWS; ++i) {
        const u8* r = G + R[i].rva; const size_t len = i >= KEYROW ? 0x34 : 0x2C; if (!readable(r, len) || memcmp(r + 0x18, &R[i].name, 4) || r[0x1C] != R[i].type) { if (i >= KEYROW) { g_rows = KEYROW; say("settings: the stock list record differs, no key row"); break; } say("settings: a stock setting record differs, no menu rows"); return false; }
        void* a = &g_attr[i]; memset(g_rec[i], 0, sizeof g_rec[i]); memcpy(g_rec[i], r, len); memcpy(g_rec[i], &a, 8); memset(g_rec[i] + 0x10, 0, 8); if (i < NUMBERS) memcpy(g_rec[i] + 0x24, &kNumber[i].normal, 8);
        g_member[i].vt = G + (i >= KEYROW ? kVtMemberEnum : kVtMember); g_member[i].rec = g_rec[i];      // as the game's own member factory 0xDEEE40 picks them
    }
    key_names_init();
    if (!hook(gm::at(kCode[2].rva), kCode[2].b, 7, (void*)&h_label, (void**)&o_label) || !hook(gm::at(kCode[1].rva), kCode[1].b, 6, (void*)&h_changed, (void**)&o_changed)) { say("settings: a hook was refused, no menu rows"); return false; }
    if (!hook(gm::at(kCode[0].rva), kCode[0].b, 5, (void*)&h_finish, (void**)&o_finish)) { o_finish = nullptr; say("settings: the page hook was refused, no menu rows"); return false; }
    if (tab && !hook(gm::at(kCode[7].rva), kCode[7].b, 6, (void*)&h_build, (void**)&o_build)) { o_build = nullptr; say("settings: the category hook was refused, rows go to Audio"); }
    auto code = [](u32 rva) { for (const Code& c : kCode) if (c.rva == rva) return c.b; return static_cast<const u8*>(nullptr); };
    if (g_rows > KEYROW && !hook(AT(0x23A5BF0), code(0x23A5BF0), 5, (void*)&h_frame, (void**)&o_frame)) { g_rows = KEYROW; say("settings: the frame hook was refused, no key row"); }
    if (g_rows > KEYROW && !hook(AT(0x23A70B0), code(0x23A70B0), 6, (void*)&h_confirm, (void**)&o_confirm)) say("settings: the confirm hook was refused");      // Enter, click, left and right still work
    g_on = true; say("settings: ready"); return true;
}
inline void pause_poll() {
    if (!g_open.load(std::memory_order_relaxed)) return;
    if (!*reinterpret_cast<void* volatile*>(G + SETTINGS_OPEN)) { g_open.store(false, std::memory_order_relaxed); key_commit(); g_state = IDLE; }          // Settings closed: one last look
    if (g_on) for (int i = 0; i < KEYROW; ++i) take(i);
}
inline bool pause_listening() { return g_state.load(std::memory_order_relaxed) == LISTEN && PAUSENATIVE_TICK() - g_since.load() < LISTEN_MS && *reinterpret_cast<void* volatile*>(G + SETTINGS_OPEN); }
inline bool pause_key(int vk, bool press) {
    if (!pause_listening()) return false; u32 s = LISTEN; if (vk < 3 || vk > 255) return press; const u32 row = g_which.load(); const bool mine = !(row & 1);
    u32 ch = g_chord.load(); bool in = false; for (u32 k = ch; k; k >>= 8) in |= (k & 0xFF) == u32(vk);
    if (!press) { if (!in || !mine) return in; g_pick = ch; g_state.compare_exchange_strong(s, PICKED); return true; }                  // the first one let go: that is the combination
    if (in || PAUSENATIVE_TICK() - g_since.load() < GUARD_MS) return true;                                                              // repeats, and the press that started it: hidden, not used
    const u32 held = g_held.load(); for (u32 i = 0; i < sizeof kStart / sizeof *kStart; ++i) if (kStart[i] == vk && held >> i & 1) return true;
    if (vk == VK_BACK && row > 1 && !ch) { g_pick = NONE; g_state.compare_exchange_strong(s, PICKED); return true; }
    if (vk == VK_ESCAPE) { g_state.compare_exchange_strong(s, CANCELLED); return true; }
    if (mine) while (ch < 0x10000) { bool have = false; for (u32 k = ch; k; k >>= 8) have |= (k & 0xFF) == u32(vk); if (have) break; const u32 next = !ch ? u32(vk) : ch < 0x100 ? ch | u32(vk) << 8 : ch | u32(vk) << 16; if (g_chord.compare_exchange_weak(ch, next)) break; }
    return true;
}
inline void pause_pad(u32 (*buttons)(), void (*name)(u32, char*, size_t), void (*hide)()) { g_pad = buttons; g_pad_name = name; g_pad_hide = hide; }
inline void pause_stop() { g_on = false; }
}
