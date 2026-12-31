// EmoteWheel.cpp - mimi's emotes: a third page, EMOTES, in the game's own weapon wheel. Hold Tab, press Q until EMOTES, point, let go.
// Started by EmoteHost.cpp, which is in the same file. All data comes out of the pack at the end of mimis-emotes.asi (one.inc).
#define WIN32_LEAN_AND_MEAN
#define NOMINMAX
#include <windows.h>
#include <mmsystem.h>
#include <algorithm>
#include <atomic>
#include <cmath>
#include <cstdarg>
#include <cstddef>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <cwchar>
#include <emmintrin.h>
#include <map>
#include <memory>
#include <mutex>
#include <string>
#include <type_traits>
#include <vector>
#include "vise.h"
#include "one.inc"
#include "stick.h"
#define MINIMP3_IMPLEMENTATION
#define MINIMP3_ONLY_MP3
#include "minimp3.h"           // public domain (CC0), github.com/lieff/minimp3
#include "realtab.inc"
#include "wheelstate.inc"
#include "tabswitch.inc"
#include "pausenative.inc"     // our page in the game's own Settings
#include "padkeys.inc"         // the controller

#ifdef CROWD_INC                // tests
#include CROWD_INC
#else
#include "crowd.inc"            // our clips on other people
#endif
#include "crowdcore.h"

