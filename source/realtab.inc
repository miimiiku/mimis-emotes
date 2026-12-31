// realtab.inc: drives the EMO_* widgets of our edited wheel view file. No plugin host needed: Win32 + the game's own functions.
// Places in the game come from gamemap.h. Include once, needs <windows.h>, <cstdint>, <cstring>.
//
//   RT_install(exe_base)            once. Swaps ONE data pointer (UI tick in the UI root's vtable). false = not possible here, nothing changed.
//   RT_attach()                     same, takes the exe base from EmoteHost.asi (EmoteHost_Game)
//   RT_uninstall()                  puts the pointer back. Call RT_reset() first and give it one tick.
//   RT_find()                       true while the wheel view with our widgets is loaded (tab and page found on the last UI tick)
//   RT_wheel_visible()              true while the on-foot wheel is on screen
//   RT_stock_tab()                  0 weapons, 1 vehicle, 2 items: the game's own selected tab, also while our page covers it. -1 unknown
//   RT_show(bool)                   emote page up / down. Goes down by itself when the wheel leaves the screen.
//   RT_fill(names, icons, n)        8 tiles. icon = index into kRtIcons, -1 = none. RT_icon_id("DBD_360") finds one.
//   RT_focus(slot)                  0..7 clockwise from the top, -1 = none
//   RT_title(name, sub)             middle text
//   RT_keys(device)                 the two prompts "page up" / "page down": 0 mouse wheel, 1 D-pad, 2 D-pad of a PlayStation controller, -1 none
//   RT_reset()                      page down, everything stock again
// All of these may be called from any thread: they only store what is wanted. The game's objects are touched in one place, rt_apply(),
// which runs inside the game's UI tick right after the game's own update, holding the same lock on the wheel's UI host that the game's tick takes.
// Cost: with the wheel closed a handful of plain loads, no lock, no system call. The widget tree is walked by name once per loaded view; after that every
// frame that writes re-checks each remembered widget the same strict way (still at its place in its parent's list, class table, name, parent), without searching.
// All doubtful loads go through saferead.inc, which gives false instead of a crash when memory is gone.
#include "saferead.inc"
#include "realtab_icons.inc"
#include "realtab_keys.inc"
#include <type_traits>
namespace rt {
typedef uint8_t u8; typedef uint32_t u32; typedef uint64_t u64;
// F: functions, G: data, V: class tables of the game
static const u32& F_VISIBLE = AT(0xB844A0);    // void(obj, bool)
static const u32& F_ALPHA = AT(0x194F690);    // void(obj, u8 0..100)
static const u32& F_TEXT = AT(0xB84D20);    // void(UIText*, const char* utf8)
static const u32& F_STRDUP = AT(0x4FB5BF0);    // char*(const char*, -1) game heap
static const u32& F_FREE = AT(0x4FB0750);    // void(void*) game heap
static const u32& F_DIRTY = AT(0x76C100);    // void(obj, bits) 0x200 = draw the shape again
static const u32& F_LOCK = AT(0x4E734F0);
static const u32& F_UNLOCK = AT(0x4E71270);
static const u32& G_HOSTS = AT(0x74E2C58);
static const u32& G_TICK = AT(0x619BD38);
static const u32& F_TICK = AT(0xCAB0F0);
static const u32& V_GRID = AT(0x6310BD0);
static const u32& V_GRID2 = AT(0x63100A0);
static const u32& V_MOVIE = AT(0x619F590);
static const u32& V_SCREEN = AT(0x61A1AC0);
static const u32& V_SUB = AT(0x63112E0);
static const u32& V_SAFE = AT(0x61A16D0);
static const u32& V_BOX = AT(0x6312440);
static const u32& V_PANEL = AT(0x6310470);
static const u32& V_STACK = AT(0x631AD00);
static const u32& V_RADIAL = AT(0x6310820);
static const u32& V_TRAP = AT(0x61A3690);
static const u32& V_TEXT = AT(0x61A2C90);
static const u32& V_RECT = AT(0x61A0F90);
static const u32& V_PATH = AT(0x61A7F60);
enum : u32 {
  O_PARENT = 0x70, O_STYLE = 0x12C, O_NAME = 0x134, O_VIS = 0x154, O_SHOWN = 0x155, O_ALPHA = 0x157, O_N = 0x16C, O_KIDS = 0x170,
  O_DATA = 0x178, O_CSIZE = 0x180, O_TEXTPTR = 0x190, S_STYLE = 0x168, P_STYLE = 0xB90F95B4,
  TAB_ON = 0x27A623FA, TAB_OFF = 0x8EDF2714, TXT_ON = 0x0E611526, TXT_OFF = 0xB6C8514D, // navigation_control_(text_)on/hqs_off/off_enabled
  FOC_ON = 0x536E9041, FOC_OFF = 0x29251712, BG_ON = 0x0AC394DA, BG_OFF = 0xCF2624CD,   // seen on the game's own focused / normal tiles
};
constexpr u32 H(const char* s) { u32 h = 0; for (; *s; s++) { h += (u8)*s; h += h << 10; h ^= h >> 6; } h += h << 3; h ^= h >> 11; return h + (h << 15); }
#define RTH(s) (std::integral_constant<rt::u32, rt::H(s)>::value)      // hashed by the compiler

static u8* G;
struct Want { bool show; int n, focus; int icon[8]; char name[8][96]; char title[96], sub[96]; int keys; };
static Want g_want; static volatile LONG g_gen = 1;       // g_gen moves only when something in g_want really changed
static CRITICAL_SECTION g_cs; static bool g_cs_ok;
static volatile LONG g_found, g_visible, g_stock = -1, g_veh;

// ---- guarded reads ----
static bool okp(const void* p, u32 n) { u8 b; return sr::read((u64)p, &b, 1) && sr::read((u64)p + n - 1, &b, 1); }
template <class T> static T rd(const void* p, u32 o, T d = T()) { return p ? sr::get<T>((u64)p + o, d) : d; }
static u32 vt(const void* o) { u64 v = rd<u64>(o, 0) - (u64)G; return v < gm::g_size ? (u32)v : 0; }
// every widget found is noted, so it can be checked again later without a search
struct Link { u8 *parent, *kid; u32 at, name, cls; }; static Link g_link[128]; static u32 g_links; static bool g_note;
static u8* kid(u8* o, u32 name, u32 cls) {              // child by name; must be of class cls and point back to o
  u32 n = rd<u32>(o, O_N); u8* a = rd<u8*>(o, O_KIDS); if (!n || n > 256 || !a) return nullptr;
  for (u32 i = 0; i < n; i++) { u8* k = rd<u8*>(a, i * 8); if (k && rd<u32>(k, O_NAME) == name && vt(k) == cls && rd<u8*>(k, O_PARENT) == o) {
    if (!okp(k, 0x1E0)) return nullptr; if (g_note) { if (g_links == 128) return nullptr; g_link[g_links++] = {o, k, i, name, cls}; } return k; } }
  return nullptr;
}
static bool still(const Link& l) { return rd<u32>(l.parent, O_N) > l.at && rd<u8*>(rd<u8*>(l.parent, O_KIDS), l.at * 8) == l.kid && vt(l.kid) == l.cls && rd<u32>(l.kid, O_NAME) == l.name && rd<u8*>(l.kid, O_PARENT) == l.parent; }
static bool all_still() { for (u32 i = 0; i < g_links; i++) if (!still(g_link[i])) return false; return g_links != 0; }

struct Tab { u8 *root, *shard, *plate, *text; };
struct Slot { u8 *root, *focus, *vis, *back, *icon, *name; };
struct Wheel { u8 *host, *movie, *sub, *cross, *oval, *info, *page, *title, *subt, *credit, *info1, *info2; Tab stock[3], ours; Slot s[8]; u8 *keys, *kicon[2], *ktext[2]; };

static bool tab_of(u8* bar, u32 name, Tab& t) {
  t.root = kid(bar, name, V_GRID); if (!t.root) t.root = kid(bar, name, V_GRID2); if (!t.root) return false;
  t.shard = kid(t.root, RTH("PAN_Shard_Container"), V_PANEL); t.plate = kid(t.root, RTH("TRP_Shard"), V_TRAP); t.text = kid(t.root, RTH("TXT_Label"), V_TEXT);
  return t.shard && t.plate && t.text;
}
static bool host_ok(u8* h) { return h && rd<u32>(h + 0x18, O_NAME) == RTH("hud_quick_select") && (vt(h + 0x18) == V_GRID || vt(h + 0x18) == V_GRID2); }
static u32 g_host_at;                                   // its place in the list; only a hint
static u8* view_of(u8* h) { u8* r = h + 0x18; return rd<u32>(r, O_N) ? rd<u8*>(rd<u8*>(r, O_KIDS), 0) : nullptr; }
static bool on_screen(u8* h) {                          // is the on-foot wheel of this host up
  const auto in = [](u8* o, u32 name) -> u8* { u32 n = rd<u32>(o, O_N); u8* a = rd<u8*>(o, O_KIDS); for (u32 i = 0; a && i < n && i < 32; i++) { u8* k = rd<u8*>(a, i * 8); if (k && rd<u32>(k, O_NAME) == name) return k; } return nullptr; };
  return rd<u8>(in(in(in(h + 0x18, RTH("MV_HudQuickSelect")), RTH("SCRN_HudQuickSelect")), RTH("SUB_Weapons")), O_SHOWN) == 1;
}
// The wheel's host in the game's static list of UI hosts, each with its root widget at +0x18. After dying, loading or changing character there may be two for a while, or for good: the one on
// screen counts, then one with a view in it. The one we know is kept without a search while its wheel is up; else a look round ten times a second
static u8* host_of_wheel() {
  u8* L = G + G_HOSTS; u32 nh = rd<u32>(L, 0x1414); u8* hs = rd<u8*>(L, 0x20); if (!hs || nh > 1024) return nullptr;
  static ULONGLONG next; u8* mine = g_host_at < nh ? rd<u8*>(hs, g_host_at * 8) : nullptr; if (!host_ok(mine)) mine = nullptr; const ULONGLONG t = GetTickCount64(); if (mine && (g_visible || t < next)) return mine;
  next = t + 100; int best = mine ? on_screen(mine) ? 3 : view_of(mine) ? 1 : 0 : -1;
  for (u32 i = 0; i < nh && best < 3; i++) { u8* h = rd<u8*>(hs, i * 8); if (h == mine || !host_ok(h)) continue; const int v = on_screen(h) ? 3 : view_of(h) ? 1 : 0; if (v > best) { best = v; mine = h; g_host_at = i; } }
  return mine;
}
static bool walk(Wheel& w) {
  u8* h = w.host; memset(&w, 0, sizeof w); w.host = h;
  w.movie = kid(h + 0x18, RTH("MV_HudQuickSelect"), V_MOVIE);     // the host's root widget is part of the host
  if (!w.movie) return false;
  u8* scr = kid(w.movie, RTH("SCRN_HudQuickSelect"), V_SCREEN); w.sub = kid(scr, RTH("SUB_Weapons"), V_SUB); u8* sfz = kid(w.sub, RTH("SFZ_ContentArea"), V_SAFE);
  u8* bar = kid(kid(kid(kid(sfz, RTH("VB_ContentAreaTabs"), V_BOX), RTH("PAN_ContentAreaTabs"), V_PANEL), RTH("SP_Navigation_Indicator"), V_STACK), RTH("SP_Tabs"), V_STACK);
  w.cross = kid(kid(kid(sfz, RTH("VB_CenterContentArea"), V_BOX), RTH("PAN_CenterContentArea"), V_PANEL), RTH("PAN_CombatCrossContainer"), V_PANEL);
  w.oval = kid(w.cross, RTH("RPAN_WeaponOval"), V_RADIAL); w.info = kid(w.cross, RTH("SP_Center_Info_Text"), V_STACK);
  if (!bar || !w.oval || !w.info) return false;
  static const u32 st[3] = {RTH("PRE_Tab_Weapons"), RTH("PRE_Tab_Vehicle"), RTH("PRE_Tab_Items")};
  for (int i = 0; i < 3; i++) if (!tab_of(bar, st[i], w.stock[i])) return false;
  if (!tab_of(bar, RTH("PRE_Tab_Emotes"), w.ours)) return false;
  w.page = kid(w.cross, RTH("EMO_Page"), V_PANEL); u8* in = kid(w.page, RTH("EMO_Info"), V_STACK); u8* ring = kid(w.page, RTH("EMO_Ring"), V_RADIAL); if (!in || !ring) return false;
  w.title = kid(in, RTH("EMO_Title"), V_TEXT); w.subt = kid(in, RTH("EMO_Sub"), V_TEXT); if (!w.title || !w.subt) return false;
  w.credit = kid(in, RTH("EMO_Credit"), V_TEXT); w.info1 = kid(w.info, RTH("TXT_Weapon_Name"), V_TEXT); w.info2 = kid(w.info, RTH("TXT_Weapon_Category"), V_TEXT);
  static const u32 sl[8] = {RTH("EMO_Slot_0"), RTH("EMO_Slot_1"), RTH("EMO_Slot_2"), RTH("EMO_Slot_3"), RTH("EMO_Slot_4"), RTH("EMO_Slot_5"), RTH("EMO_Slot_6"), RTH("EMO_Slot_7")};
  for (int i = 0; i < 8; i++) { Slot& s = w.s[i]; s.root = kid(ring, sl[i], V_PANEL); s.focus = kid(s.root, RTH("RECT_FocusElement"), V_RECT); s.vis = kid(s.root, RTH("PAN_VisualSize"), V_PANEL);
    if (!s.focus || !s.vis) return false;
    s.back = kid(s.vis, RTH("RECT_Background"), V_RECT); s.icon = kid(s.vis, RTH("EMO_Icon"), V_PATH); s.name = kid(s.vis, RTH("EMO_Name"), V_TEXT); }   // each optional
  // the prompts, made like the picture and the name of a tile. Optional too
  w.keys = kid(w.page, RTH("EMO_Keys"), V_PANEL); w.kicon[0] = kid(w.keys, RTH("EMO_UpIcon"), V_PATH); w.ktext[0] = kid(w.keys, RTH("EMO_UpText"), V_TEXT); w.kicon[1] = kid(w.keys, RTH("EMO_DownIcon"), V_PATH); w.ktext[1] = kid(w.keys, RTH("EMO_DownText"), V_TEXT);
  return true;
}

// ---- writes, each only when the value differs ----
static void set_vis(u8* o, bool v) { if (o && o[O_VIS] != (u8)v) ((void (*)(void*, bool))(G + F_VISIBLE))(o, v); }
static void set_alpha(u8* o, u8 v) { if (o && o[O_ALPHA] != v) ((void (*)(void*, u8))(G + F_ALPHA))(o, v); }
static void set_style(u8* o, u32 h) { if (!o || *(u32*)(o + O_STYLE) == h) return; u32 p = P_STYLE; *(u32*)(o + O_STYLE) = h; u64 f = rd<u64>(*(u8**)o, S_STYLE); ((void (*)(void*, const u32*))f)(o, &p); }
static void set_text(u8* o, const char* t) { if (!o) return; const char* c = rd<const char*>(o, O_TEXTPTR); size_t n = strlen(t) + 1; if (c && okp(c, 1) && okp(c + n - 1, 1) && !memcmp(c, t, n)) return; ((void (*)(void*, const char*))(G + F_TEXT))(o, t);
  ((void (*)(void*, u32))(G + F_DIRTY))(o, 0x600); }   // the setter itself skips this for styles in capitals (0xB851E0 returned 1), then the old words stay on screen
// The game's own middle text. Alpha on its stack panel does nothing (it has no picture of its own), so the panel goes invisible and both lines to alpha 0.
static void stock_middle(Wheel& w, bool on);
static void redraw(u8* o) { if (o) ((void (*)(void*, u32))(G + F_DIRTY))(o, 0x200); }
enum { KEYS = 1000 };      // icon numbers from here on: the prompts
static u8* g_icon_obj[10]; static char* g_icon_ptr[10]; static int g_icon_id[10];   // the string we own in each tile, then in the two prompts
static const char* icon_path(int id) { return id >= 0 && id < (int)(sizeof kRtIcons / sizeof *kRtIcons) ? kRtIcons[id].path : id >= KEYS && id < KEYS + 6 ? kRtKeys[id - KEYS] : nullptr; }
static void set_icon(int i, u8* o, int id) {
  if (!o) return; if (!icon_path(id)) { set_vis(o, false); return; }
  char*& cur = *(char**)(o + O_DATA);
  if (g_icon_obj[i] != o || cur != g_icon_ptr[i] || g_icon_id[i] != id) {
    char* old = g_icon_obj[i] == o && cur == g_icon_ptr[i] ? cur : nullptr;  // free only a string that is ours; the file's own one stays allocated
    char* p = ((char* (*)(const char*, int))(G + F_STRDUP))(icon_path(id), -1); if (!p) return;
    cur = p; float* cs = (float*)(o + O_CSIZE); cs[0] = cs[1] = 1024.f; g_icon_obj[i] = o; g_icon_ptr[i] = p; g_icon_id[i] = id;
    if (old) ((void (*)(void*))(G + F_FREE))(old);
    redraw(o);
  }
  if (!o[O_VIS]) { set_vis(o, true); redraw(o); }
}
static void tab_look(Tab& t, bool on) { set_style(t.plate, on ? TAB_ON : TAB_OFF); set_style(t.text, on ? TXT_ON : TXT_OFF); set_vis(t.shard, !on); }

// ---- one place that touches the game ----
static u8 *g_movie, *g_last; static int g_last_under = -1; static bool g_up, g_seen; static int g_under = -1; static u8 g_a_oval = 100, g_a_info = 100;
static void stock_middle(Wheel& w, bool on) { set_vis(w.info, on); set_alpha(w.info1, on ? 100 : 0); set_alpha(w.info2, on ? 100 : 0); }
static void down(Wheel& w) {
  if (!g_up) return; g_up = false; set_vis(w.page, false); set_alpha(w.oval, g_a_oval); set_alpha(w.info, g_a_info); stock_middle(w, true); tab_look(w.ours, false);
  bool any = false; for (Tab& t : w.stock) any |= rd<u32>(t.plate, O_STYLE) == TAB_ON;
  if (!any && g_under >= 0) tab_look(w.stock[g_under], true);
}
static Wheel g_w;                                       // the last walk; only used after all_still() said yes in the same call
static ULONGLONG g_retry;                               // the walk failed: when to look again
static u8* g_bad;                                       // the view it failed on: not tried again on every frame
static void gone() {
  if (g_up) g_last = g_movie, g_last_under = g_under; g_movie = nullptr; g_links = 0; g_up = g_seen = false; g_under = -1; memset(g_icon_obj, 0, sizeof g_icon_obj); g_found = 0; g_visible = 0; g_stock = -1;
}
static void under(Wheel& w) {
  for (int i = 0; i < 3; i++) if (rd<u32>(w.stock[i].plate, O_STYLE) == TAB_ON) g_under = i;
  g_stock = g_under; g_veh = rd<u8>(w.stock[1].root, O_VIS) && rd<u8>(w.stock[1].root, O_SHOWN) == 1;
}
__declspec(noinline) static void apply_locked(u8* host) {
  Wheel& w = g_w; static Want k; static LONG kgen; static const char* shown[12]; static bool fresh;
  if (!all_still() || w.host != host) {
    g_links = 0; w.host = host; g_note = true; const bool ok = walk(w); g_note = false;
    if (!ok) { g_bad = rd<u8*>(rd<u8*>(host + 0x18, O_KIDS), 0); g_retry = GetTickCount64() + 50; gone(); return; }
    g_bad = nullptr; fresh = true; set_text(w.ours.text, "EMOTES");       // also when the new view stands where the old one stood
  }
  if (w.movie != g_movie) { g_movie = w.movie; g_up = g_seen = false; g_under = -1; memset(g_icon_obj, 0, sizeof g_icon_obj); set_text(w.ours.text, "EMOTES"); tab_look(w.ours, false); set_vis(w.page, false); set_alpha(w.oval, 100); set_alpha(w.info, 100); stock_middle(w, true);  // fresh load (100 = the file's value)
    if (w.movie == g_last && g_last_under >= 0) { bool any = false; for (Tab& t : w.stock) any |= rd<u32>(t.plate, O_STYLE) == TAB_ON; if (!any) tab_look(w.stock[g_last_under], true); }   // same view back after it left while our page was up
    g_last = nullptr; g_last_under = -1; }
  under(w); const bool vis = w.sub[O_SHOWN] == 1; g_found = 1; g_visible = vis;
  if (g_up && g_seen && !vis && g_want.show) { EnterCriticalSection(&g_cs); g_want.show = false; InterlockedIncrement(&g_gen); LeaveCriticalSection(&g_cs); }   // wheel closed while our page was up
  if (kgen != g_gen) { EnterCriticalSection(&g_cs); k = g_want; kgen = g_gen; LeaveCriticalSection(&g_cs); fresh = true; }
  if (!k.show) { down(w); g_seen = false; return; }
  g_seen |= vis;
  if (!g_up) { g_a_oval = w.oval[O_ALPHA]; g_a_info = w.info[O_ALPHA]; fresh = true; }   // the game never writes these two (its animations fade the parent)
  u8* tx[12] = {w.s[0].name, w.s[1].name, w.s[2].name, w.s[3].name, w.s[4].name, w.s[5].name, w.s[6].name, w.s[7].name, w.title, w.subt, w.ktext[0], w.ktext[1]};
  for (int i = 0; i < 12; i++) fresh |= tx[i] && *(const char**)(tx[i] + O_TEXTPTR) != shown[i];        // somebody else wrote a text
  for (int i = 0; i < 10; i++) if (g_icon_obj[i] && *(char**)(g_icon_obj[i] + O_DATA) != g_icon_ptr[i]) fresh = true;
  if (fresh) {                                                   // names, pictures and highlight: only when something is new
    for (int i = 0; i < 8; i++) { Slot& s = w.s[i]; bool has = i < k.n; set_text(s.name, has ? k.name[i] : ""); set_icon(i, s.icon, has ? k.icon[i] : -1); }
    const bool keys = k.keys >= 0 && k.keys < 3;
    for (int i = 0; i < 2; i++) { set_icon(8 + i, w.kicon[i], keys ? KEYS + k.keys * 2 + i : -1); set_text(w.ktext[i], i ? "PAGE DOWN" : "PAGE UP"); set_vis(w.ktext[i], keys); }
    set_vis(w.keys, keys); set_text(w.title, k.title); set_text(w.subt, k.sub); for (int i = 0; i < 12; i++) shown[i] = tx[i] ? *(const char**)(tx[i] + O_TEXTPTR) : nullptr;
    if (w.credit) { if (w.credit[0x1D2] != 0) { w.credit[0x1D2] = 0; set_text(w.credit, "mimi's emotes "); } set_text(w.credit, "mimi's emotes"); set_alpha(w.credit, 65); }   // +0x1D2 = 0: as typed, not in capitals
    fresh = false;
  }
  for (int i = 0; i < 8; i++) { Slot& s = w.s[i]; bool f = i < k.n && i == k.focus; set_style(s.focus, f ? FOC_ON : FOC_OFF); set_style(s.back, f ? BG_ON : BG_OFF); }
  // alpha, not Visible: the hidden stock ring keeps its focus and sends the game no lost-focus events
  set_alpha(w.oval, 0); set_alpha(w.info, 0); stock_middle(w, false);
  for (Tab& t : w.stock) if (rd<u32>(t.plate, O_STYLE) != TAB_OFF) tab_look(t, false);
  tab_look(w.ours, true); set_vis(w.page, true);
  if (!g_up) { g_up = true; for (Slot& s : w.s) redraw(s.icon); for (u8* o : w.kicon) redraw(o); }
}
// Runs every UI update. Most frames end in the first lines: nothing wanted, nothing up, same view (or none) as before.
static void rt_apply() {
  u8* h = host_of_wheel(); u8* movie = nullptr;
  if (h && rd<u32>(h + 0x18, O_N)) movie = rd<u8*>(rd<u8*>(h + 0x18, O_KIDS), (g_links ? g_link[0].at : 0) * 8);
  if (!movie) { if (g_movie || g_links || g_found) gone(); g_bad = nullptr; return; }
  if (!g_want.show && !g_up && movie == g_movie && g_links) {   // same view, our page not wanted: only look
    const Link* l = g_link; if (still(l[0]) && still(l[1]) && still(l[2]) && l[2].kid == g_w.sub) {   // view, screen, on-foot wheel
      const bool vis = rd<u8>(g_w.sub, O_SHOWN) == 1; if (vis || g_visible) under(g_w); g_visible = vis; g_found = 1; return; }
  }
  if (movie == g_bad && GetTickCount64() < g_retry) return;
  u8* v = rd<u8*>(h, 0); const u64 lk = rd<u64>(v, 8), un = rd<u64>(v, 16); if (lk != (u64)G + F_LOCK || un != (u64)G + F_UNLOCK) { gone(); return; }
  ((void (*)(void*))lk)(h); if (host_of_wheel() == h) apply_locked(h); ((void (*)(void*))un)(h);   // the game's own recursive UI host lock
}
typedef u64 (*TickFn)(void*, float); static TickFn o_tick;
static u64 h_tick(void* s, float dt) { u64 r = o_tick(s, dt); rt_apply(); return r; }
// In normal play the game does not use that tick. It runs the same steps in phases: job 0x4BD630 locks every UI host, calls 0x22AFB40(root, 1), unlocks.
typedef void (*PhaseFn)(void*, u32); static PhaseFn o_phase;
static volatile LONG g_ran = 0;                         // how often the game came by
static void h_phase(void* root, u32 mask) { o_phase(root, mask); if (mask & 1) { ++g_ran; rt_apply(); } }
static bool swap(u64 from, u64 to) {
  u64* p = (u64*)(G + G_TICK); DWORD q; if (*p != from || !VirtualProtect(p, 8, PAGE_READWRITE, &q)) return false;
  bool ok = InterlockedCompareExchange64((volatile LONG64*)p, (LONG64)to, (LONG64)from) == (LONG64)from; VirtualProtect(p, 8, q, &q); return ok;
}
static bool sig(u32 r, const char* b, int n) { return gm::same(r, b, n) || gm::sure(r); }
static bool copy(char* d, const char* s) { size_t n = s ? strlen(s) : 0; if (n > 95) { n = 95; while (n && ((u8)s[n] & 0xC0) == 0x80) n--; } const bool diff = strlen(d) != n || memcmp(d, s ? s : "", n); if (diff) { memcpy(d, s ? s : "", n); d[n] = 0; } return diff; }   // true = it was different
template <class T> static bool put(T& d, T v) { if (d == v) return false; d = v; return true; }
static void changed(bool c) { if (c) InterlockedIncrement(&g_gen); }
struct Lock { Lock() { EnterCriticalSection(&g_cs); } ~Lock() { LeaveCriticalSection(&g_cs); } };
}  // namespace rt

