// wheelpage.inc: the EMOTES page inside the game's own wheel. Inside namespace ew, called from every game tick.
//   realtab.inc     fills and shows our page, which is part of the game's own wheel file (ui\hud_quick_select_host.zmt)
//   tabswitch.inc   makes it the third page on the game's own events, wheelstate.inc reads the wheel's state
std::atomic<bool> nw_on{false};                              // the switch is in place
int nw_page = 0, nw_shown = -1, nw_gen = -1, nw_ev = -1, nw_cur = -1, nw_last_own = -1; unsigned nw_reported = 0; long long nw_own_t = 0; bool nw_was = false, nw_seen = false, nw_good = false;
void (*nw_mark)(int) = nullptr;
bool nw_verbose = false;
void nw_start() {
    HMODULE h = one::host(); if (!h) return;
    nw_mark = reinterpret_cast<void (*)(int)>(reinterpret_cast<void*>(GetProcAddress(h, "EmoteHost_Mark")));
}
void nw_mouse(RAWMOUSE& m) {                                 // game's input thread: only looks at movement, takes the scroll wheel while our page is up
    if (!nw_up.load()) return;
    if (m.usButtonFlags & RI_MOUSE_WHEEL) { nw_wheel += short(m.usButtonData); m.usButtonFlags &= USHORT(~RI_MOUSE_WHEEL); m.usButtonData = 0; }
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
void nw_tick() {
    static bool tried = false; static int state = 0;          // 0 not attached, 1 attached, 2 page found
    if (!state) { if (!RT_attach()) { if (!tried) { tried = true; mlog("EMOTES tab: could not attach yet"); } return; } state = 1; mlog("EMOTES tab: attached to the game's menu"); }
    const bool vis = RT_wheel_visible();
    if (vis && !nw_seen) { nw_seen = true; if (nw_mark && !nw_good) nw_mark(1); }                    // so a crash here is noticed next time
    if (!vis && nw_seen) { nw_seen = false; if (nw_mark && !nw_good) { nw_mark(2); nw_good = true; } }
    { static int ran = 0; if (RT_ran() != ran) { ran = RT_ran(); mlog("EMOTES tab: menu updates seen (%d)", ran); } static LONG way = 0; if (ws::way != way) { way = ws::way; mlog("EMOTES tab: reading the page from %s", way == 1 ? "the wheel's script" : "the tabs on screen"); } }
    { static bool v = false; static int st = -9; if (nw_verbose && (vis != v || RT_stock_tab() != st)) { v = vis; st = RT_stock_tab(); mlog("EMOTES tab: wheel %s, stock tab %d, vehicle tab %d, open %d, events %d", v ? "on screen" : "gone", st, int(RT_vehicle_tab()), int(ws::good && ws::open()), int(nw_on.load())); } }
    if (state == 1) {
        if (!RT_find()) return;                               // our wheel file is not in use (yet)
        state = 2;
        const auto hook = reinterpret_cast<TsHook>(reinterpret_cast<void*>(GetProcAddress(one::host(), "EmoteHost_Hook")));
        nw_verbose = GetPrivateProfileIntW(L"EmoteWheel", L"tab_log", 0, (g_dir + L"settings.ini").c_str()) != 0;
        ts_log(nw_verbose ? +[](const char* t) { mlog("%s", t); } : nullptr, nw_verbose);
        nw_on = ts_install(EwGame(), hook); mlog("EMOTES tab: page found, switch %s", nw_on.load() ? "ready" : "NOT ready");
    }
    if (!nw_on.load()) return;
    if (!ts_ok()) { static bool said = false; if (!said) { said = true; mlog("EMOTES tab: switched itself off"); RT_show(false); nw_up = false; } return; }
    ts_tick(ts_held());
    const int n = g_count.load(), pages = (n + 7) / 8; const bool up = ts_page_up() && n > 0;
    if (up && !nw_was) {                                      // page comes up: nothing chosen until the mouse moves
        nw_ev = nw_cur = nw_last_own = -1; nw_own = -1; nw_wheel = 0; nw_shown = -1; ts_scroll();
        std::lock_guard<std::mutex> l(g_in_mu); g_stick.reset();
    }
    nw_up = up; pk::hide_updown(up);                          // D-pad up and down turn our pages, the game does not get them
    if (up) {
        static int pend = 0; static long long pend_t = 0, raw_t = -10000; const long long now = now_ms(); int move = 0;
        if (const int k = ts_scroll()) { pend += k; pend_t = now; }                      // the game's own step (pad, or the same mouse notch again)
        for (int w = nw_wheel.load(); w >= 120 || w <= -120; w = nw_wheel.load()) { nw_wheel += w > 0 ? -120 : 120; move += w > 0 ? -1 : 1; raw_t = now; }   // scroll down = next page
        { static uint32_t was = 0; static long long rep = 0; const uint32_t d = game_in_front() ? pk::held() & (pk::UP | pk::DOWN) : 0;      // down = next page, held = keeps going
          if (!nw_was) was = d; if (d == pk::UP || d == pk::DOWN) { if (d != was) rep = now + 400; if (d != was || now >= rep) { if (d == was) rep = now + 140; move += d == pk::DOWN ? 1 : -1; raw_t = now; } } was = d; }
        if (now - raw_t < 200) pend = 0; else if (pend && now - pend_t >= 60) { move += pend; pend = 0; }      // one notch = one page
        nw_page = ((nw_page + move) % pages + pages) % pages;
        const int ev = ts_slot(), own = nw_own.load(); const long long t = now_ms();
        if (ev != nw_ev) { nw_ev = ev; if (ev >= 0) { nw_reported |= 1u << ev; nw_cur = ev; nw_own = ev; nw_last_own = ev; std::lock_guard<std::mutex> l(g_in_mu); g_stick.reset(); } }
        else if (own != nw_last_own) { nw_last_own = own; nw_own_t = t; }
        else if (own >= 0 && own != nw_cur && !(nw_reported >> own & 1) && t - nw_own_t > 60) nw_cur = own;   // a tile the game never reports (an empty weapon slot): go by the mouse
        if (nw_shown != nw_page || nw_gen != g_list_gen.load()) { nw_gen = g_list_gen.load(); nw_shown = nw_page; nw_fill(nw_page, n); }
        const int at = nw_page * 8 + nw_cur; const bool any = nw_cur >= 0 && at < n;
        char name[200] = "EMOTES", sub[48]; snprintf(sub, sizeof sub, "PAGE %d OF %d", nw_page + 1, pages);
        if (any) { std::lock_guard<std::mutex> l(g_mu); if (at < int(g_list.size())) WideCharToMultiByte(CP_UTF8, 0, g_list[size_t(at)].name.c_str(), -1, name, 199, nullptr, nullptr); }
        RT_title(name, sub); RT_focus(any ? nw_cur : -1);
    }
    RT_show(up);
    int r;
    if (ts_result(&r)) {                                      // Tab let go on our page. -2 = cancelled
        const int at = nw_page * 8 + nw_cur;
        if (r != -2 && nw_cur >= 0 && at < n) { g_picked = at; mlog("EMOTES tab: picked %d", at); }
    }
    nw_was = up;
}
