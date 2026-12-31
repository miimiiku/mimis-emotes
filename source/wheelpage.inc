// wheelpage.inc: the EMOTES page inside the game's own wheel. Inside namespace ew, called from every game tick.
//   realtab.inc     fills and shows our page, which is part of the game's own wheel file (ui\hud_quick_select_host.zmt)
//   tabswitch.inc   makes it the third page on the game's own events, wheelstate.inc reads the wheel's state
std::atomic<bool> nw_on{false};                              // the switch is in place
int nw_page = 0, nw_shown = -1, nw_gen = -1, nw_ev = -1, nw_cur = -1, nw_last_own = -1; unsigned nw_reported = 0; long long nw_own_t = 0; bool nw_was = false, nw_seen = false, nw_good = false;
void (*nw_mark)(int) = nullptr; std::atomic<long long> nw_wheel_t{-10000};       // last movement of the wheel, half notches too
// ---- for the log: when the page goes, comes back or cannot be reached, and why. A dozen lines a session at the most: six of kind 0, it was loaded again, and six of kind 1, something is not as it should be
void nw_watch(bool vis) {                                    // every tick: should Q ever not lead to our page, the log says why, once for each reason
    static unsigned told = 0; static bool was = false; if (vis != was) { was = vis; ts_forget(); } if (!vis) return;
    if (const int m = ts_missed(); m && !(told >> m & 1)) { told |= 1u << m; mlog("Q did not lead to EMOTES: %s", m == 1 ? "the wheel counts as closed" : m == 2 ? "its page is not known" : "you are in a vehicle"); }
    static int seen = 0; if (const int b = ts_backups(); b != seen) { if (!seen) mlog("EMOTES came up the second way: the tabs went from ITEMS to WEAPONS"); seen = b; }
}
bool nw_on_foot();
void nw_start() {
    HMODULE h = one::host(); if (!h) return;
    nw_mark = reinterpret_cast<void (*)(int)>(reinterpret_cast<void*>(GetProcAddress(h, "EmoteHost_Mark")));
}
void nw_mouse(RAWMOUSE& m) {                                 // game's input thread: only looks at movement, takes the scroll wheel while our page is up
    if (!nw_up.load()) return;
    { static int moved = 0; static long long from = 0; const long long t = now_ms(); if (t - from > 300) { from = t; moved = 0; } if ((moved += std::abs(int(m.lLastX)) + std::abs(int(m.lLastY))) > 40 || m.usButtonFlags) pk::kbm(); }      // really used, not just bumped
    if (m.usButtonFlags & RI_MOUSE_WHEEL) { nw_wheel += short(m.usButtonData); nw_wheel_t = now_ms(); m.usButtonFlags &= USHORT(~RI_MOUSE_WHEEL); m.usButtonData = 0; }
    if (!(m.usFlags & MOUSE_MOVE_ABSOLUTE) && (m.lLastX || m.lLastY)) {
        std::lock_guard<std::mutex> l(g_in_mu);
        const int s = g_stick.move(int(m.lLastX), int(m.lLastY), nw_own.load()); if (s >= 0) nw_own = s;
    }
}
void nw_fill(int page, int count) {                          // eight names and pictures of this page
    std::string nm[8]; const char* p[8]; int ic[8], n = 0;
    { std::lock_guard<std::mutex> l(g_mu);
      for (; n < 8 && page * 8 + n < count && page * 8 + n < int(g_list.size()); ++n) {
          const Emote& e = g_list[size_t(page * 8 + n)]; char b[200]{}; WideCharToMultiByte(CP_UTF8, 0, e.name.c_str(), -1, b, 199, nullptr, nullptr); nm[n] = b;
          std::string f = e.file; const size_t dot = f.rfind('.'); if (dot != std::string::npos) f.resize(dot);
          ic[n] = f.empty() ? -1 : RT_icon_id(f.c_str());
      } }
    for (int i = 0; i < n; ++i) p[i] = nm[i].c_str();
    RT_fill(p, ic, n);
}
__declspec(noinline) uint32_t pages_way(uint32_t h) { return (h & (pk::UP | pk::LT) ? pk::UP : 0u) | (h & (pk::DOWN | pk::RT) ? pk::DOWN : 0u); }
long long nw_raw_t = -10000;                                  // our own last step
__declspec(noinline) int nw_steps(long long now, uint32_t d, bool fresh) {      // pages to turn now: +1 next, -1 back. d = what is held on the controller, fresh = our page just came up
    static int pend = 0; static long long pend_t = 0, rep = 0; static uint32_t was = 0; int move = 0;
    if (const int k = ts_scroll()) { pend += k; pend_t = now; }                          // the game's own step (pad, or the same mouse notch again)
    for (int w = nw_wheel.load(); w >= 120 || w <= -120; w = nw_wheel.load()) { nw_wheel += w > 0 ? -120 : 120; move += w > 0 ? -1 : 1; nw_raw_t = now; }   // scroll down = next page
    if (fresh) { was = d; rep = now + 86400000; pend = 0; }                              // held since before: not meant for us
    if (d == pk::UP || d == pk::DOWN) { if (d != was) rep = now + 400; if (d != was || now >= rep) { if (d == was) rep = now + 140; move += d == pk::DOWN ? 1 : -1; } nw_raw_t = now; }
    was = d; if (now - nw_raw_t < 200 || now - nw_wheel_t.load() < 200) pend = 0; else if (pend && now - pend_t >= 60) { move += pend; pend = 0; }      // one notch, one press = one page
    return move;
}
void nw_lost() {                                              // the wheel is open and still our page is not found: say why, and try the drawing hook again
    static long long from = 0, next = 0; static int told = 0; const long long t = now_ms(); if (t < next) return; next = t + 250;
    if (!ws::good && !ws_init(EwGame())) { static bool once = false; if (!once) { once = true; mlog("EMOTES tab: the wheel's state cannot be read here"); } return; }
    if (!ws::open_app()) { from = 0; return; } if (!from) from = t; if (t - from < 700 || told >= 6) return; from = t + 5000; ++told;
    char why[160]; const bool again = RT_retry(why, sizeof why); mlog("EMOTES tab: the wheel is open but our page is not found: %s%s", why, again ? ", trying again" : "");
}
void nw_tick() {
    static bool tried = false; static int state = 0;          // 0 not attached, 1 attached, 2 page found
    if (!state) { if (!RT_attach()) { if (!tried) { tried = true; mlog("EMOTES tab: could not attach yet"); } return; } state = 1; mlog("EMOTES tab: attached to the game's menu"); }
    const bool vis = RT_wheel_visible();
    if (vis && !nw_seen) { nw_seen = true; if (nw_mark && !nw_good) nw_mark(1); }                    // so a crash here is noticed next time
    if (vis) pk::held();                                       // so we know what was used to open the wheel
    if (!vis && nw_seen) { nw_seen = false; if (nw_mark && !nw_good) { nw_mark(2); nw_good = true; } }
    if (state == 1) {
        if (!RT_find()) { nw_lost(); return; }                // our wheel file is not in use (yet)
        state = 2;
        const auto hook = reinterpret_cast<TsHook>(reinterpret_cast<void*>(GetProcAddress(one::host(), "EmoteHost_Hook")));
        static int tries = 0; static long long at = 0; if (now_ms() < at) { state = 1; return; }
        nw_on = ts_install(EwGame(), hook); ++tries; if (tries < 3 || nw_on.load()) mlog("EMOTES tab: page found, switch %s", nw_on.load() ? "ready" : "NOT ready, trying again");
        if (!nw_on.load()) { state = 1; at = now_ms() + (tries < 20 ? 1000 : 15000); return; }      // another mod may be busy there right now: never give up for good
    }
    if (!nw_on.load()) return;
    if (!ts_ok()) { static long long next = 0; if (now_ms() < next) return; next = now_ms() + 1000; RT_show(false); nw_up = nw_was = false; pk::hide_updown(false); if (!ws_init(EwGame())) return; }      // never for good
    if (vis) { static long long next = 0; if (const long long t = now_ms(); t >= next) { next = t + 100; ts_foot(nw_on_foot()); } }
    ts_tick(ts_held()); nw_watch(vis);
    const int n = g_count.load(), pages = (n + 7) / 8; const bool up = ts_page_up() && n > 0;
    if (up && !nw_was) {                                      // page comes up: nothing chosen until the mouse moves
        nw_ev = nw_cur = nw_last_own = -1; nw_own = -1; nw_wheel = 0; nw_shown = -1; ts_scroll();
        std::lock_guard<std::mutex> l(g_in_mu); g_stick.reset();
    }
    if (up != nw_was) { static bool asked = false; if (up ? !g_raw_wheel.load() : asked) { asked = up; PostThreadMessageW(g_hook_tid, up ? WM_MOUSE_ON : WM_MOUSE_OFF, 0, 0); } }
    nw_up = up; pk::hide_updown(up);                          // D-pad up and down turn our pages, the game does not get them
    if (up) {
        const int move = nw_steps(now_ms(), game_in_front() ? pages_way(pk::held()) : 0, !nw_was);
        nw_page = ((nw_page + move) % pages + pages) % pages;
        const int ev = ts_slot(), own = nw_own.load(); const long long t = now_ms();
        if (ev != nw_ev) { nw_ev = ev; if (ev >= 0) { nw_reported |= 1u << ev; nw_cur = ev; nw_own = ev; nw_last_own = ev; std::lock_guard<std::mutex> l(g_in_mu); g_stick.reset(); } }
        else if (own != nw_last_own) { nw_last_own = own; nw_own_t = t; }
        else if (own >= 0 && own != nw_cur && !(nw_reported >> own & 1) && t - nw_own_t > 60) nw_cur = own;   // a tile the game never reports (an empty weapon slot): go by the mouse
        if (nw_shown != nw_page || nw_gen != g_list_gen.load()) { nw_gen = g_list_gen.load(); nw_shown = nw_page; nw_fill(nw_page, n); }
        const int at = nw_page * 8 + nw_cur; const bool any = nw_cur >= 0 && at < n;
        char name[200] = "EMOTES", sub[48]; snprintf(sub, sizeof sub, "PAGE %d OF %d", nw_page + 1, pages);
        if (any) { std::lock_guard<std::mutex> l(g_mu); if (at < int(g_list.size())) WideCharToMultiByte(CP_UTF8, 0, g_list[size_t(at)].name.c_str(), -1, name, 199, nullptr, nullptr); }
        RT_title(name, sub); RT_focus(any ? nw_cur : -1); RT_keys(pages > 1 ? pk::device() : -1);
    }
    RT_show(up);
    int r;
    if (ts_result(&r)) {                                      // Tab let go on our page. -2 = cancelled
        const int at = nw_page * 8 + nw_cur;
        if (r != -2 && nw_cur >= 0 && at < n) { g_picked = at; mlog("EMOTES tab: picked %d", at); }
    }
    nw_was = up;
}
