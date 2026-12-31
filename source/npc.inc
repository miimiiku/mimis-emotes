// npc.inc: those nearby dance too. Four switches on our Settings page (settings.ini: npc_copy, npc_random, animal_copy, animal_random), all off at first:
//   copy    while you do an emote, everyone near you does the same one, in step with you
//   random  everyone near you does an emote of their own, no two the same, a new one now and then; you need not dance. With both on they join in while you do
// Two switches are for people, two for animals. Who: people the game made up for the street, and the police, also those it sends after you; dogs, birds, fish and whatever else is an animal.
// Never you, the other protagonist or anybody, two legs or four, whom a script or a mission holds. They dance at once and go on with whatever they do: who walks slides along, who stands dances on
// the spot, who runs away, fights, shoots, flies or swims does it dancing. For people the same ends it as for you with "Slide while emoting": being knocked over, a car, water, a parachute, death.
// For animals only being knocked over and death. They get no task and nothing about them is changed.
// crowd.inc does the posing. With all four off nothing of this runs.
bool reacts(uint32_t id);                                        // react.inc: is this one busy reacting to you
namespace npc {
typedef uint8_t u8; typedef uint32_t u32; typedef uint64_t u64; using pp::V3;
const u64 PLAYER = 0x73934974EDACB3CB;                              // IS_PED_A_PLAYER
static const u32 &R_POOL = AT(0x68757), &R_HANDLE = AT(0x1FBBAC0), &R_PED = AT(0x526E340);      // code that loads the game's list of people; "script handle of this ped"; "ped of this script handle"
const float ENTER = 60, AHEAD = 40, SLACK = 7, LAW = 110;      // how far round you they dance; how much farther at most while you travel; let go this much later; the police
const int MOST[2] = {32, 16};                                  // people, animals at once
struct One { u32 id = 0; Handle h; double next = 0, lost = 0, no = -1, retry = 0; bool copy = false, animal = false, cop = false; std::string file; };
struct Cand { u32 id; float d; bool animal, cop; }; struct Rest { u32 id; double until; };
std::vector<One> g_on; std::vector<Cand> g_queue; std::vector<Rest> g_rest; std::vector<std::string> g_files; int g_files_of = -1;
int g_ok = -1; bool g_engine = false, g_told = false, g_again = false, g_trying = false, g_fine = false, g_active = false; Handle g_me;      // g_ok: -1 not looked yet; g_engine: crowd.inc is ready
double g_ready_at = 0, g_now = 0, g_scan = 0, g_tail = 0, g_danced = 0, g_asked = -1, g_ask = 0; u32 g_step = 0, g_rnd = 0; float g_clock = 0; std::string g_clock_of;
V3 g_was, g_vel; float g_speed = 0, g_reach = ENTER; bool g_have_was = false;      // how you travel: the faster, the farther we look, and more to the front than back
u32 rnd(u32 n) { if (!g_rnd) g_rnd = u32(now_ms()) * 2654435761u | 1; g_rnd ^= g_rnd << 13; g_rnd ^= g_rnd >> 17; g_rnd ^= g_rnd << 5; return n ? g_rnd % n : 0; }

// ---- the crash guard, as in props.inc: npc-state.txt says "trying" until they have danced for three seconds. crowd.inc has one of its own, crowd-state.txt. One of them left behind twice: all switches go off, switching one on tries again
std::wstring state_file() { return one::g_cache + L"npc-state.txt"; }
void put(const char* s) { DWORD w; HANDLE f = CreateFileW(state_file().c_str(), GENERIC_WRITE, FILE_SHARE_READ, nullptr, CREATE_ALWAYS, 0, nullptr); if (f != INVALID_HANDLE_VALUE) { WriteFile(f, s, DWORD(strlen(s)), &w, nullptr); CloseHandle(f); } }
void trying(bool on) { if (on == g_trying || (on && g_fine)) return; g_trying = on; put(!on ? "ok\r\n" : g_again ? "again\r\n" : "trying\r\n"); }
void start() {                                                // once, when the game starts
    const bool any = g_npc_copy || g_npc_random || g_animal_copy || g_animal_random; const std::wstring other = one::g_cache + L"crowd-state.txt"; bool twice = false;
    for (const std::string& s : {pp::slurp(state_file()), pp::slurp(other)}) { g_again = g_again || !s.compare(0, 6, "trying"); twice = twice || !s.compare(0, 5, "again") || !s.compare(0, 3, "off"); }
    if (!any) { if (g_again || twice) { put("ok\r\n"); DeleteFileW(other.c_str()); } g_again = false; return; }      // all off, so whoever switches one on later starts afresh
    if (!g_again && !twice) return; if (!twice) { mlog("npcs: the game stopped while they began to dance last time, one more try"); return; }
    g_npc_copy = 0; g_npc_random = 0; g_animal_copy = 0; g_animal_random = 0; g_again = false; SetEvent(g_save); put("ok\r\n"); DeleteFileW(other.c_str()); mlog("npcs: the game stopped twice while they began to dance, the switches are off now");
}

// ---- the game's list of people: base, u32 size of one, u32 places, .., +28 one u32 per place, +30 the bits that say "in use". A ped's own number (place, kind 3, how often the place was used) is also in the ped at +9C
struct Pool { u64 base = 0, gen = 0; u32 stride = 0, n = 0, mask = 0; };
bool pool(Pool& p) {
    static u64 slot = 0; if (!slot) { const u64 a = u64(EwGame()) + R_POOL; int32_t r; memcpy(&r, reinterpret_cast<void*>(a + 3), 4); slot = a + 7 + int64_t(r); }
    const u64 o = sr::get<u64>(slot); if (!o) return false; p.base = sr::get<u64>(o); p.stride = sr::get<u32>(o + 8); p.n = sr::get<u32>(o + 0xC); p.gen = sr::get<u64>(o + 0x28); p.mask = sr::get<u32>(o + 0x30);
    return p.base && p.gen && p.mask && p.stride >= 0x100 && p.stride < 0x100000 && p.n && p.n <= 0x4000;
}
u64 ped_at(const Pool& p, u32 k, u32 gen, u32& id) {          // 0: nobody there
    if ((gen & p.mask) != p.mask) return 0; const u64 a = p.base + u64(k) * p.stride; id = k + (gen << 5 & 0xFFC00000) + 0x60000; return sr::get<u32>(a + 0x9C) == id && sr::get<u8>(a + 0x30) == 3 ? a : 0;
}
u64 ped_of(const Pool& p, u32 id) { const u32 k = id & 0x1FFFF; u32 is = 0; const u64 a = k < p.n ? ped_at(p, k, sr::get<u32>(p.gen + k * 4ull), is) : 0; return a && is == id ? a : 0; }      // 0: gone
// The police: bit 0 at +3C of a part that belongs to the ped, found the way _IS_PED_A_COP finds it (143E8C080 -> 144E59150, 144EF62D0)
static const u32 &R_LAW = AT(0x4E59150), &R_LAW2 = AT(0x4EF62D0), &G_PARTS = AT(0xABBEECC), &G_PLACE = AT(0xABBEED8), &G_STORE = AT(0xABBEEE8), &R_CAR = AT(0x4DD7540), &R_SEAT = AT(0x4DD7510), &R_STATE = AT(0x2144B38), &R_HUMAN = AT(0x2144D44), &R_KIND = AT(0x4EAD9F0), &R_EXT = AT(0x4E8F490), &R_OWN = AT(0xCB5925), &G_OWN = AT(0xAAE383C);
bool g_police = false, g_notes = false;                           // the code there is the one we know
u64 part(u32 id, u32 which, u32 store) {                       // one of the parts that belong to a ped (144DD7540 and its many sisters), 0: has none
    const u64 g = u64(EwGame()); const uint16_t k = sr::get<uint16_t>(sr::get<u64>(g + G_PLACE) + ((id & 0x1FFFF) * sr::get<u32>(g + G_PARTS) + which) * 2ull, 0xFFFF); if (k == 0xFFFF) return 0;
    const u64 s = sr::get<u64>(g + G_STORE), a = s ? sr::get<u64>(s + store) : 0; return a ? a + k * sr::get<u64>(s + store + 8) : 0;
}
bool law(u32 id) { if (!g_police) return false; const u64 a = part(id, 0x12, 0x120); return a && (sr::get<u8>(a + 0x3C) & 1); }
// Sits in a vehicle: the game's own test (144DD7510). IS_PED_ON_FOOT says no until the whole getting out is over, door and all; this lets go when he leaves the seat. Should that take long, somebody
// who has been getting out for a while (state 2 in the part that IS_PED_ON_FOOT and IS_PED_SITTING_IN_ANY_VEHICLE look at) counts as out too
std::vector<Rest> g_outs;                                         // who is getting out, and when he counts as out
bool seated(u32 id) {
    const u64 a = part(id, 0x47, 0x470); if (!a || !(sr::get<u8>(a + 0x10) & 0x20) || !sr::get<u64>(a + 0x898)) return false;
    const u64 b = part(id, 0x46, 0x460); if (!b || !(sr::get<u8>(b + 0x3C0) & 4)) return true; u32 st[26]; const int n = std::min(sr::get<int>(b + 0x3B8), 26); bool out = false; if (n < 1 || !sr::read(b + 0x350, st, n * 4ull)) return true;
    for (int i = 0; i < n; ++i) out = out || st[i] >> 16 == 2; if (!out) return true;
    for (Rest& r : g_outs) if (r.id == id && g_now - r.until < 3) { if (g_now < r.until) return true; r.until = g_now - .01; return false; } for (Rest& r : g_outs) if (g_now - r.until >= 3) { r = {id, g_now + .7}; return true; } g_outs.push_back({id, g_now + .7}); return true;
}
// IS_PED_GETTING_INTO_A_VEHICLE (142146630) first looks for the vehicle part (47) of whoever it is asked about: without one, as with everybody on foot, it says no and is done.
// With one it reads on in part 46 without looking whether that is there. The game's placeholders for people in cars lack it, and the game crashes. So those are not asked, or taken
bool whole(u32 id) { const u64 a = part(id, 0x47, 0x470); if (!a) return true; const u64 b = part(id, 0x46, 0x460), who = sr::get<u64>(a + 8) & ~15ull, does = b ? sr::get<u64>(b + 0x650) : 0; u32 t; return who && does && sr::read(who + 0x9C, &t, 4) && sr::read(does + 0x10, &t, 4); }
bool beast(u64 ped) { const u32 k = sr::get<u32>(sr::get<u64>(ped + 0x20) + 0x264); return k && k != 0xF6A70676; }      // an animal: what IS_PED_HUMAN looks at, the kind of being in the ped's model
bool owned(u64 ped) {                                         // a script holds this one: SET_ENTITY_AS_MISSION_ENTITY hangs its note (number in G_OWN) on the ped (140CB5900), +18 has a bit for each kind of note. In doubt yes
    const u32 k = sr::get<u32>(u64(EwGame()) + G_OWN, 99); u32 bits; return !g_notes || k > 0x3D || !sr::read(ped + 0x18 + (k >> 5) * 4ull, &bits, 4) || (bits >> (k & 31) & 1);
}
int kind(u64 ped) { return int(sr::get<u32>(ped + 0xE8) >> 18 & 15); }      // 1-5 made up by the game, 6 and 7 what IS_ENTITY_A_MISSION_ENTITY says yes to
bool street(u64 ped, u32 id) { const int t = kind(ped); return (t >= 1 && t <= 5) || ((t == 6 || t == 7) && law(id) && !owned(ped)); }
Handle handle(u64 ped) { alignas(16) u64 o[2]{}; reinterpret_cast<void (*)(u64, u64*, int)>(u64(EwGame()) + R_HANDLE)(ped, o, 2); return {o[0], o[1]}; }      // the way GET_PED_NEARBY_PEDS does it
// Where somebody is. At +70 stand x, y, z inside a square of 32 m, at +7C which square (two i16). That is how the game adds it up itself (144DC3790, under GET_ENTITY_COORDS).
// Whether that is still true is looked at on yourself, see check(); if not, the game is asked about everybody
bool g_raw = true; int g_off = 0;
bool place(u64 ped, V3& v) {
    if (!g_raw) { Call c; const Handle h = handle(ped); return h.valid() && pp::vec(c.h(h).b(false), pp::COORDS, v); }
    struct { V3 v; int16_t x, y; } a; static_assert(sizeof a == 16); if (!sr::read(ped + 0x70, &a, 16)) return false; v = {a.v.x + a.x * 32.f, a.v.y + a.y * 32.f, a.v.z}; return pp::finite(v);
}
void check(const Handle& me, V3 at) {                        // are you where your own numbers say you are
    static const u8 A[18] = {0x56, 0x48, 0x83, 0xEC, 0x20, 0xE8, 0x86, 0x8F, 0x1C, 0xFB, 0x48, 0x85, 0xC0, 0x74, 0x1E, 0x48, 0x89, 0xC6}; static int known = -1; const u64 f = u64(EwGame()) + R_PED;
    if (known < 0) known = gm::same(R_PED, A, 18); if (!known) return;
    u64 h[2] = {me.a, me.b}; const u64 ped = reinterpret_cast<u64 (*)(u64*)>(f)(h); if (!ped) return;
    const bool was = g_raw; V3 v; g_raw = true; const bool same = place(ped, v) && pp::len(v - at) < 4; g_raw = was; if (same) { g_off = 0; g_raw = true; } else if (++g_off >= 3) g_raw = false;
}
bool look_up() {                                              // is everything here that this needs
    static const u8 A[20] = {0x48, 0x8B, 0x1D, 0xBA, 0xE1, 0xB4, 0x0A, 0x48, 0xC1, 0xE0, 0x03, 0x45, 0x31, 0xFF, 0x4C, 0x8D, 0x34, 0x80, 0, 0}, B[24] = {0x56, 0x57, 0x53, 0x48, 0x83, 0xEC, 0x20, 0xC5, 0xF8, 0x57, 0xC0, 0x44, 0x89, 0xC3, 0x48, 0x89, 0xD6, 0x48, 0x89, 0xCF, 0xC5, 0xF8, 0x11, 0x02};
    const u64 g = u64(EwGame()); if (!g || !gm::same(R_POOL, A, 18) || !gm::same(R_HANDLE, B, 24) || !gm::all(G_PARTS, G_PLACE, G_STORE, R_SEAT, R_PED)) { mlog("npcs: the game's code differs, they stay as they are"); return false; }
    for (u64 h : pp::NPC) if (!pp::has(h)) { mlog("npcs: the game has no function %016llX, they stay as they are", (unsigned long long)h); return false; }
    static const u8 L[72] = {0x89,0xC8,0x25,0x00,0x00,0x3E,0x00,0x3D,0x00,0x00,0x06,0x00,0x75,0x3A,0x81,0xE1,0xFF,0xFF,0x01,0x00,0x0F,0xAF,0x0D,0x61,0x5D,0xD6,0x05,0x48,0x8B,0x05,0x66,0x5D,0xD6,0x05,0x83,0xC1,0x12,0x0F,0xB7,0x04,0x48,0x48,0x3D,0xFF,0xFF,0x00,0x00,0x74,0x17,0x48,0x8B,0x0D,0x60,0x5D,0xD6,0x05,0x48,0x0F,0xAF,0x81,0x28,0x01,0x00,0x00,0x48,0x03,0x81,0x20,0x01,0x00,0x00,0xC3},
        L2[9] = {0x56,0x48,0x83,0xEC,0x50,0xF6,0x41,0x3C,0x01}, E[24] = {0x83,0xFA,0x3D,0x77,0x10,0x89,0xD0,0xC1,0xE8,0x05,0x8B,0x44,0x81,0x08,0x0F,0xA3,0xD0,0x0F,0x92,0xC0,0xC3,0x31,0xC0,0xC3}, O[6] = {0x8B,0x15,0x11,0xDF,0xE2,0x09},
        C[72] = {0x89,0xC8,0x25,0x00,0x00,0x3E,0x00,0x3D,0x00,0x00,0x06,0x00,0x75,0x3A,0x81,0xE1,0xFF,0xFF,0x01,0x00,0x0F,0xAF,0x0D,0x71,0x79,0xDE,0x05,0x48,0x8B,0x05,0x76,0x79,0xDE,0x05,0x83,0xC1,0x47,0x0F,0xB7,0x04,0x48,0x48,0x3D,0xFF,0xFF,0x00,0x00,0x74,0x17,0x48,0x8B,0x0D,0x70,0x79,0xDE,0x05,0x48,0x0F,0xAF,0x81,0x78,0x04,0x00,0x00,0x48,0x03,0x81,0x70,0x04,0x00,0x00,0xC3},
        C2[27] = {0x48,0x85,0xC0,0x74,0x0F,0xF6,0x40,0x10,0x20,0x74,0x09,0x48,0x8B,0x80,0x98,0x08,0x00,0x00,0xEB,0x02,0x31,0xC0,0x48,0x83,0xC4,0x28,0xC3},
        C3[56] = {0xE8,0xB3,0xC5,0xC5,0x02,0xF6,0x80,0xC0,0x03,0x00,0x00,0x04,0x75,0x12,0x89,0xF0,0x48,0x83,0xC4,0x28,0x5F,0x5E,0xC3,0x31,0xF6,0xEB,0xF3,0x40,0xB6,0x01,0xEB,0xEE,0x48,0x63,0x88,0xB8,0x03,0x00,0x00,0x48,0x85,0xC9,0x7E,0xE2,0x48,0xFF,0xC9,0x31,0xD2,0x44,0x0F,0xB7,0x84,0x90,0x52,0x03},
        K[19] = {0x48,0x85,0xC0,0x74,0x13,0x48,0x8B,0x40,0x20,0x8B,0x88,0x64,0x02,0x00,0x00,0x48,0x83,0xC4,0x38}, K2[17] = {0x85,0xC9,0x0F,0x95,0xC2,0x81,0xF9,0x76,0x06,0xA7,0xF6,0x0F,0x95,0xC0,0x20,0xD0,0xC3};
    const auto is = [](u32 at, const u8* w, size_t n) { return gm::same(at, w, u32(n)); }; g_police = is(R_LAW, L, 72) && is(R_LAW2, L2, 9); g_notes = is(R_EXT, E, 24) && is(R_OWN, O, 6) && G_OWN; if (!g_police || !g_notes) mlog("npcs: cannot tell the police (%d %d)", g_police, g_notes);
    const int off = !is(R_CAR, C, 72) ? 1 : !is(R_SEAT + 9, C2, 27) ? 2 : !R_STATE || !is(R_STATE + 5, C3 + 5, 51) ? 3 : !is(R_HUMAN, K, 19) ? 4 : !is(R_KIND, K2, 17) ? 5 : 0;      // [3]: a call comes first, VISE 1.1 and later lead it through a guard of theirs
    if (off) { mlog("npcs: the game's code differs (%d), they stay as they are", off); return false; }
    return n_dead && g_checks[0].hash;
}

// ---- who may dance
bool yes(const Handle& h, u64 n) { return Call().h(h).yes(n); }
enum { YES, DEAD, NOT_NOW };
int may(const Handle& h, u32 id, bool animal) {               // asked again and again while one dances
    if (Call().h(h).b(true).yes(n_dead)) return DEAD; if (animal) return yes(h, g_checks[0].hash) ? NOT_NOW : YES; if (seated(id) || !whole(id)) return NOT_NOW;      // [0]: knocked over
    for (const Check& c : g_checks) if (c.moving && c.hash && yes(h, c.hash)) return NOT_NOW; return YES;                               // the four that end your own emote while you slide
}
void rest(u32 id, double s) { for (Rest& r : g_rest) if (r.id == id || r.until < g_now) { r = {id, g_now + s}; return; } if (g_rest.size() < 512) g_rest.push_back({id, g_now + s}); }      // leave this one alone for a while
bool resting(u32 id) { for (const Rest& r : g_rest) if (r.id == id && r.until > g_now) return true; return false; }

// ---- on the way somewhere. Whoever comes up ahead has to be found, stopped and dancing before you are there: about three seconds of road
void travel(V3 at, double dt) {
    const V3 d = at - g_was; const float l = pp::len(d); g_was = at; if (!g_have_was || dt <= 0) { g_have_was = true; return; }
    if (l > 25) { g_vel = {}; g_scan = 0; } else g_vel = g_vel + (d * float(1 / dt) - g_vel) * float(std::min(1., dt * 4));      // put somewhere else / smoothed over a quarter of a second
    g_speed = std::min(pp::len(g_vel), 90.f); if (g_speed < 3) g_speed = 0; const float to = ENTER + std::min(g_speed * 3 - 9, AHEAD); g_reach = std::max(g_speed > 0 ? to : ENTER, std::max(ENTER, g_reach - float(dt) * 12));
}
float ahead(V3 at, V3 me) { return g_speed > 0 ? pp::dot(at - me, g_vel) / pp::len(g_vel) : 0; }      // metres in front of you, behind is minus
float worth(V3 at, V3 me) { const float d = pp::len(at - me), a = ahead(at, me); return g_speed <= 0 ? d : a < 0 ? d - a * 2 : d; }
float reach(bool cop) { return cop ? std::max(g_reach, LAW) : g_reach; }      // smaller is better: behind you counts three times
bool passed(V3 at, V3 me) { return g_speed > 6 && ahead(at, me) < -15; }

// ---- give and take
crowd::Ped cp(const One& o) { return {o.h.a, o.h.b}; }
void leave(size_t i, double pause) {
    One& o = g_on[i]; crowd::stop(cp(o)); if (pause > 0) rest(o.id, pause); if (i + 1 < g_on.size()) g_on[i] = std::move(g_on.back()); g_on.pop_back(); g_tail = 65;
}
bool said_no(One& o) { if (o.no < 0) o.no = g_now; o.retry = g_now + .15; return false; }      // no room yet, or this body will not do
void leave_all() { while (!g_on.empty()) leave(g_on.size() - 1, 0); g_queue.clear(); }
bool taken(const std::string& f) { for (const One& o : g_on) if (o.file == f) return true; return false; }
const std::string* another() {                                // an emote nobody near does right now. Those with props are left out, nobody else gets the props
    if (g_files_of != g_list_gen) { std::lock_guard<std::mutex> l(g_mu); g_files.clear(); for (const Emote& e : g_list) if (!pp::exists(e.file.substr(0, e.file.rfind('.')))) g_files.push_back(e.file); g_files_of = g_list_gen; }
    if (g_files.empty()) return nullptr; const std::string* f = nullptr; for (int i = 0; i < 40; ++i) { f = &g_files[rnd(u32(g_files.size()))]; if (!taken(*f)) break; } return f;
}
void give(One& o) {                                           // the right dance for this one, now
    const bool copy = (o.animal ? g_animal_copy : g_npc_copy) && g_playing; if (copy ? o.copy && o.file == g_file : !o.copy && !o.file.empty() && g_now < o.next) return;
    if (g_now < o.retry) return;
    if (copy) { if (crowd::follow(cp(o), g_file.c_str(), &g_clock)) { o.copy = true; o.file = g_file; o.lost = 0; o.no = -1; } else said_no(o); return; }
    if (!(o.animal ? g_animal_random : g_npc_random)) return; const std::string* f = another(); if (!f) return; 
    if (!crowd::play(cp(o), f->c_str(), float(rnd(400)) * .01f, float(g_speed_pct) * .01f)) { said_no(o); return; }
    o.copy = false; o.file = *f; o.next = g_now + 12 + rnd(180) * .1; o.lost = 0; o.no = -1;
}
bool g_kinds[2];                                                // people, animals: is a switch of theirs on that counts now
int count(bool animal) { int n = 0; for (const One& o : g_on) n += o.animal == animal; return n; }
bool full(bool animal) { return count(animal) >= MOST[animal] || int(g_on.size()) >= crowd::capacity(); }
void watch(size_t i, const Pool& p, V3 me, double dt) {       // one of those who dance
    One& o = g_on[i]; const u64 ped = ped_of(p, o.id); V3 at; if (!g_kinds[o.animal] || !ped || !place(ped, at)) return leave(i, 0); if (reacts(o.id)) return leave(i, 1);
    const float far_ = pp::len(at - me); if (far_ > reach(o.cop) + SLACK || (passed(at, me) && (far_ > ENTER || count(o.animal) >= MOST[o.animal] - 4)) || !street(ped, o.id)) return leave(i, 1);
    const u32 turn = 3 + u32(g_on.size()) / 12; if ((g_step + i) % turn) return give(o);
    if (may(o.h, o.id, o.animal)) return leave(i, .1);        // knocked over, in a car and so on: when that is over they dance again
    if (!o.file.empty() && !crowd::playing(cp(o))) { if ((o.lost += dt * turn) > .3) { o.file.clear(); o.copy = false; o.lost = 0; } } else o.lost = 0;      // the clip would not play: another one
    if (o.no >= 0 && g_now - o.no > 1.5) return leave(i, 300);
    give(o);
}
void scan(const Pool& p, V3 me) {                             // everybody the game has, nearest first. Memory only (while check() is content), a few microseconds
    g_queue.clear(); static std::vector<u32> gen; gen.resize(p.n); if (!sr::read(p.gen, gen.data(), p.n * 4ull)) return;
    for (u32 k = 0; k < p.n; ++k) {
        u32 id; const u64 a = ped_at(p, k, gen[k], id); V3 at; if (!a || !kind(a)) continue; const bool animal = beast(a); if (!g_kinds[animal] || !street(a, id) || !place(a, at)) continue;
        const float d = pp::len(at - me); if (d >= std::max(g_reach, LAW)) continue; const bool cop = !animal && law(id); if (d >= reach(cop) || passed(at, me) || resting(id) || reacts(id) || (!animal && (!whole(id) || seated(id)))) continue;
        g_queue.push_back({id, worth(at, me) * (cop ? .5f : 1.f), animal, cop});
    }
    std::sort(g_queue.begin(), g_queue.end(), [](const Cand& a, const Cand& b) { return a.d > b.d; });      // taken from the back
}
void take(const Pool& p, V3 me) {                             // the next few of them
    bool no[2] = {};                                          // no place any more for these
    for (int n = 0; n < 6 && !g_queue.empty();) {
        const Cand c = g_queue.back(); g_queue.pop_back(); bool on = no[c.animal]; for (const One& o : g_on) on = on || o.id == c.id; if (on) continue;
        const u64 a = ped_of(p, c.id); if (!a) continue; One o; o.id = c.id; o.animal = c.animal; o.cop = c.cop; size_t f = g_on.size();
        if (full(c.animal)) {                                 // only somebody much nearer gets a place, that of the one farthest off. The police count as twice as near
            float d = -1; for (size_t i = 0; i < g_on.size(); ++i) { const One& x = g_on[i]; if (x.animal != c.animal) continue; V3 at; const u64 b = ped_of(p, x.id); const float w = b && place(b, at) ? worth(at, me) * (x.cop ? .5f : 1.f) : 1e9f; if (w > d) { d = w; f = i; } }
            if (f == g_on.size() || d < c.d + 10) { no[c.animal] = true; continue; }
        }
        ++n; o.h = handle(a); if (!o.h.valid() || (!c.animal && yes(o.h, PLAYER))) { rest(c.id, 5); continue; } if (const int no_ = may(o.h, c.id, c.animal)) { rest(c.id, no_ == DEAD ? 3 : .1); continue; }
        if (f < g_on.size()) leave(f, 5); g_on.push_back(std::move(o)); give(g_on.back());      // at once
    }
}

void frame(double dt) { if (g_engine && (!g_on.empty() || g_tail > 0)) { if (g_on.empty()) g_tail -= dt; crowd::frame(dt); } }      // a minute longer than anybody dances: crowd.inc blends out, steps out of the game and gives its clips back
void tick(double dt) {
    g_kinds[0] = g_npc_random || (g_npc_copy && g_playing); g_kinds[1] = g_animal_random || (g_animal_copy && g_playing); const bool want = g_kinds[0] || g_kinds[1]; if (!want && !g_active) return;      // nearly always: done
    if (g_ok < 0) g_ok = look_up(); if (!g_ok) return; if (mm::paused()) { if (!g_on.empty()) frame(0); return; } dt = std::min(std::max(dt, 0.), .25); g_now += dt; ++g_step; g_active = true;
    if (!want && g_on.empty()) { frame(dt); trying(false); if (!g_engine || g_tail <= 0) g_active = false; return; }      // what is left to do after the last one
    Pool p; const bool have = pool(p); Call c; Handle me; if (c.run(n_ped) && c.c.return_count >= 2) me = {c.c.returns[0], c.c.returns[1]}; V3 at; Call c2;
    bool off = !want || !have || !me.valid() || me.a != g_me.a || me.b != g_me.b || !pp::vec(c2.h(me).b(false), pp::COORDS, at); g_me = me;
    static bool dark = false; if (!(g_step & 3)) dark = (pp::c_scene && Call().yes(pp::SCENE)) || (pp::c_dark && Call().yes(pp::DARK));      // a cutscene or a black screen
    if (off || dark) { g_have_was = false; g_vel = {}; g_speed = 0; g_reach = ENTER; leave_all(); frame(dt); return; }
    if (g_engine && !crowd::ready()) { g_engine = false; leave_all(); mlog("npcs: the animation player does not take them any more"); }
    if (!g_engine) {
        if (g_now < g_ask) return; if (g_asked < 0) g_asked = g_now;
        crowd::start(EwGame(), reinterpret_cast<crowd::HostHook>(reinterpret_cast<void*>(GetProcAddress(one::host(), "EmoteHost_Hook"))), [](const char* t) { mlog("%s", t); });
        if (!crowd::ready() || crowd::capacity() < 1) { if (g_now - g_asked > 20) { g_ask = g_now + 2; if (!g_told) { g_told = true; trying(false); mlog("npcs: the animation player does not take them yet"); } } return; }
        g_engine = true; g_ready_at = g_now; trying(true); mlog("npcs: up to %d can dance", crowd::capacity());
    }
    travel(at, dt);
    if (g_playing) { if (g_clock_of != g_file) { g_clock_of = g_file; g_clock = 0; } const float t = pp::clip_time(); if (t >= 0) g_clock = t; }
    for (size_t i = g_on.size(); i-- > 0;) watch(i, p, at, dt);
    if (g_now >= g_scan) { g_scan = g_now + .1; check(me, at); scan(p, at); } if (!g_queue.empty()) take(p, at);
    if (g_trying && g_danced <= 0 && g_now - g_ready_at > 5) trying(false);      // nobody has danced yet, so nothing can go wrong because of it: no reason to call it a crash if the game is closed now
    if (!g_on.empty() && !g_fine) { bool any = false; for (const One& o : g_on) any = any || !o.file.empty(); if (any) { trying(true); if ((g_danced += dt) > 3) { g_fine = true; trying(false); } } }
    frame(dt);
}
void stop() { crowd::shutdown(); trying(false); g_on.clear(); }
}
