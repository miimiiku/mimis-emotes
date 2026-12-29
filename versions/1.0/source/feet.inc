// feet.inc: the ground under the figures of an emote. Same idea as the character's own feet: every foot asks for the ground below it.
// The game's function looks straight down from a point and gives height and slope of the first ground it meets, so it is asked from knee height above the
// ground we expect there (the ground under the character, carried on with its slope): nobody ends up on a car roof or an awning, or a floor too low.
// Heights are the world's, not measured from the character's middle, so it does not matter how the character stands or crouches.
struct Foot { int fig = 0; size_t obj = 0; bool have = false, any = false; int miss = 0; V3 at, last; float dx = 0, dy = 0, err = 0, z = 0; int old = 0;
    bool known() const { return have && !miss && std::fabs(last.x - at.x) + std::fabs(last.y - at.y) < (std::fabs(dx) + std::fabs(dy) < .03f ? .25f : .1f); } };      // the last answer still counts here. at: where the last answer was; dx, dy: slope there; err: what is left of a step, runs out
struct Plane { V3 at; float dx = 0, dy = 0; bool have = false; };
std::vector<Foot> g_feet; Plane g_plane; float g_stood = 0; int g_ask = 0, g_asked = 0, g_found = 0, g_high = 0; bool g_told = false;
const float KNEE = .45f, DEEP = 1.25f, FAR_UP = 1.35f;
float on(const Plane& p, V3 q) { const float x = (q.x - p.at.x) * p.dx + (q.y - p.at.y) * p.dy; return p.at.z + std::fmax(-2.f, std::fmin(2.f, x)); }
bool probe(V3 q, float from, float& z, V3& n) {
    alignas(16) float o[4]{}, up[4]{}; Call c; if (!c_ground || !c.u(two(q.x, q.y)).u(two(from, 0)).u(u64(o)).u(u64(up)).run(GROUND) || !(c.c.returns[0] & 1) || !std::isfinite(o[0])) return false;
    z = o[0]; n = {up[0], up[1], up[2]}; const float l = len(n); if (!std::isfinite(l) || l < .5f || l > 1.5f || n.z / l < .4f) n = {0, 0, 1}; else n = n * (1 / l); return true;      // no use for a wall's or an empty slope
}
void slope(V3 n, float& dx, float& dy) { dx = std::fmax(-.7f, std::fmin(.7f, -n.x / n.z)); dy = std::fmax(-.7f, std::fmin(.7f, -n.y / n.z)); }
void feet_begin() {                                           // which objects are feet: see ground.py. A file without that: one spot per figure
    g_feet.clear(); g_plane = {}; g_ask = g_asked = g_found = g_high = 0; g_told = false; std::vector<char> own(MAX_FIG, 0);
    for (size_t i = 0; i < objs().size(); ++i) if (objs()[i].fig >= 0 && objs()[i].kind) { Foot f; f.fig = objs()[i].fig; f.obj = i; g_feet.push_back(f); own[f.fig] = 1; }
    for (size_t i = 0; i < objs().size(); ++i) if (objs()[i].fig >= 0 && !own[objs()[i].fig]) { Foot f; f.fig = objs()[i].fig; f.obj = i; g_feet.push_back(f); own[f.fig] = 1; }
}
void plane_now(V3 at, float under) {                          // the ground the character stands on. at: its middle, under: where its ground should be. In the air or without an answer the last one stays, moved along
    static int wait = 0; if (g_plane.have && --wait > 0 && std::fabs(at.x - g_plane.at.x) + std::fabs(at.y - g_plane.at.y) < .02f && std::fabs(at.z - g_stood) < .01f) return; wait = 8; g_stood = at.z;      // stands still: every 8th tick will do
    float z; V3 n; if (probe(at, at.z, z, n) && z > at.z - 2.f) { g_plane.at = {at.x, at.y, z}; slope(n, g_plane.dx, g_plane.dy); g_plane.have = true; return; }
    const bool near_ = g_plane.have && std::fabs(g_plane.at.z - under) < DEEP; const float keep = near_ ? on(g_plane, at) : under; g_plane.at = {at.x, at.y, keep}; if (!near_) g_plane.dx = g_plane.dy = 0; g_plane.have = true;
}
float foot_z(const Foot& f, V3 q) {                           // ground under q as far as this foot knows
    const float p = on(g_plane, q); if (!f.have) return p; const float d = std::hypot(q.x - f.at.x, q.y - f.at.y); if (d > 1.5f) return p;      // too far from the last answer
    return f.at.z + f.dx * (q.x - f.at.x) + f.dy * (q.y - f.at.y);
}
void foot_ask(Foot& f) {
    const V3 q = f.last; const float want = on(g_plane, q); float z = 0; V3 n; ++g_asked; bool ok = probe(q, want + KNEE, z, n) && z > want - DEEP;
    if (!ok && probe(q, want + FAR_UP, z, n) && n.z > .8f && z > want + KNEE - .05f) { ok = true; ++g_high; }      // our start was already under a rising ground
    if (!ok) { if (++f.miss > 6) f.have = false; if (f.any) f.err += f.z - (foot_z(f, q) + f.err); return; }
    ++g_found; f.miss = 0; f.at = {q.x, q.y, z}; slope(n, f.dx, f.dy); f.have = true; if (!f.any) { f.any = true; f.err = 0; } else f.err = std::fmax(-.6f, std::fmin(.6f, f.z - z));      // the first answer counts at once, later ones without a jump
}
// after where the feet are is known (Foot::last): ground of every foot for this tick, then of every figure's body
void feet_tick(double dt, float* body, float* foot) {
    const float k = std::exp(-float(std::fmin(dt, .1)) / .09f); const int n = int(g_feet.size()); if (!n) return;
    for (Foot& f : g_feet) { f.err *= k; f.z = foot_z(f, f.last) + f.err; }
    bool fresh = false; for (Foot& f : g_feet) fresh = fresh || !f.any && !f.miss; const int asks = fresh ? n : std::min(n, 6);
    int done = 0; for (int i = 0; i < n && done < asks; ++i) { Foot& f = g_feet[size_t(g_ask++ % n)]; if (f.known() && ++f.old < 40) continue; f.old = 0; ++done; foot_ask(f); f.z = foot_z(f, f.last) + f.err; }
    for (u32 g = 0; g < MAX_FIG; ++g) { float lo = 1e9f, hi = -1e9f, s = 0; int c = 0; for (const Foot& f : g_feet) if (f.fig == int(g)) { lo = std::fmin(lo, f.z); hi = std::fmax(hi, f.z); s += f.z; ++c; }
        if (!c) continue; const float mid = hi - lo > .2f ? hi - .1f : s / float(c); body[g] = mid;                                                                    // one foot over an edge: the higher one carries
        for (size_t i = 0; i < g_feet.size(); ++i) if (g_feet[i].fig == int(g)) foot[i] = std::fmax(mid - .1f, std::fmin(mid + .1f, g_feet[i].z)); }                        // a leg goes 10 cm up or down against its body, not further
}
void feet_tell() {                                            // once an emote
    g_told = true; if (g_feet.empty()) return; std::string t; char b[60]; for (const Foot& f : g_feet) { snprintf(b, sizeof b, " %d:%s%+.2f", f.fig, f.have ? "" : "?", f.z - on(g_plane, f.last)); t += b; if (t.size() > 260) break; }
    mlog("ground: %.2f under the character, slope %.2f %.2f, %d of %d questions answered (%d from higher up), feet against that slope:%s", g_plane.at.z, g_plane.dx, g_plane.dy, g_found, g_asked, g_high, t.c_str());
}