static bool phase_in() {                                 // without it our page is never drawn in normal play
  using namespace rt; if (o_phase) return true; typedef int (*HookFn)(u32, const u8*, u32, void*, void**); static const u8 P[7] = {0x56, 0x57, 0x53, 0x48, 0x83, 0xEC, 0x20};
  HMODULE m = one::host(); HookFn hk = m ? (HookFn)(void*)GetProcAddress(m, "EmoteHost_Hook") : nullptr;
  if (!hk || !AT(0x22AFB40) || !hk(AT(0x22AFB40), P, 7, (void*)h_phase, (void**)&o_phase)) o_phase = nullptr; return o_phase != nullptr;
}
// The wheel is open and our page is not found. Puts into words why; true = something was done about it.
static bool RT_retry(char* o, size_t n) {
  using namespace rt; static LONG was = -1; static bool once = false; if (!o_phase) { const bool in = phase_in(); snprintf(o, n, "the drawing hook was not in%s", in ? ", it is now" : ""); return in; }
  const LONG ran = g_ran; if (ran == was && !once) { static const u8 P[7] = {0x56, 0x57, 0x53, 0x48, 0x83, 0xEC, 0x20}; u8 b[7]; const u32 r = AT(0x22AFB40); once = true;
    if (r && sr::read((u64)G + r, b, 7) && !memcmp(b, P, 7)) { o_phase = nullptr; const bool in = phase_in(); snprintf(o, n, "somebody took the drawing hook out%s", in ? ", it is back" : ""); return in; } }      // the game's own code stands there again
  const bool still_ = ran == was; was = ran; u8* h = host_of_wheel(); u8* v = h ? view_of(h) : nullptr;
  snprintf(o, n, "%s, %s, tab %d", still_ ? "the drawing hook is never called" : "the drawing hook runs", !h ? "the wheel's place is not found" : !v ? "it has no view" : g_bad == v ? "the view is not ours or was changed" : "the view was not looked at", int(g_stock)); return false;
}
static bool RT_install(void* exe) {
  using namespace rt; if (o_tick) return true; G = (u8*)exe; if (!G || !okp(G, 0x400)) return false;
  if (!gm::all(F_VISIBLE, F_ALPHA, F_TEXT, F_STRDUP, F_FREE, F_DIRTY, F_LOCK, F_UNLOCK, G_HOSTS, G_TICK, F_TICK, V_GRID, V_GRID2, V_MOVIE, V_SCREEN, V_SUB, V_SAFE, V_BOX, V_PANEL, V_STACK, V_RADIAL, V_TRAP, V_TEXT, V_RECT, V_PATH)) return false;
  if (!sig(F_VISIBLE, "\x56\x48\x83\xEC\x20\x38\x91\x54\x01", 9) || !sig(F_ALPHA, "\x56\x48\x83\xEC\x20\x38\x91\x57\x01", 9) || !sig(F_TEXT, "\x56\x48\x83\xEC\x20\x48\x89\xCE\xE8", 9)) return false;

  if (!g_cs_ok) { InitializeCriticalSection(&g_cs); g_cs_ok = true; }
  phase_in();
  o_tick = (TickFn)(G + F_TICK); if (!swap((u64)o_tick, (u64)h_tick)) { o_tick = nullptr; return false; } return true;
}
static bool RT_attach() {                                // through EmoteHost.asi: false until the game image is in place, so call it every tick until true
  static rt::u8* (*game)(); if (!game) { HMODULE m = one::host(); if (m) game = (rt::u8* (*)())(void*)GetProcAddress(m, "EmoteHost_Game"); }
  rt::u8* g = game ? game() : nullptr; return g && RT_install(g);
}
static void RT_uninstall() { using namespace rt; if (o_tick && swap((u64)h_tick, (u64)o_tick)) o_tick = nullptr; }
static bool RT_vehicle_tab() { return rt::g_veh != 0; }
static bool RT_find() { return rt::g_found != 0; }
static bool RT_wheel_visible() { return rt::g_visible != 0; }
static int RT_stock_tab() { return rt::g_stock; }
static int RT_icon_id(const char* n) { for (int i = 0; i < (int)(sizeof kRtIcons / sizeof *kRtIcons); i++) if (!_stricmp(kRtIcons[i].name, n)) return i; return -1; }
static void RT_show(bool on) { if (!rt::g_cs_ok || rt::g_want.show == on) return; rt::Lock l; rt::changed(rt::put(rt::g_want.show, on)); }
static void RT_fill(const char* const* names, const int* icons, int n) { using namespace rt; if (!g_cs_ok) return; Lock l; bool c = put(g_want.n, n < 0 ? 0 : n > 8 ? 8 : n); for (int i = 0; i < g_want.n; i++) { c |= copy(g_want.name[i], names[i]); c |= put(g_want.icon[i], icons ? icons[i] : -1); } changed(c); }
static void RT_focus(int slot) { if (!rt::g_cs_ok) return; rt::Lock l; rt::changed(rt::put(rt::g_want.focus, slot)); }
static void RT_title(const char* name, const char* sub) { using namespace rt; if (!g_cs_ok) return; Lock l; bool c = copy(g_want.title, name); c |= copy(g_want.sub, sub); changed(c); }
static void RT_keys(int device) { if (!rt::g_cs_ok || rt::g_want.keys == device) return; rt::Lock l; rt::changed(rt::put(rt::g_want.keys, device)); }
static void RT_reset() { using namespace rt; if (!g_cs_ok) return; Lock l; memset(&g_want, 0, sizeof g_want); g_want.focus = -1; changed(true); }
