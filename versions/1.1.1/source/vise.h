// vise.h - rebuilt from how EmoteHost.cpp fills it in and from the v2.6 EmoteWheel.asi. Only what these two plugins use.
#pragma once
#include <cstdint>
#include <cstddef>
#define VISE_CALL __cdecl
#define VISE_ABI_MAJOR 1
#define VISE_ABI_MINOR 1
#define VISE_NATIVE_MAX_ARGS 32
typedef enum { VISE_OK = 0, VISE_ERR_INVALID_ARG = 1, VISE_ERR_ABI_MISMATCH = 2, VISE_ERR_NOT_FOUND, VISE_ERR_NOT_SUPPORTED, VISE_ERR_UNAVAILABLE, VISE_ERR_OUT_OF_MEMORY, VISE_ERR_INTERNAL } vise_status_t;
typedef enum { VISE_LOG_DEBUG = 1, VISE_LOG_INFO = 2 } vise_log_level_t;
typedef struct { const char* data; size_t len; } vise_str_view_t;
typedef struct { uint32_t id, gen; } vise_handle_t;
typedef struct { uint32_t size, arg_count, return_count, reserved; uint64_t args[VISE_NATIVE_MAX_ARGS], returns[4]; } vise_native_ctx_v1;
typedef void(VISE_CALL* vise_tick_fn)(void*, double);
typedef void(VISE_CALL* vise_ui_fn)(void*);
typedef struct {
    uint32_t size; uint16_t abi_major, abi_minor; void* ctx;
    void(VISE_CALL* log)(void*, vise_log_level_t, vise_str_view_t);
    vise_status_t(VISE_CALL* register_tick)(void*, vise_tick_fn, void*, vise_handle_t*);
    vise_status_t(VISE_CALL* unregister_tick)(void*, vise_handle_t);
    vise_status_t(VISE_CALL* query_capability)(void*, vise_str_view_t, int32_t*);
    vise_status_t(VISE_CALL* register_ui)(void*, vise_str_view_t, vise_ui_fn, void*, vise_handle_t*);
    vise_status_t(VISE_CALL* unregister_ui)(void*, vise_handle_t);
    vise_status_t(VISE_CALL* invoke_native)(void*, uint64_t, vise_native_ctx_v1*);
    vise_status_t(VISE_CALL* invoke_iface)(void*, uint32_t, uint32_t, vise_native_ctx_v1*);
    vise_status_t(VISE_CALL* resolve_native_name)(void*, vise_str_view_t, uint64_t*);
} vise_host_api_v1;
typedef struct { uint32_t size; uint16_t abi_major, abi_minor; vise_str_view_t name, version, author; } vise_plugin_info_v1;
typedef vise_status_t(VISE_CALL* vise_plugin_entry_fn)(const vise_host_api_v1*, vise_plugin_info_v1*);
static_assert(sizeof(vise_host_api_v1) == 0x58 && offsetof(vise_host_api_v1, invoke_native) == 0x40 && sizeof(vise_plugin_info_v1) == 0x38, "layout");
static_assert(sizeof(vise_native_ctx_v1) == 0x130 && offsetof(vise_native_ctx_v1, args) == 0x10 && offsetof(vise_native_ctx_v1, returns) == 0x110, "layout");
inline bool vise_host_compatible(const vise_host_api_v1* h) { return h && h->size >= sizeof(vise_host_api_v1) && h->abi_major == VISE_ABI_MAJOR && h->abi_minor >= VISE_ABI_MINOR; }
#define VISE_PLUGIN_ENTRY extern "C" __declspec(dllexport) vise_status_t VISE_CALL vise_plugin_init
#define VISE_PLUGIN_SHUTDOWN extern "C" __declspec(dllexport) void VISE_CALL vise_plugin_shutdown
