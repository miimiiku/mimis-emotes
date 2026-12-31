// saferead.inc: reads game memory without any system call and without ever crashing. A read costs about a nanosecond.
// The loads sit in three tiny functions with their own SEH entry: if the address is gone, the handler makes the function return false.
#pragma once
#include "gamemap.h"
#include <windows.h>
#include <cstdint>
#include <cstring>
extern "C" {
bool sr_r4(const void* p, void* out);
bool sr_r8(const void* p, void* out);
bool sr_rn(const void* p, void* out, size_t n);
extern const uint8_t sr_fail[];
__attribute__((used)) inline EXCEPTION_DISPOSITION sr_handler(EXCEPTION_RECORD* r, void*, CONTEXT* c, void*) {
    if (r->ExceptionFlags & 6) return ExceptionContinueSearch;            // unwinding, not ours
    const DWORD k = r->ExceptionCode; if (k != 0xC0000005 && k != 0x80000001 && k != 0xC0000006) return ExceptionContinueSearch;   // access, guard page, page-in error
    c->Rip = (DWORD64)sr_fail; return ExceptionContinueExecution;
}
}
__asm__(
    ".text\n.p2align 4\n"
    ".globl sr_r4\n.def sr_r4; .scl 2; .type 32; .endef\n.seh_proc sr_r4\nsr_r4:\n.seh_handler sr_handler, @except\n.seh_endprologue\n movl (%rcx), %eax\n movl %eax, (%rdx)\n movb $1, %al\n ret\n.seh_endproc\n.p2align 4\n"
    ".globl sr_r8\n.def sr_r8; .scl 2; .type 32; .endef\n.seh_proc sr_r8\nsr_r8:\n.seh_handler sr_handler, @except\n.seh_endprologue\n movq (%rcx), %rax\n movq %rax, (%rdx)\n movb $1, %al\n ret\n.seh_endproc\n.p2align 4\n"
    ".globl sr_rn\n.def sr_rn; .scl 2; .type 32; .endef\n.seh_proc sr_rn\nsr_rn:\n.seh_handler sr_handler, @except\n.seh_endprologue\n"
    "1: cmpq $8, %r8\n jb 2f\n movq (%rcx), %rax\n movq %rax, (%rdx)\n addq $8, %rcx\n addq $8, %rdx\n subq $8, %r8\n jmp 1b\n"
    "2: testq %r8, %r8\n je 3f\n movb (%rcx), %al\n movb %al, (%rdx)\n incq %rcx\n incq %rdx\n decq %r8\n jmp 2b\n3: movb $1, %al\n ret\n.seh_endproc\n"
    ".globl sr_fail\nsr_fail:\n xorl %eax, %eax\n ret\n");
namespace sr {
inline bool sane(uint64_t p) { return p - 0x10000 < 0x7FFFFFFE0000ull; }
inline bool read(uint64_t p, void* o, size_t n) { return sane(p) && (n == 8 ? sr_r8((const void*)p, o) : n == 4 ? sr_r4((const void*)p, o) : sr_rn((const void*)p, o, n)); }
template <class T> inline T get(uint64_t p, T d = T()) { T v; return read(p, &v, sizeof v) ? v : d; }
}
