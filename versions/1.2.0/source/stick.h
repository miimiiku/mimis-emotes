// stick.h: which of the eight tiles the mouse points at.
#pragma once
#include <cmath>
namespace wl {
struct Stick {
    double x = 0, y = 0;
    static constexpr double MAX = 140, DEAD = 55;
    void reset() { x = y = 0; }
    int move(int dx, int dy, int cur) {
        x += dx; y += dy;
        const double d = std::hypot(x, y);
        if (d > MAX) { x *= MAX / d; y *= MAX / d; }
        if (d < DEAD) return -1;
        double a = std::atan2(x, -y) * 180 / 3.14159265358979; if (a < 0) a += 360;
        if (cur >= 0 && cur < 8) {                              // sticky edges, so it does not flicker between two slots
            double off = std::fabs(a - cur * 45.0); if (off > 180) off = 360 - off;
            if (off < 22.5 + 5) return cur;
        }
        return int(std::floor(a / 45 + 0.5)) % 8;
    }
};
}