namespace ew {
const vise_host_api_v1* g_host = nullptr;
vise_handle_t g_tick{};
HMODULE g_module = nullptr;
std::wstring g_dir;
std::atomic<bool> g_stop{false};
HANDLE g_threads[3]{}, g_save = nullptr;
DWORD g_hook_tid = 0;

vise_str_view_t sv(const char* t) { return {t, std::strlen(t)}; }
void mlog(const char* fmt, ...) {
    if (!g_host || !g_host->log) return;
    char buf[800] = "[EmoteWheel] ";
    va_list ap; va_start(ap, fmt); std::vsnprintf(buf + 13, sizeof(buf) - 13, fmt, ap); va_end(ap);
    g_host->log(g_host->ctx, VISE_LOG_INFO, sv(buf));
}
long long now_ms() { return static_cast<long long>(GetTickCount64()); }

// ------------------------------------------------------------ emote list and settings
struct Emote { std::wstring name, sound; std::string file; };
std::mutex g_mu;                 // guards g_list
std::vector<Emote> g_list;
std::atomic<int> g_list_gen{0}, g_count{0}, g_volume_pct{40}, g_move{1}, g_stop_key{'Z'}, g_stop_pad{8192}, g_speed_pct{100}, g_props{1}, g_npc_copy{0}, g_npc_random{0}, g_animal_copy{0}, g_animal_random{0}, g_npc_react{0}, g_again_key{0}, g_again_pad{0}, g_last{-1};   // g_again_*: play the last emote again, 0 = not set. g_last: its place in the list.  // g_move: walking around does not stop the emote

std::wstring widen(const std::string& s) {
    int n = MultiByteToWideChar(CP_UTF8, 0, s.data(), int(s.size()), nullptr, 0);
    std::wstring w(size_t(n), 0);
    if (n) MultiByteToWideChar(CP_UTF8, 0, s.data(), int(s.size()), &w[0], n);
    return w;
}
std::string trim(const std::string& s) {
    size_t a = s.find_first_not_of(" \t\r\n"), b = s.find_last_not_of(" \t\r\n");
    return a == std::string::npos ? "" : s.substr(a, b - a + 1);
}
void load_list() {
    std::string all; if (!one::read("emotes.txt", all)) return; if (!all.compare(0, 3, "\xEF\xBB\xBF")) all.erase(0, 3);
    std::vector<Emote> v;
    for (size_t from = 0; from < all.size();) {
        size_t end = all.find('\n', from); if (end == std::string::npos) end = all.size();
        std::string s = all.substr(from, end - from); from = end + 1;
        s = trim(s);
        if (s.empty() || s[0] == '#') continue;
        std::string p[3];
        size_t at = 0;
        for (int i = 0; i < 3 && at != std::string::npos; ++i) {
            const size_t bar = s.find('|', at);
            p[i] = trim(s.substr(at, bar == std::string::npos ? bar : bar - at));
            at = bar == std::string::npos ? bar : bar + 1;
        }
        if (p[0].empty() || p[1].compare(0, 5, "file:")) continue;
        const std::string file = trim(p[1].substr(5));
        if (!file.empty() && file.find_first_of("\\/:") == std::string::npos) v.push_back({widen(p[0]), widen(p[2]), file});
    }
    if (v.empty()) return;
    mlog("%d emotes loaded", int(v.size()));
    std::lock_guard<std::mutex> l(g_mu);
    g_list.swap(v); ++g_list_gen;
    g_count = int(g_list.size());
}
int setting(const wchar_t* k, int miss) { return int(GetPrivateProfileIntW(L"EmoteWheel", k, miss, (g_dir + L"settings.ini").c_str())); }
void load_settings() {
    g_volume_pct = std::max(0, std::min(100, setting(L"volume", 40)));
    g_speed_pct = std::max(50, std::min(150, setting(L"speed", 100)));      // the dance and its song, per cent
    g_move = setting(L"move_while_emoting", 1) != 0;
    g_props = setting(L"props", 1) != 0;
    g_npc_copy = setting(L"npc_copy", 0) != 0; g_npc_random = setting(L"npc_random", 0) != 0; g_animal_copy = setting(L"animal_copy", 0) != 0; g_animal_random = setting(L"animal_random", 0) != 0; g_npc_react = setting(L"npc_react", 0) != 0; if (g_npc_react) g_npc_copy = g_npc_random = 0;      // one or the other      // npc.inc
    g_stop_key = setting(L"stop_key", 'Z');                     // Windows key codes, one a byte, 90 = Z
    g_again_key = setting(L"last_emote_key", 0); g_again_pad = setting(L"last_emote_pad", 0);
    g_stop_pad = setting(L"stop_pad", int(pk::LEFT));           // controller buttons, one bit each. D-pad left
}
DWORD WINAPI save_thread(LPVOID) {                              // writes down what was changed on our Settings page, once it rests
    struct { const wchar_t* k; std::atomic<int>* v; int saved, last; } S[] = {{L"volume", &g_volume_pct, 0, 0}, {L"move_while_emoting", &g_move, 0, 0}, {L"stop_key", &g_stop_key, 0, 0}, {L"stop_pad", &g_stop_pad, 0, 0}, {L"speed", &g_speed_pct, 0, 0}, {L"props", &g_props, 0, 0}, {L"npc_copy", &g_npc_copy, 0, 0}, {L"npc_random", &g_npc_random, 0, 0}, {L"animal_copy", &g_animal_copy, 0, 0}, {L"animal_random", &g_animal_random, 0, 0}, {L"npc_react", &g_npc_react, 0, 0}, {L"last_emote_key", &g_again_key, 0, 0}, {L"last_emote_pad", &g_again_pad, 0, 0}};
    for (auto& s : S) s.saved = s.last = s.v->load(); int last = g_last;
    for (bool stop = false; !stop;) {
        WaitForSingleObject(g_save, INFINITE); stop = g_stop.load();
        for (bool rest = false; !rest && !stop;) { rest = WaitForSingleObject(g_save, 400) == WAIT_TIMEOUT; stop = g_stop.load(); }
        for (auto& s : S) { const int v = s.v->load(); if (v == s.saved) continue; wchar_t b[16]; swprintf(b, 16, L"%d", v);
            if (WritePrivateProfileStringW(L"EmoteWheel", s.k, b, (g_dir + L"settings.ini").c_str())) s.saved = v; else mlog("settings.ini could not be saved (%lu)", GetLastError()); }
        if (const int v = g_last.load(); v != last && v >= 0) { std::wstring f; { std::lock_guard<std::mutex> l(g_mu); if (v < int(g_list.size())) f = widen(g_list[size_t(v)].file); } if (!f.empty() && WritePrivateProfileStringW(L"EmoteWheel", L"last_emote", f.c_str(), (g_dir + L"settings.ini").c_str())) last = v; }
    }
    return 0;
}
std::string narrow(const std::wstring& w) { std::string s(size_t(WideCharToMultiByte(CP_UTF8, 0, w.data(), int(w.size()), nullptr, 0, nullptr, nullptr)), 0); if (!s.empty()) WideCharToMultiByte(CP_UTF8, 0, w.data(), int(w.size()), &s[0], int(s.size()), nullptr, nullptr); return s; }
void load_last() {                                              // the last emote of the last time, by its file name
    wchar_t b[200]{}; GetPrivateProfileStringW(L"EmoteWheel", L"last_emote", L"", b, 200, (g_dir + L"settings.ini").c_str()); if (!*b) return;
    std::lock_guard<std::mutex> l(g_mu); for (size_t i = 0; i < g_list.size(); ++i) if (widen(g_list[i].file) == b) { g_last = int(i); return; }
}
std::wstring sound_for(const Emote& e) {                        // a name in the pack
    std::string s = "sounds/" + narrow(e.sound); const size_t dot = s.rfind('.'); const std::string bare = dot == std::string::npos ? s : s.substr(0, dot), own = "sounds/" + narrow(e.name);
    if (!e.sound.empty()) for (const std::string& n : {s, bare + ".mp3", bare + ".wav"}) if (one::has(n)) return widen(n);
    for (const char* x : {".mp3", ".wav"}) if (one::has(own + x)) return widen(own + x);
    return L"";
}

// ------------------------------------------------------------ keyboard and mouse
std::atomic<int> g_picked{-1};                                  // the emote chosen on the wheel
std::atomic<long long> g_last_tick{0};
std::mutex g_in_mu; wl::Stick g_stick;                          // g_in_mu guards g_stick
std::atomic<bool> nw_up{false}; std::atomic<int> nw_wheel{0}, nw_own{-1};   // the EMOTES page is up / scroll steps / tile the mouse points at

bool game_in_front() {
    DWORD pid = 0; HWND w = GetForegroundWindow();
    if (w) GetWindowThreadProcessId(w, &pid);
    return pid == GetCurrentProcessId();
}
namespace mm { bool paused(); }
bool mm_paused() { return mm::paused(); }
bool ticking() { return now_ms() - g_last_tick.load() < 500; }   // ticks stop while the game does
// "Stop emote key" in Settings is waiting for a key: it gets this one and the game does not. Also hides the key-up and the repeats that follow.
std::atomic<bool> g_took[256]; std::atomic<long long> g_took_at{0};
bool key_wanted(int vk, bool down) {
    if (vk < 0 || vk > 255) return false;
    if (pausenative::pause_listening() && game_in_front() && pausenative::pause_key(vk, down)) { if (down) g_took[vk] = true; g_took_at = now_ms(); return true; }
    if (!g_took[vk].load()) return false;
    static std::atomic<long long> up_at[256]; const long long t = now_ms(), u = up_at[vk].load();
    if (t - g_took_at.load() > 5000 || (down && u && t - u > 100)) { g_took[vk] = false; up_at[vk] = 0; return false; }
    if (!down) up_at[vk] = t;                                   // the other of our two listeners may still get this key-up
    return true;
}
std::atomic<bool> g_raw_seen{false}, g_raw_wheel{false}; std::atomic<long long> g_ll_wheel{-10000}; enum : UINT { WM_MOUSE_ON = WM_APP + 1, WM_MOUSE_OFF };      // the filter below gets the mouse / the scroll wheel too (some launchers read movement that way but not the wheel) / last step the mouse hook counted
LRESULT CALLBACK mouse_hook(int c, WPARAM w, LPARAM l);
LRESULT CALLBACK kb_hook(int c, WPARAM w, LPARAM l) {
    if (c == HC_ACTION) { const auto* k = reinterpret_cast<KBDLLHOOKSTRUCT*>(l); if (!(k->flags & LLKHF_UP)) pk::kbm(); if (key_wanted(int(k->vkCode), !(k->flags & LLKHF_UP))) return 1; }
    return CallNextHookEx(nullptr, c, w, l);
}
DWORD WINAPI hook_thread(LPVOID ready) {
    MSG m; PeekMessageW(&m, nullptr, 0, 0, PM_NOREMOVE);        // makes the message queue
    SetThreadPriority(GetCurrentThread(), THREAD_PRIORITY_HIGHEST);
    HHOOK kb = SetWindowsHookExW(WH_KEYBOARD_LL, kb_hook, g_module, 0);
    if (!kb) mlog("keyboard hook failed (%lu)", GetLastError());
    SetEvent(HANDLE(ready));
    HHOOK mh = nullptr;
    while (GetMessageW(&m, nullptr, 0, 0) > 0) {
        if (m.message == WM_MOUSE_ON && !mh) mh = SetWindowsHookExW(WH_MOUSE_LL, mouse_hook, g_module, 0);
        if (m.message == WM_MOUSE_OFF && mh) { UnhookWindowsHookEx(mh); mh = nullptr; }
    }
    if (mh) UnhookWindowsHookEx(mh); if (kb) UnhookWindowsHookEx(kb);
    return 0;
}

// The game reads mouse and keyboard as raw input. Scroll steps on our page and a key that Settings waits for are blanked out of what it reads.
// Only its own import entries are changed. When the launcher does not read the mouse that way, a mouse hook of Windows stands in while our page is up.
void nw_mouse(RAWMOUSE& m);
typedef UINT(WINAPI* RawFn)(HRAWINPUT, UINT, LPVOID, PUINT, UINT);
RawFn g_raw_real = nullptr;
void** g_raw_slot[4]; int g_raws = 0;
void raw_mouse(RAWMOUSE& m) {
    if (!g_raw_seen.load(std::memory_order_relaxed)) g_raw_seen = true;
    if (m.usButtonFlags & RI_MOUSE_WHEEL && !g_raw_wheel.load(std::memory_order_relaxed) && !g_raw_wheel.exchange(true) && now_ms() - g_ll_wheel.load() < 200) { m.usButtonFlags &= USHORT(~RI_MOUSE_WHEEL); m.usButtonData = 0; }      // the mouse hook had this step
    if (m.usButtonFlags && pausenative::pause_listening()) {
        static const struct { USHORT down; int vk; } B[] = {{RI_MOUSE_MIDDLE_BUTTON_DOWN, VK_MBUTTON}, {RI_MOUSE_BUTTON_4_DOWN, VK_XBUTTON1}, {RI_MOUSE_BUTTON_5_DOWN, VK_XBUTTON2}};
        for (const auto& b : B) { const USHORT up = USHORT(b.down << 1);
            if (m.usButtonFlags & b.down && pausenative::pause_key(b.vk, true)) m.usButtonFlags &= USHORT(~b.down);
            if (m.usButtonFlags & up && pausenative::pause_key(b.vk, false)) m.usButtonFlags &= USHORT(~up); }
    }
    nw_mouse(m);
}
bool raw_key(const RAWKEYBOARD& k) {                            // true = hide it from the game. Raw input says Shift/Ctrl/Alt without left or right, the hook tells them apart
    const int vk = k.VKey, side = vk == VK_SHIFT ? int(MapVirtualKeyW(k.MakeCode, MAPVK_VSC_TO_VK_EX)) : vk == VK_CONTROL ? (k.Flags & RI_KEY_E0 ? VK_RCONTROL : VK_LCONTROL) : vk == VK_MENU ? (k.Flags & RI_KEY_E0 ? VK_RMENU : VK_LMENU) : vk;
    return key_wanted(side, !(k.Flags & RI_KEY_BREAK));
}
LRESULT CALLBACK mouse_hook(int c, WPARAM w, LPARAM l) {
    if (c == HC_ACTION && !g_raw_wheel && nw_up && game_in_front()) {
        const auto* k = reinterpret_cast<MSLLHOOKSTRUCT*>(l); RAWMOUSE m{}; POINT p{};
        if (w == WM_MOUSEWHEEL) { m.usButtonFlags = RI_MOUSE_WHEEL; m.usButtonData = HIWORD(k->mouseData); g_ll_wheel = now_ms(); nw_mouse(m); }
        else if (w == WM_MOUSEMOVE && !g_raw_seen && GetCursorPos(&p)) { m.lLastX = k->pt.x - p.x; m.lLastY = k->pt.y - p.y; nw_mouse(m); }
    }
    return CallNextHookEx(nullptr, c, w, l);
}
UINT WINAPI raw_filter(HRAWINPUT h, UINT cmd, LPVOID data, PUINT size, UINT hdr) {
    const UINT n = g_raw_real(h, cmd, data, size, hdr);
    if (!data || cmd != RID_INPUT || n == UINT(-1) || n < sizeof(RAWINPUTHEADER)) return n;
    auto* in = static_cast<RAWINPUT*>(data);
    if (in->header.dwType == RIM_TYPEMOUSE && n >= sizeof(RAWINPUTHEADER) + sizeof(RAWMOUSE)) raw_mouse(in->data.mouse);
    else if (in->header.dwType == RIM_TYPEKEYBOARD && n >= sizeof(RAWINPUTHEADER) + sizeof(RAWKEYBOARD) && raw_key(in->data.keyboard)) {
        RAWKEYBOARD& k = in->data.keyboard; k.VKey = 0xFF; k.MakeCode = 0; k.Message = 0;
    }
    return n;
}
bool set_slot(void** slot, void* v) {
    DWORD old = 0;
    if (!VirtualProtect(slot, sizeof(void*), PAGE_READWRITE, &old)) return false;
    InterlockedExchangePointer(slot, v);
    VirtualProtect(slot, sizeof(void*), old, &old);
    return true;
}
bool raw_on() {                                                 // true: nothing left to do
    static const char* const U[] = {"user32.dll", "api-ms-win-core-rawinput-l1-1-0.dll", "ext-ms-win-ntuser-rawinput-l1-1-0.dll", nullptr}; if (g_raws) return true;
    void** s[4]; const int n = pk::import_slots(U, "GetRawInputData", s, 4); if (!n) return false;
    g_raw_real = reinterpret_cast<RawFn>(*s[0]); for (int i = 0; i < n; ++i) if (set_slot(s[i], reinterpret_cast<void*>(raw_filter))) g_raw_slot[g_raws++] = s[i];
    if (g_raws) mlog("input filter ready"); return g_raws > 0;
}
__declspec(noinline) void raw_off() { for (int i = 0; i < g_raws; ++i) if (*g_raw_slot[i] == reinterpret_cast<void*>(raw_filter)) set_slot(g_raw_slot[i], reinterpret_cast<void*>(g_raw_real)); g_raws = 0; }

// ------------------------------------------------------------ sound (own thread, loops until stopped)
std::mutex g_snd_mu;
std::wstring g_snd_path;
int g_snd_seq = 0;
HANDLE g_snd_new = nullptr;
void sound(const std::wstring& path) { std::lock_guard<std::mutex> l(g_snd_mu); g_snd_path = path; ++g_snd_seq; SetEvent(g_snd_new); }
// Decoded here and sent straight to waveOut. Windows' own mp3 player (MCI) fails inside the game with error 277.
struct Pcm { std::vector<int16_t> s; int ch = 0, hz = 0; };
bool read_all(const std::wstring& path, std::vector<uint8_t>& b) {
    std::string s; if (!one::read(narrow(path), s) || s.size() <= 44) return false;
    b.assign(s.begin(), s.end()); return true;
}
uint32_t le32(const uint8_t* p) { return p[0] | p[1] << 8 | p[2] << 16 | uint32_t(p[3]) << 24; }
bool wav(const std::vector<uint8_t>& b, Pcm& o) {
    int fmt = 0, bits = 0;
    for (size_t at = 12; at + 8 <= b.size();) {
        const size_t n = le32(&b[at + 4]), d = at + 8, left = b.size() - d;
        if (!std::memcmp(&b[at], "fmt ", 4) && n >= 16 && left >= 16) {
            fmt = b[d] | b[d + 1] << 8; o.ch = b[d + 2] | b[d + 3] << 8; o.hz = int(le32(&b[d + 4])); bits = b[d + 14] | b[d + 15] << 8;
            if (fmt == 0xFFFE && n >= 26 && left >= 26) fmt = b[d + 24] | b[d + 25] << 8;
        } else if (!std::memcmp(&b[at], "data", 4)) {
            const int by = bits / 8;
            if (!((fmt == 1 && (by == 2 || by == 3)) || (fmt == 3 && by == 4))) return false;
            const size_t c = std::min(n, left) / size_t(by);
            o.s.resize(c);
            for (size_t i = 0; i < c; ++i) {
                const uint8_t* p = &b[d + i * size_t(by)];
                if (by == 4) { float f; std::memcpy(&f, p, 4); o.s[i] = int16_t(std::max(-1.f, std::min(1.f, f)) * 32767); }
                else o.s[i] = int16_t(p[by - 2] | p[by - 1] << 8);
            }
            return true;
        }
        if (n > left) break;
        at = d + n + (n & 1);
    }
    return false;
}
bool mp3(const std::vector<uint8_t>& b, Pcm& o) {
    static mp3dec_t dec; mp3dec_init(&dec);
    size_t at = 0, cut = 0, tail = 0; bool first = true;
    if (b.size() > 10 && !std::memcmp(b.data(), "ID3", 3)) at = 10 + (size_t(b[6] & 127) << 21 | size_t(b[7] & 127) << 14 | size_t(b[8] & 127) << 7 | size_t(b[9] & 127));
    while (at < b.size() && !g_stop.load()) {
        int16_t pcm[MINIMP3_MAX_SAMPLES_PER_FRAME]; mp3dec_frame_info_t f{};
        const int n = mp3dec_decode_frame(&dec, &b[at], int(std::min<size_t>(b.size() - at, 1 << 20)), pcm, &f);
        if (!f.frame_bytes) break;
        const size_t start = at + size_t(f.frame_offset), end = at + size_t(f.frame_bytes);
        at = end;
        if (!n) continue;
        if (first) {                                            // info frame: holds how much silence the encoder added
            first = false; o.ch = f.channels; o.hz = f.hz;
            for (size_t i = start; i + 8 < end && i < start + 48; ++i) if (!std::memcmp(&b[i], "Xing", 4) || !std::memcmp(&b[i], "Info", 4)) {
                const int fl = b[i + 7]; const size_t x = i + 8 + ((fl & 1) ? 4 : 0) + ((fl & 2) ? 4 : 0) + ((fl & 4) ? 100 : 0) + ((fl & 8) ? 4 : 0);
                if (x + 24 <= end) { cut = size_t(b[x + 21] << 4 | b[x + 22] >> 4) + 529; tail = size_t((b[x + 22] & 15) << 8 | b[x + 23]); tail = tail > 529 ? tail - 529 : 0; }
                goto next;
            }
        }
        if (f.channels != o.ch || f.hz != o.hz) break;
        if (o.s.empty()) o.s.reserve((b.size() - start) / std::max<size_t>(end - start, 100) * size_t(n * f.channels) * 11 / 10);
        o.s.insert(o.s.end(), pcm, pcm + n * f.channels);
        if (o.s.size() > size_t(o.hz) * size_t(o.ch) * 600) break;     // 10 minutes is plenty
        next:;
    }
    cut *= size_t(o.ch); tail *= size_t(o.ch);
    if (o.s.size() > (cut + tail) * 2) { o.s.erase(o.s.begin(), o.s.begin() + long(cut)); o.s.resize(o.s.size() - tail); }
    return !o.s.empty();
}
#include "loopplay.inc"
#include "songpace.inc"
double danced(double speed);                                    // from movemote.inc, which comes further down
int song_speed();                                               // per cent, 100 if the dance cannot be sped up
DWORD WINAPI sound_thread(LPVOID) {
    SetThreadPriority(GetCurrentThread(), THREAD_PRIORITY_BELOW_NORMAL);   // Windows plays the sound itself; this only decodes
    int seen = 0, vol = 0; bool still = false; size_t spot = 0; long long again = 0; LoopPlayer pl; PacePlayer pp; Pcm pcm; std::vector<uint8_t> file;      // file: the song as it is on disk; pcm: ready to play, at the volume that is set
    const auto decode = [&](Pcm& o) { return file.size() > 4 && (!std::memcmp(file.data(), "RIFF", 4) ? wav(file, o) : mp3(file, o)); };
    const auto scale = [&](Pcm& o) { vol = g_volume_pct.load(); const int v = vol * 1024 / 100; for (int16_t& x : o.s) x = int16_t(int(x) * v >> 10); };
    const auto rescale = [&] { Pcm o; if (!decode(o) || o.s.size() != pcm.s.size()) { vol = g_volume_pct.load(); return; } scale(o); std::memcpy(pcm.s.data(), o.s.data(), o.s.size() * 2); };      // in place, the player goes on reading
    const auto quiet = [] { return mm_paused() || !ticking(); };                                      // the pause menu; tabbed out the game runs on, and so does the song
    // At 100 % the whole song is handed to Windows as it is (pl). At any other speed it is stretched piece by piece (pp), and that goes on until the next pause or song.
    const auto play = [&](size_t at) { const size_t n = pcm.s.size() / size_t(pcm.ch); const int v = song_speed(); if (v == 100) return pl.play(pcm.s.data(), n, pcm.ch, pcm.hz, at);
        SetThreadPriority(GetCurrentThread(), THREAD_PRIORITY_ABOVE_NORMAL); return pp.play(pcm.s.data(), n, pcm.ch, pcm.hz, at, v / 100.); };
    const auto close = [&] { pl.close(); if (pp.out) { pp.close(); SetThreadPriority(GetCurrentThread(), THREAD_PRIORITY_BELOW_NORMAL); } };
    while (!g_stop.load()) {
        std::wstring path; bool changed = false;
        { std::lock_guard<std::mutex> l(g_snd_mu); if (g_snd_seq != seen) { seen = g_snd_seq; path = g_snd_path; changed = true; } }
        if (changed) {
            close(); pp.base = -1; still = false; spot = 0; pcm = Pcm(); std::vector<uint8_t>().swap(file);
            if (!path.empty()) {
                SetThreadPriority(GetCurrentThread(), THREAD_PRIORITY_HIGHEST);      // a tenth of a second of work, but behind the game's own threads it took up to 1.5 s and the song came late
                const bool ok = read_all(path, file) && decode(pcm);
                if (!ok || pcm.s.empty() || pcm.ch < 1 || pcm.ch > 2 || pcm.hz < 8000 || pcm.hz > 192000) { mlog("can't read that sound file"); pcm = Pcm(); file.clear(); }
                else {
                    scale(pcm);
                    const MMRESULT e = play(0);
                    if (e) { mlog("sound would not play (%u)", unsigned(e)); pcm = Pcm(); } else mlog("sound playing, %.1f s loop", double(pcm.s.size()) / pcm.ch / pcm.hz);
                }
                if (!pp.out) SetThreadPriority(GetCurrentThread(), THREAD_PRIORITY_BELOW_NORMAL);
            }
        }
        if (!pcm.s.empty()) {
            if (g_volume_pct.load() != vol) rescale();            // slider moved: heard at once, the song goes on
            const bool q = quiet();
            if (q && !still) { spot = pp.out ? pp.spot() : pl.spot(); close(); still = true; again = 0; mlog("sound waits at %.2f s", double(spot) / pcm.hz); }
            else if (!q && still && now_ms() >= again) {
                const MMRESULT e = play(spot);
                if (e) { static int told = 0; if (told++ < 5) mlog("sound would not go on yet (%u)", unsigned(e)); again = now_ms() + 300; }        // keep trying
                else { still = false; mlog("sound goes on"); }
            }
            if (!still) { const int v = song_speed();
                if (!pp.out && pl.out && v != 100) { spot = pl.spot(); close(); if (play(spot)) { still = true; again = now_ms() + 300; } }
                if (pp.out && pp.tick(v / 100., danced(v / 100.))) { spot = pp.spot(); close(); still = true; again = now_ms() + 300; }      // the sound device is gone: try again
                if (pp.out == nullptr && pl.out && v == 100) pp.base = -1; }
        }
        if (pcm.s.empty()) WaitForSingleObject(g_snd_new, INFINITE); else WaitForSingleObject(g_snd_new, pp.out ? 15 : 30);      // no song: asleep until there is one
    }
    close();
    return 0;
}

// ------------------------------------------------------------ game side (tick only)
struct Handle { uint64_t a = 0, b = 0; bool valid() const { return a || b; } };
uint64_t resolve(const char* name) {
    uint64_t h = 0;
    if (g_host->resolve_native_name && g_host->resolve_native_name(g_host->ctx, sv(name), &h) == VISE_OK && h) return h;
    mlog("native not found: %s", name);
    return 0;
}
struct Call {
    vise_native_ctx_v1 c{};
    Call() { c.size = sizeof c; }
    Call& h(const Handle& x) { return u(x.a).u(x.b); }
    Call& u(uint64_t v) { c.args[c.arg_count++] = v; return *this; }
    Call& i(int v) { return u(uint64_t(int64_t(v))); }
    Call& b(bool v) { return u(v ? 1 : 0); }
    Call& f(float v) { uint32_t x; std::memcpy(&x, &v, 4); return u(x); }
    bool run(uint64_t hash) { return hash && g_host->invoke_native && g_host->invoke_native(g_host->ctx, hash, &c) == VISE_OK; }
    bool yes(uint64_t hash) { return run(hash) && c.return_count && (c.returns[0] & 0xFF); }
};
uint64_t n_ped, n_foot, n_dead;
struct Check { const char* name; bool moving; uint64_t hash; };      // moving: also ends an emote that you may walk with
Check g_checks[] = {{"PED::IS_PED_RAGDOLL", true, 0}, {"PED::IS_PED_GETTING_INTO_A_VEHICLE", true, 0}, {"PED::IS_PED_SWIMMING", true, 0}, {"PED::IS_PED_IN_PARACHUTE_FREE_FALL", true, 0},
                    {"ENTITY::IS_ENTITY_IN_AIR", false, 0}, {"PED::IS_PED_FALLING", false, 0}, {"PED::IS_PED_CLIMBING", false, 0}};
uint8_t* EwGame() { static auto* f = reinterpret_cast<uint8_t* (*)()>(reinterpret_cast<void*>(GetProcAddress(one::host(), "EmoteHost_Game"))); return f ? f() : nullptr; }
Handle g_who;                                                   // ped doing the emote
bool g_playing = false, g_armed = false, g_seen = false, g_told = false;
double g_age = 0, g_lost = 0;

bool key_down(int k) { return (GetAsyncKeyState(k) & 0x8000) != 0; }
bool wants_move(const pk::State& s) {                           // only asked while the game is in front
    for (int k : {int('W'), int('A'), int('S'), int('D'), int(VK_SPACE), int('F')}) if (key_down(k)) return true;
    return std::abs(s.lx) > 16000 || std::abs(s.ly) > 16000;
}
// Custom animations (emote column "file:Name.ewan", anims/ in the pack) are played by CustomAnim (onefile.inc).
typedef int(__cdecl* AnimPlay)(const wchar_t*, int);
typedef void(__cdecl* AnimStop)();
typedef int(__cdecl* AnimState)();
AnimPlay a_play = nullptr; AnimStop a_stop = nullptr; AnimState a_state = nullptr;
bool anim_ready() {
    if (a_play && a_stop && a_state) return true;
    HMODULE m = one::anim();
    if (!m) return false;
    a_play = reinterpret_cast<AnimPlay>(reinterpret_cast<void*>(GetProcAddress(m, "CustomAnim_Play")));
    a_stop = reinterpret_cast<AnimStop>(reinterpret_cast<void*>(GetProcAddress(m, "CustomAnim_Stop")));
    a_state = reinterpret_cast<AnimState>(reinterpret_cast<void*>(GetProcAddress(m, "CustomAnim_State")));
    return a_play && a_stop && a_state;
}
#include "movemote.inc"
double danced(double speed) { return mm::danced(speed); }
int song_speed() { return mm::g_paced ? g_speed_pct.load() : 100; }
#include "wheelpage.inc"
bool nw_on_foot() { Call p; if (!p.run(n_ped) || p.c.return_count < 2) return false; const Handle me = {p.c.returns[0], p.c.returns[1]}; return me.valid() && Call().h(me).yes(n_foot); }
#include "props.inc"             // Among Us characters, rings of light
std::string g_file;                                             // the emote that plays
#include "npc.inc"               // people nearby dance too
#include "react.inc"             // and react to it
#include "guns.inc"              // aiming and shooting while you dance
void show_props() {                                             // "Show props" was switched
    static int was = 1; const int now = g_props; if (now == was || mm::paused()) return; was = now;
    if (!now) pp::end(); else if (g_playing) pp::begin(g_file);
}
void stop_emote() { guns::off(); pp::end(); mm::reset(); if (a_stop) a_stop(); g_playing = false; sound(L""); }
bool again() {                                                  // the "last emote" key or buttons just went down, and an emote may start
    static bool kwas = true, pwas = true; const int kv = g_again_key.load(std::memory_order_relaxed), pv = g_again_pad.load(std::memory_order_relaxed); if (!kv && !pv) { kwas = pwas = true; return false; }
    bool k = kv > 0; for (int v = kv; v > 0; v >>= 8) k = k && key_down(v & 0xFF); const bool p = pv > 0 && (pk::held() & uint32_t(pv)) == uint32_t(pv);
    const bool hit = (k && !kwas) || (p && !pwas); kwas = k; pwas = p;
    return hit && !g_playing && g_last >= 0 && !nw_seen && !mm::paused() && !pausenative::pause_listening() && game_in_front();      // not with the wheel or a menu up
}
void VISE_CALL on_tick(void*, double dt) {
    nw_tick(); pk::want(g_playing || nw_seen || g_again_pad.load(std::memory_order_relaxed) || pausenative::pause_listening()); pausenative::pause_poll(); mm::pace(g_speed_pct); show_props(); npc::tick(dt); react::tick(dt); const long long ms = now_ms(); g_last_tick = ms;
    if (again()) { int none = -1; if (g_picked.compare_exchange_strong(none, g_last.load())) mlog("the last emote again"); }
    const int pick = g_picked.load(std::memory_order_relaxed) < 0 ? -1 : g_picked.exchange(-1); const bool props = pp::busy();
    if (pick < 0 && !g_playing && !props) return;               // most of the time: done
    Call cp; Handle ped;
    if (cp.run(n_ped) && cp.c.return_count >= 2) ped = {cp.c.returns[0], cp.c.returns[1]};
    if (!ped.valid()) return;
    const bool frozen = mm::paused(), front = game_in_front(); if (props) pp::tick(dt, frozen, {ped.a, ped.b}); if (pick < 0 && !g_playing) return;

    // Paused: scripts tick on, but nothing may end the emote. Keys from the menu count again only after they were let go once.
    static bool held = false, stop = false; static long long esc = 0;
    if (g_playing && frozen) { mm::tick(g_move.load() && mm::ready()); held = true; if (pick < 0) return; }
    const pk::State pad = pk::now(); const bool moves = front && wants_move(pad); if (front && (key_down(VK_ESCAPE) || key_down('P') || key_down('M'))) esc = ms;
    if (g_playing && (!front || (esc && ms - esc < 600))) held = true;      // tabbed out, or the pause menu may be on its way
    {                                                           // the stop keys and the stop buttons: all of a combination held, counted when the last one goes down
        static bool kwas = true, pwas = true; bool k = false; for (int v = g_stop_key.load(), n = 0; v > 0; v >>= 8, ++n) { const bool d = key_down(v & 0xFF); k = n ? k && d : d; }
        const uint32_t want = uint32_t(g_stop_pad.load()); const bool p = want && g_playing && (pad.held & want) == want;
        if (((k && !kwas) || (p && !pwas)) && !frozen && g_playing && front) stop = true;
        kwas = k; pwas = p || !g_playing;
    }
    static bool ewas = true, enter = false;                     // the button for getting into a car: F, Triangle or Y. It ends the emote with "Slide while emoting" too, so the way to the car is free
    { const bool d = front && (key_down('F') || (pad.held & pk::Y)); enter = d && !ewas && g_playing && !frozen && !held && !nw_seen && g_age > 0.4; ewas = d || !front || frozen || nw_seen; }
    if (held && !frozen && ms - esc > 600 && !moves) held = false;
    if (g_playing && !frozen) {
        g_age += dt;
        const bool moving = !held && moves, free = g_move.load() && mm::ready();      // free: allowed to walk
        if (!moving) g_armed = true;                            // keys held from before don't count
        const int st = a_state(); if (st == 1) { g_seen = true; g_lost = 0; } else g_lost += dt;
        const char* why = nullptr;                              // with "Slide while emoting" only these end it: knocked over, a car, swimming, a parachute
        if (free && g_age > 0.4) for (const Check& c : g_checks) if (c.moving && c.hash && Call().h(ped).yes(c.hash)) why = c.name;
        if (ped.a != g_who.a || ped.b != g_who.b) why = "another character"; else if (Call().h(ped).b(true).yes(n_dead)) why = "dead"; else if (stop) why = "the stop key"; else if (enter) why = "the button for getting into a car";
        else if (!why && moving && g_armed && g_age > 0.4 && !free) why = "moving"; else if (!why && st == -1) why = "CustomAnim refused, the reason is above";
        else if (!why && g_seen && g_lost > 0.1) why = "the game ended it";
        if (why) { mlog("stopped: %s", why); stop_emote(); }
        else if (!g_seen && g_age > 4.0 && !g_told) { g_told = true; mlog("emote never reported as running"); }
        if (g_playing && st == 1) { mm::tick(free); guns::tick(ped); }
    }
    stop = false; if (pick < 0) return;
    Emote e;
    { std::lock_guard<std::mutex> l(g_mu); if (pick >= int(g_list.size())) return; e = g_list[size_t(pick)]; }
    if (n_foot && !Call().h(ped).yes(n_foot)) { mlog("not on foot, no emote"); return; }
    if (Call().h(ped).b(true).yes(n_dead)) return;
    for (const Check& c : g_checks) if (c.hash && Call().h(ped).yes(c.hash)) { mlog("no emote right now: %s", c.name); return; }

    const int got = one::want("anims/" + e.file, "props3d/" + e.file.substr(0, e.file.rfind('.')) + ".rpl");      // unpacked on a thread of its own, ready a tick or two later
    if (!got) { int none = -1; g_picked.compare_exchange_strong(none, pick); return; }
    if (g_playing) stop_emote();
    if (got < 0) { mlog("%s is missing", e.file.c_str()); return; }
    if (!anim_ready()) { mlog("the animation player isn't loaded"); return; }
    const std::wstring f = g_dir + L"anims\\" + widen(e.file);      // the player asks for it by this name and gets it from the pack
    guns::step_in(); mm::begin(); mm::pace(g_speed_pct); g_who = ped;
    if (!a_play(f.c_str(), -1)) { mlog("%s would not start", e.file.c_str()); return; }
    mlog("playing %s", e.file.c_str());
    if (g_last.exchange(pick) != pick) SetEvent(g_save);
    g_playing = true; g_armed = g_seen = g_told = false; g_age = g_lost = 0;
    g_file = e.file; if (g_props) pp::begin(e.file); sound(sound_for(e));
}

// The game's own list of running screens. Byte +3A of an entry: 1 closed, 2 running (the game's own test, 0x6E5D0).
bool menu_open() {
    BYTE* g = mm::game(); if (!g) return false;
    const uint64_t m = sr::get<uint64_t>(uint64_t(g) + AT(0x999ABD8)), a = sr::get<uint64_t>(m + 0x20); const uint32_t n = sr::get<uint16_t>(m + 0x28); if (!m || !a || !n || n > 512) return false;
    static const uint32_t want[3] = {0x01C46AD2, 0x72417E17, 0x8646B488}; static std::atomic<uint32_t> at[3];      // pause_menu, settings_menu, map
    static std::atomic<uint64_t> looked{0}; const uint64_t t = GetTickCount64(), key = m ^ uint64_t(n) << 48 ^ (t / 100) << 20; const bool look = looked.exchange(key) != key;      // one that is not in the list is looked for ten times a second, and when the list grows
    for (int k = 0; k < 3; ++k) {
        uint32_t c = at[k];
        if (c >= n || sr::get<uint32_t>(a + c * 16ull) != want[k]) { if (!look) continue; for (c = 0; c < n && sr::get<uint32_t>(a + c * 16ull) != want[k]; ++c) {} if (c == n) continue; at[k] = c; }
        const uint64_t app = sr::get<uint64_t>(a + c * 16ull + 8); if (app && sr::get<uint8_t>(app + 0x3A) == 2) return true;
    }
    return false;
}
void menu_start() {                                             // our page in the game's Settings
    const auto hook = reinterpret_cast<pausenative::HostHook>(reinterpret_cast<void*>(GetProcAddress(one::host(), "EmoteHost_Hook")));
    mm::g_menu = menu_open; pk::start([](const char* t) { mlog("%s", t); }, [] { return raw_on(); }, [] { return g_raw_wheel ? "from the launcher" : g_raws ? "from the launcher, not used yet" : "from Windows"; });
    pausenative::pause_pad(pk::held, pk::name, pk::hide_all); ts_lb = [] { return (pk::held() & pk::LB) != 0; };
    static std::atomic<int>* const row[] = {&g_volume_pct, &g_speed_pct, &g_move, &g_props, &g_npc_copy, &g_npc_random, &g_animal_copy, &g_animal_random, &g_npc_react, &g_stop_key, &g_stop_pad, &g_again_key, &g_again_pad};
    pausenative::pause_start(EwGame(), hook, [](int id) { return row[id]->load(); }, [](int id, int v) { *row[id] = v; SetEvent(g_save); }, [](const char* t) { mlog("%s", t); });
}
}
vise_status_t VISE_CALL wheel_start(const vise_host_api_v1*, vise_plugin_info_v1*, HMODULE);
extern HMODULE g_one_me;
#ifdef ONE_TEST
extern "C" __declspec(dllexport) vise_status_t VISE_CALL vise_plugin_init(const vise_host_api_v1* h, vise_plugin_info_v1* i) { return one::begin(g_one_me) ? wheel_start(h, i, g_one_me) : VISE_ERR_NOT_FOUND; }
#endif
vise_status_t VISE_CALL wheel_start(const vise_host_api_v1* host, vise_plugin_info_v1* info, HMODULE me) {
#ifdef ONE_TEST
    gm::g_game = ew::EwGame(); gm::g_size = 184995840;                    // the tests bring a game of their own
#endif
    using namespace ew; g_module = me;
    if (!vise_host_compatible(host) || !info || !one::host()) return VISE_ERR_ABI_MISMATCH;      // only our own loader can start this
    *info = {sizeof(*info), VISE_ABI_MAJOR, VISE_ABI_MINOR, sv("mimi's emotes"), sv("1.2.0"), sv("mimi")};
    g_host = host;
    g_dir = one::g_data;
    load_settings(); load_list(); load_last();
    if (!g_count.load()) mlog("no emotes: the list in the file is empty");
    n_ped = resolve("PLAYER::PLAYER_PED_ID"); n_foot = resolve("PED::IS_PED_ON_FOOT"); n_dead = resolve("PED::IS_PED_DEAD_OR_DYING");
    for (Check& c : g_checks) c.hash = resolve(c.name);
    g_save = CreateEventW(nullptr, FALSE, FALSE, nullptr); g_snd_new = CreateEventW(nullptr, FALSE, FALSE, nullptr);
    nw_start(); menu_start(); pp::start(); npc::start(); react::start(); guns::start(reinterpret_cast<int (*)(uint32_t, const uint8_t*, uint32_t, void*, void**)>(reinterpret_cast<void*>(GetProcAddress(one::host(), "EmoteHost_Hook"))));
    if (host->register_tick(host->ctx, on_tick, nullptr, &g_tick) != VISE_OK) return VISE_ERR_INTERNAL;
    raw_on();
    HANDLE ready = CreateEventW(nullptr, TRUE, FALSE, nullptr);
    g_threads[0] = CreateThread(nullptr, 0, hook_thread, ready, 0, &g_hook_tid); WaitForSingleObject(ready, 2000); CloseHandle(ready);
    g_threads[1] = CreateThread(nullptr, 0, sound_thread, nullptr, 0, nullptr);
    g_threads[2] = CreateThread(nullptr, 0, save_thread, nullptr, 0, nullptr);
    mlog("loaded: hold Tab, press Q until EMOTES");
    return VISE_OK;
}
#ifdef ONE_TEST                                                 // the real thing runs until the game exits
VISE_PLUGIN_SHUTDOWN(const vise_host_api_v1* host) {
    using namespace ew;
    if (host && host->unregister_tick && g_tick.id) host->unregister_tick(host->ctx, g_tick);
    if (nw_on.exchange(false)) { nw_up = false; RT_reset(); ts_remove(); Sleep(50); RT_uninstall(); }
    react::trying(false); npc::stop(); mm::uninstall(); pausenative::pause_stop(); raw_off();
    g_stop = true; SetEvent(g_save); SetEvent(g_snd_new); PostThreadMessageW(g_hook_tid, WM_QUIT, 0, 0);
    for (HANDLE& t : g_threads) if (t) { WaitForSingleObject(t, 2000); CloseHandle(t); t = nullptr; }
}
#endif
