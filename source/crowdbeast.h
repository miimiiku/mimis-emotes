// crowdbeast.h: our clips on bodies that are not people. Included by crowdcore.h, inside namespace crowd. No Windows and no game in here.
// The game names the bones of all its creatures from one list (its own tables at +31838D5 and +42C0AD4): root, pelvis, spine_root, spine0-19, neck0-9, head, tail0-19, and left and right scapula, clavicle,
// upperarm, forearm, hand, thigh, calf, foot. So the parts are looked up by name first; what is missing is worked out from the tree of bones and the rest pose.
//   legs            it stands up on them (the hind ones), straight, front legs or wings are its arms, the head goes on looking ahead
//   arms            the end of the limb is the hand (paw, hoof, wing tip, end of a fin). It goes where the dancer's hand goes. The shoulder hardly moves and the upper arm, which is inside the body on
//                   most animals, only so far that the skin of the chest is not torn along; the elbow does the rest
//   no legs         fish and the like: it stays as it lies, trunk, tail and fins do what a dancer's trunk, legs and arms would do. A snake lifts its front half
//   nothing at all  the whole body turns and bounces
// Bones we have nothing for (ears, jaw, toes, feathers, the tail of one that stands) are not touched. Only turns, and the place of the root: nothing is stretched.
struct Beast {
    int kind = 0, named = 0; bool legs = false, arms = false, snake = false; Q4 yaw, up; float size = 0, trunk = 0, low = 0;      // kind 1 all by name, 2 partly worked out, 3 the whole body only. yaw: rest pose to facing +y; up: trunk to upright
    std::vector<int> spine, neck, tail; int root = -1, head = -1, arm[2][4], leg[2][3];                                       // spine[0] is the pelvis; root: skel_spine_root; arm: clavicle or scapula, upper, fore, and the hand: the last joint before the tip. [0] is the left one
};
inline Q4 more(Q4 q, float k, float most) { if (q.w < 0) q = {-q.x, -q.y, -q.z, -q.w}; const float s = std::sqrt(q.x * q.x + q.y * q.y + q.z * q.z); if (s < 1e-5f) return q; float a = std::atan2(s, q.w) * k; if (a > most / 2) a = most / 2; const float f = std::sin(a) / s; return {q.x * f, q.y * f, q.z * f, std::cos(a)}; }      // the same turn, k times as far
inline V3 unit(V3 v) { const float l = len(v); return l > 1e-6f ? v * (1 / l) : V3{0, 0, 1}; }
inline Q4 swing(V3 a, V3 b) { return dot(a, b) < -.999f ? Q4{1, 0, 0, 0} : arc(a, b); }

