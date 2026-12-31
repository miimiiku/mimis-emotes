// onefile.inc: the pack, our folder, and the animation player (CustomAnim, made to read from the pack). Included by EmoteHost.cpp only.
#include "one.inc"
#include "pack.inc"
#include <memory>
#include <mutex>
namespace one {
std::wstring g_data, g_cache, g_file, g_dir, g_root; const char* g_why = ""; HMODULE g_me = nullptr, g_player = nullptr; bool g_first = false, g_carried = false, g_updated = false;
typedef std::shared_ptr<const std::string> Blob;
std::string low(std::string s) { for (char& c : s) if (c >= 'A' && c <= 'Z') c += 32; else if (c == '\\') c = '/'; return s; }
bool has(const std::string& n) { return pack::has(low(n).c_str()); }
bool read(const std::string& n, std::string& out) { std::vector<uint8_t> v; out.clear(); if (!pack::read(low(n).c_str(), v)) return false; out.assign(reinterpret_cast<const char*>(v.data()), v.size()); return true; }
#ifdef ONE_TEST
HMODULE host() { return GetModuleHandleW(L"EmoteHost.asi"); } HMODULE anim() { return GetModuleHandleW(L"CustomAnim.asi"); }
#else
HMODULE host() { return g_me; } HMODULE anim() { return g_player; }
#endif

// ---- files on disk
bool slurp(const std::wstring& p, std::string& o, DWORD most) {
    o.clear(); HANDLE f = CreateFileW(p.c_str(), GENERIC_READ, FILE_SHARE_READ | FILE_SHARE_WRITE, nullptr, OPEN_EXISTING, 0, nullptr); if (f == INVALID_HANDLE_VALUE) return false;
    LARGE_INTEGER z{}; DWORD got = 0; bool ok = GetFileSizeEx(f, &z) && z.QuadPart <= most; if (ok) { o.resize(size_t(z.QuadPart)); ok = !z.QuadPart || (ReadFile(f, o.data(), DWORD(o.size()), &got, nullptr) && got == o.size()); } CloseHandle(f); return ok;
}
bool spit(const std::wstring& p, const std::string& s) { HANDLE f = CreateFileW(p.c_str(), GENERIC_WRITE, FILE_SHARE_READ, nullptr, CREATE_ALWAYS, 0, nullptr); if (f == INVALID_HANDLE_VALUE) return false; DWORD w = 0; const bool ok = (s.empty() || WriteFile(f, s.data(), DWORD(s.size()), &w, nullptr)) && w == s.size(); CloseHandle(f); return ok; }
bool there(const std::wstring& p) { return GetFileAttributesW(p.c_str()) != INVALID_FILE_ATTRIBUTES; }
bool usable(const std::wstring& d) {                                    // can we make this folder and write in it
    CreateDirectoryW(d.c_str(), nullptr); const std::wstring t = d + L"write-test.tmp"; if (!spit(t, "x")) return false; DeleteFileW(t.c_str()); return true;
}
bool ascii(const std::wstring& s) { for (wchar_t c : s) if (c < 32 || c > 126) return false; return !s.empty(); }
std::wstring env(const wchar_t* k) { wchar_t b[1024]; const DWORD n = GetEnvironmentVariableW(k, b, 1024); return n && n < 1024 ? std::wstring(b, n) : L""; }
void wipe(const std::wstring& d, int deep) {                            // only ever called on our own cache folder
    WIN32_FIND_DATAW f; HANDLE h = FindFirstFileW((d + L"*").c_str(), &f); if (h == INVALID_HANDLE_VALUE) return;
    do { if (!wcscmp(f.cFileName, L".") || !wcscmp(f.cFileName, L"..") || (f.dwFileAttributes & FILE_ATTRIBUTE_REPARSE_POINT)) continue;
        if (f.dwFileAttributes & FILE_ATTRIBUTE_DIRECTORY) { if (deep) { wipe(d + f.cFileName + L"\\", deep - 1); RemoveDirectoryW((d + f.cFileName).c_str()); } } else DeleteFileW((d + f.cFileName).c_str());
    } while (FindNextFileW(h, &f)); FindClose(h);
}
bool put_file(const std::wstring& to, const std::string& want) {         // there already and the same: left alone
    std::string is; return (slurp(to, is, 64u << 20) && is == want) || (spit(to, want) && slurp(to, is, 64u << 20) && is == want);
}
const char* const kSettings =
    "[EmoteWheel]\r\n; Most of these are in the game: pause menu, Settings, mimi's emotes\r\n"
    "; song volume 0-100\r\nvolume=40\r\n; how fast emotes and their songs play, 50-150 per cent\r\nspeed=100\r\n; 1 = slide around while emoting, 0 = moving stops the emote\r\nmove_while_emoting=1\r\n; 1 = show the props of emotes, 0 = no props\r\nprops=1\r\n"
    "; 1 = people nearby do the emote you do\r\nnpc_copy=0\r\n; 1 = everyone nearby does a random emote of their own\r\nnpc_random=0\r\n; the same two for animals\r\nanimal_copy=0\r\nanimal_random=0\r\n; 1 = people near you react to your emote: they cheer and dance along, a few get angry\r\nnpc_react=0\r\n"
    "; stop key and controller button\r\nstop_key=90\r\nstop_pad=8192\r\n; key and controller button that play the last emote again, 0 = not set\r\nlast_emote_key=0\r\nlast_emote_pad=0\r\n; how bright the blue light of I'm a Mystery is, 0 = off\r\nglow_light=30\r\n; 1 = write down much more in log.txt, for finding problems\r\nlog=0\r\n";
bool begin(HMODULE me) {
    if (!g_data.empty()) return !*g_why; g_me = me;
    std::vector<wchar_t> p(32768); const DWORD n = GetModuleFileNameW(me, p.data(), 32767); g_file.assign(p.data(), n);
    g_dir = g_file.substr(0, g_file.find_last_of(L"\\/") + 1); g_root = g_dir.size() > 1 ? g_dir.substr(0, g_dir.find_last_of(L"\\/", g_dir.size() - 2) + 1) : g_dir;
    const std::wstring local = env(L"LOCALAPPDATA"), temp = env(L"TEMP"); bool ok = false;
    for (const std::wstring& b : {g_dir, local.empty() ? local : local + L"\\", temp.empty() ? temp : temp + L"\\"}) if (!b.empty() && usable(b + L"mimis-emotes\\")) { g_data = b + L"mimis-emotes\\"; ok = true; break; }
    if (!ok) { g_data = g_dir + L"mimis-emotes\\"; g_cache = g_data + L"cache\\"; g_why = "no folder can be written to"; return false; }
    g_cache = g_data + L"cache\\"; CreateDirectoryW(g_cache.c_str(), nullptr);
    if (!pack::open(g_file.c_str())) { g_why = "mimis-emotes.asi is damaged or was not downloaded completely"; return false; }
    char id[40]; snprintf(id, sizeof id, "%016llX %u\r\n", static_cast<unsigned long long>(pack::id()), pack::count()); std::string was;
    if (!slurp(g_cache + L"version.txt", was, 100) || was != id) { g_updated = !was.empty(); wipe(g_cache, 1); spit(g_cache + L"version.txt", id); }      // also gives the crash guards a fresh start
    if (!there(g_data + L"settings.ini")) { g_first = true; std::string old;      // an earlier install of many files: its settings are read, nothing of it is changed
        g_carried = slurp(g_root + L"plugins\\EmoteWheel\\settings.ini", old, 1 << 16) && old.find("[EmoteWheel]") != std::string::npos; spit(g_data + L"settings.ini", g_carried ? old : kSettings); }
    return true;
}
// A folder for the models. The game opens those itself, by a plain ASCII path under 200 letters. "" if there is none.
std::wstring model_folder() {
    const auto good = [](std::wstring d) { CreateDirectoryW(d.c_str(), nullptr); if (!usable(d)) return std::wstring(); if (ascii(d) && d.size() < 130) return d;
        wchar_t s[600]; const DWORD n = GetShortPathNameW(d.c_str(), s, 600); std::wstring r = n && n < 600 ? std::wstring(s, n) : L""; if (!r.empty() && r.back() != L'\\') r += L'\\'; return ascii(r) && r.size() < 130 ? r : std::wstring(); };
    std::wstring d = good(g_cache + L"models\\"); if (!d.empty()) return d;
    for (const wchar_t* e : {L"LOCALAPPDATA", L"PUBLIC", L"ProgramData"}) { const std::wstring b = env(e); if (b.empty() || !ascii(b)) continue; CreateDirectoryW((b + L"\\mimis-emotes").c_str(), nullptr); d = good(b + L"\\mimis-emotes\\models\\"); if (!d.empty()) return d; }
    return L"";
}

// ---- unpacking away from the game's threads
std::mutex g_mu; std::string g_names[2]; Blob g_blob[2]; std::atomic<int> g_state{0}; unsigned g_ask = 0;       // g_state: 0 nothing, 1 busy, 2 done
struct Job { std::string n[2]; unsigned id; };
DWORD WINAPI unpack(LPVOID a) {
    std::unique_ptr<Job> j(static_cast<Job*>(a)); Blob b[2]; for (int i = 0; i < 2; ++i) { auto s = std::make_shared<std::string>(); if (!j->n[i].empty() && read(j->n[i], *s)) b[i] = s; }
    std::lock_guard<std::mutex> l(g_mu); if (j->id == g_ask) { g_blob[0] = b[0]; g_blob[1] = b[1]; g_state = 2; } return 0;
}
int want(const std::string& a, const std::string& m) {
    const std::string x = low(a), y = low(m); std::unique_lock<std::mutex> l(g_mu);
    if (g_state && g_names[0] == x && (g_names[1] == y || y.empty())) return g_state == 1 ? 0 : g_blob[0] ? 1 : -1;
    if (!pack::has(x.c_str())) return -1;
    g_names[0] = x; g_names[1] = pack::has(y.c_str()) ? y : ""; g_blob[0].reset(); g_blob[1].reset(); g_state = 1; Job* j = new Job{{x, g_names[1]}, ++g_ask}; if (g_names[1] != y) g_names[1] = y; l.unlock();
#ifndef ONE_TEST
    if (HANDLE t = CreateThread(nullptr, 0, unpack, j, 0, nullptr)) { CloseHandle(t); return 0; }
#endif
    unpack(j); return want(a, m);
}
Blob held(const std::string& n) { std::lock_guard<std::mutex> l(g_mu); if (g_state == 2) for (int i = 0; i < 2; ++i) if (g_blob[i] && g_names[i] == n) return g_blob[i]; return nullptr; }
std::string take(const std::string& name) {
    const std::string n = low(name); Blob b = held(n); std::string s; if (!b) { read(n, s); return s; }
    { std::lock_guard<std::mutex> l(g_mu); if (g_blob[1] == b) g_blob[1].reset(); }      // the movement of props is only read once and is big
    return b.use_count() == 1 ? std::move(const_cast<std::string&>(*b)) : *b;
}

// ---- CustomAnim reads its animation with _wfopen, fread, fseek, ftell, fclose, and two settings. Those five and three more entries of its own import table lead here.
struct Mem { Blob b; size_t at; }; Mem g_open[8]; std::mutex g_openmu;
bool ours(void* f) { return f >= g_open && f < g_open + 8; }
void* (__cdecl* o_open)(const wchar_t*, const wchar_t*); size_t (__cdecl* o_read)(void*, size_t, size_t, void*); int (__cdecl* o_seek)(void*, long, int); long (__cdecl* o_tell)(void*); int (__cdecl* o_close)(void*);
void* __cdecl m_open(const wchar_t* p, const wchar_t* mode) {
    if (!p || !mode || mode[0] != L'r') return nullptr;                 // it has nothing to write
    const wchar_t* s = wcsrchr(p, L'\\'); s = s ? s + 1 : p; std::string n = "anims/"; for (; *s; ++s) { if (*s > 126) return nullptr; n += char(*s); } n = low(n);
    Blob b = held(n); if (!b) { auto v = std::make_shared<std::string>(); if (!read(n, *v)) return nullptr; b = v; }
    std::lock_guard<std::mutex> l(g_openmu); for (Mem& m : g_open) if (!m.b) { m.b = b; m.at = 0; return &m; } return nullptr;
}
size_t __cdecl m_read(void* o, size_t z, size_t n, void* f) { if (!ours(f)) return o_read(o, z, n, f); Mem& m = *static_cast<Mem*>(f); if (!z || !n) return 0; const size_t left = m.at < m.b->size() ? m.b->size() - m.at : 0; if (n > left / z) n = left / z; memcpy(o, m.b->data() + m.at, n * z); m.at += n * z; return n; }
int __cdecl m_seek(void* f, long d, int from) { if (!ours(f)) return o_seek(f, d, from); Mem& m = *static_cast<Mem*>(f); const long long t = (from == 1 ? (long long)m.at : from == 2 ? (long long)m.b->size() : 0) + d; if (t < 0) return -1; m.at = size_t(t); return 0; }
long __cdecl m_tell(void* f) { return ours(f) ? long(static_cast<Mem*>(f)->at) : o_tell(f); }
int __cdecl m_close(void* f) { if (!ours(f)) return o_close(f); std::lock_guard<std::mutex> l(g_openmu); static_cast<Mem*>(f)->b.reset(); return 0; }
BOOL WINAPI m_mkdir(LPCWSTR, LPSECURITY_ATTRIBUTES) { return TRUE; }
DWORD WINAPI m_text(LPCWSTR, LPCWSTR key, LPCWSTR miss, LPWSTR o, DWORD n, LPCWSTR) { const wchar_t* s = key && !wcscmp(key, L"key") ? L"off" : miss ? miss : L""; DWORD i = 0; for (; s[i] && i + 1 < n; ++i) o[i] = s[i]; if (n) o[i] = 0; return i; }      // no test key
UINT WINAPI m_int(LPCWSTR, LPCWSTR, INT miss, LPCWSTR) { return UINT(miss); }
bool rewire(HMODULE h) {                                                // all or nothing, and only on a file whose table looks as it should
    BYTE* b = reinterpret_cast<BYTE*>(h); const auto* nt = reinterpret_cast<const IMAGE_NT_HEADERS64*>(b + reinterpret_cast<IMAGE_DOS_HEADER*>(b)->e_lfanew); const DWORD d = nt->OptionalHeader.DataDirectory[IMAGE_DIRECTORY_ENTRY_IMPORT].VirtualAddress; if (!d) return false;
    struct W { const char* name; void* to; void** old; void** slot; } w[] = {{"_wfopen", (void*)m_open, (void**)&o_open, nullptr}, {"fread", (void*)m_read, (void**)&o_read, nullptr}, {"fseek", (void*)m_seek, (void**)&o_seek, nullptr}, {"ftell", (void*)m_tell, (void**)&o_tell, nullptr}, {"fclose", (void*)m_close, (void**)&o_close, nullptr},
        {"CreateDirectoryW", (void*)m_mkdir, nullptr, nullptr}, {"GetPrivateProfileStringW", (void*)m_text, nullptr, nullptr}, {"GetPrivateProfileIntW", (void*)m_int, nullptr, nullptr}};
    for (auto* i = reinterpret_cast<const IMAGE_IMPORT_DESCRIPTOR*>(b + d); i->Name; ++i) { if (!i->OriginalFirstThunk) return false; auto* n = reinterpret_cast<const IMAGE_THUNK_DATA64*>(b + i->OriginalFirstThunk); auto* s = reinterpret_cast<void**>(b + i->FirstThunk);
        for (; n->u1.AddressOfData; ++n, ++s) if (!(n->u1.Ordinal & IMAGE_ORDINAL_FLAG64)) for (W& x : w) if (!strcmp(x.name, reinterpret_cast<const char*>(b + n->u1.AddressOfData + 2))) x.slot = s; }
    for (W& x : w) if (!x.slot) return false;
    for (W& x : w) { DWORD o; if (x.old) *x.old = *x.slot; if (!VirtualProtect(x.slot, 8, PAGE_READWRITE, &o)) return false; *x.slot = x.to; VirtualProtect(x.slot, 8, o, &o); } return true;
}
const char* player() {                                                  // "" = loaded and reading from the pack. Not named .asi or .dll, so no launcher takes it for a mod
    std::string f; const std::wstring p = g_cache + L"player.bin"; if (!read("customanim/customanim.asi", f)) return "the animation player is missing in the file"; if (!put_file(p, f)) return "the animation player could not be unpacked";
    HMODULE h = LoadLibraryExW(p.c_str(), nullptr, LOAD_WITH_ALTERED_SEARCH_PATH); if (!h) return "Windows would not load the animation player (blocked by antivirus?)"; if (!rewire(h)) return "the animation player is not the one we ship"; g_player = h; return "";
}
}
