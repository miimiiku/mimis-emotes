// react.inc: those near you react to your emote (settings.ini: npc_react, "NPCs react to emotes" on our Settings page, off at first).
//   Come close while you do an emote, or start one next to somebody, and he first ends what he was doing, turns and looks at you with a happy face. Then he films you, takes a selfie, cheers,
//   watches with his arms crossed, flirts, or joins in at once, and dances along: with the game's own club dances, not ours. Now and then one gets angry instead and wants to fight.
//   When you stop, some cheer, and one after the other they end their dance the way the game's people do and go back to what they did. Every move is the game's own.
// Only one of "NPCs react to emotes" and "NPCs copy your emote" / "NPCs do random emotes" is on: switching one on switches the other off (pausenative.inc, EmoteWheel.cpp).
// Who: people the game made up for the street, on foot. Never the police, animals, shop staff, guards, or anybody a mission holds. Those who react do not copy your emote at the same time (npc.inc asks reacts()).
// Everything is done with the game's own tasks; nothing in the game is changed.
namespace react {
typedef uint32_t u32; typedef uint64_t u64; using pp::V3;
const u64 FACE = 0xEEACAC53A52DC2BF, FIGHT = 0xF8453B7B0E991B7B, FLEES = 0xC7E07B7D44331FF4, FIGHTS = 0x9959D871B7A60E03, MOOD = 0x516322E6F37A93FD, NO_MOOD = 0xDB77266A4B13AB46, DOES = 0xA837DD93CB2953EE,
          BUSY = 0x7F07AEBCA854B5CF, LEAVE = 0xB0D524675C56D663, LEAVE_TO = 0x1F7B846F1396CA14, EXITS = 0xFF376882F3C34D19, TASKED = 0x37863328D6A1C331,                          // IS_PED_USING_ANY_SCENARIO, SET_PED_SHOULD_PLAY_NORMAL_SCENARIO_EXIT, .._DIRECTED_NORMAL_..: all looked up with props.inc's
          SCENARIO = 0xEDD6EAB0ADB4ABC9, CLEAR = 0xE9500D321E10C3ED;                                                  // these two EmoteHost knows
constexpr u32 joaat(const char* s) { u32 h = 0; for (; *s; ++s) { h += u32(*s >= 'A' && *s <= 'Z' ? *s + 32 : *s); h += h << 10; h ^= h >> 6; } h += h << 3; h ^= h >> 11; return h + (h << 15); }
constexpr u32 HAPPY = joaat("mood_happy_1"), ANGRY = joaat("mood_angry_1"), CHEER = joaat("stand_cheer"), FILM = joaat("stand_cellphone_camera"), FILM_UP = joaat("stand_cellphone_camera_overhead"), SELFIE = joaat("stand_cellphone_camera_selfie"), ARMS = joaat("stand_armscrossed"), FLIRT = joaat("stand_flirty");
constexpr u32 AT_WORK[] = {joaat("stand_shopkeeper"), joaat("stand_counter_shopkeeper"), joaat("stand_guard_unarmed"), joaat("stand_guard_rifle"), joaat("stand_guard_rifle_bored"), joaat("stand_police_guard"), joaat("prop_djbooth_hiphop"), joaat("prop_djbooth_latin"), joaat("prop_djbooth_techno")};
constexpr u32 DANCE[] = {joaat("stand_dance_hiphop_low"), joaat("stand_dance_hiphop_med"), joaat("stand_dance_hiphop_high"), joaat("stand_dance_hiphop_cringe_med"), joaat("stand_dance_techno_med"), joaat("stand_dance_techno_high"),
    joaat("stand_dance_techno_handsinair_med"), joaat("stand_dance_techno_handsinair_high"), joaat("stand_dance_techno_cringe_med"), joaat("stand_dance_rock_med"), joaat("stand_dance_rock_high"), joaat("stand_dance_latin_low"), joaat("stand_dance_latin_med"), joaat("stand_dance_latin_high")};
static_assert(CHEER == 0x739EC644 && FILM == 0xF7356024 && FLIRT == 0x08F52994 && AT_WORK[0] == 0x2380A8BF && DANCE[1] == 0x2D4B22B4 && DANCE[5] == 0xAF92DD46 && DANCE[13] == 0xC8C29E86);
const float NEAR_ = 5, FAR_ = 14; const size_t MOST = 8; const u32 MAD = 6;      // metres to notice you / to lose interest, people at once, how many of a hundred get angry
enum { LOOK, WARMS, DANCES, ENDS };                            // turns and looks; films, cheers, ...; dances; is done
struct One { u32 id = 0; Handle h; int is = LOOK; bool mad = false, on = false, out = false, clap = false; double at = 0, next = 0, give_up = 0, len = 0; u32 what = 0; int still = 0; };      // out: on his way out of a scenario, nothing new until he is
std::vector<One> g_on; std::vector<npc::Rest> g_rest; double g_now = 0, g_scan = 0, g_mad = -100, g_stop = -1, g_ran = 0; int g_ok = -1; bool g_again = false, g_trying = false, g_fine = false; Handle g_me;

// ---- the crash guard, as in npc.inc
std::wstring state_file() { return one::g_cache + L"react-state.txt"; }
void put(const char* s) { DWORD w; HANDLE f = CreateFileW(state_file().c_str(), GENERIC_WRITE, FILE_SHARE_READ, nullptr, CREATE_ALWAYS, 0, nullptr); if (f != INVALID_HANDLE_VALUE) { WriteFile(f, s, DWORD(strlen(s)), &w, nullptr); CloseHandle(f); } }
void trying(bool on) { if (on == g_trying || (on && g_fine)) return; g_trying = on; put(!on ? "ok\r\n" : g_again ? "again\r\n" : "trying\r\n"); }
void start() {                                                // once, when the game starts
    if (!g_npc_react) return; const std::string s = pp::slurp(state_file());
    if (!s.compare(0, 6, "trying")) { g_again = true; mlog("react: the game stopped while people reacted last time, one more try"); }
    else if (!s.compare(0, 5, "again")) { g_npc_react = 0; SetEvent(g_save); put("ok\r\n"); mlog("react: the game stopped twice while people reacted, the switch is off now"); }
}

// All there: many of the game's people are placeholders, and its functions for tasks read part 46 without looking (see npc::whole)
bool full(u32 id) { const u64 b = npc::part(id, 0x46, 0x460); return b && sr::get<u64>(b + 0x650) && npc::whole(id); }
bool has(u32 id) { for (const One& o : g_on) if (o.id == id) return true; return false; }
void rest(u32 id, double s) { for (auto& r : g_rest) if (r.id == id || r.until < g_now) { r = {id, g_now + s}; return; } if (g_rest.size() < 256) g_rest.push_back({id, g_now + s}); }
bool resting(u32 id) { for (const auto& r : g_rest) if (r.id == id && r.until > g_now) return true; return false; }
void mood(const One& o, bool on) { const u32 m = o.mad ? ANGRY : HAPPY; if (pp::has(on ? MOOD : NO_MOOD)) Call().h(o.h).u(m).run(on ? MOOD : NO_MOOD); }
void act(const One& o, u32 what, V3 him, V3 me) {             // one of the game's own scenarios, right there, turned to you. No end of its own
    const V3 d = me - him; const float turn = std::atan2(-d.x, d.y) * 57.29578f;
    Call().h(o.h).u(what).i(-1).b(true).u(0).f(turn).b(false).run(SCENARIO);
}
bool in_one(const One& o) { return (pp::has(BUSY) && Call().h(o.h).b(false).yes(BUSY)) || (pp::has(EXITS) && Call().h(o.h).b(false).yes(EXITS)) || (pp::has(TASKED) && npc::yes(o.h, TASKED)); }      // in any scenario, or still on the way out of it
void get_out(One& o, V3 me, bool to_me) {                     // let him end it properly: put the phone away, get up, finish the step
    u64 a = 0, b = 0; memcpy(&a, &me.x, 8); memcpy(&b, &me.z, 4); if (!(to_me && pp::has(LEAVE_TO) && Call().h(o.h).u(a).u(b).yes(LEAVE_TO)) && pp::has(LEAVE)) Call().h(o.h).run(LEAVE); o.out = true; o.still = 0; o.next = g_now + .3; o.give_up = g_now + 6;
}
void face(One& o) { mood(o, true); Call().h(o.h).h(g_me).i(2500).f(0).f(0).f(0).run(FACE); o.at = g_now; o.next = g_now + 1.6 + npc::rnd(14) * .1; }
void begin(One& o, int is, u32 what, double len, V3 him, V3 me) { o.is = is; o.what = what; o.len = len; o.on = false; o.at = g_now; o.next = g_now + .5; act(o, what, him, me); }      // len counts from when he really does it
void leave(size_t i, double pause, bool clear) {              // clear: tell him to go on with his life. Not when the game has given him something better to do
    One& o = g_on[i]; if (clear) { mood(o, false); if (in_one(o)) Call().h(o.h).b(true).b(false).run(CLEAR); } rest(o.id, pause); if (i + 1 < g_on.size()) g_on[i] = g_on.back(); g_on.pop_back();
}
bool look_up() {
    if (npc::g_ok < 0) npc::g_ok = npc::look_up(); if (!npc::g_ok) { mlog("react: off, see npcs above"); return false; }
    for (u64 h : {FACE, FIGHT, SCENARIO, CLEAR}) if (!pp::has(h)) { mlog("react: the game has no function %016llX, nobody reacts", (unsigned long long)h); return false; } return true;
}
bool busy(const One& o) { return (pp::has(FLEES) && npc::yes(o.h, FLEES)) || (pp::has(FIGHTS) && Call().h(o.h).h(g_me).yes(FIGHTS)); }
void step(size_t i, const npc::Pool& p, V3 me) {
    One& o = g_on[i]; const u64 ped = npc::ped_of(p, o.id); V3 at; if (!ped || !npc::place(ped, at)) { rest(o.id, 5); g_on.erase(g_on.begin() + long(i)); return; }      // gone
    if (!full(o.id) || npc::may(o.h, o.id, false) != npc::YES || !npc::street(ped, o.id)) return leave(i, 20, false);
    if (busy(o)) return leave(i, 60, false);
    const float d = pp::len(at - me); if (o.is != ENDS && (d > FAR_ || (!g_playing && g_stop >= 0 && g_now - g_stop > .4 + (o.id % 11) * .3))) {      // not all at the same moment
        if (o.is == LOOK && !o.out) return leave(i, 8, true);
        o.clap = o.is == DANCES && o.on && d <= FAR_ && !o.out && npc::rnd(100) < 35; o.is = ENDS; return get_out(o, me, false);
    }
    if (g_now < o.next) return;
    if (o.out) {                                              // still ending the last one. Out only when the game has said so twice, so nothing cuts off his last move
        o.next = g_now + .2; if (in_one(o)) { o.still = 0; if (g_now < o.give_up) return; Call().h(o.h).b(true).b(false).run(CLEAR); } else if (++o.still < 2) return;
        o.out = false; if (o.is == LOOK) return face(o); if (o.is == ENDS && !o.clap) return leave(i, 10, true); if (o.is == ENDS) { o.clap = false; return begin(o, ENDS, CHEER, 2.5 + npc::rnd(15) * .1, at, me); }
        return begin(o, DANCES, DANCE[npc::rnd(u32(std::size(DANCE)))], 60 + npc::rnd(60), at, me);
    }
    if (o.what && !o.on) {                                    // the game loads the moves first, that can take seconds: wait for it, never start another one meanwhile
        const bool ok = !pp::has(DOES) || Call().h(o.h).u(o.what).yes(DOES); if (!ok && g_now - o.at < 12) { o.next = g_now + .3; return; }
        static int told = 0; if (told < 30) { ++told; mlog("react: %s %s after %.1f s", ok ? "one" : "nobody", o.what == FILM || o.what == FILM_UP ? "films you" : o.what == SELFIE ? "takes a selfie" : o.what == CHEER ? "cheers" : o.what == ARMS ? "watches" : o.what == FLIRT ? "flirts" : "dances", g_now - o.at); }
        if (!ok) return leave(i, 60, true); o.on = true; o.next = g_now + o.len; return;
    }
    if (o.is == LOOK && o.mad) { mlog("react: one got angry"); Call().h(o.h).h(g_me).u(0).i(16).i(0).i(0).run(FIGHT); g_mad = g_now; return leave(i, 120, false); }
    if (o.is == LOOK) {                                       // how he starts
        const u32 n = npc::rnd(100); const auto s = [](u32 lo, u32 hi) { return double(lo) + npc::rnd((hi - lo) * 10) * .1; };
        if (n < 24) return begin(o, WARMS, FILM, s(5, 10), at, me); if (n < 32) return begin(o, WARMS, FILM_UP, s(5, 9), at, me); if (n < 40) return begin(o, WARMS, FILM, s(14, 24), at, me); if (n < 50) return begin(o, WARMS, SELFIE, s(5, 8), at, me);
        if (n < 70) return begin(o, WARMS, CHEER, s(3, 5), at, me); if (n < 80) return begin(o, WARMS, ARMS, s(4, 8), at, me); if (n < 85) return begin(o, WARMS, FLIRT, s(3, 6), at, me);
        return begin(o, DANCES, DANCE[npc::rnd(u32(std::size(DANCE)))], 60 + npc::rnd(60), at, me);
    }
    get_out(o, me, o.is == WARMS);                            // done with this one: end it, then the next
}
void notice(const npc::Pool& p, V3 me) {                        // the nearest one who has not noticed you yet
    if (g_on.size() >= MOST) return; static std::vector<u32> gen; gen.resize(p.n); if (!sr::read(p.gen, gen.data(), p.n * 4ull)) return; u64 best = 0; u32 who = 0; float b = NEAR_;
    for (u32 k = 0; k < p.n; ++k) {
        u32 id; const u64 a = npc::ped_at(p, k, gen[k], id); V3 at; if (!a) continue; const int t = npc::kind(a); if (t < 1 || t > 5 || !npc::place(a, at)) continue;
        const float d = pp::len(at - me); if (d >= b || has(id) || resting(id) || npc::beast(a) || npc::law(id) || !full(id) || npc::seated(id)) continue; b = d; best = a; who = id;
    }
    if (!best) return; One o; o.id = who; o.h = npc::handle(best); if (!o.h.valid() || npc::yes(o.h, npc::PLAYER) || npc::may(o.h, who, false) != npc::YES) return rest(who, 3); if (busy(o)) return rest(who, 30);
    if (pp::has(DOES)) for (u32 w : AT_WORK) if (Call().h(o.h).u(w).yes(DOES)) return rest(who, 60);
    o.mad = g_now - g_mad > 40 && npc::rnd(100) < MAD; for (const One& x : g_on) o.mad = o.mad && !x.mad;      // one at a time
    if (in_one(o)) get_out(o, me, true); else face(o); g_on.push_back(o);      // sits, leans, phones: that comes to its end first
}
void tick(double dt) {
    if (g_on.empty() && (!g_npc_react || !g_playing)) { if (g_trying) trying(false); return; }      // nearly always: done
    if (g_ok < 0) g_ok = look_up(); if (!g_ok || mm::paused()) return; dt = std::min(std::max(dt, 0.), .25); g_now += dt; if (!npc::g_active) npc::g_now += dt;      // seated() goes by that clock
    if (g_playing) g_stop = -1; else if (g_stop < 0) g_stop = g_now;
    npc::Pool p; Call c; Handle me; if (c.run(n_ped) && c.c.return_count >= 2) me = {c.c.returns[0], c.c.returns[1]}; V3 at; Call c2;
    if (!npc::pool(p) || !me.valid() || !pp::vec(c2.h(me).b(false), pp::COORDS, at)) { g_on.clear(); return; }
    static int n = 0; static bool dark = false; if (!(n++ & 7)) dark = (pp::c_scene && Call().yes(pp::SCENE)) || (pp::c_dark && Call().yes(pp::DARK));
    const bool off = !g_npc_react || dark || (g_me.valid() && (me.a != g_me.a || me.b != g_me.b)); g_me = me;
    if (off) { for (size_t i = g_on.size(); i-- > 0;) if (npc::ped_of(p, g_on[i].id) && full(g_on[i].id)) leave(i, 5, !dark); g_on.clear(); return; }
    for (size_t i = g_on.size(); i-- > 0;) step(i, p, at);
    if (g_playing && g_now >= g_scan) { g_scan = g_now + .35 + npc::rnd(5) * .1; notice(p, at); }      // one after the other, not all at once
    if (!g_on.empty() && !g_fine) { trying(true); if ((g_ran += dt) > 12) { g_fine = true; trying(false); } }      // long enough for a look, a cheer and a dance
}
}
bool reacts(uint32_t id) { return react::has(id); }