inline bool beast_of(const std::vector<Q4>& rq, const std::vector<Q4>& gq, const std::vector<V3>& gp, const std::vector<int>& par, const std::vector<uint32_t>& hash, Beast& o) {
    const int n = int(par.size()); o = Beast(); for (auto& a : o.arm) for (int& x : a) x = -1; for (auto& a : o.leg) for (int& x : a) x = -1; if (n < 1) return false;
    const auto find = [&](uint32_t h) { for (int i = 0; i < n; ++i) if (hash[i] == h) return i; return -1; };
    const auto row = [&](const char* w, int k, std::vector<int>& to) { for (int i = 0; i < k; ++i) { char b[24]; int m = 0; for (const char* s = w; *s; ++s) b[m++] = *s; if (i > 9) b[m++] = char('0' + i / 10); b[m++] = char('0' + i % 10); b[m] = 0; const int f = find(H(b)); if (f > 0) to.push_back(f), ++o.named; } };
    const auto one = [&](uint32_t h) { const int f = find(h); if (f > 0) ++o.named; return f > 0 ? f : -1; };
    V3 lo = gp[0], hi = gp[0]; for (const V3& p : gp) { lo = {std::fmin(lo.x, p.x), std::fmin(lo.y, p.y), std::fmin(lo.z, p.z)}; hi = {std::fmax(hi.x, p.x), std::fmax(hi.y, p.y), std::fmax(hi.z, p.z)}; } o.size = len(hi - lo); o.low = lo.z; if (!(o.size > 1e-4f)) { o.kind = 3; return true; }
    std::vector<std::vector<int>> kids(n); for (int i = 0; i < n; ++i) if (par[i] >= 0) kids[par[i]].push_back(i);
    const auto below = [&](int i, int top) { for (int k = 0; i >= 0 && k <= n; ++k, i = par[i]) if (i == top) return true; return false; };
    std::vector<float> reach(n, 0); std::vector<int> next(n, -1); for (int pass = 0; pass < n; ++pass) { bool again = false; for (int i = 0; i < n; ++i) if (par[i] >= 0) { const float r = reach[i] + len(gp[i] - gp[par[i]]); if (r > reach[par[i]] + 1e-6f) { reach[par[i]] = r; next[par[i]] = i; again = true; } } if (!again) break; }      // how far the longest line of bones under each goes, and by which child

    // ---- by name
    const int pel = one(H("skel_pelvis")); o.head = one(H("skel_head")); o.root = one(H("skel_spine_root")); if (pel > 0) o.spine.push_back(pel); row("skel_spine", 20, o.spine); row("skel_neck", 10, o.neck); row("skel_tail", 20, o.tail);
    const bool named_head = o.head > 0; static const uint32_t A[2][5] = {{H("skel_l_clavicle"), H("skel_l_upperarm"), H("skel_l_forearm"), H("skel_l_hand"), H("skel_l_scapula")}, {H("skel_r_clavicle"), H("skel_r_upperarm"), H("skel_r_forearm"), H("skel_r_hand"), H("skel_r_scapula")}}, L[2][3] = {{H("skel_l_thigh"), H("skel_l_calf"), H("skel_l_foot")}, {H("skel_r_thigh"), H("skel_r_calf"), H("skel_r_foot")}};
    for (int s = 0; s < 2; ++s) { for (int k = 0; k < 4; ++k) o.arm[s][k] = one(A[s][k]); if (o.arm[s][0] < 0) o.arm[s][0] = one(A[s][4]); for (int k = 0; k < 3; ++k) o.leg[s][k] = one(L[s][k]); }
    V3 left; if (o.leg[0][0] > 0 && o.leg[1][0] > 0) left = gp[o.leg[0][0]] - gp[o.leg[1][0]]; else if (o.arm[0][1] > 0 && o.arm[1][1] > 0) left = gp[o.arm[0][1]] - gp[o.arm[1][1]];
    const auto both = [](int (&a)[2][4]) { return a[0][1] > 0 && a[1][1] > 0; }; o.arms = both(o.arm); o.legs = o.leg[0][0] > 0 && o.leg[1][0] > 0 && o.leg[0][1] > 0 && o.leg[1][1] > 0;
    o.kind = 1; const float ahead = rot(rq[0], V3{0, 1, 0}).y >= 0 ? 1.f : -1.f;                                               // the game moves everybody with the root facing +y, so this is where a body without names looks

    // ---- the trunk by its shape: bones in the middle, from the hindmost to the foremost
    const float thin = .012f * o.size + .001f; std::vector<char> mid(n, 0); for (int pass = 0; pass < n; ++pass) { bool again = false; for (int i = 0; i < n; ++i) if (!mid[i] && std::fabs(gp[i].x - gp[0].x) < thin && (par[i] < 0 || mid[par[i]])) mid[i] = 1, again = true; if (!again) break; }
    const auto line = [&](int a, int b) { std::vector<int> up, down; for (int i = a, k = 0; i >= 0 && k <= n; i = par[i], ++k) { up.push_back(i); if (below(b, i)) break; } const int top = up.back(); for (int i = b, k = 0; i != top && i >= 0 && k <= n; i = par[i], ++k) down.push_back(i); up.insert(up.end(), down.rbegin(), down.rend()); return up; };      // from a up to where they meet and down to b
    if (o.spine.size() < 2) {
        if (!o.spine.empty() && o.head > 0) { std::vector<int> w = line(o.spine[0], o.head); w.pop_back(); for (size_t i = 1; i < w.size(); ++i) if (w[i] > 0 && std::find(o.neck.begin(), o.neck.end(), w[i]) == o.neck.end()) o.spine.push_back(w[i]); o.kind = 2; }
        if (o.spine.size() < 2) {
            int f = -1, b = -1; for (int i = 0; i < n; ++i) if (mid[i]) { if (f < 0 || gp[i].y * ahead > gp[f].y * ahead + 1e-5f) f = i; if (b < 0 || gp[i].y * ahead < gp[b].y * ahead - 1e-5f) b = i; }
            if (o.head > 0) f = o.head; std::vector<int> w; if (f >= 0 && b >= 0 && f != b) w = line(b, f); w.erase(std::remove(w.begin(), w.end(), 0), w.end()); o.kind = 2;
            if (w.size() < 2) { o.kind = 3; o.yaw = ahead < 0 ? Q4{0, 0, 1, 0} : Q4(); return true; }
            size_t c = 0; float best = 1e9f; const float half = (gp[w.front()].y + gp[w.back()].y) / 2; for (size_t i = 0; i < w.size(); ++i) { const float d = std::fabs(gp[w[i]].y - half); if (d < best) best = d, c = i; }      // the middle one is taken for the pelvis until legs say something else
            if (o.tail.empty()) for (size_t i = c; i-- > 0;) o.tail.push_back(w[i]); if (o.spine.empty()) o.spine.assign(w.begin() + c, w.end()); if (o.head < 0 && o.spine.size() > 2) o.head = o.spine.back(); if (o.head > 0 && o.spine.back() == o.head) o.spine.pop_back();
        }
    }
    if (o.spine.empty()) { o.kind = 3; o.yaw = ahead < 0 ? Q4{0, 0, 1, 0} : Q4(); return true; }

    // ---- limbs by their shape: lines of bones that leave the trunk on both sides alike
    const auto front = [&] { return gp[o.head > 0 ? o.head : !o.neck.empty() ? o.neck[0] : o.spine.back()]; }; V3 dir = front() - gp[o.spine[0]]; const bool flat = std::fabs(dir.y) > .5f * len(dir); const float face = flat ? dir.y > 0 ? 1.f : -1.f : left.x != 0 ? left.x < 0 ? 1.f : -1.f : ahead;
    if (!o.arms || !o.legs) {
        struct Pair { int a, b; float l, y, drop, end; }; std::vector<Pair> P; std::vector<char> used(n, 0); for (auto& a : o.arm) for (int x : a) if (x > 0) used[x] = 1; for (auto& a : o.leg) for (int x : a) if (x > 0) used[x] = 1;
        const auto taken = [&](int i) { for (int k = i; k >= 0; k = next[k]) if (used[k]) return true; return false; }; const auto tip = [&](int i) { while (next[i] >= 0) i = next[i]; return gp[i]; };
        for (int i = 1; i < n; ++i) {
            if (mid[i] || par[i] < 0 || !mid[par[i]] || gp[i].x >= gp[0].x || (o.head > 0 && below(par[i], o.head)) || taken(i)) continue;      // ears, eyes and jaws are no limbs
            for (int j : kids[par[i]]) { if (j == i || mid[j] || taken(j)) continue; const V3 d{gp[i].x + gp[j].x - 2 * gp[0].x, gp[i].y - gp[j].y, gp[i].z - gp[j].z}; if (len(d) > .04f * o.size || std::fabs(reach[i] - reach[j]) > .1f * (reach[i] + reach[j]) + .005f * o.size) continue;
                const float l = reach[i] + (reach[i] < 1e-4f ? len(gp[i] - gp[par[i]]) : 0); if (l < .04f * o.size) continue; P.push_back({i, j, l, (gp[i].y - gp[0].y) * face, (gp[i].z - tip(i).z) / (reach[i] + 1e-6f), tip(i).z}); break; }
        }
        const auto chain = [&](int i, int* to, int k) { for (; i >= 0 && k-- > 0; i = next[i]) *to++ = i; };
        const auto as_leg = [&](const Pair& p) { chain(p.a, o.leg[0], 3); chain(p.b, o.leg[1], 3); o.legs = o.leg[0][1] > 0 && o.leg[1][1] > 0; if (!o.legs) for (auto& a : o.leg) for (int& x : a) x = -1; };
        const auto as_arm = [&](const Pair& p) { int s = 0; int m = 0; for (int i = p.a; i >= 0; i = next[i]) ++m; const int k = next[p.a]; const bool collar = m > 4 || (m > 2 && (len(gp[k] - gp[p.a]) < .5f * len(gp[next[k]] - gp[k]) || (m > 3 && std::fabs(gp[p.a].x - gp[0].x) < .7f * std::fabs(gp[k].x - gp[0].x))));      // five joints and more, or one close to the middle first: that is the shoulder blade
            for (int i : {p.a, p.b}) { o.arm[s][0] = collar ? i : -1; o.arm[s][1] = collar ? next[i] : i; o.arm[s][2] = o.arm[s][3] = -1; ++s; } o.arms = o.arm[0][1] > 0 && o.arm[1][1] > 0; };
        const float rear = gp[o.spine[0]].y * face, middle = (rear + front().y * face) / 2; std::vector<Pair> down, side; const auto spread = [&](const Pair& p) { return p.drop > .25f && p.end < lo.z + .1f * o.size; }; const bool crawls = std::count_if(P.begin(), P.end(), spread) > 1;      // an insect's go out to the side first
        for (auto& p : P) (p.l > .1f * o.size && (p.drop > .55f || (crawls && spread(p))) ? down : side).push_back(p);
        std::sort(down.begin(), down.end(), [](const Pair& x, const Pair& y) { return x.y < y.y; }); std::sort(side.begin(), side.end(), [](const Pair& x, const Pair& y) { return x.l > y.l; });
        if (!o.legs && !down.empty() && (down.size() > 1 || !side.empty() || down[0].y + gp[0].y * face < middle || down[0].l > .3f * o.size)) { as_leg(down[0]); if (o.legs) { down.erase(down.begin()); o.kind = 2; } }
        if (!o.arms) { if (!down.empty()) as_arm(down.back()); else if (!side.empty()) as_arm(side[0]); if (o.arms) o.kind = 2; }
    }
    // ---- the hand is the end of the limb, the elbow the joint about half way. The other side gets the same joints, looked up by their place
    if (o.arms) {
        const auto twin = [&](int i, int top) { int at = -1; float best = .06f * o.size; const V3 w{2 * gp[0].x - gp[i].x, gp[i].y, gp[i].z}; for (int k = 0; k < n; ++k) if (below(k, top)) if (const float d = len(gp[k] - w); d < best) best = d, at = k; return at; };
        const auto joints = [&](int s) {
            int* a = o.arm[s]; const int top = a[1]; int from = top; if (a[2] > 0 && a[2] != top && below(a[2], top)) from = a[2]; else a[2] = -1; if (a[3] > 0 && a[3] != from && below(a[3], from)) from = a[3];
            int tip = -1; float far_ = -1; for (int f = 0; f < 5; ++f) for (int k = 0; k < 4; ++k) {      // a finger with a name is surer than the longest line of bones, which may be a feather
                char b[] = "skel_l_finger00"; if (s) b[5] = 'r'; b[13] = char('0' + f); b[14] = char('0' + k); const int i = find(H(b)); if (i < 0 || i == from || !below(i, from)) continue; float l = 0; for (int j = i; j != from; j = par[j]) l += len(gp[j] - gp[par[j]]); if (l > far_ + 1e-4f) far_ = l, tip = i; }
            if (tip < 0) for (tip = from; next[tip] >= 0;) tip = next[tip];
            std::vector<int> w; for (int i = tip; i != top; i = par[i]) w.push_back(i); w.push_back(top); std::reverse(w.begin(), w.end()); const int m = int(w.size()); if (m < 2) { a[2] = a[3] = -1; return; }
            std::vector<float> l(m, 0); for (int i = 1; i < m; ++i) l[i] = l[i - 1] + len(gp[w[i]] - gp[w[i - 1]]); int h = m - 1; while (h > 2 && l[m - 1] - l[h] < .03f * l[m - 1] && l[m - 1] - l[h - 1] < .1f * l[m - 1]) --h;      // not the last claw if the joint before it is as good as there
            int e = -1; for (int i = 1; i < h; ++i) if (w[i] == a[2] && l[i] > .15f * l[h] && l[i] < .85f * l[h]) e = i; if (e < 0) { float best = .4f * l[h]; for (int i = 1; i < h; ++i) if (const float d = std::fabs(l[i] - .5f * l[h]); d < best) best = d, e = i; }
            a[2] = e > 0 ? w[e] : -1; a[3] = w[h];
        };
        joints(0); int e = o.arm[0][2] > 0 ? twin(o.arm[0][2], o.arm[1][1]) : -1, h = o.arm[0][3] > 0 ? twin(o.arm[0][3], o.arm[1][1]) : -1;
        if (h > 0 && h != o.arm[1][1] && (o.arm[0][2] < 0 || (e > 0 && e != h && e != o.arm[1][1] && below(h, e)))) o.arm[1][2] = e, o.arm[1][3] = h; else joints(1);
        if (o.arm[0][3] < 0 && o.arm[1][3] < 0) { for (auto& a : o.arm) a[3] = a[1]; }      // a fin of one bone is all hand
    }

    if (o.legs && o.kind == 2 && pel < 0) {                     // the pelvis is where the legs are
        const int at = par[o.leg[0][0]]; const auto i = std::find(o.spine.begin(), o.spine.end(), at); if (i != o.spine.end() && o.spine.end() - i > 1) o.spine.erase(o.spine.begin(), i);
        else { const auto t = std::find(o.tail.begin(), o.tail.end(), at); if (t != o.tail.end()) { std::vector<int> w(o.tail.begin(), t + 1); std::reverse(w.begin(), w.end()); o.spine.insert(o.spine.begin(), w.begin(), w.end()); o.tail.erase(o.tail.begin(), t + 1); } }
    }

    if (o.arms && o.neck.empty() && o.kind == 2) {              // what comes after the shoulders is the neck, and the head is where it branches (ears, jaw)
        const int top = o.arm[0][0] > 0 ? o.arm[0][0] : o.arm[0][1]; const auto i = std::find(o.spine.begin(), o.spine.end(), par[top]);
        if (i != o.spine.end() && i - o.spine.begin() > 0) { o.neck.assign(i + 1, o.spine.end()); o.spine.erase(i + 1, o.spine.end()); }
        if (!named_head) for (size_t k = o.neck.size(); k-- > 0;) if (kids[o.neck[k]].size() > 2) { o.head = o.neck[k]; o.neck.resize(k); break; }
    }

    // ---- which way it looks, how it lies
    dir = (o.neck.empty() && o.spine.size() > 1 ? gp[o.spine.back()] : !o.neck.empty() ? gp[o.neck[0]] : front()) - gp[o.spine[0]]; if (len(dir) < .02f * o.size) dir = front() - gp[o.spine[0]]; o.trunk = std::fmax(len(dir), .05f * o.size);
    V3 f = std::hypot(dir.x, dir.y) > .5f * len(dir) ? V3{dir.x, dir.y, 0} : len(left) > 1e-4f ? cross(left, {0, 0, 1}) : V3{0, ahead, 0}; f.z = 0; f = unit(f); if (std::fabs(f.x) < .35f) f = {0, f.y > 0 ? 1.f : -1.f, 0};
    o.yaw = f.y < -.999f ? Q4{0, 0, 1, 0} : norm({0, 0, f.x, 1 + f.y});      // f to +y
    V3 u = rot(o.yaw, dir); u.x = 0; o.up = swing(unit(u), {0, 0, 1});
    const auto x = [&](int i) { return rot(o.yaw, gp[i]).x; }; if (o.arms && x(o.arm[0][1]) > x(o.arm[1][1])) std::swap(o.arm[0], o.arm[1]); if (o.legs && x(o.leg[0][0]) > x(o.leg[1][0])) std::swap(o.leg[0], o.leg[1]);      // left is what stands on the left
    if (o.legs) { float l = 0; o.low = 1e9f; for (auto& a : o.leg) { l += len(gp[a[1]] - gp[a[0]]) + (a[2] > 0 ? len(gp[a[2]] - gp[a[1]]) : reach[a[1]]); for (int i = 0; i < n; ++i) if (below(i, a[0])) o.low = std::fmin(o.low, gp[i].z); } if (l / 2 < .06f * o.trunk) o.legs = false; }      // a seal's do not carry it
    o.snake = !o.legs && !o.arms && o.spine.size() + o.neck.size() + o.tail.size() >= 12;
    return true;
}

