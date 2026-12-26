// one.inc: everything the mod carries is inside mimis-emotes.asi itself (pack.inc). This is what the rest of the mod sees of it.
// The one folder we write to is mimis-emotes\ next to the file:  settings.ini, log.txt, and cache\ (made anew after an update, may be deleted any time).
#pragma once
#include <windows.h>
#include <cstdint>
#include <string>
#include <vector>
namespace one {
extern std::wstring g_data, g_cache;                                    // both with a backslash at the end
bool begin(HMODULE me);                                                 // finds the pack and the folder; false: g_why says what is wrong
bool has(const std::string& name);                                      // names as in the pack: "anims/x.ewan"
bool read(const std::string& name, std::string& out);                   // unpacks right now, any thread
int want(const std::string& anim, const std::string& more);             // unpacks both on a thread of its own: 1 there, 0 ask again next tick, -1 there is no such anim. more may be ""
std::string take(const std::string& name);                              // what want() brought, or unpacked now; "" if there is none
HMODULE host(); HMODULE anim();                                         // who has EmoteHost_*, and CustomAnim_*
std::string low(std::string s);
}
