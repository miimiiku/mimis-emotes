// tabswitch.inc: makes EMOTES the third page of the game's wheel, on the game's own UI events. No keyboard or mouse reading for the switch.
// Include after wheelstate.inc. Build 1.0.2.1 only. No plugin host needed.
//
// The wheel's view posts every button and focus change as an event on channel HUD_QUICK_SELECT through 0x1B96760; the game's script
// gets them from there and turns the page. We sit on that one function:
//   WEAPONS -Q-> ITEMS            let through
//   ITEMS   -Q-> EMOTES           let through, so the script goes to WEAPONS; our page covers it
//   EMOTES  -Q-> WEAPONS          held back, our page goes down, the script is on WEAPONS already
// While our page is up no wheel event reaches the script. It sits on WEAPONS with the weapon in hand in focus, so letting go changes nothing.
//
//   ts_install(exe_base, hook)    hook = EmoteHost_Hook (or the same signature). false = keep using the old Q handling
//   ts_ok()                       false = something looked off, use the old way
//   ts_tick(held)                 every game tick. held = the wheel button (Tab / LB) is down right now, see ts_held()
//   ts_page_up()                  our page is the one on show          -> RT_show()
//   ts_slot()                     0..7 or -1: tile under the mouse/stick -> RT_focus()
//   ts_scroll()                   pages to move since the last call (+1 next, -1 back). Mouse wheel, LT/RT
//   ts_result(&r)                 true once per close on our page: r = 0..7 play this tile, -1 no tile chosen, -2 cancelled
//   ts_log(fn, all)               fn(text). all = true: one line for each wheel event and page change (the light test log)
//                                 ts_log(nullptr, false) or #define TS_NO_LOG: nothing is written or put together at all
//   ts_remove()                   takes the hooks out again
#ifndef TS_GUARD_EQUIP
#define TS_GUARD_EQUIP 1        // also refuse the wheel's own weapon change while our page is up or just closed (others are not touched)
#endif
typedef int (*TsHook)(uint32_t rva, const uint8_t* want, uint32_t steal, void* to, void** tramp);
extern "C" { inline volatile uint8_t ts_c_block = 0; inline volatile uint32_t ts_c_blocked = 0; inline void* volatile ts_c_equip = nullptr; inline volatile uint64_t ts_c_ret = 0; }
namespace ts {
typedef uint8_t u8; typedef uint32_t u32; typedef uint64_t u64;
struct Ev { u32 kind, idx, name, pad, ctx, pad2; };
enum : u32 { R_POST = 0x1B96760, R_EQUIP = 0x4AA2F10, R_WHEEL_EQUIP = 0x4AA323A, CHAN = 0x2C790E9C, SELECTED = 0xB841988C, FOCUSED = 0x984750E7, UNFOCUSED = 0xDA4D50F6,
             TOINV = 0xB2AFB678, RING = 0x414EBE8C, TRAY = 0x25F3C684, ONELEFT = 0x13FDC7BF, ONERIGHT = 0x0422010E };
typedef u32 (*Post)(void* q, u32 chan, const Ev* e);
inline Post orig = nullptr; inline u8* G = nullptr; inline volatile bool armed = false, all = false; inline void (*out)(const char*) = nullptr;
inline SRWLOCK mu = SRWLOCK_INIT;
inline u64 save_post = 0, save_equip = 0; inline bool has_equip = false;
// all below: under mu
inline int at = 0; inline bool wheel = false, up = false; inline u64 last = 0, closed = 0; inline int slot = -1, scroll = 0, result = -1; inline bool has_result = false;
inline Ev foc[8], unf[8]; inline int nfoc = 0, nunf = 0, script_slot = -1; inline int seen_page = -9, seen_slot = -9; inline u32 seen_blocked = 0;

#ifdef TS_NO_LOG
#define TS_ALL false
inline void say(const char*, ...) {}
#else
#define TS_ALL ts::all
inline void say(const char* f, ...) { if (!out) return; char b[200]; va_list a; va_start(a, f); vsnprintf(b, sizeof b, f, a); va_end(a); out(b); }
#endif
inline const char* nm(u32 h) {
    static const struct { u32 h; const char* s; } T[] = {{SELECTED, "SELECTED"}, {FOCUSED, "FOCUSED"}, {UNFOCUSED, "UNFOCUSED"}, {TOINV, "ToInventoryScreen"}, {RING, "ring"}, {TRAY, "small tile"}, {ONELEFT, "oneLeft"}, {ONERIGHT, "oneRight"},
        {0x111E3FA4, "Drop"}, {0xB22B1175, "DropLoot"}, {0x37418674, "Back"}, {0xF520EB8F, "EnterModifyMode"}, {0xA1B9AD2E, "ExitModifyMode"}, {0x1A7F217D, "QuickUseLeft"}, {0x3579CA39, "QuickUseRight"},
        {0x6281A577, "ItemUse"}, {0xC84523CA, "ToggleStatsVisibility"}, {0x0CD92338, "CHANGE_WEAR_STYLE"}, {0x1BAF283C, "FlashlightToggle"}, {0x245E7772, "SuppressorToggle"}, {0x6B2CEB37, "ChangeAmmo"}};
    for (auto& t : T) if (t.h == h) return t.s;
    return "?";
}
inline void drop() { up = false; ts_c_block = 0; }
inline void begin(const ws::State& s) { wheel = true; drop(); at = s.page == 2 ? 1 : 0; last = 0; slot = -1; scroll = 0; nfoc = nunf = 0; }
// Our own count runs ahead of the script (it needs 0.15 to 0.3 s for a page). Once things are quiet, what the script really shows wins.
inline void settle(const ws::State& s, u64 t) {
    if (!s.ok || t - last < 700) return;
    if (up) { if (s.page != 0) { say("tab: the script is not on WEAPONS under our page, page taken down"); drop(); at = 1; } }
    else at = s.page == 2 ? 1 : 0;
}
// true = keep it from the script. back/n: events to hand over afterwards
inline bool event(const Ev& e, Ev* back, int& n) {
    n = 0;
    const u64 t = GetTickCount64(); const bool op = ws::open(); const ws::State s = ws::state();
    if (up && (!op || !s.ok)) { if (TS_ALL) say("event %s %s %u  held back, wheel is closing", nm(e.kind), nm(e.name), e.idx); return true; }   // ts_tick finishes it
    if (!op || !s.ok || !s.two) { if (up) { say("tab: a vehicle tab came up, page taken down"); drop(); } if (TS_ALL) say("event %s %s %u (let through)", nm(e.kind), nm(e.name), e.idx); return false; }
    if (!wheel) begin(s);
    settle(s, t);
    bool hold = up;
    if (e.kind == SELECTED && e.name == TOINV) {
        if (up) {                                  // leaving: tell the script where the pointer went meanwhile
            drop(); at = 0;
            if (nfoc && foc[0].idx != u32(s.slot)) { for (int i = 0; i < nunf; ++i) back[n++] = unf[i]; for (int i = 0; i < nfoc; ++i) back[n++] = foc[i]; }
        } else if (at == 1) { at = 2; up = true; ts_c_block = 1; slot = -1; scroll = 0; nfoc = nunf = 0; script_slot = -1; hold = false; }
        else at = 1;
        last = t; say("tab: %s", at == 2 ? "EMOTES" : at == 1 ? "ITEMS" : "WEAPONS");
    } else if (up) {
        if (e.kind == FOCUSED) { if (nfoc && foc[0].idx != e.idx) nfoc = 0; if (nfoc < 8) foc[nfoc++] = e; if (e.name == RING && e.idx < 8) slot = int(e.idx); }
        else if (e.kind == UNFOCUSED) { if (s.slot >= 0 && e.idx == u32(s.slot) && nunf < 8) { bool dup = false; for (int i = 0; i < nunf; ++i) dup |= unf[i].name == e.name; if (!dup) unf[nunf++] = e; } }
        else if (e.kind == SELECTED && e.name == ONELEFT) ++scroll;
        else if (e.kind == SELECTED && e.name == ONERIGHT) --scroll;
    }
    if (TS_ALL) say("event %s %s(%08X) %u  %s", nm(e.kind), nm(e.name), e.name, e.idx, hold ? "held back" : "let through");
    return hold;
}
inline u32 post(void* q, u32 chan, const Ev* e) {
    if (!armed || chan != CHAN || !e) return orig(q, chan, e);
    Ev back[16]; int n = 0; AcquireSRWLockExclusive(&mu); const bool hold = event(*e, back, n); ReleaseSRWLockExclusive(&mu);
    for (int i = 0; i < n; ++i) orig(q, chan, &back[i]);
    return hold ? 1 : orig(q, chan, e);
}
// every register stays as it is unless the call is refused
__attribute__((naked)) inline void equip() {
    __asm__("cmpb $0, ts_c_block(%rip)\n je 1f\n movq ts_c_ret(%rip), %rax\n cmpq %rax, (%rsp)\n jne 1f\n lock incl ts_c_blocked(%rip)\n xorl %eax, %eax\n ret\n1: jmpq *ts_c_equip(%rip)\n");
}
inline bool unhook(u32 rva, u64 was) {
    volatile LONG64* p = (volatile LONG64*)(G + rva); DWORD o; if (*(volatile u8*)p != 0xE9 || !VirtualProtect((void*)p, 8, PAGE_EXECUTE_READWRITE, &o)) return false;
    InterlockedExchange64(p, LONG64(was)); VirtualProtect((void*)p, 8, o, &o); FlushInstructionCache(GetCurrentProcess(), (void*)p, 8); return true;   // the moved bytes stay valid for calls already inside
}
} // namespace ts
static bool ts_install(void* exe, TsHook hook) {
    using namespace ts; static const u8 P[19] = {0x41,0x57,0x41,0x56,0x41,0x55,0x41,0x54,0x56,0x57,0x55,0x53,0x48,0x81,0xEC,0x78,0x01,0,0}, E[19] = {0x41,0x57,0x41,0x56,0x41,0x55,0x41,0x54,0x56,0x57,0x55,0x53,0x48,0x81,0xEC,0x98,0,0,0};
    if (!hook || !ws_init(exe)) return false;
    G = (u8*)exe; if (!ws::code(R_POST, P, 19) || !ws::code(R_EQUIP, E, 19)) return false;
    memcpy(&save_post, G + R_POST, 8); memcpy(&save_equip, G + R_EQUIP, 8); ts_c_ret = u64(G) + R_WHEEL_EQUIP;
    if (!hook(R_POST, P, 19, (void*)&post, (void**)&orig) || !orig) return false;
    if (TS_GUARD_EQUIP && hook(R_EQUIP, E, 19, (void*)&equip, (void**)&ts_c_equip)) { has_equip = true; }
    armed = true; return true;
}
static void ts_remove() {
    using namespace ts; AcquireSRWLockExclusive(&mu); armed = false; drop(); wheel = false; ReleaseSRWLockExclusive(&mu);
    if (orig) unhook(R_POST, save_post); if (has_equip) { unhook(R_EQUIP, save_equip); has_equip = false; }
}
inline bool (*ts_lb)() = nullptr;    // the host's own way to ask for the controller's wheel button
static bool ts_ok() { return ts::armed && ws_ok(); }
static void ts_log(void (*fn)(const char*), bool all) { ts::out = fn; ts::all = all; }
static bool ts_page_up() { return ts::up; }
static int ts_slot() { AcquireSRWLockShared(&ts::mu); const int s = ts::up ? ts::slot : -1; ReleaseSRWLockShared(&ts::mu); return s; }
static int ts_scroll() { AcquireSRWLockExclusive(&ts::mu); const int s = ts::scroll; ts::scroll = 0; ReleaseSRWLockExclusive(&ts::mu); return s; }
static bool ts_result(int* r) { AcquireSRWLockExclusive(&ts::mu); const bool h = ts::has_result; if (h) { *r = ts::result; ts::has_result = false; } ReleaseSRWLockExclusive(&ts::mu); return h; }
struct TsHeld { operator bool() const; };           // ts_held() is only looked at when it matters: the keyboard and pad are not asked while nothing is up
static TsHeld ts_held() { return {}; }
template <class Held> static void ts_tick(Held button) {
    using namespace ts; if (!armed) return;
    const bool op = ws::open(); const ws::State s = op ? ws::state() : ws::State{false, false, -1, -1}; const u64 t = GetTickCount64();
    if (!op && !wheel && !ts_c_block) { seen_page = seen_slot = -1; return; }          // closed: done
    const bool held = !op && wheel && up ? bool(button) : false;
    AcquireSRWLockExclusive(&mu);
    if (op && !wheel && s.ok) { begin(s); say("wheel open, tab %d, tile %d", s.page, s.slot); }
    else if (op && wheel) {
        settle(s, t);
        if (TS_ALL && s.ok && (s.page != seen_page || s.slot != seen_slot)) say("script: tab %d (0 weapons 2 items), tile %d", s.page, s.slot);
    } else if (!op && wheel) {                     // closed. The button is up already when the game shuts the wheel by itself
        if (up) { result = held ? -2 : slot; has_result = true; say("wheel closed on EMOTES, %s, tile %d", held ? "cancelled" : "let go", slot); } else say("wheel closed on %s", at == 1 ? "ITEMS" : "WEAPONS");
        up = false; wheel = false; closed = t;     // keep the equip guard for a moment, the script may still be busy
    }
    if (!wheel && ts_c_block && t - closed > 400) ts_c_block = 0;
    seen_page = s.page; seen_slot = s.slot;
    if (ts_c_blocked != seen_blocked) { seen_blocked = ts_c_blocked; say("weapon change by the wheel refused (%u so far)", seen_blocked); }
    ReleaseSRWLockExclusive(&mu);
}
// Tab or LB. Only for the host's convenience; pass the game's own answer if the player moved the control.
inline TsHeld::operator bool() const {
    struct Pad { DWORD n; WORD b; BYTE lt, rt; SHORT x[4]; }; static DWORD(WINAPI * get)(DWORD, Pad*) = nullptr; static bool tried = false;
    if (GetAsyncKeyState(VK_TAB) & 0x8000) return true;
    if (ts_lb) return ts_lb();
    if (!tried) { tried = true; if (HMODULE m = LoadLibraryW(L"xinput1_4.dll")) get = (decltype(get))(void*)GetProcAddress(m, "XInputGetState"); }
    Pad p = {}; if (!get || get(0, &p)) return false;
    return (p.b & 0x0100) != 0;
}