// ---- one clip on such a body
const int BEASTB = 96;
struct BeastFit {
    enum { REST, TURN, TRUNK, TAIL, COLLAR, UPPER, FORE, HAND };   // REST: goes along with its parent; TURN: the clip's turn; TRUNK: the same, further when the body lies; TAIL: the legs' part of a body without legs; the others: an arm, see reach()
    int n = 0, pel = 0, spine = -1, tail = -1, foot[2] = {-1, -1}, cpel = -1, cleg[4] = {-1, -1, -1, -1}; int bone[BEASTB], up[BEASTB]; uint8_t type[BEASTB]; int16_t a[BEASTB], b[BEASTB]; float u[BEASTB]; Q4 rest[BEASTB], glob0, fix[BEASTB], out[BEASTB]; V3 place[BEASTB], home, dSpine, dTail, sole[2], toe[2], legs0; Q4 trunk, lie;
    float ratio = 1, most = 1, lift = 0, floor = 0, gain = 1; bool stands = false, whole = false, swings = false; const char* why = "";
    bool no(const char* w) { why = w; return false; }
    struct Now { Q4 g[BEASTB]; V3 p[BEASTB]; float low; };
    struct Arm { int upper = -1, chest = -1, collar = -1, u = -1, f = -1, h = -1; V3 du, df, hinge; float lu = 0, lf = 0; } arm[2];      // place of the shoulder; the clip's bones; the way to the elbow and from there to the hand, each in its own bone's terms, and how far
    static float held(float a, float free, float most) { const float x = a / 3.14159f; if (x > .72f) return most * (1 - x) / .28f; return a <= free ? a : free + (most - free) * (1 - std::exp(-(a - free) / (most - free))); }      // straight up to free, then ever less, never past most. Towards a half turn it goes back to nothing, since there left and right are the same
    static Q4 aim(V3 is, V3 to, float free, float most) { const float c = std::fmax(-1.f, std::fmin(1.f, dot(is, to))), a = std::acos(c); if (a < 1e-4f) return {}; const V3 x = cross(is, to); const float l = len(x); if (l < 1e-5f) return {}; const float h = held(a, free, most) / 2, s = std::sin(h) / l; return {x.x * s, x.y * s, x.z * s, std::cos(h)}; }
    // the elbow: first about its hinge, then the little that is left to the side. A plain swing would jump over to the other side whenever the arm folds up
    static Q4 bend(V3 is, V3 hinge, V3 to) { const V3 f = to - hinge * dot(to, hinge); if (len(f) < .02f) return swing(is, to); const float h = std::atan2(dot(cross(is, f), hinge), dot(is, f)) / 2, k = std::sin(h); const Q4 q{hinge.x * k, hinge.y * k, hinge.z * k, std::cos(h)}; return mul(swing(rot(q, is), to), q); }
    V3 wanted(const Clip& c, const Clip::At* m, const Now& w, int i) const {      // which way the hand is from the elbow
        const Arm& r = arm[b[i]]; const auto d = [&](int k) { return rot(out[i], rot(m ? c.turn(*m, k) : Q4(), c.dir[k])); }; const V3 fo = d(r.f), to = w.p[r.upper] + d(r.u) * r.lu + fo * r.lf - w.p[up[i]] - rot(w.g[up[i]], place[i]); return len(to) > .1f * r.lf ? unit(to) : unit(fo);
    }
    // one bone of an arm. go: where it would be if it just went along
    Q4 reach(const Clip& c, const Clip::At* m, const Now& w, int i, Q4 go) const {
        const Arm& r = arm[b[i]]; const auto t = [&](int k) { return m && k >= 0 ? c.turn(*m, k) : Q4(); }; const auto world = [&](Q4 q) { return mul(out[i], mul(q, conj(out[i]))); };
        if (type[i] == COLLAR) return norm(mul(more(world(mul(t(r.collar), conj(t(r.chest)))), 1, .35f), go));
        if (type[i] == HAND && r.f >= 0) return norm(mul(more(world(mul(t(r.h), conj(t(r.f)))), 1, .6f), go));
        const V3 up_ = rot(out[i], rot(t(r.u), c.dir[r.u])), fo = rot(out[i], rot(t(r.f), c.dir[r.f]));
        if (type[i] == UPPER) return norm(mul(aim(rot(go, r.du), r.lf > 0 ? unit(up_) : unit(up_ * .5f + fo * .5f), .9f, 1.5f), go));
        return norm(mul(bend(rot(go, r.df), rot(go, r.hinge), wanted(c, m, w, i)), go));      // from the elbow, wherever that got to, to where the hand belongs
    }
    Q4 turn(const Clip& c, const Clip::At& m, int i) const { const Q4 q = c.turn(m, a[i]); return a[i] == b[i] || u[i] <= 0 ? q : mix(q, c.turn(m, b[i]), u[i]); }
    V3 offset(const Clip& c, const Clip::At& m) const { const V3 o = mix(c.off[m.a], c.off[m.b], m.u) * ratio; const float l = len(o); return l > most ? o * (most / l) : o; }
    void work(const Clip& c, const Clip::At* m, Now& w) const {        // m null: as the clip's dancer stands before it begins
        const Q4 hips = m ? c.turn(*m, cpel) : Q4(); Q4 leg = hips; if (swings && m) { V3 s; for (int k = 0; k < 4; ++k) if (cleg[k] >= 0) s = s + rot(c.turn(*m, cleg[k]), c.dir[cleg[k]]); leg = more(swing(legs0, unit(s)), gain, 1.2f); }
        w.g[0] = whole ? mul(out[0], mul(more(hips, gain, 1.4f), fix[0])) : glob0; w.p[0] = {}; w.low = 1e9f;
        for (int i = 1; i < n; ++i) {
            const int q = up[i]; if (type[i] == REST) w.g[i] = mul(w.g[q], rest[i]); else if (type[i] >= COLLAR) w.g[i] = reach(c, m, w, i, mul(w.g[q], rest[i]));
            else { Q4 d = !m ? Q4() : type[i] == TAIL ? mix(hips, leg, u[i]) : turn(c, *m, i); if (type[i] == TRUNK && gain != 1 && m) d = more(d, gain, 1.4f); w.g[i] = norm(mul(out[i], mul(d, fix[i]))); }
            if (i == spine || i == tail) w.p[i] = w.p[pel] + rot(mul(lie, mul(m ? gain != 1 ? more(hips, gain, 1.4f) : hips : Q4(), trunk)), i == spine ? dSpine : dTail); else w.p[i] = w.p[q] + rot(w.g[q], place[i]);
        }
        if (stands) for (int k = 0; k < 2; ++k) { const V3 f = w.p[foot[k]]; w.low = std::fmin(w.low, std::fmin(f.z + std::fmin(0.f, rot(w.g[foot[k]], toe[k]).z), f.z + rot(w.g[foot[k]], sole[k]).z)); } if (stands) w.low -= w.p[pel].z;      // against the pelvis
    }
    bool make(const Beast& o, const std::vector<Q4>& rq, const std::vector<Q4>& gq, const std::vector<V3>& rp, const std::vector<V3>& gp, const std::vector<int>& par, const Clip& c) {
        const int N = int(par.size()); const auto cf = [&](uint32_t h) { for (int k = 0; k < c.b; ++k) if (c.hash[k] == h) return k; return -1; }; cpel = c.pel; stands = o.legs; whole = o.kind == 3; const Q4 Y = o.yaw, S = o.up, back = conj(S);
        std::vector<int> cs{c.pel}, cn; for (uint32_t h : {H("skel_spine0"), H("skel_spine1"), H("skel_spine2"), H("skel_spine3"), H("skel_spine4"), H("skel_spine5"), H("skel_spine6")}) if (const int k = cf(h); k >= 0) cs.push_back(k); for (uint32_t h : {H("skel_neck0"), H("skel_neck1"), H("skel_neck2")}) if (const int k = cf(h); k >= 0) cn.push_back(k); const int ch = cf(H("skel_head")); if (cn.empty()) cn.push_back(ch >= 0 ? ch : cs.back());
        struct Part { int type = REST, a = 0, b = 0; float u = 0; Q4 al, out; }; std::vector<Part> w(N); std::vector<int> want; const auto put = [&](int bone, Part p) { if (bone < 0 || w[bone].type != REST) return; w[bone] = p; want.push_back(bone); };
        const auto along = [&](const std::vector<int>& r, float s, Part& p) { const float x = std::fmax(0.f, std::fmin(1.f, s)) * float(r.size() - 1); const int i = (std::min)(int(x), int(r.size()) - 1), j = (std::min)(i + 1, int(r.size()) - 1); p.a = r[i]; p.b = r[j]; p.u = x - float(i); };
        const auto g = [&](int i) { return mul(Y, gq[i]); }; const auto at = [&](int i) { return rot(Y, gp[i]); };
        if (whole) { Part p; p.type = TRUNK; p.a = p.b = c.pel; p.al = Q4(); w[0] = p; }
        else {
            const Q4 lying = stands ? Q4() : back; const size_t all = o.spine.size() + o.neck.size(); const auto lies = [&](size_t k) { if (!o.snake) return lying; float x = (float(k) / float(all) - .25f) / .5f; x = std::fmax(0.f, std::fmin(1.f, x)); return mix(lying, Q4(), x * x * (3 - 2 * x)); };
            for (size_t k = 0; k < o.spine.size(); ++k) { Part p; p.type = TRUNK; along(cs, o.spine.size() > 1 ? float(k) / float(o.spine.size() - 1) : 0, p); p.al = S; p.out = lies(k); put(o.spine[k], p); }
            if (o.root > 0) { Part p; p.type = TRUNK; p.a = p.b = c.pel; p.al = S; p.out = lying; put(o.root, p); }
            Q4 neck = S; if (stands && !o.neck.empty()) { const V3 d = (o.head > 0 ? at(o.head) : at(o.neck.back())) - at(o.neck[0]); if (len(d) > 1e-4f) { V3 e = rot(S, unit(d)); e.x = 0; neck = mul(swing(unit(e), unit({0, .12f, 1})), S); } }
            for (size_t k = 0; k < o.neck.size(); ++k) { Part p; p.type = TRUNK; along(cn, o.neck.size() > 1 ? float(k) / float(o.neck.size() - 1) : .5f, p); p.al = neck; p.out = lies(o.spine.size() + k); put(o.neck[k], p); }
            if (o.head > 0) { Part p; p.type = TRUNK; p.a = p.b = ch >= 0 ? ch : cn.back(); p.al = stands || o.snake ? Q4() : S; p.out = o.snake ? Q4() : lying; put(o.head, p); }
            static const uint32_t A[2][4] = {{H("skel_l_clavicle"), H("skel_l_upperarm"), H("skel_l_forearm"), H("skel_l_hand")}, {H("skel_r_clavicle"), H("skel_r_upperarm"), H("skel_r_forearm"), H("skel_r_hand")}}, L[2][3] = {{H("skel_l_thigh"), H("skel_l_calf"), H("skel_l_foot")}, {H("skel_r_thigh"), H("skel_r_calf"), H("skel_r_foot")}};
            const auto tip = [&](int i) { int b = -1; float l = 0; for (int k = 1; k < N; ++k) if (par[k] == i && len(rp[k]) > l) l = len(rp[k]), b = k; return b; };
            const auto limb = [&](const int* bn, const uint32_t* h, int cnt, bool leg) {       // each bone is swung to where the clip's maker had it, what hangs on it goes along
                Q4 al = S; int held = -1; for (int k = 0; k < cnt; ++k) {
                    if (bn[k] < 0) continue; int q = cf(h[k]); Part p; p.type = TURN; p.out = lying; const bool collar = !leg && k == 0, last = k == cnt - 1; if (q < 0) q = held; if (q < 0) continue; held = q; p.a = p.b = q;
                    if (leg && last) al = Q4();                 // the foot goes on standing as it does
                    else if (!collar) { int kid = -1; for (int j = k + 1; j < cnt && kid < 0; ++j) kid = bn[j]; if (kid < 0) kid = tip(bn[k]); V3 d = c.dir[q]; if (len(d) < .5f) { const int f = cf(h[k - 1]); d = f >= 0 ? c.dir[f] : V3{}; } const V3 r = kid >= 0 ? at(kid) - at(bn[k]) : at(bn[k]) - at(par[bn[k]]); if (len(d) > .5f && len(r) > 1e-5f) al = norm(mul(swing(rot(al, unit(r)), unit(d)), al)); }
                    p.al = al; put(bn[k], p);
                }
            };
            if (stands) for (int s = 0; s < 2; ++s) limb(o.leg[s], L[s], 3, true);
            if (o.arms) for (int s = 0; s < 2; ++s) {
                const int* x = o.arm[s]; Arm& r = arm[s]; r.collar = cf(A[s][0]); r.u = cf(A[s][1]); r.f = cf(A[s][2]); r.h = cf(A[s][3]); r.chest = cs.back(); if (x[1] < 0 || r.u < 0 || r.f < 0 || len(c.dir[r.u]) < .5f || len(c.dir[r.f]) < .5f) continue;
                const auto to = [&](int a, int b, V3& d) { const V3 v = gp[b] - gp[a]; d = rot(conj(gq[a]), unit(v)); return len(v); }; Part p; p.b = s; p.out = lying; const int end = x[3] > 0 && x[3] != x[1] ? x[3] : -1;
                if (x[2] > 0 && end > 0) { r.lu = to(x[1], x[2], r.du); r.lf = to(x[2], end, r.df); if (r.lu < 1e-5f || r.lf < 1e-5f) continue; }
                else { V3 v; if (end > 0) v = gp[end] - gp[x[1]]; else if (const int k = tip(x[1]); k > 0) v = gp[k] - gp[x[1]]; else v = gp[x[1]] - gp[par[x[1]]]; if (len(v) < 1e-5f) continue; r.lu = len(v); r.lf = 0; r.du = rot(conj(gq[x[1]]), unit(v)); }
                p.type = UPPER; put(x[1], p); if (r.collar >= 0) { p.type = COLLAR; put(x[0], p); } if (r.lf > 0) { p.type = FORE; put(x[2], p); if (r.h >= 0) { p.type = HAND; put(x[3], p); } }
            }
            if (stands && !o.tail.empty()) { Part p; p.type = TURN; p.a = p.b = c.pel; const V3 d = at(o.tail.back()) - at(o.tail[0]); p.al = mix(Q4(), S, len(d) > .5f * (gp[o.spine[0]].z - o.low) ? 0.f : .3f); put(o.tail[0], p); }      // the tail goes on pointing back, a long one would be in the floor
            for (int k = 0; k < 2; ++k) for (int j = 0; j < 2; ++j) cleg[k * 2 + j] = cf(L[k][j]); V3 s; for (int k : cleg) if (k >= 0) s = s + c.dir[k]; legs0 = unit(s); if (len(s) < .5f) legs0 = {0, 0, -1};
            if (!stands) for (size_t k = 0; k < o.tail.size(); ++k) { Part p; p.type = TAIL; p.u = float(k + 1) / float(o.tail.size()); p.al = S; p.out = lying; swings = true; put(o.tail[k], p); }
        }
        // which bones take part: these and all above them, parents first, the pelvis' own line before the rest
        std::vector<int> order; std::vector<int> pos(N, -1); const int hub = whole ? 0 : o.spine[0]; const auto add = [&](int i) { std::vector<int> way; for (int k = i; k >= 0 && pos[k] < 0 && way.size() <= size_t(N); k = par[k]) way.push_back(k); if (order.size() + way.size() > size_t(BEASTB)) return false; for (size_t k = way.size(); k-- > 0;) { pos[way[k]] = int(order.size()); order.push_back(way[k]); } return true; };
        add(0); if (!add(hub)) return no("too many bones"); for (int i : want) if (!add(i) && w[i].type != TRUNK && w[i].type != TAIL) return no("too many bones");
        n = int(order.size()); pel = pos[hub]; glob0 = g(0); trunk = S; lie = stands ? Q4() : back; if (whole) lie = trunk = Q4();
        for (int i = 0; i < n; ++i) { const int x = order[i]; const Part& p = w[x]; bone[i] = x; up[i] = i ? pos[par[x]] : -1; type[i] = uint8_t(p.type); a[i] = int16_t(p.a); b[i] = int16_t(p.b); u[i] = p.u; rest[i] = rq[x]; place[i] = rp[x]; fix[i] = mul(p.al, g(x)); out[i] = p.out; if (p.type == UPPER) arm[p.b].upper = i; }
        // what does not hang on the pelvis but belongs to it (the spine often comes from the root) is put where the pelvis has it
        const auto under = [&](int i) { for (int k = i; k >= 0; k = up[k]) if (k == pel) return true; return false; }; const auto above = [&](int i) { for (int k = pel; k >= 0; k = up[k]) if (k == i) return true; return false; }; const auto carried = [&](int i) { for (int k = up[i]; k > 0; k = up[k]) if (type[k] != REST) return true; return false; };      // by a part of the trunk, with bones between that we do not know
        if (!whole) for (int i = 1; i < n; ++i) if ((type[i] == TRUNK || type[i] == TAIL) && !under(i) && !above(i) && !carried(i)) { const V3 d = at(bone[i]) - at(hub); if (type[i] == TAIL) { if (tail < 0) tail = i, dTail = d; } else if (spine < 0) spine = i, dSpine = d; else if (tail < 0) tail = i, dTail = d; }
        if (stands) for (int k = 0; k < 2; ++k) {
            const int f = o.leg[k][2] > 0 ? o.leg[k][2] : o.leg[k][1]; foot[k] = pos[f]; if (foot[k] < 0) return no("feet"); int lowest = f, end = f; for (int i = 0; i < N; ++i) { bool in = false; for (int j = i, z = 0; j >= 0 && z <= N; j = par[j], ++z) if (j == f) in = true; if (in && gp[i].z < gp[lowest].z) lowest = i; if (in && len(gp[i] - gp[f]) > len(gp[end] - gp[f])) end = i; } sole[k] = rot(conj(gq[f]), gp[lowest] - gp[f]); toe[k] = rot(conj(gq[f]), gp[end] - gp[f]);
        }
        Now s; const int step = c.n < 400 ? 1 : c.n / 200;
        for (int i = 1; i < n; ++i) if (type[i] == FORE) {      // the hinge that this dance comes closest to least: beside it the elbow has no way to turn
            Arm& r = arm[b[i]]; r.hinge = unit(cross(r.df, std::fabs(r.df.x) < .7f ? V3{1, 0, 0} : V3{0, 1, 0})); const V3 one_ = r.hinge, two_ = cross(r.df, one_); std::vector<V3> d; for (int f = 0; f < c.n; f += step) { const Clip::At m{f, f, 0}; work(c, &m, s); d.push_back(rot(conj(mul(s.g[up[i]], rest[i])), wanted(c, &m, s, i))); }
            float best = 1e9f; for (int k = 0; k < 12; ++k) { const float x = k * 3.14159f / 12; const V3 h = one_ * std::cos(x) + two_ * std::sin(x); float bad = 0; for (const V3& v : d) { const float y = dot(v, h); bad += y * y * y * y * y * y * y * y; } if (bad < best - 1e-4f) best = bad, r.hinge = h; }
        }
        if (stands) { work(c, nullptr, s); const float high = -s.low; if (!(high > 1e-4f)) return no("legs"); ratio = high / c.hip; most = 1.5f * ratio; floor = o.low; home = {0, 0, floor + high}; lift = 0; gain = 1;
            std::vector<float> z; for (int f = 0; f < c.n; f += step) { const Clip::At m{f, f, 0}; work(c, &m, s); z.push_back(home.z + offset(c, m).z + s.low); } std::sort(z.begin(), z.end()); lift = std::fmax(-.15f * high, std::fmin(.15f * high, floor - z[z.size() / 5])); }
        else { gain = whole ? 1.2f : 1.5f; home = whole ? at(0) : at(hub); const float l = whole ? o.size * .5f : std::fmax(o.trunk, .3f * o.size); ratio = .45f * l / c.hip; most = std::fmin(.35f * l, 1.f); }
        return true;
    }
    void pose(const Clip& c, float t, Q4* q, V3& root, V3& pl, V3& sp, V3& tl) const {
        const Clip::At m = c.at(t); Now w; work(c, &m, w); q[0] = w.g[0]; for (int i = 1; i < n; ++i) q[i] = type[i] == REST ? rest[i] : mul(conj(w.g[up[i]]), w.g[i]);
        V3 to = home + offset(c, m); to.z += lift; if (stands && to.z + w.low < floor) to.z += std::fmin(.5f * (home.z - floor), floor - to.z - w.low); root = to - w.p[pel]; pl = place[pel];      // never through the floor
        if (spine > 0) sp = rot(conj(w.g[up[spine]]), w.p[spine] - w.p[up[spine]]); if (tail > 0) tl = rot(conj(w.g[up[tail]]), w.p[tail] - w.p[up[tail]]);
    }
};
