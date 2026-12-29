# CustomAnim.asi, rebuilt from the released file. Reconstructed code, not the original source text.
# Built by build.sh; the result is checked against the released file byte for byte.
  .file "customanim.cpp"
  .intel_syntax noprefix
  .text
  .p2align 4

# ---- now_seconds  (158 bytes)
now_seconds:
  push rsi
  push rbx
  sub rsp, 0x38
  movzx eax, byte ptr [rip + var_c60e0]
  lea rbx, [rsp + 0x28]
  test al, al
  jne L13be
  lea rsi, [rip + var_c60e0]
  lea rbx, [rsp + 0x28]
  mov rcx, rsi
  call __cxa_guard_acquire
  test eax, eax
  jne L13e8
L13be:
  mov rcx, rbx
  call qword ptr [rip + __imp_QueryPerformanceCounter]
  pxor xmm0, xmm0
  cvtsi2sd xmm0, qword ptr [rsp + 0x28]
  mulsd xmm0, qword ptr [rip + var_c60e8]
  add rsp, 0x38
  pop rbx
  pop rsi
  ret 
  .byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00  # nop dword ptr [rax]
L13e8:
  mov rcx, rbx
  call qword ptr [rip + __imp_QueryPerformanceFrequency]
  pxor xmm1, xmm1
  movsd xmm0, qword ptr [rip + num_42ff0]  # 1
  mov rcx, rsi
  cvtsi2sd xmm1, qword ptr [rsp + 0x28]
  divsd xmm0, xmm1
  movsd qword ptr [rip + var_c60e8], xmm0
  call __cxa_guard_release
  jmp L13be
  mov rbx, rax
  mov rcx, rsi
  call __cxa_guard_abort
  mov rcx, rbx
  call _Unwind_Resume
  nop 
  .p2align 4

# ---- fn_1430  (22 bytes)
fn_1430:
  sub rsp, 0x28
  lea rcx, [rip + var_51360]
  call __gthr_win32_mutex_destroy
  nop 
  add rsp, 0x28
  ret 
  .p2align 4

# ---- fn_1450  (1428 bytes)
fn_1450:
  push r15
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x568
  movups xmmword ptr [rsp + 0x550], xmm6
  mov rsi, qword ptr [rip + __imp_VirtualProtect]
  mov r8d, 0x40
  mov qword ptr [rip + var_553e8], 0
  mov dword ptr [rsp + 0x5b8], edx
  mov r12, rcx
  mov rcx, qword ptr [rcx]
  lea r9, [rsp + 0x58]
  mov qword ptr [rsp + 0x58], 0
  mov edx, 8
  mov dword ptr [rsp + 0x54], 0
  call rsi
  test eax, eax
  je L1955
  cmp dword ptr [rsp + 0x5b8], 2
  jne L199e
  mov rcx, qword ptr [r12 + 0x18]
  lea r9, [rsp + 0x5c]
  mov r8d, 0x40
  mov edx, 8
  call rsi
  mov r13d, eax
  test eax, eax
  je L19cb
  mov rax, qword ptr [rip + __imp_GetCurrentThread]
  mov r13d, 1
  mov qword ptr [rsp + 0x28], rax
  call rax
  mov rcx, rax
  call qword ptr [rip + __imp_GetThreadPriority]
  mov dword ptr [rsp + 0x3c], eax
L1506:
  mov dword ptr [rsp + 0x40], 0x14
  mov rdi, qword ptr [rip + __imp_GetCurrentProcessId]
  mov dword ptr [rsp + 0x44], r13d
  mov qword ptr [rsp + 0x48], rsi
  nop 
L1520:
  xor edx, edx
  mov ecx, 4
  call CreateToolhelp32Snapshot
  mov rbp, rax
  cmp rax, -1
  je L198a
  lea r13, [rsp + 0x60]
  mov rcx, rax
  mov dword ptr [rsp + 0x60], 0x1c
  mov rdx, r13
  call Thread32First
  mov ebx, eax
  test eax, eax
  je L191e
  mov r14, qword ptr [rip + __imp_GetCurrentThreadId]
  xor ebx, ebx
  jmp L157f
  .byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr cs:[rax + rax]
L1570:
  mov rdx, r13
  mov rcx, rbp
  call Thread32Next
  test eax, eax
  je L15d8
L157f:
  mov esi, dword ptr [rsp + 0x6c]
  call rdi
  cmp esi, eax
  jne L1570
  mov esi, dword ptr [rsp + 0x68]
  call r14
  cmp esi, eax
  je L1570
  cmp ebx, 0x7ff
  jg L1570
  xor edx, edx
  mov r8d, dword ptr [rsp + 0x68]
  mov ecx, 0xa
  call qword ptr [rip + __imp_OpenThread]
  test rax, rax
  je L1570
  movsxd rcx, ebx
  lea rdx, [rip + var_513e0]
  add ebx, 1
  mov qword ptr [rdx + rcx*8], rax
  mov rdx, r13
  mov rcx, rbp
  call Thread32Next
  test eax, eax
  jne L157f
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L15d8:
  mov rcx, rbp
  mov rsi, qword ptr [rip + __imp_CloseHandle]
  call rsi
  mov rax, qword ptr [rsp + 0x28]
  call rax
  mov edx, 0xf
  mov rcx, rax
  mov rax, qword ptr [rip + __imp_SetThreadPriority]
  mov qword ptr [rsp + 0x30], rax
  call rax
  call now_seconds
  movupd xmm6, xmm0
  test ebx, ebx
  jle L1848
  lea r13, [rip + var_513e0]
  movsxd rax, ebx
  mov rbp, qword ptr [rip + __imp_SuspendThread]
  mov qword ptr [rsp + 0x20], rax
  mov r14, r13
  lea r15, [r13 + rax*8]
  jmp L1641
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L1638:
  add r14, 8
  cmp r14, r15
  je L1661
L1641:
  mov rcx, qword ptr [r14]
  call rbp
  cmp eax, -1
  jne L1638
  mov rcx, qword ptr [r14]
  add r14, 8
  call rsi
  mov qword ptr [r14 - 8], 0
  cmp r14, r15
  jne L1641
L1661:
  mov r14d, 1
  lea rbp, [rip + var_513d8]
  lea r15, [rsp + 0x80]
  jmp L1697
  .byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop dword ptr [rax + rax]
L1680:
  mov eax, 1
L1685:
  cmp ebx, r14d
  setg dl
  add r14, 1
  test dl, al
  je L1840
L1697:
  mov rcx, qword ptr [rbp + r14*8]
  test rcx, rcx
  je L1680
  mov dword ptr [rsp + 0xb0], 0x100001
  mov rdx, r15
  call qword ptr [rip + __imp_GetThreadContext]
  test eax, eax
  je L1680
  mov rdx, qword ptr [rsp + 0x178]
  mov rax, qword ptr [r12]
  cmp rax, rdx
  jae L1818
  add rax, 8
  cmp rdx, rax
  jae L1818
  cmp dword ptr [rsp + 0x5b8], 2
  jne L16fa
  xor eax, eax
L16e7:
  mov rcx, qword ptr [r12 + 0x18]
  cmp rcx, rdx
  jae L1685
  add rcx, 8
  cmp rdx, rcx
  jae L1685
L16fa:
  mov byte ptr [rsp + 0x3b], 0
  xor r14d, r14d
L1702:
  mov rax, qword ptr [rsp + 0x20]
  lea rbp, [rip + var_513e0]
  lea r15, [r13 + rax*8]
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L1718:
  mov rcx, qword ptr [rbp]
  test rcx, rcx
  je L1727
  call qword ptr [rip + __imp_ResumeThread]
L1727:
  add rbp, 8
  cmp rbp, r15
  jne L1718
  call now_seconds
  subsd xmm0, xmm6
  mulsd xmm0, qword ptr [rip + num_42ff8]  # 1000
  comisd xmm0, qword ptr [rip + var_553e8]
  jbe L1753
  movsd qword ptr [rip + var_553e8], xmm0
L1753:
  mov dword ptr [rip + var_553e0], ebx
  mov rax, qword ptr [rsp + 0x28]
  lea rbx, [rip + var_513e0]
  call rax
  mov edx, dword ptr [rsp + 0x3c]
  mov rcx, rax
  mov rax, qword ptr [rsp + 0x30]
  call rax
  mov rax, qword ptr [rsp + 0x20]
  lea rbp, [r13 + rax*8]
  nop 
L1780:
  mov rcx, qword ptr [rbx]
  test rcx, rcx
  je L178a
  call rsi
L178a:
  add rbx, 8
  cmp rbx, rbp
  jne L1780
  test r14b, r14b
  jne L17b5
  mov ecx, 1
  call qword ptr [rip + __imp_Sleep]
  sub dword ptr [rsp + 0x40], 1
  je L17b5
  cmp byte ptr [rsp + 0x3b], 0
  je L1520
L17b5:
  mov r13d, dword ptr [rsp + 0x44]
  mov rsi, qword ptr [rsp + 0x48]
L17bf:
  mov rbp, qword ptr [rip + __imp_GetCurrentProcess]
  mov rdi, qword ptr [rip + __imp_FlushInstructionCache]
  lea r14, [rsp + 0x54]
L17d2:
  movsxd rax, r13d
  mov edx, 8
  mov r9, r14
  mov rbx, rax
  mov r8d, dword ptr [rsp + rax*4 + 0x58]
  neg rbx
  and ebx, 0x18
  add rbx, r12
  mov rcx, qword ptr [rbx]
  call rsi
  mov rbx, qword ptr [rbx]
  call rbp
  mov r8d, 8
  mov rcx, rax
  mov rdx, rbx
  call rdi
  test r13d, r13d
  je L1969
  xor r13d, r13d
  jmp L17d2
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L1818:
  cmp dword ptr [rsp + 0x5b8], 2
  mov eax, 1
  je L16e7
  cmp ebx, r14d
  setg dl
  add r14, 1
  test dl, al
  jne L1697
  nop dword ptr [rax]
L1840:
  test al, al
  je L16fa
L1848:
  mov r11d, dword ptr [rsp + 0x5b8]
  mov rdx, r12
  xor ecx, ecx
  jmp L186c
  .byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr [rax + rax]
L1860:
  add ecx, 1
  add rdx, 0x18
  cmp r11d, ecx
  je L18c8
L186c:
  mov r8, qword ptr [rdx + 8]
  mov r9, qword ptr [rdx]
  mov r10, qword ptr [rdx + 0x10]
  mov rax, r8
  lock cmpxchg qword ptr [r9], r10
  je L1860
  cmp dword ptr [rsp + 0x5b8], ecx
  sete byte ptr [rsp + 0x3b]
  je L18c8
  test ecx, ecx
  je L19c1
  mov rcx, qword ptr [r12]
  mov rax, qword ptr [r12 + 0x10]
  mov rdx, qword ptr [r12 + 8]
  lock cmpxchg qword ptr [rcx], rdx
L18aa:
  test ebx, ebx
  jle L18d1
L18ae:
  movsxd rax, ebx
  mov r14d, 1
  lea r13, [rip + var_513e0]
  mov qword ptr [rsp + 0x20], rax
  jmp L1702
L18c8:
  mov byte ptr [rsp + 0x3b], 1
  test ebx, ebx
  jg L18ae
L18d1:
  mov r13d, dword ptr [rsp + 0x44]
  mov rsi, qword ptr [rsp + 0x48]
  call now_seconds
  subsd xmm0, xmm6
  mulsd xmm0, qword ptr [rip + num_42ff8]  # 1000
  comisd xmm0, qword ptr [rip + var_553e8]
  jbe L18fe
  movsd qword ptr [rip + var_553e8], xmm0
L18fe:
  mov dword ptr [rip + var_553e0], ebx
  mov rax, qword ptr [rsp + 0x28]
  call rax
  mov edx, dword ptr [rsp + 0x3c]
  mov rcx, rax
  mov rax, qword ptr [rsp + 0x30]
  call rax
  jmp L17bf
L191e:
  mov rcx, rbp
  mov rsi, qword ptr [rip + __imp_CloseHandle]
  call rsi
  mov rax, qword ptr [rsp + 0x28]
  call rax
  mov edx, 0xf
  mov rcx, rax
  mov rax, qword ptr [rip + __imp_SetThreadPriority]
  mov qword ptr [rsp + 0x30], rax
  call rax
  call now_seconds
  movupd xmm6, xmm0
  jmp L1848
L1955:
  call qword ptr [rip + __imp_GetCurrentThread]
  mov rcx, rax
  call qword ptr [rip + __imp_GetThreadPriority]
  mov byte ptr [rsp + 0x3b], 0
L1969:
  movzx eax, byte ptr [rsp + 0x3b]
  movups xmm6, xmmword ptr [rsp + 0x550]
  add rsp, 0x568
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  pop r15
  ret 
L198a:
  mov r13d, dword ptr [rsp + 0x44]
  mov rsi, qword ptr [rsp + 0x48]
  mov byte ptr [rsp + 0x3b], 0
  jmp L17bf
L199e:
  mov rax, qword ptr [rip + __imp_GetCurrentThread]
  xor r13d, r13d
  mov qword ptr [rsp + 0x28], rax
  call rax
  mov rcx, rax
  call qword ptr [rip + __imp_GetThreadPriority]
  mov dword ptr [rsp + 0x3c], eax
  jmp L1506
L19c1:
  mov byte ptr [rsp + 0x3b], 0
  jmp L18aa
L19cb:
  call qword ptr [rip + __imp_GetCurrentThread]
  mov rcx, rax
  call qword ptr [rip + __imp_GetThreadPriority]
  mov byte ptr [rsp + 0x3b], 0
  jmp L17bf
  .p2align 4

# ---- fn_19f0  (416 bytes)
fn_19f0:
  push r15
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x68
  mov rbx, rdx
  mov r14, rcx
  mov edi, r8d
  mov r12d, r8d
  call qword ptr [rip + __imp_GetTickCount64]
  lea rcx, [rip + data_41020]
  mov rbp, rax
  call __emutls_get_address
  lea rcx, [r14 + rbx]
  mov rsi, rax
  lea rdx, [rax + 0x100]
  nop 
L1a30:
  cmp r14, qword ptr [rax]
  jb L1a68
  cmp r14, rcx
  jae L1a68
  cmp qword ptr [rax + 8], rcx
  jb L1a68
  mov r8, rbp
  sub r8, qword ptr [rax + 0x10]
  cmp r8, 0xbb7
  ja L1a68
  cmp byte ptr [rax + 0x18], 1
  je L1b89
  test r12b, r12b
  je L1b89
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L1a68:
  add rax, 0x20
  cmp rdx, rax
  jne L1a30
  cmp r14, 0xffff
  jbe L1b20
  add rbx, r14
  jb L1b20
  movabs rax, 0x7fffffff0000
  cmp rax, rbx
  jb L1b20
  cmp r14, rbx
  jae L1b33
  cmp dil, 1
  lea rax, [rsp + 0x30]
  mov r13, qword ptr [rip + __imp_VirtualQuery]
  mov r10, r14
  sbb r12d, r12d
  mov qword ptr [rsp + 0x28], rax
  movabs r15, 0x101ffffffff
  and r12d, 0xaa
  add r12d, 0x44
  jmp L1b00
  nop dword ptr [rax]
L1ad8:
  mov rax, qword ptr [rsp + 0x50]
  and rax, r15
  cmp rax, 0x1000
  jne L1b20
  mov eax, r12d
  and eax, dword ptr [rsp + 0x54]
  je L1b20
  mov r10, qword ptr [rsp + 0x48]
  add r10, qword ptr [rsp + 0x30]
  cmp r10, rbx
  jae L1b36
L1b00:
  mov rdx, qword ptr [rsp + 0x28]
  mov r8d, 0x30
  mov rcx, r10
  call r13
  test rax, rax
  jne L1ad8
  .byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr cs:[rax + rax]
L1b20:
  xor eax, eax
L1b22:
  add rsp, 0x68
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  pop r15
  ret 
L1b33:
  mov r10, r14
L1b36:
  lea rcx, [rip + data_41040]
  mov qword ptr [rsp + 0x28], r10
  call __emutls_get_address
  mov r10, qword ptr [rsp + 0x28]
  mov r9, r14
  movsxd rcx, dword ptr [rax]
  mov rdx, rax
  and r9, 0xfffffffffffff000
  mov rax, rcx
  shl rcx, 5
  add eax, 1
  add rsi, rcx
  mov ecx, eax
  mov qword ptr [rsi], r9
  sar ecx, 0x1f
  mov qword ptr [rsi + 8], r10
  shr ecx, 0x1d
  mov qword ptr [rsi + 0x10], rbp
  add eax, ecx
  mov byte ptr [rsi + 0x18], dil
  and eax, 7
  sub eax, ecx
  mov dword ptr [rdx], eax
L1b89:
  mov eax, 1
  jmp L1b22

# ---- fn_1b90  (393 bytes)
fn_1b90:
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  lea rax, [r8 - 1]
  mov r10, rcx
  movq xmm0, r9
  mov rbp, rdx
  mov r12, rax
  shr r12, 0x3f
  add r12, rax
  sar r12, 1
  cmp rdx, r12
  jge L1d10
  mov r11, rdx
  jmp L1bd5
L1bc0:
  mov ebx, dword ptr [rcx + 4]
L1bc3:
  lea rax, [r10 + r11*8]
  mov dword ptr [rax], r9d
  mov dword ptr [rax + 4], ebx
  cmp r12, rdx
  jle L1c20
L1bd2:
  mov r11, rdx
L1bd5:
  lea rax, [r11 + 1]
  lea rsi, [rax + rax]
  shl rax, 4
  lea rdx, [rsi - 1]
  add rax, r10
  lea rcx, [r10 + rdx*8]
  mov edi, dword ptr [rax]
  mov r9d, dword ptr [rcx]
  cmp edi, r9d
  jb L1bc0
  mov ebx, dword ptr [rax + 4]
  jne L1cc8
  mov edi, dword ptr [rcx + 4]
  cmp ebx, edi
  jae L1ccb
  lea rax, [r10 + r11*8]
  mov ebx, edi
  mov dword ptr [rax], r9d
  mov dword ptr [rax + 4], ebx
  cmp r12, rdx
  jg L1bd2
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L1c20:
  test r8b, 1
  jne L1c40
  sub r8, 2
  mov rax, r8
  shr rax, 0x3f
  add rax, r8
  sar rax, 1
  cmp rax, rdx
  je L1cf0
L1c40:
  lea r8, [rdx - 1]
  pshufd xmm3, xmm0, 0xe5
  movd r9d, xmm0
  movd r11d, xmm3
  mov rax, r8
  shr rax, 0x3f
  add rax, r8
  sar rax, 1
  cmp rdx, rbp
  jle L1ce4
  lea rcx, [r10 + rax*8]
  mov r8d, dword ptr [rcx]
  cmp r8d, r9d
  jb L1cbb
L1c71:
  jne L1ce0
  movd xmm1, dword ptr [rcx + 4]
  movd ebx, xmm1
  cmp ebx, r11d
  jae L1ce0
L1c81:
  movd xmm2, r8d
  lea r8, [rax - 1]
  punpckldq xmm2, xmm1
  movq qword ptr [r10 + rdx*8], xmm2
  mov rdx, r8
  shr rdx, 0x3f
  add rdx, r8
  sar rdx, 1
  mov r8, rdx
  mov rdx, rax
  cmp rbp, rax
  jge L1ce4
  mov rax, r8
  lea rcx, [r10 + rax*8]
  mov r8d, dword ptr [rcx]
  cmp r8d, r9d
  jae L1c71
L1cbb:
  movd xmm1, dword ptr [rcx + 4]
  jmp L1c81
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L1cc8:
  mov r9d, edi
L1ccb:
  mov rcx, rax
  mov rdx, rsi
  jmp L1bc3
  .byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr cs:[rax + rax]
L1ce0:
  lea rcx, [r10 + rdx*8]
L1ce4:
  movq qword ptr [rcx], xmm0
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  ret 
  nop 
L1cf0:
  lea rdx, [rdx + rdx + 1]
  lea rax, [r10 + rdx*8]
  mov r8, qword ptr [rax]
  mov qword ptr [rcx], r8
  mov rcx, rax
  jmp L1c40
  .byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr [rax + rax]
L1d10:
  lea rcx, [rcx + rdx*8]
  jmp L1c20
  .p2align 4

# ---- fn_1d20  (283 bytes)
fn_1d20:
  push rdi
  push rsi
  push rbx
  lea rax, [r8 - 1]
  mov rdi, r8
  mov r11, rdx
  mov rsi, rax
  and edi, 1
  shr rsi, 0x3f
  add rsi, rax
  sar rsi, 1
  cmp rdx, rsi
  jge L1de8
  mov r9, rdx
  jmp L1d53
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L1d50:
  mov r9, rax
L1d53:
  lea rdx, [r9 + 1]
  lea rax, [rdx + rdx]
  lea rdx, [rcx + rdx*8]
  lea r10, [rax - 1]
  movss xmm0, dword ptr [rdx]
  lea rbx, [rcx + r10*4]
  movss xmm1, dword ptr [rbx]
  comiss xmm1, xmm0
  jbe L1d7d
  movups xmm0, xmm1
  mov rdx, rbx
  mov rax, r10
L1d7d:
  movss dword ptr [rcx + r9*4], xmm0
  cmp rsi, rax
  jg L1d50
  test rdi, rdi
  je L1df8
L1d8d:
  lea r9, [rax - 1]
  mov r8, r9
  shr r8, 0x3f
  add r8, r9
  sar r8, 1
  cmp rax, r11
  jg L1dcb
  jmp L1ddd
  nop dword ptr [rax]
L1da8:
  movss dword ptr [rdx], xmm0
  lea rdx, [r8 - 1]
  mov rax, rdx
  shr rax, 0x3f
  add rax, rdx
  sar rax, 1
  mov rdx, rax
  mov rax, r8
  cmp r11, r8
  jge L1e30
  mov r8, rdx
L1dcb:
  lea r9, [rcx + r8*4]
  lea rdx, [rcx + rax*4]
  movss xmm0, dword ptr [r9]
  comiss xmm3, xmm0
  ja L1da8
L1ddd:
  movss dword ptr [rdx], xmm3
  pop rbx
  pop rsi
  pop rdi
  ret 
  nop dword ptr [rax]
L1de8:
  lea rdx, [rcx + rdx*4]
  test rdi, rdi
  jne L1ddd
  mov rax, r11
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L1df8:
  lea r9, [r8 - 2]
  mov r8, r9
  shr r8, 0x3f
  add r8, r9
  sar r8, 1
  cmp r8, rax
  .byte 0x0f,0x85; .long L1d8d-.-4  # jne L1d8d
  lea rax, [rax + rax + 1]
  lea r8, [rcx + rax*4]
  movss xmm0, dword ptr [r8]
  movss dword ptr [rdx], xmm0
  mov rdx, r8
  jmp L1d8d
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L1e30:
  mov rdx, r9
  movss dword ptr [rdx], xmm3
  pop rbx
  pop rsi
  pop rdi
  ret 
  .p2align 4

# ---- fn_1e40  (235 bytes)
fn_1e40:
  push rsi
  push rbx
  mov r10, rcx
  mov rsi, rdx
  cmp rcx, rdx
  je L1f07
  lea r9, [rcx + 8]
  cmp rdx, r9
  je L1f07
  lea r11, [rcx + 0x10]
  jmp L1eae
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L1e68:
  pshufd xmm3, xmm0, 0xe5
  movd r8d, xmm3
  cmp eax, ecx
  jne L1e7c
  cmp r8d, dword ptr [r10 + 4]
  jb L1ebe
L1e7c:
  mov rax, r9
L1e7f:
  mov edx, dword ptr [rax - 8]
  cmp ecx, edx
  jb L1f10
  jne L1e9a
  movd xmm1, dword ptr [rax - 4]
  movd ebx, xmm1
  cmp r8d, ebx
  jb L1f15
L1e9a:
  mov rbx, r11
  movq qword ptr [rax], xmm0
  add r9, 8
  add r11, 8
  cmp rsi, rbx
  je L1f07
L1eae:
  movq xmm0, qword ptr [r9]
  mov eax, dword ptr [r10]
  movd ecx, xmm0
  cmp ecx, eax
  jae L1e68
L1ebe:
  mov rcx, r9
  mov rbx, r11
  mov rax, r9
  xor edx, edx
  sub rcx, r10
  mov r8, rcx
  sar r8, 3
  test rcx, rcx
  jle L1ef5
  .byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop dword ptr [rax + rax]
L1ee0:
  mov rcx, qword ptr [rax - 8]
  add rdx, 1
  sub rax, 8
  mov qword ptr [rax + 8], rcx
  cmp rdx, r8
  jb L1ee0
L1ef5:
  movq qword ptr [r10], xmm0
  add r9, 8
  add r11, 8
  cmp rsi, rbx
  jne L1eae
L1f07:
  pop rbx
  pop rsi
  ret 
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L1f10:
  movd xmm1, dword ptr [rax - 4]
L1f15:
  movd xmm2, edx
  sub rax, 8
  punpckldq xmm2, xmm1
  movq qword ptr [rax + 8], xmm2
  jmp L1e7f
  .p2align 4

# ---- fn_1f30  (192 bytes)
fn_1f30:
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x38
  movups xmmword ptr [rsp + 0x20], xmm6
  mov rsi, rcx
  mov rbp, rdx
  cmp rcx, rdx
  je L1fd3
  lea rbx, [rcx + 4]
  cmp rdx, rbx
  je L1fd3
  mov edi, 4
  jmp L1f8a
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L1f60:
  mov r8, rbx
  sub r8, rsi
  cmp r8, 4
  jle L1fe8
  mov rcx, rdi
  mov rdx, rsi
  sub rcx, r8
  add rcx, rbx
  call memmove
L1f7d:
  add rbx, 4
  movss dword ptr [rsi], xmm6
  cmp rbx, rbp
  je L1fd3
L1f8a:
  movss xmm6, dword ptr [rbx]
  movss xmm0, dword ptr [rsi]
  mov rdx, rbx
  comiss xmm0, xmm6
  ja L1f60
  movss xmm0, dword ptr [rbx - 4]
  lea rax, [rbx - 4]
  comiss xmm0, xmm6
  jbe L1fc6
  .byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop dword ptr [rax + rax]
L1fb0:
  movss dword ptr [rax + 4], xmm0
  mov rdx, rax
  movss xmm0, dword ptr [rax - 4]
  sub rax, 4
  comiss xmm0, xmm6
  ja L1fb0
L1fc6:
  add rbx, 4
  movss dword ptr [rdx], xmm6
  cmp rbx, rbp
  jne L1f8a
L1fd3:
  movups xmm6, xmmword ptr [rsp + 0x20]
  add rsp, 0x38
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  ret 
  .byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00  # nop dword ptr [rax]
L1fe8:
  jne L1f7d
  movss dword ptr [rbx], xmm0
  jmp L1f7d

# ---- fn_1ff0  (50 bytes)
fn_1ff0:
  push rsi
  push rbx
  sub rsp, 0x38
  mov rbx, rcx
  mov rcx, rdx
  mov rsi, rdx
  call strlen
  mov r9, rsi
  xor edx, edx
  mov rcx, rbx
  mov qword ptr [rsp + 0x20], rax
  mov r8, qword ptr [rbx + 8]
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEyyPKcy
  nop 
  add rsp, 0x38
  pop rbx
  pop rsi
  ret 
  .p2align 4

# ---- wstring_from_range  (141 bytes)
wstring_from_range:
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x38
  mov rsi, r8
  mov rbx, rcx
  mov rdi, rdx
  sub rsi, rdx
  mov rbp, rsi
  sar rbp, 1
  mov qword ptr [rsp + 0x28], rbp
  mov rax, rbp
  cmp rsi, 0xe
  ja L2070
  mov rcx, qword ptr [rcx]
  cmp rbp, 1
  jne L208c
  movzx edx, word ptr [rdx]
  mov word ptr [rcx], dx
  mov edx, 2
  jmp L209d
  .byte 0x66,0x90  # nop 
L2070:
  lea rdx, [rsp + 0x28]
  xor r8d, r8d
  call _ZNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE9_M_createERyy
  mov qword ptr [rbx], rax
  mov rcx, rax
  mov rax, qword ptr [rsp + 0x28]
  mov qword ptr [rbx + 0x10], rax
L208c:
  test rbp, rbp
  jne L20b0
L2091:
  mov rax, qword ptr [rsp + 0x28]
  mov rcx, qword ptr [rbx]
  lea rdx, [rax + rax]
L209d:
  mov qword ptr [rbx + 8], rax
  xor eax, eax
  mov word ptr [rcx + rdx], ax
  add rsp, 0x38
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  ret 
L20b0:
  mov r8, rsi
  mov rdx, rdi
  call memcpy
  jmp L2091
  nop
  .p2align 4

# ---- fn_20c0  (159 bytes)
fn_20c0:
  push rdi
  push rsi
  push rbx
  sub rsp, 0x30
  mov rbx, r8
  mov rsi, rcx
  mov rdi, rdx
  sub rbx, rdx
  mov qword ptr [rsp + 0x28], rbx
  cmp rbx, 0xf
  ja L2120
  mov rcx, qword ptr [rcx]
  cmp rbx, 1
  jne L2108
  movzx eax, byte ptr [rdx]
  mov byte ptr [rcx], al
  mov rbx, qword ptr [rsp + 0x28]
  mov rcx, qword ptr [rsi]
  mov qword ptr [rsi + 8], rbx
  mov byte ptr [rcx + rbx], 0
  add rsp, 0x30
  pop rbx
  pop rsi
  pop rdi
  ret 
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L2108:
  test rbx, rbx
  jne L213c
  mov qword ptr [rsi + 8], rbx
  mov byte ptr [rcx + rbx], 0
  add rsp, 0x30
  pop rbx
  pop rsi
  pop rdi
  ret 
  nop dword ptr [rax]
L2120:
  lea rdx, [rsp + 0x28]
  xor r8d, r8d
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
  mov qword ptr [rsi], rax
  mov rcx, rax
  mov rax, qword ptr [rsp + 0x28]
  mov qword ptr [rsi + 0x10], rax
L213c:
  mov r8, rbx
  mov rdx, rdi
  call memcpy
  mov rbx, qword ptr [rsp + 0x28]
  mov rcx, qword ptr [rsi]
  mov qword ptr [rsi + 8], rbx
  mov byte ptr [rcx + rbx], 0
  add rsp, 0x30
  pop rbx
  pop rsi
  pop rdi
  ret 
  nop
  .p2align 4

# ---- fn_2160  (487 bytes)
fn_2160:
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x28
  mov rdi, rcx
  mov rax, rdx
  mov rcx, rdx
  mov rbp, r8
  sub rax, rdi
  mov r9, rdx
  cmp rax, 0x40
  jle L233e
  lea rsi, [rdi + 4]
  test r8, r8
  je L22d7
L2191:
  sar rax, 3
  movq xmm0, qword ptr [rdi]
  sub rbp, 1
  movss xmm3, dword ptr [r9 - 4]
  lea rax, [rdi + rax*4]
  movss xmm2, dword ptr [rax]
  movups xmm5, xmm0
  movups xmm4, xmm0
  shufps xmm5, xmm5, 0xe5
  shufps xmm4, xmm4, 0xe1
  movups xmm1, xmm5
  comiss xmm2, xmm5
  .byte 0x0f,0x86; .long L2251-.-4  # jbe L2251
  comiss xmm3, xmm2
  ja L22bb
  comiss xmm3, xmm5
  .byte 0x0f,0x87; .long L225b-.-4  # ja L225b
L21d7:
  movlps qword ptr [rdi], xmm4
  movss xmm2, dword ptr [r9 - 4]
L21e0:
  mov rdx, r9
  mov rcx, rsi
  .byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr cs:[rax + rax]
L21f0:
  comiss xmm1, xmm0
  lea rax, [rcx + 4]
  jbe L2210
  .byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00  # nop dword ptr [rax]
L2200:
  mov rcx, rax
  movss xmm0, dword ptr [rax]
  add rax, 4
  comiss xmm1, xmm0
  ja L2200
L2210:
  comiss xmm2, xmm1
  mov rbx, rcx
  lea rax, [rdx - 8]
  jbe L2280
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L2220:
  mov rdx, rax
  movss xmm2, dword ptr [rax]
  sub rax, 4
  comiss xmm2, xmm1
  ja L2220
  cmp rbx, rdx
  jae L2290
L2235:
  movss dword ptr [rbx], xmm2
  lea rcx, [rbx + 4]
  movss xmm2, dword ptr [rdx - 4]
  movss dword ptr [rdx], xmm0
  movss xmm1, dword ptr [rdi]
  movss xmm0, dword ptr [rbx + 4]
  jmp L21f0
L2251:
  comiss xmm3, xmm5
  ja L21d7
  comiss xmm3, xmm2
  jbe L22bb
L225b:
  movss dword ptr [rdi], xmm3
  movups xmm2, xmm0
  movss dword ptr [r9 - 4], xmm0
  movss xmm1, dword ptr [rdi]
  movss xmm0, dword ptr [rdi + 4]
  jmp L21e0
  .byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr cs:[rax + rax]
L2280:
  sub rdx, 4
  cmp rbx, rdx
  jb L2235
  .byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00  # nop dword ptr [rax]
L2290:
  mov r8, rbp
  mov rdx, r9
  mov rcx, rbx
  call fn_2160
  mov rax, rbx
  sub rax, rdi
  cmp rax, 0x40
  jle L233e
  test rbp, rbp
  je L22da
  mov r9, rbx
  jmp L2191
L22bb:
  movss dword ptr [rdi], xmm2
  movss dword ptr [rax], xmm0
  movss xmm0, dword ptr [rdi + 4]
  movss xmm1, dword ptr [rdi]
  movss xmm2, dword ptr [r9 - 4]
  jmp L21e0
L22d7:
  mov rbx, rcx
L22da:
  sar rax, 2
  lea rbp, [rax - 2]
  mov rsi, rax
  sar rbp, 1
  jmp L22ee
L22ea:
  sub rbp, 1
L22ee:
  movss xmm3, dword ptr [rdi + rbp*4]
  mov r8, rsi
  mov rdx, rbp
  mov rcx, rdi
  call fn_1d20
  test rbp, rbp
  jne L22ea
  sub rbx, 4
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L2310:
  mov rsi, rbx
  movss xmm0, dword ptr [rdi]
  movss xmm3, dword ptr [rbx]
  xor edx, edx
  sub rsi, rdi
  mov rcx, rdi
  sub rbx, 4
  mov r8, rsi
  movss dword ptr [rbx + 4], xmm0
  sar r8, 2
  call fn_1d20
  cmp rsi, 4
  jg L2310
L233e:
  add rsp, 0x28
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  ret 
  .p2align 4

# ---- fn_2350  (650 bytes)
fn_2350:
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x20
  mov r12, r8
  mov r8, rdx
  mov rsi, rcx
  mov r11, rdx
  sub r8, rcx
  cmp r8, 0x80
  jle L256c
  lea rdi, [rcx + 8]
  test r12, r12
  je L250a
L2383:
  sar r8, 4
  mov edx, dword ptr [rsi + 8]
  sub r12, 1
  lea rax, [rsi + r8*8]
  mov ecx, dword ptr [rax]
  cmp edx, ecx
  jb L2460
  jne L23aa
  mov ebx, dword ptr [rax + 4]
  cmp dword ptr [rsi + 0xc], ebx
  jb L2460
L23aa:
  mov r8d, dword ptr [r11 - 8]
  cmp edx, r8d
  jae L2577
  movd xmm2, dword ptr [rsi + 0xc]
L23bc:
  movd xmm1, dword ptr [rsi]
  movd xmm3, dword ptr [rsi + 4]
  movd xmm0, edx
  punpckldq xmm0, xmm2
  punpckldq xmm1, xmm3
  punpcklqdq xmm0, xmm1
L23d5:
  movups xmmword ptr [rsi], xmm0
  .byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop dword ptr [rax + rax]
L23e0:
  mov r10, r11
  mov rbx, rdi
  .byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr cs:[rax + rax]
L23f0:
  mov r9d, dword ptr [rbx]
  mov rbp, rbx
  cmp r9d, edx
  jb L2453
L23fb:
  jne L2405
  mov eax, dword ptr [rsi + 4]
  cmp dword ptr [rbx + 4], eax
  jb L2453
L2405:
  lea rax, [r10 - 8]
L2409:
  mov ecx, dword ptr [rax]
  mov r10, rax
  cmp edx, ecx
  jb L24d0
  cmp ecx, edx
  jne L2428
  mov r8d, dword ptr [rax + 4]
  cmp dword ptr [rsi + 4], r8d
  jb L24d0
L2428:
  cmp rbx, rax
  jae L24e0
  mov dword ptr [rbx], ecx
  mov ecx, dword ptr [rax + 4]
  add rbx, 8
  mov dword ptr [rax], r9d
  mov edx, dword ptr [rbx - 4]
  mov dword ptr [rbx - 4], ecx
  mov rbp, rbx
  mov dword ptr [rax + 4], edx
  mov edx, dword ptr [rsi]
  mov r9d, dword ptr [rbx]
  cmp r9d, edx
  jae L23fb
L2453:
  add rbx, 8
  jmp L23f0
  .byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00  # nop dword ptr [rax]
L2460:
  mov r8d, dword ptr [r11 - 8]
  cmp ecx, r8d
  jb L2478
  jne L2491
  mov ebx, dword ptr [r11 - 4]
  cmp dword ptr [rax + 4], ebx
  jae L2491
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L2478:
  mov edx, dword ptr [rsi]
  mov dword ptr [rsi], ecx
  mov ecx, dword ptr [rax + 4]
  mov dword ptr [rax], edx
  mov edx, dword ptr [rsi + 4]
  mov dword ptr [rsi + 4], ecx
  mov dword ptr [rax + 4], edx
  mov edx, dword ptr [rsi]
  jmp L23e0
L2491:
  cmp edx, r8d
  jb L24a9
  mov eax, dword ptr [rsi + 0xc]
  jne L25b8
  cmp eax, dword ptr [r11 - 4]
  jae L25b8
L24a9:
  mov eax, dword ptr [rsi]
  mov dword ptr [rsi], r8d
  mov edx, dword ptr [r11 - 4]
  mov dword ptr [r11 - 8], eax
  mov eax, dword ptr [rsi + 4]
  mov dword ptr [rsi + 4], edx
  mov dword ptr [r11 - 4], eax
  mov edx, dword ptr [rsi]
  jmp L23e0
  .byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr [rax + rax]
L24d0:
  sub rax, 8
  jmp L2409
  .byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00  # nop dword ptr [rax]
L24e0:
  mov r8, r12
  mov rdx, r11
  mov rcx, rbx
  call fn_2350
  mov r8, rbx
  sub r8, rsi
  cmp r8, 0x80
  jle L256c
  test r12, r12
  je L250d
  mov r11, rbx
  jmp L2383
L250a:
  mov rbp, rdx
L250d:
  mov rbx, r8
  sar rbx, 3
  lea rdi, [rbx - 2]
  sar rdi, 1
  jmp L2524
  nop dword ptr [rax]
L2520:
  sub rdi, 1
L2524:
  mov r9, qword ptr [rsi + rdi*8]
  mov r8, rbx
  mov rdx, rdi
  mov rcx, rsi
  call fn_1b90
  test rdi, rdi
  jne L2520
  sub rbp, 8
  nop 
L2540:
  mov rax, qword ptr [rsi]
  mov rbx, rbp
  mov r9, qword ptr [rbp]
  xor edx, edx
  sub rbx, rsi
  mov rcx, rsi
  sub rbp, 8
  mov qword ptr [rbp + 8], rax
  mov r8, rbx
  sar r8, 3
  call fn_1b90
  cmp rbx, 8
  jg L2540
L256c:
  add rsp, 0x20
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  ret 
L2577:
  jne L25a7
  movd xmm2, dword ptr [rsi + 0xc]
  movd ebx, xmm2
  cmp ebx, dword ptr [r11 - 4]
  jb L23bc
  cmp ecx, r8d
  jb L24a9
L2595:
  mov edx, dword ptr [r11 - 4]
  cmp dword ptr [rax + 4], edx
  jb L24a9
  jmp L2478
L25a7:
  cmp ecx, r8d
  jb L24a9
  jne L2478
  jmp L2595
L25b8:
  movd xmm1, dword ptr [rsi]
  movd xmm4, dword ptr [rsi + 4]
  movd xmm0, edx
  movd xmm5, eax
  punpckldq xmm0, xmm5
  punpckldq xmm1, xmm4
  punpcklqdq xmm0, xmm1
  jmp L23d5
  .p2align 4

# ---- fn_25e0  (381 bytes)
fn_25e0:
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x20
  mov rsi, rcx
  mov rdi, rdx
  cmp rdx, rcx
  je L2640
  mov rbp, qword ptr [rdx + 8]
  mov rbx, qword ptr [rdx]
  mov rcx, qword ptr [rcx]
  mov rax, qword ptr [rsi + 0x10]
  mov r12, rbp
  sub r12, rbx
  sub rax, rcx
  cmp rax, r12
  jb L26a8
  mov rax, qword ptr [rsi + 8]
  mov r8, rax
  sub r8, rcx
  cmp r8, r12
  jb L2650
  cmp r12, 0xc
  jle L2720
  mov r8, r12
  mov rdx, rbx
  call memmove
  add r12, qword ptr [rsi]
L263c:
  mov qword ptr [rsi + 8], r12
L2640:
  add rsp, 0x20
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  ret 
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L2650:
  cmp r8, 0xc
  jle L2740
  mov rdx, rbx
  call memmove
  mov rax, qword ptr [rsi + 8]
  mov rcx, qword ptr [rsi]
  mov rbp, qword ptr [rdi + 8]
  mov rbx, qword ptr [rdi]
  mov r8, rax
  sub r8, rcx
L2676:
  add r8, rbx
  add r12, rcx
  cmp r8, rbp
  je L263c
  .byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00  # nop dword ptr [rax]
L2688:
  mov rdx, qword ptr [r8]
  add r8, 0xc
  add rax, 0xc
  mov qword ptr [rax - 0xc], rdx
  mov edx, dword ptr [r8 - 4]
  mov dword ptr [rax - 4], edx
  cmp r8, rbp
  jne L2688
  jmp L263c
  nop dword ptr [rax]
L26a8:
  movabs rax, 0x7ffffffffffffff8
  cmp rax, r12
  jb L2757
  mov rcx, r12
  call _Znwy
  mov r8, rbx
  mov rdi, rax
  mov rdx, rax
  cmp rbp, rbx
  je L26f3
  .byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00  # nop dword ptr [rax]
L26d8:
  mov rcx, qword ptr [r8]
  add r8, 0xc
  add rdx, 0xc
  mov qword ptr [rdx - 0xc], rcx
  mov ecx, dword ptr [r8 - 4]
  mov dword ptr [rdx - 4], ecx
  cmp rbp, r8
  jne L26d8
L26f3:
  mov rcx, qword ptr [rsi]
  test rcx, rcx
  je L2707
  mov rdx, qword ptr [rsi + 0x10]
  sub rdx, rcx
  call _ZdlPvy
L2707:
  add r12, rdi
  mov qword ptr [rsi], rdi
  mov qword ptr [rsi + 0x10], r12
  jmp L263c
  .byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr cs:[rax + rax]
L2720:
  jne L272e
  mov rax, qword ptr [rbx]
  mov qword ptr [rcx], rax
  mov eax, dword ptr [rbx + 8]
  mov dword ptr [rcx + 8], eax
L272e:
  add r12, rcx
  jmp L263c
  .byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr cs:[rax + rax]
L2740:
  jne L2676
  mov rdx, qword ptr [rbx]
  mov qword ptr [rcx], rdx
  mov edx, dword ptr [rbx + 8]
  mov dword ptr [rcx + 8], edx
  jmp L2676
L2757:
  call _ZSt28__throw_bad_array_new_lengthv
  nop 
  nop
  .p2align 4

# ---- fn_2760  (130 bytes)
fn_2760:
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x20
  mov rax, qword ptr [rcx + 8]
  mov rbx, qword ptr [rcx]
  mov rbp, rax
  sub rbp, rbx
  mov r12, rdx
  sar rbp, 5
  cmp rbx, rax
  je L27d0
  mov rdi, qword ptr [rdx + 8]
  xor esi, esi
  jmp L279d
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L2790:
  add rsi, 1
  add rbx, 0x20
  cmp rsi, rbp
  jae L27d0
L279d:
  cmp qword ptr [rbx + 8], rdi
  jne L2790
  test rdi, rdi
  je L27bb
  mov rdx, qword ptr [r12]
  mov rcx, qword ptr [rbx]
  mov r8, rdi
  call memcmp
  test eax, eax
  jne L2790
L27bb:
  mov eax, esi
  add rsp, 0x20
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  ret 
  .byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop dword ptr [rax + rax]
L27d0:
  mov esi, 0xffffffff
  mov eax, esi
  add rsp, 0x20
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  ret 
  .p2align 4

# ---- fn_27f0  (159 bytes)
fn_27f0:
  push rdi
  push rsi
  push rbx
  sub rsp, 0x30
  mov rbx, r8
  mov rsi, rcx
  mov rdi, rdx
  sub rbx, rdx
  mov qword ptr [rsp + 0x28], rbx
  cmp rbx, 0xf
  ja L2850
  mov rcx, qword ptr [rcx]
  cmp rbx, 1
  jne L2838
  movzx eax, byte ptr [rdx]
  mov byte ptr [rcx], al
  mov rbx, qword ptr [rsp + 0x28]
  mov rcx, qword ptr [rsi]
  mov qword ptr [rsi + 8], rbx
  mov byte ptr [rcx + rbx], 0
  add rsp, 0x30
  pop rbx
  pop rsi
  pop rdi
  ret 
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L2838:
  test rbx, rbx
  jne L286c
  mov qword ptr [rsi + 8], rbx
  mov byte ptr [rcx + rbx], 0
  add rsp, 0x30
  pop rbx
  pop rsi
  pop rdi
  ret 
  nop dword ptr [rax]
L2850:
  lea rdx, [rsp + 0x28]
  xor r8d, r8d
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
  mov qword ptr [rsi], rax
  mov rcx, rax
  mov rax, qword ptr [rsp + 0x28]
  mov qword ptr [rsi + 0x10], rax
L286c:
  mov r8, rbx
  mov rdx, rdi
  call memcpy
  mov rbx, qword ptr [rsp + 0x28]
  mov rcx, qword ptr [rsi]
  mov qword ptr [rsi + 8], rbx
  mov byte ptr [rcx + rbx], 0
  add rsp, 0x30
  pop rbx
  pop rsi
  pop rdi
  ret 
  nop
  .p2align 4

# ---- fn_2890  (71 bytes)
fn_2890:
  push rsi
  push rbx
  sub rsp, 0x28
  lea rbx, [rip + var_51300]
  lea rsi, [rbx - 0x240]
  jmp L28b3
  .byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr cs:[rax + rax]
L28b0:
  mov rbx, rax
L28b3:
  mov rcx, qword ptr [rbx]
  test rcx, rcx
  je L28c7
  mov rdx, qword ptr [rbx + 0x10]
  sub rdx, rcx
  call _ZdlPvy
L28c7:
  lea rax, [rbx - 0x18]
  cmp rbx, rsi
  jne L28b0
  add rsp, 0x28
  pop rbx
  pop rsi
  ret 
  .p2align 4

# ---- fn_28e0  (33 bytes)
fn_28e0:
  mov rcx, qword ptr [rip + var_51090]
  test rcx, rcx
  je L2900
  mov rdx, qword ptr [rip + var_510a0]
  sub rdx, rcx
  jmp _ZdlPvy
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L2900:
  ret 
  nop
  .p2align 4

# ---- fn_2910  (164 bytes)
fn_2910:
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x38
  lea rbp, [rcx + 0x10]
  mov rbx, rcx
  mov rdi, rdx
  mov qword ptr [rcx], rbp
  test rdx, rdx
  je L29a7
  mov rcx, rdx
  call strlen
  mov qword ptr [rsp + 0x28], rax
  mov rsi, rax
  cmp rax, 0xf
  ja L2970
  cmp rax, 1
  jne L2960
  movzx edx, byte ptr [rdi]
  mov byte ptr [rbx + 0x10], dl
L294c:
  mov qword ptr [rbx + 8], rax
  mov byte ptr [rbp + rax], 0
  add rsp, 0x38
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  ret 
  .byte 0x66,0x90  # nop 
L2960:
  test rax, rax
  je L294c
  jmp L298f
  .byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr [rax + rax]
L2970:
  lea rdx, [rsp + 0x28]
  xor r8d, r8d
  mov rcx, rbx
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
  mov qword ptr [rbx], rax
  mov rbp, rax
  mov rax, qword ptr [rsp + 0x28]
  mov qword ptr [rbx + 0x10], rax
L298f:
  mov rcx, rbp
  mov r8, rsi
  mov rdx, rdi
  call memcpy
  mov rax, qword ptr [rsp + 0x28]
  mov rbp, qword ptr [rbx]
  jmp L294c
L29a7:
  lea rcx, [rip + str_42000]  # 'basic_string: construction from null is not valid'
  call _ZSt19__throw_logic_errorPKc
  nop 
  .p2align 4

# ---- fn_29c0  (135 bytes)
fn_29c0:
  push rdi
  push rsi
  push rbx
  sub rsp, 0x20
  mov rsi, qword ptr [rip + .refptr._CRT_MT]
  mov eax, dword ptr [rsi]
  mov rbx, rcx
  test eax, eax
  jne L29f0
  mov eax, dword ptr [rcx + 0x44]
  cmp dword ptr [rip + var_51334], eax
  je L2a30
L29e2:
  add rsp, 0x20
  pop rbx
  pop rsi
  pop rdi
  ret 
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L29f0:
  lea rdi, [rip + var_51360]
  mov rcx, rdi
  call __gthr_win32_mutex_lock
  test eax, eax
  jne L2a3f
  mov eax, dword ptr [rsi]
  mov edx, dword ptr [rip + var_51334]
  cmp dword ptr [rbx + 0x44], edx
  jne L2a17
  mov byte ptr [rip + var_51330], 0
L2a17:
  test eax, eax
  je L29e2
  mov rcx, rdi
  call __gthr_win32_mutex_unlock
  nop 
  add rsp, 0x20
  pop rbx
  pop rsi
  pop rdi
  ret 
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L2a30:
  mov byte ptr [rip + var_51330], 0
  add rsp, 0x20
  pop rbx
  pop rsi
  pop rdi
  ret 
L2a3f:
  mov ecx, eax
  call _ZSt20__throw_system_errori
  nop 
  .p2align 4

# ---- fn_2a50  (490 bytes)
fn_2a50:
  push rdi
  push rbx
  sub rsp, 0x3c8
  movups xmmword ptr [rsp + 0x3b0], xmm6
  mov rdx, qword ptr [rip + var_513b0]
  movdqu xmm6, xmmword ptr [rcx]
  test rdx, rdx
  je L2ae8
  lea r8, [rsp + 0x280]
  xor eax, eax
  mov ecx, 0x26
  mov rdi, r8
  rep stosq qword ptr [rdi], rax
  mov rax, qword ptr [rip + num_43000]  # 4.25995e-43
  mov rcx, qword ptr [rip + g_host_41360]
  movups xmmword ptr [rsp + 0x290], xmm6
  mov qword ptr [rsp + 0x280], rax
  mov rax, qword ptr [rcx + 0x40]
  test rax, rax
  je L2ad0
  mov rcx, qword ptr [rcx + 8]
  call rax
  test eax, eax
  jne L2ad0
  mov r8d, dword ptr [rsp + 0x288]
  test r8d, r8d
  je L2ad0
  cmp byte ptr [rsp + 0x390], 0
  jne L2ae8
  .byte 0x66,0x90  # nop 
L2ad0:
  xor eax, eax
L2ad2:
  movups xmm6, xmmword ptr [rsp + 0x3b0]
  add rsp, 0x3c8
  pop rbx
  pop rdi
  ret 
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L2ae8:
  lea r8, [rsp + 0x20]
  xor eax, eax
  mov ecx, 0x26
  mov rdx, qword ptr [rip + var_513a8]
  mov rdi, r8
  rep stosq qword ptr [rdi], rax
  mov rax, qword ptr [rip + num_43008]  # 4.25995e-43
  movups xmmword ptr [rsp + 0x30], xmm6
  mov qword ptr [rsp + 0x40], 1
  mov qword ptr [rsp + 0x20], rax
  test rdx, rdx
  je L2b50
  mov rcx, qword ptr [rip + g_host_41360]
  mov rax, qword ptr [rcx + 0x40]
  test rax, rax
  je L2b50
  mov rcx, qword ptr [rcx + 8]
  call rax
  test eax, eax
  jne L2b50
  mov ecx, dword ptr [rsp + 0x28]
  test ecx, ecx
  je L2b50
  cmp byte ptr [rsp + 0x130], 0
  jne L2ad0
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L2b50:
  mov rbx, qword ptr [rip + num_43000]  # 4.25995e-43
  lea r8, [rsp + 0x150]
  mov rdx, qword ptr [rip + var_513a0]
  xor eax, eax
  mov ecx, 0x26
  mov rdi, r8
  rep stosq qword ptr [rdi], rax
  mov qword ptr [rsp + 0x150], rbx
  movups xmmword ptr [rsp + 0x160], xmm6
  test rdx, rdx
  je L2bc0
  mov rcx, qword ptr [rip + g_host_41360]
  mov rax, qword ptr [rcx + 0x40]
  test rax, rax
  je L2bc0
  mov rcx, qword ptr [rcx + 8]
  call rax
  test eax, eax
  jne L2bc0
  mov edx, dword ptr [rsp + 0x158]
  test edx, edx
  je L2bc0
  cmp byte ptr [rsp + 0x260], 0
  jne L2ad0
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L2bc0:
  lea r8, [rsp + 0x280]
  mov rdx, qword ptr [rip + var_51398]
  mov ecx, 0x26
  xor eax, eax
  mov rdi, r8
  rep stosq qword ptr [rdi], rax
  mov qword ptr [rsp + 0x280], rbx
  movups xmmword ptr [rsp + 0x290], xmm6
  test rdx, rdx
  je L2c30
  mov rcx, qword ptr [rip + g_host_41360]
  mov rax, qword ptr [rcx + 0x40]
  test rax, rax
  je L2c30
  mov rcx, qword ptr [rcx + 8]
  call rax
  test eax, eax
  jne L2c30
  mov eax, dword ptr [rsp + 0x288]
  test eax, eax
  je L2c30
  cmp byte ptr [rsp + 0x390], 0
  sete al
  jmp L2ad2
  .byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr cs:[rax + rax]
L2c30:
  mov eax, 1
  jmp L2ad2
  .p2align 4

# ---- fn_2c40  (41 bytes)
fn_2c40:
  mov rcx, qword ptr [rip + var_c6100]
  lea rax, [rip + var_c6110]
  cmp rcx, rax
  je L2c68
  mov rax, qword ptr [rip + var_c6110]
  lea rdx, [rax + rax + 2]
  jmp _ZdlPvy
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L2c68:
  ret 
  nop
  .p2align 4

# ---- fn_2c70  (614 bytes)
fn_2c70:
  push rbx
  sub rsp, 0x70
  movups xmmword ptr [rsp], xmm6
  movups xmmword ptr [rsp + 0x10], xmm7
  movups xmmword ptr [rsp + 0x20], xmm8
  movups xmmword ptr [rsp + 0x30], xmm9
  movups xmmword ptr [rsp + 0x40], xmm10
  movups xmmword ptr [rsp + 0x50], xmm11
  movups xmmword ptr [rsp + 0x60], xmm12
  mov ebx, dword ptr [rdx + 0xc]
  mov eax, dword ptr [r8]
  movsxd r11, dword ptr [rsp + 0xb0]
  mov r10, qword ptr [rdx + 0x60]
  imul rax, rbx
  add rax, r11
  lea rdx, [rax*8]
  sub rdx, rax
  mov eax, dword ptr [r9]
  lea rdx, [r10 + rdx*4]
  imul rax, rbx
  movss xmm0, dword ptr [rdx]
  movss xmm4, dword ptr [rdx + 4]
  movss xmm3, dword ptr [rdx + 8]
  movss xmm5, dword ptr [rdx + 0xc]
  add rax, r11
  lea r8, [rax*8]
  sub r8, rax
  lea rax, [r10 + r8*4]
  mov r8, qword ptr [rsp + 0xa0]
  movss xmm12, dword ptr [rax]
  movss xmm11, dword ptr [rax + 4]
  movss xmm10, dword ptr [rax + 8]
  movss xmm9, dword ptr [rax + 0xc]
  movups xmm2, xmm12
  movups xmm6, xmm11
  movss xmm1, dword ptr [r8]
  mulss xmm6, xmm4
  mulss xmm2, xmm0
  addss xmm2, xmm6
  movups xmm6, xmm10
  mulss xmm6, xmm3
  addss xmm2, xmm6
  movups xmm6, xmm5
  mulss xmm6, xmm9
  addss xmm2, xmm6
  pxor xmm6, xmm6
  comiss xmm6, xmm2
  ja L2ec0
  movss xmm7, dword ptr [rip + num_4303c]  # 1
  movups xmm8, xmm7
L2d59:
  mulss xmm12, xmm1
  movups xmm6, xmm7
  movups xmm2, xmm9
  subss xmm6, xmm1
  mulss xmm11, xmm1
  mulss xmm2, xmm1
  mulss xmm10, xmm1
  mulss xmm8, xmm6
  mulss xmm0, xmm8
  mulss xmm4, xmm8
  mulss xmm5, xmm8
  mulss xmm3, xmm8
  addss xmm0, xmm12
  addss xmm4, xmm11
  addss xmm5, xmm2
  movups xmm2, xmm0
  addss xmm3, xmm10
  mulss xmm2, xmm0
  movups xmm8, xmm4
  mulss xmm8, xmm4
  addss xmm2, xmm8
  movups xmm8, xmm3
  mulss xmm8, xmm3
  addss xmm2, xmm8
  movups xmm8, xmm5
  mulss xmm8, xmm5
  addss xmm2, xmm8
  sqrtss xmm2, xmm2
  comiss xmm2, dword ptr [rip + num_43010]  # 1e-06
  jbe L2eb0
  divss xmm0, xmm2
  movups xmm7, xmm5
  divss xmm4, xmm2
  divss xmm3, xmm2
  divss xmm7, xmm2
L2df8:
  movss xmm5, dword ptr [rax + 0x10]
  movss xmm2, dword ptr [rdx + 0x10]
  movss xmm8, dword ptr [rdx + 0x14]
  mulss xmm5, xmm1
  mulss xmm2, xmm6
  mulss xmm8, xmm6
  mulss xmm6, dword ptr [rdx + 0x18]
  addss xmm2, xmm5
  movss xmm5, dword ptr [rax + 0x14]
  mulss xmm5, xmm1
  mulss xmm1, dword ptr [rax + 0x18]
  mov rax, qword ptr [rsp + 0xa8]
  cmp byte ptr [rax + 0xd8], 0
  addss xmm5, xmm8
  addss xmm1, xmm6
  unpcklps xmm2, xmm5
  je L2e62
  movq xmm5, qword ptr [rip + num_43018]  # -0
  xorps xmm2, xmm5
  movss xmm5, dword ptr [rip + num_43020]  # -0
  xorps xmm0, xmm5
  xorps xmm4, xmm5
L2e62:
  unpcklps xmm3, xmm7
  unpcklps xmm0, xmm4
  movups xmm6, xmmword ptr [rsp]
  movups xmm7, xmmword ptr [rsp + 0x10]
  movups xmm8, xmmword ptr [rsp + 0x20]
  movups xmm9, xmmword ptr [rsp + 0x30]
  movlhps xmm0, xmm3
  mov rax, rcx
  movups xmm10, xmmword ptr [rsp + 0x40]
  movups xmm11, xmmword ptr [rsp + 0x50]
  movups xmmword ptr [rcx], xmm0
  movups xmm12, xmmword ptr [rsp + 0x60]
  movlps qword ptr [rcx + 0x10], xmm2
  movss dword ptr [rcx + 0x18], xmm1
  add rsp, 0x70
  pop rbx
  ret 
  .byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr [rax + rax]
L2eb0:
  pxor xmm3, xmm3
  movups xmm4, xmm3
  movups xmm0, xmm3
  jmp L2df8
  nop 
L2ec0:
  movss xmm8, dword ptr [rip + num_43164]  # -1
  movss xmm7, dword ptr [rip + num_4303c]  # 1
  jmp L2d59
  .p2align 4

# ---- fn_2ee0  (558 bytes)
fn_2ee0:
  push r15
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x4c8
  lea rcx, [rip + str_42032]
  mov ebx, 1
  call qword ptr [rip + __imp_GetModuleHandleW]
  test rax, rax
  je L2f20
L2f0a:
  mov eax, ebx
  add rsp, 0x4c8
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  pop r15
  ret 
L2f20:
  lea rbx, [rsp + 0x60]
  lea rdi, [rsp + 0x60]
  mov ecx, 0x41
  mov r8d, 0x104
  rep stosq qword ptr [rdi], rax
  mov rdx, rbx
  lea rsi, [rsp + 0x30]
  lea rdi, [rsp + 0x20]
  mov rcx, qword ptr [rip + var_c6148]
  call qword ptr [rip + __imp_GetModuleFileNameW]
  mov rcx, rbx
  mov qword ptr [rsp + 0x20], rsi
  call wcslen
  mov rdx, rbx
  mov rcx, rdi
  lea r8, [rbx + rax*2]
  lea rbx, [rip + str_4204e]
  call wstring_from_range
  mov rcx, rbx
  call wcslen
  mov r8, 0xffffffffffffffff
  mov rdx, rbx
  mov rcx, rdi
  mov r9, rax
  call _ZNKSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE12find_last_ofEPKwyy
  mov r9, qword ptr [rsp + 0x28]
  add rax, 1
  cmp r9, rax
  jb L30ca
  mov rdx, qword ptr [rsp + 0x20]
  xor ecx, ecx
  mov qword ptr [rsp + 0x28], rax
  lea r13, [rip + str_420a0]
  lea rbp, [rsp + 0x40]
  lea r12, [rsp + 0x50]
  mov word ptr [rdx + rax*2], cx
  mov rcx, r13
  call wcslen
  mov r14, qword ptr [rsp + 0x28]
  xor r8d, r8d
  mov rcx, rbp
  mov qword ptr [rsp + 0x40], r12
  mov r15, qword ptr [rsp + 0x20]
  mov rbx, rax
  lea rdx, [rax + r14]
  mov word ptr [rsp + 0x50], r8w
  mov qword ptr [rsp + 0x48], 0
  call _ZNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE7reserveEy
  movabs rax, 0x1fffffffffffffff
  sub rax, qword ptr [rsp + 0x48]
  cmp rax, r14
  jb L30e0
  mov r8, r14
  mov rdx, r15
  mov rcx, rbp
  call _ZNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE9_M_appendEPKwy
  movabs rax, 0x1fffffffffffffff
  sub rax, qword ptr [rsp + 0x48]
  cmp rax, rbx
  jb L30be
  mov r8, rbx
  mov rdx, r13
  mov rcx, rbp
  call _ZNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE9_M_appendEPKwy
  mov rcx, qword ptr [rsp + 0x40]
  lea rdx, [rsp + 0x270]
  call qword ptr [rip + __imp_FindFirstFileW]
  mov rcx, qword ptr [rsp + 0x40]
  mov rbx, rax
  cmp rcx, r12
  je L3078
  mov rax, qword ptr [rsp + 0x50]
  lea rdx, [rax + rax + 2]
  call _ZdlPvy
L3078:
  cmp rbx, -1
  je L30b0
  mov rcx, rbx
  call qword ptr [rip + __imp_FindClose]
  mov ebx, 1
L308c:
  mov rcx, qword ptr [rsp + 0x20]
  cmp rcx, rsi
  je L2f0a
  mov rax, qword ptr [rsp + 0x30]
  lea rdx, [rax + rax + 2]
  call _ZdlPvy
  jmp L2f0a
  .byte 0x66,0x90  # nop 
L30b0:
  call qword ptr [rip + __imp_GetLastError]
  cmp eax, 2
  setne bl
  jmp L308c
L30be:
  lea rcx, [rip + str_420be]  # 'basic_string::append'
  call _ZSt20__throw_length_errorPKc
L30ca:
  mov r8, rax
  lea rdx, [rip + str_42054]  # 'basic_string::erase'
  lea rcx, [rip + str_42068]  # '%s: __pos (which is %zu) > this->size() (which is %zu)'
  call _ZSt24__throw_out_of_range_fmtPKcz
L30e0:
  lea rcx, [rip + str_420be]  # 'basic_string::append'
  call _ZSt20__throw_length_errorPKc
L30ec:
  mov rcx, rbp
  mov rbx, rax
  call _ZNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE10_M_disposeEv
L30f7:
  mov rcx, rdi
  call _ZNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE10_M_disposeEv
  mov rcx, rbx
  call _Unwind_Resume
  jmp L30ec
  mov rbx, rax
  jmp L30f7
  .p2align 4

# ---- fn_3110  (2191 bytes)
fn_3110:
  push r15
  mov eax, 0x2438
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  call ___chkstk_ms
  sub rsp, rax
  movups xmmword ptr [rsp + 0x23b0], xmm6
  movups xmmword ptr [rsp + 0x23c0], xmm7
  movups xmmword ptr [rsp + 0x23d0], xmm8
  movups xmmword ptr [rsp + 0x23e0], xmm9
  movups xmmword ptr [rsp + 0x23f0], xmm10
  movups xmmword ptr [rsp + 0x2400], xmm11
  movups xmmword ptr [rsp + 0x2410], xmm12
  movups xmmword ptr [rsp + 0x2420], xmm13
  movups xmm6, xmmword ptr [rip + num_43030]  # 0
  mov rsi, rdx
  mov rbp, rcx
  mov rdi, r8
  mov ebx, r9d
  mov r12d, r9d
  lea r13, [rsp + 0x320]
  lea rax, [rsp + 0x330]
  lea rdx, [rsp + 0x23b0]
  nop dword ptr [rax]
L31a0:
  mov qword ptr [rax + 0x20], 0
  add rax, 0x34
  movups xmmword ptr [rax - 0x34], xmm6
  movups xmmword ptr [rax - 0x24], xmm6
  mov dword ptr [rax - 0xc], 0
  cmp rax, rdx
  jne L31a0
  call now_seconds
  test bl, bl
  jne L329a
  movq rax, xmm0
  xchg qword ptr [rip + var_55408], rax
L31d9:
  test rsi, rsi
  je L3240
  test rdi, rdi
  je L3240
  mov r9d, dword ptr [rip + data_410e0]
  test r9d, r9d
  js L3240
  mov ecx, r9d
  lea rax, [rip + var_55440]
  imul rcx, rcx, 0x1c328
  lea r10, [rax + rcx]
  mov r15d, dword ptr [r10]
  mov edx, r15d
  and edx, 1
  mov dword ptr [rsp + 0x38], edx
  jne L3240
  movsxd r9, r9d
  imul rdx, r9, 0x1c328
  add rdx, rax
  cmp rbp, qword ptr [rdx + 8]
  jne L3240
  mov r11d, dword ptr [rdx + 0x10]
  lea r8d, [r11 - 1]
  mov dword ptr [rsp + 0x28], r11d
  cmp r8d, 0x9f
  jbe L32d6
L3240:
  movups xmm6, xmmword ptr [rsp + 0x23b0]
  movups xmm7, xmmword ptr [rsp + 0x23c0]
  movups xmm8, xmmword ptr [rsp + 0x23d0]
  movups xmm9, xmmword ptr [rsp + 0x23e0]
  movups xmm10, xmmword ptr [rsp + 0x23f0]
  movups xmm11, xmmword ptr [rsp + 0x2400]
  movups xmm12, xmmword ptr [rsp + 0x2410]
  movups xmm13, xmmword ptr [rsp + 0x2420]
  add rsp, 0x2438
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  pop r15
  ret 
L329a:
  movq xmm1, qword ptr [rip + var_55408]
  movupd xmm2, xmm0
  subsd xmm2, xmm1
  movsd xmm3, qword ptr [rip + num_43040]  # 0.02
  comisd xmm3, xmm2
  jbe L31d9
  movupd xmm2, xmm1
  cmpnlesd xmm2, xmm0
  andpd xmm0, xmm2
  andnpd xmm2, xmm1
  orpd xmm0, xmm2
  jmp L31d9
L32d6:
  pxor xmm1, xmm1
  subsd xmm0, qword ptr [rdx + 0x18]
  divsd xmm0, qword ptr [rip + num_43048]  # 0.0166667
  comisd xmm0, xmm1
  ja L3935
  movss xmm7, dword ptr [rip + num_4303c]  # 1
  mov r11d, 1
  pxor xmm1, xmm1
  xor r8d, r8d
  movups xmm2, xmm7
L3309:
  mov edx, dword ptr [rsp + 0x28]
  movsxd r8, r8d
  movups xmm9, xmm2
  movups xmm8, xmm1
  movups xmm5, xmm1
  imul r9, r9, 0x70ca
  mov dword ptr [rsp + 0x3c], r15d
  movups xmm4, xmm2
  mov dword ptr [rsp + 0x320], edx
  lea r14, [rcx + 0x107a4]
  xorps xmm4, xmmword ptr [rip + num_43020]  # -0
  shufps xmm9, xmm9, 0xe0
  mov qword ptr [rsp + 0x2480], rbp
  shufps xmm8, xmm8, 0xe0
  shufps xmm5, xmm5, 0
  lea rdx, [r8 + r9 + 8]
  mov qword ptr [rsp + 0x2488], rsi
  movss xmm3, dword ptr [rax + rdx*4]
  movsxd rdx, r11d
  mov r11, r8
  lea r9, [r9 + rdx + 8]
  shl r11, 4
  movss xmm0, dword ptr [rax + r9*4]
  lea r9, [rax + rcx + 0x3a4]
  mov rcx, rdx
  sub r11, r8
  shl rcx, 4
  shl r11, 7
  lea r8, [r8 + r8*4]
  subss xmm0, xmm3
  sub rcx, rdx
  add r11, r14
  shl r8, 9
  shl rcx, 7
  lea rdx, [rdx + rdx*4]
  mov qword ptr [rsp + 0x30], r8
  xor r8d, r8d
  add rcx, r14
  shl rdx, 9
  lea r14, [rsp + 0x328]
  mulss xmm0, xmm1
  add rcx, rax
  add rax, r11
  movsxd r11, dword ptr [rsp + 0x28]
  mov r15, r14
  mov qword ptr [rsp + 0x28], r11
  mov r11, rdx
  mov rdx, r14
  addss xmm0, xmm3
  pxor xmm3, xmm3
  movss dword ptr [rsp + 0x324], xmm0
  jmp L3470
L33f3:
  shufps xmm10, xmm10, 0
  divps xmm0, xmm10
L33fc:
  add r8, 1
  add r9, 0x10
  add rcx, 0xc
  add rax, 0xc
  movq xmm10, qword ptr [rax - 0xc]
  movq xmm11, qword ptr [rcx - 0xc]
  mov byte ptr [rdx + 4], sil
  add rdx, 0x34
  movss xmm12, dword ptr [rax - 4]
  movups xmmword ptr [rdx - 0x2c], xmm0
  mov rsi, qword ptr [rsp + 0x28]
  mulps xmm11, xmm8
  mov dword ptr [rdx - 0x34], ebp
  movups xmm0, xmmword ptr [r9 - 0x10]
  mulps xmm10, xmm9
  mulss xmm12, xmm2
  movups xmmword ptr [rdx - 0x1c], xmm0
  addps xmm10, xmm11
  movss xmm11, dword ptr [rcx - 4]
  mulss xmm11, xmm1
  movlps qword ptr [rdx - 0xc], xmm10
  addss xmm11, xmm12
  movss dword ptr [rdx - 4], xmm11
  cmp r8, rsi
  je L3573
L3470:
  mov r14, qword ptr [rsp + 0x30]
  movups xmm10, xmmword ptr [r9 + r11 + 0xa00]
  mov ebp, dword ptr [r10 + r8*4 + 0x84]
  movzx esi, byte ptr [r10 + r8 + 0x304]
  movups xmm11, xmmword ptr [r9 + r14 + 0xa00]
  movups xmm13, xmm10
  shufps xmm13, xmm10, 0x55
  movups xmm0, xmm11
  movups xmm12, xmm11
  mulss xmm0, xmm10
  shufps xmm12, xmm11, 0x55
  mulss xmm12, xmm13
  movups xmm13, xmm10
  unpckhps xmm13, xmm10
  addss xmm0, xmm12
  movups xmm12, xmm11
  unpckhps xmm12, xmm11
  mulss xmm12, xmm13
  movups xmm13, xmm10
  shufps xmm13, xmm10, 0xff
  mulps xmm10, xmm5
  addss xmm0, xmm12
  movups xmm12, xmm11
  shufps xmm12, xmm11, 0xff
  mulss xmm12, xmm13
  addss xmm0, xmm12
  movups xmm12, xmm4
  cmpltss xmm0, xmm3
  andps xmm12, xmm0
  andnps xmm0, xmm2
  orps xmm0, xmm12
  shufps xmm0, xmm0, 0
  mulps xmm0, xmm11
  addps xmm0, xmm10
  movups xmm13, xmm0
  movups xmm10, xmm0
  movups xmm12, xmm0
  mulss xmm10, xmm0
  shufps xmm13, xmm0, 0x55
  unpckhps xmm12, xmm0
  movups xmm11, xmm0
  mulss xmm13, xmm13
  shufps xmm11, xmm0, 0xff
  mulss xmm12, xmm12
  mulss xmm11, xmm11
  addss xmm10, xmm13
  addss xmm10, xmm12
  addss xmm10, xmm11
  sqrtss xmm10, xmm10
  comiss xmm10, dword ptr [rip + num_43010]  # 1e-06
  ja L33f3
  movups xmm0, xmm6
  jmp L33fc
L3573:
  mov rbp, qword ptr [rsp + 0x2480]
  mov rsi, qword ptr [rsp + 0x2488]
  mov r14, r15
  mov r15d, dword ptr [rsp + 0x3c]
  mov eax, dword ptr [r10]
  cmp r15d, eax
  jne L3240
  movss xmm6, dword ptr [rsp + 0x324]
  pxor xmm0, xmm0
  comiss xmm6, xmm0
  movups xmm11, xmm6
  shufps xmm11, xmm11, 0xe0
  jbe L3240
  comiss xmm7, xmm6
  jb L3240
  xor r8d, r8d
  lea rcx, [rbp + 0x1d0]
  mov edx, 4
  call fn_19f0
  test al, al
  je L38f8
  mov r9d, dword ptr [rbp + 0x1d0]
  lea eax, [r9 - 1]
  cmp eax, 0xfff
  ja L38f8
  movsxd rbp, dword ptr [rsp + 0x320]
  test ebp, ebp
  jle L38f8
  lea rax, [rbp + rbp*2]
  mov rdx, r14
  mov ecx, 0xffffffff
  mov r8d, 0x40000000
  lea rax, [rbp + rax*4]
  lea r10, [r13 + rax*4 + 8]
  .byte 0x66,0x90  # nop 
L3620:
  mov eax, dword ptr [rdx]
  cmp r8d, eax
  cmovg r8d, eax
  cmp ecx, eax
  cmovl ecx, eax
  add rdx, 0x34
  cmp r10, rdx
  jne L3620
  test r8d, r8d
  js L38f8
  cmp ecx, r9d
  jae L38f8
  sub ecx, r8d
  lea eax, [rcx + 1]
  lea rdx, [rax + rax*2]
  movsxd rax, r8d
  xor r8d, r8d
  lea rax, [rax + rax*2]
  shl rdx, 2
  lea rcx, [rdi + rax*4]
  call fn_19f0
  test al, al
  je L38f8
  lea r13, [rsp + 0xa0]
  mov r8, r14
  xor edx, edx
  lea rbp, [r13 + rbp*4]
  mov rcx, r13
L3687:
  mov eax, dword ptr [r8]
  lea rax, [rax + rax*2]
  mov eax, dword ptr [rdi + rax*4]
  movzx r9d, ax
  mov dword ptr [rcx], eax
  cmp edx, r9d
  cmovae r9, rdx
  test ax, ax
  cmovns rdx, r9
  mov r9d, eax
  shr r9d, 0x10
  mov eax, r9d
  cmp edx, eax
  cmovae rax, rdx
  test r9w, r9w
  cmovns rdx, rax
  add rcx, 4
  add r8, 0x34
  cmp rbp, rcx
  jne L3687
  lea rdx, [rdx*4 + 0x10]
  mov r8d, 1
  mov rcx, rsi
  call fn_19f0
  test al, al
  je L38f8
  movss xmm10, dword ptr [rip + num_4305c]  # 1.2
  movss xmm8, dword ptr [rip + num_43070]  # 3.40282e+38
  movss xmm9, dword ptr [rip + num_43060]  # nan
  jmp L3716
L3705:
  add r13, 4
  add r14, 0x34
  cmp r13, rbp
  je L3917
L3716:
  movzx eax, word ptr [r13 + 2]
  test ax, ax
  js L37d6
  lea rdi, [rsi + rax*4]
  mov rax, qword ptr [rdi]
  mov rdx, qword ptr [rdi + 8]
  mov qword ptr [rsp + 0x90], rax
  mov qword ptr [rsp + 0x98], rdx
  cmp eax, -1
  je L3905
  movq xmm5, rdx
  movd xmm0, eax
  movd xmm1, edx
  shufps xmm5, xmm5, 0x55
  mulss xmm0, xmm0
  movdqu xmm2, xmm5
  movq xmm5, rax
  shufps xmm5, xmm5, 0x55
  mulss xmm1, xmm1
  movdqu xmm3, xmm5
  mulss xmm3, xmm5
  mulss xmm2, xmm2
  addss xmm0, xmm3
  addss xmm0, xmm1
  addss xmm0, xmm2
  comiss xmm0, dword ptr [rip + num_43058]  # 0.8
  jbe L37d6
  comiss xmm10, xmm0
  jbe L37d6
  lea rax, [rsp + 0x90]
L379d:
  movdqu xmm4, xmmword ptr [rax]
  lea rcx, [rsp + 0x70]
  lea rdx, [rsp + 0x60]
  movups xmm3, xmm6
  lea r8, [rsp + 0x50]
  movups xmmword ptr [rsp + 0x60], xmm4
  movdqu xmm5, xmmword ptr [r14 + 8]
  movups xmmword ptr [rsp + 0x50], xmm5
  call fn_1d760
  add dword ptr [rsp + 0x38], 1
  movdqu xmm4, xmmword ptr [rsp + 0x70]
  movups xmmword ptr [rdi], xmm4
L37d6:
  cmp byte ptr [r14 + 4], 0
  je L3705
  movzx eax, word ptr [r13]
  test ax, ax
  js L3705
  lea r15, [rsi + rax*4]
  mov rax, qword ptr [r15]
  mov edi, dword ptr [r15]
  mov qword ptr [rsp + 0x90], rax
  mov eax, dword ptr [r15 + 8]
  mov dword ptr [rsp + 0x98], eax
  cmp edi, -1
  je L3705
  movd xmm0, edi
  andps xmm0, xmm9
  ucomiss xmm8, xmm0
  jb L3705
  movss xmm13, dword ptr [rsp + 0x94]
  movups xmm0, xmm13
  andps xmm0, xmm9
  ucomiss xmm8, xmm0
  jb L3705
  movss xmm12, dword ptr [rsp + 0x98]
  movups xmm0, xmm12
  andps xmm0, xmm9
  ucomiss xmm8, xmm0
  jb L3705
  mov rax, qword ptr [rsp + 0x90]
  lea rcx, [rsp + 0x40]
  mov qword ptr [rsp + 0x40], rax
  mov eax, dword ptr [rsp + 0x98]
  mov dword ptr [rsp + 0x48], eax
  call fn_1d390
  movss xmm1, dword ptr [rip + num_43074]  # 10
  comiss xmm1, xmm0
  jbe L3705
  movups xmm0, xmm7
  movss xmm3, dword ptr [r14 + 0x30]
  movq xmm1, qword ptr [r14 + 0x28]
  movd xmm2, edi
  subss xmm0, xmm6
  unpcklps xmm2, xmm13
  mulss xmm3, xmm6
  mulps xmm1, xmm11
  movups xmm4, xmm0
  mulss xmm0, xmm12
  shufps xmm4, xmm4, 0xe0
  mulps xmm2, xmm4
  addss xmm0, xmm3
  addps xmm1, xmm2
  movss dword ptr [rsp + 0x88], xmm0
  mov eax, dword ptr [rsp + 0x88]
  movlps qword ptr [rsp + 0x80], xmm1
  mov dword ptr [r15 + 8], eax
  movq qword ptr [r15], xmm1
  jmp L3705
  .byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00  # nop dword ptr [rax]
L38f8:
  lock add dword ptr [rip + var_55418], 1
  jmp L3240
L3905:
  test r12b, r12b
  je L37d6
  lea rax, [r14 + 0x18]
  jmp L379d
L3917:
  movzx ebx, bl
  lea rdx, [rip + var_55410]
  mov eax, dword ptr [rsp + 0x38]
  xchg dword ptr [rdx + rbx*4], eax
  lock add dword ptr [rip + var_5541c], 1
  jmp L3240
L3935:
  comisd xmm0, qword ptr [rip + num_43050]  # 43
  ja L3240
  cvttsd2si r8d, xmm0
  mov edx, 0x17
  pxor xmm1, xmm1
  cmp r8d, edx
  cmovg r8d, edx
  cvtsi2sd xmm1, r8d
  lea r11d, [r8 + 1]
  subsd xmm0, xmm1
  comisd xmm0, qword ptr [rip + num_42ff0]  # 1
  jbe L3983
  movss xmm7, dword ptr [rip + num_4303c]  # 1
  pxor xmm2, xmm2
  movups xmm1, xmm7
  jmp L3309
L3983:
  movss xmm7, dword ptr [rip + num_4303c]  # 1
  pxor xmm1, xmm1
  cvtsd2ss xmm1, xmm0
  movups xmm2, xmm7
  subss xmm2, xmm1
  jmp L3309
  nop
  .p2align 4

# ---- fn_39a0  (108 bytes)
fn_39a0:
  push rbx
  sub rsp, 0x20
  mov rbx, rcx
  mov rcx, qword ptr [rip + var_55420]
  test rcx, rcx
  je L39dd
  test rbx, rbx
  je L39dd
  mov rdx, qword ptr [rbx + 0x28]
  mov rax, qword ptr [rbx + 0x40]
  mov r10, qword ptr [rbx + 0x48]
  test rdx, rdx
  setne r9b
  test rax, rax
  setne r8b
  test r9b, r8b
  je L39dd
  test r10, r10
  jne L39f0
L39dd:
  mov rcx, rbx
  add rsp, 0x20
  pop rbx
  .byte 0x48,0xff,0x25; .long var_553f8-.-4  # jmp qword ptr [rip + var_553f8]
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L39f0:
  cmp rcx, qword ptr [rax + 0x40]
  jne L39dd
  mov rax, qword ptr [r10]
  test rax, rax
  je L39dd
  xor r9d, r9d
  lea r8, [rax + 0x20]
  call fn_3110
  jmp L39dd
  .p2align 4

# ---- fn_3a10  (87 bytes)
fn_3a10:
  push rbx
  sub rsp, 0x40
  mov rbx, r9
  test rcx, rcx
  jne L3a30
L3a1d:
  mov r9, rbx
  add rsp, 0x40
  pop rbx
  .byte 0x48,0xff,0x25; .long var_553f0-.-4  # jmp qword ptr [rip + var_553f0]
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L3a30:
  mov rax, qword ptr [rip + var_55420]
  cmp rcx, rax
  jne L3a1d
  mov r9d, 1
  mov qword ptr [rsp + 0x38], r8
  mov qword ptr [rsp + 0x30], rdx
  mov qword ptr [rsp + 0x28], rcx
  call fn_3110
  mov r8, qword ptr [rsp + 0x38]
  mov rdx, qword ptr [rsp + 0x30]
  mov rcx, qword ptr [rsp + 0x28]
  jmp L3a1d
  .p2align 4

# ---- fn_3a70  (1535 bytes)
fn_3a70:
  push r15
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x108
  cmp qword ptr [rip + data_41098], 0
  je L3a9b
  cmp qword ptr [rip + data_410d8], 0
  jne L3b86
L3a9b:
  mov eax, dword ptr [rip + var_513c0]
  lea edx, [rax + 1]
  lea rax, [rip + str_42200]  # 'tried too often this session'
  mov dword ptr [rip + var_513c0], edx
  cmp edx, 8
  jg L3ae4
  lea r14, [rip + data_41060]
  lea rbp, [r14 + 0x80]
  mov rdi, r14
L3ac7:
  mov r13, qword ptr [rdi + 8]
  mov edx, dword ptr [rdi]
  mov rax, qword ptr [rip + g_shared2_41350]
  test rax, rax
  jne L3b90
L3add:
  lea rax, [rip + str_421c0]  # 'the code is not what this build has'
L3ae4:
  add rsp, 0x108
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  pop r15
  ret 
  .byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop dword ptr [rax + rax]
L3b00:
  mov rbx, qword ptr [rsp + 0x60]
  mov edx, 2
  mov rcx, rbx
  call fn_1450
  mov edx, eax
  lea rax, [rip + str_42220]  # 'the code could not be changed just now'
  test dl, dl
  je L3ae4
  lea rsi, [rip + str_421e4]  # " (on top of another mod's)"
  cmp byte ptr [rsp + 0x76], 0
  lea rdi, [rip + num_421ff]
  mov rax, qword ptr [rsp + 0xb0]
  mov r8, rsi
  mov edx, dword ptr [rip + data_41060]
  lea rbx, [rip + str_42247]  # 'hook in at +%08X%s'
  cmove r8, rdi
  mov rcx, rbx
  mov qword ptr [rip + data_41098], rax
  call vise_log
  cmp byte ptr [rsp + 0x77], 0
  mov rax, qword ptr [rsp + 0xc8]
  mov rcx, rbx
  cmove rsi, rdi
  mov edx, dword ptr [rip + data_410a0]
  mov qword ptr [rip + data_410d8], rax
  mov r8, rsi
  call vise_log
L3b86:
  xor eax, eax
  jmp L3ae4
  nop dword ptr [rax]
L3b90:
  mov qword ptr [rsp + 0xa0], 0
  lea r12d, [rdx + 5]
  add r12, rax
  cmp r12, 0xffff
  jbe L3add
  lea rax, [r12 + 0xe]
  cmp r12, rax
  jae L3add
  movabs rdx, 0x7fffffff0000
  cmp rdx, rax
  jb L3add
  mov rax, qword ptr [rip + __imp_GetCurrentProcess]
  lea rsi, [rsp + 0xd0]
  lea rbx, [rsp + 0xa0]
  mov qword ptr [rsp + 0x38], rax
  call rax
  mov qword ptr [rsp + 0x20], rbx
  mov r9d, 0xe
  mov r8, rsi
  mov rcx, rax
  mov rax, qword ptr [rip + __imp_ReadProcessMemory]
  mov rdx, r12
  mov qword ptr [rsp + 0x68], rax
  call rax
  test eax, eax
  je L3add
  cmp qword ptr [rsp + 0xa0], 0xe
  jne L3add
  mov rcx, qword ptr [r13 + 5]
  cmp qword ptr [rsp + 0xd0], rcx
  jne L3add
  mov rax, qword ptr [r13 + 0xb]
  cmp qword ptr [rsp + 0xd6], rax
  jne L3add
  add rdi, 0x40
  cmp rbp, rdi
  jne L3ac7
  mov qword ptr [rsp + 0x60], rbx
  mov r15, qword ptr [rsp + 0x38]
  xor r13d, r13d
  mov rdi, rbx
  mov r10, r14
L3c6c:
  mov rax, qword ptr [rip + g_shared2_41350]
  mov qword ptr [rsp + 0xd0], 0
  mov edx, dword ptr [r10]
  lea rbx, [rdx + rax]
  cmp rbx, 0xffff
  jbe L3cb0
  lea rax, [rbx + 0x13]
  cmp rbx, rax
  jae L3cb0
  movabs rcx, 0x7fffffff0000
  cmp rcx, rax
  jae L3cbc
  .byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr [rax + rax]
L3cb0:
  lea rax, [rip + str_42171]  # 'the code is not readable'
  jmp L3ae4
L3cbc:
  mov qword ptr [rsp + 0x40], r10
  call r15
  mov qword ptr [rsp + 0x20], rsi
  mov r9d, 0x13
  mov rdx, rbx
  mov rcx, rax
  lea rax, [rsp + 0x80]
  mov qword ptr [rsp + 0x38], rax
  mov r8, rax
  mov rax, qword ptr [rsp + 0x68]
  call rax
  test eax, eax
  je L3cb0
  cmp qword ptr [rsp + 0xd0], 0x13
  mov r10, qword ptr [rsp + 0x40]
  jne L3cb0
  mov r8, qword ptr [r10 + 8]
  mov rax, qword ptr [rsp + 0x80]
  mov rcx, qword ptr [rsp + 0x88]
  xor rax, qword ptr [r8]
  xor rcx, qword ptr [r8 + 8]
  or rax, rcx
  je L3ff0
L3d24:
  cmp byte ptr [rsp + 0x80], 0xe9
  mov ecx, 1
  jne L3add
  mov rdx, qword ptr [r8 + 5]
  cmp qword ptr [rsp + 0x85], rdx
  jne L3add
  mov rax, qword ptr [r8 + 0xb]
  cmp qword ptr [rsp + 0x8b], rax
  jne L3add
  mov eax, 1
L3d60:
  mov byte ptr [rsp + r13 + 0x76], al
  mov rax, qword ptr [rip + num_43080]  # nan
  mov r12, rbx
  lea r14, [rsp + 0x78]
  mov qword ptr [r10 + 0x20], rbx
  mov rbp, qword ptr [rip + __imp_VirtualQuery]
  xor r12w, r12w
  mov qword ptr [rsp + 0x78], rax
  mov qword ptr [rsp + 0x48], r10
  mov dword ptr [rsp + 0x54], ecx
  mov qword ptr [rsp + 0x58], r15
  mov qword ptr [rsp + 0x40], rdi
  mov rdi, r14
L3d9e:
  mov r15d, dword ptr [rdi]
  mov ecx, r15d
  shl ecx, 0x10
  movsxd rcx, ecx
  lea r14, [rcx + r12]
  cmp r14, 0x10000
  jle L3e66
  mov r9, r14
  sub r9, rbx
  mov rax, r9
  neg rax
  cmovs rax, r9
  cmp rax, 0x6fffffff
  jle L3e1a
  jmp L3e66
  .byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop dword ptr [rax + rax]
L3de0:
  add r14, 0x10000
  add rax, qword ptr [rsp + 0xe8]
  cmp rax, r14
  cmovl rax, r14
  add rax, 0xffff
  xor ax, ax
  mov r14, rax
L3e02:
  mov rdx, r14
  sub rdx, rbx
  mov rax, rdx
  neg rax
  cmovs rax, rdx
  cmp rax, 0x6fffffff
  jg L3e66
L3e1a:
  mov r8d, 0x30
  mov rdx, rsi
  mov rcx, r14
  call rbp
  test rax, rax
  je L3e66
  cmp dword ptr [rsp + 0xf0], 0x10000
  je L3ea0
L3e3a:
  mov rax, qword ptr [rsp + 0xd0]
  test r15d, r15d
  jns L3de0
  sub r14, 0x10000
  sub rax, 1
  cmp r14, rax
  cmovg r14, rax
  xor r14w, r14w
  cmp r14, 0x10000
  jg L3e02
L3e66:
  add rdi, 4
  cmp qword ptr [rsp + 0x38], rdi
  jne L3d9e
  mov rdx, r13
  lea rax, [rip + data_41060]
  shl rdx, 6
  mov qword ptr [rax + rdx + 0x28], 0
  lea rax, [rip + str_421a3]  # 'no memory near the code'
  jmp L3ae4
  .byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop dword ptr [rax + rax]
L3ea0:
  mov r9d, 4
  mov r8d, 0x3000
  mov edx, 0x1000
  mov rcx, r14
  call qword ptr [rip + __imp_VirtualAlloc]
  test rax, rax
  je L3e3a
  mov r8, qword ptr [rsp + 0x80]
  mov r10, qword ptr [rsp + 0x48]
  xor r9d, r9d
  mov dword ptr [rsp + 0xd0], 0x25ff
  mov word ptr [rsp + 0xd4], r9w
  mov ecx, dword ptr [rsp + 0x54]
  mov rdi, qword ptr [rsp + 0x40]
  mov r15, qword ptr [rsp + 0x58]
  mov qword ptr [r10 + 0x30], r8
  mov qword ptr [r10 + 0x28], rax
  mov r8, qword ptr [r10 + 0x10]
  mov dword ptr [rax], 0x25ff
  movzx r9d, word ptr [rsp + 0xd4]
  mov qword ptr [rax + 6], r8
  mov word ptr [rax + 4], r9w
  test ecx, ecx
  je L4010
  movsxd rcx, dword ptr [rsp + 0x81]
  mov rax, qword ptr [r10 + 0x18]
  lea rdx, [rbx + rcx + 5]
  mov qword ptr [rax], rdx
L3f35:
  mov qword ptr [rsp + 0x38], r10
  mov rcx, qword ptr [r10 + 0x28]
  mov r9, rsi
  mov r8d, 0x20
  mov edx, 0x1000
  call qword ptr [rip + __imp_VirtualProtect]
  mov r10, qword ptr [rsp + 0x38]
  test eax, eax
  jne L3f70
  lea rax, [rip + str_4218a]  # 'could not ready the jump'
  jmp L3ae4
  .byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr [rax + rax]
L3f70:
  mov rbp, qword ptr [r10 + 0x28]
  add rdi, 0x18
  call r15
  mov r8d, 0x40
  mov rcx, rax
  mov rdx, rbp
  call qword ptr [rip + __imp_FlushInstructionCache]
  mov r10, qword ptr [rsp + 0x38]
  mov rcx, qword ptr [r10 + 0x20]
  mov rax, qword ptr [r10 + 0x30]
  add r10, 0x40
  mov rdx, qword ptr [r10 - 0x18]
  movq xmm0, qword ptr [r10 - 0x10]
  lea r8, [rcx + 5]
  mov al, 0xe9
  mov qword ptr [rdi - 0x18], rcx
  sub edx, r8d
  movabs r8, 0xffffff00000000ff
  shl rdx, 8
  and rax, r8
  or rax, rdx
  movq xmm1, rax
  punpcklqdq xmm0, xmm1
  movups xmmword ptr [rdi - 0x10], xmm0
  test r13, r13
  jne L3b00
  mov r13d, 1
  jmp L3c6c
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L3ff0:
  mov eax, dword ptr [r8 + 0xf]
  cmp dword ptr [rsp + 0x8f], eax
  jne L3d24
  xor ecx, ecx
  xor eax, eax
  jmp L3d60
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L4010:
  mov rcx, qword ptr [r10 + 8]
  mov rax, qword ptr [r10 + 0x28]
  xor edx, edx
  mov r8d, dword ptr [rcx]
  mov dword ptr [rax + 0x20], r8d
  movzx ecx, word ptr [rcx + 4]
  mov word ptr [rax + 0x24], cx
  mov rax, qword ptr [r10 + 0x28]
  mov word ptr [rsp + 0xd4], dx
  lea rdx, [rbx + 6]
  mov dword ptr [rsp + 0xd0], 0x25ff
  mov dword ptr [rax + 0x26], 0x25ff
  movzx ecx, word ptr [rsp + 0xd4]
  mov qword ptr [rax + 0x2c], rdx
  mov word ptr [rax + 0x2a], cx
  mov rax, qword ptr [r10 + 0x28]
  mov rdx, qword ptr [r10 + 0x18]
  add rax, 0x20
  mov qword ptr [rdx], rax
  jmp L3f35
  nop
  .p2align 4

# ---- CustomAnim_State  (136 bytes)
  .globl CustomAnim_State
CustomAnim_State:
  push rsi
  push rbx
  sub rsp, 0x28
  mov rbx, qword ptr [rip + .refptr._CRT_MT]
  mov edx, dword ptr [rbx]
  test edx, edx
  jne L40a0
  cmp qword ptr [rip + var_51348], 0
  je L40ba
  mov esi, 1
L4092:
  mov eax, esi
  add rsp, 0x28
  pop rbx
  pop rsi
  ret 
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L40a0:
  lea rcx, [rip + var_51360]
  call __gthr_win32_mutex_lock
  test eax, eax
  jne L40f0
  cmp qword ptr [rip + var_51348], 0
  jne L40c3
L40ba:
  cmp byte ptr [rip + var_51330], 0
  je L40e8
L40c3:
  mov esi, 1
L40c8:
  mov eax, dword ptr [rbx]
  test eax, eax
  je L4092
  lea rcx, [rip + var_51360]
  call __gthr_win32_mutex_unlock
  mov eax, esi
  add rsp, 0x28
  pop rbx
  pop rsi
  ret 
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L40e8:
  mov esi, dword ptr [rip + var_51328]
  jmp L40c8
L40f0:
  mov ecx, eax
  call _ZSt20__throw_system_errori
  nop 
  .p2align 4

# ---- vise_plugin_init  (2391 bytes)
  .globl vise_plugin_init
vise_plugin_init:
  push r15
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x2a8
  mov rsi, rcx
  test rcx, rcx
  je L4127
  cmp dword ptr [rcx], 0x57
  jbe L4127
  cmp word ptr [rcx + 4], 1
  je L4148
L4127:
  mov edi, 2
L412c:
  mov eax, edi
  add rsp, 0x2a8
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  pop r15
  ret 
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L4148:
  cmp word ptr [rcx + 6], 0
  je L4127
  lea rax, [rip + str_4225a]  # 'CustomAnim'
  mov r8d, 0x104
  mov qword ptr [rip + g_host_41360], rcx
  lea rdi, [rsp + 0x90]
  mov qword ptr [rdx + 8], rax
  mov ecx, 0x41
  movabs rbx, 0x1000100000038
  lea r12, [rsp + 0x80]
  mov qword ptr [rip + g_logname_41340], rax
  lea rax, [rip + str_42265]  # '0.4'
  lea rbp, [rip + str_4204e]
  mov qword ptr [rdx + 0x18], rax
  lea rax, [rip + str_42269]  # 'EmoteWheel'
  mov qword ptr [rdx + 0x28], rax
  xor eax, eax
  rep stosq qword ptr [rdi], rax
  mov qword ptr [rdx], rbx
  lea rbx, [rsp + 0x90]
  mov rcx, qword ptr [rip + var_c6148]
  mov qword ptr [rdx + 0x10], 0xa
  lea rdi, [rsp + 0x70]
  mov qword ptr [rdx + 0x20], 3
  mov qword ptr [rdx + 0x30], 0xa
  mov rdx, rbx
  call qword ptr [rip + __imp_GetModuleFileNameW]
  mov rcx, rbx
  mov qword ptr [rsp + 0x70], r12
  call wcslen
  mov rdx, rbx
  mov rcx, rdi
  lea r8, [rbx + rax*2]
  call wstring_from_range
  mov rcx, rbp
  call wcslen
  mov r8, 0xffffffffffffffff
  mov rdx, rbp
  mov rcx, rdi
  mov r9, rax
  call _ZNKSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE12find_last_ofEPKwyy
  mov r9, qword ptr [rsp + 0x78]
  add rax, 1
  cmp r9, rax
  jb L49e2
  mov rdx, qword ptr [rsp + 0x70]
  xor r11d, r11d
  mov qword ptr [rsp + 0x78], rax
  lea r13, [rip + str_42274]
  mov rcx, r13
  mov word ptr [rdx + rax*2], r11w
  call wcslen
  mov r8, rax
  movabs rax, 0x1fffffffffffffff
  sub rax, qword ptr [rsp + 0x78]
  cmp rax, r8
  jb L49f8
  mov rdx, r13
  mov rcx, rdi
  call _ZNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE9_M_appendEPKwy
  mov rcx, qword ptr [rsp + 0x70]
  xor edx, edx
  call qword ptr [rip + __imp_CreateDirectoryW]
  lea rcx, [rip + str_4228a]
  lea r15, [rsp + 0x60]
  call wcslen
  mov r14, qword ptr [rsp + 0x78]
  xor r10d, r10d
  mov qword ptr [rsp + 0x50], r15
  mov rbp, rax
  mov rax, qword ptr [rsp + 0x70]
  mov qword ptr [rsp + 0x58], 0
  lea rdx, [rbp + r14]
  mov word ptr [rsp + 0x60], r10w
  mov qword ptr [rsp + 0x38], rax
  lea rax, [rsp + 0x50]
  mov rcx, rax
  mov qword ptr [rsp + 0x30], rax
  call _ZNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE7reserveEy
  movabs rax, 0x1fffffffffffffff
  sub rax, qword ptr [rsp + 0x58]
  cmp rax, r14
  jb L4a04
  mov rdx, qword ptr [rsp + 0x38]
  mov rcx, qword ptr [rsp + 0x30]
  mov r8, r14
  call _ZNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE9_M_appendEPKwy
  movabs rax, 0x1fffffffffffffff
  sub rax, qword ptr [rsp + 0x58]
  cmp rax, rbp
  jb L4a10
  mov rcx, qword ptr [rsp + 0x30]
  mov r8, rbp
  lea rdx, [rip + str_4228a]
  call _ZNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE9_M_appendEPKwy
  mov rcx, qword ptr [rsp + 0x70]
  cmp rcx, r12
  je L4920
  mov rax, qword ptr [rsp + 0x80]
  lea rdx, [rax + rax + 2]
  call _ZdlPvy
  mov rcx, qword ptr [rip + var_c6100]
  mov rdx, qword ptr [rsp + 0x50]
  mov rax, rcx
  cmp rdx, r15
  je L4980
L4365:
  lea r8, [rip + var_c6110]
  movdqu xmm0, xmmword ptr [rsp + 0x58]
  cmp rcx, r8
  je L4990
  mov r8, qword ptr [rip + var_c6110]
  mov qword ptr [rip + var_c6100], rdx
  movups xmmword ptr [rip + var_c6108], xmm0
  test rcx, rcx
  je L43c6
  mov qword ptr [rsp + 0x50], rcx
  mov qword ptr [rsp + 0x60], r8
L439f:
  mov qword ptr [rsp + 0x58], 0
  xor r8d, r8d
  mov word ptr [rax], r8w
  cmp rax, r15
  je L43c6
  mov rdx, qword ptr [rsp + 0x60]
  mov rcx, rax
  lea rdx, [rdx + rdx + 2]
  call _ZdlPvy
L43c6:
  lea r14, [rip + str_4228e]
  mov rcx, r14
  call wcslen
  mov r15, qword ptr [rip + var_c6108]
  xor ecx, ecx
  mov qword ptr [rsp + 0x70], r12
  mov rbp, rax
  mov rax, qword ptr [rip + var_c6100]
  mov word ptr [rsp + 0x80], cx
  mov rcx, rdi
  mov qword ptr [rsp + 0x78], 0
  lea rdx, [rbp + r15]
  mov qword ptr [rsp + 0x30], rax
  call _ZNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE7reserveEy
  movabs rax, 0x1fffffffffffffff
  sub rax, qword ptr [rsp + 0x78]
  cmp rax, r15
  jb L49ca
  mov rdx, qword ptr [rsp + 0x30]
  mov r8, r15
  mov rcx, rdi
  call _ZNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE9_M_appendEPKwy
  movabs rax, 0x1fffffffffffffff
  sub rax, qword ptr [rsp + 0x78]
  cmp rax, rbp
  jb L49d6
  mov r8, rbp
  mov rdx, r14
  mov rcx, rdi
  call _ZNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE9_M_appendEPKwy
  mov rax, qword ptr [rsp + 0x70]
  mov r9, rbx
  mov dword ptr [rsp + 0x20], 0x10
  lea r8, [rip + str_422a8]
  lea rdx, [rip + str_422b0]
  mov rcx, r13
  mov qword ptr [rsp + 0x28], rax
  call qword ptr [rip + __imp_GetPrivateProfileStringW]
  movzx eax, word ptr [rsp + 0x90]
  and eax, 0xffffffdf
  cmp ax, 0x46
  je L48d0
  xor edx, edx
  xor r8d, r8d
  mov rcx, rbx
  call wcstol
  lea edx, [rax - 1]
  cmp edx, 0xfd
  ja L48ed
L44bb:
  mov rcx, qword ptr [rsp + 0x70]
  mov dword ptr [rip + var_c60f4], eax
  cmp rcx, r12
  je L44dd
  mov rax, qword ptr [rsp + 0x80]
  lea rdx, [rax + rax + 2]
  call _ZdlPvy
L44dd:
  mov rcx, r14
  lea r12, [rsp + 0xa0]
  call wcslen
  mov rbp, qword ptr [rip + var_c6108]
  xor edx, edx
  mov rcx, rbx
  mov word ptr [rsp + 0xa0], dx
  mov r15, qword ptr [rip + var_c6100]
  mov rdi, rax
  lea rdx, [rax + rbp]
  mov qword ptr [rsp + 0x90], r12
  mov qword ptr [rsp + 0x98], 0
  call _ZNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE7reserveEy
  movabs rax, 0x1fffffffffffffff
  sub rax, qword ptr [rsp + 0x98]
  cmp rax, rbp
  jb L49b2
  mov r8, rbp
  mov rdx, r15
  mov rcx, rbx
  call _ZNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE9_M_appendEPKwy
  movabs rax, 0x1fffffffffffffff
  sub rax, qword ptr [rsp + 0x98]
  cmp rax, rdi
  jb L49be
  mov r8, rdi
  mov rdx, r14
  mov rcx, rbx
  call _ZNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE9_M_appendEPKwy
  mov r9, qword ptr [rsp + 0x90]
  xor r8d, r8d
  lea rdx, [rip + str_422b8]
  mov rcx, r13
  call qword ptr [rip + __imp_GetPrivateProfileIntW]
  mov rcx, qword ptr [rsp + 0x90]
  cmp eax, 1
  sete byte ptr [rip + var_c60f0]
  cmp rcx, r12
  je L45be
  mov rax, qword ptr [rsp + 0xa0]
  lea rdx, [rax + rax + 2]
  call _ZdlPvy
L45be:
  mov edx, dword ptr [rip + var_c60f4]
  test edx, edx
  je L48f8
  lea rcx, [rip + str_422c8]  # 'test key is on (key number %d)'
  call vise_log
L45d8:
  mov rdx, qword ptr [rip + g_host_41360]
  lea rdi, [rip + str_422f7]  # 'PLAYER::PLAYER_PED_ID'
  mov qword ptr [rsp + 0x90], 0
  mov rax, qword ptr [rdx + 0x50]
  test rax, rax
  je L462b
  lea r9, [rsp + 0x40]
  mov qword ptr [rsp + 0x40], rdi
  mov r8, rbx
  mov qword ptr [rsp + 0x48], 0x15
  mov rcx, qword ptr [rdx + 8]
  mov rdx, r9
  call rax
  test eax, eax
  jne L462b
  mov rax, qword ptr [rsp + 0x90]
  test rax, rax
  jne L463c
L462b:
  mov rdx, rdi
  lea rcx, [rip + str_4230d]  # 'native not found: %s'
  call vise_log
  xor eax, eax
L463c:
  mov rdx, qword ptr [rip + g_host_41360]
  mov qword ptr [rip + var_513b8], rax
  lea rdi, [rip + str_42322]  # 'PED::IS_PED_ON_FOOT'
  mov qword ptr [rsp + 0x90], 0
  mov rax, qword ptr [rdx + 0x50]
  test rax, rax
  je L4696
  lea r9, [rsp + 0x40]
  mov qword ptr [rsp + 0x40], rdi
  mov r8, rbx
  mov qword ptr [rsp + 0x48], 0x13
  mov rcx, qword ptr [rdx + 8]
  mov rdx, r9
  call rax
  test eax, eax
  jne L4696
  mov rax, qword ptr [rsp + 0x90]
  test rax, rax
  jne L46a7
L4696:
  mov rdx, rdi
  lea rcx, [rip + str_4230d]  # 'native not found: %s'
  call vise_log
  xor eax, eax
L46a7:
  mov rdx, qword ptr [rip + g_host_41360]
  mov qword ptr [rip + var_513b0], rax
  lea rdi, [rip + str_42336]  # 'PED::IS_PED_DEAD_OR_DYING'
  mov qword ptr [rsp + 0x90], 0
  mov rax, qword ptr [rdx + 0x50]
  test rax, rax
  je L4701
  lea r9, [rsp + 0x40]
  mov qword ptr [rsp + 0x40], rdi
  mov r8, rbx
  mov qword ptr [rsp + 0x48], 0x19
  mov rcx, qword ptr [rdx + 8]
  mov rdx, r9
  call rax
  test eax, eax
  jne L4701
  mov rax, qword ptr [rsp + 0x90]
  test rax, rax
  jne L4712
L4701:
  mov rdx, rdi
  lea rcx, [rip + str_4230d]  # 'native not found: %s'
  call vise_log
  xor eax, eax
L4712:
  mov rdx, qword ptr [rip + g_host_41360]
  mov qword ptr [rip + var_513a8], rax
  lea rdi, [rip + str_42350]  # 'PED::IS_PED_RAGDOLL'
  mov qword ptr [rsp + 0x90], 0
  mov rax, qword ptr [rdx + 0x50]
  test rax, rax
  je L476c
  lea r9, [rsp + 0x40]
  mov qword ptr [rsp + 0x40], rdi
  mov r8, rbx
  mov qword ptr [rsp + 0x48], 0x13
  mov rcx, qword ptr [rdx + 8]
  mov rdx, r9
  call rax
  test eax, eax
  jne L476c
  mov rax, qword ptr [rsp + 0x90]
  test rax, rax
  jne L477d
L476c:
  mov rdx, rdi
  lea rcx, [rip + str_4230d]  # 'native not found: %s'
  call vise_log
  xor eax, eax
L477d:
  mov rdx, qword ptr [rip + g_host_41360]
  mov qword ptr [rip + var_513a0], rax
  lea rdi, [rip + str_42364]  # 'ENTITY::IS_ENTITY_IN_AIR'
  mov qword ptr [rsp + 0x90], 0
  mov rax, qword ptr [rdx + 0x50]
  test rax, rax
  je L47d7
  lea r9, [rsp + 0x40]
  mov qword ptr [rsp + 0x40], rdi
  mov r8, rbx
  mov qword ptr [rsp + 0x48], 0x18
  mov rcx, qword ptr [rdx + 8]
  mov rdx, r9
  call rax
  test eax, eax
  jne L47d7
  mov rax, qword ptr [rsp + 0x90]
  test rax, rax
  jne L47e8
L47d7:
  mov rdx, rdi
  lea rcx, [rip + str_4230d]  # 'native not found: %s'
  call vise_log
  xor eax, eax
L47e8:
  cmp qword ptr [rip + var_513b8], 0
  mov qword ptr [rip + var_51398], rax
  mov edi, 6
  je L412c
  mov r8, rbx
  lea rdx, [rip + fn_3a10]
  mov ecx, 5
  call qword ptr [rip + __imp_GetModuleHandleExW]
  test eax, eax
  je L4910
  xor r9d, r9d
  xor r8d, r8d
  xor edx, edx
  xor ecx, ecx
  call qword ptr [rip + __imp_CreateEventW]
  mov qword ptr [rip + var_c6130], rax
  test rax, rax
  je L4910
  mov rcx, qword ptr [rsi + 8]
  lea r9, [rip + var_c6140]
  xor r8d, r8d
  lea rdx, [rip + fn_6e00]
  call qword ptr [rsi + 0x18]
  mov edi, eax
  test eax, eax
  jne L412c
  mov qword ptr [rsp + 0x28], 0
  xor r9d, r9d
  xor edx, edx
  xor ecx, ecx
  mov dword ptr [rsp + 0x20], 0
  mov rbx, qword ptr [rip + __imp_CreateThread]
  lea r8, [rip + fn_a820]
  call rbx
  mov qword ptr [rip + var_c6138], rax
  mov eax, dword ptr [rip + var_c60f4]
  test eax, eax
  je L412c
  mov qword ptr [rsp + 0x28], 0
  xor r9d, r9d
  xor edx, edx
  xor ecx, ecx
  mov dword ptr [rsp + 0x20], 0
  lea r8, [rip + fn_65f0]
  call rbx
  mov qword ptr [rip + var_c6128], rax
  jmp L412c
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L48d0:
  lea rcx, [rsp + 0x92]
  call qword ptr [rip + __imp__wtoi]
  lea edx, [rax - 1]
  add eax, 0x6f
  cmp edx, 0x17
  jbe L44bb
L48ed:
  xor eax, eax
  jmp L44bb
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L48f8:
  lea rcx, [rip + str_422e7]  # 'test key is off'
  call vise_log
  jmp L45d8
  .byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00  # nop dword ptr [rax]
L4910:
  mov edi, 8
  jmp L412c
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L4920:
  mov rcx, qword ptr [rip + var_c6100]
  mov rdx, qword ptr [rsp + 0x50]
  mov r8, qword ptr [rsp + 0x58]
  mov rax, rcx
  cmp rdx, r15
  jne L4365
  nop dword ptr [rax]
L4940:
  test r8, r8
  je L4967
  cmp r8, 1
  je L49a8
  add r8, r8
  mov rdx, r15
  call memcpy
  mov rdx, qword ptr [rsp + 0x50]
  mov r8, qword ptr [rsp + 0x58]
  mov rcx, qword ptr [rip + var_c6100]
L4967:
  xor r9d, r9d
  mov qword ptr [rip + var_c6108], r8
  mov rax, rdx
  mov word ptr [rcx + r8*2], r9w
  jmp L439f
  .byte 0x66,0x90  # nop 
L4980:
  mov r8, qword ptr [rsp + 0x58]
  jmp L4940
  .byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr [rax + rax]
L4990:
  mov qword ptr [rip + var_c6100], rdx
  movups xmmword ptr [rip + var_c6108], xmm0
  jmp L43c6
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L49a8:
  movzx eax, word ptr [rsp + 0x60]
  mov word ptr [rcx], ax
  jmp L4967
L49b2:
  lea rcx, [rip + str_420be]  # 'basic_string::append'
  call _ZSt20__throw_length_errorPKc
L49be:
  lea rcx, [rip + str_420be]  # 'basic_string::append'
  call _ZSt20__throw_length_errorPKc
L49ca:
  lea rcx, [rip + str_420be]  # 'basic_string::append'
  call _ZSt20__throw_length_errorPKc
L49d6:
  lea rcx, [rip + str_420be]  # 'basic_string::append'
  call _ZSt20__throw_length_errorPKc
L49e2:
  mov r8, rax
  lea rdx, [rip + str_42054]  # 'basic_string::erase'
  lea rcx, [rip + str_42068]  # '%s: __pos (which is %zu) > this->size() (which is %zu)'
  call _ZSt24__throw_out_of_range_fmtPKcz
L49f8:
  lea rcx, [rip + str_420be]  # 'basic_string::append'
  call _ZSt20__throw_length_errorPKc
L4a04:
  lea rcx, [rip + str_420be]  # 'basic_string::append'
  call _ZSt20__throw_length_errorPKc
L4a10:
  lea rcx, [rip + str_420be]  # 'basic_string::append'
  call _ZSt20__throw_length_errorPKc
L4a1c:
  mov rbx, rax
L4a1f:
  mov rcx, rdi
  call _ZNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE10_M_disposeEv
  mov rcx, rbx
  call _Unwind_Resume
L4a2f:
  mov rsi, rax
  mov rcx, rbx
  call _ZNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE10_M_disposeEv
  mov rcx, rsi
  call _Unwind_Resume
  jmp L4a1c
  mov rcx, qword ptr [rsp + 0x30]
  mov rbx, rax
  call _ZNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE10_M_disposeEv
  jmp L4a1f
  jmp L4a1c
  jmp L4a2f
  .p2align 4

# ---- DllMain  (47 bytes)
  .globl DllMain
DllMain:
  sub rsp, 0x28
  cmp edx, 1
  je L4a78
  mov eax, 1
  add rsp, 0x28
  ret 
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L4a78:
  mov qword ptr [rip + var_c6148], rcx
  call qword ptr [rip + __imp_DisableThreadLibraryCalls]
  mov eax, 1
  add rsp, 0x28
  ret 
  nop
  .p2align 4

# ---- fn_4a90  (725 bytes)
fn_4a90:
  push rdi
  push rsi
  push rbx
  sub rsp, 0x20
  mov rsi, rcx
  mov rcx, qword ptr [rcx + 0x2a0]
  test rcx, rcx
  je L4aab
  call fn_4a90
L4aab:
  mov rcx, qword ptr [rsi + 0x248]
  lea rax, [rsi + 0x258]
  cmp rcx, rax
  je L4ace
  mov rax, qword ptr [rsi + 0x258]
  lea rdx, [rax + 1]
  call _ZdlPvy
L4ace:
  mov rcx, qword ptr [rsi + 0x230]
  test rcx, rcx
  je L4ae9
  mov rdx, qword ptr [rsi + 0x240]
  sub rdx, rcx
  call _ZdlPvy
L4ae9:
  mov rcx, qword ptr [rsi + 0x218]
  test rcx, rcx
  je L4b04
  mov rdx, qword ptr [rsi + 0x228]
  sub rdx, rcx
  call _ZdlPvy
L4b04:
  mov rcx, qword ptr [rsi + 0x200]
  test rcx, rcx
  je L4b1f
  mov rdx, qword ptr [rsi + 0x210]
  sub rdx, rcx
  call _ZdlPvy
L4b1f:
  mov rdi, qword ptr [rsi + 0x1f0]
  mov rbx, qword ptr [rsi + 0x1e8]
  cmp rdi, rbx
  je L4b61
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L4b38:
  mov rcx, qword ptr [rbx]
  lea rax, [rbx + 0x10]
  cmp rcx, rax
  je L4b51
  mov rax, qword ptr [rbx + 0x10]
  lea rdx, [rax + 1]
  call _ZdlPvy
L4b51:
  add rbx, 0x20
  cmp rdi, rbx
  jne L4b38
  mov rbx, qword ptr [rsi + 0x1e8]
L4b61:
  test rbx, rbx
  je L4b78
  mov rdx, qword ptr [rsi + 0x1f8]
  mov rcx, rbx
  sub rdx, rbx
  call _ZdlPvy
L4b78:
  mov rdi, qword ptr [rsi + 0x190]
  mov rbx, qword ptr [rsi + 0x188]
  cmp rdi, rbx
  je L4bb9
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L4b90:
  mov rcx, qword ptr [rbx]
  lea rax, [rbx + 0x10]
  cmp rcx, rax
  je L4ba9
  mov rax, qword ptr [rbx + 0x10]
  lea rdx, [rax + 1]
  call _ZdlPvy
L4ba9:
  add rbx, 0x20
  cmp rdi, rbx
  jne L4b90
  mov rbx, qword ptr [rsi + 0x188]
L4bb9:
  test rbx, rbx
  je L4bd0
  mov rdx, qword ptr [rsi + 0x198]
  mov rcx, rbx
  sub rdx, rbx
  call _ZdlPvy
L4bd0:
  mov rcx, qword ptr [rsi + 0x168]
  test rcx, rcx
  je L4beb
  mov rdx, qword ptr [rsi + 0x178]
  sub rdx, rcx
  call _ZdlPvy
L4beb:
  mov rcx, qword ptr [rsi + 0x150]
  test rcx, rcx
  je L4c06
  mov rdx, qword ptr [rsi + 0x160]
  sub rdx, rcx
  call _ZdlPvy
L4c06:
  mov rcx, qword ptr [rsi + 0x138]
  test rcx, rcx
  je L4c21
  mov rdx, qword ptr [rsi + 0x148]
  sub rdx, rcx
  call _ZdlPvy
L4c21:
  mov rcx, qword ptr [rsi + 0x108]
  test rcx, rcx
  je L4c3c
  mov rdx, qword ptr [rsi + 0x118]
  sub rdx, rcx
  call _ZdlPvy
L4c3c:
  mov rcx, qword ptr [rsi + 0xd0]
  test rcx, rcx
  je L4c57
  mov rdx, qword ptr [rsi + 0xe0]
  sub rdx, rcx
  call _ZdlPvy
L4c57:
  mov rcx, qword ptr [rsi + 0xa0]
  test rcx, rcx
  je L4c72
  mov rdx, qword ptr [rsi + 0xb0]
  sub rdx, rcx
  call _ZdlPvy
L4c72:
  mov rcx, qword ptr [rsi + 0x80]
  test rcx, rcx
  je L4c8d
  mov rdx, qword ptr [rsi + 0x90]
  sub rdx, rcx
  call _ZdlPvy
L4c8d:
  mov rcx, qword ptr [rsi + 0x68]
  test rcx, rcx
  je L4ca2
  mov rdx, qword ptr [rsi + 0x78]
  sub rdx, rcx
  call _ZdlPvy
L4ca2:
  mov rcx, qword ptr [rsi + 0x50]
  test rcx, rcx
  je L4cb7
  mov rdx, qword ptr [rsi + 0x60]
  sub rdx, rcx
  call _ZdlPvy
L4cb7:
  mov rcx, qword ptr [rsi + 0x38]
  test rcx, rcx
  je L4ccc
  mov rdx, qword ptr [rsi + 0x48]
  sub rdx, rcx
  call _ZdlPvy
L4ccc:
  mov rcx, qword ptr [rsi + 0x20]
  test rcx, rcx
  je L4ce1
  mov rdx, qword ptr [rsi + 0x30]
  sub rdx, rcx
  call _ZdlPvy
L4ce1:
  mov rbx, qword ptr [rsi + 8]
  test rbx, rbx
  je L4d1c
  mov rdx, qword ptr [rbx + 8]
  lea rcx, [rbx + 8]
  movabs rax, 0x100000001
  cmp rdx, rax
  je L4d30
  mov rax, qword ptr [rip + .refptr._CRT_MT]
  mov eax, dword ptr [rax]
  test eax, eax
  jne L4d50
  mov eax, dword ptr [rbx + 8]
  lea edx, [rax - 1]
  mov dword ptr [rbx + 8], edx
L4d17:
  cmp eax, 1
  je L4d5b
L4d1c:
  mov edx, 0x2a8
  mov rcx, rsi
  add rsp, 0x20
  pop rbx
  pop rsi
  pop rdi
  jmp _ZdlPvy
L4d30:
  mov rax, qword ptr [rbx]
  mov rcx, rbx
  mov qword ptr [rbx + 8], 0
  call qword ptr [rax + 0x10]
  mov rax, qword ptr [rbx]
  mov rcx, rbx
  call qword ptr [rax + 0x18]
  jmp L4d1c
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L4d50:
  mov eax, 0xffffffff
  lock xadd dword ptr [rcx], eax
  jmp L4d17
L4d5b:
  mov rcx, rbx
  call _ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
  jmp L4d1c
  .p2align 4

# ---- free_clip  (25 bytes)
free_clip:
  mov rcx, qword ptr [rip + var_51388]
  test rcx, rcx
  je L4d88
  jmp fn_4a90
  .byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00  # nop dword ptr [rax]
L4d88:
  ret 
  .p2align 4

# ---- fn_4d90  (67 bytes)
fn_4d90:
  push rbx
  sub rsp, 0x20
  xor eax, eax
  mov ebx, ecx
  xchg qword ptr [rip + var_55420], rax
  mov eax, 0xffffffff
  xchg dword ptr [rip + data_410e0], eax
  mov rcx, qword ptr [rip + var_51388]
  mov qword ptr [rip + var_51388], 0
  test rcx, rcx
  je L4dc7
  call fn_4a90
L4dc7:
  xchg dword ptr [rip + var_51328], ebx
  add rsp, 0x20
  pop rbx
  ret 
  nop
  .p2align 4

# ---- fn_4de0  (253 bytes)
fn_4de0:
  push rsi
  push rbx
  sub rsp, 0x28
  mov rbx, rcx
  mov rcx, qword ptr [rcx + 0x80]
  lea rax, [rbx + 0x90]
  cmp rcx, rax
  je L4e0c
  mov rax, qword ptr [rbx + 0x90]
  lea rdx, [rax + 1]
  call _ZdlPvy
L4e0c:
  mov rcx, qword ptr [rbx + 0x78]
  test rcx, rcx
  je L4e1a
  call fn_4a90
L4e1a:
  mov rsi, qword ptr [rbx + 0x50]
  test rsi, rsi
  je L4e55
  mov rdx, qword ptr [rsi + 8]
  lea rcx, [rsi + 8]
  movabs rax, 0x100000001
  cmp rdx, rax
  je L4e90
  mov rax, qword ptr [rip + .refptr._CRT_MT]
  mov eax, dword ptr [rax]
  test eax, eax
  jne L4ec0
  mov eax, dword ptr [rsi + 8]
  lea edx, [rax - 1]
  mov dword ptr [rsi + 8], edx
L4e50:
  cmp eax, 1
  je L4ed0
L4e55:
  mov rcx, qword ptr [rbx + 0x20]
  lea rax, [rbx + 0x30]
  cmp rcx, rax
  je L4e70
  mov rax, qword ptr [rbx + 0x30]
  lea rdx, [rax + rax + 2]
  call _ZdlPvy
L4e70:
  mov rcx, qword ptr [rbx]
  lea rax, [rbx + 0x10]
  cmp rcx, rax
  je L4eb0
  mov rax, qword ptr [rbx + 0x10]
  lea rdx, [rax + rax + 2]
  add rsp, 0x28
  pop rbx
  pop rsi
  jmp _ZdlPvy
L4e90:
  mov rax, qword ptr [rsi]
  mov rcx, rsi
  mov qword ptr [rsi + 8], 0
  call qword ptr [rax + 0x10]
  mov rax, qword ptr [rsi]
  mov rcx, rsi
  call qword ptr [rax + 0x18]
  jmp L4e55
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L4eb0:
  add rsp, 0x28
  pop rbx
  pop rsi
  ret 
  .byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr [rax + rax]
L4ec0:
  mov eax, 0xffffffff
  lock xadd dword ptr [rcx], eax
  jmp L4e50
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L4ed0:
  mov rcx, rsi
  call _ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
  .byte 0xe9; .long L4e55-.-4  # jmp L4e55
  nop
  .p2align 4

# ---- fn_4ee0  (253 bytes)
fn_4ee0:
  push rsi
  push rbx
  sub rsp, 0x28
  mov rbx, rcx
  mov rcx, qword ptr [rcx + 0x80]
  lea rax, [rbx + 0x90]
  cmp rcx, rax
  je L4f0c
  mov rax, qword ptr [rbx + 0x90]
  lea rdx, [rax + 1]
  call _ZdlPvy
L4f0c:
  mov rcx, qword ptr [rbx + 0x78]
  test rcx, rcx
  je L4f1a
  call fn_4a90
L4f1a:
  mov rsi, qword ptr [rbx + 0x50]
  test rsi, rsi
  je L4f55
  mov rdx, qword ptr [rsi + 8]
  lea rcx, [rsi + 8]
  movabs rax, 0x100000001
  cmp rdx, rax
  je L4fa0
  mov rax, qword ptr [rip + .refptr._CRT_MT]
  mov eax, dword ptr [rax]
  test eax, eax
  jne L4fc0
  mov eax, dword ptr [rsi + 8]
  lea edx, [rax - 1]
  mov dword ptr [rsi + 8], edx
L4f50:
  cmp eax, 1
  je L4fd0
L4f55:
  mov rcx, qword ptr [rbx + 0x20]
  lea rax, [rbx + 0x30]
  cmp rcx, rax
  je L4f70
  mov rax, qword ptr [rbx + 0x30]
  lea rdx, [rax + rax + 2]
  call _ZdlPvy
L4f70:
  mov rcx, qword ptr [rbx]
  lea rax, [rbx + 0x10]
  cmp rcx, rax
  je L4f8a
  mov rax, qword ptr [rbx + 0x10]
  lea rdx, [rax + rax + 2]
  call _ZdlPvy
L4f8a:
  mov edx, 0xf8
  mov rcx, rbx
  add rsp, 0x28
  pop rbx
  pop rsi
  jmp _ZdlPvy
  nop dword ptr [rax]
L4fa0:
  mov rax, qword ptr [rsi]
  mov rcx, rsi
  mov qword ptr [rsi + 8], 0
  call qword ptr [rax + 0x10]
  mov rax, qword ptr [rsi]
  mov rcx, rsi
  call qword ptr [rax + 0x18]
  jmp L4f55
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L4fc0:
  mov eax, 0xffffffff
  lock xadd dword ptr [rcx], eax
  jmp L4f50
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L4fd0:
  mov rcx, rsi
  call _ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
  jmp L4f55
  .p2align 4

# ---- fn_4fe0  (569 bytes)
fn_4fe0:
  push rsi
  push rbx
  sub rsp, 0x68
  movups xmmword ptr [rsp + 0x50], xmm6
  cmp byte ptr [rip + var_51390], 0
  movdqu xmm6, xmmword ptr [rdx]
  mov rbx, rcx
  je L50e8
  cmp byte ptr [rip + var_51391], 0
  je L5102
L500c:
  lea rsi, [rsp + 0x20]
  movups xmmword ptr [rsp + 0x20], xmm6
  mov rcx, rsi
  call fn_2a50
  test al, al
  je L50b0
  mov rcx, rsi
  movups xmmword ptr [rsp + 0x20], xmm6
  call fn_24800
  mov rsi, qword ptr [rbx]
  mov qword ptr [rsi + 0x68], rax
  movups xmmword ptr [rsi + 0x58], xmm6
  test rax, rax
  je L5148
  call now_seconds
  mov rsi, qword ptr [rip + .refptr._CRT_MT]
  mov rax, qword ptr [rbx]
  mov edx, dword ptr [rsi]
  movsd qword ptr [rax + 0xa8], xmm0
  test edx, edx
  jne L5110
L5068:
  mov rcx, qword ptr [rip + var_51340]
  mov qword ptr [rbx], 0
  mov qword ptr [rip + var_51340], rax
  test rcx, rcx
  je L5087
  call fn_4ee0
L5087:
  mov eax, dword ptr [rsi]
  test eax, eax
  jne L5130
L5091:
  mov rcx, qword ptr [rip + var_c6130]
  movups xmm6, xmmword ptr [rsp + 0x50]
  add rsp, 0x68
  pop rbx
  pop rsi
  .byte 0x48,0xff,0x25; .long __imp_SetEvent-.-4  # jmp qword ptr [rip + __imp_SetEvent]
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L50b0:
  mov rbx, qword ptr [rbx]
  lea rdx, [rip + str_423ff]  # 'not standing on foot'
L50ba:
  lea rcx, [rip + str_423ef]  # 'not playing: %s'
  call vise_log
  mov rcx, rbx
L50c9:
  call fn_29c0
  nop 
  movups xmm6, xmmword ptr [rsp + 0x50]
  mov ecx, 0xffffffff
  add rsp, 0x68
  pop rbx
  pop rsi
  jmp fn_4d90
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L50e8:
  mov byte ptr [rip + var_51390], 1
  mov rcx, qword ptr [rip + g_shared2_41350]
  test rcx, rcx
  jne L5168
L50fb:
  mov byte ptr [rip + var_51391], 0
L5102:
  mov rbx, qword ptr [rbx]
  lea rdx, [rip + str_423c0]  # 'the ped lookup code is not what this build has'
  jmp L50ba
  .byte 0x66,0x90  # nop 
L5110:
  lea rcx, [rip + var_51360]
  call __gthr_win32_mutex_lock
  test eax, eax
  jne L5211
  mov rax, qword ptr [rbx]
  jmp L5068
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L5130:
  lea rcx, [rip + var_51360]
  call __gthr_win32_mutex_unlock
  jmp L5091
  .byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00  # nop dword ptr [rax]
L5148:
  lea rcx, [rip + str_423ef]  # 'not playing: %s'
  lea rdx, [rip + str_42414]  # 'no skeleton'
  call vise_log
  mov rcx, rsi
  jmp L50c9
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L5168:
  lea rsi, [rsp + 0x30]
  add rcx, 0x526e340
  mov r8d, 0x10
  mov rdx, rsi
  call fn_24a00
  test al, al
  je L50fb
  movabs rax, 0x8f86e820ec834856
  xor rax, qword ptr [rsp + 0x30]
  movabs rdx, 0x481e74c08548fb1c
  xor rdx, qword ptr [rsp + 0x38]
  or rax, rdx
  jne L50fb
  mov rcx, qword ptr [rip + g_shared2_41350]
  test rcx, rcx
  je L50fb
  add rcx, 0x4e258a0
  mov r8d, 0x10
  mov rdx, rsi
  call fn_24a00
  test al, al
  je L50fb
  movabs rax, 0xce894820ec834856
  xor rax, qword ptr [rsp + 0x30]
  movabs rdx, 0xc0854800000043e8
  xor rdx, qword ptr [rsp + 0x38]
  or rax, rdx
  jne L50fb
  mov byte ptr [rip + var_51391], 1
  jmp L500c
L5211:
  mov ecx, eax
  call _ZSt20__throw_system_errori
  nop 
  .p2align 4

# ---- fn_5220  (285 bytes)
fn_5220:
  push rsi
  push rbx
  sub rsp, 0x28
  mov rbx, qword ptr [rip + var_51338]
  test rbx, rbx
  je L52f8
  mov rcx, qword ptr [rbx + 0x80]
  lea rax, [rbx + 0x90]
  cmp rcx, rax
  je L5259
  mov rax, qword ptr [rbx + 0x90]
  lea rdx, [rax + 1]
  call _ZdlPvy
L5259:
  mov rcx, qword ptr [rbx + 0x78]
  test rcx, rcx
  je L5267
  call fn_4a90
L5267:
  mov rsi, qword ptr [rbx + 0x50]
  test rsi, rsi
  je L52aa
  mov rdx, qword ptr [rsi + 8]
  lea rcx, [rsi + 8]
  movabs rax, 0x100000001
  cmp rdx, rax
  je L5310
  mov rax, qword ptr [rip + .refptr._CRT_MT]
  mov eax, dword ptr [rax]
  test eax, eax
  jne L5300
  mov eax, dword ptr [rsi + 8]
  lea edx, [rax - 1]
  mov dword ptr [rsi + 8], edx
L52a1:
  cmp eax, 1
  je L5330
L52aa:
  mov rcx, qword ptr [rbx + 0x20]
  lea rax, [rbx + 0x30]
  cmp rcx, rax
  je L52c5
  mov rax, qword ptr [rbx + 0x30]
  lea rdx, [rax + rax + 2]
  call _ZdlPvy
L52c5:
  mov rcx, qword ptr [rbx]
  lea rax, [rbx + 0x10]
  cmp rcx, rax
  je L52df
  mov rax, qword ptr [rbx + 0x10]
  lea rdx, [rax + rax + 2]
  call _ZdlPvy
L52df:
  mov edx, 0xf8
  mov rcx, rbx
  add rsp, 0x28
  pop rbx
  pop rsi
  jmp _ZdlPvy
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L52f8:
  add rsp, 0x28
  pop rbx
  pop rsi
  ret 
  nop 
L5300:
  mov eax, 0xffffffff
  lock xadd dword ptr [rcx], eax
  jmp L52a1
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L5310:
  mov rax, qword ptr [rsi]
  mov rcx, rsi
  mov qword ptr [rsi + 8], 0
  call qword ptr [rax + 0x10]
  mov rax, qword ptr [rsi]
  mov rcx, rsi
  call qword ptr [rax + 0x18]
  .byte 0xe9; .long L52aa-.-4  # jmp L52aa
  nop 
L5330:
  mov rcx, rsi
  call _ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
  jmp L52aa
  .p2align 4

# ---- fn_5340  (285 bytes)
fn_5340:
  push rsi
  push rbx
  sub rsp, 0x28
  mov rbx, qword ptr [rip + var_51348]
  test rbx, rbx
  je L5418
  mov rcx, qword ptr [rbx + 0x80]
  lea rax, [rbx + 0x90]
  cmp rcx, rax
  je L5379
  mov rax, qword ptr [rbx + 0x90]
  lea rdx, [rax + 1]
  call _ZdlPvy
L5379:
  mov rcx, qword ptr [rbx + 0x78]
  test rcx, rcx
  je L5387
  call fn_4a90
L5387:
  mov rsi, qword ptr [rbx + 0x50]
  test rsi, rsi
  je L53ca
  mov rdx, qword ptr [rsi + 8]
  lea rcx, [rsi + 8]
  movabs rax, 0x100000001
  cmp rdx, rax
  je L5430
  mov rax, qword ptr [rip + .refptr._CRT_MT]
  mov eax, dword ptr [rax]
  test eax, eax
  jne L5420
  mov eax, dword ptr [rsi + 8]
  lea edx, [rax - 1]
  mov dword ptr [rsi + 8], edx
L53c1:
  cmp eax, 1
  je L5450
L53ca:
  mov rcx, qword ptr [rbx + 0x20]
  lea rax, [rbx + 0x30]
  cmp rcx, rax
  je L53e5
  mov rax, qword ptr [rbx + 0x30]
  lea rdx, [rax + rax + 2]
  call _ZdlPvy
L53e5:
  mov rcx, qword ptr [rbx]
  lea rax, [rbx + 0x10]
  cmp rcx, rax
  je L53ff
  mov rax, qword ptr [rbx + 0x10]
  lea rdx, [rax + rax + 2]
  call _ZdlPvy
L53ff:
  mov edx, 0xf8
  mov rcx, rbx
  add rsp, 0x28
  pop rbx
  pop rsi
  jmp _ZdlPvy
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L5418:
  add rsp, 0x28
  pop rbx
  pop rsi
  ret 
  nop 
L5420:
  mov eax, 0xffffffff
  lock xadd dword ptr [rcx], eax
  jmp L53c1
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L5430:
  mov rax, qword ptr [rsi]
  mov rcx, rsi
  mov qword ptr [rsi + 8], 0
  call qword ptr [rax + 0x10]
  mov rax, qword ptr [rsi]
  mov rcx, rsi
  call qword ptr [rax + 0x18]
  .byte 0xe9; .long L53ca-.-4  # jmp L53ca
  nop 
L5450:
  mov rcx, rsi
  call _ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
  jmp L53ca
  .p2align 4

# ---- fn_5460  (285 bytes)
fn_5460:
  push rsi
  push rbx
  sub rsp, 0x28
  mov rbx, qword ptr [rip + var_51340]
  test rbx, rbx
  je L5538
  mov rcx, qword ptr [rbx + 0x80]
  lea rax, [rbx + 0x90]
  cmp rcx, rax
  je L5499
  mov rax, qword ptr [rbx + 0x90]
  lea rdx, [rax + 1]
  call _ZdlPvy
L5499:
  mov rcx, qword ptr [rbx + 0x78]
  test rcx, rcx
  je L54a7
  call fn_4a90
L54a7:
  mov rsi, qword ptr [rbx + 0x50]
  test rsi, rsi
  je L54ea
  mov rdx, qword ptr [rsi + 8]
  lea rcx, [rsi + 8]
  movabs rax, 0x100000001
  cmp rdx, rax
  je L5550
  mov rax, qword ptr [rip + .refptr._CRT_MT]
  mov eax, dword ptr [rax]
  test eax, eax
  jne L5540
  mov eax, dword ptr [rsi + 8]
  lea edx, [rax - 1]
  mov dword ptr [rsi + 8], edx
L54e1:
  cmp eax, 1
  je L5570
L54ea:
  mov rcx, qword ptr [rbx + 0x20]
  lea rax, [rbx + 0x30]
  cmp rcx, rax
  je L5505
  mov rax, qword ptr [rbx + 0x30]
  lea rdx, [rax + rax + 2]
  call _ZdlPvy
L5505:
  mov rcx, qword ptr [rbx]
  lea rax, [rbx + 0x10]
  cmp rcx, rax
  je L551f
  mov rax, qword ptr [rbx + 0x10]
  lea rdx, [rax + rax + 2]
  call _ZdlPvy
L551f:
  mov edx, 0xf8
  mov rcx, rbx
  add rsp, 0x28
  pop rbx
  pop rsi
  jmp _ZdlPvy
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L5538:
  add rsp, 0x28
  pop rbx
  pop rsi
  ret 
  nop 
L5540:
  mov eax, 0xffffffff
  lock xadd dword ptr [rcx], eax
  jmp L54e1
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L5550:
  mov rax, qword ptr [rsi]
  mov rcx, rsi
  mov qword ptr [rsi + 8], 0
  call qword ptr [rax + 0x10]
  mov rax, qword ptr [rsi]
  mov rcx, rsi
  call qword ptr [rax + 0x18]
  .byte 0xe9; .long L54ea-.-4  # jmp L54ea
  nop 
L5570:
  mov rcx, rsi
  call _ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
  jmp L54ea
  .p2align 4

# ---- CustomAnim_Stop  (381 bytes)
  .globl CustomAnim_Stop
CustomAnim_Stop:
  push rdi
  push rsi
  push rbx
  sub rsp, 0x20
  mov rsi, qword ptr [rip + .refptr._CRT_MT]
  mov ecx, dword ptr [rsi]
  test ecx, ecx
  jne L56a0
L5598:
  mov rbx, qword ptr [rip + var_51348]
  add dword ptr [rip + var_51334], 1
  mov qword ptr [rip + var_51348], 0
  test rbx, rbx
  je L566d
  mov rcx, qword ptr [rbx + 0x80]
  lea rax, [rbx + 0x90]
  cmp rcx, rax
  je L55dd
  mov rax, qword ptr [rbx + 0x90]
  lea rdx, [rax + 1]
  call _ZdlPvy
L55dd:
  mov rcx, qword ptr [rbx + 0x78]
  test rcx, rcx
  je L55eb
  call fn_4a90
L55eb:
  mov rdi, qword ptr [rbx + 0x50]
  test rdi, rdi
  je L562b
  mov rdx, qword ptr [rdi + 8]
  lea rcx, [rdi + 8]
  movabs rax, 0x100000001
  cmp rdx, rax
  je L56d0
  mov edx, dword ptr [rsi]
  test edx, edx
  jne L56c0
  mov eax, dword ptr [rdi + 8]
  lea edx, [rax - 1]
  mov dword ptr [rdi + 8], edx
L5622:
  cmp eax, 1
  je L56f0
L562b:
  mov rcx, qword ptr [rbx + 0x20]
  lea rax, [rbx + 0x30]
  cmp rcx, rax
  je L5646
  mov rax, qword ptr [rbx + 0x30]
  lea rdx, [rax + rax + 2]
  call _ZdlPvy
L5646:
  mov rcx, qword ptr [rbx]
  lea rax, [rbx + 0x10]
  cmp rcx, rax
  je L5660
  mov rax, qword ptr [rbx + 0x10]
  lea rdx, [rax + rax + 2]
  call _ZdlPvy
L5660:
  mov edx, 0xf8
  mov rcx, rbx
  call _ZdlPvy
L566d:
  mov byte ptr [rip + var_51330], 0
  mov eax, 1
  xchg dword ptr [rip + var_5132c], eax
  mov eax, dword ptr [rsi]
  test eax, eax
  je L5692
  lea rcx, [rip + var_51360]
  call __gthr_win32_mutex_unlock
  nop 
L5692:
  add rsp, 0x20
  pop rbx
  pop rsi
  pop rdi
  ret 
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L56a0:
  lea rcx, [rip + var_51360]
  call __gthr_win32_mutex_lock
  test eax, eax
  je L5598
  mov ecx, eax
  call _ZSt20__throw_system_errori
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L56c0:
  mov eax, 0xffffffff
  lock xadd dword ptr [rcx], eax
  jmp L5622
  .byte 0x66,0x90  # nop 
L56d0:
  mov rax, qword ptr [rdi]
  mov rcx, rdi
  mov qword ptr [rdi + 8], 0
  call qword ptr [rax + 0x10]
  mov rax, qword ptr [rdi]
  mov rcx, rdi
  call qword ptr [rax + 0x18]
  jmp L562b
  nop 
L56f0:
  mov rcx, rdi
  call _ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
  jmp L562b
  .p2align 4

# ---- vise_plugin_shutdown  (812 bytes)
  .globl vise_plugin_shutdown
vise_plugin_shutdown:
  push rdi
  push rsi
  push rbx
  sub rsp, 0x40
  mov eax, 1
  mov rbx, rcx
  xchg byte ptr [rip + var_c6120], al
  xor eax, eax
  xchg qword ptr [rip + var_55420], rax
  mov eax, 0xffffffff
  xchg dword ptr [rip + data_410e0], eax
  mov rcx, qword ptr [rip + var_c6130]
  test rcx, rcx
  je L573b
  call qword ptr [rip + __imp_SetEvent]
L573b:
  mov rdi, qword ptr [rip + var_c6138]
  mov rsi, qword ptr [rip + var_c6128]
  test rdi, rdi
  je L5765
  mov rcx, rdi
  mov edx, 0xbb8
  call qword ptr [rip + __imp_WaitForSingleObject]
  mov rcx, rdi
  call qword ptr [rip + __imp_CloseHandle]
L5765:
  test rsi, rsi
  je L5781
  mov rcx, rsi
  mov edx, 0xbb8
  call qword ptr [rip + __imp_WaitForSingleObject]
  mov rcx, rsi
  call qword ptr [rip + __imp_CloseHandle]
L5781:
  mov rcx, qword ptr [rbx + 8]
  mov rdx, qword ptr [rip + var_c6140]
  call qword ptr [rbx + 0x20]
  mov rcx, qword ptr [rip + var_51388]
  mov qword ptr [rip + var_51388], 0
  test rcx, rcx
  je L57ab
  call fn_4a90
L57ab:
  mov rsi, qword ptr [rip + .refptr._CRT_MT]
  mov ecx, dword ptr [rsi]
  test ecx, ecx
  jne L59d0
L57bc:
  mov rbx, qword ptr [rip + var_51348]
  mov qword ptr [rip + var_51348], 0
  test rbx, rbx
  je L588a
  mov rcx, qword ptr [rbx + 0x80]
  lea rax, [rbx + 0x90]
  cmp rcx, rax
  je L57fa
  mov rax, qword ptr [rbx + 0x90]
  lea rdx, [rax + 1]
  call _ZdlPvy
L57fa:
  mov rcx, qword ptr [rbx + 0x78]
  test rcx, rcx
  je L5808
  call fn_4a90
L5808:
  mov rdi, qword ptr [rbx + 0x50]
  test rdi, rdi
  je L5848
  mov rdx, qword ptr [rdi + 8]
  lea rcx, [rdi + 8]
  movabs rax, 0x100000001
  cmp rdx, rax
  je L5a00
  mov edx, dword ptr [rsi]
  test edx, edx
  jne L59f0
  mov eax, dword ptr [rdi + 8]
  lea edx, [rax - 1]
  mov dword ptr [rdi + 8], edx
L583f:
  cmp eax, 1
  je L5a1f
L5848:
  mov rcx, qword ptr [rbx + 0x20]
  lea rax, [rbx + 0x30]
  cmp rcx, rax
  je L5863
  mov rax, qword ptr [rbx + 0x30]
  lea rdx, [rax + rax + 2]
  call _ZdlPvy
L5863:
  mov rcx, qword ptr [rbx]
  lea rax, [rbx + 0x10]
  cmp rcx, rax
  je L587d
  mov rax, qword ptr [rbx + 0x10]
  lea rdx, [rax + rax + 2]
  call _ZdlPvy
L587d:
  mov edx, 0xf8
  mov rcx, rbx
  call _ZdlPvy
L588a:
  mov rbx, qword ptr [rip + var_51340]
  mov qword ptr [rip + var_51340], 0
  test rbx, rbx
  je L5926
  mov rcx, qword ptr [rbx + 0x80]
  lea rax, [rbx + 0x90]
  cmp rcx, rax
  je L58c8
  mov rax, qword ptr [rbx + 0x90]
  lea rdx, [rax + 1]
  call _ZdlPvy
L58c8:
  mov rcx, qword ptr [rbx + 0x78]
  test rcx, rcx
  je L58d6
  call fn_4a90
L58d6:
  mov rcx, qword ptr [rbx + 0x50]
  test rcx, rcx
  je L58e4
  call _ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_releaseEv
L58e4:
  mov rcx, qword ptr [rbx + 0x20]
  lea rax, [rbx + 0x30]
  cmp rcx, rax
  je L58ff
  mov rax, qword ptr [rbx + 0x30]
  lea rdx, [rax + rax + 2]
  call _ZdlPvy
L58ff:
  mov rcx, qword ptr [rbx]
  lea rax, [rbx + 0x10]
  cmp rcx, rax
  je L5919
  mov rax, qword ptr [rbx + 0x10]
  lea rdx, [rax + rax + 2]
  call _ZdlPvy
L5919:
  mov edx, 0xf8
  mov rcx, rbx
  call _ZdlPvy
L5926:
  mov rcx, qword ptr [rip + var_51338]
  mov qword ptr [rip + var_51338], 0
  test rcx, rcx
  je L5942
  call fn_4ee0
L5942:
  mov eax, dword ptr [rsi]
  test eax, eax
  je L5954
  lea rcx, [rip + var_51360]
  call __gthr_win32_mutex_unlock
L5954:
  lea rbx, [rip + data_41060]
  lea rsi, [rbx + 0x80]
L5962:
  mov rax, qword ptr [rbx + 0x38]
  test rax, rax
  jne L5980
L596b:
  add rbx, 0x40
  cmp rsi, rbx
  jne L5962
  add rsp, 0x40
  pop rbx
  pop rsi
  pop rdi
  ret 
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L5980:
  mov rdx, qword ptr [rbx + 0x20]
  movq xmm0, rax
  lea rcx, [rsp + 0x20]
  movhps xmm0, qword ptr [rbx + 0x30]
  mov qword ptr [rsp + 0x20], rdx
  mov edx, 1
  movups xmmword ptr [rsp + 0x28], xmm0
  call fn_1450
  test al, al
  je L59b8
  mov qword ptr [rbx + 0x38], 0
  jmp L596b
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L59b8:
  mov edx, dword ptr [rbx]
  lea rcx, [rip + str_42420]  # 'hook at +%08X left in, passing through'
  call vise_log
  jmp L596b
  .byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop dword ptr [rax + rax]
L59d0:
  lea rcx, [rip + var_51360]
  call __gthr_win32_mutex_lock
  test eax, eax
  je L57bc
  mov ecx, eax
  call _ZSt20__throw_system_errori
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L59f0:
  mov eax, 0xffffffff
  lock xadd dword ptr [rcx], eax
  jmp L583f
  .byte 0x66,0x90  # nop 
L5a00:
  mov rax, qword ptr [rdi]
  mov rcx, rdi
  mov qword ptr [rdi + 8], 0
  call qword ptr [rax + 0x10]
  mov rax, qword ptr [rdi]
  mov rcx, rdi
  call qword ptr [rax + 0x18]
  jmp L5848
L5a1f:
  mov rcx, rdi
  call _ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
  jmp L5848
  .p2align 4

# ---- fn_5a30  (277 bytes)
fn_5a30:
  push rdi
  push rsi
  push rbx
  mov r8, rdx
  mov rdx, qword ptr [rcx + 8]
  cmp rdx, qword ptr [rcx + 0x10]
  je L5a80
  lea r10, [rdx + 0x10]
  lea rax, [r8 + 0x10]
  mov r11, qword ptr [r8 + 8]
  mov qword ptr [rdx], r10
  mov r9, qword ptr [r8]
  cmp r9, rax
  je L5a90
  mov qword ptr [rdx], r9
  mov r9, qword ptr [r8 + 0x10]
  mov qword ptr [rdx + 0x10], r9
L5a62:
  mov qword ptr [rdx + 8], r11
  mov qword ptr [r8], rax
  mov qword ptr [r8 + 8], 0
  mov byte ptr [r8 + 0x10], 0
  add qword ptr [rcx + 8], 0x20
  pop rbx
  pop rsi
  pop rdi
  ret 
  nop 
L5a80:
  pop rbx
  pop rsi
  pop rdi
  jmp fn_353e0
  .byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop dword ptr [rax + rax]
L5a90:
  lea r9, [r11 + 1]
  cmp r9d, 8
  jae L5ad0
  test r9b, 4
  jne L5b27
  test r9d, r9d
  je L5a62
  movzx r11d, byte ptr [r8 + 0x10]
  mov byte ptr [rdx + 0x10], r11b
  test r9b, 2
  je L5b1e
  mov r9d, r9d
  movzx r11d, word ptr [rax + r9 - 2]
  mov word ptr [r10 + r9 - 2], r11w
  mov r11, qword ptr [r8 + 8]
  jmp L5a62
  nop dword ptr [rax]
L5ad0:
  mov r11, qword ptr [r8 + 0x10]
  mov rsi, rax
  mov qword ptr [rdx + 0x10], r11
  mov r11d, r9d
  mov rbx, qword ptr [rax + r11 - 8]
  mov qword ptr [r10 + r11 - 8], rbx
  lea rbx, [rdx + 0x18]
  and rbx, 0xfffffffffffffff8
  sub r10, rbx
  add r9d, r10d
  sub rsi, r10
  and r9d, 0xfffffff8
  cmp r9d, 8
  jb L5b1e
  and r9d, 0xfffffff8
  xor r10d, r10d
L5b0a:
  mov r11d, r10d
  add r10d, 8
  mov rdi, qword ptr [rsi + r11]
  mov qword ptr [rbx + r11], rdi
  cmp r10d, r9d
  jb L5b0a
L5b1e:
  mov r11, qword ptr [r8 + 8]
  jmp L5a62
L5b27:
  mov r11d, dword ptr [r8 + 0x10]
  mov r9d, r9d
  mov dword ptr [rdx + 0x10], r11d
  mov r11d, dword ptr [rax + r9 - 4]
  mov dword ptr [r10 + r9 - 4], r11d
  mov r11, qword ptr [r8 + 8]
  jmp L5a62
  .p2align 4

# ---- fn_5b50  (623 bytes)
fn_5b50:
  push r15
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x68
  pxor xmm0, xmm0
  mov r12, rcx
  mov ecx, 0x88
  mov rsi, rdx
  mov rbp, r8
  mov qword ptr [rsp + 0x50], 0
  movups xmmword ptr [rsp + 0x40], xmm0
  call _Znwy
  mov rbx, rax
  lea r14, [rax + 8]
  mov rax, qword ptr [rip + num_430a0]  # 1.4013e-45
  xor edx, edx
  lea r13, [rbx + 0x10]
  mov ecx, 0xf
  pxor xmm0, xmm0
  mov qword ptr [rbx + 8], rax
  lea rax, [rip + VTC+16]
  mov rdi, r13
  lea r9, [rip + str_42570]  # 'size out of range or unreadable'
  mov qword ptr [rbx], rax
  xor eax, eax
  rep stosq qword ptr [rdi], rax
  movups xmmword ptr [rbx + 0x28], xmm0
  mov rcx, rbp
  lea rdi, [rsp + 0x40]
  mov dword ptr [rbx + 0x10], 0x41f00000
  movups xmmword ptr [rbx + 0x38], xmm0
  movups xmmword ptr [rbx + 0x48], xmm0
  movups xmmword ptr [rbx + 0x58], xmm0
  movups xmmword ptr [rbx + 0x68], xmm0
  movups xmmword ptr [rbx + 0x78], xmm0
  mov qword ptr [rsp + 0x20], 0x1f
  mov r8, qword ptr [rbp + 8]
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEyyPKcy
  mov rcx, qword ptr [rsi]
  lea rdx, [rip + str_42590]
  call qword ptr [rip + __imp__wfopen]
  mov rsi, rax
  test rax, rax
  je L5c4e
  mov rcx, rax
  mov r8d, 2
  xor edx, edx
  call fseek
  mov rcx, rsi
  call ftell
  mov edi, eax
  xor r8d, r8d
  xor edx, edx
  mov rcx, rsi
  call fseek
  lea eax, [rdi - 0x19]
  cmp eax, 0x4ffffe7
  jbe L5cc0
  mov rcx, rsi
  lea rdi, [rsp + 0x40]
  call fclose
L5c4e:
  pxor xmm0, xmm0
  movups xmmword ptr [r12], xmm0
L5c57:
  movabs rax, 0x100000001
  mov rdx, qword ptr [rbx + 8]
  cmp rdx, rax
  je L5d50
  mov rax, qword ptr [rip + .refptr._CRT_MT]
  mov eax, dword ptr [rax]
  test eax, eax
  jne L5d70
  mov eax, dword ptr [rbx + 8]
  lea edx, [rax - 1]
  mov dword ptr [rbx + 8], edx
L5c88:
  cmp eax, 1
  je L5d80
L5c91:
  mov rcx, qword ptr [rsp + 0x40]
  test rcx, rcx
  je L5ca8
  mov rdx, qword ptr [rsp + 0x50]
  sub rdx, rcx
  call _ZdlPvy
L5ca8:
  mov rax, r12
  add rsp, 0x68
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  pop r15
  ret 
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L5cc0:
  movsxd rdx, edi
  lea rdi, [rsp + 0x40]
  mov rcx, rdi
  call fn_35f50
  mov r15, qword ptr [rsp + 0x40]
  mov rdx, qword ptr [rsp + 0x48]
  mov r9, rsi
  sub rdx, r15
  mov rcx, r15
  mov qword ptr [rsp + 0x30], rdx
  mov r8, rdx
  mov edx, 1
  call fread
  mov rcx, rsi
  mov qword ptr [rsp + 0x38], rax
  call fclose
  mov rdx, qword ptr [rsp + 0x30]
  mov rax, qword ptr [rsp + 0x38]
  cmp rdx, rax
  jne L5c4e
  mov r9, rbp
  mov r8, r13
  mov rcx, r15
  call fn_1d880
  test al, al
  je L5c4e
  mov rax, qword ptr [rip + .refptr._CRT_MT]
  mov qword ptr [r12], r13
  mov qword ptr [r12 + 8], rbx
  mov edx, dword ptr [rax]
  test edx, edx
  jne L5d90
  add dword ptr [rbx + 8], 1
  jmp L5c57
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L5d50:
  mov rax, qword ptr [rbx]
  mov rcx, rbx
  mov qword ptr [rbx + 8], 0
  call qword ptr [rax + 0x10]
  mov rax, qword ptr [rbx]
  mov rcx, rbx
  call qword ptr [rax + 0x18]
  jmp L5c91
  nop 
L5d70:
  mov eax, 0xffffffff
  lock xadd dword ptr [r14], eax
  jmp L5c88
  nop 
L5d80:
  mov rcx, rbx
  call _ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
  jmp L5c91
  nop dword ptr [rax]
L5d90:
  lock add dword ptr [rbx + 8], 1
  jmp L5c57
  mov rcx, rbx
  mov rsi, rax
  call _ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_releaseEv
L5da5:
  mov rcx, rdi
  call fn_360e0
  mov rcx, rsi
  call _Unwind_Resume
  mov rsi, rax
  lea rdi, [rsp + 0x40]
  jmp L5da5
  nop
  .p2align 4

# ---- play_file  (1483 bytes)
play_file:
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  add rsp, -0x80
  movups xmmword ptr [rsp + 0x70], xmm6
  xor edi, edi
  xor r13d, r13d
  mov rsi, rcx
  mov ecx, 0xf8
  mov ebp, edx
  call _Znwy
  pxor xmm0, xmm0
  mov rbx, rax
  lea rax, [rax + 0x10]
  mov qword ptr [rbx], rax
  mov eax, 0xffffffff
  lea r12, [rbx + 0x30]
  mov qword ptr [rbx + 0x40], rax
  lea rax, [rbx + 0x90]
  mov qword ptr [rbx + 8], 0
  mov word ptr [rbx + 0x10], di
  mov qword ptr [rbx + 0x20], r12
  mov qword ptr [rbx + 0x28], 0
  mov word ptr [rbx + 0x30], r13w
  mov qword ptr [rbx + 0x68], 0
  mov dword ptr [rbx + 0x70], 0
  mov qword ptr [rbx + 0x78], 0
  mov qword ptr [rbx + 0x80], rax
  mov qword ptr [rbx + 0x88], 0
  mov byte ptr [rbx + 0x90], 0
  mov qword ptr [rbx + 0xf0], 0
  movups xmmword ptr [rbx + 0x48], xmm0
  movups xmmword ptr [rbx + 0x58], xmm0
  pxor xmm0, xmm0
  movups xmmword ptr [rbx + 0xa0], xmm0
  movups xmmword ptr [rbx + 0xb0], xmm0
  movups xmmword ptr [rbx + 0xc0], xmm0
  movups xmmword ptr [rbx + 0xd0], xmm0
  movups xmmword ptr [rbx + 0xe0], xmm0
  call now_seconds
  mov rcx, qword ptr [rsi]
  movupd xmm6, xmm0
  movsd qword ptr [rbx + 0xa0], xmm0
  lea rdx, [rip + str_42590]
  call qword ptr [rip + __imp__wfopen]
  mov rdi, rax
  test rax, rax
  je L6250
  pxor xmm0, xmm0
  lea rcx, [rsp + 0x30]
  mov r9, rax
  mov r8d, 6
  mov edx, 4
  movups xmmword ptr [rsp + 0x30], xmm0
  mov qword ptr [rsp + 0x40], 0
  call fread
  mov rcx, rdi
  mov r8d, 2
  xor edx, edx
  mov r13, rax
  call fseek
  mov rcx, rdi
  call ftell
  mov rcx, rdi
  mov r14d, eax
  call fclose
  cmp r13, 6
  jne L5f30
  cmp dword ptr [rsp + 0x30], 0x4e415745
  jne L5f30
  cmp dword ptr [rsp + 0x34], 1
  je L61d8
  .byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop dword ptr [rax + rax]
L5f30:
  lea r14, [rsp + 0x50]
  lea rdi, [rsp + 0x60]
  mov rdx, rsi
  mov byte ptr [rsp + 0x60], 0
  lea rcx, [rsp + 0x20]
  mov r8, r14
  mov qword ptr [rsp + 0x50], rdi
  mov qword ptr [rsp + 0x58], 0
  call fn_5b50
  movdqu xmm0, xmmword ptr [rsp + 0x20]
  mov r13, qword ptr [rbx + 0x50]
  pxor xmm1, xmm1
  movups xmmword ptr [rsp + 0x20], xmm1
  movups xmmword ptr [rbx + 0x48], xmm0
  movq rax, xmm0
  test r13, r13
  je L6014
  mov rdx, qword ptr [r13 + 8]
  lea rcx, [r13 + 8]
  movabs rax, 0x100000001
  cmp rdx, rax
  je L62f8
  mov rax, qword ptr [rip + .refptr._CRT_MT]
  mov r11d, dword ptr [rax]
  test r11d, r11d
  jne L62c0
  mov eax, dword ptr [r13 + 8]
  lea edx, [rax - 1]
  mov dword ptr [r13 + 8], edx
L5fbb:
  cmp eax, 1
  je L6330
L5fc4:
  mov r13, qword ptr [rsp + 0x28]
  test r13, r13
  je L6010
  mov rdx, qword ptr [r13 + 8]
  lea rcx, [r13 + 8]
  movabs rax, 0x100000001
  cmp rdx, rax
  je L62d0
  mov rax, qword ptr [rip + .refptr._CRT_MT]
  mov r10d, dword ptr [rax]
  test r10d, r10d
  jne L62b0
  mov eax, dword ptr [r13 + 8]
  lea edx, [rax - 1]
  mov dword ptr [r13 + 8], edx
L6007:
  cmp eax, 1
  je L6340
L6010:
  mov rax, qword ptr [rbx + 0x48]
L6014:
  mov rcx, qword ptr [rsp + 0x50]
  test rax, rax
  je L6270
  cmp rcx, rdi
  je L6035
  mov rax, qword ptr [rsp + 0x60]
  lea rdx, [rax + 1]
  call _ZdlPvy
L6035:
  mov rdx, rsi
  mov rcx, rbx
  call _ZNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE9_M_assignERKS4_
  lea rdi, [rip + str_4204e]
  mov rcx, rdi
  call wcslen
  mov r8, 0xffffffffffffffff
  mov rdx, rdi
  mov rcx, rsi
  mov r9, rax
  call _ZNKSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE12find_last_ofEPKwyy
  mov r9, qword ptr [rsi + 8]
  add rax, 1
  cmp r9, rax
  jb L634d
  mov rdx, qword ptr [rsi]
  sub r9, rax
  lea rdi, [rsp + 0x60]
  lea rcx, [rsp + 0x50]
  mov qword ptr [rsp + 0x50], rdi
  lea rdx, [rdx + rax*2]
  lea r8, [rdx + r9*2]
  call wstring_from_range
  mov rcx, qword ptr [rbx + 0x20]
  mov rax, qword ptr [rsp + 0x50]
  mov r8, qword ptr [rsp + 0x58]
  cmp r12, rcx
  je L6290
  cmp rax, rdi
  je L6198
  movq xmm0, r8
  mov rdx, qword ptr [rbx + 0x30]
  mov qword ptr [rbx + 0x20], rax
  movhps xmm0, qword ptr [rsp + 0x60]
  movups xmmword ptr [rbx + 0x28], xmm0
  test rcx, rcx
  je L6100
  mov qword ptr [rsp + 0x50], rcx
  mov qword ptr [rsp + 0x60], rdx
L60dc:
  mov qword ptr [rsp + 0x58], 0
  xor r8d, r8d
  mov word ptr [rcx], r8w
  cmp rcx, rdi
  je L6100
  mov rax, qword ptr [rsp + 0x60]
  lea rdx, [rax + rax + 2]
  call _ZdlPvy
L6100:
  mov dword ptr [rbx + 0x40], ebp
  call now_seconds
  subsd xmm0, xmm6
  mulsd xmm0, qword ptr [rip + num_42ff8]  # 1000
  mov rsi, qword ptr [rip + .refptr._CRT_MT]
  mov edx, dword ptr [rsi]
  movsd qword ptr [rbx + 0xb0], xmm0
  test edx, edx
  je L613d
  lea rcx, [rip + var_51360]
  call __gthr_win32_mutex_lock
  test eax, eax
  jne L6363
L613d:
  mov eax, dword ptr [rip + var_51334]
  mov rcx, qword ptr [rip + var_51348]
  mov qword ptr [rip + var_51348], rbx
  add eax, 1
  mov dword ptr [rip + var_51334], eax
  mov dword ptr [rbx + 0x44], eax
  test rcx, rcx
  je L6167
  call fn_4ee0
L6167:
  mov eax, dword ptr [rsi]
  test eax, eax
  je L6179
  lea rcx, [rip + var_51360]
  call __gthr_win32_mutex_unlock
L6179:
  mov eax, 1
L617e:
  movups xmm6, xmmword ptr [rsp + 0x70]
  sub rsp, -0x80
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  ret 
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L6198:
  test r8, r8
  je L61c0
  cmp r8, 1
  je L6320
  add r8, r8
  mov rdx, rdi
  call memcpy
  mov r8, qword ptr [rsp + 0x58]
  mov rcx, qword ptr [rbx + 0x20]
  mov rax, qword ptr [rsp + 0x50]
L61c0:
  xor r9d, r9d
  mov qword ptr [rbx + 0x28], r8
  mov word ptr [rcx + r8*2], r9w
  mov rcx, rax
  jmp L60dc
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L61d8:
  mov edx, dword ptr [rsp + 0x3c]
  lea eax, [rdx - 1]
  cmp eax, 0x4e1f
  ja L5f30
  mov ecx, dword ptr [rsp + 0x40]
  lea eax, [rcx - 1]
  cmp eax, 0x7f
  ja L5f30
  lea eax, [r14 - 0x19]
  cmp eax, 0x4ffffe7
  ja L5f30
  lea r8, [rdx*8]
  movsxd rax, r14d
  sub r8, rdx
  lea rdx, [r8*4 + 0x24]
  xor r8d, r8d
  imul rdx, rcx
  test byte ptr [rsp + 0x44], 2
  je L6239
  lea rcx, [rcx + rcx*2]
  lea r8, [rcx*4 + 4]
L6239:
  lea rdx, [r8 + rdx + 0x18]
  cmp rax, rdx
  jne L5f30
  jmp L6035
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L6250:
  mov rdx, qword ptr [rsi]
  lea rcx, [rip + str_42596]  # "can't open %ls"
  call vise_log
L625f:
  mov rcx, rbx
  call fn_4ee0
  xor eax, eax
  jmp L617e
  .byte 0x66,0x90  # nop 
L6270:
  mov rdx, qword ptr [rsi]
  mov r8, rcx
  lea rcx, [rip + str_425a5]  # '%ls: %s'
  call vise_log
  mov rcx, r14
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  jmp L625f
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L6290:
  cmp rax, rdi
  je L6198
  movq xmm0, r8
  mov qword ptr [rbx + 0x20], rax
  movhps xmm0, qword ptr [rsp + 0x60]
  movups xmmword ptr [rbx + 0x28], xmm0
  jmp L6100
L62b0:
  mov eax, 0xffffffff
  lock xadd dword ptr [rcx], eax
  jmp L6007
  .byte 0x66,0x90  # nop 
L62c0:
  mov eax, 0xffffffff
  lock xadd dword ptr [rcx], eax
  jmp L5fbb
  .byte 0x66,0x90  # nop 
L62d0:
  mov rax, qword ptr [r13]
  mov rcx, r13
  mov qword ptr [r13 + 8], 0
  call qword ptr [rax + 0x10]
  mov rax, qword ptr [r13]
  mov rcx, r13
  call qword ptr [rax + 0x18]
  mov rax, qword ptr [rbx + 0x48]
  jmp L6014
  nop dword ptr [rax]
L62f8:
  mov rax, qword ptr [r13]
  mov rcx, r13
  mov qword ptr [r13 + 8], 0
  call qword ptr [rax + 0x10]
  mov rax, qword ptr [r13]
  mov rcx, r13
  call qword ptr [rax + 0x18]
  jmp L5fc4
  .byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00  # nop dword ptr [rax]
L6320:
  movzx edx, word ptr [rsp + 0x60]
  mov word ptr [rcx], dx
  jmp L61c0
  nop dword ptr [rax]
L6330:
  mov rcx, r13
  call _ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
  jmp L5fc4
  nop dword ptr [rax]
L6340:
  mov rcx, r13
  call _ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
  jmp L6010
L634d:
  mov r8, rax
  lea rdx, [rip + str_425ad]  # 'basic_string::substr'
  lea rcx, [rip + str_42068]  # '%s: __pos (which is %zu) > this->size() (which is %zu)'
  call _ZSt24__throw_out_of_range_fmtPKcz
L6363:
  mov ecx, eax
  call _ZSt20__throw_system_errori
  mov rsi, rax
  jmp L637a
  mov rcx, r14
  mov rsi, rax
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
L637a:
  mov rcx, rbx
  call fn_4ee0
  mov rcx, rsi
  call _Unwind_Resume
  nop 
  .p2align 4

# ---- CustomAnim_Play  (594 bytes)
  .globl CustomAnim_Play
CustomAnim_Play:
  push r15
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x88
  mov rsi, rcx
  mov ebx, edx
  test rcx, rcx
  je L64a8
  cmp word ptr [rcx], 0
  je L64a8
  cmp qword ptr [rip + g_host_41360], 0
  je L64a8
  lea r12, [rsp + 0x50]
  lea rbp, [rsp + 0x40]
  mov qword ptr [rsp + 0x40], r12
  call wcslen
  mov rdx, rsi
  mov rcx, rbp
  lea r8, [rsi + rax*2]
  call wstring_from_range
  xor r8d, r8d
  mov edx, 0x3a
  mov rcx, rbp
  call _ZNKSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE4findEwy
  cmp rax, -1
  je L6508
  mov rax, qword ptr [rsp + 0x48]
  lea rsi, [rsp + 0x70]
  mov r15, qword ptr [rsp + 0x40]
  lea rdi, [rsp + 0x60]
  mov qword ptr [rsp + 0x60], rsi
  lea r13, [rax + rax]
  mov r14, r13
  sar r14, 1
  mov qword ptr [rsp + 0x38], r14
  mov rax, r14
  cmp r13, 0xe
  ja L64c0
  cmp r14, 1
  jne L65a0
  movzx edx, word ptr [r15]
  mov rcx, rsi
  mov word ptr [rsp + 0x70], dx
  mov edx, 2
L6456:
  xor r8d, r8d
  mov qword ptr [rsp + 0x68], rax
  mov word ptr [rcx + rdx], r8w
L6463:
  mov edx, ebx
  mov rcx, rdi
  call play_file
  mov rcx, qword ptr [rsp + 0x60]
  mov ebx, eax
  cmp rcx, rsi
  je L6488
  mov rax, qword ptr [rsp + 0x70]
  lea rdx, [rax + rax + 2]
  call _ZdlPvy
L6488:
  mov rcx, qword ptr [rsp + 0x40]
  cmp rcx, r12
  je L64aa
  mov rax, qword ptr [rsp + 0x50]
  lea rdx, [rax + rax + 2]
  call _ZdlPvy
  jmp L64aa
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L64a8:
  xor ebx, ebx
L64aa:
  mov eax, ebx
  add rsp, 0x88
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  pop r15
  ret 
L64c0:
  lea rdx, [rsp + 0x38]
  xor r8d, r8d
  mov rcx, rdi
  call _ZNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE9_M_createERyy
  mov qword ptr [rsp + 0x60], rax
  mov rcx, rax
  mov rax, qword ptr [rsp + 0x38]
  mov qword ptr [rsp + 0x70], rax
L64e2:
  test r14, r14
  je L64f2
  mov r8, r13
  mov rdx, r15
  call memcpy
L64f2:
  mov rax, qword ptr [rsp + 0x38]
  mov rcx, qword ptr [rsp + 0x60]
  lea rdx, [rax + rax]
  jmp L6456
  nop dword ptr [rax]
L6508:
  mov rax, qword ptr [rsp + 0x40]
  mov r13, qword ptr [rsp + 0x48]
  lea rdi, [rsp + 0x60]
  lea rsi, [rsp + 0x70]
  mov r14, qword ptr [rip + var_c6108]
  mov rcx, rdi
  mov qword ptr [rsp + 0x60], rsi
  mov qword ptr [rsp + 0x28], rax
  xor eax, eax
  mov r15, qword ptr [rip + var_c6100]
  lea rdx, [r14 + r13]
  mov word ptr [rsp + 0x70], ax
  mov qword ptr [rsp + 0x68], 0
  call _ZNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE7reserveEy
  movabs rax, 0x1fffffffffffffff
  sub rax, qword ptr [rsp + 0x68]
  cmp rax, r14
  jb L65a8
  mov r8, r14
  mov rdx, r15
  mov rcx, rdi
  call _ZNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE9_M_appendEPKwy
  movabs rax, 0x1fffffffffffffff
  sub rax, qword ptr [rsp + 0x68]
  cmp rax, r13
  jb L65b4
  mov rdx, qword ptr [rsp + 0x28]
  mov r8, r13
  mov rcx, rdi
  call _ZNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE9_M_appendEPKwy
  jmp L6463
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L65a0:
  mov rcx, rsi
  jmp L64e2
L65a8:
  lea rcx, [rip + str_420be]  # 'basic_string::append'
  call _ZSt20__throw_length_errorPKc
L65b4:
  lea rcx, [rip + str_420be]  # 'basic_string::append'
  call _ZSt20__throw_length_errorPKc
L65c0:
  mov rcx, rdi
  mov rbx, rax
  call _ZNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE10_M_disposeEv
L65cb:
  mov rcx, rbp
  call _ZNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE10_M_disposeEv
  mov rcx, rbx
  call _Unwind_Resume
  jmp L65c0
  mov rbx, rax
  jmp L65cb
  .p2align 4

# ---- fn_65f0  (1972 bytes)
fn_65f0:
  push r15
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x328
  xor r9d, r9d
  xor esi, esi
  lea rax, [rsp + 0x60]
  mov word ptr [rsp + 0x60], r9w
  mov qword ptr [rsp + 0x48], rax
  mov qword ptr [rsp + 0x50], rax
  mov qword ptr [rsp + 0x58], 0
L6626:
  mov rbx, qword ptr [rip + __imp_GetCurrentProcessId]
  movzx eax, byte ptr [rip + var_c6120]
  test al, al
  jne L6682
L6638:
  mov ecx, 0xf
  call qword ptr [rip + __imp_Sleep]
  mov dword ptr [rsp + 0xd0], 0
  call qword ptr [rip + __imp_GetForegroundWindow]
  test rax, rax
  je L666a
  lea rdx, [rsp + 0xd0]
  mov rcx, rax
  call qword ptr [rip + __imp_GetWindowThreadProcessId]
L666a:
  call rbx
  cmp eax, dword ptr [rsp + 0xd0]
  je L66c0
  xor esi, esi
  movzx eax, byte ptr [rip + var_c6120]
  test al, al
  je L6638
L6682:
  mov rcx, qword ptr [rsp + 0x50]
  mov rax, qword ptr [rsp + 0x48]
  cmp rcx, rax
  je L66a0
  mov rax, qword ptr [rsp + 0x60]
  lea rdx, [rax + rax + 2]
  call _ZdlPvy
L66a0:
  xor eax, eax
  add rsp, 0x328
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  pop r15
  ret 
  .byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr cs:[rax + rax]
L66c0:
  mov ecx, dword ptr [rip + var_c60f4]
  mov rbx, qword ptr [rip + __imp_GetAsyncKeyState]
  call rbx
  test ax, ax
  js L66e0
  xor esi, esi
  jmp L6626
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L66e0:
  test sil, sil
  jne L68c5
  mov ecx, 0x10
  call rbx
  test ax, ax
  js L68d0
  lea rax, [rsp + 0x80]
  xor ecx, ecx
  lea r12, [rip + str_425c2]
  xor edx, edx
  mov qword ptr [rsp + 0x40], rax
  lea rbx, [rsp + 0xb0]
  lea rdi, [rsp + 0xc0]
  mov qword ptr [rsp + 0x70], rax
  lea rax, [rsp + 0xa0]
  mov word ptr [rsp + 0xa0], cx
  mov rcx, r12
  mov word ptr [rsp + 0x80], dx
  mov qword ptr [rsp + 0x78], 0
  mov qword ptr [rsp + 0x38], rax
  mov qword ptr [rsp + 0x90], rax
  mov qword ptr [rsp + 0x98], 0
  call wcslen
  mov rbp, qword ptr [rip + var_c6108]
  xor r8d, r8d
  mov rcx, rbx
  mov qword ptr [rsp + 0xb0], rdi
  mov r13, qword ptr [rip + var_c6100]
  mov rsi, rax
  mov qword ptr [rsp + 0xb8], 0
  lea rdx, [rax + rbp]
  mov word ptr [rsp + 0xc0], r8w
  call _ZNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE7reserveEy
  movabs rax, 0x1fffffffffffffff
  sub rax, qword ptr [rsp + 0xb8]
  cmp rax, rbp
  jb L6d0c
  mov r8, rbp
  mov rdx, r13
  mov rcx, rbx
  call _ZNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE9_M_appendEPKwy
  movabs rax, 0x1fffffffffffffff
  sub rax, qword ptr [rsp + 0xb8]
  cmp rax, rsi
  jb L6d00
  mov r8, rsi
  mov rdx, r12
  mov rcx, rbx
  call _ZNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE9_M_appendEPKwy
  lea rax, [rsp + 0xd0]
  mov rcx, qword ptr [rsp + 0xb0]
  mov qword ptr [rsp + 0x30], rax
  mov rdx, rax
  call qword ptr [rip + __imp_FindFirstFileW]
  mov rcx, qword ptr [rsp + 0xb0]
  mov qword ptr [rsp + 0x28], rax
  cmp rcx, rdi
  je L6839
  mov rax, qword ptr [rsp + 0xc0]
  lea rdx, [rax + rax + 2]
  call _ZdlPvy
L6839:
  cmp qword ptr [rsp + 0x28], -1
  jne L69a8
L6845:
  cmp qword ptr [rsp + 0x98], 0
  lea rdx, [rsp + 0x90]
  jne L685d
  lea rdx, [rsp + 0x70]
L685d:
  lea rbp, [rsp + 0x50]
  mov rcx, rbp
  call _ZNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE9_M_assignERKS4_
  mov rsi, qword ptr [rsp + 0x58]
  test rsi, rsi
  jne L68e0
  lea rcx, [rip + str_425d0]  # 'no .ewan files in plugins\\CustomAnim'
  call vise_log
L6880:
  mov rcx, qword ptr [rsp + 0x90]
  mov rax, qword ptr [rsp + 0x38]
  cmp rcx, rax
  je L68a4
  mov rax, qword ptr [rsp + 0xa0]
  lea rdx, [rax + rax + 2]
  call _ZdlPvy
L68a4:
  mov rcx, qword ptr [rsp + 0x70]
  mov rax, qword ptr [rsp + 0x40]
  cmp rcx, rax
  je L68c5
  mov rax, qword ptr [rsp + 0x80]
  lea rdx, [rax + rax + 2]
  call _ZdlPvy
L68c5:
  mov esi, 1
  jmp L6626
  nop 
L68d0:
  mov eax, 1
  xchg dword ptr [rip + var_5132c], eax
  jmp L68c5
  nop dword ptr [rax]
L68e0:
  mov r12, qword ptr [rip + var_c6108]
  xor eax, eax
  mov rcx, rbx
  mov qword ptr [rsp + 0xb0], rdi
  mov word ptr [rsp + 0xc0], ax
  mov r14, qword ptr [rip + var_c6100]
  lea rdx, [rsi + r12]
  mov r13, qword ptr [rsp + 0x50]
  mov qword ptr [rsp + 0xb8], 0
  call _ZNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE7reserveEy
  movabs rax, 0x1fffffffffffffff
  sub rax, qword ptr [rsp + 0xb8]
  cmp rax, r12
  jb L6cf4
  mov r8, r12
  mov rdx, r14
  mov rcx, rbx
  call _ZNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE9_M_appendEPKwy
  movabs rax, 0x1fffffffffffffff
  sub rax, qword ptr [rsp + 0xb8]
  cmp rax, rsi
  jb L6ce8
  mov r8, rsi
  mov rdx, r13
  mov rcx, rbx
  call _ZNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE9_M_appendEPKwy
  mov edx, 0xffffffff
  mov rcx, rbx
  call play_file
  mov rcx, qword ptr [rsp + 0xb0]
  cmp rcx, rdi
  je L6880
  mov rax, qword ptr [rsp + 0xc0]
  lea rdx, [rax + rax + 2]
  call _ZdlPvy
  jmp L6880
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L69a8:
  lea rsi, [rsp + 0xfc]
  mov r13d, 0x80000000
  movabs r15, 0xffffffff7fffffff
  jmp L6a8c
  nop dword ptr [rax]
L69c8:
  mov rdx, qword ptr [rsp + 0xb8]
  mov rcx, qword ptr [rsp + 0xb0]
  mov r9, qword ptr [rsp + 0x70]
  cmp r8, rdx
  jb L6b80
  test rdx, rdx
  jne L6c58
  mov rax, r8
  neg rax
  cmp rax, r13
  jge L6af0
L69fe:
  cmp rax, r15
  jle L6abe
  test eax, eax
  js L6abe
L6a0f:
  mov r10, qword ptr [rsp + 0x58]
  mov r9, rdx
  mov r8, qword ptr [rsp + 0x50]
  cmp r10, rdx
  cmovbe r9, r10
  test r9, r9
  je L6af8
  cmp r8, rcx
  je L6af8
  test rcx, rcx
  setne r11b
  test r8, r8
  setne al
  cmp r11b, al
  je L6c28
  test r8, r8
  je L6b0c
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L6a58:
  cmp rcx, rdi
  je L6a6f
  mov rax, qword ptr [rsp + 0xc0]
  lea rdx, [rax + rax + 2]
  call _ZdlPvy
L6a6f:
  mov rdx, qword ptr [rsp + 0x30]
  mov rcx, qword ptr [rsp + 0x28]
  lea rbp, [rsp + 0x50]
  call qword ptr [rip + __imp_FindNextFileW]
  test eax, eax
  je L6c98
L6a8c:
  mov rcx, rsi
  mov qword ptr [rsp + 0xb0], rdi
  lea rbp, [rsp + 0x50]
  call wcslen
  mov rdx, rsi
  mov rcx, rbx
  lea r8, [rsi + rax*2]
  call wstring_from_range
  mov r8, qword ptr [rsp + 0x78]
  test r8, r8
  jne L69c8
L6abe:
  lea r12, [rsp + 0x70]
  mov rdx, rbx
  lea r14, [rsp + 0x90]
  mov rcx, r12
  call _ZNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE9_M_assignERKS4_
  mov rdx, qword ptr [rsp + 0xb8]
  mov rcx, qword ptr [rsp + 0xb0]
  jmp L6a0f
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L6af0:
  mov r10, qword ptr [rsp + 0x58]
  nop dword ptr [rax]
L6af8:
  mov rax, rdx
  sub rax, r10
  cmp rax, r13
  jge L6b0c
  cmp rax, r15
  jle L6b44
  test eax, eax
  jle L6b44
L6b0c:
  mov r8, qword ptr [rsp + 0x98]
  test r8, r8
  je L6b60
  mov r9, qword ptr [rsp + 0x90]
  cmp r8, rdx
  jb L6bd8
  test rdx, rdx
  jne L6cb0
L6b33:
  sub rdx, r8
  cmp rdx, r13
  jge L6b44
  cmp rdx, r15
  jle L6b60
  test edx, edx
  js L6b60
L6b44:
  mov rcx, qword ptr [rsp + 0xb0]
  jmp L6a58
  .byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00  # nop dword ptr [rax]
L6b58:
  test r9, r9
  je L6b44
  nop dword ptr [rax]
L6b60:
  lea r14, [rsp + 0x90]
  mov rdx, rbx
  lea r12, [rsp + 0x70]
  mov rcx, r14
  call _ZNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE9_M_assignERKS4_
  jmp L6b44
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L6b80:
  cmp rcx, r9
  je L6c80
  test rcx, rcx
  setne r10b
  test r9, r9
  setne al
  cmp r10b, al
  jne L6c6f
  mov r10, r8
L6ba2:
  xor eax, eax
  jmp L6bbd
  .byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr cs:[rax + rax]
L6bb0:
  add rax, 1
  cmp rax, r10
  je L6c80
L6bbd:
  movzx r14d, word ptr [r9 + rax*2]
  cmp word ptr [rcx + rax*2], r14w
  je L6bb0
  jb L6abe
  jmp L6a0f
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L6bd8:
  cmp r9, rcx
  je L6b33
  test rcx, rcx
  setne r10b
  test r9, r9
  setne al
  cmp r10b, al
  jne L6b58
  mov r10, r8
L6bfa:
  xor eax, eax
  jmp L6c0d
  .byte 0x66,0x90  # nop 
L6c00:
  add rax, 1
  cmp r10, rax
  je L6b33
L6c0d:
  movzx r14d, word ptr [r9 + rax*2]
  cmp word ptr [rcx + rax*2], r14w
  je L6c00
  jb L6b60
  jmp L6b44
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L6c28:
  xor eax, eax
  jmp L6c3d
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L6c30:
  add rax, 1
  cmp rax, r9
  je L6af8
L6c3d:
  movzx r11d, word ptr [r8 + rax*2]
  cmp word ptr [rcx + rax*2], r11w
  je L6c30
  jb L6a58
  jmp L6b0c
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L6c58:
  cmp rcx, r9
  je L6c80
  test r9, r9
  setne r10b
  test rcx, rcx
  setne al
  cmp r10b, al
  je L6ce0
L6c6f:
  test r9, r9
  jne L6abe
  jmp L6a0f
  nop dword ptr [rax]
L6c80:
  mov rax, rdx
  sub rax, r8
  cmp rax, r13
  jl L69fe
  jmp L6a0f
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L6c98:
  mov rcx, qword ptr [rsp + 0x28]
  call qword ptr [rip + __imp_FindClose]
  jmp L6845
  .byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop dword ptr [rax + rax]
L6cb0:
  cmp r9, rcx
  je L6b33
  test r9, r9
  setne r10b
  test rcx, rcx
  setne al
  cmp r10b, al
  jne L6b58
  mov r10, rdx
  jmp L6bfa
  .byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr [rax + rax]
L6ce0:
  mov r10, rdx
  jmp L6ba2
L6ce8:
  lea rcx, [rip + str_420be]  # 'basic_string::append'
  call _ZSt20__throw_length_errorPKc
L6cf4:
  lea rcx, [rip + str_420be]  # 'basic_string::append'
  call _ZSt20__throw_length_errorPKc
L6d00:
  lea rcx, [rip + str_420be]  # 'basic_string::append'
  call _ZSt20__throw_length_errorPKc
L6d0c:
  lea rcx, [rip + str_420be]  # 'basic_string::append'
  call _ZSt20__throw_length_errorPKc
L6d18:
  mov rcx, rbx
  lea r12, [rsp + 0x70]
  lea rbp, [rsp + 0x50]
  mov rsi, rax
  call _ZNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE10_M_disposeEv
  lea r14, [rsp + 0x90]
L6d35:
  mov rcx, r14
  mov rbx, rsi
  call _ZNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE10_M_disposeEv
  mov rcx, r12
  call _ZNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE10_M_disposeEv
L6d48:
  mov rcx, rbp
  call _ZNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE10_M_disposeEv
  mov rcx, rbx
  call _Unwind_Resume
L6d58:
  mov rcx, rbx
  mov rsi, rax
  lea r12, [rsp + 0x70]
  call _ZNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE10_M_disposeEv
  lea r14, [rsp + 0x90]
  jmp L6d35
  jmp L6d18
  mov rbx, rax
  lea rbp, [rsp + 0x50]
  jmp L6d48
  mov rcx, rbx
  mov rsi, rax
  lea rbp, [rsp + 0x50]
  call _ZNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE10_M_disposeEv
  jmp L6d35
  jmp L6d58
  mov rsi, rax
  lea r12, [rsp + 0x70]
  lea r14, [rsp + 0x90]
  jmp L6d35
  .p2align 4

# ---- fn_6db0  (69 bytes)
fn_6db0:
  mov r8, rdx
  mov rdx, qword ptr [rcx + 8]
  cmp rdx, qword ptr [rcx + 0x10]
  je L6df0
  movdqu xmm0, xmmword ptr [r8]
  add rdx, 0x40
  movups xmmword ptr [rdx - 0x40], xmm0
  movdqu xmm1, xmmword ptr [r8 + 0x10]
  movups xmmword ptr [rdx - 0x30], xmm1
  movdqu xmm2, xmmword ptr [r8 + 0x20]
  movups xmmword ptr [rdx - 0x20], xmm2
  movdqu xmm3, xmmword ptr [r8 + 0x30]
  movups xmmword ptr [rdx - 0x10], xmm3
  mov qword ptr [rcx + 8], rdx
  ret 
  nop dword ptr [rax]
L6df0:
  jmp fn_34bf0
  .p2align 4

# ---- fn_6e00  (7458 bytes)
fn_6e00:
  push r15
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x4c8
  movups xmmword ptr [rsp + 0x420], xmm6
  movups xmmword ptr [rsp + 0x430], xmm7
  movups xmmword ptr [rsp + 0x440], xmm8
  movups xmmword ptr [rsp + 0x450], xmm9
  movups xmmword ptr [rsp + 0x460], xmm10
  movups xmmword ptr [rsp + 0x470], xmm11
  movups xmmword ptr [rsp + 0x480], xmm12
  movups xmmword ptr [rsp + 0x490], xmm13
  movups xmmword ptr [rsp + 0x4a0], xmm14
  movups xmmword ptr [rsp + 0x4b0], xmm15
  movupd xmm7, xmm1
  call now_seconds
  mov rsi, qword ptr [rip + .refptr._CRT_MT]
  movupd xmm6, xmm0
  mov edx, dword ptr [rsi]
  test edx, edx
  jne L6ff0
L6e89:
  mov r13, qword ptr [rip + var_51348]
  mov rbx, qword ptr [rip + var_51338]
  mov qword ptr [rip + var_51348], 0
  mov qword ptr [rip + var_51338], 0
  test r13, r13
  je L6f08
  xor eax, eax
  xchg dword ptr [rip + var_5132c], eax
  mov byte ptr [rip + var_51330], 1
  test rbx, rbx
  je L70e0
  mov eax, dword ptr [rbx + 0x44]
  cmp dword ptr [rip + var_51334], eax
  jne L6f20
  mov eax, dword ptr [rsi]
  test eax, eax
  je L6f3d
L6edb:
  lea rcx, [rip + var_51360]
  call __gthr_win32_mutex_unlock
  test r13, r13
  jne L6f3d
L6eec:
  mov rax, qword ptr [rip + g_shared2_41350]
  test rax, rax
  jne L7010
L6efc:
  mov rcx, rbx
  jmp L6f7c
  .byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00  # nop dword ptr [rax]
L6f08:
  test rbx, rbx
  je L7100
  mov eax, dword ptr [rbx + 0x44]
  cmp dword ptr [rip + var_51334], eax
  je L70d0
L6f20:
  mov rcx, rbx
  call fn_4ee0
  mov eax, dword ptr [rsi]
  test eax, eax
  jne L70b0
  test r13, r13
  je L7112
L6f3b:
  xor ebx, ebx
L6f3d:
  mov rax, qword ptr [rip + g_shared2_41350]
  test rax, rax
  jne L7010
  lea rcx, [rip + str_42650]  # 'not playing: the game image was not found'
  call vise_log
  mov rcx, r13
  call fn_29c0
  mov eax, 0xffffffff
  xchg dword ptr [rip + var_51328], eax
  test rbx, rbx
  je L6f79
L6f71:
  mov rcx, rbx
  call fn_4ee0
L6f79:
  mov rcx, r13
L6f7c:
  movups xmm6, xmmword ptr [rsp + 0x420]
  movups xmm7, xmmword ptr [rsp + 0x430]
  movups xmm8, xmmword ptr [rsp + 0x440]
  movups xmm9, xmmword ptr [rsp + 0x450]
  movups xmm10, xmmword ptr [rsp + 0x460]
  movups xmm11, xmmword ptr [rsp + 0x470]
  movups xmm12, xmmword ptr [rsp + 0x480]
  movups xmm13, xmmword ptr [rsp + 0x490]
  movups xmm14, xmmword ptr [rsp + 0x4a0]
  movups xmm15, xmmword ptr [rsp + 0x4b0]
  add rsp, 0x4c8
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  pop r15
  jmp fn_4ee0
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L6ff0:
  lea rcx, [rip + var_51360]
  call __gthr_win32_mutex_lock
  test eax, eax
  je L6e89
  mov ecx, eax
  call _ZSt20__throw_system_errori
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L7010:
  lea rbp, [rsp + 0x220]
  mov rdx, qword ptr [rip + var_513b8]
  mov ecx, 0x26
  xor eax, eax
  mov rdi, rbp
  rep stosq qword ptr [rdi], rax
  mov dword ptr [rsp + 0x220], 0x130
  test rdx, rdx
  je L7060
  mov rcx, qword ptr [rip + g_host_41360]
  mov rax, qword ptr [rcx + 0x40]
  test rax, rax
  je L7060
  mov rcx, qword ptr [rcx + 8]
  mov r8, rbp
  call rax
  test eax, eax
  je L71a0
  nop dword ptr [rax]
L7060:
  test r13, r13
  je L7850
  mov rcx, r13
  call fn_29c0
  test rbx, rbx
  je L7900
  mov rcx, rbx
  call fn_29c0
  cmp qword ptr [rip + var_51388], 0
  je L6f71
L7090:
  xor ecx, ecx
  call fn_4d90
  mov rcx, rbx
  call fn_4ee0
  test r13, r13
  jne L6f79
  .byte 0xe9; .long L712e-.-4  # jmp L712e
  nop dword ptr [rax]
L70b0:
  lea rcx, [rip + var_51360]
  call __gthr_win32_mutex_unlock
  test r13, r13
  jne L6f3b
  jmp L7112
  .byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr [rax + rax]
L70d0:
  mov eax, dword ptr [rsi]
  test eax, eax
  je L6eec
  jmp L6edb
  nop 
L70e0:
  mov eax, dword ptr [rsi]
  test eax, eax
  je L6f3b
  lea rcx, [rip + var_51360]
  call __gthr_win32_mutex_unlock
  jmp L6f3b
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L7100:
  mov eax, dword ptr [rsi]
  test eax, eax
  je L7112
  lea rcx, [rip + var_51360]
  call __gthr_win32_mutex_unlock
L7112:
  cmp qword ptr [rip + var_51388], 0
  je L712e
  xor ebx, ebx
  mov rax, qword ptr [rip + g_shared2_41350]
  test rax, rax
  jne L7010
L712e:
  movups xmm6, xmmword ptr [rsp + 0x420]
  movups xmm7, xmmword ptr [rsp + 0x430]
  movups xmm8, xmmword ptr [rsp + 0x440]
  movups xmm9, xmmword ptr [rsp + 0x450]
  movups xmm10, xmmword ptr [rsp + 0x460]
  movups xmm11, xmmword ptr [rsp + 0x470]
  movups xmm12, xmmword ptr [rsp + 0x480]
  movups xmm13, xmmword ptr [rsp + 0x490]
  movups xmm14, xmmword ptr [rsp + 0x4a0]
  movups xmm15, xmmword ptr [rsp + 0x4b0]
  add rsp, 0x4c8
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  pop r15
  ret 
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L71a0:
  cmp dword ptr [rsp + 0x228], 1
  jbe L7060
  mov rax, qword ptr [rsp + 0x330]
  mov rdi, qword ptr [rsp + 0x338]
  mov qword ptr [rsp + 0x70], rax
  mov qword ptr [rsp + 0x78], rdi
  test rax, rax
  je L8a46
L71d1:
  pxor xmm0, xmm0
  xor r15d, r15d
  xor edi, edi
  mov eax, 0xffffffff
  lea r14, [rsp + 0x130]
  lea r12, [rsp + 0x150]
  mov word ptr [rsp + 0x150], r15w
  movups xmmword ptr [rsp + 0x168], xmm0
  lea r15, [rsp + 0x1b0]
  movups xmmword ptr [rsp + 0x178], xmm0
  pxor xmm0, xmm0
  mov qword ptr [rsp + 0x120], r14
  mov qword ptr [rsp + 0x128], 0
  mov word ptr [rsp + 0x130], di
  mov qword ptr [rsp + 0x140], r12
  mov qword ptr [rsp + 0x148], 0
  mov qword ptr [rsp + 0x160], rax
  mov qword ptr [rsp + 0x188], 0
  mov dword ptr [rsp + 0x190], 0
  mov qword ptr [rsp + 0x198], 0
  mov qword ptr [rsp + 0x1a0], r15
  mov qword ptr [rsp + 0x1a8], 0
  mov byte ptr [rsp + 0x1b0], 0
  mov qword ptr [rsp + 0x210], 0
  movups xmmword ptr [rsp + 0x1c0], xmm0
  movups xmmword ptr [rsp + 0x1d0], xmm0
  movups xmmword ptr [rsp + 0x1e0], xmm0
  movups xmmword ptr [rsp + 0x1f0], xmm0
  movups xmmword ptr [rsp + 0x200], xmm0
  test r13, r13
  je L7558
  mov rax, qword ptr [rsp + 0x70]
  lea rdx, [rsp + 0xe0]
  mov rcx, rbp
  movsd qword ptr [r13 + 0xb8], xmm6
  mov qword ptr [rsp + 0x220], r13
  mov qword ptr [rsp + 0xe0], rax
  mov rax, qword ptr [rsp + 0x78]
  mov qword ptr [rsp + 0xe8], rax
  call fn_4fe0
  mov rcx, qword ptr [rsp + 0x220]
  test rcx, rcx
  je L7315
  call fn_4ee0
L7315:
  call now_seconds
  movupd xmm15, xmm0
  movupd xmm9, xmm0
  subsd xmm15, xmm6
  mulsd xmm15, qword ptr [rip + num_42ff8]  # 1000
  comisd xmm15, qword ptr [rip + num_430e8]  # 2
  ja L7890
L7341:
  mov rdi, qword ptr [rip + var_51388]
  test rdi, rdi
  je L7489
L7351:
  call now_seconds
  movupd xmm10, xmm0
  movupd xmm8, xmm0
  subsd xmm10, qword ptr [rdi + 0x298]
  comisd xmm10, qword ptr [rip + num_430f0]  # 0.416667
  ja L7730
  cvtsd2ss xmm10, xmm10
L737d:
  movq xmm0, qword ptr [rdi + 0x27c]
  movups xmm1, xmm10
  mov rcx, qword ptr [rdi + 0x2a0]
  movsd qword ptr [rdi + 0x298], xmm8
  shufps xmm1, xmm1, 0xe0
  addps xmm0, xmm1
  movlps qword ptr [rdi + 0x27c], xmm0
  movss xmm0, dword ptr [rdi + 0x288]
  addss xmm0, xmm10
  movss dword ptr [rdi + 0x288], xmm0
  test rcx, rcx
  je L73eb
  movss xmm0, dword ptr [rcx + 0x27c]
  addss xmm0, xmm10
  movss dword ptr [rcx + 0x27c], xmm0
  movss xmm0, dword ptr [rdi + 0x288]
  comiss xmm0, dword ptr [rip + num_430f8]  # 0.35
  jae L78b0
L73eb:
  cmp byte ptr [rdi + 0x278], 0
  je L7470
  mov rax, qword ptr [rdi]
  mov edx, dword ptr [rax + 8]
  cmp edx, 1
  jbe L7470
  sub edx, 1
  pxor xmm1, xmm1
  pxor xmm0, xmm0
  cvtsi2ss xmm1, rdx
  divss xmm1, dword ptr [rax]
  comiss xmm1, xmm0
  jbe L7470
  movss xmm5, dword ptr [rdi + 0x27c]
  movss dword ptr [rsp + 0x80], xmm1
  fld dword ptr [rsp + 0x80]
  movss dword ptr [rsp + 0x88], xmm5
  fld dword ptr [rsp + 0x88]
L7440:
  fprem 
  fnstsw ax
  test ah, 4
  jne L7440
  fstp st(1)
  fstp dword ptr [rsp + 0x80]
  movss xmm11, dword ptr [rsp + 0x80]
  ucomiss xmm11, xmm11
  jp L89c7
L7466:
  movss dword ptr [rdi + 0x27c], xmm11
  nop 
L7470:
  mov rax, qword ptr [rsp + 0x70]
  cmp qword ptr [rdi + 0x268], rax
  je L7740
L7482:
  xor ecx, ecx
  call fn_4d90
L7489:
  mov rcx, qword ptr [rsp + 0x1a0]
  cmp rcx, r15
  je L74a7
  mov rax, qword ptr [rsp + 0x1b0]
  lea rdx, [rax + 1]
  call _ZdlPvy
L74a7:
  mov rcx, qword ptr [rsp + 0x198]
  test rcx, rcx
  je L74b9
  call fn_4a90
L74b9:
  mov rdi, qword ptr [rsp + 0x170]
  test rdi, rdi
  je L74fd
  mov rdx, qword ptr [rdi + 8]
  lea rcx, [rdi + 8]
  movabs rax, 0x100000001
  cmp rdx, rax
  je L78e0
  mov edx, dword ptr [rsi]
  test edx, edx
  jne L78c8
  mov eax, dword ptr [rdi + 8]
  lea edx, [rax - 1]
  mov dword ptr [rdi + 8], edx
L74f4:
  cmp eax, 1
  je L79c0
L74fd:
  mov rcx, qword ptr [rsp + 0x140]
  cmp rcx, r12
  je L751c
  mov rax, qword ptr [rsp + 0x150]
  lea rdx, [rax + rax + 2]
  call _ZdlPvy
L751c:
  mov rcx, qword ptr [rsp + 0x120]
  cmp rcx, r14
  je L753b
  mov rax, qword ptr [rsp + 0x130]
  lea rdx, [rax + rax + 2]
  call _ZdlPvy
L753b:
  test rbx, rbx
  je L712e
L7544:
  mov rcx, rbx
  call fn_4ee0
  jmp L712e
  .byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00  # nop dword ptr [rax]
L7558:
  test rbx, rbx
  je L7830
  movsd xmm0, qword ptr [rbx + 0xa0]
  cmp qword ptr [rbx + 0x78], 0
  movsd xmm15, qword ptr [rip + num_42ff8]  # 1000
  movsd qword ptr [rsp + 0x1c0], xmm0
  movsd xmm0, qword ptr [rbx + 0xb0]
  movsd qword ptr [rsp + 0x1d0], xmm0
  movsd xmm0, qword ptr [rbx + 0xa8]
  subsd xmm0, qword ptr [rbx + 0xb8]
  mulsd xmm0, xmm15
  movsd qword ptr [rsp + 0x1d8], xmm0
  movsd xmm0, qword ptr [rbx + 0xc0]
  movsd qword ptr [rsp + 0x1e0], xmm0
  movsd xmm0, qword ptr [rbx + 0xc8]
  movsd qword ptr [rsp + 0x1e8], xmm0
  movsd xmm0, qword ptr [rbx + 0xd0]
  movsd qword ptr [rsp + 0x1f0], xmm0
  movsd xmm0, qword ptr [rbx + 0xd8]
  movsd qword ptr [rsp + 0x1f8], xmm0
  movsd xmm0, qword ptr [rbx + 0xe0]
  movsd qword ptr [rsp + 0x200], xmm0
  movsd xmm0, qword ptr [rbx + 0xe8]
  movsd qword ptr [rsp + 0x208], xmm0
  movsd xmm0, qword ptr [rbx + 0xf0]
  movsd qword ptr [rsp + 0x210], xmm0
  je L7878
  mov rax, qword ptr [rsp + 0x70]
  mov qword ptr [rsp + 0xe0], rax
  mov rax, qword ptr [rsp + 0x78]
  mov qword ptr [rsp + 0xe8], rax
  lea rax, [rsp + 0xe0]
  mov rcx, rax
  mov qword ptr [rsp + 0x80], rax
  call fn_2a50
  test al, al
  je L79a0
  movq xmm0, qword ptr [rsp + 0x70]
  lea rax, [rsp + 0x100]
  mov rcx, rax
  movhps xmm0, qword ptr [rsp + 0x78]
  movups xmmword ptr [rsp + 0x100], xmm0
  mov r13, qword ptr [rip + g_shared2_41350]
  mov qword ptr [rsp + 0x88], rax
  lea rax, [r13 + 0x526e340]
  call rax
  mov qword ptr [rsp + 0xf8], 0
  mov rdi, rax
  cmp rax, 0xffff
  jbe L76d8
  lea rax, [rax + 0x100]
  cmp rdi, rax
  jae L76d8
  movabs rdx, 0x7fffffff0000
  cmp rdx, rax
  jae L79cd
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L76d8:
  mov qword ptr [rsp + 0xf8], 0
L76e4:
  lea rdx, [rip + str_42414]  # 'no skeleton'
  lea rcx, [rip + str_423ef]  # 'not playing: %s'
  call vise_log
L76f7:
  mov rcx, rbx
  call fn_29c0
  mov ecx, 0xffffffff
  call fn_4d90
L7709:
  mov rcx, rbx
L770c:
  call fn_4ee0
L7711:
  call now_seconds
  movupd xmm9, xmm0
  subsd xmm0, xmm6
  xor ebx, ebx
  mulsd xmm15, xmm0
  jmp L7341
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L7730:
  movss xmm10, dword ptr [rip + num_430e0]  # 0.416667
  jmp L737d
  .byte 0x66,0x90  # nop 
L7740:
  mov rax, qword ptr [rsp + 0x78]
  cmp qword ptr [rdi + 0x270], rax
  jne L7482
  mov rax, qword ptr [rsp + 0x70]
  mov rdx, qword ptr [rsp + 0x78]
  lea rcx, [rsp + 0xe0]
  mov qword ptr [rsp + 0x80], rcx
  mov qword ptr [rsp + 0xe0], rax
  mov qword ptr [rsp + 0xe8], rdx
  call fn_2a50
  mov r13d, eax
  test al, al
  je L7482
  mov rax, qword ptr [rsp + 0x70]
  mov rdx, qword ptr [rsp + 0x78]
  mov rcx, qword ptr [rsp + 0x80]
  mov qword ptr [rsp + 0xe0], rax
  mov qword ptr [rsp + 0xe8], rdx
  call fn_24800
  mov qword ptr [rsp + 0x88], rax
  test rax, rax
  je L7482
  mov rax, qword ptr [rsp + 0x88]
  lea rdx, [rsp + 0x100]
  mov r8d, 8
  mov qword ptr [rsp + 0x100], 0
  lea rcx, [rax + 0x18]
  call fn_24a00
  mov rax, qword ptr [rdi + 0x1a8]
  mov rdx, qword ptr [rsp + 0x100]
  mov rcx, qword ptr [rsp + 0x88]
  cmp qword ptr [rdi + 0x1a0], rcx
  je L7c02
  cmp rdx, rax
  je L846d
L781c:
  lea rcx, [rip + str_4274e]  # 'stopped: the body changed'
  call vise_log
  jmp L7482
  nop dword ptr [rax]
L7830:
  mov rdi, qword ptr [rip + var_51388]
  movupd xmm9, xmm6
  pxor xmm15, xmm15
  test rdi, rdi
  jne L7351
  jmp L74b9
  nop 
L7850:
  test rbx, rbx
  je L7920
  mov rcx, rbx
  call fn_29c0
  cmp qword ptr [rip + var_51388], 0
  jne L7090
  jmp L6efc
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L7878:
  mov rdx, qword ptr [rbx + 0x80]
  lea rcx, [rip + str_423ef]  # 'not playing: %s'
  call vise_log
  jmp L76f7
L7890:
  movupd xmm1, xmm15
  movq rdx, xmm15
  lea rcx, [rip + str_42680]  # 'asking for the clip took %.2f ms of a game tick'
  call vise_log
  jmp L7341
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L78b0:
  mov qword ptr [rdi + 0x2a0], 0
  call fn_4a90
  jmp L73eb
  nop dword ptr [rax]
L78c8:
  mov eax, 0xffffffff
  lock xadd dword ptr [rcx], eax
  jmp L74f4
  .byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr cs:[rax + rax]
L78e0:
  mov rax, qword ptr [rdi]
  mov rcx, rdi
  mov qword ptr [rdi + 8], 0
  call qword ptr [rax + 0x10]
  mov rax, qword ptr [rdi]
  mov rcx, rdi
  call qword ptr [rax + 0x18]
  jmp L74fd
  nop 
L7900:
  cmp qword ptr [rip + var_51388], 0
  je L6f79
  xor ecx, ecx
  call fn_4d90
  jmp L6f79
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L7920:
  cmp qword ptr [rip + var_51388], 0
  je L712e
  movups xmm6, xmmword ptr [rsp + 0x420]
  xor ecx, ecx
  movups xmm7, xmmword ptr [rsp + 0x430]
  movups xmm8, xmmword ptr [rsp + 0x440]
  movups xmm9, xmmword ptr [rsp + 0x450]
  movups xmm10, xmmword ptr [rsp + 0x460]
  movups xmm11, xmmword ptr [rsp + 0x470]
  movups xmm12, xmmword ptr [rsp + 0x480]
  movups xmm13, xmmword ptr [rsp + 0x490]
  movups xmm14, xmmword ptr [rsp + 0x4a0]
  movups xmm15, xmmword ptr [rsp + 0x4b0]
  add rsp, 0x4c8
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  pop r15
  jmp fn_4d90
L79a0:
  lea rdx, [rip + str_423ff]  # 'not standing on foot'
  lea rcx, [rip + str_423ef]  # 'not playing: %s'
  call vise_log
  jmp L76f7
  .byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop dword ptr [rax + rax]
L79c0:
  mov rcx, rdi
  call _ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
  jmp L74fd
L79cd:
  mov rax, qword ptr [rip + __imp_GetCurrentProcess]
  mov qword ptr [rsp + 0x98], rax
  call rax
  mov rcx, rax
  mov r9d, 0x100
  mov r8, rbp
  mov rdx, rdi
  lea rax, [rsp + 0xf8]
  mov qword ptr [rsp + 0xa0], rax
  mov qword ptr [rsp + 0x20], rax
  mov rax, qword ptr [rip + __imp_ReadProcessMemory]
  mov qword ptr [rsp + 0x90], rax
  call rax
  test eax, eax
  je L76d8
  cmp qword ptr [rsp + 0xf8], 0x100
  jne L76d8
  add r13, 0x4e258a0
  mov rcx, rdi
  call r13
  mov qword ptr [rsp + 0xf8], 0
  mov rdi, rax
  cmp rax, 0xffff
  jbe L76d8
  lea rax, [rax + 0x200]
  cmp rdi, rax
  jae L76d8
  movabs rdx, 0x7fffffff0000
  cmp rdx, rax
  jb L76d8
  mov rax, qword ptr [rsp + 0x98]
  call rax
  mov rcx, rax
  mov r9d, 0x200
  mov r8, rbp
  mov rdx, rdi
  mov rax, qword ptr [rsp + 0xa0]
  mov qword ptr [rsp + 0x20], rax
  mov rax, qword ptr [rsp + 0x90]
  call rax
  test eax, eax
  je L76d8
  cmp qword ptr [rsp + 0xf8], 0x200
  jne L76d8
  lea r13, [rdi + 0x18]
  lea rax, [rdi + 0x20]
  mov qword ptr [rsp + 0xf8], 0
  mov qword ptr [rsp + 0x220], 0
  cmp r13, rax
  jae L76e4
  mov rax, qword ptr [rsp + 0x98]
  call rax
  mov rcx, rax
  mov qword ptr [rsp + 0x20], rbp
  mov r9d, 8
  mov rdx, r13
  mov r8, qword ptr [rsp + 0xa0]
  mov rax, qword ptr [rsp + 0x90]
  call rax
  test eax, eax
  je L76e4
  cmp qword ptr [rsp + 0x220], 8
  jne L76e4
  mov rax, qword ptr [rsp + 0x70]
  cmp qword ptr [rbx + 0x58], rax
  je L7bad
L7b3a:
  mov eax, dword ptr [rbx + 0x70]
  add eax, 1
  mov dword ptr [rbx + 0x70], eax
  cmp eax, 3
  jg L7bea
  mov r13, qword ptr [rbx + 0x78]
  mov qword ptr [rbx + 0x78], 0
  test r13, r13
  je L7b65
L7b5d:
  mov rcx, r13
  call fn_4a90
L7b65:
  mov rax, qword ptr [rsp + 0x70]
  mov rdx, qword ptr [rsp + 0x80]
  mov rcx, rbp
  mov qword ptr [rsp + 0x220], rbx
  mov qword ptr [rsp + 0xe0], rax
  mov rax, qword ptr [rsp + 0x78]
  mov qword ptr [rsp + 0xe8], rax
  call fn_4fe0
  mov rcx, qword ptr [rsp + 0x220]
  test rcx, rcx
  jne L770c
  jmp L7711
L7bad:
  mov rax, qword ptr [rsp + 0x78]
  cmp qword ptr [rbx + 0x60], rax
  jne L7b3a
  mov r13, qword ptr [rbx + 0x78]
  mov rax, qword ptr [rsp + 0xf8]
  cmp qword ptr [r13 + 0x1a8], rax
  je L861d
  mov eax, dword ptr [rbx + 0x70]
  add eax, 1
  mov dword ptr [rbx + 0x70], eax
  cmp eax, 3
  jg L7bea
  xor eax, eax
  mov qword ptr [rbx + 0x78], rax
  jmp L7b5d
L7bea:
  lea rdx, [rip + str_426b0]  # 'the body keeps changing'
  lea rcx, [rip + str_423ef]  # 'not playing: %s'
  call vise_log
  jmp L76f7
L7c02:
  cmp rdx, rax
  jne L781c
L7c0b:
  mov dword ptr [rsp + 0x220], 0
  call qword ptr [rip + __imp_GetForegroundWindow]
  test rax, rax
  je L7c2d
  mov rdx, rbp
  mov rcx, rax
  call qword ptr [rip + __imp_GetWindowThreadProcessId]
L7c2d:
  call qword ptr [rip + __imp_GetCurrentProcessId]
  cmp eax, dword ptr [rsp + 0x220]
  jne L7c80
  lea rax, [rsp + 0x234]
  movdqu xmm0, xmmword ptr [rip + str_43100]
  mov dword ptr [rsp + 0x230], 0x20
  mov qword ptr [rsp + 0x70], rax
  movups xmmword ptr [rsp + 0x220], xmm0
L7c64:
  mov ecx, dword ptr [rbp]
  call qword ptr [rip + __imp_GetAsyncKeyState]
  test ax, ax
  js L7c8a
  mov rax, qword ptr [rsp + 0x70]
  add rbp, 4
  cmp rbp, rax
  jne L7c64
L7c80:
  mov byte ptr [rdi + 0x28c], 1
  xor r13d, r13d
L7c8a:
  movss xmm0, dword ptr [rdi + 0x284]
  pxor xmm1, xmm1
  comiss xmm1, xmm0
  ja L858e
  comiss xmm0, xmm1
  jb L7cc0
L7ca4:
  addss xmm10, xmm0
  comiss xmm10, dword ptr [rip + num_430f8]  # 0.35
  movss dword ptr [rdi + 0x284], xmm10
  jae L7482
L7cc0:
  movzx eax, byte ptr [rip + var_510a8]
  test al, al
  je L8537
L7ccf:
  movzx eax, byte ptr [rip + var_51088]
  test al, al
  je L84f3
L7cde:
  lea r13, [rip + var_510c0]
  xor esi, esi
  lea r14, [rdi + 0x10]
  movsd xmm13, qword ptr [rip + num_43048]  # 0.0166667
  movss xmm14, dword ptr [rip + num_4303c]  # 1
  mov rbp, r13
  jmp L7e68
  nop dword ptr [rax]
L7d08:
  sub eax, 1
  pxor xmm1, xmm1
  cvtsi2ss xmm1, rax
  divss xmm1, dword ptr [rcx]
  test r8b, r8b
  je L7ea5
  pxor xmm0, xmm0
  comiss xmm1, xmm0
  jbe L7ea5
  movss dword ptr [rsp + 0x70], xmm1
  fld dword ptr [rsp + 0x70]
  movss dword ptr [rsp + 0x70], xmm12
  fld dword ptr [rsp + 0x70]
L7d43:
  fprem 
  fnstsw ax
  test ah, 4
  jne L7d43
  fstp st(1)
  fstp dword ptr [rsp + 0x70]
  movss xmm11, dword ptr [rsp + 0x70]
  ucomiss xmm11, xmm11
  jp L8a2e
L7d63:
  movups xmm1, xmm11
L7d67:
  mov r9, rbp
  mov rcx, r14
  call ewan_sample
  movss xmm0, dword ptr [rdi + 0x284]
  pxor xmm1, xmm1
  comiss xmm0, xmm1
  jb L7eb0
  movss xmm11, dword ptr [rip + num_430f8]  # 0.35
  addss xmm0, xmm10
  divss xmm0, xmm11
L7d9a:
  movss xmm1, dword ptr [rdi + 0x280]
  pxor xmm2, xmm2
  addss xmm1, xmm10
  divss xmm1, xmm11
  comiss xmm1, xmm2
  ja L7f08
  movss xmm12, dword ptr [rip + num_4303c]  # 1
  pxor xmm1, xmm1
L7dc6:
  movups xmm3, xmm1
  movss xmm2, dword ptr [rip + num_430c0]  # 3
  addss xmm3, xmm1
  mulss xmm1, xmm1
  subss xmm2, xmm3
  mulss xmm1, xmm2
L7de1:
  pxor xmm2, xmm2
  comiss xmm0, xmm2
  ja L7ef0
  pxor xmm0, xmm0
L7df2:
  movups xmm3, xmm0
  movss xmm2, dword ptr [rip + num_430c0]  # 3
  addss xmm3, xmm0
  mulss xmm0, xmm0
  subss xmm2, xmm3
  mulss xmm2, xmm0
  movups xmm0, xmm12
  subss xmm0, xmm2
  mulss xmm0, xmm1
  pxor xmm1, xmm1
  comiss xmm0, xmm1
  jbe L7f32
L7e26:
  mov rdx, qword ptr [rdi + 0x2a0]
  lea r12, [rip + var_51020]
  movss dword ptr [r12 + rsi*4], xmm0
  test rdx, rdx
  je L7e56
  movss xmm0, dword ptr [rdi + 0x288]
  addss xmm0, xmm10
  comiss xmm11, xmm0
  ja L7f3a
L7e56:
  add rsi, 1
  add rbp, 0x18
  cmp rsi, 0x19
  je L818a
L7e68:
  pxor xmm10, xmm10
  mov rcx, qword ptr [rdi]
  movss xmm12, dword ptr [rdi + 0x27c]
  cvtsi2sd xmm10, esi
  movzx r8d, byte ptr [rdi + 0x278]
  mov eax, dword ptr [rcx + 8]
  mulsd xmm10, xmm13
  cvtsd2ss xmm10, xmm10
  addss xmm12, xmm10
  cmp eax, 1
  ja L7d08
  pxor xmm1, xmm1
L7ea5:
  minss xmm1, xmm12
  jmp L7d67
  nop 
L7eb0:
  cmp byte ptr [rdi + 0x278], 0
  jne L7f20
  mov rax, qword ptr [rdi]
  mov edx, dword ptr [rax + 8]
  cmp edx, 1
  jbe L7ed9
  sub edx, 1
  pxor xmm0, xmm0
  cvtsi2ss xmm0, rdx
  divss xmm0, dword ptr [rax]
  subss xmm12, xmm0
L7ed9:
  movss xmm11, dword ptr [rip + num_430f8]  # 0.35
  movups xmm0, xmm12
  divss xmm0, xmm11
  jmp L7d9a
L7ef0:
  comiss xmm12, xmm0
  ja L7df2
  pxor xmm0, xmm0
  jmp L7e26
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L7f08:
  comiss xmm14, xmm1
  movups xmm12, xmm14
  ja L7dc6
  movups xmm1, xmm14
  jmp L7de1
  nop 
L7f20:
  movss xmm11, dword ptr [rip + num_430f8]  # 0.35
  pxor xmm0, xmm0
  jmp L7d9a
L7f32:
  movups xmm0, xmm1
  jmp L7e26
L7f3a:
  movss xmm0, dword ptr [rdx + 0x27c]
  movzx r8d, byte ptr [rdx + 0x278]
  lea rcx, [rdx + 0x10]
  mov rdx, qword ptr [rdx]
  addss xmm0, xmm10
  mov r9d, dword ptr [rdx + 8]
  cmp r9d, 1
  jbe L817a
  sub r9d, 1
  pxor xmm1, xmm1
  cvtsi2ss xmm1, r9
  divss xmm1, dword ptr [rdx]
  test r8b, r8b
  je L817e
  pxor xmm2, xmm2
  comiss xmm1, xmm2
  jbe L817e
  movss dword ptr [rsp + 0x70], xmm1
  fld dword ptr [rsp + 0x70]
  movss dword ptr [rsp + 0x70], xmm0
  fld dword ptr [rsp + 0x70]
L7f9f:
  fprem 
  fnstsw ax
  test ah, 4
  jne L7f9f
  fstp st(1)
  fstp dword ptr [rsp + 0x70]
  movss xmm2, dword ptr [rsp + 0x70]
  ucomiss xmm2, xmm2
  jp L89da
L7fbd:
  movups xmm0, xmm2
L7fc0:
  lea r9, [rip + var_51090]
  movups xmm1, xmm0
  call ewan_sample
  addss xmm10, dword ptr [rdi + 0x288]
  pxor xmm0, xmm0
  divss xmm10, xmm11
  comiss xmm10, xmm0
  ja L845a
  pxor xmm10, xmm10
L7ff0:
  movups xmm1, xmm10
  movss xmm0, dword ptr [rip + num_430c0]  # 3
  addss xmm1, xmm10
  mulss xmm10, xmm10
  subss xmm0, xmm1
  mulss xmm10, xmm0
L800f:
  mov rax, qword ptr [rbp]
  mov r10, qword ptr [rbp + 8]
  movups xmm11, xmm10
  shufps xmm11, xmm11, 0xe0
  cmp r10, rax
  je L7e56
  lea rdx, [rsp + 0xd0]
  mov r15, qword ptr [rip + var_51098]
  mov r9, qword ptr [rip + var_51090]
  mov qword ptr [rsp + 0x90], rsi
  mov qword ptr [rsp + 0x70], rdx
  lea rdx, [rsp + 0xb0]
  mov rsi, rax
  mov qword ptr [rsp + 0x78], rdx
  lea rdx, [rsp + 0xc0]
  mov qword ptr [rsp + 0x80], rdx
  mov qword ptr [rsp + 0x98], rbp
  mov rbp, r15
  mov qword ptr [rsp + 0xa0], rbx
  mov rbx, r10
  mov qword ptr [rsp + 0xa8], rdi
  mov rdi, r9
  nop dword ptr [rax]
L8090:
  cmp rdi, rbp
  je L8148
  mov edx, dword ptr [rsi]
  mov r15, rdi
  jmp L80ad
L80a0:
  add r15, 0x40
  cmp rbp, r15
  je L8148
L80ad:
  cmp edx, dword ptr [r15]
  jne L80a0
  movdqu xmm5, xmmword ptr [r15 + 4]
  mov r8, qword ptr [rsp + 0x78]
  movups xmm3, xmm10
  mov rdx, qword ptr [rsp + 0x80]
  mov rcx, qword ptr [rsp + 0x70]
  movups xmmword ptr [rsp + 0xc0], xmm5
  movdqu xmm5, xmmword ptr [rsi + 4]
  movups xmmword ptr [rsp + 0xb0], xmm5
  call fn_1d760
  cmp byte ptr [rsi + 0x24], 0
  movdqu xmm5, xmmword ptr [rsp + 0xd0]
  movups xmmword ptr [rsi + 4], xmm5
  je L8148
  cmp byte ptr [r15 + 0x24], 0
  je L8148
  movups xmm1, xmm12
  movss xmm0, dword ptr [r15 + 0x30]
  movss xmm2, dword ptr [rsi + 0x30]
  subss xmm1, xmm10
  movq xmm3, qword ptr [r15 + 0x28]
  mulss xmm2, xmm10
  mulss xmm0, xmm1
  shufps xmm1, xmm1, 0xe0
  mulps xmm1, xmm3
  addss xmm2, xmm0
  movq xmm0, qword ptr [rsi + 0x28]
  mulps xmm0, xmm11
  movss dword ptr [rsi + 0x30], xmm2
  addps xmm0, xmm1
  movlps qword ptr [rsi + 0x28], xmm0
  nop dword ptr [rax]
L8148:
  add rsi, 0x40
  cmp rbx, rsi
  jne L8090
  mov rsi, qword ptr [rsp + 0x90]
  mov rbp, qword ptr [rsp + 0x98]
  mov rbx, qword ptr [rsp + 0xa0]
  mov rdi, qword ptr [rsp + 0xa8]
  jmp L7e56
L817a:
  pxor xmm1, xmm1
L817e:
  minss xmm1, xmm0
  movups xmm0, xmm1
  jmp L7fc0
L818a:
  movsxd r10, dword ptr [rip + var_55400]
  lea r9, [rip + var_55440]
  imul rsi, r10, 0x1c328
  lea r14, [r9 + rsi]
  lock add dword ptr [r14], 1
  lock or qword ptr [rsp], 0
  movsd qword ptr [r14 + 0x18], xmm8
  mov rax, qword ptr [rsp + 0x88]
  mov rdx, qword ptr [rip + var_510c8]
  mov qword ptr [r14 + 8], rax
  mov rax, qword ptr [rip + var_510c0]
  sub rdx, rax
  cmp rdx, 0x2800
  ja L84e0
  sar rdx, 6
  mov dword ptr [r14 + 0x10], edx
  mov r15d, edx
  test edx, edx
  je L896f
L81f1:
  imul r8, r9, -3
  movsxd r11, r15d
  lea rdx, [r9 + rsi + 0x304]
  imul r10, r10, -0x54978
  mov rbp, r11
  shl r11, 6
  lea rcx, [r9 + rsi + 0x3a4]
  add r11, rax
  add r8, r10
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L8220:
  mov r10d, dword ptr [rax]
  add rax, 0x40
  add rcx, 0x10
  mov dword ptr [r8 + rdx*4 - 0xb8c], r10d
  movzx r10d, byte ptr [rax - 0x1c]
  add rdx, 1
  mov byte ptr [rdx - 1], r10b
  movdqu xmm5, xmmword ptr [rax - 0x2c]
  movups xmmword ptr [rcx - 0x10], xmm5
  cmp r11, rax
  jne L8220
L824e:
  lea r10, [r9 + rsi + 0x107a4]
  mov rsi, rbp
  mov r11, r14
  xor r9d, r9d
  shl rsi, 6
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L8268:
  movss xmm0, dword ptr [r12 + r9]
  movss dword ptr [r14 + r9 + 0x20], xmm0
  test r15d, r15d
  je L82bb
  mov rax, qword ptr [r13]
  mov rdx, r10
  mov rcx, r11
  lea r8, [rax + rsi]
  .byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop dword ptr [rax + rax]
L8290:
  movdqu xmm4, xmmword ptr [rax + 4]
  add rax, 0x40
  add rcx, 0x10
  add rdx, 0xc
  movups xmmword ptr [rcx + 0xd94], xmm4
  mov rbp, qword ptr [rax - 0x18]
  mov qword ptr [rdx - 0xc], rbp
  mov ebp, dword ptr [rax - 0x10]
  mov dword ptr [rdx - 4], ebp
  cmp r8, rax
  jne L8290
L82bb:
  add r13, 0x18
  lea rax, [rip + var_51318]
  add r9, 4
  add r11, 0xa00
  add r10, 0x780
  cmp rax, r13
  jne L8268
  lock add dword ptr [r14], 1
  mov eax, dword ptr [rip + var_55400]
  mov dword ptr [rip + data_410e0], eax
  mov rax, qword ptr [rsp + 0x88]
  mov qword ptr [rip + var_55420], rax
  mov eax, dword ptr [rip + var_55400]
  add eax, 1
  cdq 
  shr edx, 0x1e
  add eax, edx
  and eax, 3
  sub eax, edx
  cmp byte ptr [rdi + 0x28d], 0
  mov dword ptr [rip + var_55400], eax
  je L8404
  mov byte ptr [rdi + 0x28d], 0
  mov qword ptr [rip + var_51318], 0
  call now_seconds
  movupd xmm1, xmm0
  subsd xmm0, xmm9
  movupd xmm3, xmm15
  movsd xmm2, qword ptr [rip + num_42ff8]  # 1000
  subsd xmm1, qword ptr [rsp + 0x1c0]
  movq r9, xmm15
  lea rcx, [rip + str_42768]  # 'timing, ms: file check %.2f | on game ticks: ask %.2f, start %.2f, fi
  mulsd xmm0, xmm2
  mulsd xmm1, xmm2
  movsd xmm2, qword ptr [rsp + 0x1d8]
  movq r8, xmm2
  movsd qword ptr [rsp + 0x20], xmm0
  movsd qword ptr [rsp + 0x60], xmm1
  movsd xmm1, qword ptr [rsp + 0x210]
  movsd qword ptr [rsp + 0x58], xmm1
  movsd xmm1, qword ptr [rsp + 0x208]
  movsd qword ptr [rsp + 0x50], xmm1
  movsd xmm1, qword ptr [rsp + 0x200]
  movsd qword ptr [rsp + 0x48], xmm1
  movsd xmm1, qword ptr [rsp + 0x1f8]
  movsd qword ptr [rsp + 0x40], xmm1
  movsd xmm1, qword ptr [rsp + 0x1f0]
  movsd qword ptr [rsp + 0x38], xmm1
  movsd xmm1, qword ptr [rsp + 0x1e8]
  movsd qword ptr [rsp + 0x30], xmm1
  movsd xmm1, qword ptr [rsp + 0x1e0]
  movsd qword ptr [rsp + 0x28], xmm1
  movsd xmm1, qword ptr [rsp + 0x1d0]
  movq rdx, xmm1
  call vise_log
L8404:
  call now_seconds
  subsd xmm0, xmm6
  mulsd xmm0, qword ptr [rip + num_42ff8]  # 1000
  addsd xmm7, qword ptr [rdi + 0x290]
  maxsd xmm0, qword ptr [rip + var_51318]
  comisd xmm7, qword ptr [rip + num_43110]  # 3
  movsd qword ptr [rip + var_51318], xmm0
  ja L8479
  movsd qword ptr [rdi + 0x290], xmm7
L843f:
  lea rcx, [rsp + 0x120]
  call fn_4de0
  test rbx, rbx
  jne L7544
  jmp L712e
L845a:
  comiss xmm12, xmm10
  ja L7ff0
  movups xmm10, xmm12
  jmp L800f
L846d:
  mov qword ptr [rdi + 0x1a0], rcx
  jmp L7c0b
L8479:
  mov qword ptr [rdi + 0x290], 0
  xor eax, eax
  mov r9d, eax
  mov ecx, dword ptr [rip + var_55414]
  mov edx, dword ptr [rip + var_55410]
  xchg dword ptr [rip + var_55418], r9d
  xchg dword ptr [rip + var_5541c], eax
  pxor xmm1, xmm1
  cvtss2sd xmm1, dword ptr [rdi + 0x27c]
  mov dword ptr [rsp + 0x28], ecx
  mov r8d, eax
  lea rcx, [rip + str_42848]  # '%.1f s in, %u writes, %u refused, bones a write %u then %u, slowest t
  mov dword ptr [rsp + 0x20], edx
  movq rdx, xmm1
  movsd qword ptr [rsp + 0x30], xmm0
  call vise_log
  mov qword ptr [rip + var_51318], 0
  jmp L843f
L84e0:
  mov dword ptr [r14 + 0x10], 0xa0
  mov r15d, 0xa0
  jmp L81f1
L84f3:
  lea rsi, [rip + var_51088]
  mov rcx, rsi
  call __cxa_guard_acquire
  test eax, eax
  je L7cde
  xor ecx, ecx
  pxor xmm0, xmm0
  mov qword ptr [rip + var_510a0], rcx
  lea rcx, [rip + fn_28e0]
  movups xmmword ptr [rip + var_51090], xmm0
  call atexit
  mov rcx, rsi
  call __cxa_guard_release
  jmp L7cde
L8537:
  lea rsi, [rip + var_510a8]
  mov rcx, rsi
  call __cxa_guard_acquire
  test eax, eax
  je L7ccf
  lea rax, [rip + var_510c0]
  pxor xmm0, xmm0
  lea rdx, [rax + 0x258]
L8560:
  mov qword ptr [rax + 0x10], 0
  add rax, 0x18
  movups xmmword ptr [rax - 0x18], xmm0
  cmp rdx, rax
  jne L8560
  lea rcx, [rip + fn_2890]
  call atexit
  mov rcx, rsi
  call __cxa_guard_release
  jmp L7ccf
L858e:
  xor eax, eax
  xchg dword ptr [rip + var_5132c], eax
  test eax, eax
  jne L8942
  test r13b, r13b
  je L85b0
  cmp byte ptr [rdi + 0x28c], 0
  jne L8942
L85b0:
  cmp byte ptr [rdi + 0x278], 0
  jne L8983
  mov rdx, qword ptr [rdi]
  movss xmm0, dword ptr [rdi + 0x27c]
  mov eax, dword ptr [rdx + 8]
  cmp eax, 1
  jbe L899f
  lea ecx, [rax - 1]
  pxor xmm1, xmm1
  cvtsi2ss xmm1, rcx
  divss xmm1, dword ptr [rdx]
  comiss xmm0, xmm1
  jb L8983
L85ed:
  sub eax, 1
  pxor xmm1, xmm1
  cvtsi2ss xmm1, rax
  divss xmm1, dword ptr [rdx]
L85fd:
  subss xmm0, xmm1
  pxor xmm1, xmm1
  comiss xmm0, xmm1
  ja L89b1
L860e:
  mov dword ptr [rdi + 0x284], 0
  jmp L7cc0
L861d:
  mov rax, qword ptr [r13]
  xor r11d, r11d
  mov qword ptr [rbx + 0x78], r11
  mov qword ptr [r13 + 0x1a0], rdi
  test byte ptr [rax + 0x10], 2
  je L8698
  cmp dword ptr [r13 + 0x1d8], 0
  lea r9, [rip + str_4260e]
  jg L8658
  lea r9, [rip + str_42614]
  lea rax, [rip + str_42611]
  cmovne r9, rax
L8658:
  cmp byte ptr [r13 + 0xe8], 0
  lea rax, [rip + str_42616]  # 'turned half round'
  lea r8, [rip + str_42628]  # 'used as it is'
  lea rdx, [rip + str_42611]
  cmovne r8, rax
  cmp dword ptr [r13 + 0x1d4], 0
  lea rax, [rip + str_4260e]
  cmovg rdx, rax
  lea rcx, [rip + str_426c8]  # 'rest pose faces %s, so the clip is %s; the drawn body faces %s'
  call vise_log
L8698:
  mov byte ptr [rsp + 0x110], 0
  mov rdx, qword ptr [r13 + 0x190]
  xor r10d, r10d
  lea rax, [rsp + 0x110]
  mov rdi, qword ptr [r13 + 0x188]
  lea rcx, [rsp + 0x230]
  mov qword ptr [rsp + 0x100], rax
  mov qword ptr [rsp + 0x108], r10
  mov qword ptr [rsp + 0x98], rdx
  mov qword ptr [rsp + 0xa0], rcx
  cmp rdi, rdx
  je L89bb
L86ea:
  mov rax, qword ptr [rdi]
  mov rdx, qword ptr [rsp + 0xa0]
  mov rcx, rbp
  mov qword ptr [rsp + 0x90], rax
  mov rax, qword ptr [rdi + 8]
  mov qword ptr [rsp + 0x220], rdx
  lea rdx, [rax + 1]
  mov qword ptr [rsp + 0x80], rax
  mov qword ptr [rsp + 0x228], 0
  mov byte ptr [rsp + 0x230], 0
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7reserveEy
  movabs rax, 0x3fffffffffffffff
  cmp qword ptr [rsp + 0x228], rax
  je L8a22
  mov r8d, 1
  lea rdx, [rip + str_42707]
  mov rcx, rbp
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
  mov rdx, qword ptr [rsp + 0x80]
  movabs rax, 0x3fffffffffffffff
  sub rax, qword ptr [rsp + 0x228]
  cmp rax, rdx
  jb L8a16
  mov r8, qword ptr [rsp + 0x80]
  mov rdx, qword ptr [rsp + 0x90]
  mov rcx, rbp
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
  mov r8, qword ptr [rsp + 0x228]
  mov rdx, qword ptr [rsp + 0x220]
  movabs rax, 0x3fffffffffffffff
  sub rax, qword ptr [rsp + 0x108]
  cmp rax, r8
  jb L8a0a
  mov rcx, qword ptr [rsp + 0x88]
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
  mov rcx, rbp
  add rdi, 0x20
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  cmp qword ptr [rsp + 0x98], rdi
  jne L86ea
  cmp qword ptr [rsp + 0x108], 0
  lea rdx, [rip + str_42636]  # ', not on this body:'
  lea rcx, [rip + num_421ff]
  mov rax, qword ptr [rsp + 0x100]
  cmove rdx, rcx
L880e:
  mov rcx, qword ptr [r13]
  pxor xmm0, xmm0
  mov r9d, dword ptr [r13 + 0x180]
  pxor xmm2, xmm2
  cvtss2sd xmm0, dword ptr [r13 + 0xc4]
  mov r11d, dword ptr [rcx + 8]
  mov r10d, dword ptr [rcx + 0xc]
  cmp r11d, 1
  jbe L8849
  lea r8d, [r11 - 1]
  pxor xmm2, xmm2
  cvtsi2ss xmm2, r8
  divss xmm2, dword ptr [rcx]
L8849:
  mov rcx, qword ptr [rbx + 0x20]
  mov qword ptr [rsp + 0x30], rdx
  pxor xmm5, xmm5
  mov qword ptr [rsp + 0x38], rax
  cvtss2sd xmm5, xmm2
  movq r8, xmm5
  movupd xmm2, xmm5
  mov dword ptr [rsp + 0x20], r10d
  mov rdx, rcx
  lea rcx, [rip + str_42710]  # 'playing %ls: %.1f s, %d of %u bones found, leg ratio %.2f%s%s'
  movsd qword ptr [rsp + 0x28], xmm0
  call vise_log
  call now_seconds
  movsd qword ptr [r13 + 0x298], xmm0
  mov rax, qword ptr [rip + var_51388]
  test rax, rax
  je L897a
  movss xmm0, dword ptr [rax + 0x280]
  mov rcx, qword ptr [r13 + 0x2a0]
  xor r9d, r9d
  mov qword ptr [r13 + 0x2a0], rax
  mov qword ptr [rip + var_51388], r9
  movss dword ptr [r13 + 0x280], xmm0
  test rcx, rcx
  je L88da
  call fn_4a90
  mov rax, qword ptr [r13 + 0x2a0]
L88da:
  mov rcx, qword ptr [rax + 0x2a0]
  xor r8d, r8d
  mov qword ptr [rax + 0x2a0], r8
  test rcx, rcx
  je L88f5
  call fn_4a90
L88f5:
  mov rcx, qword ptr [rip + var_51388]
  mov qword ptr [rip + var_51388], r13
  test rcx, rcx
  je L890d
  call fn_4a90
L890d:
  mov eax, 1
  xchg dword ptr [rip + var_51328], eax
  xor eax, eax
  mov edi, eax
  xchg dword ptr [rip + var_55418], edi
  xchg dword ptr [rip + var_5541c], eax
  mov rcx, rbx
  call fn_29c0
  mov rcx, qword ptr [rsp + 0x88]
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  jmp L7709
L8942:
  cmp byte ptr [rdi + 0x278], 0
  jne L860e
  mov rdx, qword ptr [rdi]
  movss xmm0, dword ptr [rdi + 0x27c]
  pxor xmm1, xmm1
  mov eax, dword ptr [rdx + 8]
  cmp eax, 1
  ja L85ed
  jmp L85fd
L896f:
  movsxd rax, edx
  mov rbp, rax
  jmp L824e
L897a:
  mov qword ptr [rip + var_51388], r13
  jmp L890d
L8983:
  movss xmm0, dword ptr [rdi + 0x284]
  pxor xmm10, xmm10
  comiss xmm0, xmm10
  jae L7ca4
  jmp L7cc0
L899f:
  pxor xmm1, xmm1
  comiss xmm0, xmm1
  jb L8983
  pxor xmm1, xmm1
  jmp L85fd
L89b1:
  pxor xmm10, xmm10
  jmp L7ca4
L89bb:
  lea rdx, [rip + num_421ff]
  jmp L880e
L89c7:
  movss xmm0, dword ptr [rsp + 0x88]
  call fmodf
  jmp L7466
L89da:
  mov dword ptr [rsp + 0x78], r8d
  mov qword ptr [rsp + 0x70], rcx
  movss dword ptr [rsp + 0x80], xmm2
  call fmodf
  mov rcx, qword ptr [rsp + 0x70]
  mov r8d, dword ptr [rsp + 0x78]
  movss xmm2, dword ptr [rsp + 0x80]
  jmp L7fbd
L8a0a:
  lea rcx, [rip + str_420be]  # 'basic_string::append'
  call _ZSt20__throw_length_errorPKc
L8a16:
  lea rcx, [rip + str_420be]  # 'basic_string::append'
  call _ZSt20__throw_length_errorPKc
L8a22:
  lea rcx, [rip + str_420be]  # 'basic_string::append'
  call _ZSt20__throw_length_errorPKc
L8a2e:
  movups xmm0, xmm12
  mov dword ptr [rsp + 0x70], r8d
  call fmodf
  mov r8d, dword ptr [rsp + 0x70]
  jmp L7d63
L8a46:
  test rdi, rdi
  jne L71d1
  jmp L7060
  mov rcx, qword ptr [rsp + 0x220]
  mov rsi, rax
  test rcx, rcx
  je L8a69
  call fn_4ee0
L8a69:
  lea rcx, [rsp + 0x120]
  xor r13d, r13d
  call fn_4de0
L8a79:
  test rbx, rbx
  je L8a86
L8a7e:
  mov rcx, rbx
  call fn_4ee0
L8a86:
  test r13, r13
  je L8a93
  mov rcx, r13
  call fn_4ee0
L8a93:
  mov rcx, rsi
  call _Unwind_Resume
  mov rsi, rax
  jmp L8a79
L8aa0:
  mov rcx, rbp
  mov rsi, rax
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
L8aab:
  mov rcx, qword ptr [rsp + 0x88]
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
L8ab8:
  test r13, r13
  je L8ac5
  mov rcx, r13
  call fn_4a90
L8ac5:
  mov rcx, rbx
  call fn_4ee0
L8acd:
  xor ebx, ebx
  jmp L8a69
  mov rsi, rax
  jmp L8ab8
  mov rsi, rax
  xor r13d, r13d
  jmp L8aab
  mov rsi, rax
  jmp L8a7e
  mov rsi, rax
  jmp L8a93
  mov rsi, rax
  jmp L8ac5
  mov rcx, qword ptr [rsp + 0x220]
  mov rsi, rax
  test rcx, rcx
  je L8acd
  call fn_4ee0
  xor ebx, ebx
  jmp L8a69
  jmp L8aa0
  mov rsi, rax
  jmp L8a69
  mov rsi, rax
  xor ebx, ebx
  jmp L8a69
  mov rsi, rax
  jmp L8aab
  .p2align 4

# ---- fn_8b30  (7402 bytes)
fn_8b30:
  push r15
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x2c8
  movups xmmword ptr [rsp + 0x280], xmm6
  movups xmmword ptr [rsp + 0x290], xmm7
  movups xmmword ptr [rsp + 0x2a0], xmm8
  movups xmmword ptr [rsp + 0x2b0], xmm9
  mov rdi, rcx
  mov qword ptr [rsp + 0xb0], rcx
  call now_seconds
  cmp qword ptr [rdi + 0x48], 0
  movsd xmm8, qword ptr [rip + num_42ff8]  # 1000
  movupd xmm6, xmm0
  subsd xmm0, qword ptr [rdi + 0xa8]
  mulsd xmm0, xmm8
  movsd qword ptr [rdi + 0xc0], xmm0
  je La0e3
L8ba2:
  call now_seconds
  mov rbx, qword ptr [rsp + 0xb0]
  movupd xmm7, xmm0
  subsd xmm0, xmm6
  cmp qword ptr [rbx + 0x48], 0
  mulsd xmm0, xmm8
  movsd qword ptr [rbx + 0xc8], xmm0
  je L99ad
  mov ecx, 0x2a8
  call _Znwy
  mov ecx, 0x55
  mov r10d, 0x3f80
  mov r11d, 0xffffbf80
  mov r15, rax
  xor eax, eax
  mov rdx, qword ptr [rbx + 0x68]
  mov rdi, r15
  lea rsi, [r15 + 0x258]
  rep stosq qword ptr [rdi], rax
  mov rax, qword ptr [rip + num_43118]  # nan
  mov byte ptr [r15 + 0x9c], 1
  lea rcx, [rsp + 0x1b0]
  mov word ptr [r15 + 0xc6], r10w
  mov qword ptr [r15 + 0xbc], rax
  mov qword ptr [r15 + 0xf0], rax
  mov dword ptr [r15 + 0xf8], 0xffffffff
  mov qword ptr [r15 + 0x120], rax
  mov dword ptr [r15 + 0x128], 0xffffffff
  mov word ptr [r15 + 0x1e2], r11w
  mov qword ptr [r15 + 0x248], rsi
  mov dword ptr [r15 + 0x284], 0xbf800000
  mov byte ptr [r15 + 0x28d], 1
  mov qword ptr [rsp + 0xc0], rcx
  call fn_25c00
  mov rax, qword ptr [rsp + 0x1c0]
  mov r12, qword ptr [r15 + 0x1e8]
  pxor xmm0, xmm0
  movdqu xmm2, xmmword ptr [rsp + 0x1f8]
  mov rbp, qword ptr [r15 + 0x1f0]
  movups xmmword ptr [rsp + 0x1f8], xmm0
  mov qword ptr [r15 + 0x1b0], rax
  mov rax, qword ptr [rsp + 0x1c8]
  mov rbx, r12
  movdqu xmm6, xmmword ptr [rsp + 0x1b0]
  mov rdi, qword ptr [r15 + 0x1f8]
  movups xmmword ptr [r15 + 0x1e8], xmm2
  movdqu xmm1, xmmword ptr [rsp + 0x1d4]
  mov qword ptr [r15 + 0x1b8], rax
  mov eax, dword ptr [rsp + 0x1d0]
  movups xmmword ptr [r15 + 0x1a0], xmm6
  movups xmmword ptr [r15 + 0x1c4], xmm1
  mov dword ptr [r15 + 0x1c0], eax
  mov rax, qword ptr [rsp + 0x1e4]
  mov qword ptr [r15 + 0x1d4], rax
  mov rax, qword ptr [rsp + 0x1ec]
  mov qword ptr [r15 + 0x1dc], rax
  mov rax, qword ptr [rsp + 0x208]
  mov qword ptr [rsp + 0x208], 0
  mov qword ptr [r15 + 0x1f8], rax
  cmp r12, rbp
  je L8d62
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L8d40:
  mov rcx, qword ptr [rbx]
  lea rax, [rbx + 0x10]
  cmp rcx, rax
  je L8d59
  mov rax, qword ptr [rbx + 0x10]
  lea rdx, [rax + 1]
  call _ZdlPvy
L8d59:
  add rbx, 0x20
  cmp rbp, rbx
  jne L8d40
L8d62:
  test r12, r12
  je L8d75
  sub rdi, r12
  mov rcx, r12
  mov rdx, rdi
  call _ZdlPvy
L8d75:
  movdqu xmm3, xmmword ptr [rsp + 0x210]
  mov rax, qword ptr [rsp + 0x220]
  pxor xmm0, xmm0
  mov qword ptr [rsp + 0x220], 0
  mov rcx, qword ptr [r15 + 0x200]
  mov rdx, qword ptr [r15 + 0x210]
  movups xmmword ptr [rsp + 0x210], xmm0
  mov qword ptr [r15 + 0x210], rax
  movups xmmword ptr [r15 + 0x200], xmm3
  test rcx, rcx
  je L8dc8
  sub rdx, rcx
  call _ZdlPvy
L8dc8:
  movdqu xmm6, xmmword ptr [rsp + 0x228]
  mov rax, qword ptr [rsp + 0x238]
  pxor xmm0, xmm0
  mov qword ptr [rsp + 0x238], 0
  mov rcx, qword ptr [r15 + 0x218]
  mov rdx, qword ptr [r15 + 0x228]
  movups xmmword ptr [rsp + 0x228], xmm0
  mov qword ptr [r15 + 0x228], rax
  movups xmmword ptr [r15 + 0x218], xmm6
  test rcx, rcx
  je L8e1b
  sub rdx, rcx
  call _ZdlPvy
L8e1b:
  movdqu xmm4, xmmword ptr [rsp + 0x240]
  mov rax, qword ptr [rsp + 0x250]
  pxor xmm0, xmm0
  mov qword ptr [rsp + 0x250], 0
  mov rcx, qword ptr [r15 + 0x230]
  mov rdx, qword ptr [r15 + 0x240]
  movups xmmword ptr [rsp + 0x240], xmm0
  mov qword ptr [r15 + 0x240], rax
  movups xmmword ptr [r15 + 0x230], xmm4
  test rcx, rcx
  je L93c6
  sub rdx, rcx
  call _ZdlPvy
  lea rax, [r15 + 0x248]
  mov qword ptr [rsp + 0xd8], rax
  mov rax, qword ptr [r15 + 0x248]
  mov r8, rax
  cmp rsi, rax
  je L93e8
L8e94:
  mov rcx, qword ptr [rsp + 0x258]
  lea rdx, [rsp + 0x268]
  movq xmm0, qword ptr [rsp + 0x260]
  cmp rcx, rdx
  je La2fa
  movhps xmm0, qword ptr [rsp + 0x268]
  mov r9, qword ptr [r15 + 0x258]
  mov qword ptr [r15 + 0x248], rcx
  movups xmmword ptr [r15 + 0x250], xmm0
  test rax, rax
  je L9421
  mov qword ptr [rsp + 0x258], rax
  mov qword ptr [rsp + 0x268], r9
L8eed:
  mov qword ptr [rsp + 0x260], 0
  mov byte ptr [r8], 0
  mov rcx, qword ptr [rsp + 0x258]
  cmp rcx, rdx
  je L8f1b
  mov rax, qword ptr [rsp + 0x268]
  lea rdx, [rax + 1]
  call _ZdlPvy
L8f1b:
  mov rcx, qword ptr [rsp + 0x240]
  test rcx, rcx
  je L8f38
  mov rdx, qword ptr [rsp + 0x250]
  sub rdx, rcx
  call _ZdlPvy
L8f38:
  mov rcx, qword ptr [rsp + 0x228]
  test rcx, rcx
  je L8f55
  mov rdx, qword ptr [rsp + 0x238]
  sub rdx, rcx
  call _ZdlPvy
L8f55:
  mov rcx, qword ptr [rsp + 0x210]
  test rcx, rcx
  je L8f72
  mov rdx, qword ptr [rsp + 0x220]
  sub rdx, rcx
  call _ZdlPvy
L8f72:
  mov rsi, qword ptr [rsp + 0x200]
  mov rbx, qword ptr [rsp + 0x1f8]
  cmp rsi, rbx
  je L8fba
  .byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr [rax + rax]
L8f90:
  mov rcx, qword ptr [rbx]
  lea rax, [rbx + 0x10]
  cmp rcx, rax
  je L8fa9
  mov rax, qword ptr [rbx + 0x10]
  lea rdx, [rax + 1]
  call _ZdlPvy
L8fa9:
  add rbx, 0x20
  cmp rsi, rbx
  jne L8f90
  mov rbx, qword ptr [rsp + 0x1f8]
L8fba:
  test rbx, rbx
  je L8fd2
  mov rdx, qword ptr [rsp + 0x208]
  mov rcx, rbx
  sub rdx, rbx
  call _ZdlPvy
L8fd2:
  call now_seconds
  movupd xmm6, xmm0
  subsd xmm0, xmm7
  mov rax, qword ptr [rsp + 0xb0]
  cmp byte ptr [rip + var_c60f0], 0
  mulsd xmm0, xmm8
  movsd qword ptr [rax + 0xd0], xmm0
  je L9825
  mov rax, qword ptr [r15 + 0x1a8]
  cmp rax, qword ptr [rip + var_51320]
  je L9825
  lea rdi, [rip + str_42bd8]
  mov qword ptr [rip + var_51320], rax
  mov rcx, rdi
  call wcslen
  mov rsi, qword ptr [rip + var_c6108]
  xor r9d, r9d
  lea rcx, [rsp + 0x100]
  mov rbx, rax
  mov rbp, qword ptr [rip + var_c6100]
  lea rax, [rsp + 0x110]
  mov qword ptr [rsp + 0xd0], rcx
  lea rdx, [rbx + rsi]
  mov qword ptr [rsp + 0x100], rax
  mov qword ptr [rsp + 0x108], 0
  mov word ptr [rsp + 0x110], r9w
  call _ZNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE7reserveEy
  movabs rax, 0x1fffffffffffffff
  sub rax, qword ptr [rsp + 0x108]
  cmp rax, rsi
  jb La7c8
  mov rcx, qword ptr [rsp + 0xd0]
  mov r8, rsi
  mov rdx, rbp
  call _ZNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE9_M_appendEPKwy
  movabs rax, 0x1fffffffffffffff
  sub rax, qword ptr [rsp + 0x108]
  cmp rax, rbx
  jb La7bc
  mov rcx, qword ptr [rsp + 0xd0]
  mov r8, rbx
  mov rdx, rdi
  call _ZNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE9_M_appendEPKwy
  mov rcx, qword ptr [rsp + 0x100]
  lea rdx, [rip + str_42bf2]
  call qword ptr [rip + __imp__wfopen]
  mov qword ptr [rsp + 0x70], rax
  test rax, rax
  je L97f7
  mov r8d, dword ptr [r15 + 0x1d8]
  pxor xmm0, xmm0
  pxor xmm1, xmm1
  lea rdx, [rip + str_4260e]
  movups xmmword ptr [rsp + 0x120], xmm0
  cvtss2sd xmm1, dword ptr [r15 + 0x1dc]
  movups xmmword ptr [rsp + 0x130], xmm0
  movups xmmword ptr [rsp + 0x140], xmm0
  test r8d, r8d
  jg L914a
  lea rdx, [rip + str_42614]
  lea rax, [rip + str_42611]
  cmovne rdx, rax
L914a:
  mov ecx, dword ptr [r15 + 0x1d4]
  lea rax, [rip + str_4260e]
  test ecx, ecx
  jg L916e
  lea rax, [rip + str_42614]
  lea rcx, [rip + str_42611]
  cmovne rax, rcx
L916e:
  pxor xmm0, xmm0
  cmp qword ptr [r15 + 0x250], 0
  mov edi, dword ptr [r15 + 0x1c8]
  mov esi, dword ptr [r15 + 0x1c4]
  mov ebx, dword ptr [r15 + 0x1d0]
  lea r8, [rip + str_42bc1]  # 'yes'
  cvtss2sd xmm0, dword ptr [r15 + 0x1e0]
  mov r11d, dword ptr [r15 + 0x1cc]
  mov r10d, dword ptr [r15 + 0x1bc]
  mov ecx, dword ptr [r15 + 0x1b8]
  mov r9d, dword ptr [r15 + 0x1c0]
  je L91c4
  mov r8, qword ptr [r15 + 0x248]
L91c4:
  mov qword ptr [rsp + 0x60], rdx
  lea rdx, [rip + str_42bf8]  # '# skeleton of the player ped, build 1.0.2.1. usable: %s\n# def_bones 
  mov dword ptr [rsp + 0x38], ebx
  mov ebx, 0x4da5740
  mov dword ptr [rsp + 0x20], ecx
  mov rcx, qword ptr [rsp + 0x70]
  mov qword ptr [rsp + 0x58], rax
  mov dword ptr [rsp + 0x48], edi
  mov dword ptr [rsp + 0x40], esi
  mov dword ptr [rsp + 0x30], r11d
  mov dword ptr [rsp + 0x28], r10d
  movsd qword ptr [rsp + 0x50], xmm0
  movsd qword ptr [rsp + 0x68], xmm1
  call _Z7fprintfP6_iobufPKcz
  pxor xmm0, xmm0
  mov rax, qword ptr [rip + g_shared2_41350]
  mov qword ptr [rsp + 0x90], rax
  lea rax, [rip + str_42d01]  # 'compose'
  movups xmmword ptr [rsp + 0x1b4], xmm0
  mov qword ptr [rsp + 0x1b8], rax
  lea rax, [rip + str_42d09]  # 'drivers'
  mov qword ptr [rsp + 0x1c8], rax
  mov rax, qword ptr [rsp + 0xc0]
  mov dword ptr [rsp + 0x1c4], 0
  mov qword ptr [rsp + 0x88], rax
  lea rax, [rsp + 0x1d0]
  mov dword ptr [rsp + 0x1b0], 0x4da5740
  mov dword ptr [rsp + 0x1c0], 0x48b3530
  mov qword ptr [rsp + 0xa8], rax
L9284:
  mov rax, qword ptr [rsp + 0x88]
  mov rcx, qword ptr [rsp + 0x70]
  lea rdx, [rip + str_42d11]  # '# %s starts'
  movabs r12, 0x9e3779b97f4a7c15
  mov r8, qword ptr [rax + 8]
  call _Z7fprintfP6_iobufPKcz
  mov rsi, qword ptr [rsp + 0x90]
  mov eax, ebx
  add rax, rsi
  lea r13, [rax - 0x10000]
  lea r14, [rax - 0xffed]
  jmp L9300
  .byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop dword ptr [rax + rax]
L92d0:
  mov qword ptr [rdi], 0
  mov qword ptr [rsp + 0x180], 0
  cmp rbx, 0xffff
  ja L9a50
L92f0:
  add r13, 1
  cmp r14, r13
  je L938c
  nop dword ptr [rax]
L9300:
  lea rbx, [r13 + 0x10000]
  cmp r13, -0x10002
  ja L92f0
  mov rbp, rbx
  mov rdx, qword ptr [rsp + 0x138]
  mov rsi, qword ptr [rsp + 0x120]
  and rbx, 0xfffffffffffff000
  and ebp, 0xfff
  cmp qword ptr [rsp + 0x140], rdx
  je L9b00
L933e:
  mov rax, rbx
  shr rax, 0xc
  imul rax, r12
  shr rax, 0x39
  mov rcx, rax
  lea rdi, [rdx + rax*8]
  shl rcx, 0xc
  add rsi, rcx
  cmp rbx, qword ptr [rdi]
  jne L92d0
L9364:
  test rsi, rsi
  je L92f0
  movzx r8d, byte ptr [rsi + rbp]
  mov rcx, qword ptr [rsp + 0x70]
  lea rdx, [rip + str_42d1d]  # ' %02X'
  add r13, 1
  call _Z7fprintfP6_iobufPKcz
  cmp r14, r13
  jne L9300
L938c:
  mov rcx, qword ptr [rsp + 0x70]
  lea rdx, [rip + str_42d23]
  call _Z7fprintfP6_iobufPKcz
  mov rsi, qword ptr [rsp + 0xa8]
  add qword ptr [rsp + 0x88], 0x10
  mov rax, qword ptr [rsp + 0x88]
  cmp rax, rsi
  je L9bdf
  mov ebx, dword ptr [rax]
  jmp L9284
L93c6:
  lea rax, [r15 + 0x248]
  mov qword ptr [rsp + 0xd8], rax
  mov rax, qword ptr [r15 + 0x248]
  mov r8, rax
  cmp rax, rsi
  jne L8e94
L93e8:
  mov rcx, qword ptr [rsp + 0x258]
  lea rdx, [rsp + 0x268]
  movq xmm0, qword ptr [rsp + 0x260]
  cmp rcx, rdx
  je La2fa
  mov qword ptr [r15 + 0x248], rcx
  movhps xmm0, qword ptr [rsp + 0x268]
  movups xmmword ptr [r15 + 0x250], xmm0
L9421:
  mov qword ptr [rsp + 0x258], rdx
  lea rdx, [rsp + 0x268]
  mov r8, rdx
  jmp L8eed
L9439:
  mov rcx, qword ptr [rsp + 0x70]
  lea rdx, [rip + str_42d40]  # 'index\tparent\tname\tjoaat32\trest_local_quat_xyzw\trest_local_pos\tl
  call _Z7fprintfP6_iobufPKcz
  mov r9, qword ptr [r15 + 0x200]
  cmp r9, qword ptr [r15 + 0x208]
  je L9793
  movups xmm7, xmmword ptr [rip + num_43030]  # 0
  xor esi, esi
  .byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr [rax + rax]
L9470:
  lea rdx, [rsi + rsi*2]
  pxor xmm9, xmm9
  pxor xmm5, xmm5
  mov rax, rsi
  pxor xmm4, xmm4
  shl rax, 4
  pxor xmm3, xmm3
  pxor xmm2, xmm2
  mov rcx, qword ptr [r15 + 0x230]
  add rax, qword ptr [r15 + 0x218]
  pxor xmm1, xmm1
  pxor xmm0, xmm0
  cvtss2sd xmm3, dword ptr [rax + 0xc]
  cvtss2sd xmm2, dword ptr [rax + 8]
  cvtss2sd xmm1, dword ptr [rax + 4]
  cvtss2sd xmm0, dword ptr [rax]
  lea rcx, [rcx + rdx*4]
  mov rdx, rsi
  lea r11, [rip + str_42614]
  xor eax, eax
  shl rdx, 5
  add rdx, qword ptr [r15 + 0x1e8]
  cvtss2sd xmm9, dword ptr [rcx + 8]
  cvtss2sd xmm4, dword ptr [rcx]
  mov r10, qword ptr [rdx + 8]
  cvtss2sd xmm5, dword ptr [rcx + 4]
  test r10, r10
  je L9543
  mov r11, qword ptr [rdx]
  add r10, r11
  cmp r11, r10
  je L9543
  mov rcx, r11
  xor edx, edx
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L9500:
  movsx r8d, byte ptr [rcx]
  mov eax, r8d
  lea ebx, [r8 - 0x41]
  add r8d, 0x20
  movzx eax, al
  cmp bl, 0x19
  cmovbe eax, r8d
  add rcx, 1
  add eax, edx
  mov edx, eax
  shl edx, 0xa
  add eax, edx
  mov edx, eax
  shr edx, 6
  xor edx, eax
  cmp r10, rcx
  jne L9500
  lea edx, [rdx + rdx*8]
  mov eax, edx
  shr eax, 0xb
  xor edx, eax
  mov eax, edx
  shl eax, 0xf
  add eax, edx
L9543:
  mov r9d, dword ptr [r9 + rsi*4]
  mov rcx, qword ptr [rsp + 0x70]
  mov dword ptr [rsp + 0x28], eax
  mov r8, rsi
  mov qword ptr [rsp + 0x20], r11
  lea rdx, [rip + str_42dc8]  # '%zu\t%d\t%s\t%08X\t%.6f %.6f %.6f %.6f\t%.5f %.5f %.5f'
  movsd qword ptr [rsp + 0x60], xmm9
  movsd qword ptr [rsp + 0x58], xmm5
  movsd qword ptr [rsp + 0x50], xmm4
  movsd qword ptr [rsp + 0x48], xmm3
  movsd qword ptr [rsp + 0x40], xmm2
  movsd qword ptr [rsp + 0x38], xmm1
  movsd qword ptr [rsp + 0x30], xmm0
  call _Z7fprintfP6_iobufPKcz
  mov edi, dword ptr [r15 + 0x1bc]
  mov qword ptr [rsp + 0x160], 0
  mov dword ptr [rsp + 0x168], 0
  mov rdx, qword ptr [r15 + 0x1a0]
  mov qword ptr [rsp + 0x190], 0
  mov dword ptr [rsp + 0x198], 0
  mov dword ptr [rsp + 0xc8], edi
  mov qword ptr [rsp + 0xf8], 0
  movups xmmword ptr [rsp + 0x150], xmm7
  movups xmmword ptr [rsp + 0x180], xmm7
  cmp esi, edi
  jae L9760
  lea rcx, [rsp + 0x120]
  lea rax, [rsp + 0x138]
  lea r8, [rsp + 0xf8]
  mov qword ptr [rsp + 0xa0], rcx
  mov qword ptr [rsp + 0x98], rax
  call fn_25800
  test al, al
  je L9760
  lea rdx, [rdi + rdi*2]
  mov rcx, qword ptr [rsp + 0xf8]
  mov eax, esi
  mov qword ptr [rsp + 0xe8], rdi
  shl rdx, 4
  add rax, rdx
  mov qword ptr [rsp + 0xe0], rcx
  lea rax, [rcx + rax*2]
  lea rdx, [rax - 0xffd0]
  cmp rdx, -0x10003
  ja L9760
  lea rdi, [rax + 0x30]
  mov rdx, qword ptr [rsp + 0x138]
  xor r12d, r12d
  mov r13, rdi
  and r13d, 0xfff
  mov qword ptr [rsp + 0x88], rdx
  mov rdx, qword ptr [rsp + 0x120]
  cmp r13, 0xfff
  setne r12b
  add rax, 0x31
  mov qword ptr [rsp + 0x90], rdx
  xor r14d, r14d
  mov qword ptr [rsp + 0xa8], rax
  and eax, 0xfff
  add r12, 1
  mov qword ptr [rsp + 0xb8], rax
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L96c8:
  mov rax, qword ptr [rsp + 0x88]
  sub rdi, r13
  cmp qword ptr [rsp + 0x140], rax
  je La048
L96e1:
  mov rax, rdi
  mov rdx, qword ptr [rsp + 0x90]
  movabs rcx, 0x9e3779b97f4a7c15
  shr rax, 0xc
  imul rax, rcx
  mov rcx, qword ptr [rsp + 0x88]
  shr rax, 0x39
  mov rbx, rax
  lea rbp, [rcx + rax*8]
  shl rbx, 0xc
  add rbx, rdx
  cmp rdi, qword ptr [rbp]
  je L9ff0
  mov qword ptr [rbp], 0
  mov qword ptr [rsp + 0x1b0], 0
  cmp rdi, 0xffff
  jbe L9760
  lea rax, [rdi + 0x1000]
  cmp rdi, rax
  jae L9760
  movabs rdx, 0x7fffffff0000
  cmp rdx, rax
  jae L9f8a
  .byte 0x66,0x90  # nop 
L9760:
  mov rcx, qword ptr [rsp + 0x70]
  lea rdx, [rip + str_42d23]
  add rsi, 1
  call _Z7fprintfP6_iobufPKcz
  mov r9, qword ptr [r15 + 0x200]
  mov rax, qword ptr [r15 + 0x208]
  sub rax, r9
  sar rax, 2
  cmp rsi, rax
  jb L9470
L9793:
  lea rax, [rsp + 0x120]
  mov rcx, qword ptr [rsp + 0x70]
  mov qword ptr [rsp + 0xa0], rax
  lea rax, [rsp + 0x138]
  mov qword ptr [rsp + 0x98], rax
  call fclose
  mov rcx, qword ptr [rsp + 0x138]
  test rcx, rcx
  je L97da
  mov rdx, qword ptr [rsp + 0x148]
  sub rdx, rcx
  call _ZdlPvy
L97da:
  mov rcx, qword ptr [rsp + 0x120]
  test rcx, rcx
  je L97f7
  mov rdx, qword ptr [rsp + 0x130]
  sub rdx, rcx
  call _ZdlPvy
L97f7:
  mov rcx, qword ptr [rsp + 0xd0]
  call _ZNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE10_M_disposeEv
  cmp qword ptr [r15 + 0x250], 0
  lea rdx, [rip + str_42bc5]  # 'all checks passed'
  jne L9a41
L9819:
  lea rcx, [rip + str_42e24]  # 'skeleton.txt written: %s'
  call vise_log
L9825:
  call now_seconds
  movupd xmm7, xmm0
  subsd xmm0, xmm6
  mov rax, qword ptr [rsp + 0xb0]
  cmp qword ptr [r15 + 0x250], 0
  mulsd xmm0, xmm8
  movsd qword ptr [rax + 0xd8], xmm0
  jne La2e1
  mov eax, dword ptr [r15 + 0x1c0]
  cmp dword ptr [r15 + 0x1b8], eax
  jb L9bc2
  mov rax, qword ptr [rsp + 0xb0]
  mov rcx, qword ptr [r15 + 8]
  mov rdx, qword ptr [rax + 0x48]
  mov rbx, qword ptr [rax + 0x50]
  mov qword ptr [r15], rdx
  cmp rbx, rcx
  je L98b0
  test rbx, rbx
  je L989f
  mov rax, qword ptr [rip + .refptr._CRT_MT]
  mov eax, dword ptr [rax]
  test eax, eax
  jne La706
  add dword ptr [rbx + 8], 1
L989f:
  test rcx, rcx
  je L98a9
  call _ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_releaseEv
L98a9:
  mov qword ptr [r15 + 8], rbx
  mov rdx, qword ptr [r15]
L98b0:
  mov rsi, qword ptr [rsp + 0xb0]
  mov ecx, dword ptr [rsi + 0x40]
  movdqu xmm6, xmmword ptr [rsi + 0x58]
  test ecx, ecx
  movups xmmword ptr [rsp + 0x70], xmm6
  movups xmmword ptr [r15 + 0x268], xmm6
  setne al
  jns L98de
  mov rax, qword ptr [rsi + 0x48]
  mov eax, dword ptr [rax + 0x10]
  and eax, 1
L98de:
  mov rsi, qword ptr [rsp + 0xb0]
  mov byte ptr [r15 + 0x278], al
  lea rcx, [r15 + 0x10]
  lea r8, [r15 + 0x1e8]
  lea rbx, [rsi + 0x80]
  mov r9, rbx
  call ewan_fit
  test al, al
  jne L99e3
L990f:
  mov rcx, r15
L9912:
  movups xmm6, xmmword ptr [rsp + 0x280]
  movups xmm7, xmmword ptr [rsp + 0x290]
  movups xmm8, xmmword ptr [rsp + 0x2a0]
  movups xmm9, xmmword ptr [rsp + 0x2b0]
  add rsp, 0x2c8
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  pop r15
  jmp fn_4a90
L994c:
  call now_seconds
  subsd xmm0, xmm6
  mov rax, qword ptr [rsp + 0xb0]
  mulsd xmm0, xmm8
  movsd qword ptr [rax + 0xe8], xmm0
  pxor xmm0, xmm0
  test sil, sil
  je La6db
L9977:
  mov rsi, qword ptr [rsp + 0xb0]
  mov rax, qword ptr [rsi + 0x80]
  movsd qword ptr [rsi + 0xf0], xmm0
  mov qword ptr [rsi + 0x88], 0
  mov byte ptr [rax], 0
  mov rcx, qword ptr [rsi + 0x78]
  mov qword ptr [rsi + 0x78], r15
  test rcx, rcx
  jne L9912
L99ad:
  movups xmm6, xmmword ptr [rsp + 0x280]
  movups xmm7, xmmword ptr [rsp + 0x290]
  movups xmm8, xmmword ptr [rsp + 0x2a0]
  movups xmm9, xmmword ptr [rsp + 0x2b0]
  add rsp, 0x2c8
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  pop r15
  ret 
L99e3:
  mov eax, dword ptr [r15 + 0x1d8]
  mov dword ptr [r15 + 0xc8], eax
  call now_seconds
  movupd xmm6, xmm0
  subsd xmm0, xmm7
  mulsd xmm0, xmm8
  movsd qword ptr [rsi + 0xe0], xmm0
  xor esi, esi
  cmp qword ptr [rip + data_41098], 0
  je L9a23
  cmp qword ptr [rip + data_410d8], 0
  setne sil
L9a23:
  call fn_3a70
  test rax, rax
  je L994c
  mov rdx, rax
  mov rcx, rbx
  call fn_1ff0
  jmp L990f
L9a41:
  mov rdx, qword ptr [r15 + 0x248]
  jmp L9819
  nop dword ptr [rax]
L9a50:
  lea rax, [rbx + 0x1000]
  cmp rbx, rax
  jae L92f0
  movabs rdx, 0x7fffffff0000
  cmp rdx, rax
  jb L92f0
  lea rax, [rsp + 0x120]
  mov qword ptr [rsp + 0xa0], rax
  lea rax, [rsp + 0x138]
  mov qword ptr [rsp + 0x98], rax
  call qword ptr [rip + __imp_GetCurrentProcess]
  mov rcx, rax
  mov r9d, 0x1000
  mov r8, rsi
  mov rdx, rbx
  lea rax, [rsp + 0x180]
  mov qword ptr [rsp + 0x20], rax
  lea rax, [rsp + 0x120]
  mov qword ptr [rsp + 0xa0], rax
  lea rax, [rsp + 0x138]
  mov qword ptr [rsp + 0x98], rax
  call qword ptr [rip + __imp_ReadProcessMemory]
  test eax, eax
  je L92f0
  cmp qword ptr [rsp + 0x180], 0x1000
  jne L92f0
  mov qword ptr [rdi], rbx
  jmp L9364
  nop dword ptr [rax]
L9b00:
  mov rdx, qword ptr [rsp + 0x128]
  mov rax, rdx
  sub rax, rsi
  cmp rax, 0x7ffff
  jbe L9b90
  cmp rax, 0x80000
  je L9b38
  add rsi, 0x80000
  cmp rdx, rsi
  je L9b38
  mov qword ptr [rsp + 0x128], rsi
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L9b38:
  lea rcx, [rsp + 0x138]
  lea rax, [rsp + 0x120]
  mov edx, 0x80
  mov qword ptr [rsp + 0xf8], 0
  lea r8, [rsp + 0xf8]
  mov qword ptr [rsp + 0x98], rcx
  mov qword ptr [rsp + 0xa0], rax
  call fn_36720
  mov rdx, qword ptr [rsp + 0x138]
  mov rsi, qword ptr [rsp + 0x120]
  jmp L933e
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L9b90:
  mov edx, 0x80000
  lea rcx, [rsp + 0x120]
  sub rdx, rax
  lea rax, [rsp + 0x138]
  mov qword ptr [rsp + 0xa0], rcx
  mov qword ptr [rsp + 0x98], rax
  call fn_35f50
  jmp L9b38
L9bc2:
  mov rcx, qword ptr [rsp + 0xb0]
  lea rdx, [rip + str_42e40]  # 'more bones in the list than the body shares'
  sub rcx, -0x80
  call fn_1ff0
  jmp L990f
L9bdf:
  mov rbx, qword ptr [r15 + 0x1a8]
  test rbx, rbx
  jne La39d
L9bef:
  mov rbx, qword ptr [r15 + 0x1b0]
  test rbx, rbx
  je L9439
  lea rax, [rip + str_42d29]  # '# raw %s'
  mov qword ptr [rsp + 0xc8], 0
  mov qword ptr [rsp + 0xe0], rax
L9c1a:
  mov rax, qword ptr [rsp + 0xc8]
  mov rdx, qword ptr [rsp + 0xe0]
  lea r8, [rip + str_42d38]  # 'bone'
  mov rcx, qword ptr [rsp + 0x70]
  add rbx, rax
  call _Z7fprintfP6_iobufPKcz
  lea rax, [rbx - 0x10000]
  mov qword ptr [rsp + 0xa8], rax
  lea rax, [rbx - 0xffb0]
  mov qword ptr [rsp + 0xb8], rax
  jmp L9ca3
  .byte 0x66,0x90  # nop 
L9c60:
  mov qword ptr [r13], 0
  mov qword ptr [rsp + 0x1b0], 0
  cmp rsi, 0xffff
  ja L9db8
L9c81:
  add qword ptr [rsp + 0xa8], 4
  mov rdi, qword ptr [rsp + 0xb8]
  mov rax, qword ptr [rsp + 0xa8]
  cmp rax, rdi
  je L9f50
L9ca3:
  mov rax, qword ptr [rsp + 0xa8]
  cmp rax, -0x10005
  ja L9c81
  add rax, 0x10000
  mov r14, qword ptr [rsp + 0x138]
  xor ebp, ebp
  mov qword ptr [rsp + 0x90], rax
  mov rax, qword ptr [rsp + 0x120]
  mov qword ptr [rsp + 0x88], rax
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L9ce0:
  mov rax, qword ptr [rsp + 0x90]
  mov edi, 0x1000
  lea rsi, [rax + rbp]
  mov eax, 4
  mov r12, rsi
  sub rax, rbp
  and r12d, 0xfff
  sub rdi, r12
  cmp rdi, rax
  cmova rdi, rax
  sub rsi, r12
  cmp r14, qword ptr [rsp + 0x140]
  je L9e70
L9d1e:
  movabs rcx, 0x9e3779b97f4a7c15
  mov rax, rsi
  shr rax, 0xc
  imul rax, rcx
  mov rcx, qword ptr [rsp + 0x88]
  shr rax, 0x39
  mov rbx, rax
  lea r13, [r14 + rax*8]
  shl rbx, 0xc
  add rbx, rcx
  cmp rsi, qword ptr [r13]
  jne L9c60
L9d57:
  test rbx, rbx
  je L9c81
  lea r8, [rsp + rbp + 0x150]
  add rbx, r12
  mov r9d, edi
  test edi, edi
  je L9d86
  xor eax, eax
L9d74:
  mov edx, eax
  add eax, 1
  movzx ecx, byte ptr [rbx + rdx]
  mov byte ptr [r8 + rdx], cl
  cmp eax, r9d
  jb L9d74
L9d86:
  add rbp, rdi
  cmp rbp, 3
  jbe L9ce0
  mov r8d, dword ptr [rsp + 0x150]
  mov rcx, qword ptr [rsp + 0x70]
  lea rdx, [rip + str_42d32]  # ' %08X'
  call _Z7fprintfP6_iobufPKcz
  jmp L9c81
  .byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00  # nop dword ptr [rax]
L9db8:
  lea rax, [rsi + 0x1000]
  cmp rsi, rax
  jae L9c81
  movabs rcx, 0x7fffffff0000
  cmp rcx, rax
  jb L9c81
  lea rax, [rsp + 0x120]
  mov qword ptr [rsp + 0xa0], rax
  lea rax, [rsp + 0x138]
  mov qword ptr [rsp + 0x98], rax
  call qword ptr [rip + __imp_GetCurrentProcess]
  mov rcx, rax
  mov r9d, 0x1000
  mov r8, rbx
  mov rdx, rsi
  mov rax, qword ptr [rsp + 0xc0]
  mov qword ptr [rsp + 0x20], rax
  lea rax, [rsp + 0x120]
  mov qword ptr [rsp + 0xa0], rax
  lea rax, [rsp + 0x138]
  mov qword ptr [rsp + 0x98], rax
  call qword ptr [rip + __imp_ReadProcessMemory]
  test eax, eax
  je L9c81
  cmp qword ptr [rsp + 0x1b0], 0x1000
  jne L9c81
  mov qword ptr [r13], rsi
  jmp L9d57
  .byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr cs:[rax + rax]
L9e70:
  mov rdx, qword ptr [rsp + 0x128]
  mov rcx, qword ptr [rsp + 0x88]
  mov rax, rdx
  sub rax, rcx
  cmp rax, 0x7ffff
  jbe L9f18
  cmp rax, 0x80000
  je L9eb8
  mov rax, qword ptr [rsp + 0x88]
  add rax, 0x80000
  cmp rdx, rax
  je L9eb8
  mov qword ptr [rsp + 0x128], rax
  nop dword ptr [rax]
L9eb8:
  lea rcx, [rsp + 0x138]
  lea rax, [rsp + 0x120]
  mov edx, 0x80
  mov qword ptr [rsp + 0x180], 0
  lea r8, [rsp + 0x180]
  mov qword ptr [rsp + 0x98], rcx
  mov qword ptr [rsp + 0xa0], rax
  call fn_36720
  mov rax, qword ptr [rsp + 0x120]
  mov r14, qword ptr [rsp + 0x138]
  mov qword ptr [rsp + 0x88], rax
  jmp L9d1e
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L9f18:
  mov edx, 0x80000
  lea rcx, [rsp + 0x120]
  sub rdx, rax
  lea rax, [rsp + 0x138]
  mov qword ptr [rsp + 0xa0], rcx
  mov qword ptr [rsp + 0x98], rax
  call fn_35f50
  jmp L9eb8
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L9f50:
  mov rcx, qword ptr [rsp + 0x70]
  lea rdx, [rip + str_42d23]
  call _Z7fprintfP6_iobufPKcz
  add qword ptr [rsp + 0xc8], 0x50
  mov rax, qword ptr [rsp + 0xc8]
  cmp rax, 0x140
  je L9439
  mov rbx, qword ptr [r15 + 0x1b0]
  jmp L9c1a
L9f8a:
  lea rax, [rsp + 0x138]
  mov qword ptr [rsp + 0x98], rax
  call qword ptr [rip + __imp_GetCurrentProcess]
  mov rcx, rax
  mov r9d, 0x1000
  mov r8, rbx
  mov rdx, rdi
  mov rax, qword ptr [rsp + 0xc0]
  mov qword ptr [rsp + 0x20], rax
  lea rax, [rsp + 0x138]
  mov qword ptr [rsp + 0x98], rax
  call qword ptr [rip + __imp_ReadProcessMemory]
  test eax, eax
  je L9760
  cmp qword ptr [rsp + 0x1b0], 0x1000
  jne L9760
  mov qword ptr [rbp], rdi
L9ff0:
  test rbx, rbx
  je L9760
  lea r8, [rsp + r14 + 0xf6]
  add rbx, r13
  mov r9d, r12d
  test r12d, r12d
  je La020
  xor eax, eax
La00e:
  mov edx, eax
  add eax, 1
  movzx ecx, byte ptr [rbx + rdx]
  mov byte ptr [r8 + rdx], cl
  cmp eax, r9d
  jb La00e
La020:
  add r12, r14
  cmp r12, 1
  jne La126
  mov rdi, qword ptr [rsp + 0xa8]
  mov r13, qword ptr [rsp + 0xb8]
  mov r14d, 1
  jmp L96c8
La048:
  mov rdx, qword ptr [rsp + 0x128]
  mov rcx, qword ptr [rsp + 0x90]
  mov rax, rdx
  sub rax, rcx
  cmp rax, 0x7ffff
  jbe La373
  cmp rax, 0x80000
  je La08d
  mov rax, qword ptr [rsp + 0x90]
  add rax, 0x80000
  cmp rdx, rax
  je La08d
  mov qword ptr [rsp + 0x128], rax
La08d:
  lea rax, [rsp + 0x138]
  mov r8, qword ptr [rsp + 0xc0]
  mov edx, 0x80
  mov qword ptr [rsp + 0x1b0], 0
  mov rcx, rax
  mov qword ptr [rsp + 0x98], rax
  call fn_36720
  mov rax, qword ptr [rsp + 0x120]
  mov qword ptr [rsp + 0x90], rax
  mov rax, qword ptr [rsp + 0x138]
  mov qword ptr [rsp + 0x88], rax
  jmp L96e1
La0e3:
  mov rsi, qword ptr [rsp + 0xb0]
  lea rcx, [rsp + 0x1b0]
  lea r8, [rsi + 0x80]
  mov rdx, rsi
  call fn_5b50
  mov rcx, qword ptr [rsi + 0x50]
  movdqu xmm7, xmmword ptr [rsp + 0x1b0]
  movups xmmword ptr [rsi + 0x48], xmm7
  test rcx, rcx
  je L8ba2
  call _ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_releaseEv
  jmp L8ba2
La126:
  movzx ebx, word ptr [rsp + 0xf6]
  test bx, bx
  js L9760
  mov edi, dword ptr [rsp + 0xc8]
  movzx eax, bx
  cmp eax, edi
  jae L9760
  mov rax, qword ptr [rsp + 0xe0]
  lea rdx, [rbx + rbx*2]
  mov rcx, qword ptr [rsp + 0xa0]
  lea r8, [rsp + 0x150]
  shl rdx, 4
  add rdx, rax
  lea rax, [rsp + 0x138]
  mov qword ptr [rsp + 0x98], rax
  call fn_24f60
  test al, al
  je L9760
  mov rax, qword ptr [rsp + 0xe8]
  mov rcx, qword ptr [rsp + 0xa0]
  lea r8, [rsp + 0x180]
  lea rax, [rax + rbx + 1]
  lea rdx, [rax + rax*2]
  mov rax, qword ptr [rsp + 0xe0]
  shl rdx, 4
  add rdx, rax
  lea rax, [rsp + 0x138]
  mov qword ptr [rsp + 0x98], rax
  call fn_24f60
  test al, al
  je L9760
  movdqu xmm5, xmmword ptr [rsp + 0x150]
  lea rbx, [rip + str_42e00]  # '\t%.6f %.6f %.6f %.6f\t%.5f %.5f %.5f'
  movdqu xmm1, xmmword ptr [rsp + 0x160]
  lea rdi, [rsp + 0x210]
  movdqu xmm2, xmmword ptr [rsp + 0x170]
  mov rbp, qword ptr [rsp + 0xc0]
  movdqu xmm3, xmmword ptr [rsp + 0x180]
  movups xmmword ptr [rsp + 0x1b0], xmm5
  movdqu xmm5, xmmword ptr [rsp + 0x190]
  movups xmmword ptr [rsp + 0x1c0], xmm1
  movdqu xmm1, xmmword ptr [rsp + 0x1a0]
  movups xmmword ptr [rsp + 0x1d0], xmm2
  movups xmmword ptr [rsp + 0x1e0], xmm3
  movups xmmword ptr [rsp + 0x1f0], xmm5
  movups xmmword ptr [rsp + 0x200], xmm1
La253:
  pxor xmm4, xmm4
  pxor xmm5, xmm5
  pxor xmm0, xmm0
  mov rdx, rbx
  cvtss2sd xmm4, dword ptr [rbp + 4]
  cvtss2sd xmm5, dword ptr [rbp]
  cvtss2sd xmm0, dword ptr [rbp + 0x18]
  movsd qword ptr [rsp + 0x40], xmm0
  pxor xmm0, xmm0
  movupd xmm3, xmm4
  movupd xmm2, xmm5
  add rbp, 0x30
  cvtss2sd xmm0, dword ptr [rbp - 0x1c]
  movsd qword ptr [rsp + 0x38], xmm0
  pxor xmm0, xmm0
  mov rcx, qword ptr [rsp + 0x70]
  cvtss2sd xmm0, dword ptr [rbp - 0x20]
  movsd qword ptr [rsp + 0x30], xmm0
  pxor xmm0, xmm0
  movq r9, xmm4
  cvtss2sd xmm0, dword ptr [rbp - 0x24]
  movsd qword ptr [rsp + 0x28], xmm0
  pxor xmm0, xmm0
  movq r8, xmm5
  cvtss2sd xmm0, dword ptr [rbp - 0x28]
  movsd qword ptr [rsp + 0x20], xmm0
  call _Z7fprintfP6_iobufPKcz
  cmp rdi, rbp
  jne La253
  jmp L9760
La2e1:
  mov rcx, rax
  mov rdx, qword ptr [rsp + 0xd8]
  sub rcx, -0x80
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_
  jmp L990f
La2fa:
  movq rcx, xmm0
  test rcx, rcx
  je La35b
  cmp rcx, 1
  je La6e8
  movd esi, xmm0
  movd ecx, xmm0
  cmp esi, 8
  jae La714
  movq rsi, xmm0
  and esi, 4
  jne La792
  test ecx, ecx
  je La356
  movzx r8d, byte ptr [rsp + 0x268]
  mov byte ptr [rax], r8b
  test cl, 2
  jne La771
La346:
  mov rax, qword ptr [r15 + 0x248]
  movq xmm0, qword ptr [rsp + 0x260]
La356:
  movq rcx, xmm0
La35b:
  mov qword ptr [r15 + 0x250], rcx
  mov byte ptr [rax + rcx], 0
  mov r8, qword ptr [rsp + 0x258]
  jmp L8eed
La373:
  mov edx, 0x80000
  mov rcx, qword ptr [rsp + 0xa0]
  sub rdx, rax
  lea rax, [rsp + 0x138]
  mov qword ptr [rsp + 0x98], rax
  call fn_35f50
  jmp La08d
La39d:
  lea rax, [rip + str_42d29]  # '# raw %s'
  mov rcx, qword ptr [rsp + 0x70]
  lea r8, [rip + str_42d25]  # 'def'
  mov rdx, rax
  call _Z7fprintfP6_iobufPKcz
  lea rax, [rbx - 0x10000]
  mov qword ptr [rsp + 0xa8], rax
  lea rax, [rbx - 0xff70]
  mov qword ptr [rsp + 0xb8], rax
  jmp La420
  .byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop dword ptr [rax + rax]
La3e0:
  mov qword ptr [r12], 0
  mov qword ptr [rsp + 0x1b0], 0
  cmp rsi, 0xffff
  ja La538
La401:
  add qword ptr [rsp + 0xa8], 4
  mov rax, qword ptr [rsp + 0xa8]
  cmp qword ptr [rsp + 0xb8], rax
  je La6c5
La420:
  mov rax, qword ptr [rsp + 0xa8]
  cmp rax, -0x10005
  ja La401
  add rax, 0x10000
  mov r14, qword ptr [rsp + 0x138]
  xor edi, edi
  mov qword ptr [rsp + 0x90], rax
  mov rax, qword ptr [rsp + 0x120]
  mov qword ptr [rsp + 0x88], rax
  .byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop dword ptr [rax + rax]
La460:
  mov rax, qword ptr [rsp + 0x90]
  mov edx, 0x1000
  lea rsi, [rdi + rax]
  mov eax, 4
  mov rbp, rsi
  sub rax, rdi
  and ebp, 0xfff
  sub rdx, rbp
  cmp rdx, rax
  cmovbe rax, rdx
  sub rsi, rbp
  mov r13, rax
  cmp qword ptr [rsp + 0x140], r14
  je La5f0
La4a0:
  mov rax, rsi
  mov rdx, qword ptr [rsp + 0x88]
  movabs rcx, 0x9e3779b97f4a7c15
  shr rax, 0xc
  imul rax, rcx
  shr rax, 0x39
  mov rbx, rax
  lea r12, [r14 + rax*8]
  shl rbx, 0xc
  add rbx, rdx
  cmp rsi, qword ptr [r12]
  jne La3e0
La4d9:
  test rbx, rbx
  je La401
  lea r8, [rsp + rdi + 0x180]
  add rbx, rbp
  mov r9d, r13d
  test r13d, r13d
  je La509
  xor eax, eax
La4f7:
  mov edx, eax
  add eax, 1
  movzx ecx, byte ptr [rbx + rdx]
  mov byte ptr [r8 + rdx], cl
  cmp eax, r9d
  jb La4f7
La509:
  add rdi, r13
  cmp rdi, 3
  jbe La460
  mov r8d, dword ptr [rsp + 0x180]
  mov rcx, qword ptr [rsp + 0x70]
  lea rdx, [rip + str_42d32]  # ' %08X'
  call _Z7fprintfP6_iobufPKcz
  jmp La401
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
La538:
  lea rax, [rsi + 0x1000]
  cmp rsi, rax
  jae La401
  movabs rdx, 0x7fffffff0000
  cmp rdx, rax
  jb La401
  lea rax, [rsp + 0x120]
  mov qword ptr [rsp + 0xa0], rax
  lea rax, [rsp + 0x138]
  mov qword ptr [rsp + 0x98], rax
  call qword ptr [rip + __imp_GetCurrentProcess]
  mov rcx, rax
  mov r9d, 0x1000
  mov r8, rbx
  mov rdx, rsi
  mov rax, qword ptr [rsp + 0xc0]
  mov qword ptr [rsp + 0x20], rax
  lea rax, [rsp + 0x120]
  mov qword ptr [rsp + 0xa0], rax
  lea rax, [rsp + 0x138]
  mov qword ptr [rsp + 0x98], rax
  call qword ptr [rip + __imp_ReadProcessMemory]
  test eax, eax
  je La401
  cmp qword ptr [rsp + 0x1b0], 0x1000
  jne La401
  mov qword ptr [r12], rsi
  jmp La4d9
  .byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr cs:[rax + rax]
La5f0:
  mov rdx, qword ptr [rsp + 0x128]
  mov rcx, qword ptr [rsp + 0x88]
  mov rax, rdx
  sub rax, rcx
  cmp rax, 0x7ffff
  jbe La693
  cmp rax, 0x80000
  je La638
  mov rax, qword ptr [rsp + 0x88]
  add rax, 0x80000
  cmp rdx, rax
  je La638
  mov qword ptr [rsp + 0x128], rax
  nop dword ptr [rax]
La638:
  lea rcx, [rsp + 0x138]
  lea rax, [rsp + 0x120]
  mov edx, 0x80
  mov qword ptr [rsp + 0x150], 0
  lea r8, [rsp + 0x150]
  mov qword ptr [rsp + 0x98], rcx
  mov qword ptr [rsp + 0xa0], rax
  call fn_36720
  mov rax, qword ptr [rsp + 0x120]
  mov r14, qword ptr [rsp + 0x138]
  mov qword ptr [rsp + 0x88], rax
  jmp La4a0
La693:
  mov edx, 0x80000
  lea rcx, [rsp + 0x120]
  sub rdx, rax
  lea rax, [rsp + 0x138]
  mov qword ptr [rsp + 0xa0], rcx
  mov qword ptr [rsp + 0x98], rax
  call fn_35f50
  jmp La638
La6c5:
  mov rcx, qword ptr [rsp + 0x70]
  lea rdx, [rip + str_42d23]
  call _Z7fprintfP6_iobufPKcz
  jmp L9bef
La6db:
  movsd xmm0, qword ptr [rip + var_553e8]
  jmp L9977
La6e8:
  movzx ecx, byte ptr [rsp + 0x268]
  mov byte ptr [rax], cl
  mov rcx, qword ptr [rsp + 0x260]
  mov rax, qword ptr [r15 + 0x248]
  jmp La35b
La706:
  lock add dword ptr [rbx + 8], 1
  mov rcx, qword ptr [r15 + 8]
  jmp L989f
La714:
  mov rcx, qword ptr [rsp + 0x268]
  mov r10, rdx
  mov qword ptr [rax], rcx
  movd ecx, xmm0
  mov r8, qword ptr [rdx + rcx - 8]
  mov qword ptr [rax + rcx - 8], r8
  lea r8, [rax + 8]
  and r8, 0xfffffffffffffff8
  sub rax, r8
  mov rcx, rax
  sub r10, rax
  movd eax, xmm0
  add eax, ecx
  mov ecx, eax
  and ecx, 0xfffffff8
  cmp ecx, 8
  jb La346
  and ecx, 0xfffffff8
  xor eax, eax
La75a:
  mov r9d, eax
  add eax, 8
  mov r11, qword ptr [r10 + r9]
  mov qword ptr [r8 + r9], r11
  cmp eax, ecx
  jb La75a
  jmp La346
La771:
  movzx r8d, word ptr [rdx + rcx - 2]
  mov word ptr [rax + rcx - 2], r8w
  mov rax, qword ptr [r15 + 0x248]
  movq xmm0, qword ptr [rsp + 0x260]
  jmp La356
La792:
  mov r8d, dword ptr [rsp + 0x268]
  mov dword ptr [rax], r8d
  mov r8d, dword ptr [rdx + rcx - 4]
  mov dword ptr [rax + rcx - 4], r8d
  mov rax, qword ptr [r15 + 0x248]
  movq xmm0, qword ptr [rsp + 0x260]
  jmp La356
La7bc:
  lea rcx, [rip + str_420be]  # 'basic_string::append'
  call _ZSt20__throw_length_errorPKc
La7c8:
  lea rcx, [rip + str_420be]  # 'basic_string::append'
  call _ZSt20__throw_length_errorPKc
  mov rcx, qword ptr [rsp + 0x98]
  mov rbx, rax
  call fn_368a0
  mov rcx, qword ptr [rsp + 0xa0]
  call fn_360e0
La7f1:
  mov rcx, qword ptr [rsp + 0xd0]
  call _ZNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEE10_M_disposeEv
La7fe:
  mov rcx, r15
  call fn_4a90
  mov rcx, rbx
  call _Unwind_Resume
La80e:
  mov rbx, rax
  jmp La7f1
  mov rbx, rax
  jmp La7fe
  jmp La80e
  .p2align 4

# ---- fn_a820  (1497 bytes)
fn_a820:
  push r15
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0xa8
  movups xmmword ptr [rsp + 0x90], xmm6
  mov rbp, qword ptr [rip + __imp_VirtualQuery]
  mov r12, qword ptr [rip + __imp_Sleep]
  mov r13d, 0x258
  nop 
La850:
  movzx eax, byte ptr [rip + var_c6120]
  test al, al
  jne Laaa8
  mov rax, qword ptr [rip + g_shared2_41350]
  test rax, rax
  jne Laaa8
  mov r14d, 0x10000
  lea rsi, [rsp + 0x60]
  movabs rdi, 0x101ffffffff
  jmp La8a4
  .byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr cs:[rax + rax]
La890:
  mov rax, qword ptr [rsp + 0x78]
  add rax, rbx
  cmp r14, rax
  jae Laad8
  mov r14, rax
La8a4:
  mov r8d, 0x30
  mov rdx, rsi
  mov rcx, r14
  call rbp
  test rax, rax
  je Laad8
  mov rax, qword ptr [rsp + 0x80]
  mov rbx, qword ptr [rsp + 0x60]
  and rax, rdi
  cmp rax, 0x1000
  jne La890
  cmp rbx, qword ptr [rsp + 0x68]
  jne La890
  xor r15d, r15d
  mov dword ptr [rsp + 0x48], 0
  mov word ptr [rsp + 0x46], r15w
  mov dword ptr [rsp + 0x4c], 0
  mov dword ptr [rsp + 0x50], 0
  mov dword ptr [rsp + 0x54], 0
  mov qword ptr [rsp + 0x58], 0
  cmp rbx, 0xffff
  jbe La890
  lea rax, [rbx + 2]
  cmp rbx, rax
  jae La890
  movabs rdx, 0x7fffffff0000
  cmp rdx, rax
  jb La890
  mov r11, qword ptr [rip + __imp_GetCurrentProcess]
  lea r15, [rsp + 0x58]
  mov qword ptr [rsp + 0x30], r11
  call r11
  mov qword ptr [rsp + 0x20], r15
  lea r8, [rsp + 0x46]
  mov rdx, rbx
  mov rcx, rax
  mov rax, qword ptr [rip + __imp_ReadProcessMemory]
  mov r9d, 2
  mov qword ptr [rsp + 0x38], rax
  call rax
  test eax, eax
  je La890
  cmp qword ptr [rsp + 0x58], 2
  mov r11, qword ptr [rsp + 0x30]
  jne La890
  cmp word ptr [rsp + 0x46], 0x5a4d
  jne La890
  lea rdx, [rbx + 0x3c]
  lea rax, [rbx + 0x40]
  mov qword ptr [rsp + 0x58], 0
  cmp rdx, rax
  jae La890
  movabs rcx, 0x7fffffff0000
  cmp rcx, rax
  jb La890
  mov qword ptr [rsp + 0x30], rdx
  call r11
  mov qword ptr [rsp + 0x20], r15
  mov rdx, qword ptr [rsp + 0x30]
  mov r9d, 4
  mov rcx, rax
  lea r8, [rsp + 0x48]
  mov rax, qword ptr [rsp + 0x38]
  call rax
  test eax, eax
  je La890
  cmp qword ptr [rsp + 0x58], 4
  jne La890
  movsxd rax, dword ptr [rsp + 0x48]
  lea edx, [rax - 1]
  cmp edx, 0xffe
  ja La890
  lea rdx, [rsp + 0x4c]
  lea rcx, [rax + rbx]
  mov r8d, 4
  call fn_24a00
  test al, al
  je La890
  cmp dword ptr [rsp + 0x4c], 0x4550
  jne La890
  mov eax, dword ptr [rsp + 0x48]
  lea rdx, [rsp + 0x50]
  mov r8d, 4
  lea rcx, [rbx + rax + 8]
  call fn_24a00
  test al, al
  je La890
  cmp dword ptr [rsp + 0x50], 0x6af783d4
  jne La890
  mov eax, dword ptr [rsp + 0x48]
  lea rdx, [rsp + 0x54]
  mov r8d, 4
  lea rcx, [rbx + rax + 0x50]
  call fn_24a00
  test al, al
  je La890
  cmp dword ptr [rsp + 0x54], 0xb06d000
  jne La890
  xchg qword ptr [rip + g_shared2_41350], rbx
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
Laaa8:
  movzx eax, byte ptr [rip + var_c6120]
  test al, al
  je Lab0d
Laab3:
  movups xmm6, xmmword ptr [rsp + 0x90]
  xor eax, eax
  add rsp, 0xa8
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  pop r15
  ret 
  .byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00  # nop dword ptr [rax]
Laad8:
  mov ebx, 0xa
  nop dword ptr [rax]
Laae0:
  movzx eax, byte ptr [rip + var_c6120]
  test al, al
  jne Laaf8
  mov ecx, 0x64
  call r12
  sub ebx, 1
  jne Laae0
Laaf8:
  sub r13d, 1
  jne La850
  movzx eax, byte ptr [rip + var_c6120]
  test al, al
  jne Laab3
Lab0d:
  mov rax, qword ptr [rip + g_shared2_41350]
  test rax, rax
  je Lad4b
  lea rcx, [rip + str_42ea3]  # 'game found, build matches'
  call vise_log
  call fn_2ee0
  test al, al
  jne Lace4
  call now_seconds
  movupd xmm6, xmm0
  call fn_3a70
  mov rdx, rax
  test rax, rax
  je Lad8b
  lea rcx, [rip + str_42f00]  # 'hooks not in yet, next try at the first play: %s'
  call vise_log
Lab5c:
  mov rbp, qword ptr [rip + __imp_WaitForSingleObject]
  mov rsi, qword ptr [rip + .refptr._CRT_MT]
  lea rdi, [rip + var_51360]
  movabs r12, 0x100000001
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
Lab80:
  mov rcx, qword ptr [rip + var_c6130]
  mov edx, 0xffffffff
  call rbp
  test eax, eax
  jne Laab3
  movzx eax, byte ptr [rip + var_c6120]
  test al, al
  jne Laab3
  mov eax, dword ptr [rsi]
  test eax, eax
  je Labbb
  mov rcx, rdi
  call __gthr_win32_mutex_lock
  test eax, eax
  jne Ladd7
Labbb:
  mov rbx, qword ptr [rip + var_51340]
  mov qword ptr [rip + var_51340], 0
  test rbx, rbx
  je Lacfd
  mov eax, dword ptr [rip + var_51334]
  cmp dword ptr [rbx + 0x44], eax
  jne Lacf5
  mov r13d, dword ptr [rsi]
  test r13d, r13d
  je Labf5
  mov rcx, rdi
  call __gthr_win32_mutex_unlock
Labf5:
  mov rcx, rbx
  call fn_8b30
  mov r10d, dword ptr [rsi]
  test r10d, r10d
  je Lac15
  mov rcx, rdi
  call __gthr_win32_mutex_lock
  test eax, eax
  jne Ladde
Lac15:
  mov eax, dword ptr [rip + var_51334]
  cmp dword ptr [rbx + 0x44], eax
  je Lad16
  mov r9d, dword ptr [rsi]
  test r9d, r9d
  je Lac34
  mov rcx, rdi
  call __gthr_win32_mutex_unlock
Lac34:
  mov rcx, qword ptr [rbx + 0x80]
  lea rax, [rbx + 0x90]
  cmp rcx, rax
  je Lac57
  mov rax, qword ptr [rbx + 0x90]
  lea rdx, [rax + 1]
  call _ZdlPvy
Lac57:
  mov rcx, qword ptr [rbx + 0x78]
  test rcx, rcx
  je Lac65
  call fn_4a90
Lac65:
  mov r13, qword ptr [rbx + 0x50]
  test r13, r13
  je Lac9d
  mov rax, qword ptr [r13 + 8]
  lea rdx, [r13 + 8]
  cmp rax, r12
  je Lad6a
  mov ecx, dword ptr [rsi]
  test ecx, ecx
  jne Lad5c
  mov eax, dword ptr [r13 + 8]
  lea edx, [rax - 1]
  mov dword ptr [r13 + 8], edx
Lac94:
  cmp eax, 1
  je Ladca
Lac9d:
  mov rcx, qword ptr [rbx + 0x20]
  lea rax, [rbx + 0x30]
  cmp rcx, rax
  je Lacb8
  mov rax, qword ptr [rbx + 0x30]
  lea rdx, [rax + rax + 2]
  call _ZdlPvy
Lacb8:
  mov rcx, qword ptr [rbx]
  lea rax, [rbx + 0x10]
  cmp rcx, rax
  je Lacd2
  mov rax, qword ptr [rbx + 0x10]
  lea rdx, [rax + rax + 2]
  call _ZdlPvy
Lacd2:
  mov edx, 0xf8
  mov rcx, rbx
  call _ZdlPvy
  jmp Lab80
Lace4:
  lea rcx, [rip + str_42ec0]  # 'the co-op mod is here, so the hooks wait for the first play'
  call vise_log
  jmp Lab5c
Lacf5:
  mov rcx, rbx
  call fn_4ee0
Lacfd:
  mov r11d, dword ptr [rsi]
  test r11d, r11d
  je Lab80
  mov rcx, rdi
  call __gthr_win32_mutex_unlock
  jmp Lab80
Lad16:
  mov rcx, qword ptr [rip + var_51338]
  mov qword ptr [rip + var_51338], rbx
  test rcx, rcx
  je Lad2e
  call fn_4ee0
Lad2e:
  mov r8d, dword ptr [rsi]
  test r8d, r8d
  je Lab80
  lea rcx, [rip + var_51360]
  call __gthr_win32_mutex_unlock
  jmp Lab80
Lad4b:
  lea rcx, [rip + str_42e70]  # 'this build of the game is not known: doing nothing'
  call vise_log
  jmp Laab3
Lad5c:
  mov eax, 0xffffffff
  lock xadd dword ptr [rdx], eax
  jmp Lac94
Lad6a:
  mov rax, qword ptr [r13]
  mov rcx, r13
  mov qword ptr [r13 + 8], 0
  call qword ptr [rax + 0x10]
  mov rax, qword ptr [r13]
  mov rcx, r13
  call qword ptr [rax + 0x18]
  jmp Lac9d
Lad8b:
  call now_seconds
  movsd xmm2, qword ptr [rip + var_553e8]
  mov r9d, dword ptr [rip + var_553e0]
  lea rcx, [rip + str_42f38]  # 'hooks ready ahead of time: %.1f ms, game paused %.2f ms, %d threads'
  movupd xmm1, xmm0
  subsd xmm1, xmm6
  mulsd xmm1, qword ptr [rip + num_42ff8]  # 1000
  movq r8, xmm2
  movq rdx, xmm1
  call vise_log
  jmp Lab5c
Ladca:
  mov rcx, r13
  call _ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
  jmp Lac9d
Ladd7:
  mov ecx, eax
  call _ZSt20__throw_system_errori
Ladde:
  mov ecx, eax
  call _ZSt20__throw_system_errori
  mov rsi, rax
  mov rcx, rbx
  call fn_4ee0
  mov rcx, rsi
  call _Unwind_Resume
  nop 

  .section ".text$_Z7fprintfP6_iobufPKcz","x"
  .linkonce discard
  .p2align 4

# ---- _Z7fprintfP6_iobufPKcz  (34 bytes)
  .globl _Z7fprintfP6_iobufPKcz
_Z7fprintfP6_iobufPKcz:
  sub rsp, 0x38
  mov qword ptr [rsp + 0x50], r8
  lea r8, [rsp + 0x50]
  mov qword ptr [rsp + 0x58], r9
  mov qword ptr [rsp + 0x28], r8
  call __mingw_vfprintf
  add rsp, 0x38
  ret 

  .section ".text$_Z8snprintfPcyPKcz","x"
  .linkonce discard
  .p2align 4

# ---- _Z8snprintfPcyPKcz  (29 bytes)
  .globl _Z8snprintfPcyPKcz
_Z8snprintfPcyPKcz:
  sub rsp, 0x38
  mov qword ptr [rsp + 0x58], r9
  lea r9, [rsp + 0x58]
  mov qword ptr [rsp + 0x28], r9
  call __mingw_vsnprintf
  add rsp, 0x38
  ret 

  .section ".text$_ZN12_GLOBAL__N_1L4initEv!1d2e0","x"
  .linkonce discard
  .p2align 4

# ---- fn_1d2e0  (168 bytes)
fn_1d2e0:
  push rdi
  push rsi
  push rbx
  sub rsp, 0x20
  mov rsi, rcx
  mov rcx, qword ptr [rcx + 0x48]
  test rcx, rcx
  je L1d2ff
  mov rdx, qword ptr [rsi + 0x58]
  sub rdx, rcx
  call _ZdlPvy
L1d2ff:
  mov rcx, qword ptr [rsi + 0x30]
  test rcx, rcx
  je L1d314
  mov rdx, qword ptr [rsi + 0x40]
  sub rdx, rcx
  call _ZdlPvy
L1d314:
  mov rcx, qword ptr [rsi + 0x18]
  test rcx, rcx
  je L1d329
  mov rdx, qword ptr [rsi + 0x28]
  sub rdx, rcx
  call _ZdlPvy
L1d329:
  mov rdi, qword ptr [rsi + 8]
  mov rbx, qword ptr [rsi]
  cmp rdi, rbx
  je L1d35d
  nop dword ptr [rax]
L1d338:
  mov rcx, qword ptr [rbx]
  lea rax, [rbx + 0x10]
  cmp rcx, rax
  je L1d351
  mov rax, qword ptr [rbx + 0x10]
  lea rdx, [rax + 1]
  call _ZdlPvy
L1d351:
  add rbx, 0x20
  cmp rdi, rbx
  jne L1d338
  mov rbx, qword ptr [rsi]
L1d35d:
  test rbx, rbx
  je L1d380
  mov rdx, qword ptr [rsi + 0x10]
  mov rcx, rbx
  sub rdx, rbx
  add rsp, 0x20
  pop rbx
  pop rsi
  pop rdi
  jmp _ZdlPvy
  .byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop dword ptr [rax + rax]
L1d380:
  add rsp, 0x20
  pop rbx
  pop rsi
  pop rdi
  ret 

  .section ".text$_ZN12_GLOBAL__N_1L4initEv!1d390","x"
  .linkonce discard
  .p2align 4

# ---- fn_1d390  (39 bytes)
fn_1d390:
  movss xmm1, dword ptr [rcx]
  movss xmm2, dword ptr [rcx + 4]
  movss xmm0, dword ptr [rcx + 8]
  mulss xmm2, xmm2
  mulss xmm1, xmm1
  mulss xmm0, xmm0
  addss xmm1, xmm2
  addss xmm0, xmm1
  sqrtss xmm0, xmm0
  ret 

  .section ".text$_ZN12_GLOBAL__N_1L4initEv!1d3c0","x"
  .linkonce discard
  .p2align 4

# ---- fn_1d3c0  (121 bytes)
fn_1d3c0:
  movdqu xmm0, xmmword ptr [rdx]
  movdqu xmm1, xmmword ptr [r8]
  movups xmm3, xmm0
  movups xmm4, xmm0
  movups xmm2, xmm1
  shufps xmm3, xmm0, 0xff
  mulps xmm3, xmm1
  shufps xmm2, xmm1, 0x1b
  shufps xmm4, xmm0, 0
  mulps xmm4, xmm2
  mov rax, rcx
  movups xmm2, xmm3
  addps xmm2, xmm4
  subps xmm3, xmm4
  movups xmm4, xmm0
  shufps xmm4, xmm0, 0x55
  shufps xmm0, xmm0, 0xaa
  shufps xmm2, xmm3, 0xd8
  movups xmm3, xmm1
  shufps xmm2, xmm2, 0xd8
  shufps xmm3, xmm1, 0x4e
  mulps xmm4, xmm3
  shufps xmm1, xmm1, 0xb1
  movups xmm3, xmm2
  mulps xmm0, xmm1
  addps xmm3, xmm4
  subps xmm2, xmm4
  shufps xmm3, xmm2, 0xe4
  movups xmm1, xmm3
  addps xmm3, xmm0
  subps xmm1, xmm0
  shufps xmm1, xmm3, 0x9c
  movups xmm0, xmm1
  shufps xmm0, xmm1, 0x78
  movups xmmword ptr [rcx], xmm0
  ret 

  .section ".text$_ZN12_GLOBAL__N_1L4initEv!1d440","x"
  .linkonce discard
  .p2align 4

# ---- fn_1d440  (524 bytes)
fn_1d440:
  sub rsp, 0x98
  movups xmmword ptr [rsp], xmm6
  movups xmmword ptr [rsp + 0x10], xmm7
  movups xmmword ptr [rsp + 0x20], xmm8
  movups xmmword ptr [rsp + 0x30], xmm9
  movups xmmword ptr [rsp + 0x40], xmm10
  movups xmmword ptr [rsp + 0x50], xmm11
  movups xmmword ptr [rsp + 0x60], xmm12
  movups xmmword ptr [rsp + 0x70], xmm13
  movups xmmword ptr [rsp + 0x80], xmm14
  pxor xmm2, xmm2
  movss xmm0, dword ptr [rip + num_43020]  # -0
  movss xmm12, dword ptr [r8]
  movss xmm9, dword ptr [r8 + 8]
  movss xmm10, dword ptr [r8 + 4]
  movups xmm6, xmm12
  movups xmm5, xmm10
  movups xmm14, xmm10
  mov rax, rcx
  mov rcx, qword ptr [rdx]
  mov rdx, qword ptr [rdx + 8]
  movd xmm13, ecx
  movd xmm11, edx
  shr rdx, 0x20
  movd xmm1, edx
  movups xmm4, xmm13
  shr rcx, 0x20
  movups xmm7, xmm13
  mulss xmm4, xmm2
  movd xmm3, ecx
  xorps xmm7, xmm0
  mulss xmm6, xmm1
  movups xmm8, xmm3
  mulss xmm5, xmm1
  xorps xmm8, xmm0
  xorps xmm0, xmm11
  mulss xmm14, xmm13
  addss xmm6, xmm4
  movups xmm4, xmm9
  mulss xmm4, xmm3
  addss xmm6, xmm4
  movups xmm4, xmm10
  mulss xmm4, xmm11
  mulss xmm10, xmm3
  subss xmm6, xmm4
  movups xmm4, xmm9
  mulss xmm4, xmm13
  subss xmm5, xmm4
  movups xmm4, xmm3
  mulss xmm4, xmm2
  addss xmm5, xmm4
  movups xmm4, xmm12
  mulss xmm4, xmm11
  addss xmm5, xmm4
  movups xmm4, xmm9
  mulss xmm4, xmm1
  mulss xmm9, xmm11
  addss xmm4, xmm14
  movups xmm14, xmm12
  mulss xmm14, xmm3
  movups xmm3, xmm7
  mulss xmm12, xmm13
  movups xmm13, xmmword ptr [rsp + 0x70]
  subss xmm4, xmm14
  movups xmm14, xmm11
  movups xmm11, xmmword ptr [rsp + 0x50]
  mulss xmm14, xmm2
  mulss xmm2, xmm1
  addss xmm4, xmm14
  movups xmm14, xmmword ptr [rsp + 0x80]
  subss xmm2, xmm12
  movups xmm12, xmmword ptr [rsp + 0x60]
  subss xmm2, xmm10
  movups xmm10, xmmword ptr [rsp + 0x40]
  subss xmm2, xmm9
  movups xmm9, xmm1
  mulss xmm9, xmm6
  mulss xmm3, xmm2
  addss xmm3, xmm9
  movups xmm9, xmm0
  mulss xmm9, xmm5
  addss xmm3, xmm9
  movups xmm9, xmm8
  mulss xmm9, xmm4
  subss xmm3, xmm9
  movups xmm9, xmm0
  mulss xmm9, xmm6
  mulss xmm0, xmm2
  movss dword ptr [rax], xmm3
  movups xmm3, xmm8
  mulss xmm3, xmm2
  mulss xmm8, xmm6
  movups xmm6, xmmword ptr [rsp]
  subss xmm3, xmm9
  movups xmm9, xmm1
  mulss xmm9, xmm5
  addss xmm0, xmm8
  movups xmm8, xmmword ptr [rsp + 0x20]
  mulss xmm1, xmm4
  addss xmm3, xmm9
  movups xmm9, xmm7
  mulss xmm7, xmm5
  mulss xmm9, xmm4
  subss xmm0, xmm7
  movups xmm7, xmmword ptr [rsp + 0x10]
  addss xmm3, xmm9
  movups xmm9, xmmword ptr [rsp + 0x30]
  addss xmm0, xmm1
  movss dword ptr [rax + 4], xmm3
  movss dword ptr [rax + 8], xmm0
  add rsp, 0x98
  ret 

  .section ".text$_ZN12_GLOBAL__N_1L4initEv!1d650","x"
  .linkonce discard
  .p2align 4

# ---- fn_1d650  (168 bytes)
fn_1d650:
  push rdi
  push rsi
  push rbx
  sub rsp, 0x20
  mov rsi, rcx
  mov rcx, qword ptr [rcx + 0x60]
  test rcx, rcx
  je L1d66f
  mov rdx, qword ptr [rsi + 0x70]
  sub rdx, rcx
  call _ZdlPvy
L1d66f:
  mov rcx, qword ptr [rsi + 0x48]
  test rcx, rcx
  je L1d684
  mov rdx, qword ptr [rsi + 0x58]
  sub rdx, rcx
  call _ZdlPvy
L1d684:
  mov rdi, qword ptr [rsi + 0x38]
  mov rbx, qword ptr [rsi + 0x30]
  cmp rdi, rbx
  je L1d6be
  .byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00  # nop dword ptr [rax]
L1d698:
  mov rcx, qword ptr [rbx]
  lea rax, [rbx + 0x10]
  cmp rcx, rax
  je L1d6b1
  mov rax, qword ptr [rbx + 0x10]
  lea rdx, [rax + 1]
  call _ZdlPvy
L1d6b1:
  add rbx, 0x20
  cmp rdi, rbx
  jne L1d698
  mov rbx, qword ptr [rsi + 0x30]
L1d6be:
  test rbx, rbx
  je L1d6d2
  mov rdx, qword ptr [rsi + 0x40]
  mov rcx, rbx
  sub rdx, rbx
  call _ZdlPvy
L1d6d2:
  mov rcx, qword ptr [rsi + 0x18]
  test rcx, rcx
  je L1d6f0
  mov rdx, qword ptr [rsi + 0x28]
  sub rdx, rcx
  add rsp, 0x20
  pop rbx
  pop rsi
  pop rdi
  jmp _ZdlPvy
  .byte 0x66,0x90  # nop 
L1d6f0:
  add rsp, 0x20
  pop rbx
  pop rsi
  pop rdi
  ret 

  .section ".text$_ZN12_GLOBAL__N_1L4initEv!1d700","x"
  .linkonce discard
  .p2align 4

# ---- fn_1d700  (91 bytes)
fn_1d700:
  movdqu xmm4, xmmword ptr [rdx]
  movss xmm3, dword ptr [rdx + 4]
  movss xmm2, dword ptr [rdx + 8]
  movss xmm1, dword ptr [rdx + 0xc]
  mulss xmm3, xmm3
  movups xmm0, xmm4
  mulss xmm0, xmm4
  mulss xmm2, xmm2
  mov rax, rcx
  mulss xmm1, xmm1
  addss xmm0, xmm3
  addss xmm0, xmm2
  addss xmm0, xmm1
  sqrtss xmm0, xmm0
  comiss xmm0, dword ptr [rip + num_43010]  # 1e-06
  jbe L1d750
  shufps xmm0, xmm0, 0
  divps xmm4, xmm0
  movups xmmword ptr [rax], xmm4
  ret 
  nop dword ptr [rax]
L1d750:
  movups xmm4, xmmword ptr [rip + num_43030]  # 0
  movups xmmword ptr [rax], xmm4
  ret 

  .section ".text$_ZN12_GLOBAL__N_1L4initEv!1d760","x"
  .linkonce discard
  .p2align 4

# ---- fn_1d760  (277 bytes)
fn_1d760:
  sub rsp, 0x18
  movups xmmword ptr [rsp], xmm6
  movdqu xmm4, xmmword ptr [rdx]
  movdqu xmm2, xmmword ptr [r8]
  movups xmm0, xmm4
  movups xmm1, xmm4
  movups xmm6, xmm2
  shufps xmm6, xmm2, 0x55
  mulss xmm0, xmm2
  shufps xmm1, xmm4, 0x55
  mulss xmm1, xmm6
  movups xmm6, xmm2
  movups xmm5, xmm3
  mov rax, rcx
  unpckhps xmm6, xmm2
  shufps xmm5, xmm5, 0
  addss xmm0, xmm1
  movups xmm1, xmm4
  unpckhps xmm1, xmm4
  mulss xmm1, xmm6
  movups xmm6, xmm2
  shufps xmm6, xmm2, 0xff
  addss xmm0, xmm1
  movups xmm1, xmm4
  shufps xmm1, xmm4, 0xff
  mulss xmm1, xmm6
  addss xmm0, xmm1
  pxor xmm1, xmm1
  comiss xmm1, xmm0
  ja L1d860
  movss xmm1, dword ptr [rip + num_4303c]  # 1
  movups xmm0, xmm1
L1d7da:
  subss xmm1, xmm3
  mulps xmm5, xmm2
  mulss xmm0, xmm1
  shufps xmm0, xmm0, 0
  mulps xmm0, xmm4
  addps xmm0, xmm5
  movups xmm4, xmm0
  movups xmm1, xmm0
  movups xmm3, xmm0
  mulss xmm1, xmm0
  shufps xmm4, xmm0, 0x55
  unpckhps xmm3, xmm0
  movups xmm2, xmm0
  mulss xmm4, xmm4
  shufps xmm2, xmm0, 0xff
  mulss xmm3, xmm3
  mulss xmm2, xmm2
  addss xmm1, xmm4
  addss xmm1, xmm3
  addss xmm1, xmm2
  sqrtss xmm1, xmm1
  comiss xmm1, dword ptr [rip + num_43010]  # 1e-06
  jbe L1d848
  shufps xmm1, xmm1, 0
  divps xmm0, xmm1
  movups xmm6, xmmword ptr [rsp]
  movups xmmword ptr [rax], xmm0
  add rsp, 0x18
  ret 
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L1d848:
  movups xmm0, xmmword ptr [rip + num_43030]  # 0
  movups xmm6, xmmword ptr [rsp]
  movups xmmword ptr [rax], xmm0
  add rsp, 0x18
  ret 
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L1d860:
  movss xmm0, dword ptr [rip + num_43164]  # -1
  movss xmm1, dword ptr [rip + num_4303c]  # 1
  jmp L1d7da

  .section ".text$_ZN12_GLOBAL__N_1L4initEv!1d880","x"
  .linkonce discard
  .p2align 4

# ---- fn_1d880  (2871 bytes)
fn_1d880:
  push r15
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x1d8
  movups xmmword ptr [rsp + 0x1a0], xmm6
  movups xmmword ptr [rsp + 0x1b0], xmm7
  movups xmmword ptr [rsp + 0x1c0], xmm8
  mov qword ptr [rsp + 0x228], rdx
  mov rax, rdx
  mov rbp, r8
  lea rdi, [rsp + 0x228]
  lea rdx, [rsp + 0x88]
  movq xmm0, rdi
  mov rbx, r9
  mov qword ptr [rsp + 0x220], rcx
  movq xmm4, rdx
  lea rsi, [rsp + 0x220]
  mov qword ptr [rsp + 0x88], 0
  punpcklqdq xmm0, xmm4
  mov qword ptr [rsp + 0xa0], rsi
  movups xmmword ptr [rsp + 0x90], xmm0
  pxor xmm0, xmm0
  mov qword ptr [rsp + 0x120], 0x41f00000
  mov qword ptr [rsp + 0x128], 0
  mov dword ptr [rsp + 0x130], 0
  movups xmmword ptr [rsp + 0x138], xmm0
  movups xmmword ptr [rsp + 0x148], xmm0
  movups xmmword ptr [rsp + 0x158], xmm0
  movups xmmword ptr [rsp + 0x168], xmm0
  movups xmmword ptr [rsp + 0x178], xmm0
  movups xmmword ptr [rsp + 0x188], xmm0
  cmp rax, 3
  ja L1da50
L1d968:
  mov qword ptr [rsp + 0x20], 0x10
  mov r8, qword ptr [rbx + 8]
  lea r9, [rip + str_4247b]  # 'not an EWAN file'
  xor edx, edx
  mov rcx, rbx
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEyyPKcy
L1d986:
  xor r12d, r12d
L1d989:
  mov rcx, qword ptr [rsp + 0x168]
  test rcx, rcx
  je L1d9a6
  mov rdx, qword ptr [rsp + 0x178]
  sub rdx, rcx
  call _ZdlPvy
L1d9a6:
  mov r13, qword ptr [rsp + 0x150]
  mov rbp, qword ptr [rsp + 0x158]
  mov rbx, r13
  cmp rbp, r13
  je L1d9e2
  .byte 0x66,0x90  # nop 
L1d9c0:
  mov rcx, qword ptr [rbx]
  lea rax, [rbx + 0x10]
  cmp rcx, rax
  je L1d9d9
  mov rax, qword ptr [rbx + 0x10]
  lea rdx, [rax + 1]
  call _ZdlPvy
L1d9d9:
  add rbx, 0x20
  cmp rbp, rbx
  jne L1d9c0
L1d9e2:
  test r13, r13
  je L1d9fa
  mov rdx, qword ptr [rsp + 0x160]
  mov rcx, r13
  sub rdx, r13
  call _ZdlPvy
L1d9fa:
  mov rcx, qword ptr [rsp + 0x138]
  test rcx, rcx
  je L1da18
  mov rdx, qword ptr [rsp + 0x148]
  sub rdx, rcx
  call _ZdlPvy
  nop 
L1da18:
  movups xmm6, xmmword ptr [rsp + 0x1a0]
  movups xmm7, xmmword ptr [rsp + 0x1b0]
  mov eax, r12d
  movups xmm8, xmmword ptr [rsp + 0x1c0]
  add rsp, 0x1d8
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  pop r15
  ret 
  .byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop dword ptr [rax + rax]
L1da50:
  mov rdx, rcx
  mov ecx, dword ptr [rcx]
  mov qword ptr [rsp + 0x88], 4
  cmp ecx, 0x4e415745
  jne L1d968
  lea rcx, [rax - 4]
  cmp rcx, 3
  ja L1dab0
L1da77:
  lea rdx, [rip + str_4248c]  # 'header cut short'
  mov rcx, rbx
  call fn_1ff0
L1da86:
  mov r14, qword ptr [rsp + 0x180]
  mov rdx, qword ptr [rsp + 0x190]
  sub rdx, r14
L1da99:
  test r14, r14
  je L1d986
  mov rcx, r14
  call _ZdlPvy
  jmp L1d986
  nop 
L1dab0:
  lea rcx, [rax - 8]
  mov r15d, dword ptr [rdx + 4]
  mov qword ptr [rsp + 0x88], 8
  cmp rcx, 3
  jbe L1da77
  mov r14d, dword ptr [rdx + 8]
  sub rax, 0xc
  mov qword ptr [rsp + 0x88], 0xc
  mov dword ptr [rsp + 0x120], r14d
  cmp rax, 3
  jbe L1da77
  mov esi, dword ptr [rdx + 0xc]
  lea r13, [rsp + 0x90]
  lea rdx, [rsp + 0x12c]
  mov r8d, 4
  mov qword ptr [rsp + 0x88], 0x10
  mov rcx, r13
  mov dword ptr [rsp + 0x128], esi
  call fn_3e960
  test al, al
  je L1da77
  lea rdx, [rsp + 0x130]
  mov r8d, 4
  mov rcx, r13
  call fn_3e960
  mov r12d, eax
  test al, al
  je L1da77
  cmp r15d, 1
  jne L1db8c
  movss xmm7, dword ptr [rip + num_4303c]  # 1
  movd xmm0, r14d
  comiss xmm0, xmm7
  jb L1db78
  movss xmm1, dword ptr [rip + num_43088]  # 240
  comiss xmm1, xmm0
  jb L1db78
  lea eax, [rsi - 1]
  cmp eax, 0x4e1f
  jbe L1dba0
L1db78:
  lea rdx, [rip + str_424ad]  # 'header out of range'
  mov rcx, rbx
  call fn_1ff0
  jmp L1da86
L1db8c:
  lea rdx, [rip + str_4249d]  # 'unknown version'
  mov rcx, rbx
  call fn_1ff0
  jmp L1da86
L1dba0:
  mov edx, dword ptr [rsp + 0x12c]
  lea eax, [rdx - 1]
  cmp eax, 0x7f
  ja L1db78
  mov r8d, dword ptr [rsp + 0x130]
  cmp r8d, 7
  ja L1db78
  mov eax, esi
  xor ecx, ecx
  imul rax, rax, 0x1c
  add rax, 0x24
  imul rax, rdx
  and r8b, 2
  je L1dbdb
  imul rdx, rdx, 0xc
  lea rcx, [rdx + 4]
L1dbdb:
  lea rax, [rcx + rax + 0x18]
  cmp qword ptr [rsp + 0x228], rax
  jne L1e08a
  lea rax, [rsp + 0x84]
  xor r14d, r14d
  lea r15, [rsp + 0xb0]
  mov qword ptr [rsp + 0x30], rax
  lea rax, [rsp + 0xf0]
  mov qword ptr [rsp + 0x38], rax
  lea rax, [rsp + 0x138]
  mov qword ptr [rsp + 0x40], rax
  lea rax, [rsp + 0xe0]
  mov qword ptr [rsp + 0x48], rax
L1dc2d:
  mov rdx, qword ptr [rsp + 0x30]
  mov rcx, r13
  mov r8d, 4
  mov dword ptr [rsp + 0x84], 0
  mov qword ptr [rsp + 0xf0], 0
  mov qword ptr [rsp + 0xf8], 0
  mov qword ptr [rsp + 0x100], 0
  mov qword ptr [rsp + 0x108], 0
  mov byte ptr [rsp + 0x110], 0
  call fn_3e960
  mov rdx, qword ptr [rsp + 0x38]
  mov r8d, 0x20
  mov rcx, r13
  call fn_3e960
  mov r8, qword ptr [rsp + 0x140]
  mov rdx, qword ptr [rsp + 0x138]
  mov rcx, r8
  sub rcx, rdx
  sar rcx, 4
  test rcx, rcx
  jle L1e018
  shl rcx, 4
  mov eax, dword ptr [rsp + 0x84]
  add rcx, rdx
  jmp L1dcf1
L1dcc9:
  cmp eax, dword ptr [rdx + 4]
  je L1e081
  cmp eax, dword ptr [rdx + 8]
  je L1e078
  cmp eax, dword ptr [rdx + 0xc]
  je L1e06f
  add rdx, 0x10
  cmp rdx, rcx
  je L1e018
L1dcf1:
  cmp dword ptr [rdx], eax
  jne L1dcc9
L1dcf5:
  cmp r8, rdx
  jne L1e0b6
L1dcfe:
  cmp qword ptr [rsp + 0x148], rdx
  je L1e004
  mov eax, dword ptr [rsp + 0x84]
  add rdx, 4
  mov dword ptr [rdx - 4], eax
  mov qword ptr [rsp + 0x140], rdx
L1dd22:
  mov rdx, qword ptr [rsp + 0x38]
  mov rcx, r15
  call fn_2910
  mov rax, qword ptr [rsp + 0xb0]
  mov rdx, qword ptr [rsp + 0xb8]
  lea r8, [rax + rdx]
  cmp rax, r8
  je L1dfc9
L1dd4c:
  movzx edx, byte ptr [rax]
  lea ecx, [rdx - 0x41]
  cmp cl, 0x19
  ja L1dd5c
  add edx, 0x20
  mov byte ptr [rax], dl
L1dd5c:
  add rax, 1
  cmp r8, rax
  jne L1dd4c
  mov rax, qword ptr [rsp + 0x48]
  mov rdx, qword ptr [rsp + 0xb8]
  lea r8, [rsp + 0xc0]
  mov qword ptr [rsp + 0xd0], rax
  mov r9, rax
  mov rcx, rdx
  mov rax, qword ptr [rsp + 0xb0]
  cmp rax, r8
  je L1dfec
L1dd99:
  mov qword ptr [rsp + 0xd0], rax
  mov rax, qword ptr [rsp + 0xc0]
  mov qword ptr [rsp + 0xe0], rax
L1ddb1:
  lea rsi, [rsp + 0xd0]
  mov qword ptr [rsp + 0xd8], rdx
  lea rcx, [rsp + 0x150]
  mov rdx, rsi
  mov qword ptr [rsp + 0xb0], r8
  mov qword ptr [rsp + 0xb8], 0
  mov byte ptr [rsp + 0xc0], 0
  call fn_5a30
  mov rcx, rsi
  add r14d, 1
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  mov rcx, r15
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  mov eax, dword ptr [rsp + 0x12c]
  cmp r14d, eax
  jb L1dc2d
  mov edx, eax
  lea rcx, [rsp + 0x168]
  call fn_349c0
  test byte ptr [rsp + 0x130], 2
  jne L1e0ca
L1de2e:
  mov edx, dword ptr [rsp + 0x12c]
  mov eax, dword ptr [rsp + 0x128]
  movabs r9, 0x6db6db6db6db6db7
  mov r8, qword ptr [rsp + 0x188]
  imul rax, rdx
  mov rdx, qword ptr [rsp + 0x180]
  mov rcx, r8
  sub rcx, rdx
  sar rcx, 2
  imul rcx, r9
  cmp rcx, rax
  jb L1e09e
  cmp rax, rcx
  jae L1de8a
  imul rax, rax, 0x1c
  add rax, rdx
  cmp r8, rax
  je L1de8a
  mov qword ptr [rsp + 0x188], rax
L1de8a:
  mov r14, qword ptr [rsp + 0x180]
  movss xmm6, dword ptr [rip + num_43070]  # 3.40282e+38
  movss xmm7, dword ptr [rip + num_43060]  # nan
  movdqu xmm8, xmmword ptr [rsp + 0x180]
  mov rsi, r14
  movhlps xmm5, xmm8
  movq rdi, xmm5
L1deb8:
  mov r15, rsi
  cmp rsi, rdi
  je L1e20a
  mov r8d, 0x10
  mov rdx, rsi
  mov rcx, r13
  call fn_3e960
  lea rdx, [rsi + 0x10]
  mov r8d, 0xc
  mov rcx, r13
  call fn_3e960
  movss xmm0, dword ptr [rsi]
  movss xmm3, dword ptr [rsi + 4]
  movss xmm2, dword ptr [rsi + 8]
  movss xmm1, dword ptr [rsi + 0xc]
  mulss xmm0, xmm0
  mulss xmm3, xmm3
  mulss xmm2, xmm2
  mulss xmm1, xmm1
  addss xmm0, xmm3
  addss xmm0, xmm2
  addss xmm0, xmm1
  movups xmm1, xmm0
  andps xmm1, xmm7
  ucomiss xmm6, xmm1
  jb L1e1eb
  movss xmm5, dword ptr [rip + num_43140]  # 0.25
  comiss xmm5, xmm0
  ja L1e1eb
  comiss xmm0, dword ptr [rip + num_43098]  # 4
  ja L1e1eb
  movss xmm0, dword ptr [rsi + 0x10]
  andps xmm0, xmm7
  ucomiss xmm6, xmm0
  jb L1e1eb
  movss xmm0, dword ptr [rsi + 0x14]
  andps xmm0, xmm7
  ucomiss xmm6, xmm0
  jb L1e1eb
  movss xmm0, dword ptr [rsi + 0x18]
  andps xmm0, xmm7
  ucomiss xmm6, xmm0
  jb L1e1eb
  mov rax, qword ptr [rsi + 0x10]
  lea rcx, [rsp + 0x70]
  add rsi, 0x1c
  mov qword ptr [rsp + 0x70], rax
  mov eax, dword ptr [rsi - 4]
  mov dword ptr [rsp + 0x78], eax
  call fn_1d390
  comiss xmm0, dword ptr [rip + num_4309c]  # 100
  ja L1e1eb
  movdqu xmm3, xmmword ptr [r15]
  lea rcx, [rsp + 0x60]
  lea rdx, [rsp + 0x50]
  movups xmmword ptr [rsp + 0x50], xmm3
  call fn_1d700
  movdqu xmm5, xmmword ptr [rsp + 0x60]
  movups xmmword ptr [r15], xmm5
  jmp L1deb8
L1dfc9:
  lea r9, [rsp + 0xe0]
  lea r8, [rsp + 0xc0]
  mov qword ptr [rsp + 0xd0], r9
  cmp rax, r8
  jne L1dd99
  xor ecx, ecx
L1dfec:
  add ecx, 1
  mov rdi, r9
  mov rsi, r8
  mov rdx, qword ptr [rsp + 0xb8]
  rep movsb byte ptr [rdi], byte ptr [rsi]
  jmp L1ddb1
L1e004:
  mov r8, qword ptr [rsp + 0x30]
  mov rcx, qword ptr [rsp + 0x40]
  call fn_365b0
  jmp L1dd22
L1e018:
  mov rax, r8
  sub rax, rdx
  cmp rax, 8
  je L1e05a
  cmp rax, 0xc
  je L1e047
  cmp rax, 4
  jne L1e03f
L1e030:
  mov eax, dword ptr [rsp + 0x84]
  cmp dword ptr [rdx], eax
  je L1dcf5
L1e03f:
  mov rdx, r8
  jmp L1dcfe
L1e047:
  mov eax, dword ptr [rsp + 0x84]
  cmp dword ptr [rdx], eax
  je L1dcf5
  add rdx, 4
L1e05a:
  mov eax, dword ptr [rsp + 0x84]
  cmp dword ptr [rdx], eax
  je L1dcf5
  add rdx, 4
  jmp L1e030
L1e06f:
  add rdx, 0xc
  jmp L1dcf5
L1e078:
  add rdx, 8
  jmp L1dcf5
L1e081:
  add rdx, 4
  jmp L1dcf5
L1e08a:
  lea rdx, [rip + str_424c8]  # 'file size does not match its header'
  mov rcx, rbx
  call fn_1ff0
  jmp L1da86
L1e09e:
  sub rax, rcx
  lea rcx, [rsp + 0x180]
  mov rdx, rax
  call fn_34a40
  jmp L1de8a
L1e0b6:
  lea rdx, [rip + str_424ec]  # 'a bone is listed twice'
  mov rcx, rbx
  call fn_1ff0
  jmp L1da86
L1e0ca:
  lea rdx, [rsp + 0x124]
  mov r8d, 4
  mov rcx, r13
  call fn_3e960
  movss xmm0, dword ptr [rsp + 0x124]
  comiss xmm0, dword ptr [rip + num_4308c]  # 0.05
  jbe L1e375
  movss xmm1, dword ptr [rip + num_43090]  # 20
  comiss xmm1, xmm0
  jbe L1e375
  mov r15, qword ptr [rsp + 0x170]
  mov rsi, qword ptr [rsp + 0x168]
  lea r14, [rsp + 0x70]
  movss xmm6, dword ptr [rip + num_43060]  # nan
  movss xmm8, dword ptr [rip + num_43070]  # 3.40282e+38
L1e12d:
  cmp rsi, r15
  je L1de2e
  mov r8d, 0xc
  mov rdx, rsi
  mov rcx, r13
  call fn_3e960
  mov rax, qword ptr [rsi]
  mov rcx, r14
  mov qword ptr [rsp + 0x70], rax
  mov eax, dword ptr [rsi + 8]
  mov dword ptr [rsp + 0x78], eax
  call fn_1d390
  movq xmm2, qword ptr [rsi]
  movss xmm3, dword ptr [rsi + 8]
  movups xmm1, xmm0
  movups xmm0, xmm2
  andps xmm0, xmm6
  ucomiss xmm8, xmm0
  jb L1e361
  movups xmm5, xmm2
  shufps xmm5, xmm5, 0xe5
  movups xmm0, xmm5
  andps xmm0, xmm6
  ucomiss xmm8, xmm0
  jb L1e361
  movups xmm0, xmm3
  andps xmm0, xmm6
  ucomiss xmm8, xmm0
  jb L1e361
  comiss xmm1, dword ptr [rip + num_43094]  # 0.0001
  jbe L1e355
  movups xmm0, xmm1
  subss xmm0, xmm7
  andps xmm0, xmm6
  comiss xmm0, dword ptr [rip + num_4308c]  # 0.05
  ja L1e361
  movups xmm0, xmm7
  divss xmm0, xmm1
  movups xmm1, xmm0
  shufps xmm1, xmm1, 0xe0
  mulss xmm0, xmm3
  mulps xmm1, xmm2
L1e1da:
  movlps qword ptr [rsi], xmm1
  add rsi, 0xc
  movss dword ptr [rsi - 4], xmm0
  jmp L1e12d
L1e1eb:
  lea rdx, [rip + str_42548]  # 'a key has a bad rotation or place'
  mov rcx, rbx
  call fn_1ff0
  mov rdx, qword ptr [rsp + 0x190]
  sub rdx, r14
  jmp L1da99
L1e20a:
  mov rcx, qword ptr [rbp + 0x18]
  pxor xmm0, xmm0
  xor r8d, r8d
  mov rdx, qword ptr [rbp + 0x28]
  mov rax, qword ptr [rsp + 0x120]
  movdqu xmm2, xmmword ptr [rsp + 0x138]
  movups xmmword ptr [rsp + 0x138], xmm0
  mov qword ptr [rbp], rax
  mov rax, qword ptr [rsp + 0x128]
  movups xmmword ptr [rbp + 0x18], xmm2
  mov qword ptr [rbp + 8], rax
  mov eax, dword ptr [rsp + 0x130]
  mov dword ptr [rbp + 0x10], eax
  mov rax, qword ptr [rsp + 0x148]
  mov qword ptr [rsp + 0x148], r8
  mov qword ptr [rbp + 0x28], rax
  test rcx, rcx
  je L1e271
  sub rdx, rcx
  call _ZdlPvy
L1e271:
  mov rsi, qword ptr [rbp + 0x30]
  pxor xmm0, xmm0
  xor edx, edx
  mov r14, qword ptr [rbp + 0x38]
  movdqu xmm3, xmmword ptr [rsp + 0x150]
  mov r13, qword ptr [rbp + 0x40]
  movups xmmword ptr [rsp + 0x150], xmm0
  mov rax, qword ptr [rsp + 0x160]
  mov rbx, rsi
  mov qword ptr [rsp + 0x160], rdx
  movups xmmword ptr [rbp + 0x30], xmm3
  mov qword ptr [rbp + 0x40], rax
  jmp L1e2ce
L1e2b1:
  mov rcx, qword ptr [rbx]
  lea rax, [rbx + 0x10]
  cmp rcx, rax
  je L1e2ca
  mov rax, qword ptr [rbx + 0x10]
  lea rdx, [rax + 1]
  call _ZdlPvy
L1e2ca:
  add rbx, 0x20
L1e2ce:
  cmp r14, rbx
  jne L1e2b1
  test rsi, rsi
  je L1e2e6
  mov rdx, r13
  mov rcx, rsi
  sub rdx, rsi
  call _ZdlPvy
L1e2e6:
  mov rax, qword ptr [rsp + 0x178]
  mov rcx, qword ptr [rbp + 0x48]
  movdqu xmm5, xmmword ptr [rsp + 0x168]
  mov rdx, qword ptr [rbp + 0x58]
  mov qword ptr [rbp + 0x58], rax
  xor eax, eax
  mov qword ptr [rsp + 0x168], rax
  mov qword ptr [rsp + 0x178], rax
  movups xmmword ptr [rbp + 0x48], xmm5
  test rcx, rcx
  je L1e326
  sub rdx, rcx
  call _ZdlPvy
L1e326:
  mov rcx, qword ptr [rbp + 0x60]
  mov rdx, qword ptr [rbp + 0x70]
  movups xmmword ptr [rbp + 0x60], xmm8
  mov rax, qword ptr [rsp + 0x190]
  mov qword ptr [rbp + 0x70], rax
  test rcx, rcx
  je L1d989
  sub rdx, rcx
  call _ZdlPvy
  jmp L1d989
L1e355:
  xorps xmm1, xmm1
  pxor xmm0, xmm0
  jmp L1e1da
L1e361:
  lea rdx, [rip + str_42527]  # 'rest_dir is not a unit vector'
  mov rcx, rbx
  call fn_1ff0
  jmp L1da86
L1e375:
  lea rdx, [rip + str_42508]  # 'source_hip_height out of range'
  mov rcx, rbx
  call fn_1ff0
  jmp L1da86
  mov rbx, rax
  jmp L1e3a1
  mov rcx, rsi
  mov rbx, rax
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  mov rcx, r15
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
L1e3a1:
  lea rcx, [rsp + 0x120]
  call fn_1d650
  mov rcx, rbx
  call _Unwind_Resume
  nop 

  .section ".text$_ZN12_GLOBAL__N_1L4initEv!1e3c0","x"
  .linkonce discard
  .p2align 4

# ---- fn_1e3c0  (1526 bytes)
fn_1e3c0:
  push r15
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0xb8
  mov eax, 7
  mov r8, qword ptr [rdx + 8]
  cmp r8, rax
  cmova r8, rax
  mov rsi, rdx
  mov rdx, qword ptr [rdx]
  lea rbp, [rsp + 0x30]
  mov rbx, rcx
  lea rdi, [rsp + 0x40]
  mov rcx, rbp
  add r8, rdx
  mov qword ptr [rsp + 0x30], rdi
  call fn_20c0
  mov rax, qword ptr [rsi + 8]
  cmp rax, 7
  jbe L1e4a0
  mov rdx, qword ptr [rsi]
  lea r13, [rsp + 0x50]
  lea r12, [rsp + 0x60]
  mov qword ptr [rsp + 0x50], r12
  lea rcx, [rdx + 7]
  lea r8, [rdx + rax]
  mov rdx, rcx
  mov rcx, r13
  call fn_20c0
  cmp qword ptr [rsp + 0x38], 7
  je L1e4c0
L1e441:
  lea rdx, [rip + num_421ff]
  mov rcx, rbx
  lea r13, [rsp + 0x50]
  call fn_2910
L1e455:
  mov rcx, qword ptr [rsp + 0x50]
  cmp rcx, r12
  je L1e46d
  mov rax, qword ptr [rsp + 0x60]
  lea rdx, [rax + 1]
  call _ZdlPvy
L1e46d:
  mov rcx, qword ptr [rsp + 0x30]
  cmp rcx, rdi
  je L1e485
  mov rax, qword ptr [rsp + 0x40]
  lea rdx, [rax + 1]
  call _ZdlPvy
L1e485:
  mov rax, rbx
  add rsp, 0xb8
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  pop r15
  ret 
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L1e4a0:
  lea r12, [rsp + 0x60]
  cmp qword ptr [rsp + 0x38], 7
  mov byte ptr [rsp + 0x60], 0
  mov qword ptr [rsp + 0x50], r12
  mov qword ptr [rsp + 0x58], 0
  jne L1e441
L1e4c0:
  mov rsi, qword ptr [rsp + 0x30]
  cmp dword ptr [rsi], 0x6c656b73
  je L1e830
L1e4d1:
  cmp dword ptr [rsi], 0x6c656b73
  jne L1e441
  cmp dword ptr [rsi + 3], 0x5f725f6c
  jne L1e441
L1e4ea:
  mov rax, qword ptr [rsp + 0x58]
  cmp rax, 8
  je L1e648
  cmp rax, 7
  jne L1e5a0
  mov rax, qword ptr [rsp + 0x50]
  cmp dword ptr [rax], 0x65726f66
  jne L1e441
  cmp dword ptr [rax + 3], 0x6d726165
  jne L1e441
  lea rax, [rbx + 0x10]
  mov byte ptr [rbx + 0x10], 0
  mov edx, 0xb
  mov rcx, rbx
  mov qword ptr [rbx], rax
  mov qword ptr [rbx + 8], 0
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7reserveEy
  movabs rax, 0x3fffffffffffffff
  sub rax, qword ptr [rbx + 8]
  cmp rax, 6
  jbe L1e908
  mov r8d, 7
  mov rdx, rsi
  mov rcx, rbx
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
  movabs rax, 0x3fffffffffffffff
  sub rax, qword ptr [rbx + 8]
  cmp rax, 3
  jbe L1e8fc
  mov r8d, 4
  lea rdx, [rip + str_42395]  # 'hand'
  mov rcx, rbx
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
  jmp L1e455
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L1e5a0:
  cmp rax, 4
  jne L1e848
  mov rax, qword ptr [rsp + 0x50]
  cmp dword ptr [rax], 0x646e6168
  je L1e7b0
  cmp dword ptr [rax], 0x666c6163
  jne L1e441
  lea rax, [rbx + 0x10]
  mov byte ptr [rbx + 0x10], 0
  mov edx, 0xb
  mov rcx, rbx
  mov qword ptr [rbx], rax
  mov qword ptr [rbx + 8], 0
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7reserveEy
  movabs rax, 0x3fffffffffffffff
  sub rax, qword ptr [rbx + 8]
  cmp rax, 6
  jbe L1e944
  mov r8d, 7
  mov rdx, rsi
  mov rcx, rbx
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
  movabs rax, 0x3fffffffffffffff
  sub rax, qword ptr [rbx + 8]
  cmp rax, 3
  jbe L1e938
  mov r8d, 4
  lea rdx, [rip + str_423ae]  # 'foot'
  mov rcx, rbx
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
  jmp L1e455
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L1e648:
  movabs rax, 0x6d72617265707075
  mov rdx, qword ptr [rsp + 0x50]
  cmp qword ptr [rdx], rax
  je L1e730
  lea r13, [rsp + 0x50]
  lea r9, [rip + str_423b3]  # 'finger'
  mov r8d, 6
  xor edx, edx
  mov rcx, r13
  call _ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEyyPKc
  test eax, eax
  jne L1e441
  mov rdx, qword ptr [rsp + 0x50]
  xor eax, eax
  cmp byte ptr [rdx + 6], 0x30
  movsx r8d, byte ptr [rdx + 7]
  setne al
  add eax, 0x32
  mov ecx, r8d
  cmp r8d, eax
  jge L1e441
  lea rax, [rsp + 0x80]
  add ecx, 1
  lea r14, [rsp + 0x70]
  mov qword ptr [rsp + 0x70], rax
  mov rax, qword ptr [rsp + 0x58]
  movsx esi, cl
  mov ecx, 7
  cmp rax, rcx
  cmova rax, rcx
  mov rcx, r14
  lea r8, [rdx + rax]
  call fn_20c0
  mov rax, qword ptr [rsp + 0x38]
  mov r9, qword ptr [rsp + 0x30]
  xor r8d, r8d
  xor edx, edx
  mov rcx, r14
  mov qword ptr [rsp + 0x20], rax
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEyyPKcy
  lea r15, [rsp + 0x90]
  mov rdx, rax
  mov rcx, r15
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1EOS4_
  mov r8d, esi
  mov rdx, r15
  mov rcx, rbx
  call fn_3e1f0
  mov rcx, r15
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  mov rcx, r14
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  jmp L1e455
  nop dword ptr [rax]
L1e730:
  lea rax, [rbx + 0x10]
  mov byte ptr [rbx + 0x10], 0
  mov edx, 0xe
  mov rcx, rbx
  mov qword ptr [rbx], rax
  mov qword ptr [rbx + 8], 0
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7reserveEy
  movabs rax, 0x3fffffffffffffff
  sub rax, qword ptr [rbx + 8]
  cmp rax, 6
  jbe L1e8f0
  mov r8d, 7
  mov rdx, rsi
  mov rcx, rbx
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
  movabs rax, 0x3fffffffffffffff
  sub rax, qword ptr [rbx + 8]
  cmp rax, 6
  jbe L1e8e4
  mov r8d, 7
  lea rdx, [rip + str_4238d]  # 'forearm'
  mov rcx, rbx
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
  jmp L1e455
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L1e7b0:
  lea rax, [rbx + 0x10]
  mov byte ptr [rbx + 0x10], 0
  mov edx, 0xf
  mov rcx, rbx
  mov qword ptr [rbx], rax
  mov qword ptr [rbx + 8], 0
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7reserveEy
  movabs rax, 0x3fffffffffffffff
  sub rax, qword ptr [rbx + 8]
  cmp rax, 6
  jbe L1e950
  mov r8d, 7
  mov rdx, rsi
  mov rcx, rbx
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
  movabs rax, 0x3fffffffffffffff
  sub rax, qword ptr [rbx + 8]
  cmp rax, 7
  jbe L1e914
  mov r8d, 8
  lea rdx, [rip + str_4239a]  # 'finger21'
  mov rcx, rbx
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
  jmp L1e455
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L1e830:
  cmp dword ptr [rsi + 3], 0x5f6c5f6c
  jne L1e4d1
  jmp L1e4ea
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L1e848:
  cmp rax, 5
  jne L1e441
  mov rax, qword ptr [rsp + 0x50]
  cmp dword ptr [rax], 0x67696874
  jne L1e441
  cmp byte ptr [rax + 4], 0x68
  jne L1e441
  lea rax, [rbx + 0x10]
  mov byte ptr [rbx + 0x10], 0
  mov edx, 0xb
  mov rcx, rbx
  mov qword ptr [rbx], rax
  mov qword ptr [rbx + 8], 0
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7reserveEy
  movabs rax, 0x3fffffffffffffff
  sub rax, qword ptr [rbx + 8]
  cmp rax, 6
  jbe L1e92c
  mov r8d, 7
  mov rdx, rsi
  mov rcx, rbx
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
  movabs rax, 0x3fffffffffffffff
  sub rax, qword ptr [rbx + 8]
  cmp rax, 3
  jbe L1e920
  mov r8d, 4
  lea rdx, [rip + str_423a9]  # 'calf'
  mov rcx, rbx
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
  jmp L1e455
L1e8e4:
  lea rcx, [rip + str_420be]  # 'basic_string::append'
  call _ZSt20__throw_length_errorPKc
L1e8f0:
  lea rcx, [rip + str_420be]  # 'basic_string::append'
  call _ZSt20__throw_length_errorPKc
L1e8fc:
  lea rcx, [rip + str_420be]  # 'basic_string::append'
  call _ZSt20__throw_length_errorPKc
L1e908:
  lea rcx, [rip + str_420be]  # 'basic_string::append'
  call _ZSt20__throw_length_errorPKc
L1e914:
  lea rcx, [rip + str_420be]  # 'basic_string::append'
  call _ZSt20__throw_length_errorPKc
L1e920:
  lea rcx, [rip + str_420be]  # 'basic_string::append'
  call _ZSt20__throw_length_errorPKc
L1e92c:
  lea rcx, [rip + str_420be]  # 'basic_string::append'
  call _ZSt20__throw_length_errorPKc
L1e938:
  lea rcx, [rip + str_420be]  # 'basic_string::append'
  call _ZSt20__throw_length_errorPKc
L1e944:
  lea rcx, [rip + str_420be]  # 'basic_string::append'
  call _ZSt20__throw_length_errorPKc
L1e950:
  lea rcx, [rip + str_420be]  # 'basic_string::append'
  call _ZSt20__throw_length_errorPKc
L1e95c:
  mov rcx, rbx
  mov rsi, rax
  lea r13, [rsp + 0x50]
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
L1e96c:
  mov rcx, r13
  mov rbx, rsi
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
L1e977:
  mov rcx, rbp
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  mov rcx, rbx
  call _Unwind_Resume
  mov rbx, rax
  jmp L1e977
  jmp L1e95c
  mov rcx, r15
  mov rbx, rax
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
L1e999:
  mov rcx, r14
  mov rsi, rbx
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  jmp L1e96c
  mov rbx, rax
  jmp L1e999
  mov rsi, rax
  jmp L1e96c
  jmp L1e95c
  jmp L1e95c
  jmp L1e95c

  .section ".text$_ZN12_GLOBAL__N_1L4initEv!1e9c0","x"
  .linkonce discard
  .p2align 4

# ---- fn_1e9c0  (4165 bytes)
fn_1e9c0:
  push r15
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x228
  movups xmmword ptr [rsp + 0x180], xmm6
  movups xmmword ptr [rsp + 0x190], xmm7
  movups xmmword ptr [rsp + 0x1a0], xmm8
  movups xmmword ptr [rsp + 0x1b0], xmm9
  movups xmmword ptr [rsp + 0x1c0], xmm10
  movups xmmword ptr [rsp + 0x1d0], xmm11
  movups xmmword ptr [rsp + 0x1e0], xmm12
  movups xmmword ptr [rsp + 0x1f0], xmm13
  movups xmmword ptr [rsp + 0x200], xmm14
  movups xmmword ptr [rsp + 0x210], xmm15
  lea rdi, [rip + str_4237d]  # 'skel_l_'
  movq xmm0, rdi
  mov rax, qword ptr [rcx]
  mov qword ptr [rsp + 0x50], rax
  mov rax, qword ptr [rcx + 8]
  mov rbp, rcx
  lea r13, [rsp + 0x130]
  lea r12, [rsp + 0x150]
  mov qword ptr [rsp + 0x48], rax
  lea rax, [rip + str_42385]  # 'skel_r_'
  movq xmm5, rax
  lea rax, [rsp + 0x140]
  mov qword ptr [rsp + 0x28], rax
  punpcklqdq xmm0, xmm5
  movups xmmword ptr [rsp + 0x130], xmm0
L1ea80:
  mov r14, qword ptr [r13]
  mov qword ptr [rsp + 0x140], r12
  test r14, r14
  je L1f996
  mov rcx, r14
  call strlen
  mov qword ptr [rsp + 0x40], rax
  mov rsi, rax
  mov qword ptr [rsp + 0x160], rax
  cmp rax, 0xf
  ja L1f080
  cmp rax, 1
  jne L1f010
  movzx eax, byte ptr [r14]
  mov byte ptr [rsp + 0x150], al
L1eacc:
  mov rax, rsi
  mov rdx, r12
L1ead2:
  mov qword ptr [rsp + 0x148], rax
  mov byte ptr [rdx + rax], 0
  movabs rax, 0x3fffffffffffffff
  sub rax, qword ptr [rsp + 0x148]
  cmp rax, 7
  jbe L1f9c9
  mov rcx, qword ptr [rsp + 0x28]
  mov r8d, 8
  lea rdx, [rip + str_425f5]  # 'upperarm'
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
  lea rdi, [rsp + 0x170]
  lea rcx, [rax + 0x10]
  mov r8, qword ptr [rax + 8]
  mov qword ptr [rsp + 0x160], rdi
  mov rdx, qword ptr [rax]
  cmp rdx, rcx
  je L1f0d0
  mov qword ptr [rsp + 0x160], rdx
  mov rdx, qword ptr [rax + 0x10]
  mov qword ptr [rsp + 0x170], rdx
L1eb49:
  mov rdx, qword ptr [rax + 8]
  mov qword ptr [rsp + 0x168], rdx
  mov byte ptr [rax + 0x10], 0
  mov rdx, qword ptr [rbp + 8]
  mov qword ptr [rax], rcx
  mov qword ptr [rax + 8], 0
  mov rax, qword ptr [rdx + 8]
  mov rbx, qword ptr [rdx]
  mov r11, rax
  sub r11, rbx
  sar r11, 5
  cmp rax, rbx
  je L1f252
  mov r15, qword ptr [rsp + 0x160]
  mov rax, rdi
  xor r9d, r9d
  mov qword ptr [rsp + 0x270], rbp
  mov qword ptr [rsp + 0x38], rsi
  mov r8, qword ptr [rsp + 0x168]
  mov rsi, r9
  mov rbp, r11
  mov rdi, r15
  mov r15, rax
  jmp L1ebc9
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L1ebb8:
  add rsi, 1
  add rbx, 0x20
  cmp rsi, rbp
  jae L1efb0
L1ebc9:
  cmp qword ptr [rbx + 8], r8
  jne L1ebb8
  test r8, r8
  je L1ebed
  mov rcx, qword ptr [rbx]
  mov rdx, rdi
  mov qword ptr [rsp + 0x30], r8
  call memcmp
  mov r8, qword ptr [rsp + 0x30]
  test eax, eax
  jne L1ebb8
L1ebed:
  mov r9, rsi
  mov rax, r15
  mov rsi, qword ptr [rsp + 0x38]
  mov r15, rdi
  mov rbp, qword ptr [rsp + 0x270]
  mov rdi, rax
  mov ebx, r9d
L1ec09:
  cmp r15, rdi
  je L1ec22
  mov rax, qword ptr [rsp + 0x170]
  mov rcx, r15
  lea rdx, [rax + 1]
  call _ZdlPvy
L1ec22:
  mov rcx, qword ptr [rsp + 0x140]
  cmp rcx, r12
  je L1ec40
  mov rax, qword ptr [rsp + 0x150]
  lea rdx, [rax + 1]
  call _ZdlPvy
L1ec40:
  mov qword ptr [rsp + 0x140], r12
  mov qword ptr [rsp + 0x160], rsi
  cmp rsi, 0xf
  ja L1f028
  cmp rsi, 1
  je L1f000
  test rsi, rsi
  jne L1f1b6
L1ec6d:
  mov rax, r12
L1ec70:
  mov rcx, qword ptr [rsp + 0x40]
  mov qword ptr [rsp + 0x148], rcx
  mov byte ptr [rax + rcx], 0
  movabs rax, 0x3fffffffffffffff
  sub rax, qword ptr [rsp + 0x148]
  cmp rax, 6
  jbe L1f98a
  mov rcx, qword ptr [rsp + 0x28]
  mov r8d, 7
  lea rdx, [rip + str_4238d]  # 'forearm'
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
  mov rdx, rax
  mov qword ptr [rsp + 0x160], rdi
  mov rax, qword ptr [rax]
  lea rcx, [rdx + 0x10]
  mov r8, qword ptr [rdx + 8]
  cmp rax, rcx
  je L1f118
  mov qword ptr [rsp + 0x160], rax
  mov rax, qword ptr [rdx + 0x10]
  mov qword ptr [rsp + 0x170], rax
L1ece7:
  mov rax, qword ptr [rdx + 8]
  mov qword ptr [rsp + 0x168], rax
  mov qword ptr [rdx], rcx
  mov qword ptr [rdx + 8], 0
  mov byte ptr [rdx + 0x10], 0
  mov rdx, qword ptr [rbp + 8]
  mov rax, qword ptr [rdx + 8]
  mov r14, qword ptr [rdx]
  mov r9, rax
  sub r9, r14
  sar r9, 5
  cmp rax, r14
  je L1f20e
  mov r15, qword ptr [rsp + 0x160]
  mov rax, rdi
  mov dword ptr [rsp + 0x30], ebx
  xor esi, esi
  mov r8, qword ptr [rsp + 0x168]
  mov qword ptr [rsp + 0x270], rbp
  mov rbp, r9
  mov rdi, r15
  mov r15, rax
  mov rbx, r8
  jmp L1ed61
  nop 
L1ed50:
  add rsi, 1
  add r14, 0x20
  cmp rsi, rbp
  jae L1efd0
L1ed61:
  cmp qword ptr [r14 + 8], rbx
  jne L1ed50
  test rbx, rbx
  je L1ed7e
  mov rcx, qword ptr [r14]
  mov r8, rbx
  mov rdx, rdi
  call memcmp
  test eax, eax
  jne L1ed50
L1ed7e:
  mov ebx, dword ptr [rsp + 0x30]
  mov rax, r15
  movsxd r14, esi
  mov rbp, qword ptr [rsp + 0x270]
  mov r15, rdi
  mov rdi, rax
  or esi, ebx
  shr esi, 0x1f
L1ed9b:
  cmp r15, rdi
  je L1edb4
L1eda0:
  mov rax, qword ptr [rsp + 0x170]
  mov rcx, r15
  lea rdx, [rax + 1]
  call _ZdlPvy
L1edb4:
  mov rcx, qword ptr [rsp + 0x140]
  cmp rcx, r12
  je L1edd2
  mov rax, qword ptr [rsp + 0x150]
  lea rdx, [rax + 1]
  call _ZdlPvy
L1edd2:
  test sil, sil
  jne L1ef28
  mov rsi, qword ptr [rsp + 0x48]
  lea rax, [r14*4]
  mov qword ptr [rsp + 0x30], rax
  mov rax, qword ptr [rsi + 0x18]
  cmp dword ptr [rax + r14*4], ebx
  jne L1ef28
  mov rax, qword ptr [rbp + 0x10]
  movsxd r15, ebx
  lea rdi, [r15*4]
  movsxd rbx, dword ptr [rax + r15*4]
  mov qword ptr [rsp + 0x60], rdi
  test ebx, ebx
  js L1ef28
  movsxd rdi, dword ptr [rax + r14*4]
  test edi, edi
  js L1ef28
  mov rdx, qword ptr [rsi + 0x48]
  lea rax, [r14 + r14*2]
  shl r14, 4
  movq xmm8, qword ptr [rip + num_430a8]  # 1
  lea rcx, [rsp + 0x124]
  mov dword ptr [rsp + 0x100], 0
  movlps qword ptr [rsp + 0xf8], xmm8
  lea rax, [rdx + rax*4]
  mov rdx, qword ptr [rax]
  mov eax, dword ptr [rax + 8]
  mov dword ptr [rsp + 0x120], eax
  mov rax, qword ptr [rsi + 0x30]
  lea rsi, [rsp + 0xe0]
  mov qword ptr [rsp + 0x118], rdx
  mov rdx, rsi
  movdqu xmm7, xmmword ptr [rax + r14]
  lea rax, [rsp + 0xd0]
  mov qword ptr [rsp + 0xd0], 0x3f800000
  mov r8, rax
  mov qword ptr [rsp + 0x78], rax
  movups xmmword ptr [rsp + 0xe0], xmm7
  mov dword ptr [rsp + 0xd8], 0
  call fn_1d440
  movss xmm7, dword ptr [rip + num_43060]  # nan
  movss xmm0, dword ptr [rsp + 0x11c]
  movss xmm1, dword ptr [rsp + 0x120]
  andps xmm0, xmm7
  andps xmm1, xmm7
  addss xmm0, xmm1
  comiss xmm0, dword ptr [rip + num_430b0]  # 0.02
  ja L1ef28
  movss xmm1, dword ptr [rip + num_4307c]  # 0.1
  comiss xmm1, dword ptr [rsp + 0x118]
  ja L1ef28
  movss xmm0, dword ptr [rsp + 0x128]
  comiss xmm1, xmm0
  ja L1ef28
  mulss xmm0, dword ptr [rip + num_43128]  # 0.5
  movss xmm1, dword ptr [rsp + 0x12c]
  andps xmm1, xmm7
  comiss xmm1, xmm0
  jbe L1f264
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L1ef28:
  mov rax, qword ptr [rsp + 0x28]
  add r13, 8
  cmp r13, rax
  jne L1ea80
  movups xmm6, xmmword ptr [rsp + 0x180]
  movups xmm7, xmmword ptr [rsp + 0x190]
  movups xmm8, xmmword ptr [rsp + 0x1a0]
  movups xmm9, xmmword ptr [rsp + 0x1b0]
  movups xmm10, xmmword ptr [rsp + 0x1c0]
  movups xmm11, xmmword ptr [rsp + 0x1d0]
  movups xmm12, xmmword ptr [rsp + 0x1e0]
  movups xmm13, xmmword ptr [rsp + 0x1f0]
  movups xmm14, xmmword ptr [rsp + 0x200]
  movups xmm15, xmmword ptr [rsp + 0x210]
  add rsp, 0x228
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  pop r15
  ret 
  .byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr cs:[rax + rax]
L1efb0:
  mov rax, r15
  mov rbp, qword ptr [rsp + 0x270]
  mov r15, rdi
  mov rsi, qword ptr [rsp + 0x38]
  mov rdi, rax
  mov ebx, 0xffffffff
  jmp L1ec09
L1efd0:
  mov rax, r15
  mov ebx, dword ptr [rsp + 0x30]
  mov r15, rdi
  mov rbp, qword ptr [rsp + 0x270]
  mov rdi, rax
  mov esi, 1
  mov r14, 0xffffffffffffffff
  jmp L1ed9b
  .byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr cs:[rax + rax]
L1f000:
  movzx eax, byte ptr [r14]
  mov byte ptr [rsp + 0x150], al
  jmp L1ec6d
L1f010:
  test rax, rax
  je L1eacc
  mov rcx, r12
  jmp L1f0b0
  .byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00  # nop dword ptr [rax]
L1f028:
  mov rcx, qword ptr [rsp + 0x28]
  lea rdx, [rsp + 0x160]
  xor r8d, r8d
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
  mov qword ptr [rsp + 0x140], rax
  mov rcx, rax
  mov rax, qword ptr [rsp + 0x160]
  mov qword ptr [rsp + 0x150], rax
L1f058:
  mov r8, rsi
  mov rdx, r14
  call memcpy
  mov rax, qword ptr [rsp + 0x160]
  mov qword ptr [rsp + 0x40], rax
  mov rax, qword ptr [rsp + 0x140]
  jmp L1ec70
  nop dword ptr [rax]
L1f080:
  mov rcx, qword ptr [rsp + 0x28]
  lea rdx, [rsp + 0x160]
  xor r8d, r8d
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
  mov qword ptr [rsp + 0x140], rax
  mov rcx, rax
  mov rax, qword ptr [rsp + 0x160]
  mov qword ptr [rsp + 0x150], rax
L1f0b0:
  mov rdx, r14
  mov r8, rsi
  call memcpy
  mov rax, qword ptr [rsp + 0x160]
  mov rdx, qword ptr [rsp + 0x140]
  jmp L1ead2
L1f0d0:
  add r8, 1
  mov r10, rdi
  mov rdx, rcx
  cmp r8d, 8
  jae L1f1e6
L1f0e4:
  xor r9d, r9d
  test r8b, 4
  jne L1f19e
  test r8b, 2
  jne L1f181
L1f0fb:
  and r8d, 1
  je L1eb49
L1f105:
  movzx edx, byte ptr [rdx + r9]
  mov byte ptr [r10 + r9], dl
  jmp L1eb49
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L1f118:
  add r8, 1
  mov r10, rdi
  mov rax, rcx
  cmp r8d, 8
  jae L1f1be
L1f12c:
  xor r9d, r9d
  test r8b, 4
  jne L1f16d
  test r8b, 2
  jne L1f153
L1f13b:
  and r8d, 1
  je L1ece7
L1f145:
  movzx eax, byte ptr [rax + r9]
  mov byte ptr [r10 + r9], al
  jmp L1ece7
L1f153:
  movzx r11d, word ptr [rax + r9]
  mov word ptr [r10 + r9], r11w
  add r9, 2
  and r8d, 1
  je L1ece7
  jmp L1f145
L1f16d:
  mov r9d, dword ptr [rax]
  mov dword ptr [r10], r9d
  mov r9d, 4
  test r8b, 2
  je L1f13b
  jmp L1f153
L1f181:
  movzx r11d, word ptr [rdx + r9]
  mov word ptr [r10 + r9], r11w
  add r9, 2
  and r8d, 1
  je L1eb49
  jmp L1f105
L1f19e:
  mov r9d, dword ptr [rdx]
  mov dword ptr [r10], r9d
  mov r9d, 4
  test r8b, 2
  je L1f0fb
  jmp L1f181
L1f1b6:
  mov rcx, r12
  jmp L1f058
L1f1be:
  mov r11d, r8d
  xor eax, eax
  and r11d, 0xfffffff8
L1f1c7:
  mov r9d, eax
  add eax, 8
  mov r10, qword ptr [rcx + r9]
  mov qword ptr [rdi + r9], r10
  cmp eax, r11d
  jb L1f1c7
  lea r10, [rdi + rax]
  add rax, rcx
  jmp L1f12c
L1f1e6:
  mov r11d, r8d
  xor edx, edx
  and r11d, 0xfffffff8
L1f1ef:
  mov r9d, edx
  add edx, 8
  mov r10, qword ptr [rcx + r9]
  mov qword ptr [rdi + r9], r10
  cmp edx, r11d
  jb L1f1ef
  lea r10, [rdi + rdx]
  add rdx, rcx
  jmp L1f0e4
L1f20e:
  mov r15, qword ptr [rsp + 0x160]
  mov esi, 1
  mov r14, 0xffffffffffffffff
  cmp r15, rdi
  jne L1eda0
  mov rcx, qword ptr [rsp + 0x140]
  cmp rcx, r12
  je L1ef28
  mov rax, qword ptr [rsp + 0x150]
  lea rdx, [rax + 1]
  call _ZdlPvy
  jmp L1ef28
L1f252:
  mov r15, qword ptr [rsp + 0x160]
  mov ebx, 0xffffffff
  jmp L1ec09
L1f264:
  mov rax, qword ptr [rsp + 0x50]
  mov eax, dword ptr [rax + 8]
  cmp eax, 0x18f
  ja L1f95a
  mov qword ptr [rsp + 0x170], 0
  pxor xmm0, xmm0
  movups xmmword ptr [rsp + 0x160], xmm0
  test eax, eax
  je L1f74d
  mov dword ptr [rsp + 0x80], 1
L1f2a2:
  mov rax, r15
  pxor xmm12, xmm12
  mov dword ptr [rsp + 0x40], 0
  movss xmm6, dword ptr [rip + num_43020]  # -0
  shl rax, 4
  movups xmm9, xmm12
  movups xmm11, xmm12
  mov qword ptr [rsp + 0x70], 0
  mov qword ptr [rsp + 0x88], rax
  lea rax, [rsp + 0xb0]
  mov qword ptr [rsp + 0x38], rax
  lea rax, [rsp + 0xc0]
  mov qword ptr [rsp + 0x58], rax
  lea rax, [rsp + 0x160]
  mov qword ptr [rsp + 0x68], 0
  mov qword ptr [rsp + 0xa0], rax
  jmp L1f565
  nop 
L1f310:
  movups xmm4, xmm1
  shufps xmm1, xmm1, 0x55
  xorps xmm1, xmm6
  unpcklps xmm2, xmm3
  xorps xmm4, xmm6
  mov r8, qword ptr [rsp + 0x38]
  mov rdx, qword ptr [rsp + 0x58]
  unpcklps xmm4, xmm1
  movups xmm1, xmm4
  movlhps xmm1, xmm2
  movups xmmword ptr [rsp + 0xc0], xmm1
  movdqu xmm4, xmmword ptr [rcx]
  mov rcx, rsi
  movups xmmword ptr [rsp + 0xb0], xmm4
  call fn_1d3c0
  mov rdx, qword ptr [rsp + 0xe8]
  mov r8, qword ptr [rsp + 0x38]
  mov rcx, rsi
  mov rax, qword ptr [rsp + 0xe0]
  mov r11, qword ptr [rsp + 0x98]
  mov qword ptr [rsp + 0xc8], rdx
  mov rdx, qword ptr [rsp + 0x58]
  mov qword ptr [rsp + 0xc0], rax
  movdqu xmm5, xmmword ptr [r11]
  movups xmmword ptr [rsp + 0xb0], xmm5
  call fn_1d3c0
  xorps xmm14, xmm6
  movss xmm0, dword ptr [rsp + 0x94]
  movdqu xmm10, xmmword ptr [rsp + 0xe0]
  xorps xmm0, xmm6
L1f3b0:
  unpcklps xmm13, xmm15
  unpcklps xmm0, xmm14
  mov r8, qword ptr [rsp + 0x38]
  mov rcx, rsi
  movlhps xmm0, xmm13
  movups xmmword ptr [rsp + 0xc0], xmm0
  movdqu xmm3, xmmword ptr [rdi]
  mov rdi, qword ptr [rsp + 0x58]
  mov rdx, rdi
  movups xmmword ptr [rsp + 0xb0], xmm3
  call fn_1d3c0
  mov rdx, rdi
  mov rcx, rsi
  movdqu xmm4, xmmword ptr [rsp + 0xe0]
  movups xmmword ptr [rsp + 0xc0], xmm4
  movdqu xmm3, xmmword ptr [rbx]
  mov rbx, qword ptr [rsp + 0x38]
  mov r8, rbx
  movups xmmword ptr [rsp + 0xb0], xmm3
  call fn_1d3c0
  mov rax, qword ptr [rsp + 0xe0]
  mov r8, rbx
  mov rcx, rsi
  mov rdx, qword ptr [rsp + 0xe8]
  movups xmmword ptr [rsp + 0xb0], xmm10
  movd xmm0, eax
  shr rax, 0x20
  movd xmm1, eax
  movd xmm2, edx
  shr rdx, 0x20
  xorps xmm0, xmm6
  movd xmm4, edx
  xorps xmm1, xmm6
  xorps xmm2, xmm6
  mov rdx, rdi
  unpcklps xmm2, xmm4
  unpcklps xmm0, xmm1
  movlhps xmm0, xmm2
  movups xmmword ptr [rsp + 0xc0], xmm0
  call fn_1d3c0
  mov rcx, qword ptr [rsp + 0x28]
  mov rdx, rsi
  call fn_1d700
  mov rdx, qword ptr [rsp + 0x68]
  mov rdi, qword ptr [rsp + 0x70]
  cmp rdx, rdi
  je L1f687
  movdqu xmm3, xmmword ptr [rsp + 0x140]
  lea rax, [rdx + 0x10]
  mov qword ptr [rsp + 0x68], rax
  movups xmmword ptr [rdx], xmm3
  mov qword ptr [rsp + 0x168], rax
L1f4ab:
  movdqu xmm5, xmmword ptr [rdx]
  mov r8, qword ptr [rsp + 0x78]
  mov rdx, rsi
  mov dword ptr [rsp + 0x110], 0
  mov dword ptr [rsp + 0xd8], 0
  mov rcx, qword ptr [rsp + 0x28]
  mov qword ptr [rsp + 0xd0], 0x3f800000
  movlps qword ptr [rsp + 0x108], xmm8
  movups xmmword ptr [rsp + 0xe0], xmm5
  call fn_1d440
  mov edi, dword ptr [rsp + 0x80]
  add dword ptr [rsp + 0x40], edi
  movss xmm0, dword ptr [rsp + 0x144]
  mov rdi, qword ptr [rsp + 0x50]
  movss xmm1, dword ptr [rsp + 0x148]
  mov eax, dword ptr [rsp + 0x40]
  addss xmm11, xmm0
  mulss xmm0, xmm0
  addss xmm9, xmm1
  mulss xmm1, xmm1
  addss xmm0, xmm1
  sqrtss xmm0, xmm0
  addss xmm12, xmm0
  cmp eax, dword ptr [rdi + 8]
  jae L1f6b4
  mov rax, qword ptr [rbp + 0x10]
  mov rdi, qword ptr [rsp + 0x60]
  movsxd rbx, dword ptr [rax + rdi]
  mov rdi, qword ptr [rsp + 0x170]
  mov qword ptr [rsp + 0x70], rdi
  mov rdi, qword ptr [rsp + 0x30]
  movsxd rdi, dword ptr [rax + rdi]
L1f565:
  mov r9, qword ptr [rsp + 0x50]
  mov r8d, dword ptr [rsp + 0x40]
  mov r10, qword ptr [rbp + 0x40]
  mov rax, qword ptr [rbp + 0x58]
  mov edx, dword ptr [r9 + 0xc]
  lea r11, [r10 + r14]
  lea rcx, [rax + r14]
  imul rdx, r8
  mov r8, qword ptr [r9 + 0x60]
  mov qword ptr [rsp + 0x98], r11
  add rbx, rdx
  add rdi, rdx
  lea rdx, [rbx*8]
  lea r9, [rdi*8]
  sub rdx, rbx
  mov rbx, qword ptr [rsp + 0x88]
  sub r9, rdi
  lea rdx, [r8 + rdx*4]
  lea r9, [r8 + r9*4]
  movss xmm0, dword ptr [rdx]
  lea rdi, [rax + rbx]
  add rbx, r10
  cmp byte ptr [rbp + 0xd8], 0
  movups xmm1, xmmword ptr [r9]
  movss xmm2, dword ptr [r9 + 8]
  movss xmm3, dword ptr [r9 + 0xc]
  movss xmm15, dword ptr [rdx + 0xc]
  movss dword ptr [rsp + 0x94], xmm0
  movss xmm13, dword ptr [rdx + 8]
  movss xmm14, dword ptr [rdx + 4]
  jne L1f310
  movups xmmword ptr [rsp + 0xc0], xmm1
  mov r8, qword ptr [rsp + 0x38]
  movdqu xmm3, xmmword ptr [rcx]
  mov rcx, rsi
  mov rdx, qword ptr [rsp + 0x58]
  movups xmmword ptr [rsp + 0xb0], xmm3
  call fn_1d3c0
  mov rdx, qword ptr [rsp + 0xe8]
  mov r8, qword ptr [rsp + 0x38]
  mov rcx, rsi
  mov rax, qword ptr [rsp + 0xe0]
  mov r11, qword ptr [rsp + 0x98]
  mov qword ptr [rsp + 0xc8], rdx
  mov rdx, qword ptr [rsp + 0x58]
  mov qword ptr [rsp + 0xc0], rax
  movdqu xmm4, xmmword ptr [r11]
  movups xmmword ptr [rsp + 0xb0], xmm4
  call fn_1d3c0
  movdqu xmm10, xmmword ptr [rsp + 0xe0]
  movss xmm0, dword ptr [rsp + 0x94]
  jmp L1f3b0
L1f687:
  mov r8, qword ptr [rsp + 0x28]
  mov rdx, qword ptr [rsp + 0x68]
  mov rcx, qword ptr [rsp + 0xa0]
  call fn_34510
  mov rax, qword ptr [rsp + 0x168]
  mov qword ptr [rsp + 0x68], rax
  lea rdx, [rax - 0x10]
  jmp L1f4ab
L1f6b4:
  mov rbx, qword ptr [rsp + 0x160]
  mov rax, qword ptr [rsp + 0x68]
  sub rax, rbx
  sar rax, 4
  js L1f730
  pxor xmm8, xmm8
  cvtsi2ss xmm8, rax
L1f6d4:
  movups xmm1, xmm9
  movups xmm0, xmm11
  mulss xmm1, xmm9
  mulss xmm0, xmm11
  addss xmm0, xmm1
  movss xmm1, dword ptr [rip + num_430b4]  # 0.15
  mulss xmm1, xmm8
  sqrtss xmm0, xmm0
  comiss xmm1, xmm0
  ja L1f70f
  mulss xmm12, dword ptr [rip + num_430b8]  # 0.7
  comiss xmm12, xmm0
  jbe L1f765
L1f70f:
  test rbx, rbx
  je L1ef28
  mov rdx, qword ptr [rsp + 0x170]
  mov rcx, rbx
  sub rdx, rbx
  call _ZdlPvy
  jmp L1ef28
L1f730:
  mov rdx, rax
  and eax, 1
  pxor xmm8, xmm8
  shr rdx, 1
  or rdx, rax
  cvtsi2ss xmm8, rdx
  addss xmm8, xmm8
  jmp L1f6d4
L1f74d:
  mov qword ptr [rsp + 0x68], 0
  pxor xmm11, xmm11
  xor ebx, ebx
  movups xmm9, xmm11
  movups xmm8, xmm11
L1f765:
  movups xmm1, xmm11
  movups xmm0, xmm9
  call atan2f
  movups xmm13, xmm0
  andps xmm0, xmm7
  comiss xmm0, dword ptr [rip + num_430bc]  # 1.3
  ja L1f70f
  cmp qword ptr [rsp + 0x68], rbx
  je L1f9a2
  movss xmm6, dword ptr [rip + num_43020]  # -0
  movups xmm0, xmm13
  lea rdi, [rsp + 0xa8]
  xorps xmm0, xmm6
  lea rdx, [rsp + 0xac]
  mov r8, rdi
  mulss xmm0, dword ptr [rip + num_43128]  # 0.5
  mov qword ptr [rsp + 0x30], rdx
  pxor xmm9, xmm9
  movups xmm10, xmm9
  call sincosf
  lea rax, [rsp + 0xb0]
  movss xmm12, dword ptr [rsp + 0xa8]
  movss xmm11, dword ptr [rsp + 0xac]
  mov qword ptr [rsp + 0x38], rax
  lea rax, [rsp + 0xc0]
  mov qword ptr [rsp + 0x58], rax
L1f7f8:
  movd eax, xmm12
  movd edx, xmm11
  mov r8, qword ptr [rsp + 0x38]
  mov rcx, rsi
  shl rax, 0x20
  mov qword ptr [rsp + 0xc0], rdx
  mov rdx, qword ptr [rsp + 0x58]
  mov qword ptr [rsp + 0xc8], rax
  movdqu xmm5, xmmword ptr [rbx]
  movups xmmword ptr [rsp + 0xb0], xmm5
  call fn_1d3c0
  movss xmm0, dword ptr [rsp + 0xec]
  movss xmm2, dword ptr [rsp + 0xe0]
  comiss xmm10, xmm0
  movups xmm1, xmm0
  andps xmm1, xmm7
  jbe L1f855
  xorps xmm2, xmm6
L1f855:
  movups xmm0, xmm2
  call atan2f
  mov rcx, qword ptr [rsp + 0x48]
  movups xmm14, xmm0
  mov rax, qword ptr [rcx + 0x30]
  addss xmm14, xmm0
  add rax, r14
  movss xmm0, dword ptr [rax + 0xc]
  movss xmm2, dword ptr [rax]
  comiss xmm10, xmm0
  movups xmm1, xmm0
  andps xmm1, xmm7
  jbe L1f88a
  xorps xmm2, xmm6
L1f88a:
  movups xmm0, xmm2
  add rbx, 0x10
  call atan2f
  movups xmm1, xmm14
  addss xmm0, xmm0
  subss xmm1, xmm0
  addss xmm9, xmm1
  cmp qword ptr [rsp + 0x68], rbx
  jne L1f7f8
L1f8b2:
  movss xmm0, dword ptr [rip + num_43128]  # 0.5
  mov rsi, qword ptr [rsp + 0x30]
  mov r8, rdi
  mulss xmm0, xmm13
  mov rdx, rsi
  call sincosf
  xorps xmm9, xmm6
  mov rbx, qword ptr [rbp + 0x70]
  mov rax, r15
  divss xmm9, xmm8
  shl rax, 4
  mov r8, rdi
  mov rdx, rsi
  movss xmm0, dword ptr [rsp + 0xa8]
  add rax, rbx
  movss xmm1, dword ptr [rsp + 0xac]
  mov qword ptr [rax + 4], 0
  movss dword ptr [rax + 0xc], xmm0
  movss xmm0, dword ptr [rip + num_43128]  # 0.5
  movss dword ptr [rax], xmm1
  mulss xmm0, xmm9
  call sincosf
  lea rax, [rbx + r14]
  movss xmm0, dword ptr [rsp + 0xa8]
  movss xmm1, dword ptr [rsp + 0xac]
  mov qword ptr [rax + 4], 0
  lea rcx, [rsp + 0x160]
  movss dword ptr [rax], xmm1
  movss dword ptr [rax + 0xc], xmm0
  call fn_34690
  jmp L1ef28
L1f95a:
  imul rax, rax, 0x51eb851f
  pxor xmm0, xmm0
  mov qword ptr [rsp + 0x170], 0
  movups xmmword ptr [rsp + 0x160], xmm0
  shr rax, 0x26
  mov qword ptr [rsp + 0x80], rax
  jmp L1f2a2
L1f98a:
  lea rcx, [rip + str_420be]  # 'basic_string::append'
  call _ZSt20__throw_length_errorPKc
L1f996:
  lea rcx, [rip + str_42000]  # 'basic_string: construction from null is not valid'
  call _ZSt19__throw_logic_errorPKc
L1f9a2:
  lea rax, [rsp + 0xac]
  pxor xmm9, xmm9
  movss xmm6, dword ptr [rip + num_43020]  # -0
  mov qword ptr [rsp + 0x30], rax
  lea rdi, [rsp + 0xa8]
  jmp L1f8b2
L1f9c9:
  lea rcx, [rip + str_420be]  # 'basic_string::append'
  call _ZSt20__throw_length_errorPKc
L1f9d5:
  mov rcx, qword ptr [rsp + 0x28]
  mov rbx, rax
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  mov rcx, rbx
  call _Unwind_Resume
  jmp L1f9d5
  mov rcx, qword ptr [rsp + 0xa0]
  mov rbx, rax
  call fn_34690
  mov rcx, rbx
  call _Unwind_Resume
  nop 

  .section ".text$_ZN12_GLOBAL__N_1L4initEv!1fa10","x"
  .linkonce discard
  .p2align 4

# ---- fn_1fa10  (1843 bytes)
fn_1fa10:
  push r15
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x148
  movups xmmword ptr [rsp + 0xb0], xmm6
  movups xmmword ptr [rsp + 0xc0], xmm7
  movups xmmword ptr [rsp + 0xd0], xmm8
  movups xmmword ptr [rsp + 0xe0], xmm9
  movups xmmword ptr [rsp + 0xf0], xmm10
  movups xmmword ptr [rsp + 0x100], xmm11
  movups xmmword ptr [rsp + 0x110], xmm12
  movups xmmword ptr [rsp + 0x120], xmm13
  movups xmmword ptr [rsp + 0x130], xmm14
  pxor xmm0, xmm0
  movabs rax, 0x6f6f665f6c5f6b69
  mov r9, qword ptr [rcx + 8]
  mov rbp, qword ptr [rcx]
  mov rdx, qword ptr [r9 + 8]
  mov rbx, rcx
  mov rcx, qword ptr [r9]
  mov qword ptr [rsp + 0x80], rax
  mov rax, rdx
  mov qword ptr [rsp + 0x40], 0
  sub rax, rcx
  mov byte ptr [rsp + 0x88], 0x74
  mov qword ptr [rsp + 0x60], 0
  sar rax, 5
  movups xmmword ptr [rsp + 0x30], xmm0
  movups xmmword ptr [rsp + 0x50], xmm0
  cmp rdx, rcx
  je L20092
  mov rdx, rcx
  xor r8d, r8d
  lea r11, [rsp + 0x80]
  jmp L1faf1
L1fae0:
  add r8, 1
  add rdx, 0x20
  cmp r8, rax
  jae L200d8
L1faf1:
  cmp qword ptr [rdx + 8], 9
  jne L1fae0
  mov r10, qword ptr [rdx]
  mov rdi, qword ptr [r11]
  cmp qword ptr [r10], rdi
  jne L1fae0
  movzx edi, byte ptr [r11 + 8]
  cmp byte ptr [r10 + 8], dil
  jne L1fae0
L1fb0e:
  mov dword ptr [rsp + 0x20], r8d
  mov rdx, rcx
  xor r8d, r8d
  movabs rdi, 0x6f6f665f725f6b69
  mov qword ptr [rsp + 0xa0], rdi
  lea r11, [rsp + 0xa0]
  mov byte ptr [rsp + 0xa8], 0x74
  jmp L1fb51
  nop dword ptr [rax]
L1fb40:
  add r8, 1
  add rdx, 0x20
  cmp r8, rax
  jae L200c8
L1fb51:
  cmp qword ptr [rdx + 8], 9
  jne L1fb40
  mov r10, qword ptr [rdx]
  mov rsi, qword ptr [r11]
  cmp qword ptr [r10], rsi
  jne L1fb40
  movzx edi, byte ptr [r11 + 8]
  cmp byte ptr [r10 + 8], dil
  jne L1fb40
L1fb6e:
  mov dword ptr [rsp + 0x24], r8d
  mov rdx, rcx
  xor r8d, r8d
  movabs rsi, 0x665f6c5f6c656b73
  mov qword ptr [rsp + 0x80], rsi
  lea r11, [rsp + 0x80]
  mov dword ptr [rsp + 0x87], 0x746f6f66
  jmp L1fbb1
L1fba0:
  add r8, 1
  add rdx, 0x20
  cmp r8, rax
  jae L200b8
L1fbb1:
  cmp qword ptr [rdx + 8], 0xb
  jne L1fba0
  mov r10, qword ptr [rdx]
  mov rdi, qword ptr [r11]
  cmp qword ptr [r10], rdi
  jne L1fba0
  mov edi, dword ptr [r11 + 7]
  cmp dword ptr [r10 + 7], edi
  jne L1fba0
L1fbcd:
  mov rdx, rcx
  mov dword ptr [rsp + 0x28], r8d
  xor ecx, ecx
  movabs rdi, 0x665f725f6c656b73
  mov qword ptr [rsp + 0xa0], rdi
  lea r10, [rsp + 0xa0]
  mov dword ptr [rsp + 0xa7], 0x746f6f66
  jmp L1fc11
  .byte 0x66,0x90  # nop 
L1fc00:
  add rcx, 1
  add rdx, 0x20
  cmp rcx, rax
  jae L200a8
L1fc11:
  cmp qword ptr [rdx + 8], 0xb
  jne L1fc00
  mov r8, qword ptr [rdx]
  mov rsi, qword ptr [r10]
  cmp qword ptr [r8], rsi
  jne L1fc00
  mov esi, dword ptr [r10 + 7]
  cmp dword ptr [r8 + 7], esi
  jne L1fc00
L1fc2d:
  mov dword ptr [rsp + 0x2c], ecx
  lea rdi, [rsp + 0x20]
  xor ecx, ecx
  movss xmm7, dword ptr [rip + str_43120]
  movsxd rax, dword ptr [rdi + rcx]
  movups xmm8, xmm7
  test eax, eax
  js L1fca1
L1fc4c:
  movsxd rdx, dword ptr [rsp + rcx + 0x28]
  lea r12, [rsp + 0x28]
  test edx, edx
  js L1fca1
  mov r8, qword ptr [r9 + 0x18]
  cmp edx, dword ptr [r8 + rax*4]
  jne L1fca1
  mov r8, qword ptr [rbx + 0x10]
  mov r8d, dword ptr [r8 + rdx*4]
  test r8d, r8d
  js L1fca1
  mov rdx, qword ptr [rbx + 0x90]
  lea rax, [rax + rax*2]
  lea rax, [rdx + rax*4]
  movss xmm0, dword ptr [rax + 8]
  minss xmm0, xmm8
  movups xmm8, xmm0
  cmp rcx, 4
  je L1fd08
  mov ecx, 4
  movsxd rax, dword ptr [rdi + rcx]
  test eax, eax
  jns L1fc4c
L1fca1:
  movups xmm6, xmmword ptr [rsp + 0xb0]
  movups xmm7, xmmword ptr [rsp + 0xc0]
  movups xmm8, xmmword ptr [rsp + 0xd0]
  movups xmm9, xmmword ptr [rsp + 0xe0]
  movups xmm10, xmmword ptr [rsp + 0xf0]
  movups xmm11, xmmword ptr [rsp + 0x100]
  movups xmm12, xmmword ptr [rsp + 0x110]
  movups xmm13, xmmword ptr [rsp + 0x120]
  movups xmm14, xmmword ptr [rsp + 0x130]
  add rsp, 0x148
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  pop r15
  ret 
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L1fd08:
  mov eax, dword ptr [rbp + 8]
  test eax, eax
  je L20116
  xor esi, esi
  lea r13, [rsp + 0x50]
  movss xmm6, dword ptr [rip + num_43020]  # -0
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L1fd28:
  mov eax, esi
  pxor xmm1, xmm1
  mov r9, r13
  xor r8d, r8d
  mov rcx, rbx
  cvtsi2ss xmm1, rax
  lea r14, [rsp + 0x30]
  divss xmm1, dword ptr [rbp]
  call ewan_sample
  mov rax, qword ptr [rbx + 8]
  mov r8, qword ptr [rbx + 0x158]
  movups xmm5, xmm7
  pxor xmm4, xmm4
  mov rcx, qword ptr [rbx + 0x140]
  mov r9, qword ptr [rax + 0x48]
  xor eax, eax
L1fd6a:
  movsxd rdx, dword ptr [rdi + rax]
  lea rdx, [rdx + rdx*2]
  lea r11, [r9 + rdx*4]
  movsxd rdx, dword ptr [r12 + rax]
  movss xmm10, dword ptr [r11]
  movss xmm12, dword ptr [r11 + 8]
  mov r10, rdx
  movss xmm13, dword ptr [r11 + 4]
  lea rdx, [rdx + rdx*2]
  shl r10, 4
  movups xmm2, xmm10
  add r10, r8
  movss xmm1, dword ptr [r10]
  movss xmm9, dword ptr [r10 + 0xc]
  movss xmm11, dword ptr [r10 + 4]
  movss xmm3, dword ptr [r10 + 8]
  mulss xmm2, xmm9
  movups xmm0, xmm1
  movups xmm14, xmm1
  mulss xmm0, xmm4
  mulss xmm14, xmm10
  addss xmm0, xmm2
  movups xmm2, xmm12
  mulss xmm2, xmm11
  addss xmm0, xmm2
  movups xmm2, xmm3
  mulss xmm2, xmm13
  subss xmm0, xmm2
  movups xmm2, xmm9
  mulss xmm2, xmm4
  mulss xmm0, xmm11
  subss xmm2, xmm14
  movups xmm14, xmm11
  mulss xmm14, xmm13
  subss xmm2, xmm14
  movups xmm14, xmm3
  mulss xmm14, xmm12
  subss xmm2, xmm14
  movups xmm14, xmm3
  xorps xmm14, xmm6
  mulss xmm2, xmm14
  movups xmm14, xmm1
  mulss xmm14, xmm12
  mulss xmm12, xmm9
  subss xmm2, xmm0
  movups xmm0, xmm9
  mulss xmm0, xmm13
  subss xmm0, xmm14
  movups xmm14, xmm11
  mulss xmm14, xmm4
  addss xmm0, xmm14
  movups xmm14, xmm3
  mulss xmm14, xmm10
  mulss xmm10, xmm11
  mulss xmm3, xmm4
  addss xmm0, xmm14
  mulss xmm0, xmm1
  mulss xmm1, xmm13
  addss xmm0, xmm2
  addss xmm1, xmm12
  subss xmm1, xmm10
  addss xmm1, xmm3
  mulss xmm1, xmm9
  addss xmm0, xmm1
  addss xmm0, dword ptr [rcx + rdx*4 + 8]
  minss xmm0, xmm5
  movups xmm5, xmm0
  cmp rax, 4
  je L1feb0
  mov eax, 4
  jmp L1fd6a
  .byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr [rax + rax]
L1feb0:
  movss dword ptr [rsp + 0x90], xmm0
  mov rdx, qword ptr [rsp + 0x38]
  cmp rdx, qword ptr [rsp + 0x40]
  je L20078
  movss dword ptr [rdx], xmm0
  add rdx, 4
  mov qword ptr [rsp + 0x38], rdx
L1fed6:
  mov edx, dword ptr [rbp + 8]
  mov eax, 1
  cmp edx, 0x18f
  jbe L1fef3
  mov eax, edx
  imul rax, rax, 0x51eb851f
  shr rax, 0x26
L1fef3:
  add esi, eax
  cmp esi, edx
  jb L1fd28
  mov r15, qword ptr [rsp + 0x38]
  mov r13, qword ptr [rsp + 0x30]
  mov rdi, qword ptr [rsp + 0x40]
  mov r14, qword ptr [rsp + 0x50]
  mov r12, r15
  mov rsi, qword ptr [rsp + 0x60]
  sub r12, r13
  sub rdi, r13
  mov rbp, r12
  sub rsi, r14
  sar rbp, 2
  cmp r13, r15
  .byte 0x0f,0x84; .long L1ffb3-.-4  # je L1ffb3
  test rbp, rbp
  je L200e3
  bsr r8, rbp
  mov rdx, r15
  mov rcx, r13
  movsxd r8, r8d
  add r8, r8
  call fn_2160
  cmp r12, 0x40
  jle L200f5
  lea r12, [r13 + 0x40]
  mov rcx, r13
  mov rdx, r12
  call fn_1f30
  mov r8, r12
  cmp r15, r12
  je L1ffb3
  .byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00  # nop dword ptr [rax]
L1ff78:
  movss xmm1, dword ptr [r8]
  movss xmm0, dword ptr [r8 - 4]
  mov rcx, r8
  lea rax, [r8 - 4]
  comiss xmm0, xmm1
  jbe L1ffa6
  nop 
L1ff90:
  movss dword ptr [rax + 4], xmm0
  mov rcx, rax
  movss xmm0, dword ptr [rax - 4]
  sub rax, 4
  comiss xmm0, xmm1
  ja L1ff90
L1ffa6:
  add r8, 4
  movss dword ptr [rcx], xmm1
  cmp r15, r8
  jne L1ff78
L1ffb3:
  movabs rax, 0xcccccccccccccccd
  mul rbp
  and rdx, 0xfffffffffffffffc
  lea rax, [r13 + rdx]
L1ffc9:
  subss xmm8, dword ptr [rax]
  comiss xmm8, dword ptr [rip + num_4314c]  # -0.08
  ja L20108
  movss xmm8, dword ptr [rip + num_4314c]  # -0.08
L1ffe5:
  movss dword ptr [rbx + 0x88], xmm8
  test r14, r14
  je L1fffe
  mov rdx, rsi
  mov rcx, r14
  call _ZdlPvy
L1fffe:
  test r13, r13
  je L1fca1
  movups xmm6, xmmword ptr [rsp + 0xb0]
  mov rdx, rdi
  mov rcx, r13
  movups xmm7, xmmword ptr [rsp + 0xc0]
  movups xmm8, xmmword ptr [rsp + 0xd0]
  movups xmm9, xmmword ptr [rsp + 0xe0]
  movups xmm10, xmmword ptr [rsp + 0xf0]
  movups xmm11, xmmword ptr [rsp + 0x100]
  movups xmm12, xmmword ptr [rsp + 0x110]
  movups xmm13, xmmword ptr [rsp + 0x120]
  movups xmm14, xmmword ptr [rsp + 0x130]
  add rsp, 0x148
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  pop r15
  jmp _ZdlPvy
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L20078:
  lea r14, [rsp + 0x30]
  lea r8, [rsp + 0x90]
  mov rcx, r14
  call fn_35da0
  jmp L1fed6
L20092:
  mov qword ptr [rsp + 0x20], 0xffffffffffffffff
  mov dword ptr [rsp + 0x28], 0xffffffff
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L200a8:
  mov ecx, 0xffffffff
  jmp L1fc2d
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L200b8:
  mov r8d, 0xffffffff
  jmp L1fbcd
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L200c8:
  mov r8d, 0xffffffff
  jmp L1fb6e
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L200d8:
  mov r8d, 0xffffffff
  jmp L1fb0e
L200e3:
  mov r8, 0xfffffffffffffffe
  mov rdx, r15
  mov rcx, r13
  call fn_2160
L200f5:
  mov rdx, r15
  mov rcx, r13
  call fn_1f30
  jmp L1ffb3
  nop dword ptr [rax]
L20108:
  minss xmm8, dword ptr [rip + num_43148]  # 0.08
  jmp L1ffe5
L20116:
  xor edi, edi
  xor esi, esi
  xor r14d, r14d
  xor eax, eax
  xor r13d, r13d
  jmp L1ffc9
  mov rcx, r13
  mov rbx, rax
  call fn_34dd0
  mov rcx, r14
  call fn_35f20
  mov rcx, rbx
  call _Unwind_Resume
  nop 

  .section ".text$_ZN12_GLOBAL__N_1L4initEv!20150","x"
  .linkonce discard
  .p2align 4

# ---- ewan_fit  (5719 bytes)
ewan_fit:
  push r15
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x258
  movups xmmword ptr [rsp + 0x1c0], xmm6
  movups xmmword ptr [rsp + 0x1d0], xmm7
  movups xmmword ptr [rsp + 0x1e0], xmm8
  movups xmmword ptr [rsp + 0x1f0], xmm9
  movups xmmword ptr [rsp + 0x200], xmm10
  movups xmmword ptr [rsp + 0x210], xmm11
  movups xmmword ptr [rsp + 0x220], xmm12
  movups xmmword ptr [rsp + 0x230], xmm13
  movups xmmword ptr [rsp + 0x240], xmm14
  mov rax, qword ptr [rcx + 0xc0]
  mov qword ptr [rsp + 0x2a8], rdx
  mov rbx, rcx
  mov r12, r9
  mov qword ptr [rsp + 0x2b0], r8
  mov qword ptr [rcx], rdx
  mov qword ptr [rcx + 8], r8
  mov dword ptr [rcx + 0x170], 0
  mov byte ptr [rcx + 0xd8], 0
  mov dword ptr [rcx + 0xb8], 0
  cmp rax, qword ptr [rcx + 0xc8]
  je L20201
  mov qword ptr [rcx + 0xc8], rax
L20201:
  mov rbp, qword ptr [rbx + 0x178]
  mov rdi, qword ptr [rbx + 0x180]
  cmp rbp, rdi
  je L20249
  mov rsi, rbp
  .byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr [rax + rax]
L20220:
  mov rcx, qword ptr [rsi]
  lea rax, [rsi + 0x10]
  cmp rcx, rax
  je L20239
  mov rax, qword ptr [rsi + 0x10]
  lea rdx, [rax + 1]
  call _ZdlPvy
L20239:
  add rsi, 0x20
  cmp rdi, rsi
  jne L20220
  mov qword ptr [rbx + 0x180], rbp
L20249:
  mov rax, qword ptr [rbx + 0x28]
  cmp rax, qword ptr [rbx + 0x30]
  je L20257
  mov qword ptr [rbx + 0x30], rax
L20257:
  mov rax, qword ptr [rsp + 0x2b0]
  mov rdx, qword ptr [rax + 0x18]
  mov rax, qword ptr [rax + 0x20]
  mov rsi, rax
  mov qword ptr [rsp + 0x30], rax
  sub rsi, rdx
  mov rbp, rsi
  sar rbp, 2
  je L2029f
  mov rax, qword ptr [rsp + 0x2b0]
  mov rdi, qword ptr [rsp + 0x2b0]
  mov rax, qword ptr [rax + 8]
  sub rax, qword ptr [rdi]
  sar rax, 5
  cmp rax, rbp
  je L20328
L2029f:
  mov qword ptr [rsp + 0x20], 0x15
  mov r8, qword ptr [r12 + 8]
  xor edx, edx
  mov rcx, r12
  lea r9, [rip + str_428b2]  # 'the rig is incomplete'
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEyyPKcy
L202be:
  xor eax, eax
L202c0:
  movups xmm6, xmmword ptr [rsp + 0x1c0]
  movups xmm7, xmmword ptr [rsp + 0x1d0]
  movups xmm8, xmmword ptr [rsp + 0x1e0]
  movups xmm9, xmmword ptr [rsp + 0x1f0]
  movups xmm10, xmmword ptr [rsp + 0x200]
  movups xmm11, xmmword ptr [rsp + 0x210]
  movups xmm12, xmmword ptr [rsp + 0x220]
  movups xmm13, xmmword ptr [rsp + 0x230]
  movups xmm14, xmmword ptr [rsp + 0x240]
  add rsp, 0x258
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  pop r15
  ret 
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L20328:
  mov rax, qword ptr [rdi + 0x38]
  sub rax, qword ptr [rdi + 0x30]
  sar rax, 4
  cmp rax, rbp
  jne L2029f
  movabs rcx, 0xaaaaaaaaaaaaaaab
  mov rax, qword ptr [rdi + 0x50]
  sub rax, qword ptr [rdi + 0x48]
  sar rax, 2
  imul rax, rcx
  cmp rax, rbp
  jne L2029f
  cmp dword ptr [rdx], -1
  jne L2029f
  lea rax, [rsp + 0x1a0]
  lea rcx, [rbx + 0x10]
  mov rdx, rbp
  mov dword ptr [rsp + 0x1a0], 0xffffffff
  mov r8, rax
  mov qword ptr [rsp + 0x40], rax
  call fn_36110
  mov rax, qword ptr [rsp + 0x2a8]
  mov edi, dword ptr [rax + 0xc]
  test edi, edi
  je L204e5
  lea rax, [rbx + 0x178]
  mov qword ptr [rsp + 0x50], rsi
  xor r15d, r15d
  mov r13, qword ptr [rsp + 0x2a8]
  mov qword ptr [rsp + 0x48], rax
  mov r9, rbx
  mov qword ptr [rsp + 0x2b8], r12
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L203d0:
  mov rax, qword ptr [rsp + 0x2b0]
  mov qword ptr [rsp + 0x38], r15
  mov r14, r15
  xor edi, edi
  mov qword ptr [rsp + 0x2a0], r9
  shl r14, 5
  lea rbx, [r15*4]
  mov r12, 0xffffffffffffffff
  mov rsi, qword ptr [rax]
L20400:
  mov r8, qword ptr [rsi + 8]
  test r8, r8
  je L20481
  mov rax, qword ptr [r13 + 0x30]
  mov r15, qword ptr [rsi]
  add rax, r14
  cmp r8, qword ptr [rax + 8]
  je L20640
L2041d:
  add r8, r15
  cmp r15, r8
  je L206e0
  mov rcx, r15
  xor edx, edx
  .byte 0x66,0x90  # nop 
L20430:
  movsx r9d, byte ptr [rcx]
  mov eax, r9d
  lea r10d, [r9 - 0x41]
  add r9d, 0x20
  movzx eax, al
  cmp r10b, 0x19
  cmovbe eax, r9d
  add rcx, 1
  add eax, edx
  mov edx, eax
  shl edx, 0xa
  add eax, edx
  mov edx, eax
  shr edx, 6
  xor edx, eax
  cmp rcx, r8
  jne L20430
  lea edx, [rdx + rdx*8]
  mov eax, edx
  shr eax, 0xb
  xor eax, edx
  mov edx, eax
  shl edx, 0xf
  add eax, edx
L20474:
  mov rdx, qword ptr [r13 + 0x18]
  cmp dword ptr [rdx + rbx], eax
  je L2065d
L20481:
  add rdi, 1
  add rsi, 0x20
  cmp rdi, rbp
  jae L20671
L20492:
  test r12d, r12d
  js L20400
  mov r15, qword ptr [rsp + 0x38]
  mov r9, qword ptr [rsp + 0x2a0]
L204a8:
  mov rax, qword ptr [r9 + 0x10]
  lea rax, [rax + r12*4]
  mov r11d, dword ptr [rax]
  test r11d, r11d
  jns L20690
  mov dword ptr [rax], r15d
  add dword ptr [r9 + 0x170], 1
L204c7:
  add r15, 1
  cmp r15d, dword ptr [r13 + 0xc]
  jb L203d0
  mov rsi, qword ptr [rsp + 0x50]
  mov r12, qword ptr [rsp + 0x2b8]
  mov rbx, r9
L204e5:
  mov rdi, qword ptr [rsp + 0x40]
  lea rdx, [rip + str_428c8]  # 'skel_pelvis'
  mov rcx, rdi
  call fn_2910
  mov rcx, qword ptr [rbx + 8]
  mov rdx, rdi
  call fn_2760
  mov rcx, rdi
  mov dword ptr [rbx + 0xac], eax
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  lea rdx, [rip + str_425fe]  # 'skel_spine_root'
  mov rcx, rdi
  call fn_2910
  mov rcx, qword ptr [rbx + 8]
  mov rdx, rdi
  call fn_2760
  mov rcx, rdi
  mov dword ptr [rbx + 0xb0], eax
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  movsxd rax, dword ptr [rbx + 0xac]
  test eax, eax
  js L209c8
  cmp dword ptr [rbx + 0x170], 7
  jle L209c8
  movsxd rdx, dword ptr [rbx + 0xb0]
  test edx, edx
  js L20581
  mov rdi, qword ptr [rsp + 0x2b0]
  mov rcx, qword ptr [rdi + 0x18]
  mov eax, dword ptr [rcx + rax*4]
  cmp dword ptr [rcx + rdx*4], eax
  je L20581
  mov dword ptr [rbx + 0xb0], 0xffffffff
L20581:
  test rsi, rsi
  js L21731
  mov rcx, rbp
  xor r13d, r13d
  call _Znwy
  mov r8, rbp
  xor edx, edx
  lea rsi, [rax + rbp]
  mov rcx, rax
  mov rdi, rax
  mov qword ptr [rsp + 0x38], rax
  mov qword ptr [rsp + 0x120], rax
  mov qword ptr [rsp + 0x130], rsi
  call memset
  mov rax, qword ptr [rsp + 0x2a8]
  mov r9, qword ptr [rbx + 0x10]
  mov r8, rdi
  mov qword ptr [rsp + 0x128], rsi
  mov eax, dword ptr [rax + 0x10]
  mov ecx, eax
  mov dword ptr [rsp + 0x30], eax
  and ecx, 2
  jmp L205f5
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L205e8:
  add r13, 1
  cmp rbp, r13
  je L20704
L205f5:
  mov r10d, dword ptr [r9 + r13*4]
  test r10d, r10d
  js L205e8
  test r13d, r13d
  js L205e8
  movsxd rax, r13d
  lea rdx, [r8 + rax]
  cmp byte ptr [rdx], 0
  jne L205e8
  mov byte ptr [rdx], 1
  test ecx, ecx
  je L205e8
  mov rdi, qword ptr [rsp + 0x2b0]
  mov r10, qword ptr [rdi + 0x18]
  jmp L2062b
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L20628:
  mov byte ptr [rdx], 1
L2062b:
  movsxd rax, dword ptr [r10 + rax*4]
  test eax, eax
  js L205e8
  lea rdx, [r8 + rax]
  cmp byte ptr [rdx], 0
  je L20628
  jmp L205e8
  .byte 0x66,0x90  # nop 
L20640:
  mov rdx, qword ptr [rax]
  mov rcx, r15
  mov qword ptr [rsp + 0x30], r8
  call memcmp
  mov r8, qword ptr [rsp + 0x30]
  test eax, eax
  jne L2041d
L2065d:
  movsxd r12, edi
  add rdi, 1
  add rsi, 0x20
  cmp rdi, rbp
  jb L20492
L20671:
  mov r15, qword ptr [rsp + 0x38]
  mov r9, qword ptr [rsp + 0x2a0]
  test r12d, r12d
  jns L204a8
  .byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr [rax + rax]
L20690:
  mov rcx, qword ptr [r9 + 0x180]
  add r14, qword ptr [r13 + 0x30]
  mov qword ptr [rsp + 0x2a0], r9
  cmp rcx, qword ptr [r9 + 0x188]
  je L206e7
  lea rax, [rcx + 0x10]
  mov r8, qword ptr [r14 + 8]
  mov qword ptr [rcx], rax
  mov rdx, qword ptr [r14]
  add r8, rdx
  call fn_27f0
  mov r9, qword ptr [rsp + 0x2a0]
  add qword ptr [r9 + 0x180], 0x20
  jmp L204c7
  .byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr [rax + rax]
L206e0:
  xor eax, eax
  jmp L20474
L206e7:
  mov rdx, rcx
  mov rcx, qword ptr [rsp + 0x48]
  mov r8, r14
  call fn_35040
  mov r9, qword ptr [rsp + 0x2a0]
  jmp L204c7
L20704:
  test ecx, ecx
  je L2071c
  movsxd rax, dword ptr [rbx + 0xb0]
  test eax, eax
  js L2071c
  mov rdi, qword ptr [rsp + 0x38]
  mov byte ptr [rdi + rax], 1
L2071c:
  mov rdx, qword ptr [rbx + 0x30]
  lea rdi, [rbx + 0x28]
  xor esi, esi
  jmp L20739
  .byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop dword ptr [rax + rax]
L20730:
  add rsi, 1
  cmp rsi, r13
  jae L20761
L20739:
  mov rax, qword ptr [rsp + 0x38]
  cmp byte ptr [rax + rsi], 0
  je L20730
  mov dword ptr [rsp + 0x1a0], esi
  cmp rdx, qword ptr [rbx + 0x38]
  je L209dc
  mov dword ptr [rdx], esi
  add rdx, 4
  mov qword ptr [rbx + 0x30], rdx
  jmp L20730
L20761:
  sub rdx, qword ptr [rbx + 0x28]
  cmp rdx, 0x280
  ja L209fa
  mov rcx, qword ptr [rbx + 0x48]
  mov rdx, qword ptr [rbx + 0x40]
  mov rax, rcx
  sub rax, rdx
  sar rax, 4
  cmp rax, r13
  jb L20b58
  cmp r13, rax
  jae L207a5
  mov rax, r13
  shl rax, 4
  add rdx, rax
  cmp rcx, rdx
  je L207a5
  mov qword ptr [rbx + 0x48], rdx
L207a5:
  lea rcx, [rbx + 0x90]
  mov rdx, r13
  lea r15, [rsp + 0x120]
  call fn_349c0
  mov rdi, qword ptr [rsp + 0x40]
  movups xmm6, xmmword ptr [rip + num_43030]  # 0
  lea rcx, [rbx + 0x58]
  mov rdx, r13
  mov r8, rdi
  movups xmmword ptr [rsp + 0x1a0], xmm6
  call fn_34230
  lea rcx, [rbx + 0x70]
  mov r8, rdi
  mov rdx, r13
  movups xmmword ptr [rsp + 0x1a0], xmm6
  call fn_34230
  mov rax, qword ptr [rsp + 0x2b0]
  mov qword ptr [rsp + 0x50], r13
  xor esi, esi
  mov r9, rbx
  mov qword ptr [rsp + 0x2b8], r12
  mov r10, qword ptr [rsp + 0x2b0]
  mov dword ptr [rbx + 0x88], 0
  mov r15, qword ptr [rax + 0x18]
  lea rax, [rsp + 0xc0]
  mov qword ptr [rsp + 0x30], rax
  lea rax, [rsp + 0xa0]
  mov qword ptr [rsp + 0x68], rax
  lea rax, [rsp + 0xb0]
  mov qword ptr [rsp + 0x48], rax
  mov qword ptr [rsp + 0x58], r15
  jmp L20892
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L20858:
  movdqu xmm0, xmmword ptr [rdx + r14]
  add r12, r15
  movups xmmword ptr [r13 + r14], xmm0
  movss xmm0, dword ptr [r12 + 8]
  movq xmm1, qword ptr [r12]
L20874:
  mov rax, qword ptr [rsp + 0x50]
  add rbp, r15
  add rsi, 1
  movlps qword ptr [rbp], xmm1
  movss dword ptr [rbp + 8], xmm0
  cmp rsi, rax
  jae L20a2e
L20892:
  mov rax, qword ptr [rsp + 0x58]
  movsxd rdi, dword ptr [rax + rsi*4]
  cmp edi, esi
  jge L20b2f
  mov r14, rsi
  lea rax, [rsi + rsi*2]
  mov r13, qword ptr [r9 + 0x40]
  mov rdx, qword ptr [r10 + 0x30]
  mov rbp, qword ptr [r9 + 0x90]
  mov r12, qword ptr [r10 + 0x48]
  shl r14, 4
  lea r15, [rax*4]
  test edi, edi
  js L20858
  mov rbx, rdi
  mov r8, qword ptr [rsp + 0x68]
  mov rcx, qword ptr [rsp + 0x30]
  mov qword ptr [rsp + 0x2b0], r10
  shl rbx, 4
  mov qword ptr [rsp + 0x2a0], r9
  add rbx, r13
  mov qword ptr [rsp + 0x60], rax
  movdqu xmm5, xmmword ptr [rbx]
  movups xmmword ptr [rsp + 0xb0], xmm5
  movdqu xmm4, xmmword ptr [rdx + r14]
  mov rdx, qword ptr [rsp + 0x48]
  movups xmmword ptr [rsp + 0xa0], xmm4
  call fn_1d3c0
  mov rdx, qword ptr [rsp + 0x48]
  mov rcx, qword ptr [rsp + 0x30]
  movdqu xmm3, xmmword ptr [rsp + 0xc0]
  movups xmmword ptr [rsp + 0xb0], xmm3
  call fn_1d700
  mov rax, qword ptr [rsp + 0x60]
  movdqu xmm0, xmmword ptr [rsp + 0xc0]
  lea rcx, [rsp + 0xe8]
  mov rdx, qword ptr [rsp + 0x30]
  lea r8, [rsp + 0x90]
  mov rax, qword ptr [r12 + rax*4]
  movups xmmword ptr [r13 + r14], xmm0
  movdqu xmm2, xmmword ptr [rbx]
  mov qword ptr [rsp + 0x90], rax
  mov eax, dword ptr [r12 + r15 + 8]
  movups xmmword ptr [rsp + 0xc0], xmm2
  mov dword ptr [rsp + 0x98], eax
  call fn_1d440
  lea rax, [rdi + rdi*2]
  movq xmm0, qword ptr [rsp + 0xe8]
  mov r10, qword ptr [rsp + 0x2b0]
  lea rax, [rbp + rax*4]
  mov r9, qword ptr [rsp + 0x2a0]
  movq xmm1, qword ptr [rax]
  addps xmm1, xmm0
  movss xmm0, dword ptr [rsp + 0xf0]
  addss xmm0, dword ptr [rax + 8]
  jmp L20874
L209c8:
  lea rdx, [rip + str_428d8]  # "too few of the clip's bones are on this body"
  mov rcx, r12
  call fn_1ff0
  jmp L202be
L209dc:
  mov r8, qword ptr [rsp + 0x40]
  mov rcx, rdi
  lea r15, [rsp + 0x120]
  call fn_36440
  mov rdx, qword ptr [rbx + 0x30]
  jmp L20730
L209fa:
  lea rdx, [rip + str_42905]  # 'too many bones'
  mov rcx, r12
  lea r15, [rsp + 0x120]
  call fn_1ff0
L20a11:
  xor eax, eax
L20a13:
  mov rcx, qword ptr [rsp + 0x38]
  mov rdx, r13
  mov byte ptr [rsp + 0x30], al
  call _ZdlPvy
  movzx eax, byte ptr [rsp + 0x30]
  jmp L202c0
L20a2e:
  lea rdi, [rip + str_4212f]  # 'skel_l_foot'
  mov r13, rax
  lea rax, [rip + str_42153]  # 'skel_r_foot'
  mov rbx, r9
  movq xmm7, rax
  movq xmm0, rdi
  lea rax, [rip + str_4215f]  # 'skel_r_toe0'
  mov r12, qword ptr [rsp + 0x2b8]
  punpcklqdq xmm0, xmm7
  lea rdi, [rip + str_42147]  # 'skel_l_toe0'
  movq xmm7, rax
  lea rax, [rsp + 0x180]
  movups xmmword ptr [rsp + 0x180], xmm0
  movq xmm0, rdi
  lea rdi, [rsp + 0x120]
  mov qword ptr [rsp + 0x30], rax
  punpcklqdq xmm0, xmm7
  mov rsi, rax
  movss xmm7, dword ptr [rip + str_43120]
  movups xmmword ptr [rsp + 0x190], xmm0
L20aa4:
  mov r14, qword ptr [rsp + 0x40]
  mov rdx, qword ptr [rsi]
  mov r15, rdi
  mov rcx, r14
  call fn_2910
  mov rcx, qword ptr [rbx + 8]
  mov rdx, r14
  call fn_2760
  mov rcx, r14
  movsxd rbp, eax
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  test ebp, ebp
  js L20aee
  mov r8, qword ptr [rbx + 0x90]
  lea rax, [rbp + rbp*2]
  lea rax, [r8 + rax*4]
  movss xmm0, dword ptr [rax + 8]
  minss xmm0, xmm7
  movups xmm7, xmm0
L20aee:
  mov rax, qword ptr [rsp + 0x40]
  add rsi, 8
  cmp rsi, rax
  jne L20aa4
  movsxd rax, dword ptr [rbx + 0xac]
  mov rcx, qword ptr [rbx + 0x90]
  lea rax, [rax + rax*2]
  lea rax, [rcx + rax*4]
  movss xmm0, dword ptr [rax + 8]
  mov rax, qword ptr [rsp + 0x2a8]
  test byte ptr [rax + 0x10], 2
  jne L20b74
L20b25:
  mov eax, 1
  jmp L20a13
L20b2f:
  mov r12, qword ptr [rsp + 0x2b8]
  lea rdx, [rip + str_42918]  # 'a bone comes before its parent'
  mov r13, qword ptr [rsp + 0x50]
  lea r15, [rsp + 0x120]
  mov rcx, r12
  call fn_1ff0
  jmp L20a11
L20b58:
  mov rdx, r13
  lea rcx, [rbx + 0x40]
  lea r15, [rsp + 0x120]
  sub rdx, rax
  call fn_34390
  jmp L207a5
L20b74:
  subss xmm0, xmm7
  comiss xmm0, dword ptr [rip + num_43150]  # 0.4
  jbe L20ef2
  movss xmm1, dword ptr [rip + num_43154]  # 1.6
  comiss xmm1, xmm0
  jbe L20ef2
  mov rax, qword ptr [rsp + 0x2a8]
  mov rcx, qword ptr [rsp + 0x2b0]
  lea r15, [rsp + 0x120]
  divss xmm0, dword ptr [rax + 4]
  movss dword ptr [rbx + 0xb4], xmm0
  call fn_24000
  test eax, eax
  je L2171d
  shr eax, 0x1f
  mov rbp, qword ptr [rbx + 0x28]
  mov byte ptr [rbx + 0xd8], al
  mov rax, qword ptr [rbx + 0x30]
  mov qword ptr [rsp + 0x48], rax
  cmp rax, rbp
  je L20f1b
  movss xmm14, dword ptr [rip + num_4303c]  # 1
  jmp L20e9b
L20bf5:
  mov r15, qword ptr [rsp + 0x40]
  mov rdx, r14
  mov rcx, r15
  call fn_1e3c0
  mov rcx, qword ptr [rbx + 8]
  mov rdx, r15
  mov qword ptr [rsp + 0x40], r15
  call fn_2760
  mov rcx, qword ptr [rsp + 0x40]
  mov r15d, eax
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
L20c23:
  mov rcx, qword ptr [rsp + 0x30]
  movups xmm10, xmm6
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  test edi, edi
  js L20c44
  movsxd rax, edi
  shl rax, 4
  add rax, qword ptr [rbx + 0x58]
  movups xmm10, xmmword ptr [rax]
L20c44:
  lea rdx, [rip + str_42990]  # '_hand'
  mov r9d, 5
  xor r8d, r8d
  mov rcx, r14
  call _ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4findEPKcyy
  mov rdx, rax
  mov eax, 1
  cmp rdx, -1
  je L21609
L20c6e:
  test r12d, r12d
  js L20e7d
  mov byte ptr [rsp + 0x50], al
  mov rax, qword ptr [rsp + 0x2a8]
  movsxd rdx, r12d
  lea r12, [rsp + 0x90]
  lea rcx, [rdx + rdx*2]
  mov rdx, qword ptr [rax + 0x48]
  lea r14, [rdx + rcx*4]
  mov rcx, r12
  mov rdx, qword ptr [r14]
  mov qword ptr [rsp + 0x90], rdx
  mov edx, dword ptr [r14 + 8]
  mov dword ptr [rsp + 0x98], edx
  call fn_1d390
  movss xmm7, dword ptr [rip + num_43128]  # 0.5
  movzx eax, byte ptr [rsp + 0x50]
  comiss xmm7, xmm0
  ja L20f0e
  test r15d, r15d
  js L21627
  mov rdx, qword ptr [rbx + 0x90]
  movsxd rcx, r15d
  lea rax, [rsi + rsi*2]
  lea rcx, [rcx + rcx*2]
  lea rax, [rdx + rax*4]
  lea rdx, [rdx + rcx*4]
L20cf1:
  movq xmm7, qword ptr [rdx]
  movq xmm0, qword ptr [rax]
  movss xmm8, dword ptr [rdx + 8]
  subss xmm8, dword ptr [rax + 8]
  subps xmm7, xmm0
L20d08:
  movss dword ptr [rsp + 0xe0], xmm8
  mov rcx, r12
  mov eax, dword ptr [rsp + 0xe0]
  movlps qword ptr [rsp + 0xd8], xmm7
  mov dword ptr [rsp + 0x98], eax
  movq qword ptr [rsp + 0x90], xmm7
  call fn_1d390
  comiss xmm0, dword ptr [rip + num_43134]  # 0.001
  jbe L20e7d
  cmp byte ptr [rbx + 0xd8], 0
  movss xmm9, dword ptr [r14]
  movss xmm12, dword ptr [r14 + 4]
  movss xmm13, dword ptr [r14 + 8]
  je L20d70
  movss xmm1, dword ptr [rip + num_43020]  # -0
  xorps xmm9, xmm1
  xorps xmm12, xmm1
L20d70:
  movups xmm1, xmm14
  lea rdi, [rsp + 0xc0]
  lea rcx, [rsp + 0x104]
  mov r8, r12
  movups xmmword ptr [rsp + 0xc0], xmm10
  divss xmm1, xmm0
  mov rdx, rdi
  movups xmm0, xmm1
  mulss xmm1, xmm8
  shufps xmm0, xmm0, 0xe0
  mulps xmm0, xmm7
  movdqu xmm7, xmm10
  movss dword ptr [rsp + 0x100], xmm1
  mov eax, dword ptr [rsp + 0x100]
  movlps qword ptr [rsp + 0xf8], xmm0
  movq qword ptr [rsp + 0x90], xmm0
  mov dword ptr [rsp + 0x98], eax
  call fn_1d440
  movss xmm4, dword ptr [rip + num_430dc]  # -0.999
  movss xmm3, dword ptr [rsp + 0x104]
  movss xmm2, dword ptr [rsp + 0x108]
  movss xmm11, dword ptr [rsp + 0x10c]
  movups xmm10, xmm3
  mulss xmm10, xmm9
  movups xmm0, xmm2
  mulss xmm0, xmm12
  addss xmm10, xmm0
  movups xmm0, xmm11
  mulss xmm0, xmm13
  addss xmm10, xmm0
  comiss xmm4, xmm10
  jbe L2164c
L20e2a:
  movups xmm0, xmm6
L20e2d:
  lea r12, [rsp + 0xb0]
  lea r8, [rsp + 0xa0]
  mov rcx, rdi
  movups xmmword ptr [rsp + 0xb0], xmm0
  mov rdx, r12
  movups xmmword ptr [rsp + 0xa0], xmm7
  call fn_1d3c0
  mov rdx, r12
  mov rcx, rdi
  movdqu xmm7, xmmword ptr [rsp + 0xc0]
  movups xmmword ptr [rsp + 0xb0], xmm7
  call fn_1d700
  movups xmm10, xmmword ptr [rsp + 0xc0]
L20e7d:
  mov rax, rsi
  shl rax, 4
  add rax, qword ptr [rbx + 0x58]
  movups xmmword ptr [rax], xmm10
L20e8c:
  add rbp, 4
  cmp qword ptr [rsp + 0x48], rbp
  je L20f1b
L20e9b:
  movsxd rsi, dword ptr [rbp]
  mov rdi, qword ptr [rsp + 0x2b0]
  lea r15, [rsp + 0x120]
  mov rcx, qword ptr [rsp + 0x30]
  mov rax, rsi
  shl rax, 5
  add rax, qword ptr [rdi]
  mov r14, rax
  mov rax, qword ptr [rbx + 0x10]
  mov rdx, r14
  mov r12d, dword ptr [rax + rsi*4]
  mov rax, qword ptr [rdi + 0x18]
  mov edi, dword ptr [rax + rsi*4]
  call fn_1e3c0
  cmp qword ptr [rsp + 0x188], 0
  jne L20bf5
  mov r15d, 0xffffffff
  jmp L20c23
L20ef2:
  lea rdx, [rip + str_42938]  # "the body's hip height reads wrong"
  mov rcx, r12
  lea r15, [rsp + 0x120]
  call fn_1ff0
  jmp L20a11
L20f0e:
  test al, al
  je L20e8c
  jmp L20e7d
L20f1b:
  mov rax, qword ptr [rsp + 0x2a8]
  test byte ptr [rax + 0x10], 2
  je L20b25
  mov byte ptr [rbx + 0x8c], 0
  mov rcx, rbx
  lea r15, [rsp + 0x120]
  call fn_1e9c0
  mov rcx, rbx
  call fn_1fa10
  mov rcx, rbx
  call fn_217b0
  mov rax, qword ptr [rsp + 0x2a8]
  mov byte ptr [rbx + 0x8c], 1
  test byte ptr [rax + 0x10], 2
  je L20b25
  lea rax, [rbx + 0xc0]
  lea rdi, [rip + str_4237d]  # 'skel_l_'
  movss xmm8, dword ptr [rip + num_430b4]  # 0.15
  mov qword ptr [rsp + 0x80], rax
  lea rax, [rip + str_42385]  # 'skel_r_'
  movq xmm0, rdi
  lea r14, [rsp + 0x140]
  movq xmm6, rax
  lea rax, [rsp + 0x110]
  mov qword ptr [rsp + 0x70], rax
  punpcklqdq xmm0, xmm6
  movups xmmword ptr [rsp + 0x110], xmm0
L20fbe:
  mov rax, qword ptr [rsp + 0x70]
  mov byte ptr [rsp + 0x58], 0
  mov r12d, 0x30
  mov rax, qword ptr [rax]
  mov qword ptr [rsp + 0x50], rax
L20fd6:
  mov edi, 0x30
  lea rsi, [rsp + 0x160]
L20fe3:
  mov rdx, qword ptr [rsp + 0x50]
  mov rcx, r14
  call fn_2910
  movabs rax, 0x3fffffffffffffff
  sub rax, qword ptr [rsp + 0x148]
  cmp rax, 5
  jbe L21711
  mov r8d, 6
  lea rdx, [rip + str_423b3]  # 'finger'
  mov rcx, r14
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
  mov rdx, rax
  mov rcx, rsi
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1EOS4_
  mov dword ptr [rsp + 0x20], r12d
  xor r8d, r8d
  mov rcx, rsi
  mov rdx, qword ptr [rsp + 0x168]
  mov r9d, 1
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE14_M_replace_auxEyyyc
  lea rbp, [rsp + 0x190]
  lea rcx, [rax + 0x10]
  mov r8, qword ptr [rax + 8]
  mov qword ptr [rsp + 0x180], rbp
  mov rdx, qword ptr [rax]
  cmp rdx, rcx
  je L21203
  mov qword ptr [rsp + 0x180], rdx
  mov rdx, qword ptr [rax + 0x10]
  mov qword ptr [rsp + 0x190], rdx
L21082:
  mov rdx, qword ptr [rax + 8]
  mov r9d, 1
  xor r8d, r8d
  mov qword ptr [rsp + 0x188], rdx
  mov qword ptr [rax], rcx
  mov rcx, qword ptr [rsp + 0x30]
  mov qword ptr [rax + 8], 0
  mov byte ptr [rax + 0x10], 0
  mov rdx, qword ptr [rsp + 0x188]
  mov dword ptr [rsp + 0x20], edi
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE14_M_replace_auxEyyyc
  lea rcx, [rsp + 0x1b0]
  lea rdx, [rax + 0x10]
  mov r8, qword ptr [rax + 8]
  mov qword ptr [rsp + 0x1a0], rcx
  mov r9, qword ptr [rax]
  cmp r9, rdx
  je L211b0
  mov qword ptr [rsp + 0x1a0], r9
  mov rcx, qword ptr [rax + 0x10]
  mov qword ptr [rsp + 0x1b0], rcx
L210f4:
  mov rcx, qword ptr [rax + 8]
  mov qword ptr [rsp + 0x1a8], rcx
  mov qword ptr [rax], rdx
  mov rdx, qword ptr [rsp + 0x40]
  mov byte ptr [rax + 0x10], 0
  mov rcx, qword ptr [rbx + 8]
  mov qword ptr [rax + 8], 0
  call fn_2760
  mov rcx, qword ptr [rsp + 0x40]
  mov dword ptr [rsp + 0x48], eax
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  mov rcx, qword ptr [rsp + 0x30]
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  mov rcx, rsi
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  mov rcx, r14
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  movsxd rax, dword ptr [rsp + 0x48]
  test eax, eax
  js L21168
  mov rdx, qword ptr [rbx + 0x10]
  movzx ecx, byte ptr [rsp + 0x58]
  mov edx, dword ptr [rdx + rax*4]
  mov eax, 1
  test edx, edx
  cmovns ecx, eax
  mov byte ptr [rsp + 0x58], cl
L21168:
  add edi, 1
  cmp edi, 0x34
  jne L20fe3
  add r12d, 1
  cmp r12d, 0x35
  jne L20fd6
  cmp byte ptr [rsp + 0x58], 0
  je L212af
L2118d:
  add qword ptr [rsp + 0x70], 8
  mov rax, qword ptr [rsp + 0x70]
  cmp rax, r15
  jne L20fbe
  jmp L20b25
  .byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr cs:[rax + rax]
L211b0:
  add r8, 1
  mov r10, rcx
  mov r9, rdx
  cmp r8d, 8
  jae L2127b
L211c4:
  xor ecx, ecx
  test r8b, 4
  je L211d7
  mov ecx, dword ptr [r9]
  mov dword ptr [r10], ecx
  mov ecx, 4
L211d7:
  test r8b, 2
  je L211eb
  movzx r11d, word ptr [r9 + rcx]
  mov word ptr [r10 + rcx], r11w
  add rcx, 2
L211eb:
  and r8d, 1
  je L210f4
  movzx r8d, byte ptr [r9 + rcx]
  mov byte ptr [r10 + rcx], r8b
  jmp L210f4
L21203:
  add r8, 1
  mov r10, rbp
  mov rdx, rcx
  cmp r8d, 8
  jae L21254
L21213:
  xor r9d, r9d
  test r8b, 4
  je L21228
  mov r9d, dword ptr [rdx]
  mov dword ptr [r10], r9d
  mov r9d, 4
L21228:
  test r8b, 2
  je L2123c
  movzx r11d, word ptr [rdx + r9]
  mov word ptr [r10 + r9], r11w
  add r9, 2
L2123c:
  and r8d, 1
  je L21082
  movzx edx, byte ptr [rdx + r9]
  mov byte ptr [r10 + r9], dl
  jmp L21082
L21254:
  mov r11d, r8d
  xor edx, edx
  and r11d, 0xfffffff8
L2125d:
  mov r9d, edx
  add edx, 8
  mov r10, qword ptr [rcx + r9]
  mov qword ptr [rbp + r9], r10
  cmp edx, r11d
  jb L2125d
  lea r10, [rbp + rdx]
  add rdx, rcx
  jmp L21213
L2127b:
  mov qword ptr [rsp + 0x48], rax
  mov r11d, r8d
  xor r9d, r9d
  and r11d, 0xfffffff8
L2128a:
  mov r10d, r9d
  add r9d, 8
  mov rax, qword ptr [rdx + r10]
  mov qword ptr [rcx + r10], rax
  cmp r9d, r11d
  jb L2128a
  lea r10, [rcx + r9]
  mov rax, qword ptr [rsp + 0x48]
  add r9, rdx
  jmp L211c4
L212af:
  mov rdi, qword ptr [rsp + 0x30]
  mov rdx, qword ptr [rsp + 0x50]
  mov rcx, rdi
  call fn_2910
  lea rdx, [rip + str_42395]  # 'hand'
  mov rcx, rdi
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6appendEPKc
  mov rdi, qword ptr [rsp + 0x40]
  mov rdx, rax
  mov rcx, rdi
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1EOS4_
  mov rcx, qword ptr [rbx + 8]
  mov rdx, rdi
  call fn_2760
  xor edx, edx
  test eax, eax
  cmovs eax, edx
  mov rdx, qword ptr [rbx + 0x10]
  cdqe 
  mov eax, dword ptr [rdx + rax*4]
  test eax, eax
  js L216f8
  mov rcx, qword ptr [rsp + 0x40]
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  mov rcx, qword ptr [rsp + 0x30]
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  lea rax, [rip + fit_table_47b80]
  mov dword ptr [rsp + 0x58], 0x30
  movss xmm7, dword ptr [rip + num_43158]  # 0.00872665
  mov qword ptr [rsp + 0x78], rax
  movss xmm6, dword ptr [rip + num_43020]  # -0
L2133c:
  mov rax, qword ptr [rsp + 0x78]
  mov edi, 0x30
  mov qword ptr [rsp + 0x48], rax
L2134b:
  mov rdx, qword ptr [rsp + 0x50]
  mov rcx, r14
  call fn_2910
  lea rdx, [rip + str_423b3]  # 'finger'
  mov rcx, r14
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6appendEPKc
  mov rdx, rax
  mov rcx, rsi
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1EOS4_
  mov eax, dword ptr [rsp + 0x58]
  xor r8d, r8d
  mov rcx, rsi
  mov rdx, qword ptr [rsp + 0x168]
  mov r9d, 1
  mov dword ptr [rsp + 0x20], eax
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE14_M_replace_auxEyyyc
  mov qword ptr [rsp + 0x180], rbp
  mov rdx, qword ptr [rax]
  lea rcx, [rax + 0x10]
  mov r8, qword ptr [rax + 8]
  cmp rdx, rcx
  je L2157a
  mov qword ptr [rsp + 0x180], rdx
  mov rdx, qword ptr [rax + 0x10]
  mov qword ptr [rsp + 0x190], rdx
L213c3:
  mov rdx, qword ptr [rax + 8]
  mov r12, qword ptr [rsp + 0x40]
  mov r8d, edi
  mov qword ptr [rsp + 0x188], rdx
  mov rdx, qword ptr [rsp + 0x30]
  mov qword ptr [rax], rcx
  mov rcx, r12
  mov qword ptr [rax + 8], 0
  mov byte ptr [rax + 0x10], 0
  call fn_3e1f0
  mov rcx, qword ptr [rbx + 8]
  mov rdx, r12
  mov qword ptr [rsp + 0x40], r12
  call fn_2760
  mov rcx, qword ptr [rsp + 0x40]
  mov r12d, eax
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  mov rcx, qword ptr [rsp + 0x30]
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  mov rcx, rsi
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  mov rcx, r14
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  test r12d, r12d
  js L2154b
  mov rax, qword ptr [rsp + 0x48]
  movss xmm0, dword ptr [rax]
  mov rax, qword ptr [rsp + 0x2a8]
  xorps xmm0, xmm6
  test byte ptr [rax + 0x10], 4
  je L21453
  mulss xmm0, xmm8
L21453:
  mulss xmm0, xmm7
  lea rdx, [rsp + 0x8c]
  lea r8, [rsp + 0x88]
  call sincosf
  mov rdx, qword ptr [rsp + 0x2b0]
  movsxd rax, r12d
  movss xmm1, dword ptr [rsp + 0x88]
  movss xmm0, dword ptr [rsp + 0x8c]
  shl rax, 4
  lea rcx, [rsp + 0xc0]
  lea r8, [rsp + 0xa0]
  add rax, qword ptr [rdx + 0x30]
  lea rdx, [rsp + 0xb0]
  mov qword ptr [rsp + 0x60], rcx
  movdqu xmm5, xmmword ptr [rax]
  unpcklps xmm0, xmm1
  mov qword ptr [rsp + 0x68], rdx
  movq qword ptr [rsp + 0xa8], xmm0
  movups xmmword ptr [rsp + 0xb0], xmm5
  mov qword ptr [rsp + 0xa0], 0
  call fn_1d3c0
  mov rdx, qword ptr [rsp + 0x68]
  mov rcx, qword ptr [rsp + 0x60]
  movdqu xmm4, xmmword ptr [rsp + 0xc0]
  movups xmmword ptr [rsp + 0xb0], xmm4
  call fn_1d700
  mov dword ptr [rsp + 0x1a0], r12d
  movdqu xmm3, xmmword ptr [rsp + 0xc0]
  mov rdx, qword ptr [rbx + 0xc8]
  movups xmmword ptr [rsp + 0x1a4], xmm3
  cmp rdx, qword ptr [rbx + 0xd0]
  je L215cb
  movdqu xmm5, xmmword ptr [rsp + 0x1a0]
  add rdx, 0x14
  movups xmmword ptr [rdx - 0x14], xmm5
  mov eax, dword ptr [rsp + 0x1b0]
  mov dword ptr [rdx - 4], eax
  mov qword ptr [rbx + 0xc8], rdx
L2154b:
  add edi, 1
  add qword ptr [rsp + 0x48], 4
  cmp edi, 0x34
  jne L2134b
  add dword ptr [rsp + 0x58], 1
  mov eax, dword ptr [rsp + 0x58]
  add qword ptr [rsp + 0x78], 0x10
  cmp eax, 0x35
  jne L2133c
  jmp L2118d
L2157a:
  lea r9, [r8 + 1]
  mov r10, rbp
  mov rdx, rcx
  cmp r9d, 8
  jae L215e2
L2158a:
  xor r8d, r8d
  test r9b, 4
  je L2159f
  mov r8d, dword ptr [rdx]
  mov dword ptr [r10], r8d
  mov r8d, 4
L2159f:
  test r9b, 2
  je L215b3
  movzx r11d, word ptr [rdx + r8]
  mov word ptr [r10 + r8], r11w
  add r8, 2
L215b3:
  and r9d, 1
  je L213c3
  movzx edx, byte ptr [rdx + r8]
  mov byte ptr [r10 + r8], dl
  jmp L213c3
L215cb:
  mov r8, qword ptr [rsp + 0x40]
  mov rcx, qword ptr [rsp + 0x80]
  call fn_35890
  jmp L2154b
L215e2:
  mov r10d, r9d
  xor edx, edx
  and r10d, 0xfffffff8
L215eb:
  mov r8d, edx
  add edx, 8
  mov r11, qword ptr [rcx + r8]
  mov qword ptr [rbp + r8], r11
  cmp edx, r10d
  jb L215eb
  lea r10, [rbp + rdx]
  add rdx, rcx
  jmp L2158a
L21609:
  xor r8d, r8d
  lea rdx, [rip + str_42996]  # '_finger'
  mov rcx, r14
  call _ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4findEPKcy
  cmp rax, -1
  setne al
  jmp L20c6e
L21627:
  test edi, edi
  js L216eb
  movsxd rax, edi
  imul rcx, rsi, 0xc
  mov rdx, qword ptr [rbx + 0x90]
  imul rax, rax, 0xc
  add rax, rdx
  add rdx, rcx
  jmp L20cf1
L2164c:
  movups xmm8, xmm2
  movups xmm4, xmm11
  addss xmm10, xmm14
  mulss xmm8, xmm13
  mulss xmm4, xmm12
  mulss xmm11, xmm9
  mulss xmm13, xmm3
  mulss xmm2, xmm9
  mulss xmm3, xmm12
  subss xmm8, xmm4
  subss xmm11, xmm13
  movups xmm0, xmm8
  mulss xmm0, xmm8
  subss xmm3, xmm2
  movups xmm1, xmm11
  mulss xmm1, xmm11
  movups xmm9, xmm3
  addss xmm0, xmm1
  movups xmm1, xmm3
  mulss xmm1, xmm3
  addss xmm0, xmm1
  movups xmm1, xmm10
  mulss xmm1, xmm10
  addss xmm0, xmm1
  call sqrtf
  comiss xmm0, dword ptr [rip + num_43010]  # 1e-06
  movups xmm2, xmm0
  jbe L20e2a
  movups xmm1, xmm8
  unpcklps xmm9, xmm10
  shufps xmm2, xmm2, 0
  unpcklps xmm1, xmm11
  movlhps xmm1, xmm9
  divps xmm1, xmm2
  movups xmm0, xmm1
  jmp L20e2d
L216eb:
  xorps xmm7, xmm7
  pxor xmm8, xmm8
  jmp L20d08
L216f8:
  mov rcx, qword ptr [rsp + 0x40]
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  mov rcx, qword ptr [rsp + 0x30]
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  jmp L2118d
L21711:
  lea rcx, [rip + str_420be]  # 'basic_string::append'
  call _ZSt20__throw_length_errorPKc
L2171d:
  lea rdx, [rip + str_42960]  # "can't tell which way the body's rest pose faces"
  mov rcx, r12
  call fn_1ff0
  jmp L20a11
L21731:
  lea rcx, [rip + str_420d8]  # 'cannot create std::vector larger than max_size()'
  call _ZSt20__throw_length_errorPKc
  mov rcx, qword ptr [rsp + 0x30]
  mov rbx, rax
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
L2174a:
  mov rcx, r15
  call fn_35d70
  mov rcx, rbx
  call _Unwind_Resume
L2175a:
  mov rbx, rax
  jmp L2174a
L2175f:
  mov rcx, qword ptr [rsp + 0x30]
  mov rbx, rax
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
L2176c:
  mov rcx, rsi
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
L21774:
  mov rcx, r14
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  jmp L2174a
  jmp L2175a
L21780:
  mov rbx, rax
  jmp L2176c
L21785:
  mov rbx, rax
  jmp L21774
  mov rcx, qword ptr [rsp + 0x30]
  mov rbx, rax
  lea r15, [rsp + 0x120]
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  jmp L2174a
  jmp L21780
  jmp L21785
  jmp L2175f

  .section ".text$_ZN12_GLOBAL__N_1L4initEv!217b0","x"
  .linkonce discard
  .p2align 4

# ---- fn_217b0  (10313 bytes)
fn_217b0:
  push r15
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x488
  movups xmmword ptr [rsp + 0x3e0], xmm6
  movups xmmword ptr [rsp + 0x3f0], xmm7
  movups xmmword ptr [rsp + 0x400], xmm8
  movups xmmword ptr [rsp + 0x410], xmm9
  movups xmmword ptr [rsp + 0x420], xmm10
  movups xmmword ptr [rsp + 0x430], xmm11
  movups xmmword ptr [rsp + 0x440], xmm12
  movups xmmword ptr [rsp + 0x450], xmm13
  movups xmmword ptr [rsp + 0x460], xmm14
  movups xmmword ptr [rsp + 0x470], xmm15
  mov rbx, qword ptr [rip + num_43118]  # nan
  pxor xmm0, xmm0
  mov rax, qword ptr [rcx]
  mov rsi, qword ptr [rcx + 8]
  mov qword ptr [rsp + 0x40], rax
  mov eax, dword ptr [rax + 8]
  mov qword ptr [rsp + 0x4d0], rcx
  mov qword ptr [rcx + 0x110], rbx
  mov dword ptr [rcx + 0x118], 0xffffffff
  mov qword ptr [rcx + 0x11c], 0
  mov dword ptr [rcx + 0x124], 0
  mov dword ptr [rsp + 0x144], eax
  mov rax, rcx
  mov rcx, qword ptr [rcx + 0x128]
  mov qword ptr [rsp + 0x70], rsi
  mov rdx, qword ptr [rax + 0x138]
  lea rsi, [rax + 0x128]
  mov qword ptr [rsp + 0x38c], 0
  mov dword ptr [rsp + 0x394], 0
  mov qword ptr [rsp + 0x380], rbx
  mov dword ptr [rsp + 0x388], 0xffffffff
  mov qword ptr [rsp + 0x3a8], 0
  mov qword ptr [rax + 0x138], 0
  movups xmmword ptr [rsp + 0x398], xmm0
  movups xmmword ptr [rax + 0x128], xmm0
  test rcx, rcx
  je L23d80
  sub rdx, rcx
  call _ZdlPvy
  mov rax, qword ptr [rsp + 0x4d0]
  mov rdx, qword ptr [rax + 0x110]
  mov eax, dword ptr [rax + 0x118]
L218fd:
  mov rdi, qword ptr [rsp + 0x4d0]
  mov dword ptr [rdi + 0xe8], eax
  mov rax, qword ptr [rdi + 0x11c]
  lea rcx, [rdi + 0xf8]
  mov qword ptr [rdi + 0xe0], rdx
  mov rdx, rsi
  mov qword ptr [rdi + 0xec], rax
  mov eax, dword ptr [rdi + 0x124]
  mov dword ptr [rdi + 0xf4], eax
  call fn_25e0
  mov eax, dword ptr [rsp + 0x144]
  lea edx, [rax - 8]
  cmp edx, 0x1768
  ja L222db
  mov rsi, qword ptr [rsp + 0x40]
  sub eax, 1
  pxor xmm0, xmm0
  xor r14d, r14d
  mov dword ptr [rsp + 0x148], eax
  mov eax, 0xffffffff
  lea r13, [rsp + 0x300]
  lea rbp, [rsp + 0x330]
  mov edx, dword ptr [rsi + 0x10]
  mov qword ptr [rsp + 0x388], rax
  movss xmm15, dword ptr [rip + num_43020]  # -0
  mov qword ptr [rsp + 0x3b8], rax
  lea rax, [rsp + 0x380]
  movq xmm7, qword ptr [rip + num_43128]  # 0.5
  mov byte ptr [rsp + 0x143], dl
  mov r15, rax
  mov qword ptr [rsp + 0x98], rax
  lea rax, [rsp + 0x2b0]
  and byte ptr [rsp + 0x143], 1
  mov qword ptr [rsp + 0x380], rbx
  mov qword ptr [rsp + 0x390], 0
  mov qword ptr [rsp + 0x3a8], 0
  mov qword ptr [rsp + 0x3b0], rbx
  mov qword ptr [rsp + 0x3c0], 0
  mov qword ptr [rsp + 0x3d8], 0
  mov qword ptr [rsp + 0x370], 0
  mov qword ptr [rsp + 0x78], r13
  mov qword ptr [rsp + 0x90], rbp
  mov qword ptr [rsp + 0x50], rax
  movups xmmword ptr [rsp + 0x300], xmm0
  movups xmmword ptr [rsp + 0x310], xmm0
  movups xmmword ptr [rsp + 0x320], xmm0
  movups xmmword ptr [rsp + 0x398], xmm0
  movups xmmword ptr [rsp + 0x3c8], xmm0
  pxor xmm0, xmm0
  movups xmmword ptr [rsp + 0x330], xmm0
  movups xmmword ptr [rsp + 0x340], xmm0
  movups xmmword ptr [rsp + 0x350], xmm0
  movups xmmword ptr [rsp + 0x360], xmm0
L21a74:
  test r14, r14
  mov rcx, qword ptr [rsp + 0x50]
  mov dword ptr [rsp + 0x38], r14d
  lea rdx, [rip + str_4237d]  # 'skel_l_'
  lea rax, [rip + str_42385]  # 'skel_r_'
  cmovne rdx, rax
  call fn_2910
  mov rbx, qword ptr [rsp + 0x2b8]
  lea rax, [rsp + 0x2d0]
  lea rdi, [rsp + 0x2e0]
  mov qword ptr [rsp + 0x2d8], 0
  mov rcx, rax
  mov qword ptr [rsp + 0x48], rax
  mov rsi, qword ptr [rsp + 0x2b0]
  lea rdx, [rbx + 4]
  mov qword ptr [rsp + 0x2d0], rdi
  mov byte ptr [rsp + 0x2e0], 0
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7reserveEy
  movabs rax, 0x3fffffffffffffff
  sub rax, qword ptr [rsp + 0x2d8]
  cmp rax, rbx
  jb L23e74
  mov rcx, qword ptr [rsp + 0x48]
  mov r8, rbx
  mov rdx, rsi
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
  movabs rax, 0x3fffffffffffffff
  sub rax, qword ptr [rsp + 0x2d8]
  cmp rax, 3
  jbe L23ef8
  mov rcx, qword ptr [rsp + 0x48]
  mov r8d, 4
  lea rdx, [rip + str_428ad]  # 'toe0'
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
  mov rax, qword ptr [rsp + 0x4d0]
  mov r12, qword ptr [rsp + 0x48]
  mov rcx, qword ptr [rax + 8]
  mov rdx, r12
  call fn_2760
  mov rcx, r12
  mov dword ptr [rsp + 0x20], eax
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  test r14, r14
  lea rdx, [rip + str_428a3]  # 'ik_l_foot'
  mov rcx, r12
  lea rax, [rip + str_42899]  # 'ik_r_foot'
  cmovne rdx, rax
  call fn_2910
  mov rax, qword ptr [rsp + 0x4d0]
  mov rdx, r12
  mov rcx, qword ptr [rax + 8]
  call fn_2760
  mov rcx, r12
  mov dword ptr [rsp + 0x28], eax
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  mov rbx, qword ptr [rsp + 0x2b8]
  mov rcx, r12
  mov qword ptr [rsp + 0x2d0], rdi
  mov byte ptr [rsp + 0x2e0], 0
  mov rsi, qword ptr [rsp + 0x2b0]
  mov qword ptr [rsp + 0x2d8], 0
  lea rdx, [rbx + 5]
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7reserveEy
  movabs rax, 0x3fffffffffffffff
  sub rax, qword ptr [rsp + 0x2d8]
  cmp rax, rbx
  jb L23ebc
  mov rcx, qword ptr [rsp + 0x48]
  mov r8, rbx
  mov rdx, rsi
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
  movabs rax, 0x3fffffffffffffff
  sub rax, qword ptr [rsp + 0x2d8]
  cmp rax, 4
  jbe L23eec
  mov rcx, qword ptr [rsp + 0x48]
  mov r8d, 5
  lea rdx, [rip + str_423a3]  # 'thigh'
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
  mov rax, qword ptr [rsp + 0x4d0]
  mov rdx, qword ptr [rsp + 0x48]
  mov rcx, qword ptr [rax + 8]
  call fn_2760
  mov rcx, qword ptr [rsp + 0x2d0]
  movsxd rsi, eax
  mov dword ptr [r15], esi
  cmp rcx, rdi
  je L21c75
  mov rax, qword ptr [rsp + 0x2e0]
  lea rdx, [rax + 1]
  call _ZdlPvy
L21c75:
  mov rbx, qword ptr [rsp + 0x2b8]
  mov rcx, qword ptr [rsp + 0x48]
  mov qword ptr [rsp + 0x2d0], rdi
  mov byte ptr [rsp + 0x2e0], 0
  mov r12, qword ptr [rsp + 0x2b0]
  mov qword ptr [rsp + 0x2d8], 0
  lea rdx, [rbx + 4]
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7reserveEy
  movabs rax, 0x3fffffffffffffff
  sub rax, qword ptr [rsp + 0x2d8]
  cmp rax, rbx
  jb L23ee0
  mov rcx, qword ptr [rsp + 0x48]
  mov r8, rbx
  mov rdx, r12
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
  movabs rax, 0x3fffffffffffffff
  sub rax, qword ptr [rsp + 0x2d8]
  cmp rax, 3
  jbe L23ed4
  mov rcx, qword ptr [rsp + 0x48]
  mov r8d, 4
  lea rdx, [rip + str_423a9]  # 'calf'
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
  mov rax, qword ptr [rsp + 0x4d0]
  mov rdx, qword ptr [rsp + 0x48]
  mov rcx, qword ptr [rax + 8]
  call fn_2760
  mov rcx, qword ptr [rsp + 0x2d0]
  movsxd rbx, eax
  mov dword ptr [r15 + 4], ebx
  cmp rcx, rdi
  je L21d48
  mov rax, qword ptr [rsp + 0x2e0]
  lea rdx, [rax + 1]
  call _ZdlPvy
L21d48:
  mov r12, qword ptr [rsp + 0x2b8]
  mov rax, qword ptr [rsp + 0x2b0]
  mov qword ptr [rsp + 0x2d0], rdi
  mov rcx, qword ptr [rsp + 0x48]
  mov byte ptr [rsp + 0x2e0], 0
  lea rdx, [r12 + 4]
  mov qword ptr [rsp + 0x30], rax
  mov qword ptr [rsp + 0x2d8], 0
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7reserveEy
  movabs rax, 0x3fffffffffffffff
  sub rax, qword ptr [rsp + 0x2d8]
  cmp rax, r12
  jb L23ec8
  mov rdx, qword ptr [rsp + 0x30]
  mov rcx, qword ptr [rsp + 0x48]
  mov r8, r12
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
  movabs rax, 0x3fffffffffffffff
  sub rax, qword ptr [rsp + 0x2d8]
  cmp rax, 3
  jbe L23e80
  mov rcx, qword ptr [rsp + 0x48]
  mov r8d, 4
  lea rdx, [rip + str_423ae]  # 'foot'
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
  mov rax, qword ptr [rsp + 0x4d0]
  mov rdx, qword ptr [rsp + 0x48]
  mov rcx, qword ptr [rax + 8]
  call fn_2760
  mov rcx, qword ptr [rsp + 0x2d0]
  mov dword ptr [r15 + 8], eax
  mov r12d, eax
  cmp rcx, rdi
  je L21e23
  mov rax, qword ptr [rsp + 0x2e0]
  lea rdx, [rax + 1]
  call _ZdlPvy
L21e23:
  mov edi, dword ptr [rsp + 0x20]
  mov ecx, dword ptr [rsp + 0x28]
  mov eax, edi
  or eax, ecx
  or eax, esi
  or eax, ebx
  or eax, r12d
  js L23e15
  mov rdx, qword ptr [rsp + 0x70]
  movsxd rax, r12d
  mov rdx, qword ptr [rdx + 0x18]
  cmp ebx, dword ptr [rdx + rax*4]
  jne L23e15
  cmp esi, dword ptr [rdx + rbx*4]
  jne L23e15
  mov rdx, qword ptr [rsp + 0x4d0]
  mov rdx, qword ptr [rdx + 0x10]
  mov r9d, dword ptr [rdx + rsi*4]
  test r9d, r9d
  js L23e15
  mov r8d, dword ptr [rdx + rbx*4]
  test r8d, r8d
  js L23e15
  mov edx, dword ptr [rdx + rax*4]
  test edx, edx
  js L23e15
  mov rsi, qword ptr [rsp + 0x4d0]
  movsxd rdx, ecx
  lea rdx, [rdx + rdx*2]
  mov r8, qword ptr [rsi + 0x90]
  lea rsi, [rsp + 0x160]
  mov qword ptr [rsp + 0x80], rsi
  movss xmm8, dword ptr [r8 + rdx*4 + 8]
  lea rdx, [rax + rax*2]
  shl rax, 4
  lea rcx, [r8 + rdx*4]
  movsxd rdx, edi
  lea rdi, [rsp + 0x130]
  movss dword ptr [rsi + r14*4], xmm8
  lea rdx, [rdx + rdx*2]
  movq xmm0, qword ptr [rcx]
  mov rsi, qword ptr [rsp + 0x4d0]
  movq xmm9, qword ptr [r8 + rdx*4]
  subss xmm8, dword ptr [rcx + 8]
  mov rdx, rdi
  mov qword ptr [rsp + 0x58], rdi
  add rax, qword ptr [rsi + 0x40]
  movups xmm2, xmm0
  lea rsi, [rsp + 0x120]
  subps xmm2, xmm0
  subps xmm9, xmm0
  movss xmm0, dword ptr [rax]
  movss xmm3, dword ptr [rax + 0xc]
  movss dword ptr [rsp + 0x170], xmm8
  mov r8, rsi
  movups xmm6, xmm0
  movss xmm0, dword ptr [rax + 4]
  xorps xmm6, xmm15
  movlps qword ptr [rsp + 0x168], xmm2
  movups xmm1, xmm0
  movss xmm0, dword ptr [rax + 8]
  movsxd rax, dword ptr [rsp + 0x38]
  movq qword ptr [rsp + 0x120], xmm2
  xorps xmm1, xmm15
  mov qword ptr [rsp + 0x38], rsi
  lea rax, [rax + rax*8]
  xorps xmm0, xmm15
  unpcklps xmm6, xmm1
  unpcklps xmm0, xmm3
  lea rbx, [rsp + rax*4 + 0x3e0]
  mov eax, dword ptr [rsp + 0x170]
  movlhps xmm6, xmm0
  lea rcx, [rbx - 0xb0]
  mov dword ptr [rsp + 0x128], eax
  movups xmmword ptr [rsp + 0x130], xmm6
  call fn_1d440
  lea rcx, [rbx - 0x98]
  mov r8, rsi
  movss dword ptr [rsp + 0x180], xmm8
  mov eax, dword ptr [rsp + 0x180]
  mov rdx, rdi
  movlps qword ptr [rsp + 0x178], xmm9
  movups xmmword ptr [rsp + 0x130], xmm6
  mov dword ptr [rsp + 0x128], eax
  movq qword ptr [rsp + 0x120], xmm9
  call fn_1d440
  movq xmm1, qword ptr [rbp]
  movq xmm2, qword ptr [rbp + 0x18]
  movabs r9, 0x8e38e38e38e38e39
  mov rcx, qword ptr [r13 + 8]
  mov r8, qword ptr [r13]
  addps xmm1, xmm2
  movss xmm0, dword ptr [rbp + 8]
  addss xmm0, dword ptr [rbp + 0x20]
  mov rax, rcx
  movsxd rdx, dword ptr [rsp + 0x144]
  mulss xmm0, dword ptr [rip + num_43128]  # 0.5
  sub rax, r8
  mulps xmm1, xmm7
  sar rax, 2
  imul rax, r9
  movss dword ptr [rbp + 0x14], xmm0
  movlps qword ptr [rbp + 0xc], xmm1
  cmp rax, rdx
  jb L23dc8
  cmp rdx, rax
  jb L22347
L2203d:
  mov rcx, qword ptr [rsp + 0x50]
  add r13, 0x18
  add rbp, 0x24
  add r15, 0x30
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  test r14, r14
  jne L22361
  mov r14d, 1
  jmp L21a74
  .byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr [rax + rax]
L22070:
  cmp byte ptr [rsp + 0x143], 0
  je L220a6
  lea rax, [r11 + r11*2]
  movsxd rdx, dword ptr [rsp + 0x148]
  shl rax, 4
  mov rax, qword ptr [rsp + rax + 0x398]
  lea rdx, [rdx + rdx*2]
  mov rcx, qword ptr [rax]
  lea rdx, [rax + rdx*4]
  mov qword ptr [rdx], rcx
  mov eax, dword ptr [rax + 8]
  mov dword ptr [rdx + 8], eax
L220a6:
  mov rsi, qword ptr [rsp + 0x98]
  lea rax, [r11 + r11*2]
  shl rax, 4
  movss xmm2, dword ptr [rsp + rax + 0x394]
  lea rdx, [rsi + rax]
  movq xmm3, qword ptr [rdx + 0xc]
  movups xmm5, xmm3
  movups xmm0, xmm3
  shufps xmm5, xmm5, 0xe5
  mulss xmm0, xmm3
  movups xmm1, xmm5
  mulss xmm1, xmm5
  addss xmm0, xmm1
  movups xmm1, xmm2
  mulss xmm1, xmm2
  addss xmm0, xmm1
  sqrtss xmm0, xmm0
  comiss xmm0, dword ptr [rip + num_430d8]  # 1e-05
  jbe L23c30
  movss xmm1, dword ptr [rip + num_4303c]  # 1
  divss xmm1, xmm0
  movups xmm0, xmm1
  shufps xmm0, xmm0, 0xe0
  mulss xmm1, xmm2
  mulps xmm3, xmm0
L22117:
  lea rax, [r11 + r11*2]
  movlps qword ptr [rdx + 0xc], xmm3
  shl rax, 4
  movss dword ptr [rsp + rax + 0x394], xmm1
  mov rax, qword ptr [rsp + 0x58]
  test rax, rax
  je L22146
  mov rdx, qword ptr [rsp + 0x110]
  mov rcx, rax
  call _ZdlPvy
L22146:
  mov rcx, qword ptr [rsp + 0x38]
  test rcx, rcx
  je L22160
  mov rdx, qword ptr [rsp + 0x280]
  sub rdx, rcx
  call _ZdlPvy
L22160:
  test r14, r14
  je L22175
  mov rdx, qword ptr [rsp + 0xa0]
  mov rcx, r14
  call _ZdlPvy
L22175:
  mov eax, dword ptr [rsp + 0x14c]
  add eax, 1
  mov dword ptr [rsp + 0x14c], eax
  cmp eax, 1
  jle L22855
  mov rsi, qword ptr [rsp + 0x4d0]
  mov rax, qword ptr [rsp + 0x380]
  movdqu xmm7, xmmword ptr [rsp + 0x398]
  mov qword ptr [rsi + 0xe0], rax
  mov eax, dword ptr [rsp + 0x388]
  mov rcx, qword ptr [rsi + 0xf8]
  mov rdx, qword ptr [rsi + 0x108]
  movups xmmword ptr [rsi + 0xf8], xmm7
  mov dword ptr [rsi + 0xe8], eax
  mov rax, qword ptr [rsp + 0x38c]
  mov qword ptr [rsi + 0xec], rax
  mov eax, dword ptr [rsp + 0x394]
  mov dword ptr [rsi + 0xf4], eax
  mov rax, qword ptr [rsp + 0x3a8]
  mov qword ptr [rsi + 0x108], rax
  test rcx, rcx
  je L22209
  sub rdx, rcx
  call _ZdlPvy
L22209:
  mov rsi, qword ptr [rsp + 0x4d0]
  mov rax, qword ptr [rsp + 0x3b0]
  movdqu xmm7, xmmword ptr [rsp + 0x3c8]
  mov qword ptr [rsi + 0x110], rax
  mov eax, dword ptr [rsp + 0x3b8]
  mov rcx, qword ptr [rsi + 0x128]
  mov rdx, qword ptr [rsi + 0x138]
  movups xmmword ptr [rsi + 0x128], xmm7
  mov dword ptr [rsi + 0x118], eax
  mov rax, qword ptr [rsp + 0x3bc]
  mov qword ptr [rsi + 0x11c], rax
  mov eax, dword ptr [rsp + 0x3c4]
  mov dword ptr [rsi + 0x124], eax
  mov rax, qword ptr [rsp + 0x3d8]
  mov qword ptr [rsi + 0x138], rax
  test rcx, rcx
  je L22283
  sub rdx, rcx
  call _ZdlPvy
L22283:
  mov rcx, qword ptr [rsp + 0x1d0]
  test rcx, rcx
  je L222a0
  mov rdx, qword ptr [rsp + 0x1e0]
  sub rdx, rcx
  call _ZdlPvy
L222a0:
  mov rcx, qword ptr [rsp + 0x318]
  test rcx, rcx
  je L222bd
L222ad:
  mov rdx, qword ptr [rsp + 0x328]
  sub rdx, rcx
  call _ZdlPvy
L222bd:
  mov rcx, qword ptr [rsp + 0x300]
  test rcx, rcx
  je L222db
  mov rdx, qword ptr [rsp + 0x310]
  sub rdx, rcx
  call _ZdlPvy
  nop 
L222db:
  movups xmm6, xmmword ptr [rsp + 0x3e0]
  movups xmm7, xmmword ptr [rsp + 0x3f0]
  movups xmm8, xmmword ptr [rsp + 0x400]
  movups xmm9, xmmword ptr [rsp + 0x410]
  movups xmm10, xmmword ptr [rsp + 0x420]
  movups xmm11, xmmword ptr [rsp + 0x430]
  movups xmm12, xmmword ptr [rsp + 0x440]
  movups xmm13, xmmword ptr [rsp + 0x450]
  movups xmm14, xmmword ptr [rsp + 0x460]
  movups xmm15, xmmword ptr [rsp + 0x470]
  add rsp, 0x488
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  pop r15
  ret 
L22347:
  lea rax, [rdx + rdx*8]
  lea rax, [r8 + rax*4]
  cmp rcx, rax
  je L2203d
  mov qword ptr [r13 + 8], rax
  jmp L2203d
L22361:
  mov r13d, dword ptr [rsp + 0x144]
  pxor xmm0, xmm0
  mov qword ptr [rsp + 0x1e0], 0
  movups xmmword ptr [rsp + 0x1d0], xmm0
  test r13d, r13d
  jle L2276e
  lea rax, [rsp + 0x1d0]
  xor esi, esi
  xor r14d, r14d
  mov qword ptr [rsp + 0x60], rax
  mov rax, qword ptr [rsp + 0x98]
  add rax, 0x60
  mov qword ptr [rsp + 0x70], rax
  nop dword ptr [rax]
L223b0:
  mov rax, qword ptr [rsp + 0x40]
  mov r9, qword ptr [rsp + 0x60]
  pxor xmm1, xmm1
  xor r8d, r8d
  mov rcx, qword ptr [rsp + 0x4d0]
  cvtsi2ss xmm1, r14d
  addss xmm1, dword ptr [rip + num_43134]  # 0.001
  divss xmm1, dword ptr [rax]
  call ewan_sample
  mov rax, qword ptr [rsp + 0x4d0]
  mov rbp, qword ptr [rsp + 0x90]
  lea r15, [rsp + 0x198]
  mov rdi, qword ptr [rsp + 0x78]
  mov rbx, qword ptr [rsp + 0x98]
  mov r13, qword ptr [rax + 0x158]
  mov r12, qword ptr [rax + 0x140]
L22412:
  movsxd rdx, dword ptr [rbx + 8]
  pxor xmm5, xmm5
  movsxd r9, dword ptr [rbx]
  mov rcx, rbp
  mov rax, rdx
  shl rax, 4
  add rax, r13
  movss xmm9, dword ptr [rax]
  movss xmm8, dword ptr [rax + 4]
  movss xmm7, dword ptr [rax + 8]
  movss xmm6, dword ptr [rax + 0xc]
  lea rax, [rdx + rdx*2]
  mulss xmm5, xmm9
  lea r8, [r12 + rax*4]
  mov rax, qword ptr [rdi]
  movups xmm12, xmm9
  movups xmm11, xmm8
  movups xmm10, xmm7
  xorps xmm12, xmm15
  add rax, rsi
  xorps xmm11, xmm15
  xorps xmm10, xmm15
  lea r10, [rax + 0x24]
  movss dword ptr [rsp + 0x20], xmm5
  pxor xmm5, xmm5
  mulss xmm5, xmm8
  movss dword ptr [rsp + 0x28], xmm5
  pxor xmm5, xmm5
  mulss xmm5, xmm7
  movss dword ptr [rsp + 0x30], xmm5
  pxor xmm5, xmm5
  mulss xmm5, xmm6
L22499:
  movss xmm3, dword ptr [rcx + 8]
  movups xmm1, xmm8
  movups xmm0, xmm6
  add rax, 0xc
  movss xmm13, dword ptr [rcx]
  movss xmm4, dword ptr [rcx + 4]
  add rcx, 0xc
  mulss xmm1, xmm3
  mulss xmm0, xmm13
  movups xmm2, xmm4
  movups xmm14, xmm4
  addss xmm0, dword ptr [rsp + 0x20]
  mulss xmm2, xmm6
  mulss xmm14, xmm9
  addss xmm0, xmm1
  movups xmm1, xmm4
  mulss xmm1, xmm7
  mulss xmm4, xmm8
  subss xmm0, xmm1
  movups xmm1, xmm9
  mulss xmm1, xmm3
  subss xmm2, xmm1
  movups xmm1, xmm13
  addss xmm2, dword ptr [rsp + 0x28]
  mulss xmm1, xmm7
  addss xmm2, xmm1
  movups xmm1, xmm6
  mulss xmm1, xmm3
  mulss xmm3, xmm7
  addss xmm1, xmm14
  movups xmm14, xmm8
  mulss xmm14, xmm13
  mulss xmm13, xmm9
  subss xmm1, xmm14
  movups xmm14, xmm5
  addss xmm1, dword ptr [rsp + 0x30]
  subss xmm14, xmm13
  subss xmm14, xmm4
  movups xmm4, xmm10
  mulss xmm4, xmm0
  movups xmm13, xmm14
  movups xmm14, xmm11
  subss xmm13, xmm3
  mulss xmm14, xmm0
  movups xmm3, xmm11
  mulss xmm0, xmm6
  mulss xmm3, xmm13
  subss xmm3, xmm4
  movups xmm4, xmm6
  mulss xmm4, xmm2
  addss xmm4, xmm3
  movups xmm3, xmm12
  mulss xmm3, xmm1
  addss xmm4, xmm3
  movups xmm3, xmm10
  addss xmm4, dword ptr [r8 + 4]
  mulss xmm3, xmm13
  mulss xmm13, xmm12
  addss xmm3, xmm14
  movups xmm14, xmm12
  mulss xmm14, xmm2
  addss xmm0, xmm13
  mulss xmm2, xmm10
  subss xmm3, xmm14
  movups xmm14, xmm6
  mulss xmm14, xmm1
  addss xmm0, xmm2
  mulss xmm1, xmm11
  addss xmm3, xmm14
  addss xmm3, dword ptr [r8 + 8]
  subss xmm0, xmm1
  addss xmm0, dword ptr [r8]
  movss dword ptr [rax - 8], xmm4
  movss dword ptr [rax - 4], xmm3
  movss dword ptr [rax - 0xc], xmm0
  cmp r10, rax
  jne L22499
  lea rax, [r9 + r9*2]
  movq xmm5, qword ptr [r8]
  movss xmm4, dword ptr [r8 + 8]
  lea rax, [r12 + rax*4]
  movq xmm3, qword ptr [rax]
  movss xmm0, dword ptr [rax + 8]
  movsxd rax, dword ptr [rbx + 4]
  subps xmm5, xmm3
  subss xmm4, xmm0
  lea rax, [rax + rax*2]
  lea rax, [r12 + rax*4]
  movq xmm2, qword ptr [rax]
  movups xmm7, xmm5
  movups xmm1, xmm5
  shufps xmm7, xmm7, 0xe5
  mulss xmm1, xmm5
  movups xmm6, xmm7
  subps xmm2, xmm3
  movss xmm3, dword ptr [rax + 8]
  subss xmm3, xmm0
  movups xmm7, xmm2
  movups xmm0, xmm2
  shufps xmm7, xmm7, 0xe5
  mulss xmm7, xmm6
  mulss xmm6, xmm6
  mulss xmm0, xmm5
  addss xmm1, xmm6
  movups xmm6, xmm4
  mulss xmm6, xmm4
  addss xmm0, xmm7
  movups xmm7, xmm3
  mulss xmm7, xmm4
  addss xmm1, xmm6
  comiss xmm1, dword ptr [rip + num_43010]  # 1e-06
  addss xmm0, xmm7
  ja L22685
  movss xmm1, dword ptr [rip + num_43010]  # 1e-06
L22685:
  divss xmm0, xmm1
  shl r9, 4
  mov r8, qword ptr [rsp + 0x38]
  mov rcx, r15
  add r9, r13
  mov rdx, qword ptr [rsp + 0x58]
  add rbx, 0x30
  add rdi, 0x18
  add rbp, 0x24
  movups xmm1, xmm0
  mulss xmm0, xmm4
  shufps xmm1, xmm1, 0xe0
  movss xmm4, dword ptr [r9 + 0xc]
  mulps xmm1, xmm5
  subss xmm3, xmm0
  movss xmm0, dword ptr [r9]
  subps xmm2, xmm1
  movss xmm1, dword ptr [r9 + 4]
  xorps xmm0, xmm15
  movss dword ptr [rsp + 0x190], xmm3
  movups xmm3, xmm1
  movss xmm1, dword ptr [r9 + 8]
  mov eax, dword ptr [rsp + 0x190]
  xorps xmm3, xmm15
  movlps qword ptr [rsp + 0x188], xmm2
  xorps xmm1, xmm15
  unpcklps xmm0, xmm3
  mov dword ptr [rsp + 0x128], eax
  movq qword ptr [rsp + 0x120], xmm2
  unpcklps xmm1, xmm4
  movlhps xmm0, xmm1
  movups xmmword ptr [rsp + 0x130], xmm0
  call fn_1d440
  movq xmm1, qword ptr [rbx - 0x24]
  movss xmm0, dword ptr [rbx - 0x1c]
  movq xmm2, qword ptr [rsp + 0x198]
  mov rax, qword ptr [rsp + 0x70]
  addss xmm0, dword ptr [rsp + 0x1a0]
  addps xmm1, xmm2
  movss dword ptr [rbx - 0x1c], xmm0
  movlps qword ptr [rbx - 0x24], xmm1
  cmp rbx, rax
  jne L22412
  add r14d, 1
  add rsi, 0x24
  cmp dword ptr [rsp + 0x144], r14d
  jg L223b0
L2276e:
  lea rax, [rsp + 0x210]
  movq xmm10, qword ptr [rsp + 0x78]
  movss xmm6, dword ptr [rip + num_4303c]  # 1
  movq xmm13, rax
  lea rax, [rsp + 0x14c]
  mov qword ptr [rsp + 0xd0], rax
  lea rax, [rsp + 0x143]
  movdqu xmm11, xmm13
  movhps xmm11, qword ptr [rsp + 0x80]
  movq xmm9, rax
  lea rax, [rsp + 0x148]
  movq xmm7, rax
  mov rax, qword ptr [rsp + 0x40]
  movhps xmm10, qword ptr [rsp + 0xd0]
  punpcklqdq xmm9, xmm7
  movss xmm7, dword ptr [rip + num_43140]  # 0.25
  movss xmm0, dword ptr [rax]
  mov eax, 2
  mov dword ptr [rsp + 0x14c], 0
  movups xmm1, xmm0
  mulss xmm1, xmm7
  addss xmm1, dword ptr [rip + num_43128]  # 0.5
  mulss xmm0, dword ptr [rip + num_43130]  # 0.12
  addss xmm0, dword ptr [rip + num_43128]  # 0.5
  cvttss2si esi, xmm1
  cmp esi, eax
  cmovge eax, esi
  cvttss2si esi, xmm0
  mov dword ptr [rsp + 0x11c], eax
  mov eax, 3
  cmp esi, eax
  cmovge eax, esi
  mov dword ptr [rsp + 0xa8], eax
  lea rax, [rsp + 0x144]
  mov qword ptr [rsp + 0x100], rax
  lea rax, [rsp + 0x1f0]
  mov qword ptr [rsp + 0x108], rax
L22855:
  mov rax, qword ptr [rsp + 0x100]
  movups xmmword ptr [rsp + 0x1f0], xmm9
  movups xmmword ptr [rsp + 0x210], xmm10
  mov qword ptr [rsp + 0x200], rax
  mov rax, qword ptr [rsp + 0x108]
  movups xmmword ptr [rsp + 0x230], xmm11
  mov qword ptr [rsp + 0x220], rax
  mov rax, qword ptr [rsp + 0xd0]
  mov qword ptr [rsp + 0x240], rax
  movzx eax, byte ptr [rsp + 0x143]
  test al, al
  je L23c20
  mov esi, dword ptr [rsp + 0x148]
  mov dword ptr [rsp + 0x30], esi
L228bb:
  movsxd rdi, dword ptr [rsp + 0x30]
  mov qword ptr [rsp + 0xa0], rdi
  test edi, edi
  js L23e8c
  cmp qword ptr [rsp + 0xa0], 0
  pxor xmm0, xmm0
  movups xmmword ptr [rsp + 0x258], xmm0
  je L23ba0
  mov rsi, qword ptr [rsp + 0xa0]
  lea rax, [rsp + 0x1d0]
  mov qword ptr [rsp + 0x60], rax
  mov rcx, rsi
  call _Znwy
  lea rbx, [rax + rsi]
  mov r8, rsi
  mov rcx, rax
  xor edx, edx
  mov qword ptr [rsp + 0x250], rax
  mov r14, rax
  xor r15d, r15d
  mov qword ptr [rsp + 0x260], rbx
  call memset
  mov rax, qword ptr [rsp + 0x210]
  xor r8d, r8d
  lea rcx, [rsp + 0x290]
  mov qword ptr [rsp + 0x78], rcx
  mov rsi, qword ptr [rsp + 0x220]
  xor r10d, r10d
  mov qword ptr [rsp + 0x38], rax
  mov rax, qword ptr [rsp + 0x218]
  mov qword ptr [rsp + 0x258], rbx
  mov rbp, qword ptr [rsp + 0x230]
  mov qword ptr [rsp + 0x58], rax
  mov rax, qword ptr [rsp + 0x238]
  movss xmm3, dword ptr [rip + str_43120]
  movss xmm4, dword ptr [rip + num_43138]  # 0.2
  movss xmm8, dword ptr [rip + num_43078]  # 0.06
  mov qword ptr [rsp + 0x70], rax
  mov rax, qword ptr [rsp + 0x240]
  mov qword ptr [rsp + 0x60], rax
  .byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr [rax + rax]
L229b0:
  mov rax, qword ptr [rsi]
  test r10d, r10d
  mov rbx, qword ptr [rsp + 0x38]
  mov qword ptr [rsp + 0x20], r8
  lea r13d, [r10 - 1]
  mov r12d, r15d
  movups xmm1, xmm3
  mov r9d, r10d
  movzx edi, byte ptr [rax]
  sete al
  test al, al
  mov rax, qword ptr [rsp + 0x78]
  cmovne rax, qword ptr [rsp + 0x50]
  cmove r12d, r13d
  add r10d, 1
  xor r11d, r11d
  mov qword ptr [rsp + 0x28], rax
  mov rax, qword ptr [rsp + 0x40]
  movss xmm2, dword ptr [rax]
  mov rax, qword ptr [rsp + 0x58]
  movsxd rax, dword ptr [rax]
  lea rax, [rax + rax*2]
  mov rbx, qword ptr [rbx + rax*8]
L22a09:
  mov dword ptr [rsp + 0x290], r13d
  test dil, dil
  je L22db8
  mov rax, qword ptr [rsi + 8]
  mov ecx, dword ptr [rax]
  mov eax, r13d
  cdq 
  idiv ecx
  lea eax, [rdx + rcx]
  cdq 
  idiv ecx
  movsxd rdx, edx
  lea rax, [rdx + rdx*8]
  lea r8, [rbx + rax*4]
  mov eax, r10d
  cdq 
  idiv ecx
  lea eax, [rdx + rcx]
  cdq 
  idiv ecx
L22a43:
  movsxd rax, r11d
  movsxd rdx, edx
  add r11d, 1
  lea rax, [rax + rax*2]
  lea rdx, [rdx + rdx*8]
  shl rax, 2
  lea rdx, [rax + rdx*4]
  add rax, r8
  add rdx, rbx
  movss xmm0, dword ptr [rdx]
  movss xmm12, dword ptr [rdx + 4]
  subss xmm0, dword ptr [rax]
  subss xmm12, dword ptr [rax + 4]
  movss xmm5, dword ptr [rdx + 8]
  subss xmm5, dword ptr [rax + 8]
  mulss xmm0, xmm0
  mulss xmm12, xmm12
  mulss xmm5, xmm5
  addss xmm0, xmm12
  addss xmm0, xmm5
  sqrtss xmm0, xmm0
  mulss xmm0, xmm2
  mulss xmm0, dword ptr [rip + num_43128]  # 0.5
  minss xmm0, xmm1
  movups xmm1, xmm0
  cmp r11d, 3
  jne L22a09
  mov rax, qword ptr [rbp + 8]
  mov r8, qword ptr [rsp + 0x20]
  mov rbx, qword ptr [rbp]
  movsxd rcx, dword ptr [rax]
  mov rax, qword ptr [rbp + 0x10]
  mov rdx, qword ptr [rax]
  cmp byte ptr [rdx], 0
  je L22df0
  mov rax, qword ptr [rax + 8]
  mov r11d, dword ptr [rax]
  mov eax, r9d
  cdq 
  idiv r11d
  lea eax, [rdx + r11]
  cdq 
  idiv r11d
L22aee:
  mov rdi, qword ptr [rsp + 0x70]
  lea rax, [rcx + rcx*2]
  movsxd rdx, edx
  mov rax, qword ptr [rbx + rax*8]
  lea rdx, [rdx + rdx*8]
  lea rax, [rax + rdx*4]
  movss xmm0, dword ptr [rax + 0x20]
  minss xmm0, dword ptr [rax + 8]
  mov rax, qword ptr [rsp + 0x60]
  movsxd rax, dword ptr [rax]
  subss xmm0, dword ptr [rdi + rax*4]
  xor eax, eax
  comiss xmm8, xmm0
  jbe L22b2b
  comiss xmm4, xmm1
  seta al
L22b2b:
  mov byte ptr [r14 + r8], al
  add r8, 1
  cmp dword ptr [rsp + 0x30], r10d
  jg L229b0
  mov rsi, qword ptr [rsp + 0xa0]
  pxor xmm0, xmm0
  lea rbx, [rsp + 0x270]
  mov qword ptr [rsp + 0x280], 0
  mov rcx, rbx
  movups xmmword ptr [rsp + 0x270], xmm0
  mov rdx, rsi
  call fn_34840
  lea rdi, [rsi*4]
  pxor xmm0, xmm0
  mov rcx, rdi
  mov qword ptr [rsp + 0x110], rdi
  movups xmmword ptr [rsp + 0x298], xmm0
  call _Znwy
  lea rbx, [rax + rdi]
  mov rcx, rax
  mov r8, rdi
  xor edx, edx
  mov qword ptr [rsp + 0x58], rax
  mov qword ptr [rsp + 0x290], rax
  mov qword ptr [rsp + 0x2a0], rbx
  call memset
  movzx eax, byte ptr [rsp + 0x143]
  mov rsi, qword ptr [rsp + 0x270]
  mov qword ptr [rsp + 0x298], rbx
  mov byte ptr [rsp + 0x11b], al
  mov qword ptr [rsp + 0x38], rsi
  test al, al
  je L23ea5
  mov ecx, dword ptr [rsp + 0x30]
  mov rax, r14
  xor edx, edx
  jmp L22c07
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L22bf8:
  add edx, 1
  add rax, 1
  cmp ecx, edx
  je L23d8d
L22c07:
  cmp byte ptr [rax], 0
  jne L22bf8
  mov eax, dword ptr [rsp + 0x30]
  mov dword ptr [rsp + 0xac], edx
  cmp eax, edx
  je L23e68
  add eax, edx
  mov r13d, edx
  mov esi, eax
L22c26:
  mov r11, qword ptr [rsp + 0x48]
  movdqu xmm12, xmm13
  mov dword ptr [rsp + 0x20], r13d
  lea rax, [rsp + 0x150]
  movq xmm5, rax
  lea rax, [rsp + 0x230]
  movdqu xmm1, xmm9
  mov qword ptr [rsp + 0xf8], rdi
  movq xmm14, r11
  mov r15, qword ptr [rsp + 0x50]
  mov r13d, esi
  movdqu xmm4, xmm13
  punpcklqdq xmm14, xmm5
  movq xmm5, rax
  punpcklqdq xmm12, xmm5
  movdqu xmm9, xmm12
  jmp L22caf
  nop 
L22c80:
  mov rax, qword ptr [rsp + 0x1f8]
  mov ecx, dword ptr [rax]
  mov eax, edi
  cdq 
  idiv ecx
  lea eax, [rdx + rcx]
  cdq 
  idiv ecx
L22c95:
  movsxd rdx, edx
  cmp byte ptr [r14 + rdx], 0
  jne L22d09
L22c9f:
  add dword ptr [rsp + 0x20], 1
L22ca4:
  cmp dword ptr [rsp + 0x20], r13d
  jge L23798
L22caf:
  mov rax, qword ptr [rsp + 0x1f0]
  mov edi, dword ptr [rsp + 0x20]
  movzx esi, byte ptr [rax]
  mov dword ptr [rsp + 0x1c4], edi
  test sil, sil
  jne L22c80
  mov rax, qword ptr [rsp + 0x200]
  mov edi, dword ptr [rsp + 0x20]
  lea rcx, [rsp + 0x1c4]
  mov edx, dword ptr [rax]
  xor eax, eax
  mov dword ptr [rsp + 0x2b0], 0
  sub edx, 1
  test edi, edi
  cmovns eax, edi
  cmovs rcx, r15
  cmp edx, eax
  jl L22c95
  mov edx, dword ptr [rcx]
  movsxd rdx, edx
  cmp byte ptr [r14 + rdx], 0
  je L22c9f
L22d09:
  mov ebx, dword ptr [rsp + 0x20]
  cmp ebx, r13d
  jge L23798
  mov rcx, qword ptr [rsp + 0x200]
  mov r9, qword ptr [rsp + 0x1f8]
  jmp L22d57
  .byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop dword ptr [rax + rax]
L22d30:
  mov r8d, dword ptr [r9]
  mov eax, ebx
  cdq 
  idiv r8d
  lea eax, [rdx + r8]
  cdq 
  idiv r8d
L22d41:
  movsxd rdx, edx
  cmp byte ptr [r14 + rdx], 0
  je L22d97
L22d4b:
  add ebx, 1
  cmp ebx, r13d
  je L22e08
L22d57:
  mov dword ptr [rsp + 0x1c4], ebx
  test sil, sil
  jne L22d30
  mov eax, dword ptr [rcx]
  lea r8, [rsp + 0x1c4]
  mov dword ptr [rsp + 0x2b0], 0
  lea edx, [rax - 1]
  xor eax, eax
  test ebx, ebx
  cmovns eax, ebx
  cmovs r8, r15
  cmp edx, eax
  jl L22d41
  mov edx, dword ptr [r8]
  movsxd rdx, edx
  cmp byte ptr [r14 + rdx], 0
  jne L22d4b
L22d97:
  mov eax, dword ptr [rsp + 0x20]
  mov edx, ebx
  sub edx, eax
  mov eax, dword ptr [rsp + 0xa8]
  cmp edx, eax
  jge L22e1d
L22daa:
  mov dword ptr [rsp + 0x20], ebx
  jmp L22ca4
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L22db8:
  mov rax, qword ptr [rsi + 0x10]
  mov edx, dword ptr [rax]
  mov dword ptr [rsp + 0x2b0], r15d
  sub edx, 1
  movsxd rax, edx
  cmp edx, r12d
  jl L22dd9
  mov rax, qword ptr [rsp + 0x28]
  movsxd rax, dword ptr [rax]
L22dd9:
  lea rax, [rax + rax*8]
  cmp edx, r10d
  cmovg edx, r10d
  lea r8, [rbx + rax*4]
  jmp L22a43
  nop dword ptr [rax]
L22df0:
  mov rax, qword ptr [rax + 0x10]
  mov edx, dword ptr [rax]
  sub edx, 1
  cmp edx, r8d
  cmovge edx, r9d
  jmp L22aee
  nop dword ptr [rax]
L22e08:
  mov eax, dword ptr [rsp + 0x20]
  mov edx, ebx
  sub edx, eax
  cmp dword ptr [rsp + 0xa8], edx
  jg L23798
L22e1d:
  mov rax, qword ptr [rsp + 0x210]
  pxor xmm0, xmm0
  mov dword ptr [rsp + 0x2f0], 0
  pxor xmm5, xmm5
  mov byte ptr [rsp + 0x80], sil
  xor r8d, r8d
  mov r10, r11
  mov rdi, qword ptr [rsp + 0x220]
  mov qword ptr [rsp + 0x78], rax
  xor r12d, r12d
  mov rax, qword ptr [rsp + 0x218]
  movups xmm12, xmm5
  mov qword ptr [rsp + 0x1c4], 0
  mov dword ptr [rsp + 0x1cc], 0
  mov dword ptr [rsp + 0x150], 0
  mov qword ptr [rsp + 0xb0], rcx
  mov qword ptr [rsp + 0x90], rax
  lea rax, [rsp + 0x1c4]
  mov dword ptr [rsp + 0xd8], r13d
  mov r13d, r8d
  mov qword ptr [rsp + 0xe8], r9
  mov r9, r14
  mov r14d, edx
  mov qword ptr [rsp + 0xf0], r11
  mov r11, rax
  movups xmmword ptr [rsp + 0x2d0], xmm0
  movups xmmword ptr [rsp + 0x2e0], xmm0
  movups xmmword ptr [rsp + 0xc0], xmm9
  movq qword ptr [rsp + 0xe0], xmm4
L22ee2:
  cmp dword ptr [rsp + 0x20], ebx
  jge L2302a
  pxor xmm0, xmm0
  movups xmm13, xmm6
  mov rax, qword ptr [rdi]
  mov rsi, qword ptr [rsp + 0x78]
  cvtsi2ss xmm0, r14d
  mov dword ptr [rsp + 0x70], r14d
  movq xmm9, qword ptr [r10]
  mov r14d, r12d
  movzx ebp, byte ptr [rax]
  movss xmm3, dword ptr [r10 + 4]
  movups xmmword ptr [rsp + 0x60], xmm1
  mov rax, qword ptr [rsp + 0x90]
  movss xmm2, dword ptr [r10]
  mov ecx, dword ptr [rsp + 0x20]
  divss xmm13, xmm0
  movsxd rax, dword ptr [rax]
  lea rax, [rax + rax*2]
  mov rsi, qword ptr [rsi + rax*8]
  movsxd rax, r12d
  mov r12, r9
  mov r9, r11
  lea r8, [rax + rax*2]
  shl r8, 2
  movups xmm4, xmm13
  shufps xmm4, xmm4, 0xe0
  movlps qword ptr [rsp + 0x28], xmm4
  movss xmm4, dword ptr [r10 + 8]
  jmp L22fdc
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L22f68:
  mov rax, qword ptr [rdi + 8]
  mov r11d, dword ptr [rax]
  mov eax, ecx
  cdq 
  idiv r11d
  lea eax, [rdx + r11]
  cdq 
  idiv r11d
L22f7d:
  movq xmm1, qword ptr [rsp + 0x28]
  movsxd rdx, edx
  add ecx, 1
  lea rax, [rdx + rdx*8]
  lea rax, [rsi + rax*4]
  movq xmm0, qword ptr [rax + r8]
  add rax, r8
  mulps xmm0, xmm1
  addps xmm9, xmm0
  movss xmm0, dword ptr [rax]
  mulss xmm0, xmm13
  addss xmm2, xmm0
  movss xmm0, dword ptr [rax + 4]
  mulss xmm0, xmm13
  addss xmm3, xmm0
  movss xmm0, dword ptr [rax + 8]
  movlps qword ptr [r10], xmm9
  mulss xmm0, xmm13
  addss xmm4, xmm0
  movss dword ptr [r10 + 8], xmm4
  cmp ecx, ebx
  je L23070
L22fdc:
  mov dword ptr [rsp + 0x15c], ecx
  test bpl, bpl
  jne L22f68
  mov rax, qword ptr [rdi + 0x10]
  lea r11, [rsp + 0x15c]
  mov edx, dword ptr [rax]
  xor eax, eax
  mov dword ptr [rsp + 0x2b0], 0
  sub edx, 1
  test ecx, ecx
  cmovns eax, ecx
  cmovs r11, r15
  cmp edx, eax
  jl L22f7d
  mov edx, dword ptr [r11]
  jmp L22f7d
  nop 
L23020:
  mov r11, qword ptr [rsp + 0x28]
  movss dword ptr [r11], xmm0
L2302a:
  movsxd rax, r13d
  movss xmm0, dword ptr [rsp + rax*4 + 0x1c4]
  comiss xmm0, xmm5
  jbe L23043
  mov dword ptr [rsp + 0x150], r12d
L23043:
  add r12d, 1
  add r11, 4
  add r10, 0xc
  cmp r12d, 3
  je L23138
  mov r13d, dword ptr [rsp + 0x150]
  movss xmm5, dword ptr [r11]
  jmp L22ee2
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L23070:
  mov r11, r9
  movdqu xmm1, xmmword ptr [rsp + 0x60]
  mov r9, r12
  mov ecx, dword ptr [rsp + 0x20]
  mov r12d, r14d
  mov qword ptr [rsp + 0x28], r11
  mov r14d, dword ptr [rsp + 0x70]
  jmp L230ef
  nop 
L23090:
  mov rax, qword ptr [rdi + 8]
  mov r11d, dword ptr [rax]
  mov eax, ecx
  cdq 
  idiv r11d
  lea eax, [rdx + r11]
  cdq 
  idiv r11d
L230a5:
  movsxd rdx, edx
  add ecx, 1
  lea rax, [rdx + rdx*8]
  lea rax, [r8 + rax*4]
  add rax, rsi
  movss xmm0, dword ptr [rax]
  movss xmm13, dword ptr [rax + 4]
  subss xmm0, xmm2
  subss xmm13, xmm3
  mulss xmm0, xmm0
  mulss xmm13, xmm13
  addss xmm0, xmm13
  addss xmm0, xmm12
  sqrtss xmm0, xmm0
  maxss xmm0, xmm5
  movups xmm5, xmm0
  cmp ecx, ebx
  je L23020
L230ef:
  mov dword ptr [rsp + 0x15c], ecx
  test bpl, bpl
  jne L23090
  mov rax, qword ptr [rdi + 0x10]
  lea r11, [rsp + 0x15c]
  mov edx, dword ptr [rax]
  xor eax, eax
  mov dword ptr [rsp + 0x2b0], 0
  sub edx, 1
  test ecx, ecx
  cmovns eax, ecx
  cmovs r11, r15
  cmp edx, eax
  jl L230a5
  mov edx, dword ptr [r11]
  jmp L230a5
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L23138:
  movdqu xmm9, xmmword ptr [rsp + 0xc0]
  mov r14, r9
  movzx esi, byte ptr [rsp + 0x80]
  movups xmmword ptr [rsp + 0x2b0], xmm14
  mov rcx, qword ptr [rsp + 0xb0]
  mov r13d, dword ptr [rsp + 0xd8]
  mov r9, qword ptr [rsp + 0xe8]
  movq xmm4, qword ptr [rsp + 0xe0]
  movups xmmword ptr [rsp + 0x2c0], xmm9
  mov r11, qword ptr [rsp + 0xf0]
  cmp dword ptr [rsp + 0x20], ebx
  jge L23468
  mov rax, qword ptr [rdi]
  mov rdx, qword ptr [rsp + 0x78]
  mov dword ptr [rsp + 0xc0], r13d
  pxor xmm3, xmm3
  mov qword ptr [rsp + 0xb0], r14
  mov r8d, dword ptr [rsp + 0x20]
  movzx eax, byte ptr [rax]
  mov qword ptr [rsp + 0xd8], r15
  mov byte ptr [rsp + 0x70], al
  mov rax, qword ptr [rsp + 0x90]
  movsxd rax, dword ptr [rax]
  lea rax, [rax + rax*2]
  mov rax, qword ptr [rdx + rax*8]
  mov rdx, qword ptr [rsp + 0x230]
  mov r12, qword ptr [rdx + 0x10]
  mov rbp, qword ptr [rdx]
  mov qword ptr [rsp + 0x28], rax
  mov rax, qword ptr [r12]
  movzx eax, byte ptr [rax]
  mov byte ptr [rsp + 0x90], al
  mov rax, qword ptr [rdx + 8]
  mov rdx, qword ptr [rsp + 0x240]
  movsxd rax, dword ptr [rax]
  movsxd rdx, dword ptr [rdx]
  lea rax, [rax + rax*2]
  lea rax, [rbp + rax*8]
  mov qword ptr [rsp + 0x80], rdx
  lea rdx, [rsp + 0x15c]
  mov rax, qword ptr [rax]
  lea rbp, [rsp + 0x158]
  mov r13, rdx
  mov qword ptr [rsp + 0x78], rax
  mov rax, qword ptr [rsp + 0x238]
  mov qword ptr [rsp + 0x60], rax
  movsxd rax, dword ptr [rsp + 0x150]
  lea r10, [rax + rax*2]
  jmp L23389
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L23258:
  mov rax, qword ptr [rdi + 8]
  mov r14d, dword ptr [rax]
  mov eax, r8d
  cdq 
  idiv r14d
  lea eax, [rdx + r14]
  cdq 
  idiv r14d
L2326e:
  movq xmm2, qword ptr [r11 + r10*4]
  movsxd rdx, edx
  lea rax, [rdx + rdx*8]
  mov rdx, qword ptr [rsp + 0x28]
  lea rax, [rdx + rax*4]
  movq xmm0, qword ptr [rax + r10*4]
  subps xmm2, xmm0
  movups xmm5, xmm2
  movups xmm0, xmm2
  mulss xmm0, xmm2
  shufps xmm5, xmm5, 0xe5
  mulss xmm5, xmm5
  addss xmm0, xmm5
  addss xmm0, xmm3
  sqrtss xmm0, xmm0
  comiss xmm0, dword ptr [rip + num_43078]  # 0.06
  jbe L232c3
  movups xmm5, xmm8
  divss xmm5, xmm0
  shufps xmm5, xmm5, 0xe0
  mulps xmm2, xmm5
L232c3:
  cmp byte ptr [rsp + 0x90], 0
  mov dword ptr [rsp + 0x158], r8d
  je L23410
  mov rax, qword ptr [r12 + 8]
  mov r14d, dword ptr [rax]
  mov eax, r8d
  cdq 
  idiv r14d
  lea eax, [rdx + r14]
  cdq 
  idiv r14d
L232f0:
  mov dword ptr [rsp + 0x158], r8d
  movsxd rdx, edx
  lea rax, [rdx + rdx*8]
  mov rdx, qword ptr [rsp + 0x78]
  lea rax, [rdx + rax*4]
  mov rdx, qword ptr [rsp + 0x80]
  movss xmm0, dword ptr [rax + 0x20]
  minss xmm0, dword ptr [rax + 8]
  mov rax, qword ptr [rsp + 0x60]
  subss xmm0, dword ptr [rax + rdx*4]
  test sil, sil
  je L233d8
  mov r14d, dword ptr [r9]
  mov eax, r8d
  cdq 
  idiv r14d
  lea eax, [rdx + r14]
  cdq 
  idiv r14d
L2333f:
  mov r15, qword ptr [rsp + 0x38]
  movsxd rdx, edx
  add r8d, 1
  lea rax, [rdx + rdx*2]
  lea rax, [r15 + rax*4]
  movss xmm5, dword ptr [rax + 8]
  subss xmm5, xmm0
  movq xmm0, qword ptr [rax]
  addps xmm0, xmm2
  movss dword ptr [rax + 8], xmm5
  movlps qword ptr [rax], xmm0
  mov rax, qword ptr [rsp + 0x58]
  lea rax, [rax + rdx*4]
  movss xmm0, dword ptr [rax]
  addss xmm0, xmm6
  movss dword ptr [rax], xmm0
  cmp r8d, ebx
  je L23450
L23389:
  cmp byte ptr [rsp + 0x70], 0
  mov dword ptr [rsp + 0x158], r8d
  jne L23258
  mov rax, qword ptr [rdi + 0x10]
  xor r15d, r15d
  mov r14, rbp
  mov dword ptr [rsp + 0x15c], 0
  mov edx, dword ptr [rax]
  mov eax, r8d
  sub edx, 1
  test r8d, r8d
  cmovs eax, r15d
  cmovs r14, r13
  cmp edx, eax
  jl L2326e
  mov edx, dword ptr [r14]
  jmp L2326e
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L233d8:
  mov eax, dword ptr [rcx]
  xor r15d, r15d
  test r8d, r8d
  mov r14, rbp
  mov dword ptr [rsp + 0x15c], 0
  cmovs r14, r13
  lea edx, [rax - 1]
  mov eax, r8d
  cmovs eax, r15d
  cmp edx, eax
  jl L2333f
  mov edx, dword ptr [r14]
  jmp L2333f
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L23410:
  mov rax, qword ptr [r12 + 0x10]
  xor r15d, r15d
  mov r14, rbp
  mov dword ptr [rsp + 0x15c], 0
  mov edx, dword ptr [rax]
  mov eax, r8d
  sub edx, 1
  test r8d, r8d
  cmovs eax, r15d
  cmovs r14, r13
  cmp edx, eax
  jl L232f0
  mov edx, dword ptr [r14]
  jmp L232f0
  .byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00  # nop dword ptr [rax]
L23450:
  mov r14, qword ptr [rsp + 0xb0]
  mov r13d, dword ptr [rsp + 0xc0]
  mov r15, qword ptr [rsp + 0xd8]
L23468:
  mov edi, dword ptr [rsp + 0xac]
  cmp dword ptr [rsp + 0x30], edi
  je L22daa
  mov eax, dword ptr [rsp + 0x11c]
  mov r9d, dword ptr [rsp + 0x20]
  mov r12d, ebx
  pxor xmm12, xmm12
  mov dword ptr [rsp + 0xd8], r13d
  movss xmm13, dword ptr [rip + num_430c0]  # 3
  cvtsi2ss xmm12, eax
  lea edi, [r9 - 1]
  sub r9d, eax
  mov qword ptr [rsp + 0x60], r15
  lea rax, [rsp + 0x1b8]
  mov r15d, ebx
  mov ebx, esi
  movups xmmword ptr [rsp + 0x80], xmm11
  mov qword ptr [rsp + 0x78], rax
  movdqu xmm11, xmm9
  mov esi, r9d
  lea rax, [rsp + 0x158]
  movzx r13d, byte ptr [rsp + 0x11b]
  mov qword ptr [rsp + 0x70], rax
  lea rax, [rsp + 0x15c]
  mov qword ptr [rsp + 0x28], rax
  mov qword ptr [rsp + 0xe8], r11
  movups xmmword ptr [rsp + 0xb0], xmm10
  movups xmmword ptr [rsp + 0xc0], xmm1
  movq qword ptr [rsp + 0xe0], xmm4
  jmp L235e5
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L23520:
  test edi, edi
  js L23660
  mov dword ptr [rsp + 0x154], edi
  test bl, bl
  jne L23690
  mov rdx, qword ptr [rsp + 0x200]
  mov ebp, dword ptr [rdx]
  sub ebp, 1
L23544:
  mov ecx, edi
  lea rdx, [rsp + 0x154]
L2354e:
  cmp ecx, ebp
  cmovg rdx, qword ptr [rsp + 0x28]
  mov dword ptr [rsp + 0x15c], ebp
  mov dword ptr [rsp + 0x158], 0
  movsxd rdx, dword ptr [rdx]
  cmp byte ptr [r14 + rdx], 0
  je L23c40
L23576:
  test r13b, r13b
  je L23660
  mov dword ptr [rsp + 0x158], r12d
  lea r8d, [r15 - 1]
  test bl, bl
  jne L23681
L23593:
  mov rax, qword ptr [rsp + 0x200]
  xor edx, edx
  mov rcx, qword ptr [rsp + 0x70]
  mov dword ptr [rsp + 0x15c], 0
  mov ebp, dword ptr [rax]
  mov eax, r12d
  sub ebp, 1
  test r12d, r12d
  cmovs rcx, qword ptr [rsp + 0x28]
  cmovs eax, edx
  movsxd rdx, ebp
  cmp ebp, eax
  jl L235cb
  movsxd rdx, dword ptr [rcx]
L235cb:
  cmp byte ptr [r14 + rdx], 0
  je L23d20
L235d6:
  sub edi, 1
  add r12d, 1
  cmp edi, esi
  je L2374a
L235e5:
  mov eax, dword ptr [rsp + 0x20]
  pxor xmm2, xmm2
  movups xmm0, xmm6
  sub eax, edi
  cvtsi2ss xmm2, eax
  mov eax, edi
  divss xmm2, xmm12
  subss xmm0, xmm2
  movups xmm2, xmm13
  movups xmm9, xmm0
  mulss xmm9, xmm0
  addss xmm0, xmm0
  subss xmm2, xmm0
  mulss xmm9, xmm2
  movups xmm10, xmm9
  shufps xmm10, xmm10, 0xe0
  test r13b, r13b
  je L23520
  mov dword ptr [rsp + 0x154], edi
  test bl, bl
  jne L23690
  mov rdx, qword ptr [rsp + 0x200]
  mov ebp, dword ptr [rdx]
  sub ebp, 1
  test edi, edi
  jns L23544
  mov rdx, qword ptr [rsp + 0x70]
  xor ecx, ecx
  jmp L2354e
  .byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00  # nop dword ptr [rax]
L23660:
  mov eax, dword ptr [rsp + 0x30]
  cmp r12d, eax
  jge L235d6
  mov dword ptr [rsp + 0x158], r12d
  lea r8d, [r15 - 1]
  test bl, bl
  je L23593
L23681:
  mov rcx, qword ptr [rsp + 0x1f8]
  jmp L236c0
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L23690:
  mov rcx, qword ptr [rsp + 0x1f8]
  mov eax, edi
  cdq 
  mov r8d, dword ptr [rcx]
  idiv r8d
  lea eax, [rdx + r8]
  cdq 
  idiv r8d
  movsxd rbp, edx
  cmp byte ptr [r14 + rbp], 0
  je L23cf0
  lea r8d, [r15 - 1]
  test r13b, r13b
  je L23660
L236c0:
  mov ecx, dword ptr [rcx]
  mov eax, r12d
  cdq 
  idiv ecx
  lea eax, [rdx + rcx]
  cdq 
  idiv ecx
  movsxd rbp, edx
  cmp byte ptr [r14 + rbp], 0
  jne L235d6
  mov rdx, qword ptr [rsp + 0x60]
  mov rcx, qword ptr [rsp + 0x78]
  call fn_3e9b0
  movq xmm2, qword ptr [rsp + 0x1b8]
  movss xmm0, dword ptr [rsp + 0x1c0]
L236fd:
  mulps xmm2, xmm10
  mov rcx, qword ptr [rsp + 0x38]
  sub edi, 1
  add r12d, 1
  lea rax, [rbp + rbp*2]
  mulss xmm0, xmm9
  lea rax, [rcx + rax*4]
  movq xmm3, qword ptr [rax]
  addss xmm0, dword ptr [rax + 8]
  addps xmm3, xmm2
  movss dword ptr [rax + 8], xmm0
  movlps qword ptr [rax], xmm3
  mov rax, qword ptr [rsp + 0x58]
  lea rax, [rax + rbp*4]
  addss xmm9, dword ptr [rax]
  movss dword ptr [rax], xmm9
  cmp edi, esi
  jne L235e5
L2374a:
  mov ebx, r15d
  movdqu xmm9, xmm11
  movdqu xmm10, xmmword ptr [rsp + 0xb0]
  movdqu xmm11, xmmword ptr [rsp + 0x80]
  movdqu xmm1, xmmword ptr [rsp + 0xc0]
  mov r13d, dword ptr [rsp + 0xd8]
  movq xmm4, qword ptr [rsp + 0xe0]
  mov r15, qword ptr [rsp + 0x60]
  mov r11, qword ptr [rsp + 0xe8]
  jmp L22daa
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L23798:
  mov rbx, qword ptr [rsp + 0x58]
  mov rax, qword ptr [rsp + 0x38]
  movdqu xmm9, xmm1
  movdqu xmm13, xmm4
  mov rdi, qword ptr [rsp + 0xf8]
  mov rsi, qword ptr [rsp + 0x278]
  mov rdx, rbx
  lea rcx, [rbx + rdi]
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L237c8:
  movss xmm1, dword ptr [rdx]
  movups xmm0, xmm6
  comiss xmm1, xmm6
  jbe L237d8
  divss xmm0, xmm1
L237d8:
  movss xmm2, dword ptr [rax + 8]
  movq xmm1, qword ptr [rax]
  add rdx, 4
  add rax, 0xc
  mulss xmm2, xmm0
  shufps xmm0, xmm0, 0xe0
  mulps xmm1, xmm0
  movss dword ptr [rax - 4], xmm2
  movlps qword ptr [rax - 0xc], xmm1
  cmp rcx, rdx
  jne L237c8
  mov rdi, qword ptr [rsp + 0x38]
  mov rax, rsi
  sub rax, rdi
  mov qword ptr [rsp + 0x70], rax
  mov qword ptr [rsp + 0x20], rax
L23817:
  mov dword ptr [rsp + 0x60], 3
  lea r15, [rsp + 0x1c4]
  movq xmm8, qword ptr [rip + num_43140]  # 0.25
L23830:
  cmp qword ptr [rsp + 0x70], 0
  je L239d8
  movabs rbx, 0x7ffffffffffffff8
L23846:
  mov rax, qword ptr [rsp + 0x20]
  cmp rbx, rax
  jb L23e08
  mov rcx, qword ptr [rsp + 0x20]
  call _Znwy
  mov rcx, qword ptr [rsp + 0x38]
  mov rdi, rax
  cmp rsi, rcx
  je L23dd8
L2386f:
  mov rax, qword ptr [rsp + 0x38]
  mov rdx, rdi
  .byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr [rax + rax]
L23880:
  mov rcx, qword ptr [rax]
  add rax, 0xc
  add rdx, 0xc
  mov qword ptr [rdx - 0xc], rcx
  mov ecx, dword ptr [rax - 4]
  mov dword ptr [rdx - 4], ecx
  cmp rsi, rax
  jne L23880
  mov r8d, dword ptr [rsp + 0x30]
  test r8d, r8d
  je L23a35
L238a8:
  mov rax, qword ptr [rsp + 0x1f0]
  mov qword ptr [rsp + 0x28], r14
  xor r10d, r10d
  lea r8, [rdi + 0xc]
  mov r11, qword ptr [rsp + 0x38]
  mov r14d, dword ptr [rsp + 0x30]
  mov r9d, 0xffffffff
  movzx ebp, byte ptr [rax]
  mov r13, qword ptr [rsp + 0x200]
  mov r12, qword ptr [rsp + 0x1f8]
  jmp L2395e
  .byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00  # nop dword ptr [rax]
L238e8:
  mov ecx, dword ptr [r12]
  mov eax, r10d
  cdq 
  idiv ecx
  lea eax, [rdx + rcx]
  cdq 
  idiv ecx
  movsxd rdx, edx
  lea rax, [rdx + rdx*2]
  lea rbx, [rdi + rax*4]
  mov eax, r9d
  cdq 
  idiv ecx
  lea eax, [rdx + rcx]
  cdq 
  idiv ecx
  movsxd rdx, edx
  lea rax, [rdx + rdx*2]
  lea rdx, [rdi + rax*4]
L2391a:
  movss xmm0, dword ptr [rdx + 8]
  add r11, 0xc
  add r9d, 1
  add r8, 0xc
  addss xmm0, dword ptr [rbx + 8]
  movq xmm3, qword ptr [rdx]
  addss xmm0, xmm1
  movq xmm1, qword ptr [rbx]
  addps xmm1, xmm3
  mulss xmm0, xmm7
  addps xmm1, xmm2
  mulps xmm1, xmm8
  movss dword ptr [r11 - 4], xmm0
  movlps qword ptr [r11 - 0xc], xmm1
  cmp r10d, r14d
  je L23a30
L2395e:
  movss xmm0, dword ptr [r8 - 4]
  mov rbx, r8
  add r10d, 1
  mov ecx, r9d
  movq xmm2, qword ptr [r8 - 0xc]
  movups xmm1, xmm0
  addps xmm2, xmm2
  addss xmm1, xmm0
  test bpl, bpl
  jne L238e8
  mov eax, dword ptr [r13]
  sub eax, 1
  cmp r10d, eax
  jg L23a00
  mov dword ptr [rsp + 0x1c4], r9d
  mov rdx, rdi
  mov dword ptr [rsp + 0x2b0], 0
  cmp r9d, -1
  je L2391a
L239b3:
  mov rdx, r15
L239b6:
  cmp ecx, eax
  jg L239f0
  movsxd rax, dword ptr [rdx]
  lea rax, [rax + rax*2]
  lea rdx, [rdi + rax*4]
  jmp L2391a
L239ca:
  sub dword ptr [rsp + 0x60], 1
  .byte 0x0f,0x84; .long L23a52-.-4  # je L23a52
  nop dword ptr [rax]
L239d8:
  mov rax, qword ptr [rsp + 0x38]
  cmp rsi, rax
  je L23e35
  xor edi, edi
  jmp L2386f
  nop dword ptr [rax]
L239f0:
  cdqe 
  lea rax, [rax + rax*2]
  lea rdx, [rdi + rax*4]
  jmp L2391a
  nop 
L23a00:
  movsxd rdx, eax
  mov dword ptr [rsp + 0x1c4], r9d
  mov dword ptr [rsp + 0x2b0], 0
  lea rdx, [rdx + rdx*2]
  lea rbx, [rdi + rdx*4]
  cmp r9d, -1
  jne L239b3
  mov rdx, qword ptr [rsp + 0x50]
  xor ecx, ecx
  jmp L239b6
  nop dword ptr [rax]
L23a30:
  mov r14, qword ptr [rsp + 0x28]
L23a35:
  test rdi, rdi
  je L23a47
  mov rdx, qword ptr [rsp + 0x20]
  mov rcx, rdi
  call _ZdlPvy
L23a47:
  sub dword ptr [rsp + 0x60], 1
  jne L23830
L23a52:
  movsxd r11, dword ptr [rsp + 0x14c]
  movsxd rcx, dword ptr [rsp + 0x144]
  movabs rdx, 0xaaaaaaaaaaaaaaab
  lea rax, [r11 + r11*2]
  shl rax, 4
  mov r9, qword ptr [rsp + rax + 0x3a0]
  mov r10, qword ptr [rsp + rax + 0x398]
  mov r8, r9
  sub r8, r10
  sar r8, 2
  imul rdx, r8
  cmp rdx, rcx
  jb L23da0
  cmp rcx, rdx
  jae L23ab8
  lea rdx, [rcx + rcx*2]
  lea rdx, [r10 + rdx*4]
  cmp r9, rdx
  je L23ab8
  mov qword ptr [rsp + rax + 0x3a0], rdx
  nop dword ptr [rax]
L23ab8:
  mov eax, dword ptr [rsp + 0x30]
  test eax, eax
  je L22070
  mov rdx, qword ptr [rsp + 0x230]
  mov rsi, qword ptr [rsp + 0x238]
  mov r9, qword ptr [rsp + 0x38]
  mov r10, qword ptr [rsp + 0xa0]
  mov r12, qword ptr [rdx + 0x10]
  mov rcx, qword ptr [rdx]
  mov rax, qword ptr [r12]
  movzx ebp, byte ptr [rax]
  mov rax, qword ptr [rdx + 8]
  movsxd rax, dword ptr [rax]
  lea rax, [rax + rax*2]
  lea rax, [rcx + rax*8]
  xor ecx, ecx
  mov rdi, qword ptr [rax]
  lea rax, [r11 + r11*2]
  shl rax, 4
  mov r8, qword ptr [rsp + rax + 0x398]
  mov rax, qword ptr [rsp + 0x240]
  movsxd rbx, dword ptr [rax]
  jmp L23b77
L23b20:
  mov rax, qword ptr [r12 + 8]
  mov r13d, dword ptr [rax]
  mov eax, ecx
  cdq 
  idiv r13d
  lea eax, [rdx + r13]
  cdq 
  idiv r13d
  movsxd rdx, edx
L23b39:
  lea rax, [rdx + rdx*8]
  add rcx, 1
  add r9, 0xc
  add r8, 0xc
  lea rax, [rdi + rax*4]
  movss xmm0, dword ptr [rax + 0x20]
  minss xmm0, dword ptr [rax + 8]
  subss xmm0, dword ptr [rsi + rbx*4]
  mov qword ptr [r8 - 0xc], r15
  xorps xmm0, xmm15
  maxss xmm0, xmm1
  movss dword ptr [r8 - 4], xmm0
  cmp r10, rcx
  je L22070
L23b77:
  mov r15, qword ptr [r9]
  movss xmm1, dword ptr [r9 + 8]
  test bpl, bpl
  jne L23b20
  mov rax, qword ptr [r12 + 0x10]
  mov eax, dword ptr [rax]
  sub eax, 1
  movsxd rdx, eax
  cmp eax, ecx
  cmovge rdx, rcx
  jmp L23b39
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L23ba0:
  mov qword ptr [rsp + 0x260], 0
  mov qword ptr [rsp + 0x280], 0
  mov qword ptr [rsp + 0x2a0], 0
  movups xmmword ptr [rsp + 0x250], xmm0
  movups xmmword ptr [rsp + 0x270], xmm0
  movups xmmword ptr [rsp + 0x290], xmm0
  test al, al
  jne L23e4f
  mov rsi, qword ptr [rsp + 0x278]
  mov qword ptr [rsp + 0x70], rsi
  mov qword ptr [rsp + 0x20], rsi
L23bf6:
  mov qword ptr [rsp + 0x110], 0
  xor r14d, r14d
  mov qword ptr [rsp + 0x38], 0
  mov qword ptr [rsp + 0x58], 0
  jmp L23817
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L23c20:
  mov esi, dword ptr [rsp + 0x144]
  mov dword ptr [rsp + 0x30], esi
  jmp L228bb
L23c30:
  xorps xmm3, xmm3
  pxor xmm1, xmm1
  jmp L22117
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L23c40:
  mov rdx, qword ptr [rsp + 0x60]
  mov r8d, dword ptr [rsp + 0x20]
  lea rcx, [rsp + 0x1a8]
  mov dword ptr [rsp + 0x90], eax
  call fn_3e9b0
  test edi, edi
  mov dword ptr [rsp + 0x158], edi
  movq xmm2, qword ptr [rsp + 0x1a8]
  mov dword ptr [rsp + 0x15c], 0
  mov rdx, qword ptr [rsp + 0x70]
  movss xmm0, dword ptr [rsp + 0x1b0]
  mov eax, dword ptr [rsp + 0x90]
  jns L23c9c
  xor eax, eax
  lea rdx, [rsp + 0x15c]
L23c9c:
  cmp eax, ebp
  jg L23ca2
  mov ebp, dword ptr [rdx]
L23ca2:
  movsxd rbp, ebp
L23ca5:
  mulps xmm2, xmm10
  mov rcx, qword ptr [rsp + 0x38]
  lea rax, [rbp + rbp*2]
  mulss xmm0, xmm9
  lea rax, [rcx + rax*4]
  movq xmm3, qword ptr [rax]
  addss xmm0, dword ptr [rax + 8]
  addps xmm3, xmm2
  movss dword ptr [rax + 8], xmm0
  movlps qword ptr [rax], xmm3
  mov rax, qword ptr [rsp + 0x58]
  lea rax, [rax + rbp*4]
  movss xmm0, dword ptr [rax]
  addss xmm0, xmm9
  movss dword ptr [rax], xmm0
  jmp L23576
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L23cf0:
  mov r8d, dword ptr [rsp + 0x20]
  mov rdx, qword ptr [rsp + 0x60]
  lea rcx, [rsp + 0x1a8]
  call fn_3e9b0
  movq xmm2, qword ptr [rsp + 0x1a8]
  movss xmm0, dword ptr [rsp + 0x1b0]
  jmp L23ca5
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L23d20:
  mov rdx, qword ptr [rsp + 0x60]
  mov rcx, qword ptr [rsp + 0x78]
  mov dword ptr [rsp + 0x90], eax
  call fn_3e9b0
  mov eax, dword ptr [rsp + 0x90]
  test r12d, r12d
  mov rdx, qword ptr [rsp + 0x28]
  mov dword ptr [rsp + 0x158], r12d
  cmovns rdx, qword ptr [rsp + 0x70]
  mov dword ptr [rsp + 0x15c], 0
  movq xmm2, qword ptr [rsp + 0x1b8]
  movss xmm0, dword ptr [rsp + 0x1c0]
  cmp ebp, eax
  jl L23d76
  mov ebp, dword ptr [rdx]
L23d76:
  movsxd rbp, ebp
  jmp L236fd
  .byte 0x66,0x90  # nop 
L23d80:
  mov rdx, rbx
  mov eax, 0xffffffff
  jmp L218fd
L23d8d:
  mov dword ptr [rsp + 0xac], edx
  mov esi, dword ptr [rsp + 0x30]
  xor r13d, r13d
  jmp L22c26
L23da0:
  sub rcx, rdx
  mov rsi, qword ptr [rsp + 0x98]
  mov r8, rcx
  mov rdx, r8
  lea rcx, [rsi + rax + 0x18]
  call fn_34840
  movsxd r11, dword ptr [rsp + 0x14c]
  jmp L23ab8
L23dc8:
  sub rdx, rax
  mov rcx, r13
  call fn_35c00
  jmp L2203d
L23dd8:
  mov r9d, dword ptr [rsp + 0x30]
  test r9d, r9d
  jne L238a8
  mov rdx, qword ptr [rsp + 0x20]
  mov rcx, rax
  call _ZdlPvy
  sub dword ptr [rsp + 0x60], 1
  jne L23846
  jmp L23a52
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L23e08:
  cmp qword ptr [rsp + 0x70], 0
  jns L23e4a
  call _ZSt28__throw_bad_array_new_lengthv
L23e15:
  mov rcx, qword ptr [rsp + 0x50]
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  mov rcx, qword ptr [rsp + 0x318]
  test rcx, rcx
  jne L222ad
  jmp L222bd
L23e35:
  mov r10d, dword ptr [rsp + 0x30]
  test r10d, r10d
  je L239ca
  xor edi, edi
  jmp L238a8
L23e4a:
  call _ZSt17__throw_bad_allocv
L23e4f:
  mov qword ptr [rsp + 0x20], 0
  xor esi, esi
  mov qword ptr [rsp + 0x70], 0
  jmp L23bf6
L23e68:
  mov esi, dword ptr [rsp + 0x30]
  xor r13d, r13d
  jmp L22c26
L23e74:
  lea rcx, [rip + str_420be]  # 'basic_string::append'
  call _ZSt20__throw_length_errorPKc
L23e80:
  lea rcx, [rip + str_420be]  # 'basic_string::append'
  call _ZSt20__throw_length_errorPKc
L23e8c:
  lea rax, [rsp + 0x1d0]
  lea rcx, [rip + str_420d8]  # 'cannot create std::vector larger than max_size()'
  mov qword ptr [rsp + 0x60], rax
  call _ZSt20__throw_length_errorPKc
L23ea5:
  xor r12d, r12d
  mov esi, dword ptr [rsp + 0x30]
  xor r13d, r13d
  mov dword ptr [rsp + 0xac], r12d
  jmp L22c26
L23ebc:
  lea rcx, [rip + str_420be]  # 'basic_string::append'
  call _ZSt20__throw_length_errorPKc
L23ec8:
  lea rcx, [rip + str_420be]  # 'basic_string::append'
  call _ZSt20__throw_length_errorPKc
L23ed4:
  lea rcx, [rip + str_420be]  # 'basic_string::append'
  call _ZSt20__throw_length_errorPKc
L23ee0:
  lea rcx, [rip + str_420be]  # 'basic_string::append'
  call _ZSt20__throw_length_errorPKc
L23eec:
  lea rcx, [rip + str_420be]  # 'basic_string::append'
  call _ZSt20__throw_length_errorPKc
L23ef8:
  lea rcx, [rip + str_420be]  # 'basic_string::append'
  call _ZSt20__throw_length_errorPKc
  mov rsi, rax
L23f07:
  mov rcx, rbx
  mov rbx, rsi
  call fn_34a10
  lea rcx, [rsp + 0x250]
  call fn_35d70
  lea rax, [rsp + 0x1d0]
  mov qword ptr [rsp + 0x60], rax
L23f2c:
  mov rcx, qword ptr [rsp + 0x60]
  call fn_34dd0
L23f36:
  lea rcx, [rsp + 0x3c8]
  call fn_34a10
  lea rcx, [rsp + 0x398]
  call fn_34a10
  mov rcx, qword ptr [rsp + 0x318]
  mov rdx, qword ptr [rsp + 0x328]
  sub rdx, rcx
  test rcx, rcx
  je L23f6d
  call _ZdlPvy
L23f6d:
  mov rcx, qword ptr [rsp + 0x300]
  mov rdx, qword ptr [rsp + 0x310]
  sub rdx, rcx
  test rcx, rcx
  je L23f8a
  call _ZdlPvy
L23f8a:
  mov rcx, rbx
  call _Unwind_Resume
  mov rbx, rax
  jmp L23f2c
  mov rbx, rax
L23f9a:
  mov rcx, qword ptr [rsp + 0x50]
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  jmp L23f36
L23fa6:
  mov rcx, qword ptr [rsp + 0x48]
  mov rbx, rax
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  jmp L23f9a
  jmp L23fa6
  jmp L23fa6
  jmp L23fa6
  lea rcx, [rsp + 0x290]
  mov rsi, rax
  lea rbx, [rsp + 0x270]
  call fn_35f20
  jmp L23f07
  mov rbx, rax
  jmp L23f36
  mov rbx, rax
  lea rcx, [rsp + 0x398]
  call fn_34a10
  mov rcx, rbx
  call _Unwind_Resume
  nop 

  .section ".text$_ZN12_GLOBAL__N_1L4initEv!24000","x"
  .linkonce discard
  .p2align 4

# ---- fn_24000  (2044 bytes)
fn_24000:
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x150
  movups xmmword ptr [rsp + 0xb0], xmm6
  movups xmmword ptr [rsp + 0xc0], xmm7
  movups xmmword ptr [rsp + 0xd0], xmm8
  movups xmmword ptr [rsp + 0xe0], xmm9
  movups xmmword ptr [rsp + 0xf0], xmm10
  movups xmmword ptr [rsp + 0x100], xmm11
  movups xmmword ptr [rsp + 0x110], xmm12
  movups xmmword ptr [rsp + 0x120], xmm13
  movups xmmword ptr [rsp + 0x130], xmm14
  movups xmmword ptr [rsp + 0x140], xmm15
  mov rax, qword ptr [rcx + 0x20]
  mov r12, qword ptr [rcx + 0x18]
  mov rdx, rax
  sub rdx, r12
  mov rsi, rcx
  mov r13, rdx
  movabs rcx, 0x1ffffffffffffffc
  sar r13, 2
  cmp rcx, rdx
  jb L247ce
  test r13, r13
  je L24478
  shl r13, 4
  mov rcx, r13
  call _Znwy
  movups xmm0, xmmword ptr [rip + num_43030]  # 0
  lea rdx, [rax + r13]
  mov qword ptr [rsp + 0x70], rax
  mov rdi, rax
  mov rcx, rdx
  mov qword ptr [rsp + 0x80], rdx
  sub rcx, rax
  and ecx, 0x10
  je L240e0
  movups xmmword ptr [rax], xmm0
  lea rax, [rax + 0x10]
  cmp rdx, rax
  je L240f0
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L240e0:
  movups xmmword ptr [rax], xmm0
  add rax, 0x20
  movups xmmword ptr [rax - 0x10], xmm0
  cmp rdx, rax
  jne L240e0
L240f0:
  mov rax, qword ptr [rsi + 0x20]
  mov r12, qword ptr [rsi + 0x18]
  mov qword ptr [rsp + 0x78], rdx
  movabs rdx, 0x2aaaaaaaaaaaaaa8
  mov rcx, rax
  sub rcx, r12
  cmp rdx, rcx
  jb L247da
  pxor xmm0, xmm0
  sar rcx, 2
  mov qword ptr [rsp + 0xa0], 0
  movups xmmword ptr [rsp + 0x90], xmm0
  je L24498
  lea rdx, [rcx + rcx*2]
  lea rbp, [rdx*4]
  mov rcx, rbp
  mov r14, rbp
  call _Znwy
  lea rdx, [rax + rbp]
  mov qword ptr [rsp + 0x90], rax
  mov rbx, rax
  mov qword ptr [rsp + 0xa0], rdx
  .byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr cs:[rax + rax]
L24170:
  mov qword ptr [rax], 0
  add rax, 0xc
  mov dword ptr [rax - 4], 0
  cmp rax, rdx
  jne L24170
  mov rax, qword ptr [rsi + 0x20]
  mov r12, qword ptr [rsi + 0x18]
  mov r10, rax
  sub r10, r12
  sar r10, 2
L24199:
  mov qword ptr [rsp + 0x98], rdx
  cmp r12, rax
  je L244d0
  mov rbp, qword ptr [rsi + 0x48]
  mov r9, qword ptr [rsi + 0x30]
  mov r8, rdi
  xor eax, eax
  xor ecx, ecx
  pxor xmm14, xmm14
  jmp L241e8
L241c0:
  movups xmmword ptr [r8], xmm2
L241c4:
  add rcx, 1
  movlps qword ptr [rbx + rax], xmm0
  add r9, 0x10
  add r8, 0x10
  movss dword ptr [rbx + rax + 8], xmm10
  add rax, 0xc
  cmp rcx, r10
  jae L244d0
L241e8:
  movsxd rdx, dword ptr [r12 + rcx*4]
  movups xmm2, xmmword ptr [r9]
  movq xmm0, qword ptr [rbp + rax]
  movss xmm10, dword ptr [rbp + rax + 8]
  test edx, edx
  js L241c0
  mov r11, rdx
  movups xmm5, xmm2
  shl r11, 4
  shufps xmm5, xmm2, 0x1b
  add r11, rdi
  movups xmm1, xmmword ptr [r11]
  movups xmm3, xmm1
  movups xmm4, xmm1
  movups xmm6, xmm1
  shufps xmm3, xmm1, 0
  mulps xmm5, xmm3
  shufps xmm6, xmm1, 0xaa
  shufps xmm4, xmm1, 0x55
  shufps xmm1, xmm1, 0xff
  mulps xmm1, xmm2
  movups xmm3, xmm2
  shufps xmm3, xmm2, 0x4e
  mulps xmm4, xmm3
  movups xmm3, xmm2
  shufps xmm3, xmm2, 0xb1
  mulps xmm3, xmm6
  movups xmm2, xmm5
  addps xmm2, xmm1
  subps xmm1, xmm5
  movups xmm5, xmm3
  shufps xmm2, xmm1, 0xd8
  shufps xmm2, xmm2, 0xd8
  movups xmm1, xmm2
  addps xmm2, xmm4
  subps xmm1, xmm4
  shufps xmm2, xmm1, 0xe4
  addps xmm5, xmm2
  subps xmm2, xmm3
  movups xmm6, xmm5
  movups xmm1, xmm2
  movups xmm4, xmm5
  mulss xmm1, xmm2
  shufps xmm6, xmm5, 0x55
  unpckhps xmm4, xmm5
  movups xmm3, xmm2
  mulss xmm6, xmm6
  shufps xmm3, xmm2, 0xff
  mulss xmm4, xmm4
  mulss xmm3, xmm3
  addss xmm1, xmm6
  addss xmm1, xmm4
  addss xmm1, xmm3
  sqrtss xmm1, xmm1
  comiss xmm1, dword ptr [rip + num_43010]  # 1e-06
  jbe L244c0
  shufps xmm2, xmm5, 0x9c
  shufps xmm1, xmm1, 0
  shufps xmm2, xmm2, 0x78
  divps xmm2, xmm1
L242c3:
  movups xmmword ptr [r8], xmm2
  movq xmm9, qword ptr [r11]
  movups xmm7, xmm0
  lea rdx, [rdx + rdx*2]
  movss xmm5, dword ptr [r11 + 0xc]
  shufps xmm7, xmm7, 0xe5
  movups xmm11, xmm7
  movss xmm1, dword ptr [r11 + 8]
  movups xmm7, xmm9
  movups xmm3, xmm9
  movups xmm4, xmm11
  movq xmm6, qword ptr [rip + num_43018]  # -0
  shufps xmm7, xmm7, 0xe5
  movups xmm13, xmm7
  movups xmm7, xmm0
  movups xmm2, xmm1
  mulss xmm3, xmm14
  xorps xmm2, xmmword ptr [rip + num_43020]  # -0
  movups xmm8, xmm11
  mulss xmm7, xmm5
  xorps xmm6, xmm9
  movups xmm15, xmm9
  mulss xmm4, xmm5
  lea rdx, [rbx + rdx*4]
  mulss xmm8, xmm9
  addss xmm7, xmm3
  movups xmm3, xmm10
  mulss xmm3, xmm13
  addss xmm7, xmm3
  movups xmm3, xmm11
  mulss xmm3, xmm1
  mulss xmm11, xmm13
  subss xmm7, xmm3
  movups xmm3, xmm5
  unpcklps xmm3, xmm2
  movups xmm12, xmm7
  shufps xmm12, xmm12, 0xe0
  mulps xmm12, xmm3
  movups xmm3, xmm10
  mulss xmm3, xmm9
  shufps xmm9, xmm9, 0xe1
  subss xmm4, xmm3
  movups xmm3, xmm13
  mulss xmm3, xmm14
  addss xmm4, xmm3
  movups xmm3, xmm0
  mulss xmm3, xmm1
  addss xmm4, xmm3
  movups xmm3, xmm10
  mulss xmm3, xmm5
  addss xmm3, xmm8
  movups xmm8, xmm0
  mulss xmm8, xmm13
  mulss xmm0, xmm15
  subss xmm3, xmm8
  movups xmm8, xmm1
  mulss xmm8, xmm14
  mulss xmm1, xmm10
  addss xmm3, xmm8
  movq xmm8, qword ptr [rip + num_43018]  # -0
  xorps xmm9, xmm8
  movups xmm8, xmm3
  shufps xmm8, xmm8, 0xe0
  mulps xmm9, xmm8
  movups xmm8, xmm5
  mulss xmm8, xmm14
  mulss xmm3, xmm5
  subss xmm8, xmm0
  subss xmm8, xmm11
  subss xmm8, xmm1
  movups xmm1, xmm8
  shufps xmm1, xmm1, 0xe0
  mulps xmm1, xmm6
  movups xmm10, xmm1
  movups xmm0, xmm1
  movups xmm1, xmm2
  addps xmm10, xmm12
  subps xmm0, xmm12
  unpcklps xmm1, xmm5
  mulss xmm2, xmm8
  movss xmm0, xmm10
  movups xmm10, xmm4
  shufps xmm10, xmm10, 0xe0
  mulps xmm1, xmm10
  addps xmm0, xmm1
  movups xmm1, xmm0
  addps xmm0, xmm9
  subps xmm1, xmm9
  movss xmm0, xmm1
  movq xmm1, qword ptr [rdx]
  addps xmm0, xmm1
  movups xmm1, xmm6
  shufps xmm1, xmm1, 0xe5
  mulss xmm1, xmm7
  mulss xmm6, xmm4
  addss xmm2, xmm1
  subss xmm2, xmm6
  addss xmm2, xmm3
  addss xmm2, dword ptr [rdx + 8]
  movups xmm10, xmm2
  jmp L241c4
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L24478:
  mov qword ptr [rsp + 0x70], 0
  xor edi, edi
  mov qword ptr [rsp + 0x80], 0
  mov qword ptr [rsp + 0x78], 0
L24498:
  xor r10d, r10d
  xor r14d, r14d
  xor ebx, ebx
  xor edx, edx
  mov qword ptr [rsp + 0x90], 0
  mov qword ptr [rsp + 0xa0], 0
  jmp L24199
  nop 
L244c0:
  movups xmm2, xmmword ptr [rip + num_43030]  # 0
  jmp L242c3
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L244d0:
  lea rax, [rsp + 0x90]
  mov qword ptr [rsp + 0x60], rsi
  mov qword ptr [rsp + 0x68], rax
  mov qword ptr [rsp + 0x28], 0
  mov dword ptr [rsp + 0x30], 0
  mov qword ptr [rsp + 0x38], 0
  mov dword ptr [rsp + 0x40], 0
  mov qword ptr [rsp + 0x48], 0
  mov dword ptr [rsp + 0x50], 0
  test r10, r10
  je L246b0
  movabs r9, 0x745f6c5f6c656b73
  mov rcx, qword ptr [rsi]
  xor edx, edx
  mov rax, rcx
  jmp L24549
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L24538:
  add rdx, 1
  add rax, 0x20
  cmp r10, rdx
  je L246b0
L24549:
  cmp qword ptr [rax + 8], 0xc
  jne L24538
  mov r8, qword ptr [rax]
  cmp qword ptr [r8], r9
  jne L24538
  cmp dword ptr [r8 + 8], 0x68676968
  jne L24538
  movabs r8, 0x745f725f6c656b73
  lea rax, [rdx + rdx*2]
  lea rax, [rbx + rax*4]
  mov rdx, qword ptr [rax]
  mov eax, dword ptr [rax + 8]
  mov qword ptr [rsp + 0x54], rdx
  mov dword ptr [rsp + 0x5c], eax
  xor eax, eax
  jmp L245a1
  .byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr [rax + rax]
L24590:
  add rax, 1
  add rcx, 0x20
  cmp r10, rax
  je L246b0
L245a1:
  cmp qword ptr [rcx + 8], 0xc
  jne L24590
  mov rdx, qword ptr [rcx]
  cmp qword ptr [rdx], r8
  jne L24590
  cmp dword ptr [rdx + 8], 0x68676968
  jne L24590
  lea rax, [rax + rax*2]
  movss xmm5, dword ptr [rip + num_43078]  # 0.06
  movss xmm3, dword ptr [rip + num_43060]  # nan
  movss xmm4, dword ptr [rsp + 0x58]
  lea rax, [rbx + rax*4]
  mov rdx, qword ptr [rax]
  mov eax, dword ptr [rax + 8]
  mov qword ptr [rsp + 0x28], rdx
  movss xmm2, dword ptr [rsp + 0x28]
  subss xmm2, dword ptr [rsp + 0x54]
  movss xmm0, dword ptr [rsp + 0x2c]
  mov dword ptr [rsp + 0x30], eax
  movups xmm1, xmm2
  andps xmm1, xmm3
  comiss xmm5, xmm1
  ja L246b0
  mulss xmm1, dword ptr [rip + num_43128]  # 0.5
  subss xmm0, xmm4
  andps xmm0, xmm3
  comiss xmm0, xmm1
  ja L246b0
  pxor xmm0, xmm0
  movss xmm6, dword ptr [rip + num_4303c]  # 1
  comiss xmm2, xmm0
  ja L24638
  movss xmm6, dword ptr [rip + num_43164]  # -1
L24638:
  lea rbp, [rsp + 0x54]
  lea rsi, [rsp + 0x60]
  mov r8, rbp
  lea rdx, [rip + str_42123]  # 'skel_l_hand'
  mov rcx, rsi
  call fn_3eb80
  test al, al
  je L24670
  lea r8, [rsp + 0x28]
  lea rdx, [rip + str_4213b]  # 'skel_r_hand'
  mov rcx, rsi
  call fn_3eb80
  test al, al
  jne L24690
L24670:
  mov r8, rbp
  lea rdx, [rip + str_4212f]  # 'skel_l_foot'
  mov rcx, rsi
  call fn_3eb80
  test al, al
  jne L2473f
L2468a:
  cvttss2si esi, xmm6
  jmp L246b2
L24690:
  movss xmm0, dword ptr [rsp + 0x28]
  subss xmm0, dword ptr [rsp + 0x54]
  movss xmm1, dword ptr [rip + num_4307c]  # 0.1
  mulss xmm0, xmm6
  comiss xmm1, xmm0
  jbe L24670
  nop dword ptr [rax]
L246b0:
  xor esi, esi
L246b2:
  test rbx, rbx
  je L246c2
  mov rdx, r14
  mov rcx, rbx
  call _ZdlPvy
L246c2:
  test rdi, rdi
  je L246d3
  mov rdx, r13
  mov rcx, rdi
  call _ZdlPvy
  nop 
L246d3:
  movups xmm6, xmmword ptr [rsp + 0xb0]
  mov eax, esi
  movups xmm7, xmmword ptr [rsp + 0xc0]
  movups xmm8, xmmword ptr [rsp + 0xd0]
  movups xmm9, xmmword ptr [rsp + 0xe0]
  movups xmm10, xmmword ptr [rsp + 0xf0]
  movups xmm11, xmmword ptr [rsp + 0x100]
  movups xmm12, xmmword ptr [rsp + 0x110]
  movups xmm13, xmmword ptr [rsp + 0x120]
  movups xmm14, xmmword ptr [rsp + 0x130]
  movups xmm15, xmmword ptr [rsp + 0x140]
  add rsp, 0x150
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  ret 
L2473f:
  lea r8, [rsp + 0x28]
  lea rdx, [rip + str_42147]  # 'skel_l_toe0'
  mov rcx, rsi
  call fn_3eb80
  test al, al
  je L2468a
  lea r8, [rsp + 0x38]
  lea rdx, [rip + str_42153]  # 'skel_r_foot'
  mov rcx, rsi
  call fn_3eb80
  test al, al
  je L2468a
  lea r8, [rsp + 0x48]
  lea rdx, [rip + str_4215f]  # 'skel_r_toe0'
  mov rcx, rsi
  call fn_3eb80
  test al, al
  je L2468a
  movss xmm0, dword ptr [rsp + 0x2c]
  subss xmm0, dword ptr [rsp + 0x58]
  pxor xmm1, xmm1
  mulss xmm0, xmm6
  comiss xmm1, xmm0
  jae L246b0
  movss xmm0, dword ptr [rsp + 0x4c]
  subss xmm0, dword ptr [rsp + 0x3c]
  mulss xmm0, xmm6
  comiss xmm1, xmm0
  jb L2468a
  jmp L246b0
L247ce:
  lea rcx, [rip + str_420d8]  # 'cannot create std::vector larger than max_size()'
  call _ZSt20__throw_length_errorPKc
L247da:
  lea rcx, [rip + str_420d8]  # 'cannot create std::vector larger than max_size()'
  call _ZSt20__throw_length_errorPKc
  mov rbx, rax
  lea rcx, [rsp + 0x70]
  call fn_34690
  mov rcx, rbx
  call _Unwind_Resume
  nop 

  .section ".text$_ZN12_GLOBAL__N_1L4initEv!24800","x"
  .linkonce discard
  .p2align 4

# ---- fn_24800  (305 bytes)
fn_24800:
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x250
  movdqu xmm0, xmmword ptr [rcx]
  movups xmmword ptr [rsp + 0x40], xmm0
  lea rcx, [rsp + 0x40]
  mov r14, qword ptr [rip + g_shared2_41350]
  lea rax, [r14 + 0x526e340]
  call rax
  mov qword ptr [rsp + 0x38], 0
  mov rbx, rax
  cmp rax, 0xffff
  jbe L24850
  lea rax, [rax + 0x100]
  cmp rbx, rax
  jb L24870
  nop 
L24850:
  xor ebx, ebx
L24852:
  mov rax, rbx
  add rsp, 0x250
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  ret 
  .byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr [rax + rax]
L24870:
  movabs rsi, 0x7fffffff0000
  cmp rsi, rax
  jb L24850
  mov r13, qword ptr [rip + __imp_GetCurrentProcess]
  lea rbp, [rsp + 0x50]
  lea r12, [rsp + 0x38]
  call r13
  mov qword ptr [rsp + 0x20], r12
  mov r8, rbp
  mov rdx, rbx
  mov rdi, qword ptr [rip + __imp_ReadProcessMemory]
  mov rcx, rax
  mov r9d, 0x100
  call rdi
  test eax, eax
  je L24850
  cmp qword ptr [rsp + 0x38], 0x100
  jne L24850
  mov rcx, rbx
  lea rax, [r14 + 0x4e258a0]
  call rax
  mov qword ptr [rsp + 0x38], 0
  mov rbx, rax
  cmp rax, 0xffff
  jbe L24850
  lea rax, [rax + 0x200]
  cmp rbx, rax
  jae L24850
  cmp rsi, rax
  jb L24850
  call r13
  mov qword ptr [rsp + 0x20], r12
  mov r8, rbp
  mov rdx, rbx
  mov rcx, rax
  mov r9d, 0x200
  call rdi
  test eax, eax
  je L24850
  cmp qword ptr [rsp + 0x38], 0x200
  jne L24850
  jmp L24852

  .section ".text$_ZN12_GLOBAL__N_1L4initEv!24940","x"
  .linkonce discard
  .p2align 4

# ---- vise_log  (180 bytes)
vise_log:
  push rdi
  push rsi
  push rbx
  sub rsp, 0x2a0
  mov rax, qword ptr [rip + g_host_41360]
  mov qword ptr [rsp + 0x2c8], rdx
  mov rbx, rcx
  mov qword ptr [rsp + 0x2d0], r8
  mov qword ptr [rsp + 0x2d8], r9
  test rax, rax
  je L249e9
  cmp qword ptr [rax + 0x10], 0
  je L249e9
  lea rsi, [rsp + 0x40]
  mov r9, qword ptr [rip + g_logname_41340]
  mov edx, 0x258
  lea r8, [rip + str_4216b]  # '[%s] '
  mov rcx, rsi
  call _Z8snprintfPcyPKcz
  mov edx, 0x258
  mov r8, rbx
  lea r9, [rsp + 0x2c8]
  cdqe 
  mov qword ptr [rsp + 0x38], r9
  sub rdx, rax
  lea rcx, [rsi + rax]
  call __mingw_vsnprintf
  mov rbx, qword ptr [rip + g_host_41360]
  mov rcx, rsi
  call strlen
  lea r8, [rsp + 0x20]
  mov edx, 2
  mov rdi, qword ptr [rbx + 0x10]
  mov qword ptr [rsp + 0x20], rsi
  mov qword ptr [rsp + 0x28], rax
  mov rcx, qword ptr [rbx + 8]
  call rdi
  nop 
L249e9:
  add rsp, 0x2a0
  pop rbx
  pop rsi
  pop rdi
  ret 

  .section ".text$_ZN12_GLOBAL__N_1L4initEv!24a00","x"
  .linkonce discard
  .p2align 4

# ---- fn_24a00  (119 bytes)
fn_24a00:
  push rsi
  push rbx
  sub rsp, 0x48
  mov qword ptr [rsp + 0x38], 0
  mov rbx, rcx
  mov rsi, r8
  cmp rcx, 0xffff
  jbe L24a36
  lea rax, [rcx + r8]
  movabs rcx, 0x7fffffff0000
  cmp rcx, rax
  jb L24a36
  cmp rbx, rax
  jb L24a40
L24a36:
  xor eax, eax
L24a38:
  add rsp, 0x48
  pop rbx
  pop rsi
  ret 
  nop 
L24a40:
  mov qword ptr [rsp + 0x68], rdx
  call qword ptr [rip + __imp_GetCurrentProcess]
  mov r8, qword ptr [rsp + 0x68]
  mov r9, rsi
  mov rdx, rbx
  mov rcx, rax
  lea rax, [rsp + 0x38]
  mov qword ptr [rsp + 0x20], rax
  call qword ptr [rip + __imp_ReadProcessMemory]
  test eax, eax
  je L24a36
  cmp qword ptr [rsp + 0x38], rsi
  sete al
  jmp L24a38

  .section ".text$_ZN12_GLOBAL__N_1L4initEv!24a80","x"
  .linkonce discard
  .p2align 4

# ---- fn_24a80  (789 bytes)
fn_24a80:
  push r15
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x88
  mov rsi, qword ptr [rsp + 0xf0]
  mov rbp, qword ptr [rsp + 0xf8]
  mov ebx, r9d
  mov rdi, rcx
  mov r13d, r8d
  mov qword ptr [rsp + 0x70], 0
  cmp ebx, r8d
  jb L24ad0
L24aba:
  xor eax, eax
  add rsp, 0x88
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  pop r15
  ret 
L24ad0:
  lea r8, [rsp + 0x70]
  call fn_25800
  test al, al
  je L24aba
  mov r9d, r13d
  mov rcx, qword ptr [rsp + 0x70]
  lea rax, [r9 + r9*2]
  shl rax, 4
  mov qword ptr [rsp + 0x30], rcx
  add rax, rbx
  lea r15, [rcx + rax*2]
  lea rax, [r15 - 0xffd0]
  cmp rax, -0x10003
  ja L24aba
  lea rax, [r15 + 0x30]
  xor r12d, r12d
  mov dword ptr [rsp + 0x44], r13d
  movabs r10, 0x9e3779b97f4a7c15
  mov rbx, rax
  mov r13, rax
  mov qword ptr [rsp + 0x50], rbp
  mov rax, qword ptr [rdi + 0x18]
  and ebx, 0xfff
  mov qword ptr [rsp + 0x38], r9
  cmp rbx, 0xfff
  mov qword ptr [rsp + 0x48], rsi
  setne r12b
  add r15, 0x31
  xor r14d, r14d
  sub r13, rbx
  mov r11, r15
  add r12, 1
  and r11d, 0xfff
  mov rbp, r11
  cmp qword ptr [rdi + 0x20], rax
  je L24c88
  .byte 0x66,0x90  # nop 
L24b70:
  mov rsi, r13
  shr rsi, 0xc
  imul rsi, r10
  shr rsi, 0x39
  mov r8, rsi
  lea rax, [rax + rsi*8]
  shl r8, 0xc
  add r8, qword ptr [rdi]
  cmp r13, qword ptr [rax]
  je L24c30
  mov qword ptr [rax], 0
  mov qword ptr [rsp + 0x78], 0
  cmp r13, 0xffff
  jbe L24aba
  lea rax, [r13 + 0x1000]
  cmp r13, rax
  jae L24aba
  movabs rdx, 0x7fffffff0000
  cmp rdx, rax
  jb L24aba
  mov qword ptr [rsp + 0x58], r8
  call qword ptr [rip + __imp_GetCurrentProcess]
  mov r8, qword ptr [rsp + 0x58]
  mov r9d, 0x1000
  mov rdx, r13
  mov rcx, rax
  lea rax, [rsp + 0x78]
  mov qword ptr [rsp + 0x20], rax
  call qword ptr [rip + __imp_ReadProcessMemory]
  test eax, eax
  je L24aba
  cmp qword ptr [rsp + 0x78], 0x1000
  mov r8, qword ptr [rsp + 0x58]
  movabs r10, 0x9e3779b97f4a7c15
  jne L24aba
  mov rax, qword ptr [rdi + 0x18]
  mov qword ptr [rax + rsi*8], r13
L24c30:
  test r8, r8
  je L24aba
  lea rcx, [rsp + r14 + 0x6e]
  add r8, rbx
  mov r9d, r12d
  test r12d, r12d
  je L24c5e
  xor eax, eax
L24c4b:
  mov edx, eax
  add eax, 1
  movzx r11d, byte ptr [r8 + rdx]
  mov byte ptr [rcx + rdx], r11b
  cmp eax, r9d
  jb L24c4b
L24c5e:
  add r12, r14
  cmp r12, 1
  jne L24cf0
  mov r13, r15
  mov rbx, rbp
  mov rax, qword ptr [rdi + 0x18]
  mov r14d, 1
  sub r13, rbx
  cmp qword ptr [rdi + 0x20], rax
  jne L24b70
L24c88:
  mov rdx, qword ptr [rdi + 8]
  mov rax, qword ptr [rdi]
  mov rcx, rdx
  sub rcx, rax
  cmp rcx, 0x7ffff
  jbe L24d80
  cmp rcx, 0x80000
  je L24cc0
  add rax, 0x80000
  cmp rdx, rax
  je L24cc0
  mov qword ptr [rdi + 8], rax
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L24cc0:
  lea rcx, [rdi + 0x18]
  lea r8, [rsp + 0x78]
  mov edx, 0x80
  mov qword ptr [rsp + 0x78], 0
  call fn_36720
  mov rax, qword ptr [rdi + 0x18]
  movabs r10, 0x9e3779b97f4a7c15
  jmp L24b70
  nop 
L24cf0:
  movzx eax, word ptr [rsp + 0x6e]
  mov r13d, dword ptr [rsp + 0x44]
  mov rsi, qword ptr [rsp + 0x48]
  mov rbp, qword ptr [rsp + 0x50]
  test ax, ax
  js L24aba
  movzx edx, ax
  cmp edx, r13d
  jae L24aba
  movzx ebx, ax
  mov rax, qword ptr [rsp + 0x30]
  mov r8, rsi
  mov rcx, rdi
  lea rdx, [rbx + rbx*2]
  shl rdx, 4
  add rdx, rax
  call fn_24f60
  mov r9, qword ptr [rsp + 0x38]
  test al, al
  je L24aba
  lea rax, [r9 + rbx + 1]
  mov r8, rbp
  mov rcx, rdi
  lea rdx, [rax + rax*2]
  mov rax, qword ptr [rsp + 0x30]
  shl rdx, 4
  add rdx, rax
  add rsp, 0x88
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  pop r15
  jmp fn_24f60
  .byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr [rax + rax]
L24d80:
  mov edx, 0x80000
  sub rdx, rcx
  mov rcx, rdi
  call fn_35f50
  jmp L24cc0

  .section ".text$_ZN12_GLOBAL__N_1L4initEv!24da0","x"
  .linkonce discard
  .p2align 4

# ---- fn_24da0  (442 bytes)
fn_24da0:
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x50
  mov rdi, rcx
  mov rbx, rdx
  mov rbp, r8
  cmp rdx, 0xffff
  jbe L24e89
  add rbp, rdx
  jb L24e89
  movabs r14, 0x7fffffff0000
  cmp r14, rbp
  jb L24e89
  and rbx, 0xfffffffffffff000
  lea r12, [rsp + 0x48]
  movabs r13, 0x9e3779b97f4a7c15
  cmp rbx, rbp
  jae L24ecd
  nop 
L24e00:
  mov rax, qword ptr [rdi + 0x18]
  cmp qword ptr [rdi + 0x20], rax
  je L24ee8
L24e0e:
  mov rsi, rbx
  shr rsi, 0xc
  imul rsi, r13
  shr rsi, 0x39
  mov r8, rsi
  lea rax, [rax + rsi*8]
  shl r8, 0xc
  add r8, qword ptr [rdi]
  cmp qword ptr [rax], rbx
  je L24eb8
  mov qword ptr [rax], 0
  mov qword ptr [rsp + 0x48], 0
  cmp rbx, 0xffff
  jbe L24e89
  lea rax, [rbx + 0x1000]
  cmp r14, rax
  jb L24e89
  mov qword ptr [rsp + 0x38], r8
  call qword ptr [rip + __imp_GetCurrentProcess]
  mov r8, qword ptr [rsp + 0x38]
  mov r9d, 0x1000
  mov rdx, rbx
  mov rcx, rax
  lea rax, [rsp + 0x48]
  mov qword ptr [rsp + 0x20], rax
  call qword ptr [rip + __imp_ReadProcessMemory]
  test eax, eax
  jne L24ea0
L24e89:
  xor eax, eax
  add rsp, 0x50
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  ret 
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L24ea0:
  cmp qword ptr [rsp + 0x48], 0x1000
  mov r8, qword ptr [rsp + 0x38]
  jne L24e89
  mov rax, qword ptr [rdi + 0x18]
  mov qword ptr [rax + rsi*8], rbx
L24eb8:
  test r8, r8
  je L24e89
  add rbx, 0x1000
  cmp rbx, rbp
  jb L24e00
L24ecd:
  mov eax, 1
  add rsp, 0x50
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  ret 
  .byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00  # nop dword ptr [rax]
L24ee8:
  mov rdx, qword ptr [rdi + 8]
  mov rax, qword ptr [rdi]
  mov rcx, rdx
  sub rcx, rax
  cmp rcx, 0x7ffff
  jbe L24f48
  cmp rcx, 0x80000
  je L24f20
  add rax, 0x80000
  cmp rdx, rax
  je L24f20
  mov qword ptr [rdi + 8], rax
  .byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr cs:[rax + rax]
L24f20:
  lea rcx, [rdi + 0x18]
  mov r8, r12
  mov edx, 0x80
  mov qword ptr [rsp + 0x48], 0
  call fn_36720
  mov rax, qword ptr [rdi + 0x18]
  jmp L24e0e
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L24f48:
  mov edx, 0x80000
  sub rdx, rcx
  mov rcx, rdi
  call fn_35f50
  jmp L24f20

  .section ".text$_ZN12_GLOBAL__N_1L4initEv!24f60","x"
  .linkonce discard
  .p2align 4

# ---- fn_24f60  (698 bytes)
fn_24f60:
  push r15
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x88
  xor ebp, ebp
  mov r11d, 0x1000
  movabs r15, 0x9e3779b97f4a7c15
  lea rax, [rdx - 0x10000]
  mov r12, rcx
  cmp rax, -0x10031
  ja L25048
  mov qword ptr [rsp + 0xe0], r8
  mov r13, rdx
  .byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr cs:[rax + rax]
L24fb0:
  lea rsi, [r13 + rbp]
  mov rbx, r11
  mov eax, 0x30
  mov r14, rsi
  sub rax, rbp
  and r14d, 0xfff
  sub rbx, r14
  cmp rbx, rax
  cmova rbx, rax
  mov rax, qword ptr [r12 + 0x18]
  sub rsi, r14
  cmp qword ptr [r12 + 0x20], rax
  je L25170
L24fe7:
  mov rdi, rsi
  shr rdi, 0xc
  imul rdi, r15
  shr rdi, 0x39
  mov r8, rdi
  lea rax, [rax + rdi*8]
  shl r8, 0xc
  add r8, qword ptr [r12]
  cmp rsi, qword ptr [rax]
  je L250af
  mov qword ptr [rax], 0
  mov qword ptr [rsp + 0x48], 0
  cmp rsi, 0xffff
  jbe L25048
  lea rax, [rsi + 0x1000]
  cmp rsi, rax
  jae L25048
  movabs rcx, 0x7fffffff0000
  cmp rcx, rax
  jae L25060
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L25048:
  xor eax, eax
L2504a:
  add rsp, 0x88
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  pop r15
  ret 
  .byte 0x66,0x90  # nop 
L25060:
  mov qword ptr [rsp + 0x38], r8
  call qword ptr [rip + __imp_GetCurrentProcess]
  mov r8, qword ptr [rsp + 0x38]
  mov r9d, 0x1000
  mov rdx, rsi
  mov rcx, rax
  lea rax, [rsp + 0x48]
  mov qword ptr [rsp + 0x20], rax
  call qword ptr [rip + __imp_ReadProcessMemory]
  test eax, eax
  je L25048
  cmp qword ptr [rsp + 0x48], 0x1000
  mov r8, qword ptr [rsp + 0x38]
  mov r11d, 0x1000
  jne L25048
  mov rax, qword ptr [r12 + 0x18]
  mov qword ptr [rax + rdi*8], rsi
L250af:
  test r8, r8
  je L25048
  lea rax, [rsp + rbp + 0x50]
  add r8, r14
  cmp ebx, 8
  jae L25120
  test bl, 4
  jne L251f0
  test ebx, ebx
  je L250dd
  movzx edx, byte ptr [r8]
  mov byte ptr [rax], dl
  test bl, 2
  jne L25208
L250dd:
  add rbp, rbx
  cmp rbp, 0x2f
  jbe L24fb0
  mov r13, qword ptr [rsp + 0xe0]
  movdqu xmm0, xmmword ptr [rsp + 0x50]
  mov eax, 1
  movdqu xmm1, xmmword ptr [rsp + 0x60]
  movdqu xmm2, xmmword ptr [rsp + 0x70]
  movups xmmword ptr [r13], xmm0
  movups xmmword ptr [r13 + 0x10], xmm1
  movups xmmword ptr [r13 + 0x20], xmm2
  jmp L2504a
  nop dword ptr [rax]
L25120:
  mov rdx, qword ptr [r8]
  mov qword ptr [rax], rdx
  mov edx, ebx
  mov rcx, qword ptr [r8 + rdx - 8]
  mov qword ptr [rax + rdx - 8], rcx
  lea rcx, [rax + 8]
  and rcx, 0xfffffffffffffff8
  sub rax, rcx
  sub r8, rax
  add eax, ebx
  and eax, 0xfffffff8
  cmp eax, 8
  jb L250dd
  and eax, 0xfffffff8
  xor edx, edx
L2514f:
  mov r9d, edx
  add edx, 8
  mov r10, qword ptr [r8 + r9]
  mov qword ptr [rcx + r9], r10
  cmp edx, eax
  jb L2514f
  jmp L250dd
  .byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr cs:[rax + rax]
L25170:
  mov rdx, qword ptr [r12 + 8]
  mov rax, qword ptr [r12]
  mov rcx, rdx
  sub rcx, rax
  cmp rcx, 0x7ffff
  jbe L251d8
  cmp rcx, 0x80000
  je L251a8
  add rax, 0x80000
  cmp rdx, rax
  je L251a8
  mov qword ptr [r12 + 8], rax
  .byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00  # nop dword ptr [rax]
L251a8:
  lea rcx, [r12 + 0x18]
  lea r8, [rsp + 0x48]
  mov edx, 0x80
  mov qword ptr [rsp + 0x48], 0
  call fn_36720
  mov rax, qword ptr [r12 + 0x18]
  mov r11d, 0x1000
  jmp L24fe7
  nop dword ptr [rax]
L251d8:
  mov edx, 0x80000
  sub rdx, rcx
  mov rcx, r12
  call fn_35f50
  jmp L251a8
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L251f0:
  mov edx, dword ptr [r8]
  mov dword ptr [rax], edx
  mov edx, ebx
  mov ecx, dword ptr [r8 + rdx - 4]
  mov dword ptr [rax + rdx - 4], ecx
  jmp L250dd
  nop dword ptr [rax]
L25208:
  mov edx, ebx
  movzx ecx, word ptr [r8 + rdx - 2]
  mov word ptr [rax + rdx - 2], cx
  jmp L250dd

  .section ".text$_ZN12_GLOBAL__N_1L4initEv!25220","x"
  .linkonce discard
  .p2align 4

# ---- fn_25220  (394 bytes)
fn_25220:
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x48
  lea rax, [rdx - 0x10000]
  mov rbp, rcx
  mov rdi, rdx
  mov r13, r8
  cmp rax, -0x10002
  ja L252cc
  mov r12, rdx
  mov rax, qword ptr [rcx + 0x18]
  and rdi, 0xfffffffffffff000
  and r12d, 0xfff
  cmp qword ptr [rcx + 0x20], rax
  je L25340
L25267:
  movabs rdx, 0x9e3779b97f4a7c15
  mov rbx, rdi
  shr rbx, 0xc
  imul rbx, rdx
  shr rbx, 0x39
  mov rsi, rbx
  lea rax, [rax + rbx*8]
  shl rsi, 0xc
  add rsi, qword ptr [rbp]
  cmp rdi, qword ptr [rax]
  je L2531c
  mov qword ptr [rax], 0
  mov qword ptr [rsp + 0x38], 0
  cmp rdi, 0xffff
  jbe L252cc
  lea rax, [rdi + 0x1000]
  cmp rdi, rax
  jae L252cc
  movabs rdx, 0x7fffffff0000
  cmp rdx, rax
  jae L252e0
L252cc:
  xor eax, eax
  add rsp, 0x48
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  ret 
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L252e0:
  call qword ptr [rip + __imp_GetCurrentProcess]
  mov r9d, 0x1000
  mov r8, rsi
  mov rdx, rdi
  mov rcx, rax
  lea rax, [rsp + 0x38]
  mov qword ptr [rsp + 0x20], rax
  call qword ptr [rip + __imp_ReadProcessMemory]
  test eax, eax
  je L252cc
  cmp qword ptr [rsp + 0x38], 0x1000
  jne L252cc
  mov rax, qword ptr [rbp + 0x18]
  mov qword ptr [rax + rbx*8], rdi
L2531c:
  test rsi, rsi
  je L252cc
  movzx eax, byte ptr [rsi + r12]
  mov byte ptr [r13], al
  mov eax, 1
  add rsp, 0x48
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  ret 
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L25340:
  mov rdx, qword ptr [rbp + 8]
  mov rax, qword ptr [rbp]
  mov rcx, rdx
  sub rcx, rax
  cmp rcx, 0x7ffff
  jbe L25398
  cmp rcx, 0x80000
  je L25370
  add rax, 0x80000
  cmp rdx, rax
  je L25370
  mov qword ptr [rbp + 8], rax
  nop 
L25370:
  lea rcx, [rbp + 0x18]
  lea r8, [rsp + 0x38]
  mov edx, 0x80
  mov qword ptr [rsp + 0x38], 0
  call fn_36720
  mov rax, qword ptr [rbp + 0x18]
  jmp L25267
  nop dword ptr [rax]
L25398:
  mov edx, 0x80000
  sub rdx, rcx
  mov rcx, rbp
  call fn_35f50
  jmp L25370

  .section ".text$_ZN12_GLOBAL__N_1L4initEv!253b0","x"
  .linkonce discard
  .p2align 4

# ---- fn_253b0  (530 bytes)
fn_253b0:
  push r15
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x58
  xor ebp, ebp
  mov r11d, 0x1000
  movabs r15, 0x9e3779b97f4a7c15
  lea rax, [rdx - 0x10000]
  mov r12, rcx
  cmp rax, -0x10005
  ja L25490
  mov qword ptr [rsp + 0xb0], r8
  mov r13, rdx
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L253f8:
  lea rbx, [r13 + rbp]
  mov rdi, r11
  mov eax, 4
  mov r14, rbx
  sub rax, rbp
  and r14d, 0xfff
  sub rdi, r14
  cmp rdi, rax
  cmova rdi, rax
  mov rax, qword ptr [r12 + 0x18]
  sub rbx, r14
  cmp qword ptr [r12 + 0x20], rax
  je L25548
L2542f:
  mov rsi, rbx
  shr rsi, 0xc
  imul rsi, r15
  shr rsi, 0x39
  mov r8, rsi
  lea rax, [rax + rsi*8]
  shl r8, 0xc
  add r8, qword ptr [r12]
  cmp rbx, qword ptr [rax]
  je L254f7
  mov qword ptr [rax], 0
  mov qword ptr [rsp + 0x48], 0
  cmp rbx, 0xffff
  jbe L25490
  lea rax, [rbx + 0x1000]
  cmp rbx, rax
  jae L25490
  movabs rcx, 0x7fffffff0000
  cmp rcx, rax
  jae L254a8
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L25490:
  xor eax, eax
L25492:
  add rsp, 0x58
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  pop r15
  ret 
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L254a8:
  mov qword ptr [rsp + 0x38], r8
  call qword ptr [rip + __imp_GetCurrentProcess]
  mov r8, qword ptr [rsp + 0x38]
  mov r9d, 0x1000
  mov rdx, rbx
  mov rcx, rax
  lea rax, [rsp + 0x48]
  mov qword ptr [rsp + 0x20], rax
  call qword ptr [rip + __imp_ReadProcessMemory]
  test eax, eax
  je L25490
  cmp qword ptr [rsp + 0x48], 0x1000
  mov r8, qword ptr [rsp + 0x38]
  mov r11d, 0x1000
  jne L25490
  mov rax, qword ptr [r12 + 0x18]
  mov qword ptr [rax + rsi*8], rbx
L254f7:
  test r8, r8
  je L25490
  lea r9, [rsp + rbp + 0x44]
  add r8, r14
  mov ebx, edi
  test edi, edi
  je L2551e
  xor eax, eax
L2550c:
  mov edx, eax
  add eax, 1
  movzx ecx, byte ptr [r8 + rdx]
  mov byte ptr [r9 + rdx], cl
  cmp eax, ebx
  jb L2550c
L2551e:
  add rbp, rdi
  cmp rbp, 3
  jbe L253f8
  mov eax, dword ptr [rsp + 0x44]
  mov r13, qword ptr [rsp + 0xb0]
  mov dword ptr [r13], eax
  mov eax, 1
  jmp L25492
  nop dword ptr [rax]
L25548:
  mov rdx, qword ptr [r12 + 8]
  mov rax, qword ptr [r12]
  mov rcx, rdx
  sub rcx, rax
  cmp rcx, 0x7ffff
  jbe L255b0
  cmp rcx, 0x80000
  je L25580
  add rax, 0x80000
  cmp rdx, rax
  je L25580
  mov qword ptr [r12 + 8], rax
  .byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00  # nop dword ptr [rax]
L25580:
  lea rcx, [r12 + 0x18]
  lea r8, [rsp + 0x48]
  mov edx, 0x80
  mov qword ptr [rsp + 0x48], 0
  call fn_36720
  mov rax, qword ptr [r12 + 0x18]
  mov r11d, 0x1000
  jmp L2542f
  nop dword ptr [rax]
L255b0:
  mov edx, 0x80000
  sub rdx, rcx
  mov rcx, r12
  call fn_35f50
  jmp L25580

  .section ".text$_ZN12_GLOBAL__N_1L4initEv!255d0","x"
  .linkonce discard
  .p2align 4

# ---- fn_255d0  (554 bytes)
fn_255d0:
  push r15
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x58
  lea rax, [rdx - 0x10000]
  mov qword ptr [rsp + 0xb0], r8
  mov rsi, rcx
  mov rbx, rdx
  cmp rax, -0x10003
  ja L256b0
  mov rbp, rdx
  xor edi, edi
  lea r15, [rdx + 1]
  mov rax, qword ptr [rsi + 0x18]
  and ebp, 0xfff
  mov r13, r15
  movabs r14, 0x9e3779b97f4a7c15
  cmp rbp, 0xfff
  setne dil
  xor r12d, r12d
  and r13d, 0xfff
  sub rbx, rbp
  add rdi, 1
  cmp qword ptr [rsi + 0x20], rax
  je L25769
  .byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr [rax + rax]
L25650:
  mov r11, rbx
  shr r11, 0xc
  imul r11, r14
  shr r11, 0x39
  mov r8, r11
  lea rax, [rax + r11*8]
  shl r8, 0xc
  add r8, qword ptr [rsi]
  cmp rbx, qword ptr [rax]
  je L2571a
  mov qword ptr [rax], 0
  mov qword ptr [rsp + 0x48], 0
  cmp rbx, 0xffff
  jbe L256b0
  lea rax, [rbx + 0x1000]
  cmp rbx, rax
  jae L256b0
  movabs rdx, 0x7fffffff0000
  cmp rdx, rax
  jae L256c8
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L256b0:
  xor eax, eax
L256b2:
  add rsp, 0x58
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  pop r15
  ret 
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L256c8:
  mov qword ptr [rsp + 0x30], r8
  mov qword ptr [rsp + 0x38], r11
  call qword ptr [rip + __imp_GetCurrentProcess]
  mov r8, qword ptr [rsp + 0x30]
  mov r9d, 0x1000
  mov rdx, rbx
  mov rcx, rax
  lea rax, [rsp + 0x48]
  mov qword ptr [rsp + 0x20], rax
  call qword ptr [rip + __imp_ReadProcessMemory]
  test eax, eax
  je L256b0
  cmp qword ptr [rsp + 0x48], 0x1000
  mov r8, qword ptr [rsp + 0x30]
  mov r11, qword ptr [rsp + 0x38]
  jne L256b0
  mov rax, qword ptr [rsi + 0x18]
  mov qword ptr [rax + r11*8], rbx
L2571a:
  test r8, r8
  je L256b0
  lea r9, [rsp + r12 + 0x46]
  add r8, rbp
  mov r11d, edi
  test edi, edi
  je L25743
  xor eax, eax
L25730:
  mov edx, eax
  add eax, 1
  movzx ecx, byte ptr [r8 + rdx]
  mov byte ptr [r9 + rdx], cl
  cmp eax, r11d
  jb L25730
L25743:
  add rdi, r12
  cmp rdi, 1
  jne L257c8
  mov rbx, r15
  mov rbp, r13
  mov rax, qword ptr [rsi + 0x18]
  mov r12d, 1
  sub rbx, rbp
  cmp qword ptr [rsi + 0x20], rax
  jne L25650
L25769:
  mov rdx, qword ptr [rsi + 8]
  mov rax, qword ptr [rsi]
  mov rcx, rdx
  sub rcx, rax
  cmp rcx, 0x7ffff
  jbe L257e8
  cmp rcx, 0x80000
  je L257a0
  add rax, 0x80000
  cmp rdx, rax
  je L257a0
  mov qword ptr [rsi + 8], rax
  .byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr [rax + rax]
L257a0:
  lea rcx, [rsi + 0x18]
  lea r8, [rsp + 0x48]
  mov edx, 0x80
  mov qword ptr [rsp + 0x48], 0
  call fn_36720
  mov rax, qword ptr [rsi + 0x18]
  jmp L25650
  nop dword ptr [rax]
L257c8:
  movzx eax, word ptr [rsp + 0x46]
  mov rdi, qword ptr [rsp + 0xb0]
  mov word ptr [rdi], ax
  mov eax, 1
  jmp L256b2
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L257e8:
  mov edx, 0x80000
  sub rdx, rcx
  mov rcx, rsi
  call fn_35f50
  jmp L257a0

  .section ".text$_ZN12_GLOBAL__N_1L4initEv!25800","x"
  .linkonce discard
  .p2align 4

# ---- fn_25800  (658 bytes)
fn_25800:
  push r15
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x58
  xor ebp, ebp
  mov r11d, 0x1000
  movabs r15, 0x9e3779b97f4a7c15
  lea rax, [rdx - 0x10000]
  mov r12, rcx
  cmp rax, -0x10009
  ja L258e0
  mov qword ptr [rsp + 0xb0], r8
  mov r13, rdx
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L25848:
  lea rsi, [r13 + rbp]
  mov rbx, r11
  mov eax, 8
  mov r14, rsi
  sub rax, rbp
  and r14d, 0xfff
  sub rbx, r14
  cmp rbx, rax
  cmova rbx, rax
  mov rax, qword ptr [r12 + 0x18]
  sub rsi, r14
  cmp qword ptr [r12 + 0x20], rax
  je L259e8
L2587f:
  mov rdi, rsi
  shr rdi, 0xc
  imul rdi, r15
  shr rdi, 0x39
  mov r8, rdi
  lea rax, [rax + rdi*8]
  shl r8, 0xc
  add r8, qword ptr [r12]
  cmp rsi, qword ptr [rax]
  je L25947
  mov qword ptr [rax], 0
  mov qword ptr [rsp + 0x40], 0
  cmp rsi, 0xffff
  jbe L258e0
  lea rax, [rsi + 0x1000]
  cmp rsi, rax
  jae L258e0
  movabs rcx, 0x7fffffff0000
  cmp rcx, rax
  jae L258f8
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L258e0:
  xor eax, eax
L258e2:
  add rsp, 0x58
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  pop r15
  ret 
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L258f8:
  mov qword ptr [rsp + 0x38], r8
  call qword ptr [rip + __imp_GetCurrentProcess]
  mov r8, qword ptr [rsp + 0x38]
  mov r9d, 0x1000
  mov rdx, rsi
  mov rcx, rax
  lea rax, [rsp + 0x40]
  mov qword ptr [rsp + 0x20], rax
  call qword ptr [rip + __imp_ReadProcessMemory]
  test eax, eax
  je L258e0
  cmp qword ptr [rsp + 0x40], 0x1000
  mov r8, qword ptr [rsp + 0x38]
  mov r11d, 0x1000
  jne L258e0
  mov rax, qword ptr [r12 + 0x18]
  mov qword ptr [rax + rdi*8], rsi
L25947:
  test r8, r8
  je L258e0
  lea rax, [rsp + rbp + 0x48]
  add r8, r14
  cmp ebx, 8
  jae L259a0
  test bl, 4
  jne L25a68
  test ebx, ebx
  je L25975
  movzx edx, byte ptr [r8]
  mov byte ptr [rax], dl
  test bl, 2
  jne L25a80
L25975:
  add rbp, rbx
  cmp rbp, 7
  jbe L25848
  mov rax, qword ptr [rsp + 0x48]
  mov r13, qword ptr [rsp + 0xb0]
  mov qword ptr [r13], rax
  mov eax, 1
  jmp L258e2
  nop dword ptr [rax]
L259a0:
  mov rdx, qword ptr [r8]
  mov qword ptr [rax], rdx
  mov edx, ebx
  mov rcx, qword ptr [r8 + rdx - 8]
  mov qword ptr [rax + rdx - 8], rcx
  lea rcx, [rax + 8]
  and rcx, 0xfffffffffffffff8
  sub rax, rcx
  sub r8, rax
  add eax, ebx
  and eax, 0xfffffff8
  cmp eax, 8
  jb L25975
  and eax, 0xfffffff8
  xor edx, edx
L259cf:
  mov r9d, edx
  add edx, 8
  mov r10, qword ptr [r8 + r9]
  mov qword ptr [rcx + r9], r10
  cmp edx, eax
  jb L259cf
  jmp L25975
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L259e8:
  mov rdx, qword ptr [r12 + 8]
  mov rax, qword ptr [r12]
  mov rcx, rdx
  sub rcx, rax
  cmp rcx, 0x7ffff
  jbe L25a50
  cmp rcx, 0x80000
  je L25a20
  add rax, 0x80000
  cmp rdx, rax
  je L25a20
  mov qword ptr [r12 + 8], rax
  .byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00  # nop dword ptr [rax]
L25a20:
  lea rcx, [r12 + 0x18]
  lea r8, [rsp + 0x40]
  mov edx, 0x80
  mov qword ptr [rsp + 0x40], 0
  call fn_36720
  mov rax, qword ptr [r12 + 0x18]
  mov r11d, 0x1000
  jmp L2587f
  nop dword ptr [rax]
L25a50:
  mov edx, 0x80000
  sub rdx, rcx
  mov rcx, r12
  call fn_35f50
  jmp L25a20
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L25a68:
  mov edx, dword ptr [r8]
  mov dword ptr [rax], edx
  mov edx, ebx
  mov ecx, dword ptr [r8 + rdx - 4]
  mov dword ptr [rax + rdx - 4], ecx
  jmp L25975
  nop dword ptr [rax]
L25a80:
  mov edx, ebx
  movzx ecx, word ptr [r8 + rdx - 2]
  mov word ptr [rax + rdx - 2], cx
  jmp L25975

  .section ".text$_ZN12_GLOBAL__N_1L4initEv!25aa0","x"
  .linkonce discard
  .p2align 4

# ---- fn_25aa0  (352 bytes)
fn_25aa0:
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x48
  mov rax, qword ptr [rcx + 0x18]
  mov rdi, rcx
  mov rbp, rdx
  cmp rax, qword ptr [rcx + 0x20]
  .byte 0x0f,0x84; .long L25b40-.-4  # je L25b40
L25abc:
  movabs rdx, 0x9e3779b97f4a7c15
  mov rbx, rbp
  shr rbx, 0xc
  imul rbx, rdx
  shr rbx, 0x39
  mov rsi, rbx
  lea rax, [rax + rbx*8]
  shl rsi, 0xc
  add rsi, qword ptr [rdi]
  cmp qword ptr [rax], rbp
  jne L25af8
  mov rax, rsi
  add rsp, 0x48
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  ret 
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L25af8:
  mov qword ptr [rax], 0
  mov qword ptr [rsp + 0x38], 0
  cmp rbp, 0xffff
  jbe L25b30
  lea rax, [rbp + 0x1000]
  cmp rbp, rax
  jae L25b30
  movabs rdx, 0x7fffffff0000
  cmp rdx, rax
  .byte 0x0f,0x83; .long L25bb0-.-4  # jae L25bb0
L25b30:
  xor esi, esi
  mov rax, rsi
  add rsp, 0x48
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  ret 
  .byte 0x66,0x90  # nop 
L25b40:
  mov rdx, qword ptr [rcx + 8]
  mov rax, qword ptr [rcx]
  mov rcx, rdx
  sub rcx, rax
  cmp rcx, 0x7ffff
  jbe L25b98
  cmp rcx, 0x80000
  je L25b70
  add rax, 0x80000
  cmp rdx, rax
  je L25b70
  mov qword ptr [rdi + 8], rax
  .byte 0x66,0x90  # nop 
L25b70:
  lea rcx, [rdi + 0x18]
  lea r8, [rsp + 0x38]
  mov edx, 0x80
  mov qword ptr [rsp + 0x38], 0
  call fn_36720
  mov rax, qword ptr [rdi + 0x18]
  jmp L25abc
  nop dword ptr [rax]
L25b98:
  mov edx, 0x80000
  sub rdx, rcx
  mov rcx, rdi
  call fn_35f50
  jmp L25b70
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L25bb0:
  call qword ptr [rip + __imp_GetCurrentProcess]
  mov r9d, 0x1000
  mov r8, rsi
  mov rdx, rbp
  mov rcx, rax
  lea rax, [rsp + 0x38]
  mov qword ptr [rsp + 0x20], rax
  call qword ptr [rip + __imp_ReadProcessMemory]
  test eax, eax
  je L25b30
  cmp qword ptr [rsp + 0x38], 0x1000
  jne L25b30
  mov rax, qword ptr [rdi + 0x18]
  mov qword ptr [rax + rbx*8], rbp
  mov rax, rsi
  add rsp, 0x48
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  ret 

  .section ".text$_ZN12_GLOBAL__N_1L4initEv!25c00","x"
  .linkonce discard
  .p2align 4

# ---- fn_25c00  (9468 bytes)
fn_25c00:
  push r15
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x408
  movups xmmword ptr [rsp + 0x3c0], xmm6
  movups xmmword ptr [rsp + 0x3d0], xmm7
  movups xmmword ptr [rsp + 0x3e0], xmm8
  movups xmmword ptr [rsp + 0x3f0], xmm9
  mov rax, qword ptr [rip + num_43160]  # 0
  pxor xmm0, xmm0
  xor esi, esi
  mov qword ptr [rcx + 0x3c], rax
  mov rbx, rcx
  mov rbp, rdx
  lea r15, [rcx + 0x48]
  lea rax, [rcx + 0xb8]
  mov qword ptr [rcx], rdx
  lea r12, [rsp + 0x240]
  mov qword ptr [rcx + 8], 0
  lea r8, [rcx + 8]
  lea rdx, [rdx + 0x18]
  mov qword ptr [rcx + 0x10], 0
  mov qword ptr [rcx + 0x18], 0
  mov dword ptr [rcx + 0x20], 0
  mov qword ptr [rcx + 0x34], 0
  mov qword ptr [rcx + 0xa8], rax
  mov qword ptr [rcx + 0xb0], 0
  mov byte ptr [rcx + 0xb8], 0
  movups xmmword ptr [rcx + 0x24], xmm0
  pxor xmm0, xmm0
  movups xmmword ptr [rcx + 0x48], xmm0
  movups xmmword ptr [rcx + 0x58], xmm0
  movups xmmword ptr [rcx + 0x68], xmm0
  movups xmmword ptr [rcx + 0x78], xmm0
  movups xmmword ptr [rcx + 0x88], xmm0
  movups xmmword ptr [rcx + 0x98], xmm0
  mov rcx, r12
  mov qword ptr [rsp + 0xf8], 0
  mov qword ptr [rsp + 0x100], 0
  mov dword ptr [rsp + 0xf4], 0
  mov word ptr [rsp + 0xf2], si
  movups xmmword ptr [rsp + 0x240], xmm0
  movups xmmword ptr [rsp + 0x250], xmm0
  movups xmmword ptr [rsp + 0x260], xmm0
  call fn_25800
  test al, al
  je L25d3a
  lea rdx, [rbp + 0x1d0]
  lea r8, [rbx + 0x18]
  mov rcx, r12
  call fn_253b0
  test al, al
  jne L25dd8
L25d3a:
  lea rcx, [rbx + 0xa8]
  lea r9, [rip + str_4299e]  # 'skeleton header unreadable'
  xor edx, edx
  mov qword ptr [rsp + 0x20], 0x1a
  mov r8, qword ptr [rbx + 0xb0]
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEyyPKcy
L25d5f:
  mov rcx, qword ptr [rsp + 0x258]
  test rcx, rcx
  je L25d7c
  mov rdx, qword ptr [rsp + 0x268]
  sub rdx, rcx
  call _ZdlPvy
L25d7c:
  mov rcx, qword ptr [rsp + 0x240]
  test rcx, rcx
  je L25d9a
  mov rdx, qword ptr [rsp + 0x250]
  sub rdx, rcx
  call _ZdlPvy
  nop 
L25d9a:
  movups xmm6, xmmword ptr [rsp + 0x3c0]
  mov rax, rbx
  movups xmm7, xmmword ptr [rsp + 0x3d0]
  movups xmm8, xmmword ptr [rsp + 0x3e0]
  movups xmm9, xmmword ptr [rsp + 0x3f0]
  add rsp, 0x408
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  pop r15
  ret 
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L25dd8:
  lea rdx, [rbp + 0x1d8]
  lea r8, [rbx + 0x1c]
  mov rcx, r12
  call fn_253b0
  test al, al
  je L25d3a
  mov r14, qword ptr [rbx + 8]
  lea rax, [r14 - 0xff94]
  cmp rax, -0x10003
  ja L25d3a
  lea rdx, [r14 + 0x6c]
  xor esi, esi
  lea rax, [rsp + 0x300]
  mov rdi, rdx
  mov qword ptr [rsp + 0x38], rax
  and edi, 0xfff
  cmp rdi, 0xfff
  setne sil
  add r14, 0x6d
  xor r13d, r13d
  mov rax, r14
  add rsi, 1
  and eax, 0xfff
  mov qword ptr [rsp + 0x40], rax
  .byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00  # nop dword ptr [rax]
L25e50:
  sub rdx, rdi
  mov rcx, r12
  call fn_25aa0
  test rax, rax
  je L25d3a
  mov rcx, qword ptr [rsp + 0x38]
  add rax, rdi
  mov r10d, esi
  lea r9, [rcx + r13]
  test esi, esi
  je L25e8c
  xor edx, edx
L25e79:
  mov ecx, edx
  add edx, 1
  movzx r8d, byte ptr [rax + rcx]
  mov byte ptr [r9 + rcx], r8b
  cmp edx, r10d
  jb L25e79
L25e8c:
  add rsi, r13
  cmp rsi, 1
  jne L25ea8
  mov rdi, qword ptr [rsp + 0x40]
  mov rdx, r14
  mov r13d, 1
  jmp L25e50
  nop dword ptr [rax]
L25ea8:
  movzx edx, word ptr [rsp + 0x300]
  mov eax, edx
  mov word ptr [rsp + 0xf2], dx
  sub eax, 0x28
  mov dword ptr [rbx + 0x20], edx
  cmp ax, 0x7d8
  ja L25ed8
  cmp dword ptr [rbx + 0x18], 0x1000
  ja L25ed8
  cmp dword ptr [rbx + 0x1c], 0x1000
  jbe L25ef0
L25ed8:
  lea rcx, [rbx + 0xa8]
  lea rdx, [rip + str_429b9]  # 'bone counts out of range'
  call fn_1ff0
  jmp L25d5f
L25ef0:
  mov rax, qword ptr [rbx + 8]
  lea r8, [rsp + 0xf8]
  mov rcx, r12
  lea rdx, [rax + 0x40]
  call fn_25800
  test al, al
  je L25f37
  mov rax, qword ptr [rsp + 0xf8]
  mov rcx, r12
  movzx r8d, word ptr [rsp + 0xf2]
  mov rdx, rax
  add r8, r8
  mov qword ptr [rsp + 0x80], rax
  call fn_24da0
  test al, al
  jne L25f4f
L25f37:
  lea rcx, [rbx + 0xa8]
  lea rdx, [rip + str_429d2]  # 'parent table unreadable'
  call fn_1ff0
  jmp L25d5f
L25f4f:
  mov rax, qword ptr [rbx + 8]
  lea r8, [rbx + 0x10]
  mov rcx, r12
  lea rdx, [rax + 0x28]
  call fn_25800
  test al, al
  je L25f84
  movzx r8d, word ptr [rsp + 0xf2]
  mov rdx, qword ptr [rbx + 0x10]
  mov rcx, r12
  imul r8, r8, 0x50
  call fn_24da0
  test al, al
  jne L25f9c
L25f84:
  lea rcx, [rbx + 0xa8]
  lea rdx, [rip + str_429ea]  # 'bone list unreadable'
  call fn_1ff0
  jmp L25d5f
L25f9c:
  mov rcx, qword ptr [rbx + 0x68]
  mov r8, qword ptr [rbx + 0x60]
  movzx edx, word ptr [rsp + 0xf2]
  mov rax, rcx
  sub rax, r8
  sar rax, 2
  cmp rax, rdx
  jb L2716f
  cmp rdx, rax
  jae L25fd1
  lea rax, [r8 + rdx*4]
  cmp rcx, rax
  je L25fd1
  mov qword ptr [rbx + 0x68], rax
L25fd1:
  mov r13, qword ptr [rbx + 0x50]
  mov rsi, qword ptr [rbx + 0x48]
  mov rax, r13
  sub rax, rsi
  sar rax, 5
  cmp rax, rdx
  jb L26027
  cmp rdx, rax
  jae L2603a
  mov rax, rdx
  shl rax, 5
  add rsi, rax
  cmp r13, rsi
  je L2603a
  mov rdi, rsi
L25fff:
  mov rcx, qword ptr [rdi]
  lea rax, [rdi + 0x10]
  cmp rcx, rax
  je L26018
  mov rax, qword ptr [rdi + 0x10]
  lea rdx, [rax + 1]
  call _ZdlPvy
L26018:
  add rdi, 0x20
  cmp r13, rdi
  jne L25fff
  mov qword ptr [rbx + 0x50], rsi
  jmp L26032
L26027:
  sub rdx, rax
  mov rcx, r15
  call fn_34e00
L26032:
  movzx edx, word ptr [rsp + 0xf2]
L2603a:
  mov r8, qword ptr [rbx + 0x80]
  mov rax, qword ptr [rbx + 0x78]
  mov rcx, r8
  sub rcx, rax
  sar rcx, 4
  cmp rcx, rdx
  jb L27156
  cmp rdx, rcx
  jae L26073
  mov rcx, rdx
  shl rcx, 4
  add rax, rcx
  cmp r8, rax
  je L26073
  mov qword ptr [rbx + 0x80], rax
L26073:
  lea rcx, [rbx + 0x90]
  call fn_349c0
  lea rax, [rsp + 0x1e0]
  xor r14d, r14d
  mov qword ptr [rsp + 0x98], rax
L26092:
  movzx eax, word ptr [rsp + 0xf2]
  mov dword ptr [rsp + 0x60], r14d
  cmp r14d, eax
  jae L269ee
  imul rax, r14, 0x50
  add rax, qword ptr [rbx + 0x10]
  lea rdx, [r14 + r14]
  xor r10d, r10d
  mov qword ptr [rsp + 0x40], rax
  mov rdi, rax
  mov eax, 0x7f
  xor r11d, r11d
  shl rax, 0x37
  mov rcx, r12
  mov r8, qword ptr [rsp + 0x98]
  mov word ptr [rsp + 0x1e0], 0xffff
  mov qword ptr [rsp + 0x58], rax
  mov rax, qword ptr [rsp + 0x80]
  mov word ptr [rsp + 0x200], 0xffff
  add rdx, rax
  mov qword ptr [rsp + 0x50], r10
  mov qword ptr [rsp + 0x220], r11
  call fn_255d0
  lea rdx, [rdi + 0x46]
  lea r8, [rsp + 0x200]
  mov rcx, r12
  call fn_255d0
  xor r9d, r9d
  lea rax, [rdi - 0x10000]
  mov qword ptr [rsp + 0x48], r9
  cmp rax, -0x10011
  ja L261ff
L2613b:
  mov rax, qword ptr [rsp + 0x40]
  mov rcx, qword ptr [rsp + 0x48]
  mov edx, 0x1000
  lea rsi, [rax + rcx]
  mov eax, 0x10
  mov rdi, rsi
  sub rax, rcx
  and edi, 0xfff
  sub rdx, rdi
  mov qword ptr [rsp + 0x70], rdi
  cmp rdx, rax
  cmovbe rax, rdx
  sub rsi, rdi
  mov rdi, qword ptr [rsp + 0x258]
  mov qword ptr [rsp + 0x88], rax
  mov rax, qword ptr [rsp + 0x240]
  cmp qword ptr [rsp + 0x260], rdi
  je L2634c
L26197:
  movabs rdi, 0x9e3779b97f4a7c15
  mov rdx, rsi
  shr rdx, 0xc
  imul rdx, rdi
  shr rdx, 0x39
  mov rcx, rdx
  shl rcx, 0xc
  lea rdi, [rax + rcx]
  mov rcx, qword ptr [rsp + 0x258]
  mov qword ptr [rsp + 0x68], rdi
  lea rdi, [rcx + rdx*8]
  cmp rsi, qword ptr [rdi]
  je L262e5
  xor ecx, ecx
  mov qword ptr [rdi], rcx
  mov qword ptr [rsp + 0x2d0], rcx
  cmp rsi, 0xffff
  jbe L263b5
  lea rax, [rsi + 0x1000]
  cmp rsi, rax
  jb L2628c
L261ff:
  mov rax, qword ptr [rsp + 0x40]
  sub rax, 0xfff0
  cmp rax, -0x1000d
  jbe L2660a
L26216:
  pxor xmm8, xmm8
  movups xmm6, xmm8
  movups xmm7, xmm8
L26223:
  mov rdx, qword ptr [rsp + 0x40]
  lea r8, [rsp + 0x220]
  mov rcx, r12
  add rdx, 0x30
  call fn_25800
  movzx eax, word ptr [rsp + 0x1e0]
  cmp ax, -1
  jl L26274
  movsx esi, ax
  cmp esi, r14d
  jge L26274
  cmp dword ptr [rsp + 0x60], 0
  sete cl
  cmp ax, -1
  sete dl
  cmp cl, dl
  je L26625
  cmp dword ptr [rsp + 0x60], 0
  jne L26625
L26274:
  lea rcx, [rbx + 0xa8]
  lea rdx, [rip + str_429ff]  # 'parents are not in order'
  call fn_1ff0
  jmp L25d5f
L2628c:
  mov ecx, 0x7fffffff
  shl rcx, 0x10
  cmp rcx, rax
  jb L261ff
  call qword ptr [rip + __imp_GetCurrentProcess]
  lea r13, [rsp + 0x2d0]
  mov r8, qword ptr [rsp + 0x68]
  mov rcx, rax
  mov rdx, rsi
  mov qword ptr [rsp + 0x20], r13
  mov r9d, 0x1000
  call qword ptr [rip + __imp_ReadProcessMemory]
  test eax, eax
  je L261ff
  cmp qword ptr [rsp + 0x2d0], 0x1000
  jne L261ff
  mov qword ptr [rdi], rsi
L262e5:
  mov rdi, qword ptr [rsp + 0x68]
  test rdi, rdi
  je L261ff
  mov rdx, qword ptr [rsp + 0x48]
  mov rsi, qword ptr [rsp + 0x70]
  mov r11, qword ptr [rsp + 0x88]
  mov rax, qword ptr [rsp + 0x38]
  add rdi, rsi
  add rax, rdx
  add rdx, r11
  mov rsi, rdi
  mov ecx, r11d
  mov rdi, rax
  mov qword ptr [rsp + 0x48], rdx
  rep movsb byte ptr [rdi], byte ptr [rsi]
  cmp rdx, 0xf
  jbe L2613b
  mov rax, qword ptr [rsp + 0x300]
  mov qword ptr [rsp + 0x50], rax
  mov rax, qword ptr [rsp + 0x308]
  mov qword ptr [rsp + 0x58], rax
  jmp L261ff
L2634c:
  mov rcx, qword ptr [rsp + 0x248]
  mov rdx, rcx
  sub rdx, rax
  cmp rdx, 0x7ffff
  jbe L265b3
  cmp rdx, 0x80000
  je L26383
  add rax, 0x80000
  cmp rcx, rax
  je L26383
  mov qword ptr [rsp + 0x248], rax
L26383:
  xor r8d, r8d
  lea rcx, [rsp + 0x258]
  mov edx, 0x80
  mov qword ptr [rsp + 0x270], r8
  lea r8, [rsp + 0x270]
  call fn_36720
  mov rax, qword ptr [rsp + 0x240]
  jmp L26197
L263b5:
  mov rdi, qword ptr [rsp + 0x40]
  add rdi, 0x10
  mov qword ptr [rsp + 0x70], rdi
L263c3:
  xor edx, edx
  mov qword ptr [rsp + 0x48], rdx
  jmp L264e3
L263cf:
  movabs rdi, 0x9e3779b97f4a7c15
  mov rdx, rsi
  shr rdx, 0xc
  imul rdx, rdi
  shr rdx, 0x39
  mov rcx, rdx
  shl rcx, 0xc
  add rax, rcx
  mov qword ptr [rsp + 0x68], rax
  mov rax, qword ptr [rsp + 0x258]
  lea rdi, [rax + rdx*8]
  cmp rsi, qword ptr [rdi]
  je L26490
  xor r13d, r13d
  mov qword ptr [rdi], r13
  mov qword ptr [rsp + 0x2d0], r13
  cmp rsi, 0xffff
  jbe L26216
  lea rax, [rsi + 0x1000]
  cmp rsi, rax
  jae L26216
  mov ecx, 0x7fffffff
  shl rcx, 0x10
  cmp rcx, rax
  jb L26216
  call qword ptr [rip + __imp_GetCurrentProcess]
  lea r13, [rsp + 0x2d0]
  mov r8, qword ptr [rsp + 0x68]
  mov rcx, rax
  mov rdx, rsi
  mov qword ptr [rsp + 0x20], r13
  mov r9d, 0x1000
  call qword ptr [rip + __imp_ReadProcessMemory]
  test eax, eax
  je L26216
  cmp qword ptr [rsp + 0x2d0], 0x1000
  jne L26216
  mov qword ptr [rdi], rsi
L26490:
  mov rdi, qword ptr [rsp + 0x68]
  test rdi, rdi
  je L26216
  mov rdx, qword ptr [rsp + 0x48]
  mov rsi, qword ptr [rsp + 0x90]
  mov r11, qword ptr [rsp + 0x88]
  mov rax, qword ptr [rsp + 0x38]
  add rdi, rsi
  add rax, rdx
  add rdx, r11
  mov rsi, rdi
  mov ecx, r11d
  mov rdi, rax
  mov qword ptr [rsp + 0x48], rdx
  rep movsb byte ptr [rdi], byte ptr [rsi]
  cmp rdx, 0xb
  ja L265cb
  mov rax, qword ptr [rsp + 0x240]
L264e3:
  mov r11, qword ptr [rsp + 0x48]
  mov rdi, qword ptr [rsp + 0x70]
  mov ecx, 0x1000
  mov edx, 0xc
  lea rsi, [r11 + rdi]
  sub rdx, r11
  mov rdi, rsi
  and edi, 0xfff
  sub rcx, rdi
  mov qword ptr [rsp + 0x90], rdi
  cmp rcx, rdx
  cmovbe rdx, rcx
  sub rsi, rdi
  mov rdi, qword ptr [rsp + 0x258]
  mov qword ptr [rsp + 0x88], rdx
  cmp qword ptr [rsp + 0x260], rdi
  jne L263cf
  mov rcx, qword ptr [rsp + 0x248]
  mov rdx, rcx
  sub rdx, rax
  cmp rdx, 0x7ffff
  jbe L2659e
  cmp rdx, 0x80000
  je L2656d
  add rax, 0x80000
  cmp rcx, rax
  je L2656d
  mov qword ptr [rsp + 0x248], rax
L2656d:
  xor eax, eax
  lea rcx, [rsp + 0x258]
  mov edx, 0x80
  lea r8, [rsp + 0x2a0]
  mov qword ptr [rsp + 0x2a0], rax
  call fn_36720
  mov rax, qword ptr [rsp + 0x240]
  jmp L263cf
L2659e:
  mov eax, 0x80000
  mov rcx, r12
  sub rax, rdx
  mov rdx, rax
  call fn_35f50
  jmp L2656d
L265b3:
  mov eax, 0x80000
  mov rcx, r12
  sub rax, rdx
  mov rdx, rax
  call fn_35f50
  jmp L26383
L265cb:
  mov rax, qword ptr [rsp + 0x300]
  movss xmm7, dword ptr [rsp + 0x300]
  movss xmm6, dword ptr [rsp + 0x304]
  movss xmm8, dword ptr [rsp + 0x308]
  mov qword ptr [rsp + 0x108], rax
  mov eax, dword ptr [rsp + 0x308]
  mov dword ptr [rsp + 0x110], eax
  jmp L26223
L2660a:
  mov rax, qword ptr [rsp + 0x40]
  add rax, 0x10
  mov qword ptr [rsp + 0x70], rax
  mov rax, qword ptr [rsp + 0x240]
  jmp L263c3
L26625:
  cmp word ptr [rsp + 0x200], ax
  movups xmm9, xmm7
  setne al
  unpcklps xmm9, xmm6
  movzx eax, al
  add dword ptr [rbx + 0x24], eax
  mov rax, qword ptr [rsp + 0x50]
  movq xmm4, rax
  movd xmm3, eax
  mov rax, qword ptr [rsp + 0x58]
  shufps xmm4, xmm4, 0x55
  mulss xmm3, xmm3
  movdqu xmm0, xmm4
  mulss xmm0, xmm4
  movd xmm2, eax
  movq xmm5, rax
  mulss xmm2, xmm2
  shufps xmm5, xmm5, 0x55
  movdqu xmm1, xmm5
  mulss xmm1, xmm5
  addss xmm0, xmm3
  addss xmm0, xmm2
  addss xmm0, xmm1
  comiss xmm0, dword ptr [rip + num_43168]  # 0.96
  jbe L269cb
  movss xmm1, dword ptr [rip + num_4316c]  # 1.04
  comiss xmm1, xmm0
  jbe L269cb
  movss xmm1, dword ptr [rip + num_43070]  # 3.40282e+38
  movss xmm0, dword ptr [rip + num_43060]  # nan
  andps xmm7, xmm0
  ucomiss xmm1, xmm7
  jb L269cb
  andps xmm6, xmm0
  ucomiss xmm1, xmm6
  jb L269cb
  andps xmm0, xmm8
  ucomiss xmm1, xmm0
  jb L269cb
  movss dword ptr [rsp + 0x110], xmm8
  mov eax, dword ptr [rsp + 0x110]
  lea rcx, [rsp + 0xe0]
  movlps qword ptr [rsp + 0x108], xmm9
  mov dword ptr [rsp + 0xe8], eax
  movq qword ptr [rsp + 0xe0], xmm9
  call fn_1d390
  comiss xmm0, dword ptr [rip + num_43074]  # 10
  ja L269cb
L2671e:
  mov rax, qword ptr [rbx + 0x60]
  mov rdi, qword ptr [rsp + 0x50]
  mov dword ptr [rax + r14*4], esi
  mov rax, r14
  shl rax, 4
  add rax, qword ptr [rbx + 0x78]
  mov qword ptr [rax], rdi
  mov rdi, qword ptr [rsp + 0x58]
  mov qword ptr [rax + 8], rdi
  imul rax, r14, 0xc
  add rax, qword ptr [rbx + 0x90]
  xor edi, edi
  movlps qword ptr [rax], xmm9
  movss dword ptr [rax + 8], xmm8
  lea rax, [rsp + 0x2b0]
  mov qword ptr [rsp + 0x2a0], rax
  lea rax, [rsp + 0x2a0]
  mov qword ptr [rsp + 0x2a8], rdi
  mov byte ptr [rsp + 0x2b0], 0
  mov byte ptr [rsp + 0x300], 0
  mov qword ptr [rsp + 0x48], rax
  jmp L267e2
L26790:
  add rax, qword ptr [rsp + 0x220]
  mov r8, qword ptr [rsp + 0x38]
  mov rcx, r12
  mov rdx, rax
  call fn_25220
  test al, al
  je L267f0
  movzx eax, byte ptr [rsp + 0x300]
  test al, al
  je L267f0
  mov edx, eax
  and edx, 0xffffffdf
  sub edx, 0x41
  cmp dl, 0x19
  jbe L267d5
  lea edx, [rax - 0x30]
  cmp dl, 9
  jbe L267d5
  cmp al, 0x5f
  jne L269d4
L267d5:
  mov rcx, qword ptr [rsp + 0x48]
  movsx edx, al
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9push_backEc
L267e2:
  mov rax, qword ptr [rsp + 0x2a8]
  cmp rax, 0x3f
  jbe L26790
L267f0:
  cmp qword ptr [rsp + 0x2a8], 2
  jbe L26928
  lea r13, [rsp + 0x2d0]
  mov rdx, qword ptr [rsp + 0x48]
  mov rcx, r13
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1ERKS4_
  mov rax, qword ptr [rsp + 0x2d0]
  mov rcx, qword ptr [rsp + 0x2d8]
  add rcx, rax
  jmp L2683f
L26829:
  movzx edx, byte ptr [rax]
  lea r8d, [rdx - 0x41]
  cmp r8b, 0x19
  ja L2683b
  add edx, 0x20
  mov byte ptr [rax], dl
L2683b:
  add rax, 1
L2683f:
  cmp rcx, rax
  jne L26829
  mov rax, qword ptr [rsp + 0x2d0]
  lea rdx, [rsp + 0x310]
  mov r9, r14
  lea rcx, [rsp + 0x2e0]
  mov qword ptr [rsp + 0x300], rdx
  mov r8, qword ptr [rsp + 0x2d8]
  shl r9, 5
  cmp rax, rcx
  je L26958
  mov rsi, qword ptr [rbx + 0x48]
  movq xmm0, r8
  xor r10d, r10d
  mov qword ptr [rsp + 0x300], rax
  movhps xmm0, qword ptr [rsp + 0x2e0]
  mov qword ptr [rsp + 0x2d0], rcx
  add rsi, r9
  mov byte ptr [rsp + 0x2e0], 0
  movups xmmword ptr [rsp + 0x308], xmm0
  lea r9, [rsi + 0x10]
  mov rcx, qword ptr [rsi]
  mov qword ptr [rsp + 0x2d8], r10
  cmp rax, rdx
  je L26989
  cmp rcx, r9
  je L2693b
  mov qword ptr [rsi], rax
  mov r9, qword ptr [rsi + 0x10]
  mov qword ptr [rsi + 8], r8
  mov rax, qword ptr [rsp + 0x310]
  mov qword ptr [rsi + 0x10], rax
  test rcx, rcx
  je L2694e
  mov qword ptr [rsp + 0x300], rcx
  mov qword ptr [rsp + 0x310], r9
L268fc:
  mov rax, qword ptr [rsp + 0x300]
  xor r8d, r8d
  mov rcx, qword ptr [rsp + 0x38]
  mov qword ptr [rsp + 0x308], r8
  mov byte ptr [rax], 0
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  mov rcx, r13
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  add dword ptr [rbx + 0x2c], 1
L26928:
  mov rcx, qword ptr [rsp + 0x48]
  add r14, 1
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  jmp L26092
L2693b:
  mov qword ptr [rsi], rax
  mov qword ptr [rsi + 8], r8
  mov rax, qword ptr [rsp + 0x310]
  mov qword ptr [rsi + 0x10], rax
L2694e:
  mov qword ptr [rsp + 0x300], rdx
  jmp L268fc
L26958:
  lea ecx, [r8 + 1]
  mov rdi, rdx
  mov rsi, rax
  xor r11d, r11d
  rep movsb byte ptr [rdi], byte ptr [rsi]
  mov rsi, qword ptr [rbx + 0x48]
  mov qword ptr [rsp + 0x308], r8
  mov qword ptr [rsp + 0x2d8], r11
  add rsi, r9
  mov byte ptr [rsp + 0x2e0], 0
  mov rcx, qword ptr [rsi]
L26989:
  mov rax, qword ptr [rsp + 0x38]
  cmp rsi, rax
  je L268fc
  test r8, r8
  je L269a7
  cmp r8, 1
  je L269bf
  call memcpy
L269a7:
  mov rax, qword ptr [rsp + 0x308]
  mov rdx, qword ptr [rsi]
  mov qword ptr [rsi + 8], rax
  mov byte ptr [rdx + rax], 0
  jmp L268fc
L269bf:
  movzx eax, byte ptr [rsp + 0x310]
  mov byte ptr [rcx], al
  jmp L269a7
L269cb:
  add dword ptr [rbx + 0x28], 1
  jmp L2671e
L269d4:
  mov rax, qword ptr [rsp + 0x2a0]
  xor esi, esi
  mov qword ptr [rsp + 0x2a8], rsi
  mov byte ptr [rax], 0
  jmp L267f0
L269ee:
  mov rax, qword ptr [rbx + 8]
  lea r8, [rsp + 0xf4]
  mov rcx, r12
  lea rdx, [rax + 0x18]
  call fn_253b0
  test al, al
  jne L26c57
L26a0e:
  movups xmm8, xmmword ptr [rip + num_43030]  # 0
  xor edi, edi
  xor r13d, r13d
  movss xmm7, dword ptr [rip + num_43060]  # nan
  jmp L26b72
L26a28:
  lea r9, [rip + str_42a67]  # 'skel_'
  mov r8d, 5
  xor edx, edx
  mov rcx, rsi
  call _ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEyyPKc
  test eax, eax
  jne L26b6e
  cmp qword ptr [rsi + 8], 0xf
  ja L26b6e
  mov rax, qword ptr [rsp + 0x38]
  xor r9d, r9d
  xor r10d, r10d
  mov rdx, rbp
  mov qword ptr [rsp + 0x2e0], r9
  mov rcx, r12
  mov r9d, r14d
  mov qword ptr [rsp + 0x28], rax
  lea rax, [rsp + 0x2d0]
  mov qword ptr [rsp + 0x20], rax
  mov r8d, dword ptr [rbx + 0x1c]
  mov dword ptr [rsp + 0x2e8], 0
  mov qword ptr [rsp + 0x310], r10
  mov dword ptr [rsp + 0x318], 0
  movups xmmword ptr [rsp + 0x2d0], xmm8
  movups xmmword ptr [rsp + 0x300], xmm8
  call fn_24a80
  test al, al
  je L26b6e
  movss xmm0, dword ptr [rsp + 0x2e0]
  movss xmm1, dword ptr [rip + num_43070]  # 3.40282e+38
  andps xmm0, xmm7
  ucomiss xmm1, xmm0
  jb L26b6e
  movss xmm0, dword ptr [rsp + 0x2e4]
  andps xmm0, xmm7
  ucomiss xmm1, xmm0
  jb L26b6e
  movss xmm0, dword ptr [rsp + 0x2e8]
  andps xmm0, xmm7
  ucomiss xmm1, xmm0
  jb L26b6e
  mov rax, qword ptr [rsp + 0x2e0]
  lea rsi, [rsp + 0xe0]
  add r13d, 1
  mov rcx, rsi
  mov qword ptr [rsp + 0xe0], rax
  mov eax, dword ptr [rsp + 0x2e8]
  mov dword ptr [rsp + 0xe8], eax
  call fn_1d390
  imul rax, rdi, 0xc
  add rax, qword ptr [rbx + 0x90]
  mov rcx, rsi
  mov rdx, qword ptr [rax]
  movups xmm6, xmm0
  mov qword ptr [rsp + 0xe0], rdx
  mov eax, dword ptr [rax + 8]
  mov dword ptr [rsp + 0xe8], eax
  call fn_1d390
  subss xmm6, xmm0
  andps xmm6, xmm7
  maxss xmm6, dword ptr [rbx + 0x40]
  movss dword ptr [rbx + 0x40], xmm6
L26b6e:
  add rdi, 1
L26b72:
  movzx edx, word ptr [rsp + 0xf2]
  mov r14d, edi
  cmp edi, edx
  jae L26c05
  mov rsi, rdi
  xor r8d, r8d
  lea rdx, [rip + str_42a61]  # '_calf'
  shl rsi, 5
  add rsi, qword ptr [rbx + 0x48]
  mov rcx, rsi
  call _ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4findEPKcy
  add rax, 1
  jne L26a28
  xor r8d, r8d
  lea rdx, [rip + str_42a6d]  # '_foot'
  mov rcx, rsi
  call _ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4findEPKcy
  add rax, 1
  jne L26a28
  xor r8d, r8d
  lea rdx, [rip + str_42a73]  # '_forearm'
  mov rcx, rsi
  call _ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4findEPKcy
  add rax, 1
  jne L26a28
  xor r8d, r8d
  lea rdx, [rip + str_42990]  # '_hand'
  mov rcx, rsi
  call _ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4findEPKcy
  add rax, 1
  jne L26a28
  jmp L26b6e
L26c05:
  cmp dword ptr [rbx + 0x24], 0
  jne L2713e
  cmp dword ptr [rbx + 0x28], 0
  jne L27126
  cmp dword ptr [rbx + 0x30], 0x13
  jle L270e6
  cmp r13d, 5
  jle L270ce
  movss xmm0, dword ptr [rbx + 0x40]
  comiss xmm0, dword ptr [rip + num_43170]  # 0.03
  jbe L27188
  lea rcx, [rbx + 0xa8]
  lea rdx, [rip + str_42b28]  # "rest pose lengths don't match the drawn body"
  call fn_1ff0
  jmp L25d5f
L26c57:
  mov rax, qword ptr [rbx + 8]
  lea r8, [rsp + 0x100]
  mov rcx, r12
  lea rdx, [rax + 0x20]
  call fn_25800
  test al, al
  je L26a0e
  mov eax, dword ptr [rsp + 0xf4]
  lea edx, [rax - 1]
  cmp edx, 0x3fff
  ja L26a0e
  mov r14, qword ptr [rsp + 0x100]
  lea rsi, [rax*8]
  mov rcx, r12
  mov r8, rsi
  mov rdx, r14
  call fn_24da0
  test al, al
  je L26a0e
  lea rax, [rsi + r14]
  pxor xmm0, xmm0
  xor ecx, ecx
  mov qword ptr [rsp + 0x58], rax
  lea rax, [rsp + 0x200]
  mov qword ptr [rsp + 0x210], rcx
  mov qword ptr [rsp + 0x40], rax
  movups xmmword ptr [rsp + 0x200], xmm0
  jmp L26d29
L26ce1:
  xor r13d, r13d
  mov qword ptr [rdi], r13
  mov qword ptr [rsp + 0x2d0], r13
  cmp rsi, 0xffff
  ja L273ea
L26cfc:
  mov rdx, qword ptr [rsp + 0x78]
  cmp edx, -1
  je L26d1a
  movzx eax, word ptr [rsp + 0xf2]
  shr rdx, 0x20
  cmp edx, eax
  jb L26dd5
L26d1a:
  add r14, 8
  cmp qword ptr [rsp + 0x58], r14
  je L26e15
L26d29:
  xor edx, edx
  lea rax, [r14 - 0x10000]
  mov qword ptr [rsp + 0x48], rdx
  cmp rax, -0x10009
  ja L26cfc
L26d3f:
  mov rcx, qword ptr [rsp + 0x48]
  mov edx, 0x1000
  mov eax, 8
  lea rsi, [r14 + rcx]
  sub rax, rcx
  mov rdi, rsi
  and edi, 0xfff
  sub rdx, rdi
  mov qword ptr [rsp + 0x60], rdi
  cmp rdx, rax
  cmovbe rax, rdx
  sub rsi, rdi
  mov rdi, qword ptr [rsp + 0x258]
  mov qword ptr [rsp + 0x68], rax
  mov rax, qword ptr [rsp + 0x240]
  cmp qword ptr [rsp + 0x260], rdi
  je L274aa
L26d93:
  movabs rdi, 0x9e3779b97f4a7c15
  mov rdx, rsi
  shr rdx, 0xc
  imul rdx, rdi
  shr rdx, 0x39
  mov rcx, rdx
  shl rcx, 0xc
  add rax, rcx
  mov qword ptr [rsp + 0x50], rax
  mov rax, qword ptr [rsp + 0x258]
  lea rdi, [rax + rdx*8]
  cmp rsi, qword ptr [rdi]
  je L27453
  jmp L26ce1
L26dd5:
  mov rax, qword ptr [rsp + 0x78]
  mov rdx, qword ptr [rsp + 0x208]
  mov qword ptr [rsp + 0x300], rax
  cmp rdx, qword ptr [rsp + 0x210]
  je L26f33
  mov rax, qword ptr [rsp + 0x300]
  add rdx, 8
  mov qword ptr [rdx - 8], rax
  mov qword ptr [rsp + 0x208], rdx
  jmp L26d1a
L26e15:
  mov r13, qword ptr [rsp + 0x208]
  mov rdi, qword ptr [rsp + 0x200]
  cmp rdi, r13
  je L26ede
  mov rsi, r13
  mov r8d, 0x3f
  mov rcx, rdi
  sub rsi, rdi
  mov rax, rsi
  sar rax, 3
  bsr rdx, rax
  xor rdx, 0x3f
  test rax, rax
  mov eax, 0x40
  cmovne eax, edx
  mov rdx, r13
  sub r8d, eax
  movsxd r8, r8d
  add r8, r8
  call fn_2350
  cmp rsi, 0x80
  jle L26ed3
  lea rsi, [rdi + 0x80]
  mov rcx, rdi
  mov rdx, rsi
  call fn_1e40
  mov rax, rsi
  jmp L26e98
L26e88:
  jne L26e90
  cmp r9d, dword ptr [rdx - 4]
  jb L26ebb
L26e90:
  movq qword ptr [rdx], xmm0
  add rax, 8
L26e98:
  cmp r13, rax
  je L26ede
  movq xmm0, qword ptr [rax]
  mov rdx, rax
  pshufd xmm4, xmm0, 0xe5
  movd r8d, xmm0
  movd r9d, xmm4
L26eb3:
  mov ecx, dword ptr [rdx - 8]
  cmp r8d, ecx
  jae L26e88
L26ebb:
  movd xmm5, dword ptr [rdx - 4]
  movd xmm1, ecx
  sub rdx, 8
  punpckldq xmm1, xmm5
  movq qword ptr [rdx + 8], xmm1
  jmp L26eb3
L26ed3:
  mov rdx, r13
  mov rcx, rdi
  call fn_1e40
L26ede:
  mov rax, qword ptr [rsp + 0x40]
  cmp dword ptr [rbx + 0x2c], 0
  mov qword ptr [rsp + 0x1c0], rax
  je L26f60
  movzx r13d, word ptr [rsp + 0xf2]
  xor esi, esi
  lea rdi, [rsp + 0x1c0]
  jmp L26f0a
L26f06:
  add rsi, 1
L26f0a:
  cmp esi, r13d
  jae L26f51
  mov rdx, rsi
  shl rdx, 5
  add rdx, qword ptr [rbx + 0x48]
  cmp qword ptr [rdx + 8], 0
  je L26f06
  mov rcx, rdi
  call fn_3efe0
  cmp eax, esi
  jne L26f06
  add dword ptr [rbx + 0x30], 1
  jmp L26f06
L26f33:
  mov r8, qword ptr [rsp + 0x38]
  mov rcx, qword ptr [rsp + 0x40]
  call fn_35a50
  jmp L26d1a
L26f47:
  mov rcx, qword ptr [rsp + 0x50]
  call fn_35820
L26f51:
  mov rcx, qword ptr [rsp + 0x40]
  call fn_35bd0
  jmp L26a0e
L26f60:
  lea rax, [rip + str_428c8]  # 'skel_pelvis'
  lea rdi, [rip + str_42a18]  # 'skel_root'
  xor esi, esi
  mov ecx, 0xe0
  movq xmm4, rax
  movq xmm0, rdi
  lea rax, [rip + str_42a22]  # 'skel_neck0'
  mov qword ptr [rsp + 0x230], rsi
  punpcklqdq xmm0, xmm4
  lea rdi, [rip + str_425fe]  # 'skel_spine_root'
  movq xmm5, rax
  movups xmmword ptr [rsp + 0x300], xmm0
  movq xmm0, rdi
  lea rax, [rip + str_42a38]  # 'skel_neck2'
  lea rdi, [rip + str_42a2d]  # 'skel_neck1'
  punpcklqdq xmm0, xmm5
  movq xmm4, rax
  lea rax, [rip + str_42a43]  # 'skel_head'
  movups xmmword ptr [rsp + 0x310], xmm0
  movq xmm0, rdi
  punpcklqdq xmm0, xmm4
  mov qword ptr [rsp + 0x330], rax
  movups xmmword ptr [rsp + 0x320], xmm0
  pxor xmm0, xmm0
  movups xmmword ptr [rsp + 0x220], xmm0
  call _Znwy
  mov rdi, rax
  mov qword ptr [rsp + 0x220], rax
  lea rax, [rax + 0xe0]
  mov qword ptr [rsp + 0x48], rax
  mov rsi, rdi
  mov qword ptr [rsp + 0x230], rax
  mov rax, qword ptr [rsp + 0x38]
  mov qword ptr [rsp + 0x50], rax
  lea rax, [rsp + 0x2d0]
  mov qword ptr [rsp + 0x58], rax
  jmp L27064
L27036:
  cmp rax, 1
  jne L270fe
  movzx eax, byte ptr [r14]
  mov byte ptr [rsi + 0x10], al
L27047:
  mov rax, qword ptr [rsp + 0x2d0]
  mov rdx, qword ptr [rsi]
  add rsi, 0x20
  add qword ptr [rsp + 0x50], 8
  mov qword ptr [rsi - 0x18], rax
  mov byte ptr [rdx + rax], 0
L27064:
  cmp qword ptr [rsp + 0x48], rsi
  je L27532
  mov rax, qword ptr [rsp + 0x50]
  lea r9, [rsi + 0x10]
  mov qword ptr [rsi], r9
  mov r14, qword ptr [rax]
  test r14, r14
  je L2711a
  mov rcx, r14
  mov qword ptr [rsp + 0x60], r9
  call strlen
  mov r9, qword ptr [rsp + 0x60]
  cmp rax, 0xf
  mov qword ptr [rsp + 0x2d0], rax
  mov r13, rax
  jbe L27036
  mov rdx, qword ptr [rsp + 0x58]
  xor r8d, r8d
  mov rcx, rsi
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
  mov qword ptr [rsi], rax
  mov r9, rax
  mov rax, qword ptr [rsp + 0x2d0]
  mov qword ptr [rsi + 0x10], rax
  jmp L27107
L270ce:
  lea rcx, [rbx + 0xa8]
  lea rdx, [rip + str_42b00]  # 'the drawn body could not be read'
  call fn_1ff0
  jmp L25d5f
L270e6:
  lea rcx, [rbx + 0xa8]
  lea rdx, [rip + str_42ae0]  # 'bone names could not be proven'
  call fn_1ff0
  jmp L25d5f
L270fe:
  test rax, rax
  je L27047
L27107:
  mov r8, r13
  mov rdx, r14
  mov rcx, r9
  call memcpy
  jmp L27047
L2711a:
  lea rcx, [rip + str_42000]  # 'basic_string: construction from null is not valid'
  call _ZSt19__throw_logic_errorPKc
L27126:
  lea rcx, [rbx + 0xa8]
  lea rdx, [rip + str_42ab8]  # "the bone list's rest pose reads wrong"
  call fn_1ff0
  jmp L25d5f
L2713e:
  lea rcx, [rbx + 0xa8]
  lea rdx, [rip + str_42a80]  # "the bone list's parents don't match the parent table"
  call fn_1ff0
  jmp L25d5f
L27156:
  sub rdx, rcx
  lea rcx, [rbx + 0x78]
  call fn_34390
  movzx edx, word ptr [rsp + 0xf2]
  jmp L26073
L2716f:
  sub rdx, rax
  lea rcx, [rbx + 0x60]
  call fn_36290
  movzx edx, word ptr [rsp + 0xf2]
  jmp L25fd1
L27188:
  movzx edi, dx
  pxor xmm0, xmm0
  xor r8d, r8d
  mov r13, rdi
  mov qword ptr [rsp + 0x1d0], r8
  movups xmmword ptr [rsp + 0x1c0], xmm0
  shl r13, 4
  test rdi, rdi
  je L27523
  mov rcx, r13
  call _Znwy
  mov rsi, rax
L271bd:
  add r13, rsi
  mov qword ptr [rsp + 0x1c0], rsi
  movups xmm0, xmmword ptr [rip + num_43030]  # 0
  mov rax, rsi
  mov qword ptr [rsp + 0x1d0], r13
  jmp L271e7
L271dc:
  movups xmmword ptr [rax], xmm0
  sub rdi, 1
  add rax, 0x10
L271e7:
  test rdi, rdi
  jne L271dc
  mov qword ptr [rsp + 0x1c8], r13
  pxor xmm0, xmm0
  xor ecx, ecx
  movzx r13d, word ptr [rsp + 0xf2]
  mov qword ptr [rsp + 0x1f0], rcx
  imul rdi, r13, 0xc
  movups xmmword ptr [rsp + 0x1e0], xmm0
  test r13, r13
  je L2752a
  mov rcx, rdi
  call _Znwy
  mov r10, rax
L2722b:
  add rdi, r10
  mov qword ptr [rsp + 0x1e0], r10
  mov rax, r10
  mov qword ptr [rsp + 0x1f0], rdi
  jmp L27258
L27243:
  xor edx, edx
  mov dword ptr [rax + 8], 0
  sub r13, 1
  add rax, 0xc
  mov qword ptr [rax - 0xc], rdx
L27258:
  test r13, r13
  jne L27243
  lea rax, [rsp + 0xd0]
  mov qword ptr [rsp + 0x58], r15
  movzx r11d, word ptr [rsp + 0xf2]
  mov r15, r10
  mov qword ptr [rsp + 0x40], rax
  lea rax, [rsp + 0xb0]
  mov qword ptr [rsp + 0x50], rax
  lea rax, [rsp + 0xc0]
  mov qword ptr [rsp + 0x48], rax
  mov rax, rbx
  mov qword ptr [rsp + 0x60], r12
  mov r12, rsi
  mov qword ptr [rsp + 0x1e8], rdi
  mov qword ptr [rsp + 0x458], rbp
  jmp L272d6
L272b2:
  movdqu xmm0, xmmword ptr [rdx]
  movups xmmword ptr [r12 + rbp], xmm0
  movss xmm0, dword ptr [r14 + 8]
  movq xmm1, qword ptr [r14]
L272c6:
  movlps qword ptr [r15 + rsi], xmm1
  add r13, 1
  movss dword ptr [r15 + rsi + 8], xmm0
L272d6:
  cmp r13d, r11d
  jae L27813
  mov rdx, qword ptr [rax + 0x60]
  imul rsi, r13, 0xc
  mov r14, qword ptr [rax + 0x90]
  mov rbp, r13
  shl rbp, 4
  movsxd rdi, dword ptr [rdx + r13*4]
  mov rdx, qword ptr [rax + 0x78]
  add r14, rsi
  add rdx, rbp
  test edi, edi
  js L272b2
  mov rbx, rdi
  mov r8, qword ptr [rsp + 0x50]
  mov rcx, qword ptr [rsp + 0x40]
  mov qword ptr [rsp + 0x450], rax
  shl rbx, 4
  add rbx, r12
  movdqu xmm3, xmmword ptr [rbx]
  movups xmmword ptr [rsp + 0xc0], xmm3
  movdqu xmm4, xmmword ptr [rdx]
  mov rdx, qword ptr [rsp + 0x48]
  movups xmmword ptr [rsp + 0xb0], xmm4
  call fn_1d3c0
  mov rdx, qword ptr [rsp + 0x48]
  mov rcx, qword ptr [rsp + 0x40]
  movdqu xmm5, xmmword ptr [rsp + 0xd0]
  movups xmmword ptr [rsp + 0xc0], xmm5
  call fn_1d700
  mov rdx, qword ptr [r14]
  movdqu xmm0, xmmword ptr [rsp + 0xd0]
  lea rcx, [rsp + 0x198]
  lea r8, [rsp + 0xe0]
  movups xmmword ptr [r12 + rbp], xmm0
  movdqu xmm2, xmmword ptr [rbx]
  mov qword ptr [rsp + 0xe0], rdx
  mov edx, dword ptr [r14 + 8]
  movups xmmword ptr [rsp + 0xd0], xmm2
  mov dword ptr [rsp + 0xe8], edx
  mov rdx, qword ptr [rsp + 0x40]
  call fn_1d440
  imul rdx, rdi, 0xc
  movq xmm0, qword ptr [rsp + 0x198]
  movzx r11d, word ptr [rsp + 0xf2]
  mov rax, qword ptr [rsp + 0x450]
  add rdx, r15
  movq xmm1, qword ptr [rdx]
  addps xmm1, xmm0
  movss xmm0, dword ptr [rsp + 0x1a0]
  addss xmm0, dword ptr [rdx + 8]
  jmp L272c6
L273ea:
  lea rax, [rsi + 0x1000]
  cmp rsi, rax
  jae L26cfc
  mov ecx, 0x7fffffff
  shl rcx, 0x10
  cmp rcx, rax
  jb L26cfc
  call qword ptr [rip + __imp_GetCurrentProcess]
  lea r13, [rsp + 0x2d0]
  mov r8, qword ptr [rsp + 0x50]
  mov rcx, rax
  mov rdx, rsi
  mov qword ptr [rsp + 0x20], r13
  mov r9d, 0x1000
  call qword ptr [rip + __imp_ReadProcessMemory]
  test eax, eax
  je L26cfc
  cmp qword ptr [rsp + 0x2d0], 0x1000
  jne L26cfc
  mov qword ptr [rdi], rsi
L27453:
  mov rdi, qword ptr [rsp + 0x50]
  test rdi, rdi
  je L26cfc
  mov rdx, qword ptr [rsp + 0x48]
  mov rsi, qword ptr [rsp + 0x60]
  mov r11, qword ptr [rsp + 0x68]
  mov rax, qword ptr [rsp + 0x38]
  add rdi, rsi
  add rax, rdx
  add rdx, r11
  mov rsi, rdi
  mov ecx, r11d
  mov rdi, rax
  mov qword ptr [rsp + 0x48], rdx
  rep movsb byte ptr [rdi], byte ptr [rsi]
  cmp rdx, 7
  jbe L26d3f
  mov rax, qword ptr [rsp + 0x300]
  mov qword ptr [rsp + 0x78], rax
  jmp L26cfc
L274aa:
  mov rcx, qword ptr [rsp + 0x248]
  mov rdx, rcx
  sub rdx, rax
  cmp rdx, 0x7ffff
  jbe L2750e
  cmp rdx, 0x80000
  je L274dd
  add rax, 0x80000
  cmp rcx, rax
  je L274dd
  mov qword ptr [rsp + 0x248], rax
L274dd:
  xor eax, eax
  lea rcx, [rsp + 0x258]
  mov edx, 0x80
  lea r8, [rsp + 0x2d0]
  mov qword ptr [rsp + 0x2d0], rax
  call fn_36720
  mov rax, qword ptr [rsp + 0x240]
  jmp L26d93
L2750e:
  mov eax, 0x80000
  mov rcx, r12
  sub rax, rdx
  mov rdx, rax
  call fn_35f50
  jmp L274dd
L27523:
  xor esi, esi
  jmp L271bd
L2752a:
  xor r10d, r10d
  jmp L2722b
L27532:
  mov rax, qword ptr [rsp + 0x48]
  mov esi, 0x30
  lea r13, [rsp + 0x2d0]
  lea rdi, [rip + str_42a4d]  # 'skel_spine'
  mov qword ptr [rsp + 0x228], rax
  lea rax, [rsp + 0x220]
  mov qword ptr [rsp + 0x50], rax
L27560:
  mov rdx, rdi
  mov rcx, r13
  call fn_2910
  mov r14, qword ptr [rsp + 0x38]
  mov r8d, esi
  mov rdx, r13
  mov rcx, r14
  call fn_3e1f0
  mov rcx, qword ptr [rsp + 0x50]
  mov rdx, r14
  call fn_5a30
  mov rcx, r14
  add esi, 1
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  mov rcx, r13
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  cmp esi, 0x37
  jne L27560
  lea rax, [rip + str_423a9]  # 'calf'
  lea rdi, [rip + str_423a3]  # 'thigh'
  xor r11d, r11d
  movq xmm5, rax
  lea rax, [rip + str_428ad]  # 'toe0'
  movq xmm6, rdi
  mov qword ptr [rsp + 0x60], r11
  lea rdi, [rip + str_423ae]  # 'foot'
  movq xmm3, rax
  lea rax, [rip + str_425f5]  # 'upperarm'
  movq xmm7, rdi
  movq xmm4, rax
  lea rdi, [rip + str_42a58]  # 'clavicle'
  lea rax, [rip + str_42395]  # 'hand'
  movq xmm8, rdi
  punpcklqdq xmm6, xmm5
  lea rdi, [rip + str_4238d]  # 'forearm'
  movq xmm5, rax
  lea rax, [rip + str_42385]  # 'skel_r_'
  movq xmm9, rdi
  movq xmm2, rax
  punpcklqdq xmm7, xmm3
  lea rdi, [rip + str_4237d]  # 'skel_l_'
  punpcklqdq xmm8, xmm4
  lea rax, [rsp + 0x2a0]
  movq xmm0, rdi
  mov qword ptr [rsp + 0x48], rax
  punpcklqdq xmm9, xmm5
  lea r14, [rsp + 0x1e0]
  punpcklqdq xmm0, xmm2
  movups xmmword ptr [rsp + 0x1e0], xmm0
L27656:
  mov rax, qword ptr [rsp + 0x60]
  xor esi, esi
  movups xmmword ptr [rsp + 0x300], xmm6
  movups xmmword ptr [rsp + 0x310], xmm7
  movups xmmword ptr [rsp + 0x320], xmm8
  mov rax, qword ptr [r14 + rax]
  movups xmmword ptr [rsp + 0x330], xmm9
  mov qword ptr [rsp + 0x70], rax
L27688:
  mov rax, qword ptr [rsp + 0x38]
  mov rdx, qword ptr [rsp + 0x70]
  mov rcx, qword ptr [rsp + 0x48]
  mov rdi, qword ptr [rax + rsi]
  call fn_2910
  mov rdx, rdi
  mov rdi, qword ptr [rsp + 0x48]
  mov rcx, rdi
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6appendEPKc
  mov rdx, rax
  mov rcx, r13
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1EOS4_
  mov rcx, qword ptr [rsp + 0x50]
  mov rdx, r13
  call fn_5a30
  mov rcx, r13
  add rsi, 8
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  mov rcx, rdi
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  cmp rsi, 0x40
  jne L27688
  mov esi, 0x30
L276e7:
  xor edi, edi
  cmp sil, 0x30
  lea rax, [rsp + 0x270]
  mov byte ptr [rsp + 0x68], 0x30
  setne dil
  mov qword ptr [rsp + 0x58], rax
  add edi, 0x33
  jmp L27794
L2770b:
  mov rdx, qword ptr [rsp + 0x70]
  mov rcx, qword ptr [rsp + 0x58]
  call fn_2910
  mov rcx, qword ptr [rsp + 0x58]
  lea rdx, [rip + str_423b3]  # 'finger'
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6appendEPKc
  mov rcx, qword ptr [rsp + 0x48]
  mov rdx, rax
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1EOS4_
  mov rdx, qword ptr [rsp + 0x48]
  mov r8d, esi
  mov rcx, r13
  call fn_3e1f0
  mov r8d, dword ptr [rsp + 0x78]
  mov rcx, qword ptr [rsp + 0x38]
  mov rdx, r13
  call fn_3e1f0
  mov rdx, qword ptr [rsp + 0x38]
  mov rcx, qword ptr [rsp + 0x50]
  call fn_5a30
  mov rcx, qword ptr [rsp + 0x38]
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  mov rcx, r13
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  mov rcx, qword ptr [rsp + 0x48]
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  mov rcx, qword ptr [rsp + 0x58]
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  add byte ptr [rsp + 0x68], 1
L27794:
  movsx eax, byte ptr [rsp + 0x68]
  mov dword ptr [rsp + 0x78], eax
  cmp eax, edi
  jl L2770b
  add esi, 1
  cmp esi, 0x35
  jne L276e7
  cmp qword ptr [rsp + 0x60], 8
  jne L27cf6
  mov rdi, qword ptr [rsp + 0x228]
  mov rsi, qword ptr [rsp + 0x220]
  lea r13, [rsp + 0x1c0]
  jmp L277db
L277d7:
  add rsi, 0x20
L277db:
  cmp rsi, rdi
  je L26f47
  mov rdx, rsi
  mov rcx, r13
  call fn_3efe0
  test eax, eax
  js L277d7
  movsxd rcx, eax
  shl rcx, 5
  add rcx, qword ptr [rbx + 0x48]
  cmp qword ptr [rcx + 8], 0
  jne L277d7
  mov rdx, rsi
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_
  add dword ptr [rbx + 0x30], 1
  jmp L277d7
L27813:
  mov rbx, rax
  lea rax, [rsp + 0xf2]
  xor edi, edi
  xor r10d, r10d
  mov qword ptr [rsp + 0x200], rax
  xor eax, eax
  xor r11d, r11d
  xor r13d, r13d
  mov qword ptr [rsp + 0x158], rax
  xor eax, eax
  lea r14, [rsp + 0x1e0]
  lea r8, [rsp + 0x118]
  mov qword ptr [rsp + 0x138], rdi
  lea rdi, [rsp + 0x200]
  mov rsi, r12
  mov r15, qword ptr [rsp + 0x58]
  mov qword ptr [rsp + 0x168], rax
  xor eax, eax
  lea rdx, [rip + str_42a43]  # 'skel_head'
  mov rcx, rdi
  mov qword ptr [rsp + 0x178], rax
  xor eax, eax
  mov rbp, qword ptr [rsp + 0x458]
  mov qword ptr [rsp + 0x208], rbx
  mov r12, qword ptr [rsp + 0x60]
  mov qword ptr [rsp + 0x210], r14
  mov qword ptr [rsp + 0x118], r10
  mov dword ptr [rsp + 0x120], 0
  mov qword ptr [rsp + 0x128], r11
  mov dword ptr [rsp + 0x130], 0
  mov dword ptr [rsp + 0x140], 0
  mov qword ptr [rsp + 0x148], r13
  mov dword ptr [rsp + 0x150], 0
  mov dword ptr [rsp + 0x160], 0
  mov dword ptr [rsp + 0x170], 0
  mov dword ptr [rsp + 0x180], 0
  mov qword ptr [rsp + 0x188], rax
  mov dword ptr [rsp + 0x190], 0
  mov qword ptr [rsp + 0x40], rdi
  call fn_3ef20
  test al, al
  je L27941
  lea r8, [rsp + 0x128]
  lea rdx, [rip + str_428c8]  # 'skel_pelvis'
  mov rcx, rdi
  call fn_3ef20
  test al, al
  jne L2796e
L27941:
  lea rcx, [rbx + 0xa8]
  lea rdx, [rip + str_42b55]  # 'a main bone is missing'
  call fn_1ff0
L27954:
  mov rcx, r14
  call fn_34a10
  lea rcx, [rsp + 0x1c0]
  call fn_34690
  jmp L25d5f
L2796e:
  lea rdi, [rip + str_4212f]  # 'skel_l_foot'
  mov rcx, qword ptr [rsp + 0x40]
  lea r8, [rsp + 0x138]
  mov rdx, rdi
  call fn_3ef20
  test al, al
  je L27941
  lea r13, [rip + str_42153]  # 'skel_r_foot'
  mov rcx, qword ptr [rsp + 0x40]
  lea r8, [rsp + 0x148]
  mov rdx, r13
  call fn_3ef20
  test al, al
  je L27941
  mov rcx, qword ptr [rsp + 0x40]
  lea r8, [rsp + 0x158]
  lea rdx, [rip + str_42147]  # 'skel_l_toe0'
  call fn_3ef20
  test al, al
  je L27941
  mov rcx, qword ptr [rsp + 0x40]
  lea r8, [rsp + 0x168]
  lea rdx, [rip + str_4215f]  # 'skel_r_toe0'
  call fn_3ef20
  test al, al
  je L27941
  mov rcx, qword ptr [rsp + 0x40]
  lea r8, [rsp + 0x188]
  lea rdx, [rip + str_42123]  # 'skel_l_hand'
  call fn_3ef20
  test al, al
  je L27941
  mov rcx, qword ptr [rsp + 0x40]
  lea r8, [rsp + 0x178]
  lea rdx, [rip + str_4213b]  # 'skel_r_hand'
  call fn_3ef20
  test al, al
  je L27941
  movss xmm1, dword ptr [rsp + 0x140]
  movss xmm0, dword ptr [rsp + 0x120]
  subss xmm0, xmm1
  comiss xmm0, dword ptr [rip + num_43174]  # 1.1
  jbe L27a9e
  movss xmm2, dword ptr [rip + num_43178]  # 2.2
  comiss xmm2, xmm0
  jbe L27a9e
  movss xmm0, dword ptr [rsp + 0x130]
  subss xmm0, xmm1
  comiss xmm0, dword ptr [rip + num_43128]  # 0.5
  jbe L27a9e
  movss xmm1, dword ptr [rip + num_4317c]  # 1.4
  comiss xmm1, xmm0
  jbe L27a9e
  movss xmm0, dword ptr [rsp + 0x118]
  movss xmm1, dword ptr [rip + num_43138]  # 0.2
  andps xmm0, xmmword ptr [rip + num_43060]  # nan
  comiss xmm1, xmm0
  ja L27ab6
L27a9e:
  lea rcx, [rbx + 0xa8]
  lea rdx, [rip + str_42b70]  # 'the rest pose does not stand upright'
  call fn_1ff0
  jmp L27954
L27ab6:
  mov rcx, r15
  call fn_24000
  movq xmm0, rdi
  movq xmm3, r13
  mov dword ptr [rbx + 0x34], eax
  punpcklqdq xmm0, xmm3
  test eax, eax
  je L27c7d
  xor r8d, r8d
  xor r9d, r9d
  movups xmm1, xmmword ptr [rip + num_43030]  # 0
  mov dword ptr [rsp + 0x288], 0
  mov qword ptr [rsp + 0x280], r8
  mov rax, qword ptr [rsp + 0x38]
  lea rdx, [rsp + 0x3c0]
  mov qword ptr [rsp + 0x2b0], r9
  mov dword ptr [rsp + 0x2b8], 0
  movups xmmword ptr [rsp + 0x270], xmm1
  movups xmmword ptr [rsp + 0x2a0], xmm1
L27b27:
  xor ecx, ecx
  mov dword ptr [rax + 0x18], 0
  add rax, 0x30
  movups xmmword ptr [rax - 0x30], xmm1
  mov qword ptr [rax - 0x20], rcx
  cmp rax, rdx
  jne L27b27
  lea rax, [rip + str_42116]  # 'skel_r_thigh'
  mov ecx, 0xc
  xor r9d, r9d
  movups xmmword ptr [rsp + 0x220], xmm0
  lea rdi, [rip + str_42109]  # 'skel_l_thigh'
  lea r13, [rsp + 0x2d0]
  movq xmm4, rax
  xor eax, eax
  movq xmm0, rdi
  mov rdi, r13
  mov rdx, rbp
  rep stosd dword ptr [rdi], eax
  lea rax, [rsp + 0x2a0]
  punpcklqdq xmm0, xmm4
  mov rcx, r12
  mov qword ptr [rsp + 0x28], rax
  lea rax, [rsp + 0x270]
  mov qword ptr [rsp + 0x20], rax
  mov r8d, dword ptr [rbx + 0x1c]
  mov qword ptr [rsp + 0x68], rax
  movups xmmword ptr [rsp + 0x230], xmm0
  call fn_24a80
  mov qword ptr [rsp + 0x50], r13
  mov r9d, eax
  xor edi, edi
L27bbc:
  cmp edi, 3
  jg L27d13
  test r9b, r9b
  je L27954
  mov rax, qword ptr [rsp + rdi*8 + 0x220]
  mov rcx, qword ptr [rsp + 0x40]
  xor r13d, r13d
  mov r8, qword ptr [rsp + 0x50]
  mov rdx, rax
  mov qword ptr [rsp + 0x48], rax
  call fn_3ef20
  mov rcx, qword ptr [rsp + 0x38]
  movzx r11d, word ptr [rsp + 0xf2]
  mov r9d, eax
  imul rax, rdi, 0x30
  add rax, rcx
  mov qword ptr [rsp + 0x58], rax
L27c0d:
  mov dword ptr [rsp + 0x60], r13d
  cmp r13d, r11d
  jae L27d04
  test r9b, r9b
  je L27d04
  mov rdx, r13
  mov rcx, qword ptr [rsp + 0x48]
  mov dword ptr [rsp + 0x88], r11d
  shl rdx, 5
  add rdx, qword ptr [rbx + 0x48]
  mov byte ptr [rsp + 0x80], r9b
  mov r8, qword ptr [rdx + 8]
  mov qword ptr [rsp + 0x78], rdx
  mov qword ptr [rsp + 0x70], r8
  call strlen
  mov r8, qword ptr [rsp + 0x70]
  mov rdx, qword ptr [rsp + 0x78]
  movzx r9d, byte ptr [rsp + 0x80]
  mov r11d, dword ptr [rsp + 0x88]
  cmp r8, rax
  je L27c95
L27c77:
  add r13, 1
  jmp L27c0d
L27c7d:
  lea rcx, [rbx + 0xa8]
  lea rdx, [rip + str_42b98]  # "can't tell which way the rest pose faces"
  call fn_1ff0
  jmp L27954
L27c95:
  mov dword ptr [rsp + 0x78], r11d
  mov rcx, qword ptr [rdx]
  mov byte ptr [rsp + 0x70], r9b
  test r8, r8
  je L27cc0
  mov rdx, qword ptr [rsp + 0x48]
  call memcmp
  movzx r9d, byte ptr [rsp + 0x70]
  mov r11d, dword ptr [rsp + 0x78]
  test eax, eax
  jne L27c77
L27cc0:
  mov rax, qword ptr [rsp + 0x58]
  mov r9d, dword ptr [rsp + 0x60]
  mov rdx, rbp
  mov rcx, r12
  mov qword ptr [rsp + 0x28], rax
  mov rax, qword ptr [rsp + 0x68]
  mov qword ptr [rsp + 0x20], rax
  mov r8d, dword ptr [rbx + 0x1c]
  call fn_24a80
  movzx r11d, word ptr [rsp + 0xf2]
  mov r9d, eax
  jmp L27c77
L27cf6:
  mov qword ptr [rsp + 0x60], 8
  jmp L27656
L27d04:
  add qword ptr [rsp + 0x50], 0xc
  add rdi, 1
  jmp L27bbc
L27d13:
  test r9b, r9b
  je L27954
  movss xmm0, dword ptr [rsp + 0x2a0]
  movss xmm3, dword ptr [rsp + 0x2a4]
  movss xmm2, dword ptr [rsp + 0x2a8]
  movss xmm1, dword ptr [rsp + 0x2ac]
  mulss xmm0, xmm0
  mulss xmm3, xmm3
  mulss xmm2, xmm2
  mulss xmm1, xmm1
  addss xmm0, xmm3
  addss xmm0, xmm2
  addss xmm0, xmm1
  comiss xmm0, dword ptr [rip + num_43058]  # 0.8
  jbe L27954
  movss xmm1, dword ptr [rip + num_4305c]  # 1.2
  comiss xmm1, xmm0
  jbe L27954
  mov rax, qword ptr [rsp + 0x340]
  lea r13, [rsp + 0xa0]
  lea r10, [rsp + 0x1b4]
  movdqu xmm5, xmmword ptr [rsp + 0x2a0]
  mov qword ptr [rsp + 0x20], r13
  lea r12, [rsp + 0xd0]
  mov rcx, r10
  lea rbp, [rsp + 0xe0]
  mov qword ptr [rsp + 0xe0], rax
  mov eax, dword ptr [rsp + 0x348]
  mov r9, r12
  mov r8, rbp
  lea rdi, [rsp + 0xf1]
  mov qword ptr [rsp + 0x40], r10
  mov dword ptr [rsp + 0xe8], eax
  mov rax, qword ptr [rsp + 0x2b0]
  mov rdx, rdi
  movups xmmword ptr [rsp + 0xd0], xmm5
  mov qword ptr [rsp + 0xa0], rax
  mov eax, dword ptr [rsp + 0x2b8]
  mov dword ptr [rsp + 0xa8], eax
  call fn_3ec40
  mov qword ptr [rsp + 0x20], r13
  mov r9, r12
  mov r8, rbp
  mov rdx, qword ptr [rsp + 0x310]
  lea rax, [rsp + 0x1a8]
  movdqu xmm2, xmmword ptr [rsp + 0x2a0]
  mov rcx, rax
  mov qword ptr [rsp + 0x38], rax
  mov qword ptr [rsp + 0xe0], rdx
  mov edx, dword ptr [rsp + 0x318]
  movups xmmword ptr [rsp + 0xd0], xmm2
  mov dword ptr [rsp + 0xe8], edx
  mov rdx, qword ptr [rsp + 0x2b0]
  mov qword ptr [rsp + 0xa0], rdx
  mov edx, dword ptr [rsp + 0x2b8]
  mov dword ptr [rsp + 0xa8], edx
  mov rdx, rdi
  call fn_3ec40
  movdqu xmm3, xmmword ptr [rsi]
  mov r9, r12
  mov r8, rbp
  mov rdx, qword ptr [rsp + 0x2dc]
  mov r15, qword ptr [rsp + 0x1e0]
  movss xmm0, dword ptr [rsp + 0x1bc]
  mov rcx, qword ptr [rsp + 0x40]
  movups xmmword ptr [rsp + 0xd0], xmm3
  mov qword ptr [rsp + 0xe0], rdx
  mov edx, dword ptr [rsp + 0x2e4]
  movups xmm6, xmm0
  minss xmm6, dword ptr [rsp + 0x1b0]
  mov dword ptr [rsp + 0xe8], edx
  mov rdx, qword ptr [r15]
  mov qword ptr [rsp + 0xa0], rdx
  mov edx, dword ptr [r15 + 8]
  mov qword ptr [rsp + 0x20], r13
  mov dword ptr [rsp + 0xa8], edx
  mov rdx, rdi
  call fn_3ec40
  movdqu xmm4, xmmword ptr [rsi]
  mov r9, r12
  mov r8, rbp
  mov rdx, qword ptr [rsp + 0x2d0]
  mov rcx, qword ptr [rsp + 0x38]
  movups xmmword ptr [rsp + 0xd0], xmm4
  mov qword ptr [rsp + 0xe0], rdx
  mov edx, dword ptr [rsp + 0x2d8]
  mov dword ptr [rsp + 0xe8], edx
  mov rdx, qword ptr [r15]
  mov qword ptr [rsp + 0xa0], rdx
  mov edx, dword ptr [r15 + 8]
  mov qword ptr [rsp + 0x20], r13
  mov dword ptr [rsp + 0xa8], edx
  mov rdx, rdi
  call fn_3ec40
  xor eax, eax
  movss xmm1, dword ptr [rsp + 0x1bc]
  minss xmm1, dword ptr [rsp + 0x1b0]
  movss xmm0, dword ptr [rsp + 0x3a0]
  subss xmm0, dword ptr [rsp + 0x370]
  subss xmm6, xmm1
  pxor xmm1, xmm1
  comiss xmm0, xmm1
  movss dword ptr [rbx + 0x3c], xmm6
  seta al
  lea eax, [rax + rax - 1]
  mov dword ptr [rbx + 0x38], eax
  jmp L27954
  mov rsi, rax
L27f8f:
  mov rcx, r13
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
L27f97:
  mov rcx, qword ptr [rsp + 0x48]
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
L27fa1:
  mov rcx, qword ptr [rsp + 0x58]
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
L27fab:
  mov rcx, qword ptr [rsp + 0x50]
  call fn_35820
L27fb5:
  mov rcx, qword ptr [rsp + 0x40]
  call fn_35bd0
L27fbf:
  lea rcx, [rsp + 0x258]
  call fn_368a0
  mov rcx, r12
  call fn_360e0
  lea rcx, [rbx + 0xa8]
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  mov rcx, r15
  call fn_1d2e0
  mov rcx, rsi
  call _Unwind_Resume
  mov rsi, rax
  jmp L27f97
  mov rcx, qword ptr [rsp + 0x38]
  mov rsi, rax
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  jmp L27f8f
  mov rsi, rax
  jmp L27fa1
  mov rsi, rax
L2800c:
  lea rcx, [rsp + 0x1c0]
  call fn_34690
  jmp L27fbf
  mov rcx, qword ptr [rsp + 0x220]
  mov rdx, qword ptr [rsp + 0x230]
  mov rsi, rax
  sub rdx, rcx
  test rcx, rcx
  je L27fb5
L2803a:
  call _ZdlPvy
  jmp L27fb5
  mov rsi, rax
  jmp L27fb5
  mov rcx, rax
  call __cxa_begin_catch
L28054:
  cmp rsi, rdi
  je L280d7
  mov rcx, rdi
  add rdi, 0x20
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  jmp L28054
  mov rcx, qword ptr [rsp + 0x48]
  mov rsi, rax
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  jmp L27fbf
  mov rsi, rax
  jmp L27fbf
  mov rsi, rax
L28084:
  mov rcx, r13
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  jmp L27fab
  mov rsi, rax
  jmp L27fab
  mov rcx, r13
  mov rsi, rax
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
L280a4:
  mov rcx, qword ptr [rsp + 0x48]
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  jmp L27fab
  mov rsi, rax
  jmp L280a4
  mov rcx, r14
  mov rsi, rax
  call fn_34a10
  jmp L2800c
  mov rcx, qword ptr [rsp + 0x38]
  mov rsi, rax
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
  jmp L28084
L280d7:
  call __cxa_rethrow
  mov rsi, rax
  call __cxa_end_catch
  mov rcx, qword ptr [rsp + 0x220]
  mov rdx, qword ptr [rsp + 0x230]
  sub rdx, rcx
  jmp L2803a

  .section ".text$_ZNK12_GLOBAL__N_122generic_error_category7messageB5cxx11Ei!29680","x"
  .linkonce discard
  .p2align 4

# ---- ewan_sample  (9375 bytes)
ewan_sample:
  push r15
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x2d8
  movups xmmword ptr [rsp + 0x230], xmm6
  movups xmmword ptr [rsp + 0x240], xmm7
  movups xmmword ptr [rsp + 0x250], xmm8
  movups xmmword ptr [rsp + 0x260], xmm9
  movups xmmword ptr [rsp + 0x270], xmm10
  movups xmmword ptr [rsp + 0x280], xmm11
  movups xmmword ptr [rsp + 0x290], xmm12
  movups xmmword ptr [rsp + 0x2a0], xmm13
  movups xmmword ptr [rsp + 0x2b0], xmm14
  movups xmmword ptr [rsp + 0x2c0], xmm15
  pxor xmm6, xmm6
  mov rdi, qword ptr [rcx]
  mov r12, qword ptr [rcx + 8]
  mov eax, dword ptr [rdi + 8]
  movss xmm7, dword ptr [rdi]
  lea ebx, [rax - 1]
  mov qword ptr [rsp + 0x70], rdi
  mov rbp, rcx
  movups xmm0, xmm1
  mov qword ptr [rsp + 0x338], r9
  mov dword ptr [rsp + 0xd0], ebx
  cmp eax, 1
  jbe L29777
  mov eax, ebx
  pxor xmm1, xmm1
  cvtsi2ss xmm1, rax
  divss xmm1, xmm7
  comiss xmm6, xmm1
  jae L29777
  test r8b, r8b
  je L29f80
  comiss xmm6, xmm0
  ja L2b650
L29745:
  movss dword ptr [rsp + 0x48], xmm1
  fld dword ptr [rsp + 0x48]
  movss dword ptr [rsp + 0x48], xmm0
  fld dword ptr [rsp + 0x48]
L29759:
  fprem 
  fnstsw ax
  test ah, 4
  jne L29759
  fstp st(1)
  fstp dword ptr [rsp + 0x48]
  movss xmm6, dword ptr [rsp + 0x48]
  ucomiss xmm6, xmm6
  jp L2b8dc
L29777:
  mulss xmm6, xmm7
  mov edi, dword ptr [rsp + 0xd0]
  cvttss2si rax, xmm6
  mov edx, eax
  cmp edi, eax
  jb L2b458
  add eax, 1
  cmp edi, eax
  cmovbe eax, edi
  mov dword ptr [rsp + 0xd0], eax
L297a0:
  mov eax, dword ptr [rsp + 0xd0]
  pxor xmm0, xmm0
  mov rsi, qword ptr [rsp + 0x338]
  mov dword ptr [rsp + 0x15c], edx
  mov dword ptr [rsp + 0x160], eax
  mov eax, edx
  cvtsi2ss xmm0, rax
  mov qword ptr [rsp + 0x108], rax
  mov rax, qword ptr [rsp + 0x338]
  mov rax, qword ptr [rax]
  subss xmm6, xmm0
  minss xmm6, dword ptr [rip + num_4303c]  # 1
  movss dword ptr [rsp + 0x104], xmm6
  movss dword ptr [rsp + 0x164], xmm6
  cmp rax, qword ptr [rsi + 8]
  je L29803
  mov qword ptr [rsi + 8], rax
L29803:
  mov rax, qword ptr [rsp + 0x70]
  test byte ptr [rax + 0x10], 2
  je L2b2a0
  lea rcx, [rip + TL1_41420]
  lea rsi, [rip + TL3_41480]
  call __emutls_get_address
  cmp byte ptr [rax], 0
  mov rbx, rax
  je L29fd0
L29831:
  lea rcx, [rip + TL0_41400]
  lea rbx, [rip + TL2_41460]
  call __emutls_get_address
  cmp byte ptr [rax], 0
  mov rdi, rax
  je L29f98
L29850:
  movups xmm6, xmmword ptr [rip + num_43030]  # 0
  mov rcx, rsi
  lea rdi, [rsp + 0x1f0]
  movups xmmword ptr [rsp + 0x1f0], xmm6
  call __emutls_get_address
  mov rdx, qword ptr [r12 + 0x20]
  sub rdx, qword ptr [r12 + 0x18]
  mov r8, rdi
  sar rdx, 2
  mov rcx, rax
  mov r13, rax
  mov qword ptr [rsp + 0x68], rdi
  mov qword ptr [rsp + 0x98], rax
  call fn_34230
  mov rcx, rbx
  mov qword ptr [rsp + 0x1f0], 0
  mov dword ptr [rsp + 0x1f8], 0
  call __emutls_get_address
  mov rdx, qword ptr [r12 + 0x20]
  sub rdx, qword ptr [r12 + 0x18]
  mov r8, rdi
  mov rcx, rax
  sar rdx, 2
  mov r14, rax
  call fn_346c0
  mov ecx, dword ptr [rbp + 0xb8]
  xor eax, eax
  movabs rdx, 0x3f80000000000000
  mov qword ptr [rsp + 0xe0], rax
  mov qword ptr [rsp + 0xe8], rdx
  test ecx, ecx
  jne L29e30
  mov rax, qword ptr [rbp + 0x30]
  mov r15, qword ptr [rbp + 0x28]
  mov qword ptr [rsp + 0xa0], rax
  cmp rax, r15
  je L2b0e7
  mov eax, dword ptr [rbp + 0xac]
  mov rdi, qword ptr [rbp + 0x10]
  mov byte ptr [rsp + 0xc8], 1
  mov byte ptr [rsp + 0x103], 0
  mov rsi, qword ptr [r12 + 0x18]
  mov dword ptr [rsp + 0x50], eax
  mov rax, qword ptr [rsp + 0x98]
  mov r13, qword ptr [rax]
L29944:
  mov dword ptr [rsp + 0xf0], 0
  mov r10d, dword ptr [rsp + 0x50]
  mov qword ptr [rsp + 0xf8], 0
  mov qword ptr [rsp + 0x48], r14
  jmp L29df2
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L29970:
  movsxd rcx, edi
  mov rsi, qword ptr [rsp + 0x48]
  mov rdx, rcx
  lea rcx, [rcx + rcx*2]
  shl rdx, 4
  add rdx, r13
  movups xmm6, xmmword ptr [rdx]
  movss xmm8, dword ptr [rdx + 0xc]
  mov rdx, qword ptr [rsi]
  lea rdx, [rdx + rcx*4]
  mov rsi, qword ptr [rdx]
  movss xmm7, dword ptr [rdx + 8]
  mov qword ptr [rsp + 0x60], rsi
  movss dword ptr [rsp + 0x50], xmm7
L299a9:
  movups xmm7, xmm8
  mov rsi, rbx
  shl rsi, 4
  shufps xmm7, xmm7, 0
  test eax, eax
  js L2ae10
  lea rdx, [rsp + 0x164]
  mov dword ptr [rsp + 0x30], eax
  lea rcx, [rsp + 0x1d0]
  mov qword ptr [rsp + 0x20], rdx
  mov rdx, qword ptr [rsp + 0x70]
  lea r9, [rsp + 0x160]
  lea r8, [rsp + 0x15c]
  mov qword ptr [rsp + 0x28], rbp
  mov dword ptr [rsp + 0x90], r10d
  mov dword ptr [rsp + 0x80], eax
  call fn_2c70
  mov rcx, qword ptr [rbp + 0x58]
  movss xmm0, dword ptr [rsp + 0x1dc]
  movups xmm14, xmmword ptr [rsp + 0x1d0]
  mov rdx, qword ptr [rbp + 0x40]
  add rcx, rsi
  movups xmm1, xmm0
  movss xmm5, dword ptr [rsp + 0x1e8]
  movss xmm4, dword ptr [rsp + 0x1d8]
  movss xmm9, dword ptr [rcx]
  movups xmm2, xmm14
  movups xmm3, xmm14
  add rdx, rsi
  movss xmm13, dword ptr [rcx + 0xc]
  movss xmm10, dword ptr [rcx + 8]
  movss dword ptr [rsp + 0xb0], xmm5
  movups xmm15, xmm14
  mulss xmm1, xmm9
  movss xmm11, dword ptr [rcx + 4]
  movss xmm5, dword ptr [rsp + 0x1d4]
  mulss xmm2, xmm13
  mov rcx, qword ptr [rbp + 0x70]
  mov rax, qword ptr [rsp + 0x1e0]
  mulss xmm3, xmm10
  mov r10d, dword ptr [rsp + 0x90]
  mulss xmm15, xmm11
  mov qword ptr [rsp + 0xa8], rax
  mov eax, dword ptr [rsp + 0x80]
  addss xmm2, xmm1
  movups xmm1, xmm5
  mulss xmm1, xmm10
  addss xmm2, xmm1
  movups xmm1, xmm4
  mulss xmm1, xmm11
  subss xmm2, xmm1
  movups xmm1, xmm0
  mulss xmm1, xmm11
  subss xmm1, xmm3
  movups xmm3, xmm5
  mulss xmm3, xmm13
  addss xmm3, xmm1
  movups xmm1, xmm4
  mulss xmm1, xmm9
  addss xmm3, xmm1
  movups xmm1, xmm0
  mulss xmm1, xmm10
  mulss xmm0, xmm13
  addss xmm1, xmm15
  movups xmm15, xmm5
  mulss xmm15, xmm9
  mulss xmm9, xmm14
  mulss xmm5, xmm11
  movss xmm11, dword ptr [rdx + 0xc]
  subss xmm1, xmm15
  movups xmm15, xmm4
  subss xmm0, xmm9
  mulss xmm4, xmm10
  movss xmm10, dword ptr [rdx]
  movss xmm9, dword ptr [rdx + 8]
  mulss xmm15, xmm13
  subss xmm0, xmm5
  movss xmm5, dword ptr [rdx + 4]
  subss xmm0, xmm4
  movups xmm4, xmm2
  addss xmm1, xmm15
  mulss xmm4, xmm11
  movups xmm15, xmm2
  mulss xmm15, xmm5
  movups xmm12, xmm0
  movups xmm13, xmm0
  mulss xmm12, xmm10
  mulss xmm13, xmm5
  addss xmm4, xmm12
  movups xmm12, xmm3
  mulss xmm12, xmm9
  addss xmm4, xmm12
  movups xmm12, xmm1
  mulss xmm12, xmm5
  mulss xmm5, xmm3
  subss xmm4, xmm12
  movups xmm12, xmm2
  mulss xmm12, xmm9
  mulss xmm2, xmm10
  shufps xmm4, xmm4, 0
  subss xmm13, xmm12
  movups xmm12, xmm3
  mulss xmm12, xmm11
  addss xmm12, xmm13
  movups xmm13, xmm1
  mulss xmm13, xmm10
  addss xmm12, xmm13
  movups xmm13, xmm0
  mulss xmm0, xmm11
  mulss xmm13, xmm9
  movd edx, xmm12
  movups xmm12, xmm1
  mulss xmm1, xmm9
  mulss xmm12, xmm11
  subss xmm0, xmm2
  movups xmm2, xmmword ptr [rcx + rsi]
  addss xmm13, xmm15
  movups xmm15, xmm3
  movd xmm3, edx
  mulss xmm15, xmm10
  shufps xmm3, xmm3, 0
  subss xmm0, xmm5
  mulps xmm3, xmm2
  subss xmm0, xmm1
  movups xmm1, xmm2
  shufps xmm1, xmm2, 0x1b
  mulps xmm4, xmm1
  subss xmm13, xmm15
  shufps xmm0, xmm0, 0
  mulps xmm0, xmm2
  addss xmm12, xmm13
  movups xmm1, xmm4
  shufps xmm12, xmm12, 0
  mulps xmm12, xmm2
  addps xmm1, xmm0
  subps xmm0, xmm4
  shufps xmm1, xmm0, 0x72
  movups xmm0, xmm3
  shufps xmm1, xmm1, 0xd8
  addps xmm0, xmm1
  subps xmm1, xmm3
  movups xmm2, xmm12
  shufps xmm0, xmm1, 0x1b
  addps xmm2, xmm0
  subps xmm0, xmm12
  movups xmm5, xmm2
  movups xmm1, xmm0
  movups xmm4, xmm2
  mulss xmm5, xmm2
  shufps xmm1, xmm0, 0x55
  shufps xmm4, xmm2, 0xff
  movups xmm3, xmm0
  mulss xmm1, xmm1
  unpckhps xmm3, xmm0
  mulss xmm4, xmm4
  mulss xmm3, xmm3
  addss xmm1, xmm5
  addss xmm1, xmm4
  addss xmm1, xmm3
  sqrtss xmm1, xmm1
  comiss xmm1, dword ptr [rip + num_43010]  # 1e-06
  jbe L2aee8
  shufps xmm0, xmm2, 0xc9
  shufps xmm1, xmm1, 0
  shufps xmm0, xmm0, 0x78
  divps xmm0, xmm1
L29cad:
  add r13, rsi
  movups xmmword ptr [r13], xmm0
  test edi, edi
  jns L2a008
  cmp byte ptr [rsp + 0xc8], 0
  jne L2a008
  cmp r14d, r10d
  je L2aff0
  mov edx, dword ptr [rbp + 0xb0]
  cmp r10d, edx
  jge L29ce8
  cmp r14d, edx
  je L2b568
L29ce8:
  mov edx, dword ptr [rbp + 0xb8]
  test edx, edx
  je L29dc5
  lea r8, [rbx + rbx*2]
  mov r9, qword ptr [r12 + 0x48]
  mov rdi, qword ptr [rsp + 0x48]
  mov dword ptr [rsp + 0x1f0], r14d
  lea rcx, [r8*4]
  cmp byte ptr [rbp + 0xd8], 1
  mov r10, qword ptr [r9 + r8*4]
  mov r9d, dword ptr [r9 + rcx + 8]
  sbb eax, eax
  and eax, 2
  add rsi, qword ptr [r12 + 0x30]
  mov dword ptr [rsp + 0x1cc], r9d
  mov r9, qword ptr [rdi]
  sub eax, 1
  mov qword ptr [rsp + 0x1c4], r10
  mov r8, qword ptr [r9 + r8*4]
  mov ecx, dword ptr [r9 + rcx + 8]
  mov qword ptr [rsp + 0x168], r8
  mov dword ptr [rsp + 0x170], ecx
  cmp edx, eax
  jne L2af50
  movdqu xmm6, xmmword ptr [r13]
  mov byte ptr [rsp + 0x214], 1
  mov qword ptr [rsp + 0x218], r8
  movups xmmword ptr [rsp + 0x1f4], xmm6
  movdqu xmm6, xmmword ptr [rsi]
  mov dword ptr [rsp + 0x220], ecx
  movups xmmword ptr [rsp + 0x204], xmm6
L29d95:
  mov rax, qword ptr [rsp + 0x1c4]
  mov rdx, qword ptr [rsp + 0x68]
  mov rcx, qword ptr [rsp + 0x338]
  mov qword ptr [rsp + 0x224], rax
  mov eax, dword ptr [rsp + 0x1cc]
  mov dword ptr [rsp + 0x22c], eax
  call fn_6db0
L29dc5:
  add r15, 4
  cmp qword ptr [rsp + 0xa0], r15
  je L2a2c0
L29dd7:
  mov rax, qword ptr [rsp + 0x98]
  mov rsi, qword ptr [r12 + 0x18]
  mov rdi, qword ptr [rbp + 0x10]
  mov r10d, dword ptr [rbp + 0xac]
  mov r13, qword ptr [rax]
L29df2:
  movsxd rbx, dword ptr [r15]
  mov eax, dword ptr [rdi + rbx*4]
  mov edi, dword ptr [rsi + rbx*4]
  mov r14, rbx
  test edi, edi
  jns L29970
  mov qword ptr [rsp + 0x60], 0
  movups xmm6, xmmword ptr [rip + num_43030]  # 0
  mov dword ptr [rsp + 0x50], 0
  movss xmm8, dword ptr [rip + num_4303c]  # 1
  jmp L299a9
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L29e30:
  movsxd r10, dword ptr [rbp + 0xac]
  mov rsi, qword ptr [r12 + 0x18]
  mov rax, qword ptr [rbp + 0x30]
  mov r15, qword ptr [rbp + 0x28]
  mov edx, dword ptr [rsi + r10*4]
  mov dword ptr [rsp + 0x50], r10d
  mov qword ptr [rsp + 0xa0], rax
  test edx, edx
  jne L2b600
  mov rdi, qword ptr [rbp + 0x10]
  mov eax, dword ptr [rdi]
  test eax, eax
  jns L2b708
  mov rax, qword ptr [r12 + 0x30]
  mov rdx, qword ptr [rax + 8]
  mov rax, qword ptr [rax]
L29e77:
  mov rbx, qword ptr [rsp + 0x98]
  xorps xmm0, xmm0
  pxor xmm2, xmm2
  mov r13, qword ptr [rbx]
  mov qword ptr [r13], rax
  mov eax, dword ptr [rdi + r10*4]
  mov qword ptr [r13 + 8], rdx
  test eax, eax
  js L29ee0
  mov rdx, qword ptr [rsp + 0x70]
  mov rcx, qword ptr [rsp + 0x68]
  mov dword ptr [rsp + 0x30], eax
  lea rax, [rsp + 0x164]
  mov qword ptr [rsp + 0x28], rbp
  lea r9, [rsp + 0x160]
  lea r8, [rsp + 0x15c]
  mov qword ptr [rsp + 0x20], rax
  call fn_2c70
  movq xmm0, qword ptr [rsp + 0x200]
  movss xmm2, dword ptr [rsp + 0x208]
L29ee0:
  movq xmm6, qword ptr [rbp + 0xb0]
  movss xmm8, dword ptr [rbp + 0x88]
  movups xmm7, xmm6
  shufps xmm6, xmm6, 0xe5
  shufps xmm7, xmm7, 0xe5
  mulps xmm7, xmm0
  mulss xmm6, xmm2
  movups xmm5, xmm7
  movups xmm0, xmm7
  shufps xmm5, xmm5, 0xe5
  mulss xmm0, xmm7
  movups xmm1, xmm5
  mulss xmm1, xmm5
  addss xmm0, xmm1
  movups xmm1, xmm6
  mulss xmm1, xmm6
  addss xmm0, xmm1
  sqrtss xmm0, xmm0
  comiss xmm0, dword ptr [rip + num_430c4]  # 1.5
  ja L2b804
L29f38:
  mov rdx, qword ptr [r12 + 0x48]
  movups xmm0, xmm8
  mov rax, qword ptr [r14]
  mov byte ptr [rsp + 0xc8], 0
  addss xmm0, xmm6
  mov byte ptr [rsp + 0x103], 1
  movq xmm1, qword ptr [rdx]
  addss xmm0, dword ptr [rdx + 8]
  addps xmm1, xmm7
  movss dword ptr [rax + 8], xmm0
  movlps qword ptr [rax], xmm1
  cmp qword ptr [rsp + 0xa0], r15
  jne L29944
  jmp L2a2da
  nop 
L29f80:
  comiss xmm6, xmm0
  ja L29777
  movups xmm6, xmm1
  minss xmm6, xmm0
  jmp L29777
  nop dword ptr [rax]
L29f98:
  mov rcx, rbx
  call __emutls_get_address
  pxor xmm0, xmm0
  xor r8d, r8d
  lea rcx, [rip + fn_34a10]
  movups xmmword ptr [rax], xmm0
  mov rdx, rax
  mov qword ptr [rax + 0x10], 0
  mov byte ptr [rdi], 1
  call __cxa_thread_atexit
  jmp L29850
  .byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00  # nop dword ptr [rax]
L29fd0:
  mov rcx, rsi
  call __emutls_get_address
  pxor xmm0, xmm0
  xor r8d, r8d
  lea rcx, [rip + fn_34690]
  movups xmmword ptr [rax], xmm0
  mov rdx, rax
  mov qword ptr [rax + 0x10], 0
  mov byte ptr [rbx], 1
  call __cxa_thread_atexit
  jmp L29831
  .byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00  # nop dword ptr [rax]
L2a008:
  lea r9, [rbx + rbx*2]
  lea rcx, [rsp + 0x178]
  mov dword ptr [rsp + 0xc0], r10d
  shl r9, 2
  mov dword ptr [rsp + 0xb8], eax
  mov rdx, r9
  add rdx, qword ptr [r12 + 0x48]
  mov qword ptr [rsp + 0x90], r9
  mov r8, qword ptr [rdx]
  movups xmmword ptr [rsp + 0x140], xmm6
  mov qword ptr [rsp + 0x110], r8
  mov edx, dword ptr [rdx + 8]
  lea r8, [rsp + 0x110]
  mov qword ptr [rsp + 0x80], r8
  mov dword ptr [rsp + 0x118], edx
  lea rdx, [rsp + 0x140]
  mov qword ptr [rsp + 0xd8], rdx
  call fn_1d440
  mov rax, qword ptr [rsp + 0x48]
  movq xmm0, qword ptr [rsp + 0x178]
  movq xmm5, qword ptr [rsp + 0x60]
  movss xmm2, dword ptr [rsp + 0x50]
  mov r11, qword ptr [rax]
  mov eax, dword ptr [rsp + 0xb8]
  addps xmm0, xmm5
  mov r9, qword ptr [rsp + 0x90]
  addss xmm2, dword ptr [rsp + 0x180]
  mov r10d, dword ptr [rsp + 0xc0]
  mov r8, qword ptr [rsp + 0x80]
  add r11, r9
  cmp r14d, r10d
  movlps qword ptr [r11], xmm0
  movss dword ptr [r11 + 8], xmm2
  je L2b040
  mov ecx, dword ptr [rbp + 0xb0]
  cmp ecx, r14d
  sete dl
  cmp ecx, r10d
  setg cl
  and dl, cl
  jne L2b480
L2a0f1:
  test edi, edi
  js L29ce8
  movups xmm1, xmmword ptr [r13]
  movups xmm4, xmm6
  xorps xmm4, xmmword ptr [rip + num_43020]  # -0
  movups xmm3, xmm6
  shufps xmm3, xmm6, 0x55
  xorps xmm3, xmmword ptr [rip + num_43020]  # -0
  unpckhps xmm6, xmm6
  xorps xmm6, xmmword ptr [rip + num_43020]  # -0
  mulps xmm7, xmm1
  movups xmm2, xmm1
  movups xmm0, xmm4
  shufps xmm2, xmm1, 0x1b
  shufps xmm0, xmm0, 0
  mulps xmm2, xmm0
  movups xmm5, xmm3
  shufps xmm5, xmm5, 0
  mulps xmm5, xmm1
  movups xmm0, xmm2
  addps xmm0, xmm7
  subps xmm7, xmm2
  movups xmm2, xmm5
  shufps xmm0, xmm7, 0x72
  shufps xmm0, xmm0, 0xd8
  addps xmm2, xmm0
  subps xmm0, xmm5
  shufps xmm2, xmm0, 0x1b
  movups xmm0, xmm6
  shufps xmm0, xmm0, 0
  mulps xmm0, xmm1
  movups xmm5, xmm0
  addps xmm5, xmm2
  subps xmm2, xmm0
  movups xmm1, xmm2
  movups xmm10, xmm5
  movups xmm9, xmm5
  shufps xmm1, xmm2, 0x55
  movups xmm0, xmm1
  shufps xmm9, xmm5, 0xff
  movups xmm7, xmm2
  mulss xmm0, xmm1
  unpckhps xmm7, xmm2
  mulss xmm10, xmm5
  mulss xmm9, xmm9
  mulss xmm7, xmm7
  addss xmm0, xmm10
  addss xmm0, xmm9
  addss xmm0, xmm7
  sqrtss xmm0, xmm0
  comiss xmm0, dword ptr [rip + num_43010]  # 1e-06
  jbe L2af18
  shufps xmm2, xmm5, 0xc9
  shufps xmm0, xmm0, 0
  shufps xmm2, xmm2, 0x78
  divps xmm2, xmm0
L2a1cc:
  mov rax, qword ptr [r12 + 0x30]
  mov dword ptr [rsp + 0x1f0], r14d
  mov byte ptr [rsp + 0x214], dl
  movdqu xmm7, xmmword ptr [rax + rsi]
  lea rax, [rbx + rbx*2]
  mov rbx, qword ptr [r12 + 0x48]
  movups xmmword ptr [rsp + 0x1f4], xmm2
  shl rax, 2
  movups xmmword ptr [rsp + 0x204], xmm7
  add rbx, rax
  test dl, dl
  je L2aef8
  mov rdi, qword ptr [rsp + 0x48]
  movq xmm7, qword ptr [rsp + 0x60]
  unpcklps xmm4, xmm3
  unpcklps xmm6, xmm8
  movlhps xmm4, xmm6
  lea rcx, [rsp + 0x218]
  lea r8, [rsp + 0x110]
  add rax, qword ptr [rdi]
  movss xmm1, dword ptr [rax + 8]
  subss xmm1, dword ptr [rsp + 0x50]
  movq xmm0, qword ptr [rax]
  movups xmmword ptr [rsp + 0x140], xmm4
  movss dword ptr [rsp + 0x1b0], xmm1
  mov eax, dword ptr [rsp + 0x1b0]
  subps xmm0, xmm7
  mov dword ptr [rsp + 0x118], eax
  lea rax, [rsp + 0x140]
  mov rdx, rax
  movlps qword ptr [rsp + 0x1a8], xmm0
  movq qword ptr [rsp + 0x110], xmm0
  call fn_1d440
  mov rdx, qword ptr [rbx]
  mov eax, dword ptr [rbx + 8]
L2a28d:
  mov qword ptr [rsp + 0x224], rdx
  mov rcx, qword ptr [rsp + 0x338]
  add r15, 4
  mov rdx, qword ptr [rsp + 0x68]
  mov dword ptr [rsp + 0x22c], eax
  call fn_6db0
  cmp qword ptr [rsp + 0xa0], r15
  jne L29dd7
L2a2c0:
  cmp byte ptr [rsp + 0x103], 0
  mov r14, qword ptr [rsp + 0x48]
  movzx eax, byte ptr [rbp + 0x8c]
  je L2b0f0
L2a2da:
  cmp byte ptr [rbp + 0x8c], 0
  je L2b0f8
  mov r15d, dword ptr [rsp + 0xd0]
  lea r13, [rbp + 0x140]
  mov r11, r12
  mov r10, rbp
  movss xmm7, dword ptr [rsp + 0x104]
  mov r12, r13
  lea rax, [r15 + r15*2]
  lea r15, [rbp + 0xe0]
  shl rax, 2
  mov qword ptr [rsp + 0x48], rax
  mov rax, qword ptr [rsp + 0x108]
  lea rax, [rax + rax*2]
  lea rdi, [rax*4]
  mov rax, r14
  mov r9, rdi
L2a336:
  mov rdx, qword ptr [r15 + 0x18]
  cmp qword ptr [r15 + 0x20], rdx
  je L2b6c0
  mov rbx, qword ptr [rsp + 0x48]
  movss xmm0, dword ptr [rip + num_4303c]  # 1
  movsxd rdi, dword ptr [r15]
  movsxd rsi, dword ptr [r15 + 4]
  lea rcx, [rdx + rbx]
  subss xmm0, xmm7
  add rdx, r9
  movss xmm11, dword ptr [rip + num_430c8]  # 1e-10
  movss xmm2, dword ptr [rdx]
  movss xmm1, dword ptr [rcx]
  mov r13, rdi
  mov r14, rsi
  movss xmm3, dword ptr [rcx + 4]
  movsxd rbx, dword ptr [r15 + 8]
  mulss xmm2, xmm0
  mulss xmm1, xmm7
  mov rbp, rbx
  mulss xmm3, xmm7
  addss xmm2, xmm1
  movss xmm1, dword ptr [rdx + 4]
  mulss xmm1, xmm0
  mulss xmm0, dword ptr [rdx + 8]
  movups xmm6, xmm2
  mov rdx, qword ptr [rax]
  mulss xmm6, xmm2
  addss xmm1, xmm3
  movss xmm3, dword ptr [rcx + 8]
  lea rcx, [rdi + rdi*2]
  lea rcx, [rdx + rcx*4]
  mulss xmm3, xmm7
  mov r8, qword ptr [rcx]
  mov ecx, dword ptr [rcx + 8]
  movups xmm9, xmm1
  mulss xmm9, xmm1
  mov dword ptr [rsp + 0x1f8], ecx
  lea rcx, [rsi + rsi*2]
  movss xmm12, dword ptr [rsp + 0x1f8]
  lea rcx, [rdx + rcx*4]
  mov qword ptr [rsp + 0x1f0], r8
  movss xmm15, dword ptr [rsp + 0x1f0]
  movss xmm4, dword ptr [rcx]
  movss xmm8, dword ptr [rcx + 8]
  movss xmm14, dword ptr [rsp + 0x1f4]
  addss xmm0, xmm3
  movss xmm3, dword ptr [rcx + 4]
  lea rcx, [rbx + rbx*2]
  lea rdx, [rdx + rcx*4]
  addss xmm6, xmm9
  movss xmm5, dword ptr [rdx]
  mov ecx, dword ptr [rdx + 4]
  movups xmm9, xmm0
  mov edx, dword ptr [rdx + 8]
  mulss xmm9, xmm0
  addss xmm6, xmm9
  comiss xmm11, xmm6
  ja L2b6c0
  movups xmm11, xmm4
  movups xmm10, xmm3
  movups xmm9, xmm8
  subss xmm11, xmm15
  subss xmm10, xmm14
  subss xmm9, xmm12
  movups xmm13, xmm11
  movups xmm6, xmm10
  mulss xmm13, xmm11
  mulss xmm6, xmm10
  addss xmm6, xmm13
  movups xmm13, xmm9
  mulss xmm13, xmm9
  addss xmm6, xmm13
  movss xmm13, dword ptr [rip + num_4307c]  # 0.1
  sqrtss xmm6, xmm6
  comiss xmm13, xmm6
  ja L2b6c0
  movups xmm13, xmm5
  subss xmm13, xmm4
  movd xmm4, ecx
  subss xmm4, xmm3
  movd xmm3, edx
  subss xmm3, xmm8
  movups xmm8, xmm13
  mulss xmm8, xmm13
  movss dword ptr [rsp + 0x70], xmm4
  movss dword ptr [rsp + 0x50], xmm3
  movups xmm3, xmm8
  movups xmm8, xmm4
  mulss xmm8, xmm4
  movss xmm4, dword ptr [rsp + 0x50]
  addss xmm8, xmm3
  movups xmm3, xmm4
  mulss xmm3, xmm4
  movss xmm4, dword ptr [rip + num_4307c]  # 0.1
  addss xmm8, xmm3
  sqrtss xmm8, xmm8
  comiss xmm4, xmm8
  movss dword ptr [rsp + 0x60], xmm8
  ja L2b6c0
  subss xmm5, xmm15
  movd xmm4, ecx
  movd xmm3, edx
  subss xmm4, xmm14
  subss xmm3, xmm12
  movss xmm14, dword ptr [rip + num_4308c]  # 0.05
  movups xmm15, xmm5
  mulss xmm15, xmm5
  movups xmm12, xmm4
  mulss xmm12, xmm4
  movups xmm8, xmm15
  addss xmm8, xmm12
  movups xmm12, xmm3
  mulss xmm12, xmm3
  addss xmm8, xmm12
  sqrtss xmm8, xmm8
  comiss xmm14, xmm8
  ja L2b6c0
  addss xmm2, xmm5
  addss xmm1, xmm4
  addss xmm0, xmm3
  movups xmm15, xmm2
  movups xmm12, xmm1
  mulss xmm15, xmm2
  mulss xmm12, xmm1
  addss xmm12, xmm15
  movups xmm15, xmm0
  mulss xmm15, xmm0
  addss xmm12, xmm15
  sqrtss xmm12, xmm12
  comiss xmm14, xmm12
  ja L2b6c0
  movss xmm14, dword ptr [rsp + 0x60]
  movups xmm15, xmm12
  addss xmm14, xmm6
  mulss xmm14, dword ptr [rip + num_430cc]  # 0.998
  maxss xmm14, xmm8
  comiss xmm12, xmm14
  jbe L2a613
  movups xmm15, xmm14
  divss xmm15, xmm12
  mulss xmm1, xmm15
  mulss xmm2, xmm15
  mulss xmm0, xmm15
  movups xmm12, xmm1
  mulss xmm12, xmm1
  movups xmm15, xmm2
  mulss xmm15, xmm2
  addss xmm12, xmm15
  movups xmm15, xmm0
  mulss xmm15, xmm0
  addss xmm15, xmm12
  movups xmm12, xmm14
  sqrtss xmm15, xmm15
L2a613:
  mulss xmm8, xmm8
  movups xmm14, xmm6
  subss xmm14, dword ptr [rsp + 0x60]
  andps xmm14, xmmword ptr [rip + num_43060]  # nan
  addss xmm14, dword ptr [rip + num_430d0]  # 0.01
  maxss xmm14, xmm12
  movss xmm12, dword ptr [rip + num_4303c]  # 1
  divss xmm12, xmm15
  mulss xmm1, xmm12
  mulss xmm0, xmm12
  mulss xmm2, xmm12
  movups xmm12, xmm10
  movss dword ptr [rsp + 0x80], xmm1
  movups xmm1, xmm11
  movss dword ptr [rsp + 0x90], xmm0
  movups xmm0, xmm10
  mulss xmm1, xmm5
  movups xmm15, xmm2
  mulss xmm0, xmm4
  addss xmm0, xmm1
  movups xmm1, xmm9
  mulss xmm1, xmm3
  addss xmm0, xmm1
  divss xmm0, xmm8
  movups xmm8, xmm11
  mulss xmm5, xmm0
  mulss xmm4, xmm0
  mulss xmm3, xmm0
  subss xmm8, xmm5
  movups xmm5, xmm9
  subss xmm12, xmm4
  subss xmm5, xmm3
  movups xmm2, xmm8
  mulss xmm2, xmm8
  movups xmm0, xmm12
  mulss xmm0, xmm12
  addss xmm0, xmm2
  movups xmm2, xmm5
  mulss xmm2, xmm5
  addss xmm0, xmm2
  movss xmm2, dword ptr [rip + num_430d4]  # 0.015
  sqrtss xmm0, xmm0
  comiss xmm2, xmm0
  jbe L2a7db
  mov qword ptr [rsp + 0xb8], rax
  mov rax, qword ptr [rsp + 0x98]
  mov rdx, rdi
  subss xmm2, xmm0
  shl rdx, 4
  lea rcx, [rsp + 0x1d0]
  movss dword ptr [rsp + 0xa8], xmm5
  lea r8, [rsp + 0x110]
  add rdx, qword ptr [rax]
  lea rax, [rsp + 0x140]
  mov qword ptr [rsp + 0xc0], r9
  movdqu xmm5, xmmword ptr [rdx]
  mov rdx, qword ptr [r15 + 0xc]
  mov qword ptr [rsp + 0x320], r10
  mov qword ptr [rsp + 0xb0], r11
  mov qword ptr [rsp + 0x110], rdx
  mov edx, dword ptr [r15 + 0x14]
  movss dword ptr [rsp + 0xa0], xmm2
  mov dword ptr [rsp + 0x118], edx
  mov rdx, rax
  movups xmmword ptr [rsp + 0x140], xmm5
  call fn_1d440
  mov r9, qword ptr [rsp + 0xc0]
  movss xmm2, dword ptr [rsp + 0xa0]
  mov r10, qword ptr [rsp + 0x320]
  mov rax, qword ptr [rsp + 0xb8]
  movss xmm0, dword ptr [rsp + 0x1d0]
  mov r11, qword ptr [rsp + 0xb0]
  movss xmm5, dword ptr [rsp + 0xa8]
  mulss xmm0, xmm2
  addss xmm8, xmm0
  movss xmm0, dword ptr [rsp + 0x1d4]
  mulss xmm0, xmm2
  mulss xmm2, dword ptr [rsp + 0x1d8]
  addss xmm12, xmm0
  addss xmm5, xmm2
L2a7db:
  movss xmm4, dword ptr [rsp + 0x80]
  movups xmm0, xmm15
  movups xmm3, xmm8
  movss xmm1, dword ptr [rsp + 0x90]
  mulss xmm0, xmm8
  movups xmm2, xmm4
  mulss xmm2, xmm12
  addss xmm2, xmm0
  movups xmm0, xmm1
  mulss xmm0, xmm5
  addss xmm0, xmm2
  movups xmm2, xmm15
  mulss xmm2, xmm0
  mulss xmm4, xmm0
  mulss xmm0, xmm1
  subss xmm3, xmm2
  movups xmm2, xmm4
  movups xmm4, xmm12
  subss xmm4, xmm2
  subss xmm5, xmm0
  movups xmm1, xmm3
  mulss xmm1, xmm3
  movups xmm0, xmm4
  mulss xmm0, xmm4
  addss xmm0, xmm1
  movups xmm1, xmm5
  mulss xmm1, xmm5
  addss xmm0, xmm1
  sqrtss xmm0, xmm0
  movups xmm8, xmm0
  movss xmm0, dword ptr [rip + num_430d8]  # 1e-05
  comiss xmm0, xmm8
  ja L2b6c0
  movss xmm2, dword ptr [rsp + 0x60]
  movups xmm1, xmm2
  mulss xmm1, xmm2
  movups xmm2, xmm6
  mulss xmm2, xmm6
  movups xmm0, xmm2
  subss xmm0, xmm1
  movups xmm1, xmm14
  mulss xmm1, xmm14
  addss xmm0, xmm1
  movups xmm1, xmm14
  addss xmm1, xmm14
  divss xmm0, xmm1
  movups xmm1, xmm0
  mulss xmm1, xmm0
  subss xmm2, xmm1
  pxor xmm1, xmm1
  comiss xmm2, xmm1
  ja L2b9a5
  pxor xmm2, xmm2
L2a8bc:
  divss xmm2, xmm8
  mov rcx, qword ptr [rsp + 0x98]
  mov rdx, rdi
  movss xmm8, dword ptr [rsp + 0x80]
  shl rdx, 4
  mov rcx, qword ptr [rcx]
  mov qword ptr [rsp + 0xb8], rcx
  add rcx, rdx
  mov qword ptr [rsp + 0xc0], rcx
  mulss xmm3, xmm2
  mulss xmm4, xmm2
  mulss xmm2, xmm5
  movss xmm5, dword ptr [rsp + 0x90]
  movups xmm1, xmm3
  movups xmm3, xmm15
  mulss xmm3, xmm0
  mulss xmm15, xmm14
  addss xmm1, xmm3
  movups xmm3, xmm8
  mulss xmm3, xmm0
  mulss xmm0, xmm5
  mulss xmm8, xmm14
  subss xmm15, xmm1
  mulss xmm14, xmm5
  addss xmm3, xmm4
  addss xmm0, xmm2
  movups xmm2, xmm1
  mulss xmm2, xmm1
  movups xmm4, xmm3
  subss xmm8, xmm3
  mulss xmm4, xmm3
  subss xmm14, xmm0
  addss xmm4, xmm2
  movups xmm2, xmm0
  mulss xmm2, xmm0
  addss xmm4, xmm2
  movss xmm2, dword ptr [rip + num_4303c]  # 1
  sqrtss xmm4, xmm4
  divss xmm2, xmm4
  mulss xmm1, xmm2
  mulss xmm3, xmm2
  mulss xmm2, xmm0
  movss xmm0, dword ptr [rip + num_4303c]  # 1
  divss xmm0, xmm6
  movss xmm6, dword ptr [rip + num_430dc]  # -0.999
  movups xmm4, xmm3
  mulss xmm11, xmm0
  mulss xmm10, xmm0
  mulss xmm9, xmm0
  movups xmm0, xmm1
  mulss xmm0, xmm11
  mulss xmm4, xmm10
  addss xmm0, xmm4
  movups xmm4, xmm2
  mulss xmm4, xmm9
  addss xmm0, xmm4
  comiss xmm6, xmm0
  jbe L2ba51
  lea r8, [rsp + 0x140]
  xor edx, edx
  movabs rcx, 0x3f80000000000000
  mov qword ptr [rsp + 0xa0], r8
  lea r8, [rsp + 0x130]
  mov qword ptr [rsp + 0x90], r8
L2a9f7:
  mov qword ptr [rsp + 0xd8], rax
  mov rax, qword ptr [rsp + 0xc0]
  shl rsi, 4
  mov qword ptr [rsp + 0x130], rdx
  mov rdx, qword ptr [rsp + 0x90]
  mov qword ptr [rsp + 0x138], rcx
  mov rcx, qword ptr [rsp + 0xa0]
  movdqu xmm5, xmmword ptr [rax]
  lea rax, [rsp + 0x120]
  mov qword ptr [rsp + 0xe0], r9
  mov r8, rax
  mov qword ptr [rsp + 0x320], r10
  mov qword ptr [rsp + 0xd0], r11
  movups xmmword ptr [rsp + 0x80], xmm5
  movups xmmword ptr [rsp + 0x120], xmm5
  mov qword ptr [rsp + 0x80], rax
  call fn_1d3c0
  mov rdx, qword ptr [rsp + 0x90]
  movdqu xmm5, xmmword ptr [rsp + 0x140]
  mov rcx, qword ptr [rsp + 0xa0]
  movups xmmword ptr [rsp + 0x130], xmm5
  call fn_1d700
  movups xmm0, xmm15
  movups xmm1, xmm8
  xor edx, edx
  mulss xmm1, xmm8
  movss xmm5, dword ptr [rsp + 0x70]
  mov rax, qword ptr [rsp + 0x140]
  movabs rcx, 0x3f80000000000000
  mulss xmm0, xmm15
  mov r11, qword ptr [rsp + 0xd0]
  mov r10, qword ptr [rsp + 0x320]
  mov qword ptr [rsp + 0xa8], rax
  mov rax, qword ptr [rsp + 0x148]
  mov r9, qword ptr [rsp + 0xe0]
  mov qword ptr [rsp + 0xb0], rax
  mov rax, qword ptr [rsp + 0xb8]
  addss xmm0, xmm1
  movups xmm1, xmm14
  add rax, rsi
  mulss xmm1, xmm14
  mov qword ptr [rsp + 0xc8], rax
  mov rax, qword ptr [rsp + 0xd8]
  addss xmm0, xmm1
  movss xmm1, dword ptr [rip + num_4303c]  # 1
  sqrtss xmm0, xmm0
  divss xmm1, xmm0
  movss xmm0, dword ptr [rip + num_4303c]  # 1
  divss xmm0, dword ptr [rsp + 0x60]
  mulss xmm13, xmm0
  mulss xmm5, xmm0
  mulss xmm0, dword ptr [rsp + 0x50]
  mulss xmm15, xmm1
  mulss xmm8, xmm1
  mulss xmm1, xmm14
  movups xmm4, xmm15
  mulss xmm4, xmm13
  movups xmm2, xmm8
  mulss xmm2, xmm5
  addss xmm4, xmm2
  movups xmm2, xmm1
  mulss xmm2, xmm0
  addss xmm4, xmm2
  comiss xmm6, xmm4
  jbe L2b9ae
L2ab82:
  mov qword ptr [rsp + 0xd0], rax
  mov rax, qword ptr [rsp + 0xc8]
  shl rbx, 4
  mov rsi, qword ptr [rsp + 0xa0]
  mov qword ptr [rsp + 0x130], rdx
  mov qword ptr [rsp + 0x138], rcx
  mov r8, qword ptr [rsp + 0x80]
  movdqu xmm6, xmmword ptr [rax]
  mov rcx, rsi
  mov rdx, qword ptr [rsp + 0x90]
  mov qword ptr [rsp + 0xd8], r9
  mov qword ptr [rsp + 0x320], r10
  mov qword ptr [rsp + 0x70], r11
  movups xmmword ptr [rsp + 0x50], xmm6
  movups xmmword ptr [rsp + 0x120], xmm6
  call fn_1d3c0
  mov rdx, qword ptr [rsp + 0x90]
  mov rcx, rsi
  movdqu xmm6, xmmword ptr [rsp + 0x140]
  mov qword ptr [rsp + 0xa0], rsi
  movups xmmword ptr [rsp + 0x130], xmm6
  call fn_1d700
  mov r10, qword ptr [rsp + 0x320]
  mov rax, qword ptr [rsp + 0xb8]
  mov rsi, qword ptr [rsp + 0x338]
  mov rdx, qword ptr [rsp + 0x140]
  mov r8, qword ptr [r10 + 8]
  mov rcx, qword ptr [rsp + 0x148]
  mov rsi, qword ptr [rsi + 8]
  mov r11, qword ptr [rsp + 0x70]
  mov r8, qword ptr [r8 + 0x18]
  mov r9, qword ptr [rsp + 0xd8]
  movsxd r8, dword ptr [r8 + rdi*4]
  shl r8, 4
  add r8, rax
  add rax, rbx
  mov qword ptr [rsp + 0x60], rax
  mov rax, qword ptr [rsp + 0x338]
  mov rdi, qword ptr [r8]
  mov r8, qword ptr [r8 + 8]
  mov rbx, qword ptr [rax]
  mov rax, qword ptr [rsp + 0xd0]
  cmp rbx, rsi
  je L2b690
  movq xmm5, rdx
  movss xmm0, dword ptr [rip + num_43020]  # -0
  movd xmm6, edx
  movd xmm9, dword ptr [rsp + 0xa8]
  shufps xmm5, xmm5, 0x55
  movd xmm1, ecx
  movdqu xmm2, xmm5
  xorps xmm6, xmm0
  xorps xmm2, xmm0
  xorps xmm1, xmm0
  movq xmm5, rcx
  mov qword ptr [rsp + 0x50], rcx
  unpcklps xmm6, xmm2
  shufps xmm5, xmm5, 0x55
  unpcklps xmm1, xmm5
  movq xmm5, qword ptr [rsp + 0xa8]
  movlhps xmm6, xmm1
  xorps xmm9, xmm0
  movd xmm1, dword ptr [rsp + 0xb0]
  movd xmm8, edi
  shufps xmm5, xmm5, 0x55
  movdqu xmm2, xmm5
  movq xmm5, qword ptr [rsp + 0xb0]
  shr rdi, 0x20
  xorps xmm2, xmm0
  xorps xmm1, xmm0
  xorps xmm8, xmm0
  mov qword ptr [rsp + 0xd8], r15
  unpcklps xmm9, xmm2
  shufps xmm5, xmm5, 0x55
  unpcklps xmm1, xmm5
  movd xmm2, r8d
  movlhps xmm9, xmm1
  shr r8, 0x20
  movd xmm1, edi
  mov qword ptr [rsp + 0xe0], r12
  xorps xmm1, xmm0
  movd xmm5, r8d
  xorps xmm0, xmm2
  mov r12, rsi
  unpcklps xmm0, xmm5
  unpcklps xmm8, xmm1
  mov esi, r13d
  mov rdi, rdx
  mov r13, rbx
  mov qword ptr [rsp + 0xb8], r11
  movlhps xmm8, xmm0
  mov r15, qword ptr [rsp + 0x90]
  mov qword ptr [rsp + 0xf0], r9
  mov rbx, qword ptr [rsp + 0xa0]
  jmp L2ad9e
  nop dword ptr [rax]
L2ad80:
  cmp r14d, edx
  je L2b95f
  cmp ebp, edx
  je L2b982
L2ad91:
  add r13, 0x40
  cmp r13, r12
  je L2b658
L2ad9e:
  mov edx, dword ptr [r13]
  cmp esi, edx
  jne L2ad80
  mov rax, qword ptr [rsp + 0xa8]
  movups xmmword ptr [rsp + 0x130], xmm8
  mov qword ptr [rsp + 0x120], rax
  mov rax, qword ptr [rsp + 0xb0]
  mov qword ptr [rsp + 0x128], rax
L2adcf:
  mov r8, qword ptr [rsp + 0x80]
  mov rdx, r15
  mov rcx, rbx
  call fn_1d3c0
  mov rdx, r15
  mov rcx, rbx
  movdqu xmm5, xmmword ptr [rsp + 0x140]
  movups xmmword ptr [rsp + 0x130], xmm5
  call fn_1d700
  movdqu xmm5, xmmword ptr [rsp + 0x140]
  movups xmmword ptr [r13 + 4], xmm5
  jmp L2ad91
  .byte 0x66,0x90  # nop 
L2ae10:
  mov rdx, qword ptr [r12 + 0x30]
  movups xmm1, xmm6
  movups xmm0, xmm7
  shufps xmm1, xmm6, 0
  movups xmm2, xmmword ptr [rdx + rsi]
  mulps xmm0, xmm2
  movups xmm3, xmm2
  shufps xmm3, xmm2, 0x1b
  mulps xmm3, xmm1
  movups xmm1, xmm3
  addps xmm1, xmm0
  subps xmm0, xmm3
  movups xmm3, xmm6
  shufps xmm3, xmm6, 0x55
  mulps xmm3, xmm2
  shufps xmm1, xmm0, 0x72
  shufps xmm1, xmm1, 0xd8
  movups xmm0, xmm3
  addps xmm0, xmm1
  subps xmm1, xmm3
  shufps xmm0, xmm1, 0x1b
  movups xmm1, xmm6
  shufps xmm1, xmm6, 0xaa
  mulps xmm1, xmm2
  movups xmm3, xmm1
  addps xmm3, xmm0
  subps xmm0, xmm1
  movups xmm2, xmm0
  movups xmm9, xmm3
  movups xmm5, xmm3
  shufps xmm2, xmm0, 0x55
  movups xmm1, xmm2
  shufps xmm5, xmm3, 0xff
  movups xmm4, xmm0
  mulss xmm1, xmm2
  unpckhps xmm4, xmm0
  mulss xmm9, xmm3
  mulss xmm5, xmm5
  mulss xmm4, xmm4
  addss xmm1, xmm9
  addss xmm1, xmm5
  addss xmm1, xmm4
  sqrtss xmm1, xmm1
  comiss xmm1, dword ptr [rip + num_43010]  # 1e-06
  jbe L2af28
  shufps xmm0, xmm3, 0xc9
  shufps xmm1, xmm1, 0
  shufps xmm0, xmm0, 0x78
  mov qword ptr [rsp + 0xa8], 0
  divps xmm0, xmm1
  movups xmm14, xmmword ptr [rip + num_43030]  # 0
  mov dword ptr [rsp + 0xb0], 0
  jmp L29cad
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L2aee8:
  movups xmm0, xmmword ptr [rip + num_43030]  # 0
  jmp L29cad
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L2aef8:
  mov rdx, qword ptr [rbx]
  mov eax, dword ptr [rbx + 8]
  mov qword ptr [rsp + 0x218], rdx
  mov dword ptr [rsp + 0x220], eax
  jmp L2a28d
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L2af18:
  movups xmm2, xmmword ptr [rip + num_43030]  # 0
  jmp L2a1cc
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L2af28:
  movups xmm14, xmmword ptr [rip + num_43030]  # 0
  mov qword ptr [rsp + 0xa8], 0
  mov dword ptr [rsp + 0xb0], 0
  movups xmm0, xmm14
  jmp L29cad
L2af50:
  xor eax, eax
  mov edx, 0x3f800000
  lea rdi, [rsp + 0x140]
  mov qword ptr [rsp + 0x130], rax
  lea r8, [rsp + 0x120]
  mov rcx, rdi
  mov qword ptr [rsp + 0x138], rdx
  movdqu xmm6, xmmword ptr [r13]
  lea rdx, [rsp + 0x130]
  movups xmmword ptr [rsp + 0x120], xmm6
  call fn_1d3c0
  lea rcx, [rsp + 0x1f4]
  mov rdx, rdi
  call fn_1d700
  movdqu xmm6, xmmword ptr [rsi]
  movq xmm0, qword ptr [rsp + 0x168]
  mov byte ptr [rsp + 0x214], 1
  movups xmmword ptr [rsp + 0x204], xmm6
  movq xmm6, qword ptr [rip + num_43018]  # -0
  xorps xmm0, xmm6
  movlps qword ptr [rsp + 0x218], xmm0
  movss xmm0, dword ptr [rsp + 0x170]
  movss dword ptr [rsp + 0x220], xmm0
  jmp L29d95
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L2aff0:
  mov rcx, qword ptr [rsp + 0x48]
  lea rdx, [rbx + rbx*2]
  mov rcx, qword ptr [rcx]
  lea rdx, [rcx + rdx*4]
  mov rcx, qword ptr [rdx]
  movss xmm5, dword ptr [rdx + 8]
  mov qword ptr [rsp + 0xf8], rcx
  movss dword ptr [rsp + 0xf0], xmm5
L2b019:
  test eax, eax
  jns L2b025
  movups xmm14, xmmword ptr [rip + num_43030]  # 0
L2b025:
  movups xmmword ptr [rsp + 0xe0], xmm14
  mov edx, 1
  jmp L2a0f1
  .byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop dword ptr [rax + rax]
L2b040:
  cmp byte ptr [rsp + 0x103], 0
  jne L2b468
  movq xmm4, qword ptr [rbp + 0xb0]
  movss xmm3, dword ptr [rbp + 0x88]
  movq xmm1, qword ptr [rsp + 0xa8]
  movups xmm5, xmm4
  shufps xmm4, xmm4, 0xe5
  mulss xmm4, dword ptr [rsp + 0xb0]
  shufps xmm5, xmm5, 0xe5
  mulps xmm5, xmm1
  movups xmm1, xmm5
  shufps xmm1, xmm1, 0xe5
  movups xmm9, xmm1
  movups xmm1, xmm5
  mulss xmm9, xmm9
  mulss xmm1, xmm5
  addss xmm1, xmm9
  movups xmm9, xmm4
  mulss xmm9, xmm4
  addss xmm1, xmm9
  sqrtss xmm1, xmm1
  comiss xmm1, dword ptr [rip + num_430c4]  # 1.5
  ja L2b6e0
L2b0b9:
  addss xmm3, xmm4
  addps xmm0, xmm5
  movups xmm4, xmm3
  movlps qword ptr [rsp + 0xf8], xmm0
  addss xmm4, xmm2
  movlps qword ptr [r11], xmm0
  movss dword ptr [rsp + 0xf0], xmm4
  movss dword ptr [r11 + 8], xmm4
  jmp L2b019
L2b0e7:
  movzx eax, byte ptr [rbp + 0x8c]
  .byte 0x66,0x90  # nop 
L2b0f0:
  test al, al
  jne L2b183
L2b0f8:
  lea rcx, [rbp + 0x140]
  mov rdx, r14
  call fn_25e0
  lea rax, [rbp + 0x158]
  cmp qword ptr [rsp + 0x98], rax
  je L2b183
  mov rax, qword ptr [rsp + 0x98]
  mov rcx, qword ptr [rbp + 0x158]
  mov rdi, qword ptr [rax + 8]
  mov rbx, qword ptr [rax]
  mov rax, qword ptr [rbp + 0x168]
  mov rsi, rdi
  sub rsi, rbx
  sub rax, rcx
  cmp rax, rsi
  jb L2b8f0
  mov r9, qword ptr [rbp + 0x160]
  mov r8, r9
  sub r8, rcx
  cmp r8, rsi
  jb L2b85b
  cmp rsi, 0x10
  jle L2b8c0
  mov r8, rsi
  mov rdx, rbx
  call memmove
  add rsi, qword ptr [rbp + 0x158]
  mov rcx, rsi
L2b17c:
  mov qword ptr [rbp + 0x160], rcx
L2b183:
  mov rbx, qword ptr [rbp + 0xc0]
  mov rsi, qword ptr [rbp + 0xc8]
  cmp rsi, rbx
  je L2b22c
  mov rdi, qword ptr [rsp + 0x338]
  mov rbp, qword ptr [rsp + 0x68]
  .byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr [rax + rax]
L2b1b0:
  movsxd rax, dword ptr [rbx]
  movdqu xmm6, xmmword ptr [rbx + 4]
  mov rcx, rdi
  add rbx, 0x14
  mov byte ptr [rsp + 0x214], 0
  mov rdx, rax
  mov dword ptr [rsp + 0x1f0], eax
  shl rdx, 4
  add rdx, qword ptr [r12 + 0x30]
  movups xmmword ptr [rsp + 0x1f4], xmm6
  movdqu xmm7, xmmword ptr [rdx]
  lea rdx, [rax + rax*2]
  mov rax, qword ptr [r12 + 0x48]
  lea rax, [rax + rdx*4]
  movups xmmword ptr [rsp + 0x204], xmm7
  mov rdx, qword ptr [rax]
  mov eax, dword ptr [rax + 8]
  mov qword ptr [rsp + 0x218], rdx
  mov qword ptr [rsp + 0x224], rdx
  mov rdx, rbp
  mov dword ptr [rsp + 0x220], eax
  mov dword ptr [rsp + 0x22c], eax
  call fn_6db0
  cmp rsi, rbx
  jne L2b1b0
L2b22c:
  movups xmm6, xmmword ptr [rsp + 0x230]
  movups xmm7, xmmword ptr [rsp + 0x240]
  movups xmm8, xmmword ptr [rsp + 0x250]
  movups xmm9, xmmword ptr [rsp + 0x260]
  movups xmm10, xmmword ptr [rsp + 0x270]
  movups xmm11, xmmword ptr [rsp + 0x280]
  movups xmm12, xmmword ptr [rsp + 0x290]
  movups xmm13, xmmword ptr [rsp + 0x2a0]
  movups xmm14, xmmword ptr [rsp + 0x2b0]
  movups xmm15, xmmword ptr [rsp + 0x2c0]
  add rsp, 0x2d8
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  pop r15
  ret 
  .byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop dword ptr [rax + rax]
L2b2a0:
  mov rbx, qword ptr [rbp + 0x28]
  mov r13, qword ptr [rbp + 0x30]
  cmp rbx, r13
  .byte 0x0f,0x84; .long L2b22c-.-4  # je L2b22c
  lea rax, [rsp + 0x160]
  movss xmm6, dword ptr [rip + num_430c0]  # 3
  lea rdi, [rsp + 0x1d0]
  mov qword ptr [rsp + 0x50], rax
  lea rax, [rsp + 0x15c]
  lea rsi, [rsp + 0x164]
  mov qword ptr [rsp + 0x48], rax
  lea rax, [rsp + 0x1f0]
  mov qword ptr [rsp + 0x68], rax
  jmp L2b3b3
  nop dword ptr [rax]
L2b2f8:
  cmp dword ptr [rbp + 0xac], r14d
  je L2b3f3
  mov rcx, r14
  shl rcx, 5
  add rdx, rcx
  xor ecx, ecx
  cmp qword ptr [rdx + 8], 0xf
  je L2b438
L2b31c:
  mov rdx, r14
  mov r8, qword ptr [r12 + 0x48]
  lea rax, [r14 + r14*2]
  add rbx, 4
  movdqu xmm7, xmmword ptr [rsp + 0x1d0]
  shl rdx, 4
  add rdx, qword ptr [r12 + 0x30]
  mov byte ptr [rsp + 0x214], cl
  lea rax, [r8 + rax*4]
  mov rcx, qword ptr [rsp + 0x338]
  mov dword ptr [rsp + 0x1f0], r15d
  movups xmmword ptr [rsp + 0x1f4], xmm7
  movdqu xmm7, xmmword ptr [rdx]
  mov rdx, qword ptr [rsp + 0x1e0]
  mov qword ptr [rsp + 0x218], rdx
  mov edx, dword ptr [rsp + 0x1e8]
  movups xmmword ptr [rsp + 0x204], xmm7
  mov dword ptr [rsp + 0x220], edx
  mov rdx, qword ptr [rax]
  mov eax, dword ptr [rax + 8]
  mov qword ptr [rsp + 0x224], rdx
  mov rdx, qword ptr [rsp + 0x68]
  mov dword ptr [rsp + 0x22c], eax
  call fn_6db0
  cmp r13, rbx
  je L2b22c
L2b3b3:
  movsxd r14, dword ptr [rbx]
  mov rdx, qword ptr [rbp + 0x10]
  mov rcx, rdi
  mov r9, qword ptr [rsp + 0x50]
  mov r8, qword ptr [rsp + 0x48]
  mov edx, dword ptr [rdx + r14*4]
  mov qword ptr [rsp + 0x28], rbp
  mov r15, r14
  mov qword ptr [rsp + 0x20], rsi
  mov dword ptr [rsp + 0x30], edx
  mov rdx, qword ptr [rsp + 0x70]
  call fn_2c70
  mov rdx, qword ptr [r12]
  test r14d, r14d
  jne L2b2f8
L2b3f3:
  movss xmm0, dword ptr [rsp + 0x1e0]
  movss xmm2, dword ptr [rsp + 0x1e4]
  movss xmm1, dword ptr [rsp + 0x1e8]
  mulss xmm0, xmm0
  mulss xmm2, xmm2
  mulss xmm1, xmm1
  addss xmm0, xmm2
  addss xmm0, xmm1
  sqrtss xmm0, xmm0
  comiss xmm6, xmm0
  seta cl
  jmp L2b31c
  .byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00  # nop dword ptr [rax]
L2b438:
  movabs rax, 0x6970735f6c656b73
  mov rdx, qword ptr [rdx]
  cmp qword ptr [rdx], rax
  je L2b630
  xor ecx, ecx
  jmp L2b31c
  nop dword ptr [rax]
L2b458:
  mov edx, dword ptr [rsp + 0xd0]
  jmp L297a0
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L2b468:
  movlps qword ptr [rsp + 0xf8], xmm0
  movss dword ptr [rsp + 0xf0], xmm2
  jmp L2b019
  .byte 0x66,0x90  # nop 
L2b480:
  cmp byte ptr [rsp + 0x103], 0
  mov qword ptr [rsp + 0x90], r11
  jne L2b555
  mov rdx, qword ptr [rbp + 0x90]
  movsxd rcx, r10d
  movdqu xmm5, xmmword ptr [rsp + 0xe0]
  mov dword ptr [rsp + 0x80], eax
  lea rcx, [rcx + rcx*2]
  lea rcx, [rdx + rcx*4]
  add rdx, r9
  movss xmm1, dword ptr [rdx + 8]
  subss xmm1, dword ptr [rcx + 8]
  movq xmm0, qword ptr [rdx]
  movq xmm2, qword ptr [rcx]
  lea rcx, [rsp + 0x198]
  movups xmmword ptr [rsp + 0x140], xmm5
  movss dword ptr [rsp + 0x190], xmm1
  mov edx, dword ptr [rsp + 0x190]
  subps xmm0, xmm2
  mov dword ptr [rsp + 0x118], edx
  mov rdx, qword ptr [rsp + 0xd8]
  movlps qword ptr [rsp + 0x188], xmm0
  movq qword ptr [rsp + 0x110], xmm0
  call fn_1d440
  mov r11, qword ptr [rsp + 0x90]
  movq xmm0, qword ptr [rsp + 0x198]
  movss xmm1, dword ptr [rsp + 0xf0]
  mov eax, dword ptr [rsp + 0x80]
  movq xmm5, qword ptr [rsp + 0xf8]
  addss xmm1, dword ptr [rsp + 0x1a0]
  addps xmm0, xmm5
  movss dword ptr [r11 + 8], xmm1
  movlps qword ptr [r11], xmm0
L2b555:
  test eax, eax
  js L2b580
L2b559:
  mov edx, 1
  jmp L2a0f1
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L2b568:
  test eax, eax
  jns L29ce8
  lea rax, [rsp + 0x140]
  mov qword ptr [rsp + 0xd8], rax
L2b580:
  mov rax, qword ptr [rbp + 0x40]
  mov rcx, qword ptr [rsp + 0xd8]
  lea rdx, [rsp + 0x130]
  lea r8, [rsp + 0x120]
  movdqu xmm5, xmmword ptr [rsp + 0xe0]
  mov qword ptr [rsp + 0x80], rdx
  movups xmmword ptr [rsp + 0x130], xmm5
  movdqu xmm5, xmmword ptr [rax + rsi]
  movups xmmword ptr [rsp + 0x120], xmm5
  call fn_1d3c0
  mov rdx, qword ptr [rsp + 0x80]
  movdqu xmm5, xmmword ptr [rsp + 0x140]
  mov rcx, qword ptr [rsp + 0xd8]
  movups xmmword ptr [rsp + 0x130], xmm5
  call fn_1d700
  movdqu xmm5, xmmword ptr [rsp + 0x140]
  movups xmmword ptr [r13], xmm5
  jmp L2b559
L2b600:
  cmp rax, r15
  je L2b0e7
  mov rdi, qword ptr [rbp + 0x10]
  mov r13, qword ptr [r13]
  mov byte ptr [rsp + 0xc8], 1
  mov byte ptr [rsp + 0x103], 0
  jmp L29944
  .byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr cs:[rax + rax]
L2b630:
  movabs rcx, 0x746f6f725f656e69
  cmp qword ptr [rdx + 7], rcx
  je L2b3f3
  xor ecx, ecx
  jmp L2b31c
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L2b650:
  movups xmm0, xmm6
  jmp L29745
L2b658:
  mov r11, qword ptr [rsp + 0xb8]
  mov rax, qword ptr [rsp + 0xd0]
  mov rdx, rdi
  mov r15, qword ptr [rsp + 0xd8]
  mov r12, qword ptr [rsp + 0xe0]
  mov r10, qword ptr [rsp + 0x320]
  mov r9, qword ptr [rsp + 0xf0]
  mov rcx, qword ptr [rsp + 0x50]
L2b690:
  mov rdi, qword ptr [rsp + 0xc0]
  mov rbx, qword ptr [rsp + 0xa8]
  mov qword ptr [rdi], rbx
  mov rbx, qword ptr [rsp + 0xb0]
  mov qword ptr [rdi + 8], rbx
  mov rdi, qword ptr [rsp + 0xc8]
  mov qword ptr [rdi], rdx
  mov qword ptr [rdi + 8], rcx
  .byte 0x66,0x90  # nop 
L2b6c0:
  add r15, 0x30
  cmp r15, r12
  jne L2a336
  mov r12, r11
  mov rbp, r10
  jmp L2b183
  .byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop dword ptr [rax + rax]
L2b6e0:
  movss xmm9, dword ptr [rip + num_430c4]  # 1.5
  divss xmm9, xmm1
  mulss xmm4, xmm9
  movups xmm1, xmm9
  shufps xmm1, xmm1, 0xe0
  mulps xmm5, xmm1
  jmp L2b0b9
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L2b708:
  mov r13, qword ptr [rbp + 0x40]
  mov rbx, qword ptr [rbp + 0x58]
  mov dword ptr [rsp + 0x30], eax
  lea rax, [rsp + 0x164]
  mov rdx, qword ptr [rsp + 0x70]
  mov rcx, qword ptr [rsp + 0x68]
  mov qword ptr [rsp + 0x20], rax
  lea r9, [rsp + 0x160]
  mov qword ptr [rsp + 0x28], rbp
  lea r8, [rsp + 0x15c]
  mov qword ptr [rsp + 0x80], r10
  call fn_2c70
  lea rax, [rsp + 0x140]
  movdqu xmm6, xmmword ptr [rsp + 0x1f0]
  lea r8, [rsp + 0x120]
  mov rcx, rax
  mov qword ptr [rsp + 0x48], rax
  movups xmmword ptr [rsp + 0x130], xmm6
  movdqu xmm6, xmmword ptr [rbx]
  lea rbx, [rsp + 0x130]
  mov rdx, rbx
  mov qword ptr [rsp + 0x60], r8
  movups xmmword ptr [rsp + 0x120], xmm6
  call fn_1d3c0
  mov r8, qword ptr [rsp + 0x60]
  mov rdx, rbx
  movdqu xmm6, xmmword ptr [rsp + 0x140]
  movups xmmword ptr [rsp + 0x130], xmm6
  movdqu xmm6, xmmword ptr [r13]
  mov r13, qword ptr [rsp + 0x48]
  mov rcx, r13
  movups xmmword ptr [rsp + 0x120], xmm6
  call fn_1d3c0
  mov rdx, rbx
  mov rcx, r13
  movdqu xmm6, xmmword ptr [rsp + 0x140]
  movups xmmword ptr [rsp + 0x130], xmm6
  call fn_1d700
  mov rax, qword ptr [rsp + 0x140]
  mov rdx, qword ptr [rsp + 0x148]
  mov r10, qword ptr [rsp + 0x80]
  jmp L29e77
L2b804:
  lea rcx, [rsp + 0x110]
  movss dword ptr [rsp + 0x1c0], xmm6
  mov eax, dword ptr [rsp + 0x1c0]
  movlps qword ptr [rsp + 0x1b8], xmm7
  movq qword ptr [rsp + 0x110], xmm7
  mov dword ptr [rsp + 0x118], eax
  call fn_1d390
  movups xmm1, xmm0
  movss xmm0, dword ptr [rip + num_430c4]  # 1.5
  divss xmm0, xmm1
  mulss xmm6, xmm0
  movups xmm1, xmm0
  shufps xmm1, xmm1, 0xe0
  mulps xmm7, xmm1
  jmp L29f38
L2b85b:
  cmp r8, 0x10
  jle L2b8d1
  mov rdx, rbx
  call memmove
  mov rax, qword ptr [rsp + 0x98]
  mov r9, qword ptr [rbp + 0x160]
  mov rcx, qword ptr [rbp + 0x158]
  mov r8, r9
  mov rdi, qword ptr [rax + 8]
  mov rbx, qword ptr [rax]
  sub r8, rcx
L2b88c:
  lea rdx, [rbx + r8]
  add rcx, rsi
  cmp rdi, rdx
  je L2b17c
  sub rdi, rdx
  xor eax, eax
  mov r8, rdi
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L2b8a8:
  movdqu xmm6, xmmword ptr [rdx + rax]
  movups xmmword ptr [r9 + rax], xmm6
  add rax, 0x10
  cmp rax, r8
  jne L2b8a8
  jmp L2b17c
L2b8c0:
  jne L2b8c9
  movdqu xmm6, xmmword ptr [rbx]
  movups xmmword ptr [rcx], xmm6
L2b8c9:
  add rcx, rsi
  jmp L2b17c
L2b8d1:
  jne L2b88c
  movdqu xmm6, xmmword ptr [rbx]
  movups xmmword ptr [rcx], xmm6
  jmp L2b88c
L2b8dc:
  call fmodf
  jmp L29777
  .byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr cs:[rax + rax]
L2b8f0:
  movabs rax, 0x7ffffffffffffff0
  cmp rax, rsi
  jb L2bb19
  mov rcx, rsi
  call _Znwy
  xor edx, edx
  mov r13, rax
  cmp rdi, rbx
  je L2b92c
  nop dword ptr [rax]
L2b918:
  movdqu xmm6, xmmword ptr [rbx + rdx]
  movups xmmword ptr [r13 + rdx], xmm6
  add rdx, 0x10
  cmp rdx, rsi
  jne L2b918
L2b92c:
  mov rcx, qword ptr [rbp + 0x158]
  test rcx, rcx
  je L2b947
  mov rdx, qword ptr [rbp + 0x168]
  sub rdx, rcx
  call _ZdlPvy
L2b947:
  lea rcx, [r13 + rsi]
  mov qword ptr [rbp + 0x158], r13
  mov qword ptr [rbp + 0x168], rcx
  jmp L2b17c
L2b95f:
  mov rax, qword ptr [rsp + 0x50]
  mov qword ptr [rsp + 0x120], rdi
  movups xmmword ptr [rsp + 0x130], xmm9
  mov qword ptr [rsp + 0x128], rax
  jmp L2adcf
L2b982:
  mov rax, qword ptr [rsp + 0x60]
  movups xmmword ptr [rsp + 0x130], xmm6
  movdqu xmm5, xmmword ptr [rax]
  movups xmmword ptr [rsp + 0x70], xmm5
  movups xmmword ptr [rsp + 0x120], xmm5
  jmp L2adcf
L2b9a5:
  sqrtss xmm2, xmm2
  jmp L2a8bc
L2b9ae:
  movups xmm2, xmm1
  movups xmm3, xmm8
  addss xmm4, dword ptr [rip + num_4303c]  # 1
  mov rdx, qword ptr [rsp + 0x90]
  mulss xmm3, xmm0
  mov rcx, qword ptr [rsp + 0xa0]
  mov qword ptr [rsp + 0x70], r9
  mulss xmm2, xmm5
  mov qword ptr [rsp + 0x60], rax
  mulss xmm0, xmm15
  mov qword ptr [rsp + 0x50], r11
  mulss xmm15, xmm5
  subss xmm2, xmm3
  movups xmm3, xmm1
  movups xmm1, xmm8
  mulss xmm3, xmm13
  mulss xmm1, xmm13
  subss xmm0, xmm3
  subss xmm1, xmm15
  unpcklps xmm2, xmm0
  unpcklps xmm1, xmm4
  movups xmm0, xmm2
  movlhps xmm0, xmm1
  movups xmmword ptr [rsp + 0x130], xmm0
  call fn_1d700
  mov r9, qword ptr [rsp + 0x70]
  mov rdx, qword ptr [rsp + 0x140]
  mov rcx, qword ptr [rsp + 0x148]
  mov r10, qword ptr [rsp + 0x320]
  mov rax, qword ptr [rsp + 0x60]
  mov r11, qword ptr [rsp + 0x50]
  jmp L2ab82
L2ba51:
  movups xmm5, xmm2
  movups xmm4, xmm3
  addss xmm0, dword ptr [rip + num_4303c]  # 1
  mov qword ptr [rsp + 0xa8], rax
  mulss xmm4, xmm9
  lea rax, [rsp + 0x130]
  lea rcx, [rsp + 0x140]
  mov qword ptr [rsp + 0xb0], r9
  mulss xmm9, xmm1
  mov rdx, rax
  mov qword ptr [rsp + 0x320], r10
  mulss xmm2, xmm11
  mov qword ptr [rsp + 0x80], r11
  mulss xmm1, xmm10
  mov qword ptr [rsp + 0xa0], rcx
  mulss xmm5, xmm10
  mov qword ptr [rsp + 0x90], rax
  mulss xmm3, xmm11
  subss xmm9, xmm2
  subss xmm5, xmm4
  subss xmm3, xmm1
  unpcklps xmm5, xmm9
  unpcklps xmm3, xmm0
  movlhps xmm5, xmm3
  movups xmmword ptr [rsp + 0x130], xmm5
  call fn_1d700
  mov rdx, qword ptr [rsp + 0x140]
  mov rcx, qword ptr [rsp + 0x148]
  mov r9, qword ptr [rsp + 0xb0]
  mov r10, qword ptr [rsp + 0x320]
  mov rax, qword ptr [rsp + 0xa8]
  mov r11, qword ptr [rsp + 0x80]
  jmp L2a9f7
L2bb19:
  call _ZSt28__throw_bad_array_new_lengthv
  nop 

  .section ".text$_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_releaseEv","x"
  .linkonce discard
  .p2align 4

# ---- _ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_releaseEv  (133 bytes)
  .globl _ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_releaseEv
_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_releaseEv:
  push rbx
  sub rsp, 0x20
  movabs rax, 0x100000001
  mov rbx, rcx
  lea rcx, [rcx + 8]
  mov rdx, qword ptr [rbx + 8]
  cmp rdx, rax
  je L33e00
  mov rax, qword ptr [rip + .refptr._CRT_MT]
  mov eax, dword ptr [rax]
  test eax, eax
  jne L33df0
  mov eax, dword ptr [rbx + 8]
  lea edx, [rax - 1]
  mov dword ptr [rbx + 8], edx
L33de5:
  cmp eax, 1
  je L33e28
  add rsp, 0x20
  pop rbx
  ret 
L33df0:
  mov eax, 0xffffffff
  lock xadd dword ptr [rcx], eax
  jmp L33de5
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L33e00:
  mov rax, qword ptr [rbx]
  mov rcx, rbx
  mov qword ptr [rbx + 8], 0
  call qword ptr [rax + 0x10]
  mov rax, qword ptr [rbx]
  mov rcx, rbx
  mov rax, qword ptr [rax + 0x18]
  add rsp, 0x20
  pop rbx
  .byte 0x48,0xff,0xe0  # jmp rax
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L33e28:
  mov rcx, rbx
  add rsp, 0x20
  pop rbx
  jmp _ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv

  .section ".text$_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv","x"
  .linkonce discard
  .p2align 4

# ---- _ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv  (84 bytes)
  .globl _ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv:
  push rbx
  sub rsp, 0x20
  mov rax, qword ptr [rcx]
  mov rbx, rcx
  call qword ptr [rax + 0x10]
  mov rax, qword ptr [rip + .refptr._CRT_MT]
  mov eax, dword ptr [rax]
  test eax, eax
  jne L33e88
  mov eax, dword ptr [rbx + 0xc]
  lea edx, [rax - 1]
  mov dword ptr [rbx + 0xc], edx
L33e64:
  cmp eax, 1
  je L33e70
  add rsp, 0x20
  pop rbx
  ret 
  nop 
L33e70:
  mov rax, qword ptr [rbx]
  mov rcx, rbx
  mov rax, qword ptr [rax + 0x18]
  add rsp, 0x20
  pop rbx
  .byte 0x48,0xff,0xe0  # jmp rax
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L33e88:
  mov eax, 0xffffffff
  lock xadd dword ptr [rbx + 0xc], eax
  jmp L33e64

  .section ".text$_ZNSt23_Sp_counted_ptr_inplaceIN4ewan4ClipESaIvELN9__gnu_cxx12_Lock_policyE2EE!340d0","x"
  .linkonce discard
  .p2align 4

# ---- ClipPtr_delete  (10 bytes)
ClipPtr_delete:
  mov edx, 0x88
  jmp _ZdlPvy

  .section ".text$_ZNSt23_Sp_counted_ptr_inplaceIN4ewan4ClipESaIvELN9__gnu_cxx12_Lock_policyE2EE!340e0","x"
  .linkonce discard
  .p2align 4

# ---- ClipPtr_dispose  (168 bytes)
ClipPtr_dispose:
  push rdi
  push rsi
  push rbx
  sub rsp, 0x20
  mov rsi, rcx
  mov rcx, qword ptr [rcx + 0x70]
  test rcx, rcx
  je L34102
  mov rdx, qword ptr [rsi + 0x80]
  sub rdx, rcx
  call _ZdlPvy
L34102:
  mov rcx, qword ptr [rsi + 0x58]
  test rcx, rcx
  je L34117
  mov rdx, qword ptr [rsi + 0x68]
  sub rdx, rcx
  call _ZdlPvy
L34117:
  mov rdi, qword ptr [rsi + 0x48]
  mov rbx, qword ptr [rsi + 0x40]
  cmp rdi, rbx
  je L3414e
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L34128:
  mov rcx, qword ptr [rbx]
  lea rax, [rbx + 0x10]
  cmp rcx, rax
  je L34141
  mov rax, qword ptr [rbx + 0x10]
  lea rdx, [rax + 1]
  call _ZdlPvy
L34141:
  add rbx, 0x20
  cmp rdi, rbx
  jne L34128
  mov rbx, qword ptr [rsi + 0x40]
L3414e:
  test rbx, rbx
  je L34162
  mov rdx, qword ptr [rsi + 0x50]
  mov rcx, rbx
  sub rdx, rbx
  call _ZdlPvy
L34162:
  mov rcx, qword ptr [rsi + 0x28]
  test rcx, rcx
  je L34180
  mov rdx, qword ptr [rsi + 0x38]
  sub rdx, rcx
  add rsp, 0x20
  pop rbx
  pop rsi
  pop rdi
  jmp _ZdlPvy
  .byte 0x66,0x90  # nop 
L34180:
  add rsp, 0x20
  pop rbx
  pop rsi
  pop rdi
  ret 

  .section ".text$_ZNSt23_Sp_counted_ptr_inplaceIN4ewan4ClipESaIvELN9__gnu_cxx12_Lock_policyE2EE!34190","x"
  .linkonce discard
  .p2align 4

# ---- ClipPtr_get_deleter  (59 bytes)
ClipPtr_get_deleter:
  push rbx
  sub rsp, 0x20
  mov rax, rdx
  lea rdx, [rip + _ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag]
  lea rbx, [rcx + 0x10]
  cmp rax, rdx
  je L341c2
  lea rdx, [rip + _ZTISt19_Sp_make_shared_tag]
  mov rcx, rax
  call _ZNKSt9type_infoeqERKS_
  test al, al
  mov eax, 0
  cmove rbx, rax
L341c2:
  mov rax, rbx
  add rsp, 0x20
  pop rbx
  ret 

  .section ".text$_ZNSt23_Sp_counted_ptr_inplaceIN4ewan4ClipESaIvELN9__gnu_cxx12_Lock_policyE2EE!341d0","x"
  .linkonce discard
  .p2align 4

# ---- ClipPtr_destroy  (10 bytes)
ClipPtr_destroy:
  mov edx, 0x88
  jmp _ZdlPvy

  .section ".text$_ZNSt23_Sp_counted_ptr_inplaceIN4ewan4ClipESaIvELN9__gnu_cxx12_Lock_policyE2EE!341e0","x"
  .linkonce discard
  .p2align 4

# ---- ClipPtr_dtor  (1 bytes)
ClipPtr_dtor:
  ret 

  .section ".text$_ZNSt6vector!34230","x"
  .linkonce discard
  .p2align 4

# ---- fn_34230  (346 bytes)
fn_34230:
  push rdi
  push rsi
  push rbx
  sub rsp, 0x20
  mov rax, qword ptr [rcx]
  mov rdi, rcx
  mov rcx, qword ptr [rcx + 0x10]
  mov rsi, r8
  sub rcx, rax
  sar rcx, 4
  cmp rcx, rdx
  jb L342f8
  mov r8, qword ptr [rdi + 8]
  mov rcx, r8
  sub rcx, rax
  sar rcx, 4
  cmp rcx, rdx
  jae L342b8
  cmp rax, r8
  je L34281
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L34270:
  movdqu xmm0, xmmword ptr [rsi]
  add rax, 0x10
  movups xmmword ptr [rax - 0x10], xmm0
  cmp r8, rax
  jne L34270
L34281:
  sub rdx, rcx
  mov rax, r8
  mov rcx, rdx
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L34290:
  movdqu xmm1, xmmword ptr [rsi]
  add rax, 0x10
  movups xmmword ptr [rax - 0x10], xmm1
  sub rcx, 1
  jne L34290
  shl rdx, 4
  add r8, rdx
  mov qword ptr [rdi + 8], r8
L342ad:
  add rsp, 0x20
  pop rbx
  pop rsi
  pop rdi
  ret 
  nop dword ptr [rax]
L342b8:
  test rdx, rdx
  je L342e4
  shl rdx, 4
  add rdx, rax
  cmp rax, rdx
  je L342e1
  .byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00  # nop dword ptr [rax]
L342d0:
  movdqu xmm2, xmmword ptr [rsi]
  add rax, 0x10
  movups xmmword ptr [rax - 0x10], xmm2
  cmp rdx, rax
  jne L342d0
L342e1:
  mov rax, rdx
L342e4:
  cmp r8, rax
  je L342ad
  mov qword ptr [rdi + 8], rax
  add rsp, 0x20
  pop rbx
  pop rsi
  pop rdi
  ret 
  nop dword ptr [rax]
L342f8:
  mov rax, rdx
  shr rax, 0x3b
  jne L3437d
  mov rbx, rdx
  shl rbx, 4
  mov rcx, rbx
  call _Znwy
  mov r8, qword ptr [rsi]
  mov r9, qword ptr [rsi + 8]
  lea rdx, [rax + rbx]
  and ebx, 0x10
  mov rcx, rax
  je L34338
  lea rcx, [rax + 0x10]
  mov qword ptr [rax], r8
  mov qword ptr [rax + 8], r9
  cmp rcx, rdx
  je L34350
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L34338:
  mov qword ptr [rcx], r8
  add rcx, 0x20
  mov qword ptr [rcx - 0x18], r9
  mov qword ptr [rcx - 0x10], r8
  mov qword ptr [rcx - 8], r9
  cmp rcx, rdx
  jne L34338
L34350:
  mov r8, qword ptr [rdi]
  mov rdx, qword ptr [rdi + 0x10]
  mov qword ptr [rdi], rax
  mov qword ptr [rdi + 8], rcx
  mov qword ptr [rdi + 0x10], rcx
  test r8, r8
  je L342ad
  sub rdx, r8
  mov rcx, r8
  add rsp, 0x20
  pop rbx
  pop rsi
  pop rdi
  jmp _ZdlPvy
L3437d:
  lea rcx, [rip + str_420d8]  # 'cannot create std::vector larger than max_size()'
  call _ZSt20__throw_length_errorPKc
  nop 

  .section ".text$_ZNSt6vector!34390","x"
  .linkonce discard
  .p2align 4

# ---- fn_34390  (376 bytes)
fn_34390:
  push r15
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x28
  mov rdi, rcx
  mov rsi, rdx
  test rdx, rdx
  je L343fc
  mov rbx, qword ptr [rcx + 8]
  mov rax, qword ptr [rcx + 0x10]
  mov r13, qword ptr [rcx]
  sub rax, rbx
  sar rax, 4
  cmp rax, rdx
  jb L34410
  shl rsi, 4
  movups xmm0, xmmword ptr [rip + num_43030]  # 0
  mov rax, rbx
  lea rdx, [rbx + rsi]
  and esi, 0x10
  je L343e8
  add rax, 0x10
  movups xmmword ptr [rbx], xmm0
  cmp rdx, rax
  je L343f8
  nop dword ptr [rax]
L343e8:
  movups xmmword ptr [rax], xmm0
  add rax, 0x20
  movups xmmword ptr [rax - 0x10], xmm0
  cmp rdx, rax
  jne L343e8
L343f8:
  mov qword ptr [rdi + 8], rdx
L343fc:
  add rsp, 0x28
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  pop r15
  ret 
  nop dword ptr [rax]
L34410:
  movabs rdx, 0x7ffffffffffffff
  mov r12, rbx
  sub r12, r13
  mov rax, r12
  sar rax, 4
  sub rdx, rax
  cmp rdx, rsi
  jb L344fb
  movabs rbp, 0x7ffffffffffffff
  lea r15, [rsi + rax]
  cmp r15, rbp
  cmovbe rbp, r15
  cmp rax, rsi
  jb L34462
  lea rbp, [rax + rax]
  movabs rax, 0x7ffffffffffffff
  cmp rbp, rax
  cmova rbp, rax
L34462:
  shl rbp, 4
  mov rcx, rbp
  shl rsi, 4
  call _Znwy
  movups xmm0, xmmword ptr [rip + num_43030]  # 0
  mov r14, rax
  lea rax, [rax + r12]
  lea rdx, [rsi + rax]
  and esi, 0x10
  je L34498
  movups xmmword ptr [rax], xmm0
  add rax, 0x10
  cmp rax, rdx
  je L344a8
  nop dword ptr [rax]
L34498:
  movups xmmword ptr [rax], xmm0
  add rax, 0x20
  movups xmmword ptr [rax - 0x10], xmm0
  cmp rax, rdx
  jne L34498
L344a8:
  mov rdx, r14
  mov rax, r13
  cmp r13, rbx
  je L344cd
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L344b8:
  movdqu xmm1, xmmword ptr [rax]
  add rax, 0x10
  add rdx, 0x10
  movups xmmword ptr [rdx - 0x10], xmm1
  cmp rbx, rax
  jne L344b8
L344cd:
  test r13, r13
  je L344e1
  mov rdx, qword ptr [rdi + 0x10]
  mov rcx, r13
  sub rdx, r13
  call _ZdlPvy
L344e1:
  shl r15, 4
  mov qword ptr [rdi], r14
  add r15, r14
  add r14, rbp
  mov qword ptr [rdi + 8], r15
  mov qword ptr [rdi + 0x10], r14
  jmp L343fc
L344fb:
  lea rcx, [rip + str_42461]  # 'vector::_M_default_append'
  call _ZSt20__throw_length_errorPKc
  nop 

  .section ".text$_ZNSt6vector!34510","x"
  .linkonce discard
  .p2align 4

# ---- fn_34510  (375 bytes)
fn_34510:
  push r15
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x28
  mov r13, qword ptr [rcx + 8]
  mov rdi, qword ptr [rcx]
  mov rax, r13
  sub rax, rdi
  mov r12, rdx
  sar rax, 4
  mov rbp, rcx
  mov rbx, r8
  movabs rdx, 0x7ffffffffffffff
  cmp rax, rdx
  je L3467a
  mov r15, r12
  sub r15, rdi
  cmp rdi, r13
  je L34640
  lea rdx, [rax + rax]
  cmp rdx, rax
  jb L34608
  test rdx, rdx
  jne L34660
  movdqu xmm2, xmmword ptr [r8]
  xor esi, esi
  xor r14d, r14d
  mov ebx, 0x10
  movups xmmword ptr [r15], xmm2
  cmp r12, rdi
  je L345be
L3458a:
  mov rcx, r12
  mov rax, r14
  mov rdx, rdi
  sub rcx, rdi
  add rcx, r14
  .byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00  # nop dword ptr [rax]
L345a0:
  movdqu xmm0, xmmword ptr [rdx]
  add rax, 0x10
  add rdx, 0x10
  movups xmmword ptr [rax - 0x10], xmm0
  cmp rax, rcx
  jne L345a0
  lea rbx, [rax + 0x10]
L345b9:
  cmp r12, r13
  je L345d2
L345be:
  sub r13, r12
  mov rcx, rbx
  mov rdx, r12
  mov r8, r13
  add rbx, r13
  call memcpy
L345d2:
  test rdi, rdi
  je L345e6
  mov rdx, qword ptr [rbp + 0x10]
  mov rcx, rdi
  sub rdx, rdi
  call _ZdlPvy
L345e6:
  mov qword ptr [rbp], r14
  mov qword ptr [rbp + 8], rbx
  mov qword ptr [rbp + 0x10], rsi
  add rsp, 0x28
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  pop r15
  ret 
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L34608:
  movabs rsi, 0x7ffffffffffffff0
L34612:
  mov rcx, rsi
  call _Znwy
  movdqu xmm1, xmmword ptr [rbx]
  mov r14, rax
  add rsi, rax
  lea rbx, [rax + 0x10]
  movups xmmword ptr [rax + r15], xmm1
  cmp r12, rdi
  jne L3458a
  jmp L345b9
  .byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop dword ptr [rax + rax]
L34640:
  add rax, 1
  jb L34608
  movabs rdx, 0x7ffffffffffffff
  cmp rax, rdx
  mov rsi, rdx
  cmovbe rsi, rax
  shl rsi, 4
  jmp L34612
L34660:
  movabs rax, 0x7ffffffffffffff
  cmp rdx, rax
  cmova rdx, rax
  mov rsi, rdx
  shl rsi, 4
  jmp L34612
L3467a:
  lea rcx, [rip + str_42447]  # 'vector::_M_realloc_insert'
  call _ZSt20__throw_length_errorPKc
  nop 

  .section ".text$_ZNSt6vector!34690","x"
  .linkonce discard
  .p2align 4

# ---- fn_34690  (33 bytes)
fn_34690:
  mov rax, qword ptr [rcx]
  test rax, rax
  je L346b0
  mov rdx, qword ptr [rcx + 0x10]
  mov rcx, rax
  sub rdx, rax
  jmp _ZdlPvy
  .byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr [rax + rax]
L346b0:
  ret 

  .section ".text$_ZNSt6vector!346c0","x"
  .linkonce discard
  .p2align 4

# ---- fn_346c0  (370 bytes)
fn_346c0:
  push rdi
  push rsi
  push rbx
  sub rsp, 0x20
  movabs r10, 0xaaaaaaaaaaaaaaab
  mov rax, qword ptr [rcx]
  mov rsi, rcx
  mov rcx, qword ptr [rcx + 0x10]
  mov rbx, r8
  sub rcx, rax
  sar rcx, 2
  imul rcx, r10
  cmp rcx, rdx
  jb L347b0
  mov r8, qword ptr [rsi + 8]
  mov r9, r8
  sub r9, rax
  sar r9, 2
  imul r9, r10
  cmp r9, rdx
  jae L34760
  cmp rax, r8
  je L34726
  .byte 0x66,0x90  # nop 
L34710:
  mov rcx, qword ptr [rbx]
  add rax, 0xc
  mov qword ptr [rax - 0xc], rcx
  mov ecx, dword ptr [rbx + 8]
  mov dword ptr [rax - 4], ecx
  cmp r8, rax
  jne L34710
L34726:
  sub rdx, r9
  mov rax, r8
  mov r10, rdx
  nop 
L34730:
  mov rcx, qword ptr [rbx]
  add rax, 0xc
  mov qword ptr [rax - 0xc], rcx
  mov ecx, dword ptr [rbx + 8]
  mov dword ptr [rax - 4], ecx
  sub rdx, 1
  jne L34730
  lea rax, [r10 + r10*2]
  lea rax, [r8 + rax*4]
  mov qword ptr [rsi + 8], rax
L34753:
  add rsp, 0x20
  pop rbx
  pop rsi
  pop rdi
  ret 
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L34760:
  test rdx, rdx
  je L34799
  lea r10, [rdx + rdx*2]
  shl r10, 2
  lea r9, [rax + r10]
  cmp rax, r9
  je L34799
  mov rdx, rax
  .byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00  # nop dword ptr [rax]
L34780:
  mov rcx, qword ptr [rbx]
  add rdx, 0xc
  mov qword ptr [rdx - 0xc], rcx
  mov ecx, dword ptr [rbx + 8]
  mov dword ptr [rdx - 4], ecx
  cmp r9, rdx
  jne L34780
  add rax, r10
L34799:
  cmp r8, rax
  je L34753
  mov qword ptr [rsi + 8], rax
  add rsp, 0x20
  pop rbx
  pop rsi
  pop rdi
  ret 
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L347b0:
  movabs rax, 0xaaaaaaaaaaaaaaa
  cmp rax, rdx
  jb L34825
  lea rdx, [rdx + rdx*2]
  lea rdi, [rdx*4]
  mov rcx, rdi
  call _Znwy
  mov r9, qword ptr [rbx]
  mov r8d, dword ptr [rbx + 8]
  lea rdx, [rax + rdi]
  mov rcx, rax
  .byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00  # nop dword ptr [rax]
L347e8:
  mov qword ptr [rcx], r9
  add rcx, 0xc
  mov dword ptr [rcx - 4], r8d
  cmp rcx, rdx
  jne L347e8
  mov r8, qword ptr [rsi]
  mov rdx, qword ptr [rsi + 0x10]
  mov qword ptr [rsi], rax
  mov qword ptr [rsi + 8], rcx
  mov qword ptr [rsi + 0x10], rcx
  test r8, r8
  je L34753
  sub rdx, r8
  mov rcx, r8
  add rsp, 0x20
  pop rbx
  pop rsi
  pop rdi
  jmp _ZdlPvy
L34825:
  lea rcx, [rip + str_420d8]  # 'cannot create std::vector larger than max_size()'
  call _ZSt20__throw_length_errorPKc
  nop 

  .section ".text$_ZNSt6vector!34840","x"
  .linkonce discard
  .p2align 4

# ---- fn_34840  (375 bytes)
fn_34840:
  push r15
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x28
  mov rbp, rcx
  mov rdi, rdx
  test rdx, rdx
  je L348ab
  mov rbx, qword ptr [rcx + 8]
  mov rax, qword ptr [rcx + 0x10]
  movabs rdx, 0xaaaaaaaaaaaaaaab
  mov r13, qword ptr [rcx]
  sub rax, rbx
  sar rax, 2
  imul rax, rdx
  cmp rax, rdi
  jb L348c0
  lea rax, [rdi + rdi*2]
  lea rax, [rbx + rax*4]
  .byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop dword ptr [rax + rax]
L34890:
  mov qword ptr [rbx], 0
  add rbx, 0xc
  mov dword ptr [rbx - 4], 0
  cmp rbx, rax
  jne L34890
  mov qword ptr [rbp + 8], rbx
L348ab:
  add rsp, 0x28
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  pop r15
  ret 
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L348c0:
  mov rsi, rbx
  sub rsi, r13
  mov rax, rsi
  sar rax, 2
  imul rdx, rax
  movabs rax, 0xaaaaaaaaaaaaaaa
  sub rax, rdx
  cmp rax, rdi
  jb L349aa
  movabs rax, 0xaaaaaaaaaaaaaaa
  lea r14, [rdi + rdx]
  cmp r14, rax
  cmovbe rax, r14
  cmp rdx, rdi
  jb L34916
  lea rax, [rdx + rdx]
  movabs rdx, 0xaaaaaaaaaaaaaaa
  cmp rax, rdx
  cmova rax, rdx
L34916:
  lea r12, [rax + rax*2]
  shl r12, 2
  mov rcx, r12
  call _Znwy
  lea rdx, [rdi + rdi*2]
  mov r15, rax
  lea rax, [rax + rsi]
  lea rdx, [rax + rdx*4]
  nop dword ptr [rax]
L34938:
  mov qword ptr [rax], 0
  add rax, 0xc
  mov dword ptr [rax - 4], 0
  cmp rax, rdx
  jne L34938
  mov rdx, r15
  mov rax, r13
  cmp r13, rbx
  je L3497a
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L34960:
  mov rcx, qword ptr [rax]
  add rax, 0xc
  add rdx, 0xc
  mov qword ptr [rdx - 0xc], rcx
  mov ecx, dword ptr [rax - 4]
  mov dword ptr [rdx - 4], ecx
  cmp rbx, rax
  jne L34960
L3497a:
  test r13, r13
  je L3498e
  mov rdx, qword ptr [rbp + 0x10]
  mov rcx, r13
  sub rdx, r13
  call _ZdlPvy
L3498e:
  lea rax, [r14 + r14*2]
  mov qword ptr [rbp], r15
  lea rax, [r15 + rax*4]
  add r15, r12
  mov qword ptr [rbp + 8], rax
  mov qword ptr [rbp + 0x10], r15
  jmp L348ab
L349aa:
  lea rcx, [rip + str_42461]  # 'vector::_M_default_append'
  call _ZSt20__throw_length_errorPKc
  nop 

  .section ".text$_ZNSt6vector!349c0","x"
  .linkonce discard
  .p2align 4

# ---- fn_349c0  (72 bytes)
fn_349c0:
  movabs r10, 0xaaaaaaaaaaaaaaab
  mov r8, qword ptr [rcx + 8]
  mov r9, qword ptr [rcx]
  mov rax, r8
  sub rax, r9
  sar rax, 2
  imul rax, r10
  cmp rax, rdx
  jb L34a00
  cmp rdx, rax
  jae L349fa
  lea rax, [rdx + rdx*2]
  lea rax, [r9 + rax*4]
  cmp rax, r8
  je L349fa
  mov qword ptr [rcx + 8], rax
L349fa:
  ret 
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L34a00:
  sub rdx, rax
  jmp fn_34840

  .section ".text$_ZNSt6vector!34a10","x"
  .linkonce discard
  .p2align 4

# ---- fn_34a10  (33 bytes)
fn_34a10:
  mov rax, qword ptr [rcx]
  test rax, rax
  je L34a30
  mov rdx, qword ptr [rcx + 0x10]
  mov rcx, rax
  sub rdx, rax
  jmp _ZdlPvy
  .byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr [rax + rax]
L34a30:
  ret 

  .section ".text$_ZNSt6vector!34a40","x"
  .linkonce discard
  .p2align 4

# ---- fn_34a40  (418 bytes)
fn_34a40:
  push r15
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x28
  mov rbp, rcx
  mov rdi, rdx
  test rdx, rdx
  je L34ab9
  mov rbx, qword ptr [rcx + 8]
  mov rax, qword ptr [rcx + 0x10]
  movabs rdx, 0x6db6db6db6db6db7
  mov r13, qword ptr [rcx]
  sub rax, rbx
  sar rax, 2
  imul rax, rdx
  cmp rax, rdi
  jb L34ad0
  lea rax, [rdi*8]
  movss xmm1, dword ptr [rip + num_4303c]  # 1
  pxor xmm0, xmm0
  sub rax, rdi
  lea rax, [rbx + rax*4]
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L34aa0:
  movups xmmword ptr [rbx], xmm0
  add rbx, 0x1c
  movups xmmword ptr [rbx - 0x10], xmm0
  movss dword ptr [rbx - 0x10], xmm1
  cmp rbx, rax
  jne L34aa0
  mov qword ptr [rbp + 8], rbx
L34ab9:
  add rsp, 0x28
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  pop r15
  ret 
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L34ad0:
  mov rsi, rbx
  sub rsi, r13
  mov rax, rsi
  sar rax, 2
  imul rdx, rax
  movabs rax, 0x492492492492492
  sub rax, rdx
  cmp rax, rdi
  jb L34bd5
  movabs rax, 0x492492492492492
  lea r15, [rdi + rdx]
  cmp r15, rax
  cmovbe rax, r15
  cmp rdx, rdi
  jb L34b26
  lea rax, [rdx + rdx]
  movabs rdx, 0x492492492492492
  cmp rax, rdx
  cmova rax, rdx
L34b26:
  lea r12, [rax*8]
  sub r12, rax
  shl r12, 2
  mov rcx, r12
  call _Znwy
  lea rdx, [rdi*8]
  pxor xmm0, xmm0
  movss xmm1, dword ptr [rip + num_4303c]  # 1
  mov r14, rax
  sub rdx, rdi
  lea rax, [rax + rsi]
  lea rdx, [rax + rdx*4]
  nop 
L34b60:
  movups xmmword ptr [rax], xmm0
  add rax, 0x1c
  movups xmmword ptr [rax - 0x10], xmm0
  movss dword ptr [rax - 0x10], xmm1
  cmp rax, rdx
  jne L34b60
  mov rdx, r14
  mov rax, r13
  cmp r13, rbx
  je L34b9e
L34b80:
  movdqu xmm2, xmmword ptr [rax]
  movdqu xmm3, xmmword ptr [rax + 0xc]
  add rax, 0x1c
  add rdx, 0x1c
  movups xmmword ptr [rdx - 0x1c], xmm2
  movups xmmword ptr [rdx - 0x10], xmm3
  cmp rbx, rax
  jne L34b80
L34b9e:
  test r13, r13
  je L34bb2
  mov rdx, qword ptr [rbp + 0x10]
  mov rcx, r13
  sub rdx, r13
  call _ZdlPvy
L34bb2:
  lea rax, [r15*8]
  mov qword ptr [rbp], r14
  sub rax, r15
  lea rax, [r14 + rax*4]
  add r14, r12
  mov qword ptr [rbp + 8], rax
  mov qword ptr [rbp + 0x10], r14
  jmp L34ab9
L34bd5:
  lea rcx, [rip + str_42461]  # 'vector::_M_default_append'
  call _ZSt20__throw_length_errorPKc
  nop 

  .section ".text$_ZNSt6vector!34bf0","x"
  .linkonce discard
  .p2align 4

# ---- fn_34bf0  (466 bytes)
fn_34bf0:
  push r15
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x28
  mov r13, qword ptr [rcx + 8]
  mov rdi, qword ptr [rcx]
  mov rax, r13
  sub rax, rdi
  mov r12, rdx
  sar rax, 6
  mov rbp, rcx
  mov rbx, r8
  movabs rdx, 0x1ffffffffffffff
  cmp rax, rdx
  je L34db5
  mov r15, r12
  sub r15, rdi
  cmp rdi, r13
  je L34d78
  lea rdx, [rax + rax]
  cmp rdx, rax
  jb L34d20
  test rdx, rdx
  jne L34d98
  movdqu xmm4, xmmword ptr [r8]
  movdqu xmm5, xmmword ptr [r8 + 0x10]
  xor esi, esi
  xor r14d, r14d
  mov ebx, 0x40
  movups xmmword ptr [r15], xmm4
  movdqu xmm4, xmmword ptr [r8 + 0x20]
  movups xmmword ptr [r15 + 0x10], xmm5
  movdqu xmm5, xmmword ptr [r8 + 0x30]
  movups xmmword ptr [r15 + 0x20], xmm4
  movups xmmword ptr [r15 + 0x30], xmm5
  cmp r12, rdi
  je L34cd9
L34c8b:
  mov rcx, r12
  mov rax, r14
  mov rdx, rdi
  sub rcx, rdi
  add rcx, r14
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L34ca0:
  movdqu xmm0, xmmword ptr [rdx]
  movdqu xmm1, xmmword ptr [rdx + 0x10]
  add rax, 0x40
  add rdx, 0x40
  movdqu xmm2, xmmword ptr [rdx - 0x20]
  movdqu xmm3, xmmword ptr [rdx - 0x10]
  movups xmmword ptr [rax - 0x40], xmm0
  movups xmmword ptr [rax - 0x30], xmm1
  movups xmmword ptr [rax - 0x20], xmm2
  movups xmmword ptr [rax - 0x10], xmm3
  cmp rax, rcx
  jne L34ca0
  lea rbx, [rax + 0x40]
L34cd4:
  cmp r12, r13
  je L34ced
L34cd9:
  sub r13, r12
  mov rcx, rbx
  mov rdx, r12
  mov r8, r13
  add rbx, r13
  call memcpy
L34ced:
  test rdi, rdi
  je L34d01
  mov rdx, qword ptr [rbp + 0x10]
  mov rcx, rdi
  sub rdx, rdi
  call _ZdlPvy
L34d01:
  mov qword ptr [rbp], r14
  mov qword ptr [rbp + 8], rbx
  mov qword ptr [rbp + 0x10], rsi
  add rsp, 0x28
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  pop r15
  ret 
  .byte 0x66,0x90  # nop 
L34d20:
  movabs rsi, 0x7fffffffffffffc0
L34d2a:
  mov rcx, rsi
  call _Znwy
  movdqu xmm4, xmmword ptr [rbx]
  movdqu xmm5, xmmword ptr [rbx + 0x10]
  mov r14, rax
  add rsi, rax
  movups xmmword ptr [rax + r15], xmm4
  movdqu xmm4, xmmword ptr [rbx + 0x20]
  movups xmmword ptr [rax + r15 + 0x10], xmm5
  movdqu xmm5, xmmword ptr [rbx + 0x30]
  lea rbx, [rax + 0x40]
  movups xmmword ptr [rax + r15 + 0x20], xmm4
  movups xmmword ptr [rax + r15 + 0x30], xmm5
  cmp r12, rdi
  jne L34c8b
  jmp L34cd4
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L34d78:
  add rax, 1
  jb L34d20
  movabs rdx, 0x1ffffffffffffff
  cmp rax, rdx
  mov rsi, rdx
  cmovbe rsi, rax
  shl rsi, 6
  jmp L34d2a
L34d98:
  movabs rax, 0x1ffffffffffffff
  cmp rdx, rax
  cmova rdx, rax
  mov rsi, rdx
  shl rsi, 6
  jmp L34d2a
L34db5:
  lea rcx, [rip + str_42447]  # 'vector::_M_realloc_insert'
  call _ZSt20__throw_length_errorPKc
  nop 

  .section ".text$_ZNSt6vector!34dd0","x"
  .linkonce discard
  .p2align 4

# ---- fn_34dd0  (33 bytes)
fn_34dd0:
  mov rax, qword ptr [rcx]
  test rax, rax
  je L34df0
  mov rdx, qword ptr [rcx + 0x10]
  mov rcx, rax
  sub rdx, rax
  jmp _ZdlPvy
  .byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr [rax + rax]
L34df0:
  ret 

  .section ".text$_ZNSt6vector!34e00","x"
  .linkonce discard
  .p2align 4

# ---- fn_34e00  (564 bytes)
fn_34e00:
  push r15
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x28
  mov rbp, rcx
  mov rsi, rdx
  test rdx, rdx
  je L34e61
  mov rbx, qword ptr [rcx + 8]
  mov rax, qword ptr [rcx + 0x10]
  mov r13, qword ptr [rcx]
  sub rax, rbx
  sar rax, 5
  cmp rax, rdx
  jb L34e78
  shl rsi, 5
  add rsi, rbx
  .byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00  # nop dword ptr [rax]
L34e40:
  lea rax, [rbx + 0x10]
  mov qword ptr [rbx + 8], 0
  add rbx, 0x20
  mov qword ptr [rbx - 0x20], rax
  mov byte ptr [rbx - 0x10], 0
  cmp rbx, rsi
  jne L34e40
  mov qword ptr [rbp + 8], rbx
L34e61:
  add rsp, 0x28
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  pop r15
  ret 
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L34e78:
  movabs rdx, 0x3ffffffffffffff
  mov rdi, rbx
  sub rdi, r13
  mov rax, rdi
  sar rax, 5
  sub rdx, rax
  cmp rdx, rsi
  jb L35027
  movabs r12, 0x3ffffffffffffff
  lea r14, [rsi + rax]
  cmp r14, r12
  cmovbe r12, r14
  cmp rax, rsi
  jb L34eca
  lea r12, [rax + rax]
  movabs rax, 0x3ffffffffffffff
  cmp r12, rax
  cmova r12, rax
L34eca:
  shl r12, 5
  mov rcx, r12
  shl rsi, 5
  call _Znwy
  mov r15, rax
  lea rax, [rax + rdi]
  add rsi, rax
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L34ee8:
  lea rdx, [rax + 0x10]
  mov qword ptr [rax + 8], 0
  add rax, 0x20
  mov qword ptr [rax - 0x20], rdx
  mov byte ptr [rax - 0x10], 0
  cmp rax, rsi
  jne L34ee8
  lea r8, [r13 + 0x10]
  lea r10, [rbx + 0x10]
  mov r9, r15
  cmp r13, rbx
  jne L34f3b
  jmp L34f80
  .byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr [rax + rax]
L34f20:
  mov qword ptr [r9], rax
  mov rax, qword ptr [r8]
  mov qword ptr [r9 + 0x10], rax
L34f2a:
  add r8, 0x20
  mov qword ptr [r9 + 8], rcx
  add r9, 0x20
  cmp r10, r8
  je L34f80
L34f3b:
  lea rdx, [r9 + 0x10]
  mov rcx, qword ptr [r8 - 8]
  mov qword ptr [r9], rdx
  mov rax, qword ptr [r8 - 0x10]
  cmp r8, rax
  jne L34f20
  lea rax, [rcx + 1]
  cmp eax, 8
  jae L34fb0
  test al, 4
  jne L3500e
  test eax, eax
  je L34f2a
  movzx ecx, byte ptr [r8]
  mov byte ptr [rdx], cl
  test al, 2
  .byte 0x0f,0x85; .long L34ff8-.-4  # jne L34ff8
L34f72:
  mov rcx, qword ptr [r8 - 8]
  jmp L34f2a
  .byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop dword ptr [rax + rax]
L34f80:
  test r13, r13
  je L34f94
  mov rdx, qword ptr [rbp + 0x10]
  mov rcx, r13
  sub rdx, r13
  call _ZdlPvy
L34f94:
  shl r14, 5
  mov qword ptr [rbp], r15
  add r14, r15
  add r15, r12
  mov qword ptr [rbp + 8], r14
  mov qword ptr [rbp + 0x10], r15
  jmp L34e61
  nop 
L34fb0:
  mov rcx, qword ptr [r8]
  mov qword ptr [rdx], rcx
  mov ecx, eax
  mov r11, qword ptr [r8 + rcx - 8]
  mov qword ptr [rdx + rcx - 8], r11
  lea rcx, [r9 + 0x18]
  mov r11, r8
  and rcx, 0xfffffffffffffff8
  sub rdx, rcx
  add eax, edx
  sub r11, rdx
  and eax, 0xfffffff8
  cmp eax, 8
  jb L34f72
  and eax, 0xfffffff8
  xor edx, edx
L34fe2:
  mov ebx, edx
  add edx, 8
  mov rsi, qword ptr [r11 + rbx]
  mov qword ptr [rcx + rbx], rsi
  cmp edx, eax
  jb L34fe2
  .byte 0xe9; .long L34f72-.-4  # jmp L34f72
L34ff8:
  mov eax, eax
  movzx ecx, word ptr [r8 + rax - 2]
  mov word ptr [rdx + rax - 2], cx
  mov rcx, qword ptr [r8 - 8]
  jmp L34f2a
L3500e:
  mov ecx, dword ptr [r8]
  mov eax, eax
  mov dword ptr [rdx], ecx
  mov ecx, dword ptr [r8 + rax - 4]
  mov dword ptr [rdx + rax - 4], ecx
  mov rcx, qword ptr [r8 - 8]
  jmp L34f2a
L35027:
  lea rcx, [rip + str_42461]  # 'vector::_M_default_append'
  call _ZSt20__throw_length_errorPKc
  nop 

  .section ".text$_ZNSt6vector!35040","x"
  .linkonce discard
  .p2align 4

# ---- fn_35040  (913 bytes)
fn_35040:
  push r15
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x38
  mov rbp, qword ptr [rcx + 8]
  mov rbx, qword ptr [rcx]
  mov rax, rbp
  sub rax, rbx
  mov rsi, rdx
  sar rax, 5
  mov rdi, rcx
  mov r15, r8
  movabs rdx, 0x3ffffffffffffff
  cmp rax, rdx
  je L35389
  mov r13, rsi
  sub r13, rbx
  cmp rbx, rbp
  je L352f8
  lea r14, [rax + rax]
  cmp r14, rax
  jb L35140
  test r14, r14
  jne L3536c
  xor r12d, r12d
L350a5:
  add r13, r12
  mov rdx, qword ptr [r15]
  mov r8, qword ptr [r15 + 8]
  lea rax, [r13 + 0x10]
  mov rcx, r13
  mov qword ptr [r13], rax
  add r8, rdx
  call fn_27f0
  cmp rsi, rbx
  je L35160
  mov r13, rsi
  lea rdx, [rbx + 0x10]
  mov rax, r12
  sub r13, rbx
  add r13, r12
  jmp L350fb
  nop dword ptr [rax]
L350e0:
  mov qword ptr [rax], rcx
  mov rcx, qword ptr [rdx]
  mov qword ptr [rax + 0x10], rcx
L350ea:
  mov qword ptr [rax + 8], r9
  add rax, 0x20
  add rdx, 0x20
  cmp r13, rax
  je L35168
L350fb:
  lea r8, [rax + 0x10]
  mov r9, qword ptr [rdx - 8]
  mov qword ptr [rax], r8
  mov rcx, qword ptr [rdx - 0x10]
  cmp rcx, rdx
  jne L350e0
  lea rcx, [r9 + 1]
  cmp ecx, 8
  jae L352a0
  test cl, 4
  jne L35322
  test ecx, ecx
  je L350ea
  movzx r9d, byte ptr [rdx]
  mov byte ptr [r8], r9b
  test cl, 2
  jne L35355
L35139:
  mov r9, qword ptr [rdx - 8]
  jmp L350ea
  nop 
L35140:
  movabs rcx, 0x7fffffffffffffe0
  mov r14, rdx
L3514d:
  call _Znwy
  mov r12, rax
  jmp L350a5
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L35160:
  mov r13, r12
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L35168:
  add r13, 0x20
  cmp rsi, rbp
  .byte 0x0f,0x84; .long L351f6-.-4  # je L351f6
  lea rax, [rsi + 0x10]
  lea r9, [rbp + 0x10]
  mov rdx, r13
  jmp L351a3
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L35188:
  mov qword ptr [rdx], r8
  mov r8, qword ptr [rax]
  mov qword ptr [rdx + 0x10], r8
L35192:
  add rax, 0x20
  mov qword ptr [rdx + 8], rcx
  add rdx, 0x20
  cmp rax, r9
  je L351f0
L351a3:
  mov r8, qword ptr [rax - 0x10]
  lea r10, [rdx + 0x10]
  mov rcx, qword ptr [rax - 8]
  mov qword ptr [rdx], r10
  cmp rax, r8
  jne L35188
  lea r8, [rcx + 1]
  cmp r8d, 8
  jae L35230
  test r8b, 4
  jne L3533d
  test r8d, r8d
  je L35192
  movzx r11d, byte ptr [rax]
  mov byte ptr [r10], r11b
  test r8b, 2
  je L35192
  mov r8d, r8d
  movzx r11d, word ptr [rax + r8 - 2]
  mov word ptr [r10 + r8 - 2], r11w
  jmp L35192
  .byte 0x66,0x90  # nop 
L351f0:
  sub rbp, rsi
  add r13, rbp
L351f6:
  test rbx, rbx
  je L3520a
  mov rdx, qword ptr [rdi + 0x10]
  mov rcx, rbx
  sub rdx, rbx
  call _ZdlPvy
L3520a:
  mov rax, r14
  mov qword ptr [rdi], r12
  shl rax, 5
  mov qword ptr [rdi + 8], r13
  add rax, r12
  mov qword ptr [rdi + 0x10], rax
  add rsp, 0x38
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  pop r15
  ret 
L35230:
  mov r11, qword ptr [rax]
  mov qword ptr [r10], r11
  mov r11d, r8d
  mov r15, qword ptr [rax + r11 - 8]
  mov qword ptr [r10 + r11 - 8], r15
  lea r11, [rdx + 0x18]
  mov r15, rax
  and r11, 0xfffffffffffffff8
  sub r10, r11
  add r8d, r10d
  sub r15, r10
  and r8d, 0xfffffff8
  cmp r8d, 8
  jb L35192
  mov qword ptr [rsp + 0x28], rdx
  and r8d, 0xfffffff8
  mov r10, rax
  mov dword ptr [rsp + 0x24], r8d
  xor r8d, r8d
L35279:
  mov eax, r8d
  add r8d, 8
  mov rdx, qword ptr [r15 + rax]
  mov qword ptr [r11 + rax], rdx
  mov eax, dword ptr [rsp + 0x24]
  cmp r8d, eax
  jb L35279
  mov rdx, qword ptr [rsp + 0x28]
  mov rax, r10
  jmp L35192
  .byte 0x66,0x90  # nop 
L352a0:
  mov r9, qword ptr [rdx]
  mov qword ptr [r8], r9
  mov r9d, ecx
  mov r10, qword ptr [rdx + r9 - 8]
  mov qword ptr [r8 + r9 - 8], r10
  lea r9, [rax + 0x18]
  mov r10, rdx
  and r9, 0xfffffffffffffff8
  sub r8, r9
  add ecx, r8d
  sub r10, r8
  and ecx, 0xfffffff8
  cmp ecx, 8
  jb L35139
  and ecx, 0xfffffff8
  xor r8d, r8d
L352d9:
  mov r11d, r8d
  add r8d, 8
  mov r15, qword ptr [r10 + r11]
  mov qword ptr [r9 + r11], r15
  cmp r8d, ecx
  jb L352d9
  jmp L35139
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L352f8:
  add rax, 1
  jb L35140
  movabs rdx, 0x3ffffffffffffff
  cmp rax, rdx
  cmovbe rdx, rax
  mov rcx, rdx
  mov r14, rdx
  shl rcx, 5
  jmp L3514d
L35322:
  mov r9d, dword ptr [rdx]
  mov ecx, ecx
  mov dword ptr [r8], r9d
  mov r9d, dword ptr [rdx + rcx - 4]
  mov dword ptr [r8 + rcx - 4], r9d
  mov r9, qword ptr [rdx - 8]
  jmp L350ea
L3533d:
  mov r11d, dword ptr [rax]
  mov r8d, r8d
  mov dword ptr [r10], r11d
  mov r11d, dword ptr [rax + r8 - 4]
  mov dword ptr [r10 + r8 - 4], r11d
  jmp L35192
L35355:
  mov ecx, ecx
  movzx r9d, word ptr [rdx + rcx - 2]
  mov word ptr [r8 + rcx - 2], r9w
  mov r9, qword ptr [rdx - 8]
  jmp L350ea
L3536c:
  movabs rax, 0x3ffffffffffffff
  cmp r14, rax
  cmova r14, rax
  mov rcx, r14
  shl rcx, 5
  jmp L3514d
L35389:
  lea rcx, [rip + str_42447]  # 'vector::_M_realloc_insert'
  call _ZSt20__throw_length_errorPKc
  mov rcx, rax
  call __cxa_begin_catch
  test r12, r12
  jne L353af
  mov rcx, r13
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
L353aa:
  call __cxa_rethrow
L353af:
  mov rdx, r14
  mov rcx, r12
  shl rdx, 5
  call _ZdlPvy
  jmp L353aa
  mov rbx, rax
  call __cxa_end_catch
  mov rcx, rbx
  call _Unwind_Resume
  nop 

  .section ".text$_ZNSt6vector!353e0","x"
  .linkonce discard
  .p2align 4

# ---- fn_353e0  (1079 bytes)
fn_353e0:
  push r15
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x38
  mov rbx, qword ptr [rcx + 8]
  mov rbp, qword ptr [rcx]
  mov rax, rbx
  sub rax, rbp
  mov r12, rdx
  sar rax, 5
  mov r13, rcx
  mov rdi, r8
  movabs rdx, 0x3ffffffffffffff
  cmp rax, rdx
  je L3580a
  mov r15, r12
  sub r15, rbp
  cmp rbp, rbx
  je L356a8
  lea rdx, [rax + rax]
  cmp rdx, rax
  jb L35510
  test rdx, rdx
  jne L357ed
  mov eax, 0x20
  xor esi, esi
  xor r14d, r14d
L3544c:
  lea rdx, [r14 + r15]
  mov r9, qword ptr [rdi]
  lea rcx, [rdi + 0x10]
  mov r8, qword ptr [rdi + 8]
  lea r10, [rdx + 0x10]
  mov qword ptr [rdx], r10
  cmp r9, rcx
  je L356d0
  mov qword ptr [rdx], r9
  mov r9, qword ptr [rdi + 0x10]
  mov qword ptr [rdx + 0x10], r9
L35476:
  mov qword ptr [rdx + 8], r8
  mov qword ptr [rdi], rcx
  mov qword ptr [rdi + 8], 0
  mov byte ptr [rdi + 0x10], 0
  cmp r12, rbp
  je L3553c
  mov rax, r12
  lea rcx, [rbp + 0x10]
  mov rdx, r14
  sub rax, rbp
  add rax, r14
  jmp L354c3
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L354a8:
  mov qword ptr [rdx], r8
  mov r8, qword ptr [rcx]
  mov qword ptr [rdx + 0x10], r8
L354b2:
  mov qword ptr [rdx + 8], r10
  add rdx, 0x20
  add rcx, 0x20
  cmp rax, rdx
  je L35538
L354c3:
  lea r9, [rdx + 0x10]
  mov r10, qword ptr [rcx - 8]
  mov qword ptr [rdx], r9
  mov r8, qword ptr [rcx - 0x10]
  cmp rcx, r8
  jne L354a8
  lea r8, [r10 + 1]
  cmp r8d, 8
  jae L35650
  test r8b, 4
  jne L3579f
  test r8d, r8d
  je L354b2
  movzx r10d, byte ptr [rcx]
  mov byte ptr [r9], r10b
  test r8b, 2
  jne L357bb
L35505:
  mov r10, qword ptr [rcx - 8]
  jmp L354b2
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L35510:
  movabs rsi, 0x7fffffffffffffe0
L3551a:
  mov rcx, rsi
  call _Znwy
  mov r14, rax
  add rsi, rax
  lea rax, [rax + 0x20]
  jmp L3544c
  .byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00  # nop dword ptr [rax]
L35538:
  add rax, 0x20
L3553c:
  cmp r12, rbx
  je L355b8
  sub rbx, r12
  lea rdx, [r12 + 0x10]
  add rbx, rax
  jmp L3556b
  .byte 0x66,0x90  # nop 
L35550:
  mov qword ptr [rax], rcx
  mov rcx, qword ptr [rdx]
  mov qword ptr [rax + 0x10], rcx
L3555a:
  mov qword ptr [rax + 8], r9
  add rax, 0x20
  add rdx, 0x20
  cmp rax, rbx
  je L355c0
L3556b:
  mov rcx, qword ptr [rdx - 0x10]
  lea r8, [rax + 0x10]
  mov r9, qword ptr [rdx - 8]
  mov qword ptr [rax], r8
  cmp rdx, rcx
  jne L35550
  lea rcx, [r9 + 1]
  cmp ecx, 8
  jae L355f8
  test cl, 4
  jne L35788
  test ecx, ecx
  je L3555a
  movzx r10d, byte ptr [rdx]
  mov byte ptr [r8], r10b
  test cl, 2
  je L3555a
  mov ecx, ecx
  movzx r10d, word ptr [rdx + rcx - 2]
  mov word ptr [r8 + rcx - 2], r10w
  jmp L3555a
  .byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00  # nop dword ptr [rax]
L355b8:
  mov rbx, rax
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L355c0:
  test rbp, rbp
  je L355d4
  mov rdx, qword ptr [r13 + 0x10]
  mov rcx, rbp
  sub rdx, rbp
  call _ZdlPvy
L355d4:
  mov qword ptr [r13], r14
  mov qword ptr [r13 + 8], rbx
  mov qword ptr [r13 + 0x10], rsi
  add rsp, 0x38
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  pop r15
  ret 
  .byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00  # nop dword ptr [rax]
L355f8:
  mov r10, qword ptr [rdx]
  mov qword ptr [r8], r10
  mov r10d, ecx
  mov r11, qword ptr [rdx + r10 - 8]
  mov qword ptr [r8 + r10 - 8], r11
  lea r10, [rax + 0x18]
  mov r11, rdx
  and r10, 0xfffffffffffffff8
  sub r8, r10
  add ecx, r8d
  sub r11, r8
  and ecx, 0xfffffff8
  cmp ecx, 8
  jb L3555a
  and ecx, 0xfffffff8
  xor r8d, r8d
L35631:
  mov edi, r8d
  add r8d, 8
  mov r12, qword ptr [r11 + rdi]
  mov qword ptr [r10 + rdi], r12
  cmp r8d, ecx
  jb L35631
  jmp L3555a
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L35650:
  mov r10, qword ptr [rcx]
  mov qword ptr [r9], r10
  mov r10d, r8d
  mov r11, qword ptr [rcx + r10 - 8]
  mov qword ptr [r9 + r10 - 8], r11
  lea r10, [rdx + 0x18]
  mov r11, rcx
  and r10, 0xfffffffffffffff8
  sub r9, r10
  add r8d, r9d
  sub r11, r9
  and r8d, 0xfffffff8
  cmp r8d, 8
  jb L35505
  and r8d, 0xfffffff8
  xor r9d, r9d
L3568c:
  mov edi, r9d
  add r9d, 8
  mov r15, qword ptr [r11 + rdi]
  mov qword ptr [r10 + rdi], r15
  cmp r9d, r8d
  jb L3568c
  jmp L35505
  nop dword ptr [rax]
L356a8:
  add rax, 1
  jb L35510
  movabs rdx, 0x3ffffffffffffff
  cmp rax, rdx
  mov rsi, rdx
  cmovbe rsi, rax
  shl rsi, 5
  jmp L3551a
  nop 
L356d0:
  lea r9, [r8 + 1]
  cmp r9d, 8
  jae L35718
  test r9b, 4
  jne L357d3
  test r9d, r9d
  je L35476
  movzx r11d, byte ptr [rdi + 0x10]
  mov byte ptr [rdx + 0x10], r11b
  test r9b, 2
  je L35476
  mov r9d, r9d
  movzx r11d, word ptr [rcx + r9 - 2]
  mov word ptr [r10 + r9 - 2], r11w
  jmp L35476
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L35718:
  mov r11, qword ptr [rdi + 0x10]
  mov qword ptr [rdx + 0x10], r11
  mov r11d, r9d
  mov r15, qword ptr [rcx + r11 - 8]
  mov qword ptr [r10 + r11 - 8], r15
  lea r11, [rdx + 0x18]
  mov r15, rcx
  and r11, 0xfffffffffffffff8
  sub r10, r11
  add r9d, r10d
  sub r15, r10
  and r9d, 0xfffffff8
  cmp r9d, 8
  jb L35476
  mov qword ptr [rsp + 0x28], rax
  and r9d, 0xfffffff8
  mov r10, rdx
  mov dword ptr [rsp + 0x24], r9d
  xor r9d, r9d
L35763:
  mov edx, r9d
  add r9d, 8
  mov rax, qword ptr [r15 + rdx]
  mov qword ptr [r11 + rdx], rax
  mov eax, dword ptr [rsp + 0x24]
  cmp r9d, eax
  jb L35763
  mov rax, qword ptr [rsp + 0x28]
  mov rdx, r10
  jmp L35476
L35788:
  mov r10d, dword ptr [rdx]
  mov ecx, ecx
  mov dword ptr [r8], r10d
  mov r10d, dword ptr [rdx + rcx - 4]
  mov dword ptr [r8 + rcx - 4], r10d
  jmp L3555a
L3579f:
  mov r10d, dword ptr [rcx]
  mov r8d, r8d
  mov dword ptr [r9], r10d
  mov r10d, dword ptr [rcx + r8 - 4]
  mov dword ptr [r9 + r8 - 4], r10d
  mov r10, qword ptr [rcx - 8]
  jmp L354b2
L357bb:
  mov r8d, r8d
  movzx r10d, word ptr [rcx + r8 - 2]
  mov word ptr [r9 + r8 - 2], r10w
  mov r10, qword ptr [rcx - 8]
  jmp L354b2
L357d3:
  mov r11d, dword ptr [rdi + 0x10]
  mov r9d, r9d
  mov dword ptr [rdx + 0x10], r11d
  mov r11d, dword ptr [rcx + r9 - 4]
  mov dword ptr [r10 + r9 - 4], r11d
  jmp L35476
L357ed:
  movabs rax, 0x3ffffffffffffff
  cmp rdx, rax
  cmova rdx, rax
  mov rsi, rdx
  shl rsi, 5
  jmp L3551a
L3580a:
  lea rcx, [rip + str_42447]  # 'vector::_M_realloc_insert'
  call _ZSt20__throw_length_errorPKc
  nop 

  .section ".text$_ZNSt6vector!35820","x"
  .linkonce discard
  .p2align 4

# ---- fn_35820  (104 bytes)
fn_35820:
  push rdi
  push rsi
  push rbx
  sub rsp, 0x20
  mov rsi, qword ptr [rcx + 8]
  mov rbx, qword ptr [rcx]
  mov rdi, rcx
  cmp rsi, rbx
  je L35865
  .byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr cs:[rax + rax]
L35840:
  mov rcx, qword ptr [rbx]
  lea rax, [rbx + 0x10]
  cmp rcx, rax
  je L35859
  mov rax, qword ptr [rbx + 0x10]
  lea rdx, [rax + 1]
  call _ZdlPvy
L35859:
  add rbx, 0x20
  cmp rsi, rbx
  jne L35840
  mov rbx, qword ptr [rdi]
L35865:
  test rbx, rbx
  je L35880
  mov rdx, qword ptr [rdi + 0x10]
  mov rcx, rbx
  sub rdx, rbx
  add rsp, 0x20
  pop rbx
  pop rsi
  pop rdi
  jmp _ZdlPvy
L35880:
  add rsp, 0x20
  pop rbx
  pop rsi
  pop rdi
  ret 

  .section ".text$_ZNSt6vector!35890","x"
  .linkonce discard
  .p2align 4

# ---- fn_35890  (433 bytes)
fn_35890:
  push r15
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x28
  mov rbp, qword ptr [rcx + 8]
  mov rsi, qword ptr [rcx]
  mov rax, rbp
  sub rax, rsi
  mov rbx, rdx
  sar rax, 2
  mov rdi, rcx
  mov r14, r8
  movabs rdx, 0xcccccccccccccccd
  imul rax, rdx
  movabs rdx, 0x666666666666666
  cmp rax, rdx
  je L35a34
  mov r15, rbx
  sub r15, rsi
  cmp rsi, rbp
  je L359f8
  lea rdx, [rax + rax]
  cmp rdx, rax
  jb L359b8
  test rdx, rdx
  jne L35a19
  movdqu xmm2, xmmword ptr [r8]
  mov eax, dword ptr [r8 + 0x10]
  xor r12d, r12d
  xor r13d, r13d
  mov r14d, 0x14
  mov dword ptr [r15 + 0x10], eax
  movups xmmword ptr [r15], xmm2
  cmp rbx, rsi
  je L35960
L35922:
  mov rdx, r13
  mov rax, rsi
  .byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop dword ptr [rax + rax]
L35930:
  movdqu xmm0, xmmword ptr [rax]
  mov ecx, dword ptr [rax + 0x10]
  add rax, 0x14
  add rdx, 0x14
  movups xmmword ptr [rdx - 0x14], xmm0
  mov dword ptr [rdx - 4], ecx
  cmp rax, rbx
  jne L35930
  lea rax, [rbx - 0x14]
  sub rax, rsi
  and rax, 0xfffffffffffffffc
  lea r14, [r13 + rax + 0x28]
L3595b:
  cmp rbx, rbp
  je L35984
L35960:
  sub rbp, rbx
  mov rcx, r14
  mov rdx, rbx
  lea rax, [rbp - 0x14]
  shr rax, 2
  lea rbp, [rax*4 + 0x14]
  mov r8, rbp
  add r14, rbp
  call memcpy
L35984:
  test rsi, rsi
  je L35998
  mov rdx, qword ptr [rdi + 0x10]
  mov rcx, rsi
  sub rdx, rsi
  call _ZdlPvy
L35998:
  mov qword ptr [rdi], r13
  mov qword ptr [rdi + 8], r14
  mov qword ptr [rdi + 0x10], r12
  add rsp, 0x28
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  pop r15
  ret 
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L359b8:
  movabs r12, 0x7ffffffffffffff8
L359c2:
  mov rcx, r12
  call _Znwy
  movdqu xmm1, xmmword ptr [r14]
  mov r13, rax
  add r12, rax
  movups xmmword ptr [rax + r15], xmm1
  mov eax, dword ptr [r14 + 0x10]
  lea r14, [r13 + 0x14]
  mov dword ptr [r13 + r15 + 0x10], eax
  cmp rbx, rsi
  jne L35922
  jmp L3595b
  nop dword ptr [rax]
L359f8:
  add rax, 1
  jb L359b8
  movabs rdx, 0x666666666666666
  cmp rax, rdx
  cmova rax, rdx
  lea r12, [rax + rax*4]
  shl r12, 2
  jmp L359c2
L35a19:
  movabs rax, 0x666666666666666
  cmp rdx, rax
  cmova rdx, rax
  lea r12, [rdx + rdx*4]
  shl r12, 2
  jmp L359c2
L35a34:
  lea rcx, [rip + str_42447]  # 'vector::_M_realloc_insert'
  call _ZSt20__throw_length_errorPKc
  nop 

  .section ".text$_ZNSt6vector!35a50","x"
  .linkonce discard
  .p2align 4

# ---- fn_35a50  (376 bytes)
fn_35a50:
  push r15
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x28
  mov r14, qword ptr [rcx + 8]
  mov rdi, qword ptr [rcx]
  mov rax, r14
  sub rax, rdi
  mov r12, rdx
  sar rax, 3
  mov rbp, rcx
  mov rbx, r8
  movabs rdx, 0xfffffffffffffff
  cmp rax, rdx
  je L35bbb
  mov r15, r12
  sub r15, rdi
  cmp rdi, r14
  je L35b80
  lea rdx, [rax + rax]
  cmp rdx, rax
  jb L35b48
  test rdx, rdx
  jne L35ba0
  mov rax, qword ptr [r8]
  xor esi, esi
  xor r13d, r13d
  mov ebx, 8
  mov qword ptr [r15], rax
  cmp r12, rdi
  je L35afd
L35ac7:
  mov r9, r12
  mov rax, r13
  mov rdx, rdi
  sub r9, rdi
  add r9, r13
  .byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr cs:[rax + rax]
L35ae0:
  mov rcx, qword ptr [rdx]
  add rax, 8
  add rdx, 8
  mov qword ptr [rax - 8], rcx
  cmp rax, r9
  jne L35ae0
  lea rbx, [rax + 8]
L35af8:
  cmp r12, r14
  je L35b11
L35afd:
  sub r14, r12
  mov rcx, rbx
  mov rdx, r12
  mov r8, r14
  add rbx, r14
  call memcpy
L35b11:
  test rdi, rdi
  je L35b25
  mov rdx, qword ptr [rbp + 0x10]
  mov rcx, rdi
  sub rdx, rdi
  call _ZdlPvy
L35b25:
  mov qword ptr [rbp], r13
  mov qword ptr [rbp + 8], rbx
  mov qword ptr [rbp + 0x10], rsi
  add rsp, 0x28
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  pop r15
  ret 
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L35b48:
  movabs rsi, 0x7ffffffffffffff8
L35b52:
  mov rcx, rsi
  call _Znwy
  mov r13, rax
  add rsi, rax
  mov rax, qword ptr [rbx]
  lea rbx, [r13 + 8]
  mov qword ptr [r13 + r15], rax
  cmp r12, rdi
  jne L35ac7
  jmp L35af8
  .byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr [rax + rax]
L35b80:
  add rax, 1
  jb L35b48
  movabs rdx, 0xfffffffffffffff
  cmp rax, rdx
  mov rsi, rdx
  cmovbe rsi, rax
  shl rsi, 3
  jmp L35b52
L35ba0:
  movabs rax, 0xfffffffffffffff
  cmp rdx, rax
  cmova rdx, rax
  lea rsi, [rdx*8]
  jmp L35b52
L35bbb:
  lea rcx, [rip + str_42447]  # 'vector::_M_realloc_insert'
  call _ZSt20__throw_length_errorPKc
  nop 

  .section ".text$_ZNSt6vector!35bd0","x"
  .linkonce discard
  .p2align 4

# ---- fn_35bd0  (33 bytes)
fn_35bd0:
  mov rax, qword ptr [rcx]
  test rax, rax
  je L35bf0
  mov rdx, qword ptr [rcx + 0x10]
  mov rcx, rax
  sub rdx, rax
  jmp _ZdlPvy
  .byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr [rax + rax]
L35bf0:
  ret 

  .section ".text$_ZNSt6vector!35c00","x"
  .linkonce discard
  .p2align 4

# ---- fn_35c00  (353 bytes)
fn_35c00:
  push r15
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x28
  mov rsi, rcx
  mov rbx, rdx
  test rdx, rdx
  je L35c5c
  mov rdi, qword ptr [rcx + 8]
  mov rax, qword ptr [rcx + 0x10]
  movabs rdx, 0x8e38e38e38e38e39
  mov rbp, qword ptr [rcx]
  sub rax, rdi
  sar rax, 2
  imul rax, rdx
  cmp rax, rbx
  jb L35c70
  lea rbx, [rbx + rbx*8]
  xor edx, edx
  mov rcx, rdi
  shl rbx, 2
  mov r8, rbx
  add rbx, rdi
  call memset
  mov qword ptr [rsi + 8], rbx
L35c5c:
  add rsp, 0x28
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  pop r15
  ret 
  nop dword ptr [rax]
L35c70:
  mov r15, rdi
  sub r15, rbp
  mov rax, r15
  sar rax, 2
  imul rdx, rax
  movabs rax, 0x38e38e38e38e38e
  sub rax, rdx
  cmp rax, rbx
  jb L35d54
  movabs rax, 0x38e38e38e38e38e
  lea r14, [rbx + rdx]
  cmp r14, rax
  cmovbe rax, r14
  cmp rdx, rbx
  jb L35cc6
  lea rax, [rdx + rdx]
  movabs rdx, 0x38e38e38e38e38e
  cmp rax, rdx
  cmova rax, rdx
L35cc6:
  lea r12, [rax + rax*8]
  shl r12, 2
  mov rcx, r12
  call _Znwy
  xor edx, edx
  mov r13, rax
  lea rax, [rbx + rbx*8]
  lea rcx, [r13 + r15]
  lea r8, [rax*4]
  call memset
  mov rdx, r13
  mov rax, rbp
  cmp rbp, rdi
  je L35d24
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L35d00:
  movdqu xmm0, xmmword ptr [rax]
  mov ecx, dword ptr [rax + 0x20]
  add rax, 0x24
  add rdx, 0x24
  movdqu xmm1, xmmword ptr [rax - 0x14]
  movups xmmword ptr [rdx - 0x24], xmm0
  movups xmmword ptr [rdx - 0x14], xmm1
  mov dword ptr [rdx - 4], ecx
  cmp rdi, rax
  jne L35d00
L35d24:
  test rbp, rbp
  je L35d38
  mov rdx, qword ptr [rsi + 0x10]
  mov rcx, rbp
  sub rdx, rbp
  call _ZdlPvy
L35d38:
  lea rax, [r14 + r14*8]
  mov qword ptr [rsi], r13
  lea rax, [r13 + rax*4]
  add r13, r12
  mov qword ptr [rsi + 8], rax
  mov qword ptr [rsi + 0x10], r13
  jmp L35c5c
L35d54:
  lea rcx, [rip + str_42461]  # 'vector::_M_default_append'
  call _ZSt20__throw_length_errorPKc
  nop 

  .section ".text$_ZNSt6vector!35d70","x"
  .linkonce discard
  .p2align 4

# ---- fn_35d70  (33 bytes)
fn_35d70:
  mov rax, qword ptr [rcx]
  test rax, rax
  je L35d90
  mov rdx, qword ptr [rcx + 0x10]
  mov rcx, rax
  sub rdx, rax
  jmp _ZdlPvy
  .byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr [rax + rax]
L35d90:
  ret 

  .section ".text$_ZNSt6vector!35da0","x"
  .linkonce discard
  .p2align 4

# ---- fn_35da0  (383 bytes)
fn_35da0:
  push r15
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x38
  mov rdi, qword ptr [rcx + 8]
  mov rbp, qword ptr [rcx]
  mov rax, rdi
  sub rax, rbp
  mov r12, rdx
  sar rax, 2
  mov rsi, rcx
  mov r15, r8
  movabs rdx, 0x1fffffffffffffff
  cmp rax, rdx
  je L35f12
  mov r14, r12
  sub r14, rbp
  cmp rbp, rdi
  je L35ea8
  lea rdx, [rax + rax]
  cmp rdx, rax
  jb L35e58
  test rdx, rdx
  jne L35ef4
  xor ebx, ebx
  xor r13d, r13d
L35e03:
  movss xmm0, dword ptr [r15]
  lea r9, [r13 + r14 + 4]
  sub rdi, r12
  lea r15, [r9 + rdi]
  movss dword ptr [r13 + r14], xmm0
  test r14, r14
  jg L35e78
  test rdi, rdi
  jle L35e33
  mov r8, rdi
  mov rdx, r12
  mov rcx, r9
  call memcpy
L35e33:
  test rbp, rbp
  jne L35e90
L35e38:
  mov qword ptr [rsi], r13
  mov qword ptr [rsi + 8], r15
  mov qword ptr [rsi + 0x10], rbx
  add rsp, 0x38
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  pop r15
  ret 
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L35e58:
  movabs rbx, 0x7ffffffffffffffc
L35e62:
  mov rcx, rbx
  call _Znwy
  mov r13, rax
  add rbx, rax
  jmp L35e03
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L35e78:
  mov r8, r14
  mov rdx, rbp
  mov rcx, r13
  mov qword ptr [rsp + 0x28], r9
  call memmove
  test rdi, rdi
  jg L35ed0
L35e90:
  mov rdx, qword ptr [rsi + 0x10]
  mov rcx, rbp
  sub rdx, rbp
  call _ZdlPvy
  jmp L35e38
  .byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00  # nop dword ptr [rax]
L35ea8:
  add rax, 1
  jb L35e58
  movabs rdx, 0x1fffffffffffffff
  cmp rax, rdx
  mov rbx, rdx
  cmovbe rbx, rax
  shl rbx, 2
  jmp L35e62
  .byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop dword ptr [rax + rax]
L35ed0:
  mov rcx, qword ptr [rsp + 0x28]
  mov rdx, r12
  mov r8, rdi
  call memcpy
  mov rdx, qword ptr [rsi + 0x10]
  mov rcx, rbp
  sub rdx, rbp
  call _ZdlPvy
  jmp L35e38
L35ef4:
  movabs rax, 0x1fffffffffffffff
  cmp rdx, rax
  cmova rdx, rax
  lea rbx, [rdx*4]
  jmp L35e62
L35f12:
  lea rcx, [rip + str_42447]  # 'vector::_M_realloc_insert'
  call _ZSt20__throw_length_errorPKc
  nop 

  .section ".text$_ZNSt6vector!35f20","x"
  .linkonce discard
  .p2align 4

# ---- fn_35f20  (33 bytes)
fn_35f20:
  mov rax, qword ptr [rcx]
  test rax, rax
  je L35f40
  mov rdx, qword ptr [rcx + 0x10]
  mov rcx, rax
  sub rdx, rax
  jmp _ZdlPvy
  .byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr [rax + rax]
L35f40:
  ret 

  .section ".text$_ZNSt6vector!35f50","x"
  .linkonce discard
  .p2align 4

# ---- fn_35f50  (398 bytes)
fn_35f50:
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x20
  mov rbp, rcx
  mov rbx, rdx
  test rdx, rdx
  je L36018
  mov r8, qword ptr [rcx + 8]
  mov rax, qword ptr [rcx + 0x10]
  mov r13, qword ptr [rcx]
  sub rax, r8
  cmp rax, rdx
  jae L36030
  movabs rax, 0x7fffffffffffffff
  mov rdi, r8
  sub rdi, r13
  sub rax, rdi
  cmp rax, rdx
  jb L360d1
  lea r14, [rdx + rdi]
  cmp rdi, rdx
  jb L36070
  movabs rax, 0x7fffffffffffffff
  lea r12, [rdi + rdi]
  cmp r12, rax
  cmova r12, rax
  mov rcx, r12
  call _Znwy
  lea rcx, [rax + rdi]
  mov rsi, rax
  mov byte ptr [rcx], 0
  cmp rbx, 1
  je L35fe9
  add rcx, 1
  lea r8, [rbx - 1]
  xor edx, edx
  call memset
L35fe9:
  mov rdx, r13
  mov r8, rdi
  mov rcx, rsi
  call memmove
  mov rdx, qword ptr [rbp + 0x10]
  sub rdx, r13
L35ffe:
  mov rcx, r13
  call _ZdlPvy
L36006:
  add r14, rsi
  mov qword ptr [rbp], rsi
  add rsi, r12
  mov qword ptr [rbp + 8], r14
  mov qword ptr [rbp + 0x10], rsi
L36018:
  add rsp, 0x20
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  ret 
  .byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr [rax + rax]
L36030:
  mov byte ptr [r8], 0
  lea rcx, [r8 + 1]
  cmp rdx, 1
  jne L36058
  mov qword ptr [rbp + 8], rcx
L36042:
  add rsp, 0x20
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  ret 
  .byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00  # nop dword ptr [rax]
L36058:
  lea rsi, [r8 + rdx]
  lea r8, [rdx - 1]
  xor edx, edx
  call memset
  mov rcx, rsi
  mov qword ptr [rbp + 8], rcx
  jmp L36042
L36070:
  movabs r12, 0x7fffffffffffffff
  cmp r14, r12
  cmovbe r12, r14
  mov rcx, r12
  call _Znwy
  lea rcx, [rax + rdi]
  mov rsi, rax
  mov byte ptr [rcx], 0
  cmp rbx, 1
  jne L360c0
L36099:
  test rdi, rdi
  jne L35fe9
  test r13, r13
  je L36006
  mov rdx, qword ptr [rbp + 0x10]
  sub rdx, r13
  jmp L35ffe
  .byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr [rax + rax]
L360c0:
  add rcx, 1
  lea r8, [rbx - 1]
  xor edx, edx
  call memset
  jmp L36099
L360d1:
  lea rcx, [rip + str_42461]  # 'vector::_M_default_append'
  call _ZSt20__throw_length_errorPKc
  nop 

  .section ".text$_ZNSt6vector!360e0","x"
  .linkonce discard
  .p2align 4

# ---- fn_360e0  (33 bytes)
fn_360e0:
  mov rax, qword ptr [rcx]
  test rax, rax
  je L36100
  mov rdx, qword ptr [rcx + 0x10]
  mov rcx, rax
  sub rdx, rax
  jmp _ZdlPvy
  .byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr [rax + rax]
L36100:
  ret 

  .section ".text$_ZNSt6vector!36110","x"
  .linkonce discard
  .p2align 4

# ---- fn_36110  (381 bytes)
fn_36110:
  push rdi
  push rsi
  push rbx
  sub rsp, 0x20
  mov rax, qword ptr [rcx]
  mov rsi, rcx
  mov rcx, qword ptr [rcx + 0x10]
  mov rdi, r8
  sub rcx, rax
  sar rcx, 2
  cmp rcx, rdx
  jb L36210
  mov rcx, qword ptr [rsi + 8]
  mov r10, rcx
  sub r10, rax
  mov r8, r10
  sar r8, 2
  cmp r8, rdx
  jae L361c0
  mov r9d, dword ptr [rdi]
  cmp rax, rcx
  je L3617b
  and r10d, 4
  je L36168
  mov dword ptr [rax], r9d
  add rax, 4
  cmp rcx, rax
  je L36178
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L36168:
  mov dword ptr [rax], r9d
  add rax, 8
  mov dword ptr [rax - 4], r9d
  cmp rcx, rax
  jne L36168
L36178:
  mov r9d, dword ptr [rdi]
L3617b:
  sub rdx, r8
  lea rax, [rcx + rdx*4]
  cmp rcx, rax
  je L361b0
  mov rdx, rax
  sub rdx, rcx
  and edx, 4
  je L361a0
  mov dword ptr [rcx], r9d
  add rcx, 4
  cmp rax, rcx
  je L361b0
  .byte 0x66,0x90  # nop 
L361a0:
  mov dword ptr [rcx], r9d
  add rcx, 8
  mov dword ptr [rcx - 4], r9d
  cmp rax, rcx
  jne L361a0
L361b0:
  mov qword ptr [rsi + 8], rax
L361b4:
  add rsp, 0x20
  pop rbx
  pop rsi
  pop rdi
  ret 
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L361c0:
  test rdx, rdx
  je L36203
  lea rdx, [rax + rdx*4]
  mov r8d, dword ptr [rdi]
  cmp rax, rdx
  je L36200
  mov r9, rdx
  sub r9, rax
  and r9d, 4
  je L361f0
  mov dword ptr [rax], r8d
  add rax, 4
  cmp rdx, rax
  je L36200
  .byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00  # nop dword ptr [rax]
L361f0:
  mov dword ptr [rax], r8d
  add rax, 8
  mov dword ptr [rax - 4], r8d
  cmp rdx, rax
  jne L361f0
L36200:
  mov rax, rdx
L36203:
  cmp rcx, rax
  jne L361b0
  add rsp, 0x20
  pop rbx
  pop rsi
  pop rdi
  ret 
L36210:
  mov rax, rdx
  shr rax, 0x3d
  jne L36280
  lea rbx, [rdx*4]
  mov rcx, rbx
  call _Znwy
  mov ecx, dword ptr [rdi]
  lea r8, [rax + rbx]
  and ebx, 4
  mov rdx, rax
  je L36248
  lea rdx, [rax + 4]
  mov dword ptr [rax], ecx
  cmp r8, rdx
  je L36256
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L36248:
  mov dword ptr [rdx], ecx
  add rdx, 8
  mov dword ptr [rdx - 4], ecx
  cmp r8, rdx
  jne L36248
L36256:
  mov rcx, qword ptr [rsi]
  mov rdx, qword ptr [rsi + 0x10]
  mov qword ptr [rsi], rax
  mov qword ptr [rsi + 8], r8
  mov qword ptr [rsi + 0x10], r8
  test rcx, rcx
  je L361b4
  sub rdx, rcx
  add rsp, 0x20
  pop rbx
  pop rsi
  pop rdi
  jmp _ZdlPvy
L36280:
  lea rcx, [rip + str_420d8]  # 'cannot create std::vector larger than max_size()'
  call _ZSt20__throw_length_errorPKc
  nop 

  .section ".text$_ZNSt6vector!36290","x"
  .linkonce discard
  .p2align 4

# ---- fn_36290  (430 bytes)
fn_36290:
  push r15
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x28
  mov rbp, rcx
  mov rbx, rdx
  test rdx, rdx
  je L36371
  mov r8, qword ptr [rcx + 8]
  mov rax, qword ptr [rcx + 0x10]
  mov r14, qword ptr [rcx]
  sub rax, r8
  sar rax, 2
  cmp rax, rdx
  jae L36388
  movabs rdx, 0x1fffffffffffffff
  mov r15, r8
  sub r15, r14
  mov rax, r15
  sar rax, 2
  sub rdx, rax
  cmp rdx, rbx
  jb L36431
  lea r13, [rbx - 1]
  lea r12, [rbx + rax]
  cmp rax, rbx
  jb L363c0
  movabs rdx, 0x1fffffffffffffff
  add rax, rax
  cmp rax, rdx
  cmova rax, rdx
  lea rdi, [rax*4]
  mov rcx, rdi
  call _Znwy
  lea rcx, [rax + r15]
  mov rsi, rax
  mov dword ptr [rcx], 0
  cmp rbx, 1
  je L36400
L36339:
  add rcx, 4
  lea r8, [r13*4]
  xor edx, edx
  call memset
L3634c:
  test r15, r15
  jne L36400
  test r14, r14
  jne L36428
L3635e:
  lea rax, [rsi + r12*4]
  mov qword ptr [rbp], rsi
  add rsi, rdi
  mov qword ptr [rbp + 8], rax
  mov qword ptr [rbp + 0x10], rsi
L36371:
  add rsp, 0x28
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  pop r15
  ret 
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L36388:
  mov dword ptr [r8], 0
  lea rcx, [r8 + 4]
  sub rbx, 1
  je L363b4
  lea rax, [rcx + rbx*4]
  xor edx, edx
  sub rax, r8
  lea rbx, [rax - 4]
  mov r8, rbx
  call memset
  mov rcx, rax
  add rcx, rbx
L363b4:
  mov qword ptr [rbp + 8], rcx
  jmp L36371
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L363c0:
  movabs rax, 0x1fffffffffffffff
  cmp r12, rax
  cmovbe rax, r12
  lea rdi, [rax*4]
  mov rcx, rdi
  call _Znwy
  lea rcx, [rax + r15]
  mov rsi, rax
  mov dword ptr [rcx], 0
  test r13, r13
  jne L36339
  jmp L3634c
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L36400:
  mov rdx, r14
  mov r8, r15
  mov rcx, rsi
  call memmove
  mov rdx, qword ptr [rbp + 0x10]
  sub rdx, r14
L36415:
  mov rcx, r14
  call _ZdlPvy
  jmp L3635e
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L36428:
  mov rdx, qword ptr [rbp + 0x10]
  sub rdx, r14
  jmp L36415
L36431:
  lea rcx, [rip + str_42461]  # 'vector::_M_default_append'
  call _ZSt20__throw_length_errorPKc
  nop 

  .section ".text$_ZNSt6vector!36440","x"
  .linkonce discard
  .p2align 4

# ---- fn_36440  (367 bytes)
fn_36440:
  push r15
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x38
  mov rdi, qword ptr [rcx + 8]
  mov rbp, qword ptr [rcx]
  mov rax, rdi
  sub rax, rbp
  mov r12, rdx
  sar rax, 2
  mov rsi, rcx
  mov r15, r8
  movabs rdx, 0x1fffffffffffffff
  cmp rax, rdx
  je L365a2
  mov r14, r12
  sub r14, rbp
  cmp rbp, rdi
  je L36540
  lea rdx, [rax + rax]
  cmp rdx, rax
  jb L364f0
  test rdx, rdx
  jne L36584
  xor ebx, ebx
  xor r13d, r13d
L364a3:
  mov eax, dword ptr [r15]
  lea r9, [r13 + r14 + 4]
  sub rdi, r12
  lea r15, [r9 + rdi]
  mov dword ptr [r13 + r14], eax
  test r14, r14
  jg L36510
  test rdi, rdi
  jle L364cf
  mov r8, rdi
  mov rdx, r12
  mov rcx, r9
  call memcpy
L364cf:
  test rbp, rbp
  jne L36528
L364d4:
  mov qword ptr [rsi], r13
  mov qword ptr [rsi + 8], r15
  mov qword ptr [rsi + 0x10], rbx
  add rsp, 0x38
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  pop r15
  ret 
L364f0:
  movabs rbx, 0x7ffffffffffffffc
L364fa:
  mov rcx, rbx
  call _Znwy
  mov r13, rax
  add rbx, rax
  jmp L364a3
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L36510:
  mov r8, r14
  mov rdx, rbp
  mov rcx, r13
  mov qword ptr [rsp + 0x28], r9
  call memmove
  test rdi, rdi
  jg L36560
L36528:
  mov rdx, qword ptr [rsi + 0x10]
  mov rcx, rbp
  sub rdx, rbp
  call _ZdlPvy
  jmp L364d4
  .byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00  # nop dword ptr [rax]
L36540:
  add rax, 1
  jb L364f0
  movabs rdx, 0x1fffffffffffffff
  cmp rax, rdx
  mov rbx, rdx
  cmovbe rbx, rax
  shl rbx, 2
  jmp L364fa
L36560:
  mov rcx, qword ptr [rsp + 0x28]
  mov rdx, r12
  mov r8, rdi
  call memcpy
  mov rdx, qword ptr [rsi + 0x10]
  mov rcx, rbp
  sub rdx, rbp
  call _ZdlPvy
  jmp L364d4
L36584:
  movabs rax, 0x1fffffffffffffff
  cmp rdx, rax
  cmova rdx, rax
  lea rbx, [rdx*4]
  jmp L364fa
L365a2:
  lea rcx, [rip + str_42447]  # 'vector::_M_realloc_insert'
  call _ZSt20__throw_length_errorPKc
  nop 

  .section ".text$_ZNSt6vector!365b0","x"
  .linkonce discard
  .p2align 4

# ---- fn_365b0  (367 bytes)
fn_365b0:
  push r15
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x38
  mov rdi, qword ptr [rcx + 8]
  mov rbp, qword ptr [rcx]
  mov rax, rdi
  sub rax, rbp
  mov r12, rdx
  sar rax, 2
  mov rsi, rcx
  mov r15, r8
  movabs rdx, 0x1fffffffffffffff
  cmp rax, rdx
  je L36712
  mov r14, r12
  sub r14, rbp
  cmp rbp, rdi
  je L366b0
  lea rdx, [rax + rax]
  cmp rdx, rax
  jb L36660
  test rdx, rdx
  jne L366f4
  xor ebx, ebx
  xor r13d, r13d
L36613:
  mov eax, dword ptr [r15]
  lea r9, [r13 + r14 + 4]
  sub rdi, r12
  lea r15, [r9 + rdi]
  mov dword ptr [r13 + r14], eax
  test r14, r14
  jg L36680
  test rdi, rdi
  jle L3663f
  mov r8, rdi
  mov rdx, r12
  mov rcx, r9
  call memcpy
L3663f:
  test rbp, rbp
  jne L36698
L36644:
  mov qword ptr [rsi], r13
  mov qword ptr [rsi + 8], r15
  mov qword ptr [rsi + 0x10], rbx
  add rsp, 0x38
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  pop r15
  ret 
L36660:
  movabs rbx, 0x7ffffffffffffffc
L3666a:
  mov rcx, rbx
  call _Znwy
  mov r13, rax
  add rbx, rax
  jmp L36613
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L36680:
  mov r8, r14
  mov rdx, rbp
  mov rcx, r13
  mov qword ptr [rsp + 0x28], r9
  call memmove
  test rdi, rdi
  jg L366d0
L36698:
  mov rdx, qword ptr [rsi + 0x10]
  mov rcx, rbp
  sub rdx, rbp
  call _ZdlPvy
  jmp L36644
  .byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00  # nop dword ptr [rax]
L366b0:
  add rax, 1
  jb L36660
  movabs rdx, 0x1fffffffffffffff
  cmp rax, rdx
  mov rbx, rdx
  cmovbe rbx, rax
  shl rbx, 2
  jmp L3666a
L366d0:
  mov rcx, qword ptr [rsp + 0x28]
  mov rdx, r12
  mov r8, rdi
  call memcpy
  mov rdx, qword ptr [rsi + 0x10]
  mov rcx, rbp
  sub rdx, rbp
  call _ZdlPvy
  jmp L36644
L366f4:
  movabs rax, 0x1fffffffffffffff
  cmp rdx, rax
  cmova rdx, rax
  lea rbx, [rdx*4]
  jmp L3666a
L36712:
  lea rcx, [rip + str_42447]  # 'vector::_M_realloc_insert'
  call _ZSt20__throw_length_errorPKc
  nop 

  .section ".text$_ZNSt6vector!36720","x"
  .linkonce discard
  .p2align 4

# ---- fn_36720  (383 bytes)
fn_36720:
  push rdi
  push rsi
  push rbx
  sub rsp, 0x20
  mov rax, qword ptr [rcx]
  mov rsi, rcx
  mov rcx, qword ptr [rcx + 0x10]
  mov rdi, r8
  sub rcx, rax
  sar rcx, 3
  cmp rcx, rdx
  jb L36820
  mov rcx, qword ptr [rsi + 8]
  mov r10, rcx
  sub r10, rax
  mov r8, r10
  sar r8, 3
  cmp r8, rdx
  jae L367d0
  mov r9, qword ptr [rdi]
  cmp rax, rcx
  je L3678b
  and r10d, 8
  je L36778
  mov qword ptr [rax], r9
  add rax, 8
  cmp rcx, rax
  je L36788
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L36778:
  mov qword ptr [rax], r9
  add rax, 0x10
  mov qword ptr [rax - 8], r9
  cmp rcx, rax
  jne L36778
L36788:
  mov r9, qword ptr [rdi]
L3678b:
  sub rdx, r8
  lea rax, [rcx + rdx*8]
  cmp rcx, rax
  je L367c0
  mov rdx, rax
  sub rdx, rcx
  and edx, 8
  je L367b0
  mov qword ptr [rcx], r9
  add rcx, 8
  cmp rax, rcx
  je L367c0
  .byte 0x66,0x90  # nop 
L367b0:
  mov qword ptr [rcx], r9
  add rcx, 0x10
  mov qword ptr [rcx - 8], r9
  cmp rax, rcx
  jne L367b0
L367c0:
  mov qword ptr [rsi + 8], rax
L367c4:
  add rsp, 0x20
  pop rbx
  pop rsi
  pop rdi
  ret 
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L367d0:
  test rdx, rdx
  je L36813
  lea rdx, [rax + rdx*8]
  mov r8, qword ptr [rdi]
  cmp rax, rdx
  je L36810
  mov r9, rdx
  sub r9, rax
  and r9d, 8
  je L36800
  mov qword ptr [rax], r8
  add rax, 8
  cmp rdx, rax
  je L36810
  .byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00  # nop dword ptr [rax]
L36800:
  mov qword ptr [rax], r8
  add rax, 0x10
  mov qword ptr [rax - 8], r8
  cmp rdx, rax
  jne L36800
L36810:
  mov rax, rdx
L36813:
  cmp rcx, rax
  jne L367c0
  add rsp, 0x20
  pop rbx
  pop rsi
  pop rdi
  ret 
L36820:
  mov rax, rdx
  shr rax, 0x3c
  jne L36892
  lea rbx, [rdx*8]
  mov rcx, rbx
  call _Znwy
  mov rcx, qword ptr [rdi]
  lea r8, [rax + rbx]
  and ebx, 8
  mov rdx, rax
  je L36858
  lea rdx, [rax + 8]
  mov qword ptr [rax], rcx
  cmp r8, rdx
  je L36868
  .byte 0x0f,0x1f,0x40,0x00  # nop dword ptr [rax]
L36858:
  mov qword ptr [rdx], rcx
  add rdx, 0x10
  mov qword ptr [rdx - 8], rcx
  cmp r8, rdx
  jne L36858
L36868:
  mov rcx, qword ptr [rsi]
  mov rdx, qword ptr [rsi + 0x10]
  mov qword ptr [rsi], rax
  mov qword ptr [rsi + 8], r8
  mov qword ptr [rsi + 0x10], r8
  test rcx, rcx
  je L367c4
  sub rdx, rcx
  add rsp, 0x20
  pop rbx
  pop rsi
  pop rdi
  jmp _ZdlPvy
L36892:
  lea rcx, [rip + str_420d8]  # 'cannot create std::vector larger than max_size()'
  call _ZSt20__throw_length_errorPKc
  nop 

  .section ".text$_ZNSt6vector!368a0","x"
  .linkonce discard
  .p2align 4

# ---- fn_368a0  (33 bytes)
fn_368a0:
  mov rax, qword ptr [rcx]
  test rax, rax
  je L368c0
  mov rdx, qword ptr [rcx + 0x10]
  mov rcx, rax
  sub rdx, rax
  jmp _ZdlPvy
  .byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr [rax + rax]
L368c0:
  ret 

  .section ".text$_ZSt9terminatev!3e1f0","x"
  .linkonce discard
  .p2align 4

# ---- fn_3e1f0  (288 bytes)
fn_3e1f0:
  push rsi
  push rbx
  sub rsp, 0x38
  mov r9d, 1
  movsx r8d, r8b
  mov rbx, rcx
  mov rcx, rdx
  mov rdx, qword ptr [rdx + 8]
  mov dword ptr [rsp + 0x20], r8d
  xor r8d, r8d
  call _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE14_M_replace_auxEyyyc
  lea rcx, [rbx + 0x10]
  mov qword ptr [rbx], rcx
  mov rdx, qword ptr [rax]
  lea r8, [rax + 0x10]
  cmp rdx, r8
  je L3e260
  mov qword ptr [rbx], rdx
  mov rdx, qword ptr [rax + 0x10]
  mov qword ptr [rbx + 0x10], rdx
L3e235:
  mov rdx, qword ptr [rax + 8]
L3e239:
  mov qword ptr [rbx + 8], rdx
  mov qword ptr [rax], r8
  mov qword ptr [rax + 8], 0
  mov byte ptr [rax + 0x10], 0
  mov rax, rbx
  add rsp, 0x38
  pop rbx
  pop rsi
  ret 
  .byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr cs:[rax + rax]
L3e260:
  mov rdx, qword ptr [rax + 8]
  lea r9, [rdx + 1]
  cmp r9d, 8
  jae L3e2a0
  test r9b, 4
  .byte 0x0f,0x85; .long L3e2f4-.-4  # jne L3e2f4
  test r9d, r9d
  je L3e239
  movzx edx, byte ptr [rax + 0x10]
  mov byte ptr [rbx + 0x10], dl
  test r9b, 2
  je L3e235
  mov r9d, r9d
  movzx edx, word ptr [r8 + r9 - 2]
  mov word ptr [rcx + r9 - 2], dx
  mov rdx, qword ptr [rax + 8]
  jmp L3e239
  nop 
L3e2a0:
  mov rdx, qword ptr [rax + 0x10]
  mov rsi, r8
  mov qword ptr [rbx + 0x10], rdx
  mov edx, r9d
  mov r10, qword ptr [r8 + rdx - 8]
  mov qword ptr [rcx + rdx - 8], r10
  lea r10, [rbx + 0x18]
  and r10, 0xfffffffffffffff8
  sub rcx, r10
  add r9d, ecx
  sub rsi, rcx
  and r9d, 0xfffffff8
  cmp r9d, 8
  jb L3e235
  and r9d, 0xfffffff8
  xor edx, edx
L3e2dd:
  mov ecx, edx
  add edx, 8
  mov r11, qword ptr [rsi + rcx]
  mov qword ptr [r10 + rcx], r11
  cmp edx, r9d
  jb L3e2dd
  jmp L3e235
L3e2f4:
  mov edx, dword ptr [rax + 0x10]
  mov r9d, r9d
  mov dword ptr [rbx + 0x10], edx
  mov edx, dword ptr [r8 + r9 - 4]
  mov dword ptr [rcx + r9 - 4], edx
  mov rdx, qword ptr [rax + 8]
  jmp L3e239

  .section ".text$_ZStplIwSt11char_traitsIwESaIwEENSt7__cxx1112basic_stringIT_T0_T1_EES5_RKS8_!3e960","x"
  .linkonce discard
  .p2align 4

# ---- fn_3e960  (77 bytes)
fn_3e960:
  push rsi
  push rbx
  sub rsp, 0x28
  mov rbx, rcx
  mov rcx, rdx
  mov rsi, r8
  xor r8d, r8d
  mov rax, qword ptr [rbx + 8]
  mov rdx, qword ptr [rax]
  mov rax, qword ptr [rbx]
  mov rax, qword ptr [rax]
  sub rax, rdx
  cmp rax, rsi
  jb L3e9a3
  mov rax, qword ptr [rbx + 0x10]
  mov r8, rsi
  add rdx, qword ptr [rax]
  call memcpy
  mov rax, qword ptr [rbx + 8]
  mov r8d, 1
  add qword ptr [rax], rsi
L3e9a3:
  mov eax, r8d
  add rsp, 0x28
  pop rbx
  pop rsi
  ret 

  .section ".text$_ZStplIwSt11char_traitsIwESaIwEENSt7__cxx1112basic_stringIT_T0_T1_EES5_RKS8_!3e9b0","x"
  .linkonce discard
  .p2align 4

# ---- fn_3e9b0  (456 bytes)
fn_3e9b0:
  push rbx
  sub rsp, 0x10
  mov rax, qword ptr [rdx + 0x10]
  mov r11, qword ptr [rax]
  mov r9, rdx
  mov rdx, qword ptr [rax + 8]
  mov rax, qword ptr [rax + 0x10]
  mov dword ptr [rsp + 8], r8d
  movsxd r10, dword ptr [rdx]
  mov rdx, qword ptr [rax]
  cmp byte ptr [rdx], 0
  je L3eaf0
  mov rax, qword ptr [rax + 8]
  mov ebx, dword ptr [rax]
  mov eax, r8d
  cdq 
  idiv ebx
  lea eax, [rdx + rbx]
  cdq 
  idiv ebx
L3e9ed:
  mov rax, qword ptr [r9 + 8]
  mov rbx, qword ptr [r9]
  mov dword ptr [rcx + 8], 0
  movsxd rax, dword ptr [rax]
  lea rax, [rax + rax*2]
  movsxd rdx, edx
  shl rax, 2
  movq xmm1, qword ptr [rbx + rax]
  lea rbx, [r10 + r10*2]
  lea r10, [rdx + rdx*8]
  mov rdx, qword ptr [r11 + rbx*8]
  lea rdx, [rdx + r10*4]
  movq xmm0, qword ptr [rdx + rax]
  subps xmm1, xmm0
  movups xmm3, xmm1
  movups xmm0, xmm1
  movlps qword ptr [rcx], xmm1
  shufps xmm3, xmm3, 0xe5
  mulss xmm0, xmm1
  movups xmm2, xmm3
  mulss xmm2, xmm3
  addss xmm0, xmm2
  pxor xmm2, xmm2
  addss xmm0, xmm2
  sqrtss xmm0, xmm0
  comiss xmm0, dword ptr [rip + num_43078]  # 0.06
  jbe L3ea6d
  movss xmm2, dword ptr [rip + num_43078]  # 0.06
  divss xmm2, xmm0
  shufps xmm2, xmm2, 0xe0
  mulps xmm2, xmm1
  movlps qword ptr [rcx], xmm2
L3ea6d:
  mov r10, qword ptr [r9 + 0x18]
  mov dword ptr [rsp + 8], r8d
  mov rax, qword ptr [r10]
  mov rdx, qword ptr [rax + 8]
  mov r11, qword ptr [rax]
  mov rax, qword ptr [rax + 0x10]
  mov r9d, dword ptr [rdx]
  mov rdx, qword ptr [rax]
  cmp byte ptr [rdx], 0
  je L3eb20
  mov rax, qword ptr [rax + 8]
  mov ebx, dword ptr [rax]
  mov eax, r8d
  cdq 
  idiv ebx
  lea eax, [rdx + rbx]
  cdq 
  idiv ebx
L3eaa5:
  movsxd rax, r9d
  movsxd rdx, edx
  lea rax, [rax + rax*2]
  lea rdx, [rdx + rdx*8]
  mov rax, qword ptr [r11 + rax*8]
  lea rax, [rax + rdx*4]
  mov rdx, qword ptr [r10 + 0x10]
  movss xmm0, dword ptr [rax + 0x20]
  minss xmm0, dword ptr [rax + 8]
  movsxd rdx, dword ptr [rdx]
  mov rax, qword ptr [r10 + 8]
  subss xmm0, dword ptr [rax + rdx*4]
  xorps xmm0, xmmword ptr [rip + num_43020]  # -0
  mov rax, rcx
  movss dword ptr [rcx + 8], xmm0
  add rsp, 0x10
  pop rbx
  ret 
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L3eaf0:
  mov rax, qword ptr [rax + 0x10]
  mov dword ptr [rsp + 0xc], 0
  lea rbx, [rsp + 8]
  mov edx, dword ptr [rax]
  mov eax, r8d
  sub edx, 1
  test r8d, r8d
  js L3eb68
  cmp edx, eax
  jl L3e9ed
L3eb16:
  mov edx, dword ptr [rbx]
  jmp L3e9ed
  nop dword ptr [rax]
L3eb20:
  mov rax, qword ptr [rax + 0x10]
  mov dword ptr [rsp + 0xc], 0
  mov edx, dword ptr [rax]
  lea rax, [rsp + 8]
  sub edx, 1
  test r8d, r8d
  js L3eb50
  cmp edx, r8d
  jl L3eaa5
L3eb44:
  mov edx, dword ptr [rax]
  jmp L3eaa5
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L3eb50:
  xor r8d, r8d
  lea rax, [rsp + 0xc]
  cmp edx, r8d
  jge L3eb44
  jmp L3eaa5
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L3eb68:
  xor eax, eax
  lea rbx, [rsp + 0xc]
  cmp edx, eax
  jge L3eb16
  jmp L3e9ed

  .section ".text$_ZStplIwSt11char_traitsIwESaIwEENSt7__cxx1112basic_stringIT_T0_T1_EES5_RKS8_!3eb80","x"
  .linkonce discard
  .p2align 4

# ---- fn_3eb80  (185 bytes)
fn_3eb80:
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x20
  mov rbx, qword ptr [rcx]
  mov rax, qword ptr [rbx + 0x18]
  mov r14, rdx
  mov rdx, qword ptr [rbx + 0x20]
  mov r13, rcx
  mov rbp, r8
  mov r12, rdx
  sub r12, rax
  sar r12, 2
  cmp rdx, rax
  je L3ec28
  mov rcx, r14
  call strlen
  mov rsi, qword ptr [rbx]
  xor ebx, ebx
  mov rdi, rax
  jmp L3ebd5
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L3ebc8:
  add rbx, 1
  add rsi, 0x20
  cmp rbx, r12
  jae L3ec28
L3ebd5:
  cmp qword ptr [rsi + 8], rdi
  jne L3ebc8
  mov rcx, qword ptr [rsi]
  test rdi, rdi
  je L3ebf2
  mov r8, rdi
  mov rdx, r14
  call memcmp
  test eax, eax
  jne L3ebc8
L3ebf2:
  mov rdx, qword ptr [r13 + 8]
  lea rax, [rbx + rbx*2]
  mov rcx, qword ptr [rdx]
  lea rax, [rcx + rax*4]
  mov rdx, qword ptr [rax]
  mov qword ptr [rbp], rdx
  mov eax, dword ptr [rax + 8]
  mov dword ptr [rbp + 8], eax
  mov eax, 1
  add rsp, 0x20
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  ret 
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L3ec28:
  xor eax, eax
  add rsp, 0x20
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  ret 

  .section ".text$_ZStplIwSt11char_traitsIwESaIwEENSt7__cxx1112basic_stringIT_T0_T1_EES5_RKS8_!3ec40","x"
  .linkonce discard
  .p2align 4

# ---- fn_3ec40  (723 bytes)
fn_3ec40:
  sub rsp, 0xb8
  movups xmmword ptr [rsp + 0x10], xmm6
  movups xmmword ptr [rsp + 0x20], xmm7
  movups xmmword ptr [rsp + 0x30], xmm8
  movups xmmword ptr [rsp + 0x40], xmm9
  movups xmmword ptr [rsp + 0x50], xmm10
  movups xmmword ptr [rsp + 0x60], xmm11
  movups xmmword ptr [rsp + 0x70], xmm12
  movups xmmword ptr [rsp + 0x80], xmm13
  movups xmmword ptr [rsp + 0x90], xmm14
  movups xmmword ptr [rsp + 0xa0], xmm15
  mov rdx, qword ptr [r9 + 8]
  movss xmm8, dword ptr [r8]
  movss xmm7, dword ptr [r8 + 4]
  movss xmm6, dword ptr [r8 + 8]
  movd xmm10, edx
  movq xmm5, rdx
  shufps xmm5, xmm5, 0x55
  movdqu xmm1, xmm5
  mov rax, rcx
  mov rcx, qword ptr [r9]
  mov r9, qword ptr [rsp + 0xe0]
  movd xmm9, ecx
  movq xmm2, rcx
  subss xmm8, dword ptr [r9]
  shufps xmm2, xmm2, 0x55
  movups xmm0, xmm9
  movups xmm3, xmm2
  subss xmm7, dword ptr [r9 + 4]
  mulss xmm3, xmm2
  subss xmm6, dword ptr [r9 + 8]
  mulss xmm0, xmm9
  addss xmm0, xmm3
  movups xmm3, xmm10
  mulss xmm3, xmm10
  addss xmm0, xmm3
  movups xmm3, xmm5
  mulss xmm3, xmm5
  addss xmm0, xmm3
  sqrtss xmm0, xmm0
  comiss xmm0, dword ptr [rip + num_43010]  # 1e-06
  jbe L3eed0
  divss xmm9, xmm0
  pxor xmm12, xmm12
  movups xmm3, xmm8
  movss xmm11, dword ptr [rip + num_43020]  # -0
  movups xmm15, xmm6
  divss xmm1, xmm0
  movups xmm14, xmm9
  xorps xmm14, xmm11
  movups xmm4, xmm14
  mulss xmm4, xmm12
  divss xmm2, xmm0
  mulss xmm3, xmm1
  mulss xmm15, xmm1
  addss xmm4, xmm3
  movups xmm3, xmm7
  mulss xmm3, xmm1
  divss xmm10, xmm0
  movups xmm0, xmm1
  mulss xmm0, xmm12
  movups xmm13, xmm2
  xorps xmm13, xmm11
  movups xmm5, xmm13
  mulss xmm5, xmm12
  movss dword ptr [rsp + 0xc], xmm5
  xorps xmm11, xmm10
  mulss xmm12, xmm11
L3ed90:
  movups xmm5, xmm6
  mulss xmm5, xmm13
  addss xmm5, xmm4
  movups xmm4, xmm7
  mulss xmm4, xmm11
  subss xmm5, xmm4
  movups xmm4, xmm6
  mulss xmm4, xmm14
  mulss xmm6, xmm11
  subss xmm3, xmm4
  movups xmm4, xmm8
  addss xmm3, dword ptr [rsp + 0xc]
  mulss xmm4, xmm11
  movups xmm11, xmmword ptr [rsp + 0x60]
  addss xmm3, xmm4
  movups xmm4, xmm7
  mulss xmm4, xmm14
  mulss xmm7, xmm13
  addss xmm4, xmm15
  movups xmm15, xmm8
  mulss xmm8, xmm14
  movups xmm14, xmmword ptr [rsp + 0x90]
  mulss xmm15, xmm13
  movups xmm13, xmmword ptr [rsp + 0x80]
  subss xmm0, xmm8
  movups xmm8, xmmword ptr [rsp + 0x30]
  subss xmm4, xmm15
  movups xmm15, xmmword ptr [rsp + 0xa0]
  subss xmm0, xmm7
  movups xmm7, xmm1
  mulss xmm7, xmm5
  addss xmm4, xmm12
  movups xmm12, xmmword ptr [rsp + 0x70]
  subss xmm0, xmm6
  movups xmm6, xmm0
  mulss xmm6, xmm9
  addss xmm6, xmm7
  movups xmm7, xmm3
  mulss xmm7, xmm10
  addss xmm6, xmm7
  movups xmm7, xmm4
  mulss xmm7, xmm2
  subss xmm6, xmm7
  movups xmm7, xmm5
  mulss xmm7, xmm10
  mulss xmm5, xmm2
  movss dword ptr [rax], xmm6
  movups xmm6, xmm0
  mulss xmm6, xmm2
  mulss xmm0, xmm10
  movups xmm10, xmmword ptr [rsp + 0x50]
  subss xmm6, xmm7
  movups xmm7, xmm1
  mulss xmm7, xmm3
  addss xmm0, xmm5
  mulss xmm3, xmm9
  mulss xmm1, xmm4
  addss xmm6, xmm7
  movups xmm7, xmm4
  mulss xmm7, xmm9
  subss xmm0, xmm3
  movups xmm9, xmmword ptr [rsp + 0x40]
  addss xmm0, xmm1
  addss xmm6, xmm7
  movups xmm7, xmmword ptr [rsp + 0x20]
  movss dword ptr [rax + 8], xmm0
  movss dword ptr [rax + 4], xmm6
  movups xmm6, xmmword ptr [rsp + 0x10]
  add rsp, 0xb8
  ret 
  .byte 0x66,0x90  # nop 
L3eed0:
  movss xmm12, dword ptr [rip + num_43020]  # -0
  pxor xmm0, xmm0
  movups xmm15, xmm6
  movups xmm3, xmm7
  movss xmm1, dword ptr [rip + num_4303c]  # 1
  movups xmm4, xmm8
  movups xmm10, xmm0
  movups xmm2, xmm0
  movss dword ptr [rsp + 0xc], xmm12
  movups xmm11, xmm12
  movups xmm13, xmm12
  movups xmm14, xmm12
  movups xmm9, xmm0
  jmp L3ed90

  .section ".text$_ZStplIwSt11char_traitsIwESaIwEENSt7__cxx1112basic_stringIT_T0_T1_EES5_RKS8_!3ef20","x"
  .linkonce discard
  .p2align 4

# ---- fn_3ef20  (177 bytes)
fn_3ef20:
  push r14
  push r13
  push r12
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x20
  mov rax, qword ptr [rcx]
  movzx r12d, word ptr [rax]
  mov r13, rcx
  mov r14, rdx
  mov rbp, r8
  test r12w, r12w
  je L3efc0
  mov rcx, rdx
  xor ebx, ebx
  call strlen
  mov rdi, rax
  mov rax, qword ptr [r13 + 8]
  mov rsi, qword ptr [rax + 0x48]
  jmp L3ef6d
  .byte 0x0f,0x1f,0x44,0x00,0x00  # nop dword ptr [rax + rax]
L3ef60:
  add rbx, 1
  add rsi, 0x20
  cmp ebx, r12d
  jae L3efc0
L3ef6d:
  cmp qword ptr [rsi + 8], rdi
  jne L3ef60
  mov rcx, qword ptr [rsi]
  test rdi, rdi
  je L3ef8a
  mov r8, rdi
  mov rdx, r14
  call memcmp
  test eax, eax
  jne L3ef60
L3ef8a:
  mov rdx, qword ptr [r13 + 0x10]
  lea rax, [rbx + rbx*2]
  mov rcx, qword ptr [rdx]
  lea rax, [rcx + rax*4]
  mov rdx, qword ptr [rax]
  mov qword ptr [rbp], rdx
  mov eax, dword ptr [rax + 8]
  mov dword ptr [rbp + 8], eax
  mov eax, 1
  add rsp, 0x20
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  ret 
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L3efc0:
  xor eax, eax
  add rsp, 0x20
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  pop r12
  pop r13
  pop r14
  ret 

  .section ".text$_ZStplIwSt11char_traitsIwESaIwEENSt7__cxx1112basic_stringIT_T0_T1_EES5_RKS8_!3efe0","x"
  .linkonce discard
  .p2align 4

# ---- fn_3efe0  (368 bytes)
fn_3efe0:
  push rbp
  push rdi
  push rsi
  push rbx
  sub rsp, 0x18
  mov r8, qword ptr [rdx]
  mov r11, qword ptr [rdx + 8]
  add r11, r8
  cmp r8, r11
  je L3f138
  mov r9, r8
  xor edx, edx
  jmp L3f00b
  .byte 0x66,0x0f,0x1f,0x44,0x00,0x00  # nop word ptr [rax + rax]
L3f008:
  mov r9, rax
L3f00b:
  movsx r10d, byte ptr [r9]
  mov eax, r10d
  lea ebx, [r10 - 0x41]
  add r10d, 0x20
  movzx eax, al
  cmp bl, 0x19
  cmovbe eax, r10d
  add eax, edx
  mov edx, eax
  shl edx, 0xa
  add edx, eax
  mov eax, edx
  shr eax, 6
  xor edx, eax
  lea rax, [r9 + 1]
  cmp r11, rax
  jne L3f008
  lea edx, [rdx + rdx*8]
  mov eax, edx
  shr eax, 0xb
  xor eax, edx
  mov edx, eax
  shl edx, 0xf
  add eax, edx
  xor edx, edx
  mov dword ptr [rsp + 8], eax
  jmp L3f063
  .byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00  # nop word ptr cs:[rax + rax]
L3f060:
  mov r8, rax
L3f063:
  movsx r10d, byte ptr [r8]
  shl edx, 4
  mov eax, r10d
  lea r11d, [r10 - 0x61]
  sub r10d, 0x20
  movzx eax, al
  cmp r11b, 0x19
  cmovbe eax, r10d
  add eax, edx
  mov edx, eax
  shr edx, 0x18
  and edx, 0xf0
  xor edx, eax
  lea rax, [r8 + 1]
  and edx, 0xfffffff
  cmp r8, r9
  jne L3f060
  mov eax, edx
  imul rax, rax, 0x405cc5b9
  shr rax, 0x2e
  imul eax, eax, 0xfe8f
  sub edx, eax
  add edx, 0x170
L3f0b9:
  mov rax, qword ptr [rcx]
  mov dword ptr [rsp + 0xc], edx
  lea r10, [rsp + 8]
  lea rdi, [rsp + 0x10]
  mov rbx, qword ptr [rax + 8]
  mov rsi, qword ptr [rax]
  mov r11, rbx
  sub r11, rsi
  mov rbp, r11
  sar rbp, 3
L3f0de:
  mov r9d, dword ptr [r10]
  mov r8, rsi
  test r11, r11
  jle L3f117
  mov rax, rbp
  jmp L3f0f8
  .byte 0x66,0x90  # nop 
L3f0f0:
  mov rax, rdx
  test rax, rax
  jle L3f117
L3f0f8:
  mov rdx, rax
  sar rdx, 1
  lea rcx, [r8 + rdx*8]
  cmp dword ptr [rcx], r9d
  jae L3f0f0
  sub rax, rdx
  lea r8, [rcx + 8]
  sub rax, 1
  test rax, rax
  jg L3f0f8
L3f117:
  cmp rbx, r8
  je L3f121
  cmp r9d, dword ptr [r8]
  je L3f14a
L3f121:
  add r10, 4
  cmp r10, rdi
  jne L3f0de
  mov eax, 0xffffffff
L3f12f:
  add rsp, 0x18
  pop rbx
  pop rsi
  pop rdi
  pop rbp
  ret 
L3f138:
  mov dword ptr [rsp + 8], 0
  mov edx, 0x170
  jmp L3f0b9
L3f14a:
  mov eax, dword ptr [r8 + 4]
  jmp L3f12f

  .section .text.startup,"x"
  .p2align 4

# ---- static_init  (308 bytes)
static_init:
  push rsi
  push rbx
  sub rsp, 0x38
  movups xmmword ptr [rsp + 0x20], xmm6
  lea rax, [rip + var_c6110]
  lea rcx, [rip + fn_2c40]
  mov qword ptr [rip + var_c6108], 0
  mov qword ptr [rip + var_c6100], rax
  xor eax, eax
  lea rbx, [rip + var_65bf4]
  mov word ptr [rip + var_c6110], ax
  lea rsi, [rbx + 0x70ca0]
  call atexit
  movups xmm6, xmmword ptr [rip + num_43030]  # 0
L3fd1e:
  lea r8, [rbx - 0x107b4]
  movups xmmword ptr [rbx - 0x10410], xmm6
  lea rax, [rbx - 0x10400]
  mov dword ptr [rbx - 0x107b4], 0
  lea rdx, [rbx - 0xfa10]
L3fd44:
  movups xmmword ptr [rax], xmm6
  add rax, 0x30
  movups xmmword ptr [rax - 0x20], xmm6
  movups xmmword ptr [rax - 0x10], xmm6
  cmp rax, rdx
  jne L3fd44
  lea rax, [rbx - 0xfa00]
L3fd5f:
  movups xmmword ptr [rax - 0x10], xmm6
  mov rdx, rax
  lea rcx, [rax + 0x9f0]
L3fd6d:
  movups xmmword ptr [rdx], xmm6
  add rdx, 0x30
  movups xmmword ptr [rdx - 0x20], xmm6
  movups xmmword ptr [rdx - 0x10], xmm6
  cmp rcx, rdx
  jne L3fd6d
  add rax, 0xa00
  cmp rbx, rax
  jne L3fd5f
  lea rcx, [r8 + 0x107a4]
  xor edx, edx
  mov r8d, 0xbb80
  add rbx, 0x1c328
  call memset
  cmp rbx, rsi
  jne L3fd1e
  lea rcx, [rip + free_clip]
  call atexit
  lea rcx, [rip + var_51360]
  call __gthr_win32_mutex_init_function
  lea rcx, [rip + fn_1430]
  call atexit
  lea rcx, [rip + fn_5340]
  call atexit
  lea rcx, [rip + fn_5460]
  call atexit
  nop 
  movups xmm6, xmmword ptr [rsp + 0x20]
  lea rcx, [rip + fn_5220]
  add rsp, 0x38
  pop rbx
  pop rsi
  jmp atexit

  .section .ctors,"w"
  .p2align 3
  .quad static_init

  .section .rdata,"dr"
  .p2align 5
str_42000:
  .asciz "basic_string: construction from null is not valid"
str_42032:
  .short 118,105,99,101,116,119,105,99,101,46,97,115,105,0  # L'vicetwice.asi'
str_4204e:
  .short 92,47,0  # L'\\/'
str_42054:
  .asciz "basic_string::erase"
str_42068:
  .asciz "%s: __pos (which is %zu) > this->size() (which is %zu)"
  .zero 1
str_420a0:
  .short 118,105,99,101,116,119,105,99,101,42,46,97,115,105,0  # L'vicetwice*.asi'
str_420be:
  .asciz "basic_string::append"
  .zero 5
str_420d8:
  .asciz "cannot create std::vector larger than max_size()"
str_42109:
  .asciz "skel_l_thigh"
str_42116:
  .asciz "skel_r_thigh"
str_42123:
  .asciz "skel_l_hand"
str_4212f:
  .asciz "skel_l_foot"
str_4213b:
  .asciz "skel_r_hand"
str_42147:
  .asciz "skel_l_toe0"
str_42153:
  .asciz "skel_r_foot"
str_4215f:
  .asciz "skel_r_toe0"
str_4216b:
  .asciz "[%s] "
str_42171:
  .asciz "the code is not readable"
str_4218a:
  .asciz "could not ready the jump"
str_421a3:
  .asciz "no memory near the code"
  .zero 5
str_421c0:
  .asciz "the code is not what this build has"
str_421e4:
  .asciz " (on top of another mod's)"
num_421ff:
  .zero 1
str_42200:
  .asciz "tried too often this session"
  .zero 3
str_42220:
  .asciz "the code could not be changed just now"
str_42247:
  .asciz "hook in at +%08X%s"
str_4225a:
  .asciz "CustomAnim"
str_42265:
  .asciz "0.4"
str_42269:
  .asciz "EmoteWheel"
str_42274:
  .short 67,117,115,116,111,109,65,110,105,109,0  # L'CustomAnim'
str_4228a:
  .byte 0x5c
  .zero 3
str_4228e:
  .short 115,101,116,116,105,110,103,115,46,105,110,105,0  # L'settings.ini'
str_422a8:
  .short 111,102,102,0  # L'off'
str_422b0:
  .short 107,101,121,0  # L'key'
str_422b8:
  .short 100,117,109,112,0  # L'dump'
  .zero 6
str_422c8:
  .asciz "test key is on (key number %d)"
str_422e7:
  .asciz "test key is off"
str_422f7:
  .asciz "PLAYER::PLAYER_PED_ID"
str_4230d:
  .asciz "native not found: %s"
str_42322:
  .asciz "PED::IS_PED_ON_FOOT"
str_42336:
  .asciz "PED::IS_PED_DEAD_OR_DYING"
str_42350:
  .asciz "PED::IS_PED_RAGDOLL"
str_42364:
  .asciz "ENTITY::IS_ENTITY_IN_AIR"
str_4237d:
  .asciz "skel_l_"
str_42385:
  .asciz "skel_r_"
str_4238d:
  .asciz "forearm"
str_42395:
  .asciz "hand"
str_4239a:
  .asciz "finger21"
str_423a3:
  .asciz "thigh"
str_423a9:
  .asciz "calf"
str_423ae:
  .asciz "foot"
str_423b3:
  .asciz "finger"
  .zero 6
str_423c0:
  .asciz "the ped lookup code is not what this build has"
str_423ef:
  .asciz "not playing: %s"
str_423ff:
  .asciz "not standing on foot"
str_42414:
  .asciz "no skeleton"
str_42420:
  .asciz "hook at +%08X left in, passing through"
str_42447:
  .asciz "vector::_M_realloc_insert"
str_42461:
  .asciz "vector::_M_default_append"
str_4247b:
  .asciz "not an EWAN file"
str_4248c:
  .asciz "header cut short"
str_4249d:
  .asciz "unknown version"
str_424ad:
  .asciz "header out of range"
  .zero 7
str_424c8:
  .asciz "file size does not match its header"
str_424ec:
  .asciz "a bone is listed twice"
  .zero 5
str_42508:
  .asciz "source_hip_height out of range"
str_42527:
  .asciz "rest_dir is not a unit vector"
  .zero 3
str_42548:
  .asciz "a key has a bad rotation or place"
  .zero 6
str_42570:
  .asciz "size out of range or unreadable"
str_42590:
  .short 114,98,0  # L'rb'
str_42596:
  .asciz "can't open %ls"
str_425a5:
  .asciz "%ls: %s"
str_425ad:
  .asciz "basic_string::substr"
str_425c2:
  .short 42,46,101,119,97,110,0  # L'*.ewan'
str_425d0:
  .asciz "no .ewan files in plugins\\CustomAnim"
str_425f5:
  .asciz "upperarm"
str_425fe:
  .asciz "skel_spine_root"
str_4260e:
  .asciz "+Y"
str_42611:
  .asciz "-Y"
str_42614:
  .byte 0x3f
  .zero 1
str_42616:
  .asciz "turned half round"
str_42628:
  .asciz "used as it is"
str_42636:
  .asciz ", not on this body:"
  .zero 6
str_42650:
  .asciz "not playing: the game image was not found"
  .zero 6
str_42680:
  .asciz "asking for the clip took %.2f ms of a game tick"
str_426b0:
  .asciz "the body keeps changing"
str_426c8:
  .asciz "rest pose faces %s, so the clip is %s; the drawn body faces %s"
str_42707:
  .byte 0x20
  .zero 8
str_42710:
  .asciz "playing %ls: %.1f s, %d of %u bones found, leg ratio %.2f%s%s"
str_4274e:
  .asciz "stopped: the body changed"
str_42768:
  .asciz "timing, ms: file check %.2f | on game ticks: ask %.2f, start %.2f, first poses %.2f | on our own thread: wait %.2f, load %.2f, read body %.2f, dump %.2f, fit clip %.2f, hooks %.2f (game paused %.2f) | asked to playing %.1f"
  .zero 1
str_42848:
  .asciz "%.1f s in, %u writes, %u refused, bones a write %u then %u, slowest tick %.2f ms"
str_42899:
  .asciz "ik_r_foot"
str_428a3:
  .asciz "ik_l_foot"
str_428ad:
  .asciz "toe0"
str_428b2:
  .asciz "the rig is incomplete"
str_428c8:
  .asciz "skel_pelvis"
  .zero 4
str_428d8:
  .asciz "too few of the clip's bones are on this body"
str_42905:
  .asciz "too many bones"
  .zero 4
str_42918:
  .asciz "a bone comes before its parent"
  .zero 1
str_42938:
  .asciz "the body's hip height reads wrong"
  .zero 6
str_42960:
  .asciz "can't tell which way the body's rest pose faces"
str_42990:
  .asciz "_hand"
str_42996:
  .asciz "_finger"
str_4299e:
  .asciz "skeleton header unreadable"
str_429b9:
  .asciz "bone counts out of range"
str_429d2:
  .asciz "parent table unreadable"
str_429ea:
  .asciz "bone list unreadable"
str_429ff:
  .asciz "parents are not in order"
str_42a18:
  .asciz "skel_root"
str_42a22:
  .asciz "skel_neck0"
str_42a2d:
  .asciz "skel_neck1"
str_42a38:
  .asciz "skel_neck2"
str_42a43:
  .asciz "skel_head"
str_42a4d:
  .asciz "skel_spine"
str_42a58:
  .asciz "clavicle"
str_42a61:
  .asciz "_calf"
str_42a67:
  .asciz "skel_"
str_42a6d:
  .asciz "_foot"
str_42a73:
  .asciz "_forearm"
  .zero 4
str_42a80:
  .asciz "the bone list's parents don't match the parent table"
  .zero 3
str_42ab8:
  .asciz "the bone list's rest pose reads wrong"
  .zero 2
str_42ae0:
  .asciz "bone names could not be proven"
  .zero 1
str_42b00:
  .asciz "the drawn body could not be read"
  .zero 7
str_42b28:
  .asciz "rest pose lengths don't match the drawn body"
str_42b55:
  .asciz "a main bone is missing"
  .zero 4
str_42b70:
  .asciz "the rest pose does not stand upright"
  .zero 3
str_42b98:
  .asciz "can't tell which way the rest pose faces"
str_42bc1:
  .asciz "yes"
str_42bc5:
  .asciz "all checks passed"
  .zero 1
str_42bd8:
  .short 115,107,101,108,101,116,111,110,46,116,120,116,0  # L'skeleton.txt'
str_42bf2:
  .short 119,98,0  # L'wb'
str_42bf8:
  .asciz "# skeleton of the player ped, build 1.0.2.1. usable: %s\n# def_bones %u shared %u total %u | text names %d, proven by hash table %d, parent mismatches %d, bad rest %d, worst length gap %.4f m\n# rest pose faces %s, drawn body faces %s, feet height difference %.3f m\n"
str_42d01:
  .asciz "compose"
str_42d09:
  .asciz "drivers"
str_42d11:
  .asciz "# %s starts"
str_42d1d:
  .asciz " %02X"
str_42d23:
  .byte 0x0a
  .zero 1
str_42d25:
  .asciz "def"
str_42d29:
  .asciz "# raw %s"
str_42d32:
  .asciz " %08X"
str_42d38:
  .asciz "bone"
  .zero 3
str_42d40:
  .asciz "index\tparent\tname\tjoaat32\trest_local_quat_xyzw\trest_local_pos\tlive_local_quat_xyzw\tlive_local_pos\tlive_body_quat_xyzw\tlive_body_pos\n"
  .zero 3
str_42dc8:
  .asciz "%zu\t%d\t%s\t%08X\t%.6f %.6f %.6f %.6f\t%.5f %.5f %.5f"
  .zero 6
str_42e00:
  .asciz "\t%.6f %.6f %.6f %.6f\t%.5f %.5f %.5f"
str_42e24:
  .asciz "skeleton.txt written: %s"
  .zero 3
str_42e40:
  .asciz "more bones in the list than the body shares"
  .zero 4
str_42e70:
  .asciz "this build of the game is not known: doing nothing"
str_42ea3:
  .asciz "game found, build matches"
  .zero 3
str_42ec0:
  .asciz "the co-op mod is here, so the hooks wait for the first play"
  .zero 4
str_42f00:
  .asciz "hooks not in yet, next try at the first play: %s"
  .zero 7
str_42f38:
  .asciz "hooks ready ahead of time: %.1f ms, game paused %.2f ms, %d threads"
num_42f7c:
  .zero 4
str_42f80:
  .asciz "plugin"
  .zero 9
num_42f90:
  .long 0x56415741
  .long 0x54415541
  .long 0x53555756
  .long 0xc8ec8148  # -484362
  .zero 16
num_42fb0:
  .long 0x56415741
  .long 0x54415541
  .long 0x53555756
  .long 0x28ec8148
  .long 0x00000001
  .zero 12
  .long 0xec834856
  .long 0xce894820
  .long 0x000043e8
  .long 0xc0854800  # -4.16504
  .long 0xec834856
  .long 0x8f86e820
  .long 0x8548fb1c
  .long 0x481e74c0  # 162259
num_42ff0:
  .zero 6
  .byte 0xf0
  .byte 0x3f
num_42ff8:
  .zero 5
  .byte 0x40
  .byte 0x8f
  .byte 0x40
num_43000:
  .long 0x00000130
  .long 0x00000002
num_43008:
  .long 0x00000130
  .long 0x00000003
num_43010:
  .long 0x358637bd  # 1e-06
  .zero 4
num_43018:
  .long 0x80000000
  .long 0x80000000
num_43020:
  .long 0x80000000
  .zero 12
num_43030:
  .zero 12
num_4303c:
  .long 0x3f800000  # 1
num_43040:
  .long 0x47ae147b  # 89129
  .long 0x3f947ae1  # 1.16
num_43048:
  .long 0x11111111
  .long 0x3f911111  # 1.13333
num_43050:
  .zero 5
  .byte 0x80
  .byte 0x45
  .byte 0x40
num_43058:
  .long 0x3f4ccccd  # 0.8
num_4305c:
  .long 0x3f99999a  # 1.2
num_43060:
  .long 0x7fffffff
  .zero 12
num_43070:
  .long 0x7f7fffff
num_43074:
  .long 0x41200000  # 10
num_43078:
  .long 0x3d75c28f  # 0.06
num_4307c:
  .long 0x3dcccccd  # 0.1
num_43080:
  .long 0xffffffff
  .long 0x00000001
num_43088:
  .long 0x43700000  # 240
num_4308c:
  .long 0x3d4ccccd  # 0.05
num_43090:
  .long 0x41a00000  # 20
num_43094:
  .long 0x38d1b717  # 0.0001
num_43098:
  .long 0x40800000  # 4
num_4309c:
  .long 0x42c80000  # 100
num_430a0:
  .long 0x00000001
  .long 0x00000001
num_430a8:
  .long 0x3f800000  # 1
  .zero 4
num_430b0:
  .long 0x3ca3d70a  # 0.02
num_430b4:
  .long 0x3e19999a  # 0.15
num_430b8:
  .long 0x3f333333  # 0.7
num_430bc:
  .long 0x3fa66666  # 1.3
num_430c0:
  .long 0x40400000  # 3
num_430c4:
  .long 0x3fc00000  # 1.5
num_430c8:
  .long 0x2edbe6ff
num_430cc:
  .long 0x3f7f7cee  # 0.998
num_430d0:
  .long 0x3c23d70a  # 0.01
num_430d4:
  .long 0x3c75c28f  # 0.015
num_430d8:
  .long 0x3727c5ac  # 1e-05
num_430dc:
  .long 0xbf7fbe77  # -0.999
num_430e0:
  .long 0x3ed55555  # 0.416667
  .zero 4
num_430e8:
  .zero 7
  .byte 0x40
num_430f0:
  .long 0xaaaaaaab
  .long 0x3fdaaaaa  # 1.70833
num_430f8:
  .long 0x3eb33333  # 0.35
  .zero 4
str_43100:
  .long 0x00000057
  .long 0x00000041
  .long 0x00000053
  .long 0x00000044
num_43110:
  .zero 6
  .byte 0x08
  .byte 0x40
num_43118:
  .long 0xffffffff
  .long 0xffffffff
str_43120:
  .asciz "(knN"
  .zero 3
num_43128:
  .long 0x3f000000  # 0.5
  .long 0x3f000000  # 0.5
num_43130:
  .long 0x3df5c28f  # 0.12
num_43134:
  .long 0x3a83126f  # 0.001
num_43138:
  .long 0x3e4ccccd  # 0.2
  .zero 4
num_43140:
  .long 0x3e800000  # 0.25
  .long 0x3e800000  # 0.25
num_43148:
  .long 0x3da3d70a  # 0.08
num_4314c:
  .long 0xbda3d70a  # -0.08
num_43150:
  .long 0x3ecccccd  # 0.4
num_43154:
  .long 0x3fcccccd  # 1.6
num_43158:
  .long 0x3c0efa39  # 0.00872665
  .zero 4
num_43160:
  .zero 4
num_43164:
  .long 0xbf800000  # -1
num_43168:
  .long 0x3f75c28f  # 0.96
num_4316c:
  .long 0x3f851eb8  # 1.04
num_43170:
  .long 0x3cf5c28f  # 0.03
num_43174:
  .long 0x3f8ccccd  # 1.1
num_43178:
  .long 0x400ccccd  # 2.2
num_4317c:
  .long 0x3fb33333  # 1.4

  .data
  .p2align 5
data_41020:
  .long 0x00000100
  .zero 4
  .long 0x00000008
  .zero 20
data_41040:
  .long 0x00000004
  .zero 4
  .long 0x00000004
  .zero 12
  .quad num_42f7c
data_41060:
  .long 0x048b3530
  .zero 4
  .quad num_42f90
  .quad fn_39a0
  .quad var_553f8
  .zero 24
data_41098:
  .zero 8
data_410a0:
  .long 0x04da5740
  .zero 4
  .quad num_42fb0
  .quad fn_3a10
  .quad var_553f0
  .zero 24
data_410d8:
  .zero 8
data_410e0:
  .long 0xffffffff
  .zero 12

  .bss
  .p2align 5
var_51020:
  .zero 104
var_51088:
  .zero 8
var_51090:
  .zero 8
var_51098:
  .zero 8
var_510a0:
  .zero 8
var_510a8:
  .zero 24
var_510c0:
  .zero 8
var_510c8:
  .zero 568
var_51300:
  .zero 24
var_51318:
  .zero 8
var_51320:
  .zero 8
var_51328:
  .zero 4
var_5132c:
  .zero 4
var_51330:
  .zero 4
var_51334:
  .zero 4
var_51338:
  .zero 8
var_51340:
  .zero 8
var_51348:
  .zero 24
var_51360:
  .zero 40
var_51388:
  .zero 8
var_51390:
  .zero 1
var_51391:
  .zero 7
var_51398:
  .zero 8
var_513a0:
  .zero 8
var_513a8:
  .zero 8
var_513b0:
  .zero 8
var_513b8:
  .zero 8
var_513c0:
  .zero 24
var_513d8:
  .zero 8
var_513e0:
  .zero 16384
var_553e0:
  .zero 8
var_553e8:
  .zero 8
var_553f0:
  .zero 8
var_553f8:
  .zero 8
var_55400:
  .zero 8
var_55408:
  .zero 8
var_55410:
  .zero 4
var_55414:
  .zero 4
var_55418:
  .zero 4
var_5541c:
  .zero 4
var_55420:
  .zero 32
var_55440:
  .zero 67508
var_65bf4:
  .zero 394476
var_c60e0:
  .zero 8
var_c60e8:
  .zero 8
var_c60f0:
  .zero 4
var_c60f4:
  .zero 12
var_c6100:
  .zero 8
var_c6108:
  .zero 8
var_c6110:
  .zero 16
var_c6120:
  .zero 8
var_c6128:
  .zero 8
var_c6130:
  .zero 8
var_c6138:
  .zero 8
var_c6140:
  .zero 8
var_c6148:
  .zero 8

  .section ".rdata$_ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE","dr"
  .linkonce same_size
  .p2align 5
TSM_47260:
  .asciz "St11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE"

  .section ".rdata$_ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE","dr"
  .linkonce same_size
  .p2align 3
TIM_46d40:
  .quad _ZTVN10__cxxabiv117__class_type_infoE+16
  .quad TSM_47260

  .section ".rdata$_ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE","dr"
  .linkonce same_size
  .p2align 5
TSB_473c0:
  .asciz "St16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE"

  .section ".rdata$_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE","dr"
  .linkonce same_size
  .p2align 4
TIB_46e90:
  .quad _ZTVN10__cxxabiv120__si_class_type_infoE+16
  .quad TSB_473c0
  .quad TIM_46d40

  .section ".rdata$_ZTSSt23_Sp_counted_ptr_inplaceIN4ewan4ClipESaIvELN9__gnu_cxx12_Lock_policyE2EE","dr"
  .linkonce same_size
  .p2align 5
TSC_47460:
  .asciz "St23_Sp_counted_ptr_inplaceIN4ewan4ClipESaIvELN9__gnu_cxx12_Lock_policyE2EE"
  .zero 1

  .section ".rdata$_ZTISt23_Sp_counted_ptr_inplaceIN4ewan4ClipESaIvELN9__gnu_cxx12_Lock_policyE2EE","dr"
  .linkonce same_size
  .p2align 4
TIC_46f00:
  .quad _ZTVN10__cxxabiv120__si_class_type_infoE+16
  .quad TSC_47460
  .quad TIB_46e90

  .section ".rdata$_ZTVSt23_Sp_counted_ptr_inplaceIN4ewan4ClipESaIvELN9__gnu_cxx12_Lock_policyE2EE","dr"
  .linkonce same_size
  .p2align 4
VTC:
  .zero 8
  .quad TIC_46f00
  .quad ClipPtr_dtor
  .quad ClipPtr_destroy
  .quad ClipPtr_dispose
  .quad ClipPtr_delete
  .quad ClipPtr_get_deleter

  .section ".rdata$_ZTSSt19_Sp_make_shared_tag","dr"
  .linkonce same_size
  .p2align 4
TSG_47420:
  .long 0x39317453  # 0.000169234
  .long 0x5f70535f
  .long 0x656b616d
  .long 0x6168735f
  .long 0x5f646572
  .byte 0x74
  .byte 0x61
  .byte 0x67

  .section ".rdata$_ZTISt19_Sp_make_shared_tag","dr"
  .linkonce same_size
  .p2align 3
  .globl _ZTISt19_Sp_make_shared_tag
_ZTISt19_Sp_make_shared_tag:
  .quad _ZTVN10__cxxabiv117__class_type_infoE+16
  .quad TSG_47420

  .section ".rdata$_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag","dr"
  .linkonce same_size
  .p2align 3
  .globl _ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag
_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag:
  .zero 16

  .section ".rdata$_ZZN4ewan3fitE","dr"
  .linkonce same_size
  .p2align 5
fit_table_47b80:
  .zero 6
  .byte 0xa0
  .byte 0x40
  .long 0x41400000  # 12
  .zero 10
  .asciz "@A"
  .byte 0x00
  .byte 0x80
  .byte 0x40
  .long 0x41200000  # 10
  .zero 6
  .byte 0x90
  .byte 0x41
  .long 0x40c00000  # 6
  .long 0x41800000  # 16
  .zero 6
  .byte 0xa0
  .byte 0x41
  .long 0x41100000  # 9
  .long 0x41600000  # 14
  .zero 6
  .byte 0xb0
  .byte 0x41
  .long 0x41800000  # 16
  .long 0x41600000  # 14
  .zero 12

  .section ".data$_ZN4ewan1","w"
  .p2align 4
g_logname_41340:
  .quad str_42f80

  .section ".data$_ZN4ewan2","w"
  .p2align 4
g_shared2_41350:
  .zero 8

  .section ".data$_ZN4ewan3","w"
  .p2align 4
g_host_41360:
  .zero 8

  .section ".data$__emutls_v._ZGVa","w"
  .p2align 5
TL0_41400:
  .long 0x00000008
  .zero 4
  .long 0x00000008
  .zero 20

  .section ".data$__emutls_v._ZGVb","w"
  .p2align 5
TL1_41420:
  .long 0x00000008
  .zero 4
  .long 0x00000008
  .zero 20

  .section ".data$__emutls_v._ZZa","w"
  .p2align 5
TL2_41460:
  .long 0x00000018
  .zero 4
  .long 0x00000008
  .zero 20

  .section ".data$__emutls_v._ZZb","w"
  .p2align 5
TL3_41480:
  .long 0x00000018
  .zero 4
  .long 0x00000008
  .zero 20

# stack unwind info (compiler made)
  .section .xdata,"dr"
  .p2align 2
UI_4d040:  # ClipPtr_dtor
  .byte 0x01,0x00,0x00,0x00
UI_4d044:  # ClipPtr_destroy
  .byte 0x01,0x00,0x00,0x00
UI_4d048:  # now_seconds
  .byte 0x19,0x06,0x03,0x00,0x06,0x62,0x02,0x30,0x01,0x60,0x00,0x00
  .rva __gxx_personality_seh0
  .byte 0xff,0xff,0x01,0x0e,0x31,0x06,0x00,0x00,0x5b,0x06,0x8a,0x01,0x00,0x98,0x01,0x06
  .byte 0x00,0x00,0x00,0x00
UI_4d06c:  # fn_1430
  .byte 0x19,0x04,0x01,0x00,0x04,0x42,0x00,0x00
  .rva __gxx_personality_seh0
  .byte 0xff,0xff,0x01,0x00
UI_4d07c:  # fn_1450
  .byte 0x01,0x1b,0x0c,0x00,0x1b,0x68,0x55,0x00,0x13,0x01,0xad,0x00,0x0c,0x30,0x0b,0x60
  .byte 0x0a,0x70,0x09,0x50,0x08,0xc0,0x06,0xd0,0x04,0xe0,0x02,0xf0
UI_4d098:  # fn_19f0
  .byte 0x01,0x10,0x09,0x00,0x10,0xc2,0x0c,0x30,0x0b,0x60,0x0a,0x70,0x09,0x50,0x08,0xc0
  .byte 0x06,0xd0,0x04,0xe0,0x02,0xf0,0x00,0x00
UI_4d0b0:  # fn_1b90
  .byte 0x01,0x06,0x05,0x00,0x06,0x30,0x05,0x60,0x04,0x70,0x03,0x50,0x02,0xc0,0x00,0x00
UI_4d0c0:  # fn_1d20
  .byte 0x01,0x03,0x03,0x00,0x03,0x30,0x02,0x60,0x01,0x70,0x00,0x00
UI_4d0cc:  # fn_1e40
  .byte 0x01,0x02,0x02,0x00,0x02,0x30,0x01,0x60
UI_4d0d4:  # fn_1f30
  .byte 0x01,0x0d,0x07,0x00,0x0d,0x68,0x02,0x00,0x08,0x62,0x04,0x30,0x03,0x60,0x02,0x70
  .byte 0x01,0x50,0x00,0x00
UI_4d0e8:  # fn_1ff0
  .byte 0x01,0x06,0x03,0x00,0x06,0x62,0x02,0x30,0x01,0x60,0x00,0x00
UI_4d0f4:  # wstring_from_range
  .byte 0x01,0x08,0x05,0x00,0x08,0x62,0x04,0x30,0x03,0x60,0x02,0x70,0x01,0x50,0x00,0x00
UI_4d104:  # fn_20c0
  .byte 0x01,0x07,0x04,0x00,0x07,0x52,0x03,0x30,0x02,0x60,0x01,0x70
UI_4d110:  # fn_2160
  .byte 0x01,0x08,0x05,0x00,0x08,0x42,0x04,0x30,0x03,0x60,0x02,0x70,0x01,0x50,0x00,0x00
UI_4d120:  # fn_2350
  .byte 0x01,0x0a,0x06,0x00,0x0a,0x32,0x06,0x30,0x05,0x60,0x04,0x70,0x03,0x50,0x02,0xc0
UI_4d130:  # fn_25e0
  .byte 0x01,0x0a,0x06,0x00,0x0a,0x32,0x06,0x30,0x05,0x60,0x04,0x70,0x03,0x50,0x02,0xc0
UI_4d140:  # fn_2760
  .byte 0x01,0x0a,0x06,0x00,0x0a,0x32,0x06,0x30,0x05,0x60,0x04,0x70,0x03,0x50,0x02,0xc0
UI_4d150:  # fn_27f0
  .byte 0x01,0x07,0x04,0x00,0x07,0x52,0x03,0x30,0x02,0x60,0x01,0x70
UI_4d15c:  # fn_2890
  .byte 0x01,0x06,0x03,0x00,0x06,0x42,0x02,0x30,0x01,0x60,0x00,0x00
UI_4d168:  # fn_28e0
  .byte 0x01,0x00,0x00,0x00
UI_4d16c:  # fn_2910
  .byte 0x01,0x08,0x05,0x00,0x08,0x62,0x04,0x30,0x03,0x60,0x02,0x70,0x01,0x50,0x00,0x00
UI_4d17c:  # fn_29c0
  .byte 0x19,0x07,0x04,0x00,0x07,0x32,0x03,0x30,0x02,0x60,0x01,0x70
  .rva __gxx_personality_seh0
  .byte 0xff,0xff,0x01,0x09,0x3a,0x05,0x00,0x00,0x81,0x01,0x06,0x00,0x00,0x00,0x00,0x00
UI_4d19c:  # fn_2a50
  .byte 0x01,0x11,0x06,0x00,0x11,0x68,0x3b,0x00,0x09,0x01,0x79,0x00,0x02,0x30,0x01,0x70
UI_4d1ac:  # fn_2c40
  .byte 0x01,0x00,0x00,0x00
UI_4d1b0:  # fn_2c70
  .byte 0x01,0x2c,0x10,0x00,0x2c,0xc8,0x06,0x00,0x26,0xb8,0x05,0x00,0x20,0xa8,0x04,0x00
  .byte 0x1a,0x98,0x03,0x00,0x14,0x88,0x02,0x00,0x0e,0x78,0x01,0x00,0x09,0x68,0x00,0x00
  .byte 0x05,0xd2,0x01,0x30
UI_4d1d4:  # fn_2ee0
  .byte 0x19,0x13,0x0a,0x00,0x13,0x01,0x99,0x00,0x0c,0x30,0x0b,0x60,0x0a,0x70,0x09,0x50
  .byte 0x08,0xc0,0x06,0xd0,0x04,0xe0,0x02,0xf0
  .rva __gxx_personality_seh0
  .byte 0xff,0xff,0x01,0x2d,0x1f,0x76,0x00,0x00,0x98,0x02,0x51,0x8c,0x04,0x00,0xf6,0x02
  .byte 0x06,0xa7,0x04,0x00,0xa1,0x03,0x35,0xa9,0x04,0x00,0xe5,0x03,0x05,0x8c,0x04,0x00
  .byte 0xfb,0x03,0x05,0xa9,0x04,0x00,0x87,0x04,0x05,0x8c,0x04,0x00,0xa2,0x04,0x05,0x00
  .byte 0x00,0x00,0x00,0x00
UI_4d224:  # fn_3110
  .byte 0x01,0x5f,0x1a,0x00,0x5f,0xd8,0x42,0x02,0x56,0xc8,0x41,0x02,0x4d,0xb8,0x40,0x02
  .byte 0x44,0xa8,0x3f,0x02,0x3b,0x98,0x3e,0x02,0x32,0x88,0x3d,0x02,0x29,0x78,0x3c,0x02
  .byte 0x21,0x68,0x3b,0x02,0x19,0x01,0x87,0x04,0x11,0x30,0x10,0x60,0x0f,0x70,0x0e,0x50
  .byte 0x0d,0xc0,0x0b,0xd0,0x09,0xe0,0x02,0xf0
UI_4d25c:  # fn_39a0
  .byte 0x01,0x05,0x02,0x00,0x05,0x32,0x01,0x30
UI_4d264:  # fn_3a10
  .byte 0x01,0x05,0x02,0x00,0x05,0x72,0x01,0x30
UI_4d26c:  # fn_3a70
  .byte 0x01,0x13,0x0a,0x00,0x13,0x01,0x21,0x00,0x0c,0x30,0x0b,0x60,0x0a,0x70,0x09,0x50
  .byte 0x08,0xc0,0x06,0xd0,0x04,0xe0,0x02,0xf0
UI_4d284:  # CustomAnim_State
  .byte 0x19,0x06,0x03,0x00,0x06,0x42,0x02,0x30,0x01,0x60,0x00,0x00
  .rva __gxx_personality_seh0
  .byte 0xff,0xff,0x01,0x09,0x37,0x05,0x00,0x00,0x82,0x01,0x06,0x00,0x00,0x00,0x00,0x00
UI_4d2a4:  # vise_plugin_init
  .byte 0x19,0x13,0x0a,0x00,0x13,0x01,0x55,0x00,0x0c,0x30,0x0b,0x60,0x0a,0x70,0x09,0x50
  .byte 0x08,0xc0,0x06,0xd0,0x04,0xe0,0x02,0xf0
  .rva __gxx_personality_seh0
  .byte 0xff,0xff,0x01,0x57,0xe1,0x01,0x22,0x00,0x00,0xf4,0x02,0x12,0xc2,0x12,0x00,0xd2
  .byte 0x03,0x5b,0xc4,0x12,0x00,0x8b,0x06,0x53,0x9c,0x12,0x00,0x84,0x07,0x06,0xd3,0x12
  .byte 0x00,0xa3,0x08,0x57,0xd5,0x12,0x00,0x8f,0x09,0x06,0xaf,0x12,0x00,0xd3,0x09,0xec
  .byte 0x05,0x00,0x00,0xd8,0x0f,0x06,0xd3,0x12,0x00,0xff,0x0f,0x05,0x00,0x00,0xb9,0x11
  .byte 0x11,0xd5,0x12,0x00,0xd1,0x11,0x11,0x9c,0x12,0x00,0xf3,0x11,0x11,0xc2,0x12,0x00
  .byte 0x8b,0x12,0x11,0xc4,0x12,0x00,0xaa,0x12,0x18,0x00,0x00,0x00
UI_4d31c:  # DllMain
  .byte 0x01,0x04,0x01,0x00,0x04,0x42,0x00,0x00
UI_4d324:  # fn_4a90
  .byte 0x01,0x07,0x04,0x00,0x07,0x32,0x03,0x30,0x02,0x60,0x01,0x70
UI_4d330:  # free_clip
  .byte 0x01,0x00,0x00,0x00
UI_4d334:  # fn_4d90
  .byte 0x01,0x05,0x02,0x00,0x05,0x32,0x01,0x30
UI_4d33c:  # fn_4de0
  .byte 0x01,0x06,0x03,0x00,0x06,0x42,0x02,0x30,0x01,0x60,0x00,0x00
UI_4d348:  # fn_4ee0
  .byte 0x01,0x06,0x03,0x00,0x06,0x42,0x02,0x30,0x01,0x60,0x00,0x00
UI_4d354:  # fn_4fe0
  .byte 0x19,0x0b,0x05,0x00,0x0b,0x68,0x05,0x00,0x06,0xc2,0x02,0x30,0x01,0x60,0x00,0x00
  .rva __gxx_personality_seh0
  .byte 0xff,0xff,0x01,0x0b,0x39,0x83,0x02,0x00,0x00,0xf6,0x02,0xc3,0x01,0x00,0x00,0x00
UI_4d378:  # fn_5220
  .byte 0x01,0x06,0x03,0x00,0x06,0x42,0x02,0x30,0x01,0x60,0x00,0x00
UI_4d384:  # fn_5340
  .byte 0x01,0x06,0x03,0x00,0x06,0x42,0x02,0x30,0x01,0x60,0x00,0x00
UI_4d390:  # fn_5460
  .byte 0x01,0x06,0x03,0x00,0x06,0x42,0x02,0x30,0x01,0x60,0x00,0x00
UI_4d39c:  # CustomAnim_Stop
  .byte 0x19,0x07,0x04,0x00,0x07,0x32,0x03,0x30,0x02,0x60,0x01,0x70
  .rva __gxx_personality_seh0
  .byte 0xff,0xff,0x01,0x05,0xa7,0x02,0x14,0x00,0x00,0x00,0x00,0x00
UI_4d3b8:  # vise_plugin_shutdown
  .byte 0x19,0x07,0x04,0x00,0x07,0x72,0x03,0x30,0x02,0x60,0x01,0x70
  .rva __gxx_personality_seh0
  .byte 0xff,0xff,0x01,0x09,0x35,0x5a,0x00,0x00,0xa1,0x05,0x4a,0x00,0x00,0x00,0x00,0x00
UI_4d3d8:  # fn_5a30
  .byte 0x01,0x03,0x03,0x00,0x03,0x30,0x02,0x60,0x01,0x70,0x00,0x00
UI_4d3e4:  # fn_5b50
  .byte 0x19,0x10,0x09,0x00,0x10,0xc2,0x0c,0x30,0x0b,0x60,0x0a,0x70,0x09,0x50,0x08,0xc0
  .byte 0x06,0xd0,0x04,0xe0,0x02,0xf0,0x00,0x00
  .rva __gxx_personality_seh0
  .byte 0xff,0xff,0x01,0x11,0x30,0x05,0xe5,0x04,0x00,0xa3,0x01,0xb0,0x02,0xca,0x04,0x00
  .byte 0xe0,0x04,0x05,0x00,0x00,0x00,0x00,0x00
UI_4d418:  # play_file
  .byte 0x19,0x13,0x0a,0x00,0x13,0x68,0x07,0x00,0x0e,0xf2,0x0a,0x30,0x09,0x60,0x08,0x70
  .byte 0x07,0x50,0x06,0xc0,0x04,0xd0,0x02,0xe0
  .rva __gxx_personality_seh0
  .byte 0xff,0xff,0x01,0x2e,0x22,0x05,0x00,0x00,0xd0,0x01,0x7d,0xaa,0x0b,0x00,0x98,0x03
  .byte 0x05,0xaf,0x0b,0x00,0xfb,0x04,0xfa,0x01,0xaa,0x0b,0x00,0x9a,0x09,0x05,0xaa,0x0b
  .byte 0x00,0xbd,0x09,0x05,0xaf,0x0b,0x00,0x9e,0x0b,0x0c,0xaa,0x0b,0x00,0xc5,0x0b,0x06
  .byte 0x00,0x00,0x00,0x00
UI_4d468:  # CustomAnim_Play
  .byte 0x19,0x13,0x0a,0x00,0x13,0x01,0x11,0x00,0x0c,0x30,0x0b,0x60,0x0a,0x70,0x09,0x50
  .byte 0x08,0xc0,0x06,0xd0,0x04,0xe0,0x02,0xf0
  .rva __gxx_personality_seh0
  .byte 0xff,0xff,0x01,0x1b,0x57,0x05,0x00,0x00,0xd8,0x01,0x05,0xb0,0x04,0x00,0xbb,0x02
  .byte 0x05,0xcd,0x04,0x00,0xbb,0x03,0x75,0xcb,0x04,0x00,0xc6,0x04,0x05,0x00,0x00,0x00
UI_4d4a4:  # fn_65f0
  .byte 0x19,0x13,0x0a,0x00,0x13,0x01,0x65,0x00,0x0c,0x30,0x0b,0x60,0x0a,0x70,0x09,0x50
  .byte 0x08,0xc0,0x06,0xd0,0x04,0xe0,0x02,0xf0
  .rva __gxx_personality_seh0
  .byte 0xff,0xff,0x01,0x48,0x4d,0xb3,0x01,0x84,0x0f,0x00,0xb0,0x03,0x57,0xa8,0x0e,0x00
  .byte 0x9f,0x04,0x06,0x82,0x0f,0x00,0xf5,0x04,0x1b,0xa2,0x0f,0x00,0xa8,0x06,0x57,0xa0
  .byte 0x0f,0x00,0x87,0x07,0x05,0xe8,0x0e,0x00,0x8e,0x09,0x32,0xa2,0x0f,0x00,0xe1,0x09
  .byte 0xa7,0x01,0x8e,0x0f,0x00,0xad,0x0d,0x06,0xa2,0x0f,0x00,0xff,0x0d,0x11,0xa0,0x0f
  .byte 0x00,0x97,0x0e,0x11,0xa8,0x0e,0x00,0xe3,0x0e,0x05,0x00,0x00
UI_4d50c:  # fn_6db0
  .byte 0x01,0x00,0x00,0x00
UI_4d510:  # fn_6e00
  .byte 0x19,0x6b,0x1e,0x00,0x6b,0xf8,0x4b,0x00,0x62,0xe8,0x4a,0x00,0x59,0xd8,0x49,0x00
  .byte 0x50,0xc8,0x48,0x00,0x47,0xb8,0x47,0x00,0x3e,0xa8,0x46,0x00,0x35,0x98,0x45,0x00
  .byte 0x2c,0x88,0x44,0x00,0x23,0x78,0x43,0x00,0x1b,0x68,0x42,0x00,0x13,0x01,0x99,0x00
  .byte 0x0c,0x30,0x0b,0x60,0x0a,0x70,0x09,0x50,0x08,0xc0,0x06,0xd0,0x04,0xe0,0x02,0xf0
  .rva __gxx_personality_seh0
  .byte 0xff,0xff,0x01,0x97,0x01,0x6f,0x05,0x00,0x00,0xd4,0x02,0x0d,0x9b,0x39,0x00,0xf7
  .byte 0x03,0x14,0xe3,0x39,0x00,0xd3,0x04,0x1e,0x9b,0x39,0x00,0xfd,0x04,0x05,0xde,0x39
  .byte 0x00,0xfe,0x09,0x05,0xd4,0x38,0x00,0x95,0x0a,0x41,0x8b,0x3a,0x00,0xd9,0x10,0xa6
  .byte 0x01,0xe8,0x39,0x00,0x91,0x12,0x05,0x93,0x3a,0x00,0xfc,0x12,0xac,0x01,0x8b,0x3a
  .byte 0x00,0xdc,0x14,0x05,0xde,0x39,0x00,0x86,0x15,0x05,0xe8,0x39,0x00,0xa1,0x15,0x05
  .byte 0x8b,0x3a,0x00,0xae,0x17,0xea,0x02,0xe8,0x39,0x00,0x92,0x1b,0x05,0xed,0x39,0x00
  .byte 0xf8,0x1b,0x05,0xe8,0x39,0x00,0x96,0x1c,0xba,0x11,0x8b,0x3a,0x00,0x93,0x31,0x05
  .byte 0xd1,0x39,0x00,0xac,0x32,0x6d,0xa0,0x39,0x00,0xcc,0x33,0x05,0x89,0x3a,0x00,0xfd
  .byte 0x34,0x0a,0x9d,0x3a,0x00,0xab,0x36,0x05,0xd6,0x39,0x00,0x91,0x38,0x05,0x89,0x3a
  .byte 0x00,0x9d,0x38,0x11,0xa0,0x39,0x00,0x96,0x39,0x05,0x00,0x00
UI_4d5f0:  # fn_8b30
  .byte 0x19,0x35,0x12,0x00,0x35,0x98,0x2b,0x00,0x2c,0x88,0x2a,0x00,0x23,0x78,0x29,0x00
  .byte 0x1b,0x68,0x28,0x00,0x13,0x01,0x59,0x00,0x0c,0x30,0x0b,0x60,0x0a,0x70,0x09,0x50
  .byte 0x08,0xc0,0x06,0xd0,0x04,0xe0,0x02,0xf0
  .rva __gxx_personality_seh0
  .byte 0xff,0xff,0x01,0x5c,0x40,0x69,0x00,0x00,0xc4,0x02,0xe3,0x06,0xe3,0x39,0x00,0xc8
  .byte 0x0a,0x61,0xde,0x39,0x00,0xb8,0x0b,0x06,0xe8,0x39,0x00,0xee,0x15,0x9f,0x03,0xa4
  .byte 0x39,0x00,0xf0,0x19,0x9c,0x04,0xe3,0x39,0x00,0xe3,0x1e,0xaa,0x02,0xa4,0x39,0x00
  .byte 0xa5,0x21,0x05,0xe3,0x39,0x00,0xcb,0x25,0xc3,0x05,0xa4,0x39,0x00,0xcd,0x2b,0x05
  .byte 0x00,0x00,0xcc,0x2c,0x52,0xa4,0x39,0x00,0xc0,0x2f,0x05,0xe3,0x39,0x00,0xe3,0x30
  .byte 0xad,0x06,0xa4,0x39,0x00,0x93,0x39,0x11,0xde,0x39,0x00,0xd9,0x39,0x05,0x00,0x00
UI_4d67c:  # fn_a820
  .byte 0x19,0x1b,0x0c,0x00,0x1b,0x68,0x09,0x00,0x13,0x01,0x15,0x00,0x0c,0x30,0x0b,0x60
  .byte 0x0a,0x70,0x09,0x50,0x08,0xc0,0x06,0xd0,0x04,0xe0,0x02,0xf0
  .rva __gxx_personality_seh0
  .byte 0xff,0xff,0x01,0x22,0x90,0x01,0x83,0x06,0x00,0x00,0xd8,0x07,0x15,0xc5,0x0b,0x00
  .byte 0xcb,0x09,0x05,0x00,0x00,0xb2,0x0a,0x8c,0x01,0x00,0x00,0xc0,0x0b,0x05,0xc5,0x0b
  .byte 0x00,0xd3,0x0b,0x06,0x00,0x00,0x00,0x00
UI_4d6c4:  # ClipPtr_get_deleter
  .byte 0x01,0x05,0x02,0x00,0x05,0x32,0x01,0x30
UI_4d6cc:  # ClipPtr_delete
  .byte 0x01,0x00,0x00,0x00
UI_4d6d0:  # fn_34690
  .byte 0x01,0x00,0x00,0x00
UI_4d6d4:  # fn_34a10
  .byte 0x01,0x00,0x00,0x00
UI_4d6d8:  # ClipPtr_dispose
  .byte 0x01,0x07,0x04,0x00,0x07,0x32,0x03,0x30,0x02,0x60,0x01,0x70
UI_4d6e4:  # _Z7fprintfP6_iobufPKcz
  .byte 0x01,0x04,0x01,0x00,0x04,0x62,0x00,0x00
UI_4d6ec:  # _Z8snprintfPcyPKcz
  .byte 0x01,0x04,0x01,0x00,0x04,0x62,0x00,0x00
UI_4d6f4:  # fn_1d3c0
  .byte 0x01,0x00,0x00,0x00
UI_4d6f8:  # fn_1d700
  .byte 0x01,0x00,0x00,0x00
UI_4d6fc:  # fn_1d390
  .byte 0x01,0x00,0x00,0x00
UI_4d700:  # fn_1d440
  .byte 0x01,0x3d,0x14,0x00,0x3d,0xe8,0x08,0x00,0x34,0xd8,0x07,0x00,0x2e,0xc8,0x06,0x00
  .byte 0x28,0xb8,0x05,0x00,0x22,0xa8,0x04,0x00,0x1c,0x98,0x03,0x00,0x16,0x88,0x02,0x00
  .byte 0x10,0x78,0x01,0x00,0x0b,0x68,0x00,0x00,0x07,0x01,0x13,0x00
UI_4d72c:  # fn_1d760
  .byte 0x01,0x08,0x03,0x00,0x08,0x68,0x00,0x00,0x04,0x22,0x00,0x00
UI_4d738:  # fn_3e960
  .byte 0x01,0x06,0x03,0x00,0x06,0x42,0x02,0x30,0x01,0x60,0x00,0x00
UI_4d744:  # fn_1d650
  .byte 0x01,0x07,0x04,0x00,0x07,0x32,0x03,0x30,0x02,0x60,0x01,0x70
UI_4d750:  # fn_3eb80
  .byte 0x01,0x0e,0x08,0x00,0x0e,0x32,0x0a,0x30,0x09,0x60,0x08,0x70,0x07,0x50,0x06,0xc0
  .byte 0x04,0xd0,0x02,0xe0
UI_4d764:  # fn_24000
  .byte 0x19,0x69,0x1d,0x00,0x69,0xf8,0x14,0x00,0x60,0xe8,0x13,0x00,0x57,0xd8,0x12,0x00
  .byte 0x4e,0xc8,0x11,0x00,0x45,0xb8,0x10,0x00,0x3c,0xa8,0x0f,0x00,0x33,0x98,0x0e,0x00
  .byte 0x2a,0x88,0x0d,0x00,0x21,0x78,0x0c,0x00,0x19,0x68,0x0b,0x00,0x11,0x01,0x2a,0x00
  .byte 0x0a,0x30,0x09,0x60,0x08,0x70,0x07,0x50,0x06,0xc0,0x04,0xd0,0x02,0xe0,0x00,0x00
  .rva __gxx_personality_seh0
  .byte 0xff,0xff,0x01,0x1b,0xa4,0x01,0x05,0x00,0x00,0xca,0x02,0x05,0xe6,0x0f,0x00,0xd5
  .byte 0x0f,0x05,0x00,0x00,0xe1,0x0f,0x05,0xe6,0x0f,0x00,0xf6,0x0f,0x06,0x00,0x00,0x00
UI_4d7c8:  # fn_3e9b0
  .byte 0x01,0x05,0x02,0x00,0x05,0x12,0x01,0x30
UI_4d7d0:  # vise_log
  .byte 0x01,0x0a,0x05,0x00,0x0a,0x01,0x54,0x00,0x03,0x30,0x02,0x60,0x01,0x70,0x00,0x00
UI_4d7e0:  # fn_24a00
  .byte 0x01,0x06,0x03,0x00,0x06,0x82,0x02,0x30,0x01,0x60,0x00,0x00
UI_4d7ec:  # fn_24800
  .byte 0x01,0x11,0x09,0x00,0x11,0x01,0x4a,0x00,0x0a,0x30,0x09,0x60,0x08,0x70,0x07,0x50
  .byte 0x06,0xc0,0x04,0xd0,0x02,0xe0,0x00,0x00
UI_4d804:  # fn_1d2e0
  .byte 0x01,0x07,0x04,0x00,0x07,0x32,0x03,0x30,0x02,0x60,0x01,0x70
UI_4d810:  # fn_3efe0
  .byte 0x01,0x08,0x05,0x00,0x08,0x22,0x04,0x30,0x03,0x60,0x02,0x70,0x01,0x50,0x00,0x00
UI_4d820:  # fn_3ef20
  .byte 0x01,0x0e,0x08,0x00,0x0e,0x32,0x0a,0x30,0x09,0x60,0x08,0x70,0x07,0x50,0x06,0xc0
  .byte 0x04,0xd0,0x02,0xe0
UI_4d834:  # fn_3ec40
  .byte 0x01,0x4a,0x16,0x00,0x4a,0xf8,0x0a,0x00,0x41,0xe8,0x09,0x00,0x38,0xd8,0x08,0x00
  .byte 0x2f,0xc8,0x07,0x00,0x29,0xb8,0x06,0x00,0x23,0xa8,0x05,0x00,0x1d,0x98,0x04,0x00
  .byte 0x17,0x88,0x03,0x00,0x11,0x78,0x02,0x00,0x0c,0x68,0x01,0x00,0x07,0x01,0x17,0x00
UI_4d864:  # fn_35820
  .byte 0x01,0x07,0x04,0x00,0x07,0x32,0x03,0x30,0x02,0x60,0x01,0x70
UI_4d870:  # fn_3e1f0
  .byte 0x01,0x06,0x03,0x00,0x06,0x62,0x02,0x30,0x01,0x60,0x00,0x00
UI_4d87c:  # fn_1e3c0
  .byte 0x19,0x13,0x0a,0x00,0x13,0x01,0x17,0x00,0x0c,0x30,0x0b,0x60,0x0a,0x70,0x09,0x50
  .byte 0x08,0xc0,0x06,0xd0,0x04,0xe0,0x02,0xf0
  .rva __gxx_personality_seh0
  .byte 0xff,0xff,0x01,0x68,0x41,0x05,0x00,0x00,0x74,0x05,0xc7,0x0b,0x00,0x90,0x01,0x05
  .byte 0xeb,0x0b,0x00,0xfc,0x02,0x5b,0xf0,0x0b,0x00,0xa2,0x04,0x5b,0xcc,0x0b,0x00,0xb7
  .byte 0x05,0x64,0xeb,0x0b,0x00,0xb2,0x06,0x05,0xe6,0x0b,0x00,0xd3,0x06,0x05,0xce,0x0b
  .byte 0x00,0x8b,0x07,0x5b,0xf2,0x0b,0x00,0x8b,0x08,0x5b,0x9c,0x0b,0x00,0xc8,0x09,0x57
  .byte 0xf4,0x0b,0x00,0xab,0x0a,0x11,0xf2,0x0b,0x00,0xc3,0x0a,0x11,0xf0,0x0b,0x00,0xdb
  .byte 0x0a,0x05,0x9c,0x0b,0x00,0xe7,0x0a,0x11,0xf4,0x0b,0x00,0xff,0x0a,0x11,0xcc,0x0b
  .byte 0x00,0x97,0x0b,0x05,0x9c,0x0b,0x00,0xc2,0x0b,0x05,0x00,0x00
UI_4d904:  # fn_35f20
  .byte 0x01,0x00,0x00,0x00
UI_4d908:  # fn_34dd0
  .byte 0x01,0x00,0x00,0x00
UI_4d90c:  # fn_35d70
  .byte 0x01,0x00,0x00,0x00
UI_4d910:  # fn_360e0
  .byte 0x01,0x00,0x00,0x00
UI_4d914:  # fn_368a0
  .byte 0x01,0x00,0x00,0x00
UI_4d918:  # fn_35bd0
  .byte 0x01,0x00,0x00,0x00
UI_4d91c:  # _ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
  .byte 0x01,0x05,0x02,0x00,0x05,0x32,0x01,0x30
UI_4d924:  # _ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_releaseEv
  .byte 0x01,0x05,0x02,0x00,0x05,0x32,0x01,0x30
UI_4d92c:  # fn_365b0
  .byte 0x01,0x10,0x09,0x00,0x10,0x62,0x0c,0x30,0x0b,0x60,0x0a,0x70,0x09,0x50,0x08,0xc0
  .byte 0x06,0xd0,0x04,0xe0,0x02,0xf0,0x00,0x00
UI_4d944:  # fn_34840
  .byte 0x01,0x10,0x09,0x00,0x10,0x42,0x0c,0x30,0x0b,0x60,0x0a,0x70,0x09,0x50,0x08,0xc0
  .byte 0x06,0xd0,0x04,0xe0,0x02,0xf0,0x00,0x00
UI_4d95c:  # fn_349c0
  .byte 0x01,0x00,0x00,0x00
UI_4d960:  # fn_34a40
  .byte 0x01,0x10,0x09,0x00,0x10,0x42,0x0c,0x30,0x0b,0x60,0x0a,0x70,0x09,0x50,0x08,0xc0
  .byte 0x06,0xd0,0x04,0xe0,0x02,0xf0,0x00,0x00
UI_4d978:  # fn_35da0
  .byte 0x01,0x10,0x09,0x00,0x10,0x62,0x0c,0x30,0x0b,0x60,0x0a,0x70,0x09,0x50,0x08,0xc0
  .byte 0x06,0xd0,0x04,0xe0,0x02,0xf0,0x00,0x00
UI_4d990:  # fn_35c00
  .byte 0x01,0x10,0x09,0x00,0x10,0x42,0x0c,0x30,0x0b,0x60,0x0a,0x70,0x09,0x50,0x08,0xc0
  .byte 0x06,0xd0,0x04,0xe0,0x02,0xf0,0x00,0x00
UI_4d9a8:  # fn_36110
  .byte 0x01,0x07,0x04,0x00,0x07,0x32,0x03,0x30,0x02,0x60,0x01,0x70
UI_4d9b4:  # fn_35040
  .byte 0x19,0x10,0x09,0x00,0x10,0x62,0x0c,0x30,0x0b,0x60,0x0a,0x70,0x09,0x50,0x08,0xc0
  .byte 0x06,0xd0,0x04,0xe0,0x02,0xf0,0x00,0x00
  .rva __gxx_personality_seh0
  .byte 0xff,0x9b,0x21,0x01,0x16,0x7d,0x05,0xd5,0x06,0x01,0x8d,0x02,0xc8,0x04,0x00,0x00
  .byte 0xea,0x06,0x05,0x80,0x07,0x00,0x8b,0x07,0x06,0x00,0x00,0x01,0x00,0x00,0x00,0x00
  .byte 0x00,0x00,0x00,0x00
UI_4d9f4:  # fn_34390
  .byte 0x01,0x10,0x09,0x00,0x10,0x42,0x0c,0x30,0x0b,0x60,0x0a,0x70,0x09,0x50,0x08,0xc0
  .byte 0x06,0xd0,0x04,0xe0,0x02,0xf0,0x00,0x00
UI_4da0c:  # fn_34230
  .byte 0x01,0x07,0x04,0x00,0x07,0x32,0x03,0x30,0x02,0x60,0x01,0x70
UI_4da18:  # fn_346c0
  .byte 0x01,0x07,0x04,0x00,0x07,0x32,0x03,0x30,0x02,0x60,0x01,0x70
UI_4da24:  # fn_35f50
  .byte 0x01,0x0e,0x08,0x00,0x0e,0x32,0x0a,0x30,0x09,0x60,0x08,0x70,0x07,0x50,0x06,0xc0
  .byte 0x04,0xd0,0x02,0xe0
UI_4da38:  # fn_36720
  .byte 0x01,0x07,0x04,0x00,0x07,0x32,0x03,0x30,0x02,0x60,0x01,0x70
UI_4da44:  # fn_25aa0
  .byte 0x01,0x08,0x05,0x00,0x08,0x82,0x04,0x30,0x03,0x60,0x02,0x70,0x01,0x50,0x00,0x00
UI_4da54:  # fn_25220
  .byte 0x01,0x0c,0x07,0x00,0x0c,0x82,0x08,0x30,0x07,0x60,0x06,0x70,0x05,0x50,0x04,0xc0
  .byte 0x02,0xd0,0x00,0x00
UI_4da68:  # fn_255d0
  .byte 0x01,0x10,0x09,0x00,0x10,0xa2,0x0c,0x30,0x0b,0x60,0x0a,0x70,0x09,0x50,0x08,0xc0
  .byte 0x06,0xd0,0x04,0xe0,0x02,0xf0,0x00,0x00
UI_4da80:  # fn_25800
  .byte 0x01,0x10,0x09,0x00,0x10,0xa2,0x0c,0x30,0x0b,0x60,0x0a,0x70,0x09,0x50,0x08,0xc0
  .byte 0x06,0xd0,0x04,0xe0,0x02,0xf0,0x00,0x00
UI_4da98:  # fn_253b0
  .byte 0x01,0x10,0x09,0x00,0x10,0xa2,0x0c,0x30,0x0b,0x60,0x0a,0x70,0x09,0x50,0x08,0xc0
  .byte 0x06,0xd0,0x04,0xe0,0x02,0xf0,0x00,0x00
UI_4dab0:  # fn_24f60
  .byte 0x01,0x13,0x0a,0x00,0x13,0x01,0x11,0x00,0x0c,0x30,0x0b,0x60,0x0a,0x70,0x09,0x50
  .byte 0x08,0xc0,0x06,0xd0,0x04,0xe0,0x02,0xf0
UI_4dac8:  # fn_24da0
  .byte 0x01,0x0e,0x08,0x00,0x0e,0x92,0x0a,0x30,0x09,0x60,0x08,0x70,0x07,0x50,0x06,0xc0
  .byte 0x04,0xd0,0x02,0xe0
UI_4dadc:  # fn_24a80
  .byte 0x01,0x13,0x0a,0x00,0x13,0x01,0x11,0x00,0x0c,0x30,0x0b,0x60,0x0a,0x70,0x09,0x50
  .byte 0x08,0xc0,0x06,0xd0,0x04,0xe0,0x02,0xf0
UI_4daf4:  # fn_36290
  .byte 0x01,0x10,0x09,0x00,0x10,0x42,0x0c,0x30,0x0b,0x60,0x0a,0x70,0x09,0x50,0x08,0xc0
  .byte 0x06,0xd0,0x04,0xe0,0x02,0xf0,0x00,0x00
UI_4db0c:  # fn_34e00
  .byte 0x01,0x10,0x09,0x00,0x10,0x42,0x0c,0x30,0x0b,0x60,0x0a,0x70,0x09,0x50,0x08,0xc0
  .byte 0x06,0xd0,0x04,0xe0,0x02,0xf0,0x00,0x00
UI_4db24:  # fn_353e0
  .byte 0x01,0x10,0x09,0x00,0x10,0x62,0x0c,0x30,0x0b,0x60,0x0a,0x70,0x09,0x50,0x08,0xc0
  .byte 0x06,0xd0,0x04,0xe0,0x02,0xf0,0x00,0x00
UI_4db3c:  # fn_1d880
  .byte 0x19,0x2c,0x10,0x00,0x2c,0x88,0x1c,0x00,0x23,0x78,0x1b,0x00,0x1b,0x68,0x1a,0x00
  .byte 0x13,0x01,0x3b,0x00,0x0c,0x30,0x0b,0x60,0x0a,0x70,0x09,0x50,0x08,0xc0,0x06,0xd0
  .byte 0x04,0xe0,0x02,0xf0
  .rva __gxx_personality_seh0
  .byte 0xff,0xff,0x01,0x19,0x81,0x02,0xae,0x07,0x89,0x16,0x00,0xe8,0x0a,0x05,0x8e,0x16
  .byte 0x00,0x9b,0x0b,0xe9,0x0a,0x89,0x16,0x00,0xb1,0x16,0x06,0x00,0x00,0x00,0x00,0x00
UI_4db84:  # fn_34510
  .byte 0x01,0x10,0x09,0x00,0x10,0x42,0x0c,0x30,0x0b,0x60,0x0a,0x70,0x09,0x50,0x08,0xc0
  .byte 0x06,0xd0,0x04,0xe0,0x02,0xf0,0x00,0x00
UI_4db9c:  # fn_1e9c0
  .byte 0x19,0x6b,0x1e,0x00,0x6b,0xf8,0x21,0x00,0x62,0xe8,0x20,0x00,0x59,0xd8,0x1f,0x00
  .byte 0x50,0xc8,0x1e,0x00,0x47,0xb8,0x1d,0x00,0x3e,0xa8,0x1c,0x00,0x35,0x98,0x1b,0x00
  .byte 0x2c,0x88,0x1a,0x00,0x23,0x78,0x19,0x00,0x1b,0x68,0x18,0x00,0x13,0x01,0x45,0x00
  .byte 0x0c,0x30,0x0b,0x60,0x0a,0x70,0x09,0x50,0x08,0xc0,0x06,0xd0,0x04,0xe0,0x02,0xf0
  .rva __gxx_personality_seh0
  .byte 0xff,0xff,0x01,0x2d,0xcc,0x02,0x05,0x95,0x20,0x00,0xef,0x05,0x05,0xaa,0x20,0x00
  .byte 0xf8,0x0c,0x5d,0x00,0x00,0xd9,0x19,0x05,0xac,0x20,0x00,0xd1,0x1f,0x05,0xaa,0x20
  .byte 0x00,0xdd,0x1f,0x05,0x00,0x00,0x90,0x20,0x05,0x95,0x20,0x00,0xa5,0x20,0x20,0x00
  .byte 0x00,0x00,0x00,0x00
UI_4dc14:  # fn_36440
  .byte 0x01,0x10,0x09,0x00,0x10,0x62,0x0c,0x30,0x0b,0x60,0x0a,0x70,0x09,0x50,0x08,0xc0
  .byte 0x06,0xd0,0x04,0xe0,0x02,0xf0,0x00,0x00
UI_4dc2c:  # fn_35890
  .byte 0x01,0x10,0x09,0x00,0x10,0x42,0x0c,0x30,0x0b,0x60,0x0a,0x70,0x09,0x50,0x08,0xc0
  .byte 0x06,0xd0,0x04,0xe0,0x02,0xf0,0x00,0x00
UI_4dc44:  # fn_34bf0
  .byte 0x01,0x10,0x09,0x00,0x10,0x42,0x0c,0x30,0x0b,0x60,0x0a,0x70,0x09,0x50,0x08,0xc0
  .byte 0x06,0xd0,0x04,0xe0,0x02,0xf0,0x00,0x00
UI_4dc5c:  # ewan_sample
  .byte 0x01,0x6b,0x1e,0x00,0x6b,0xf8,0x2c,0x00,0x62,0xe8,0x2b,0x00,0x59,0xd8,0x2a,0x00
  .byte 0x50,0xc8,0x29,0x00,0x47,0xb8,0x28,0x00,0x3e,0xa8,0x27,0x00,0x35,0x98,0x26,0x00
  .byte 0x2c,0x88,0x25,0x00,0x23,0x78,0x24,0x00,0x1b,0x68,0x23,0x00,0x13,0x01,0x5b,0x00
  .byte 0x0c,0x30,0x0b,0x60,0x0a,0x70,0x09,0x50,0x08,0xc0,0x06,0xd0,0x04,0xe0,0x02,0xf0
UI_4dc9c:  # fn_217b0
  .byte 0x19,0x6b,0x1e,0x00,0x6b,0xf8,0x47,0x00,0x62,0xe8,0x46,0x00,0x59,0xd8,0x45,0x00
  .byte 0x50,0xc8,0x44,0x00,0x47,0xb8,0x43,0x00,0x3e,0xa8,0x42,0x00,0x35,0x98,0x41,0x00
  .byte 0x2c,0x88,0x40,0x00,0x23,0x78,0x3f,0x00,0x1b,0x68,0x3e,0x00,0x13,0x01,0x91,0x00
  .byte 0x0c,0x30,0x0b,0x60,0x0a,0x70,0x09,0x50,0x08,0xc0,0x06,0xd0,0x04,0xe0,0x02,0xf0
  .rva __gxx_personality_seh0
  .byte 0xff,0xff,0x01,0x7f,0x86,0x03,0x05,0xb0,0x50,0x00,0xe3,0x05,0x05,0xa8,0x50,0x00
  .byte 0xb0,0x06,0x63,0xf6,0x4f,0x00,0xd0,0x07,0x05,0xe7,0x4f,0x00,0xa8,0x08,0x63,0x89
  .byte 0x50,0x00,0xfa,0x09,0x63,0x87,0x50,0x00,0xd3,0x0b,0x65,0x85,0x50,0x00,0xaa,0x18
  .byte 0xae,0x0a,0xe2,0x4f,0x00,0xbc,0x27,0x29,0xd4,0x4e,0x00,0xa9,0x41,0xe2,0x0a,0x8b
  .byte 0x50,0x00,0x9e,0x4c,0x05,0xe7,0x4f,0x00,0xe0,0x4c,0x3f,0x8b,0x50,0x00,0xcb,0x4d
  .byte 0x05,0xf6,0x4f,0x00,0xd7,0x4d,0x05,0x85,0x50,0x00,0xf0,0x4d,0x05,0xe2,0x4f,0x00
  .byte 0x93,0x4e,0x05,0x89,0x50,0x00,0x9f,0x4e,0x05,0x85,0x50,0x00,0xab,0x4e,0x11,0x87
  .byte 0x50,0x00,0xc3,0x4e,0x05,0x89,0x50,0x00,0xcf,0x4e,0x05,0xf6,0x4f,0x00,0xdd,0x4f
  .byte 0x6c,0x00,0x00,0x00
UI_4dd64:  # fn_1fa10
  .byte 0x19,0x62,0x1c,0x00,0x62,0xe8,0x13,0x00,0x59,0xd8,0x12,0x00,0x50,0xc8,0x11,0x00
  .byte 0x47,0xb8,0x10,0x00,0x3e,0xa8,0x0f,0x00,0x35,0x98,0x0e,0x00,0x2c,0x88,0x0d,0x00
  .byte 0x23,0x78,0x0c,0x00,0x1b,0x68,0x0b,0x00,0x13,0x01,0x29,0x00,0x0c,0x30,0x0b,0x60
  .byte 0x0a,0x70,0x09,0x50,0x08,0xc0,0x06,0xd0,0x04,0xe0,0x02,0xf0
  .rva __gxx_personality_seh0
  .byte 0xff,0xff,0x01,0x0c,0xb6,0x06,0xc7,0x06,0x97,0x0e,0x00,0xad,0x0e,0x06,0x00,0x00
UI_4ddb4:  # ewan_fit
  .byte 0x19,0x62,0x1c,0x00,0x62,0xe8,0x24,0x00,0x59,0xd8,0x23,0x00,0x50,0xc8,0x22,0x00
  .byte 0x47,0xb8,0x21,0x00,0x3e,0xa8,0x20,0x00,0x35,0x98,0x1f,0x00,0x2c,0x88,0x1e,0x00
  .byte 0x23,0x78,0x1d,0x00,0x1b,0x68,0x1c,0x00,0x13,0x01,0x4b,0x00,0x0c,0x30,0x0b,0x60
  .byte 0x0a,0x70,0x09,0x50,0x08,0xc0,0x06,0xd0,0x04,0xe0,0x02,0xf0
  .rva __gxx_personality_seh0
  .byte 0xff,0xff,0x01,0x72,0xe9,0x02,0xbe,0x08,0x00,0x00,0xe7,0x0c,0x3f,0x8a,0x2c,0x00
  .byte 0x82,0x11,0x05,0x00,0x00,0x9c,0x11,0xd4,0x03,0x8a,0x2c,0x00,0xb0,0x15,0x05,0xba
  .byte 0x2c,0x00,0x83,0x1b,0x9d,0x02,0x8a,0x2c,0x00,0xcc,0x1d,0x05,0xd3,0x2c,0x00,0xf5
  .byte 0x1d,0x05,0xd1,0x2c,0x00,0xe7,0x1e,0x05,0xd5,0x2c,0x00,0xec,0x22,0x05,0xae,0x2c
  .byte 0x00,0xfb,0x22,0x05,0xed,0x2b,0x00,0x83,0x24,0x05,0x8a,0x2c,0x00,0x92,0x24,0x05
  .byte 0xb5,0x2c,0x00,0xbe,0x24,0x05,0xb0,0x2c,0x00,0x9e,0x25,0x05,0x8f,0x2c,0x00,0x88
  .byte 0x29,0x05,0x8a,0x2c,0x00,0xc8,0x2b,0x05,0xd3,0x2c,0x00,0xd7,0x2b,0x05,0x8a,0x2c
  .byte 0x00,0xe8,0x2b,0x22,0x00,0x00,0x00,0x00
UI_4de6c:  # fn_35a50
  .byte 0x01,0x10,0x09,0x00,0x10,0x42,0x0c,0x30,0x0b,0x60,0x0a,0x70,0x09,0x50,0x08,0xc0
  .byte 0x06,0xd0,0x04,0xe0,0x02,0xf0,0x00,0x00
UI_4de84:  # fn_25c00
  .byte 0x19,0x35,0x12,0x00,0x35,0x98,0x3f,0x00,0x2c,0x88,0x3e,0x00,0x23,0x78,0x3d,0x00
  .byte 0x1b,0x68,0x3c,0x00,0x13,0x01,0x81,0x00,0x0c,0x30,0x0b,0x60,0x0a,0x70,0x09,0x50
  .byte 0x08,0xc0,0x06,0xd0,0x04,0xe0,0x02,0xf0
  .rva __gxx_personality_seh0
  .byte 0xff,0x9b,0xac,0x01,0x01,0xa0,0x01,0x96,0x02,0xb0,0x11,0xf9,0x48,0x00,0xa3,0x17
  .byte 0x71,0xe7,0x48,0x00,0x81,0x1c,0xaa,0x05,0xf9,0x48,0x00,0xbd,0x26,0x05,0xc4,0x48
  .byte 0x00,0xf6,0x27,0x05,0x9b,0x48,0x00,0xb5,0x29,0x05,0xcc,0x48,0x01,0xdc,0x29,0x1d
  .byte 0xf9,0x48,0x00,0xa1,0x2a,0x05,0xcc,0x48,0x01,0xb4,0x2a,0x86,0x01,0xf9,0x48,0x00
  .byte 0xa3,0x2c,0x05,0x89,0x48,0x00,0x8c,0x30,0x95,0x02,0xc4,0x48,0x00,0xe6,0x32,0x05
  .byte 0x91,0x49,0x00,0xf9,0x32,0x05,0x81,0x49,0x00,0x86,0x33,0x05,0xc8,0x49,0x00,0x9b
  .byte 0x35,0x05,0x91,0x49,0x00,0xab,0x35,0x05,0xb3,0x49,0x00,0xc3,0x35,0x05,0x99,0x49
  .byte 0x00,0x95,0x36,0x05,0x91,0x49,0x00,0xa6,0x36,0x05,0x84,0x48,0x00,0xc3,0x36,0x05
  .byte 0xf0,0x47,0x00,0xd5,0x36,0x05,0x8c,0x47,0x00,0xe4,0x36,0x05,0xf5,0x47,0x00,0x88
  .byte 0x38,0x05,0x91,0x49,0x00,0xcf,0x3a,0x99,0x07,0xb8,0x49,0x00,0xeb,0x47,0x05,0x00
  .byte 0x00,0xd7,0x49,0x05,0xdc,0x49,0x00,0x01,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
UI_4df60:  # static_init
  .byte 0x19,0x0b,0x05,0x00,0x0b,0x68,0x02,0x00,0x06,0x62,0x02,0x30,0x01,0x60,0x00,0x00
  .rva __gxx_personality_seh0
  .byte 0xff,0xff,0x01,0x00

  .section .pdata,"dr"
  .p2align 2
  .rva now_seconds,now_seconds+158,UI_4d048
  .rva fn_1430,fn_1430+22,UI_4d06c
  .rva fn_1450,fn_1450+1428,UI_4d07c
  .rva fn_19f0,fn_19f0+416,UI_4d098
  .rva fn_1b90,fn_1b90+393,UI_4d0b0
  .rva fn_1d20,fn_1d20+283,UI_4d0c0
  .rva fn_1e40,fn_1e40+235,UI_4d0cc
  .rva fn_1f30,fn_1f30+192,UI_4d0d4
  .rva fn_1ff0,fn_1ff0+50,UI_4d0e8
  .rva wstring_from_range,wstring_from_range+141,UI_4d0f4
  .rva fn_20c0,fn_20c0+159,UI_4d104
  .rva fn_2160,fn_2160+487,UI_4d110
  .rva fn_2350,fn_2350+650,UI_4d120
  .rva fn_25e0,fn_25e0+381,UI_4d130
  .rva fn_2760,fn_2760+130,UI_4d140
  .rva fn_27f0,fn_27f0+159,UI_4d150
  .rva fn_2890,fn_2890+71,UI_4d15c
  .rva fn_28e0,fn_28e0+33,UI_4d168
  .rva fn_2910,fn_2910+164,UI_4d16c
  .rva fn_29c0,fn_29c0+135,UI_4d17c
  .rva fn_2a50,fn_2a50+490,UI_4d19c
  .rva fn_2c40,fn_2c40+41,UI_4d1ac
  .rva fn_2c70,fn_2c70+614,UI_4d1b0
  .rva fn_2ee0,fn_2ee0+558,UI_4d1d4
  .rva fn_3110,fn_3110+2191,UI_4d224
  .rva fn_39a0,fn_39a0+108,UI_4d25c
  .rva fn_3a10,fn_3a10+87,UI_4d264
  .rva fn_3a70,fn_3a70+1535,UI_4d26c
  .rva CustomAnim_State,CustomAnim_State+136,UI_4d284
  .rva vise_plugin_init,vise_plugin_init+2391,UI_4d2a4
  .rva DllMain,DllMain+47,UI_4d31c
  .rva fn_4a90,fn_4a90+725,UI_4d324
  .rva free_clip,free_clip+25,UI_4d330
  .rva fn_4d90,fn_4d90+67,UI_4d334
  .rva fn_4de0,fn_4de0+253,UI_4d33c
  .rva fn_4ee0,fn_4ee0+253,UI_4d348
  .rva fn_4fe0,fn_4fe0+569,UI_4d354
  .rva fn_5220,fn_5220+285,UI_4d378
  .rva fn_5340,fn_5340+285,UI_4d384
  .rva fn_5460,fn_5460+285,UI_4d390
  .rva CustomAnim_Stop,CustomAnim_Stop+381,UI_4d39c
  .rva vise_plugin_shutdown,vise_plugin_shutdown+812,UI_4d3b8
  .rva fn_5a30,fn_5a30+277,UI_4d3d8
  .rva fn_5b50,fn_5b50+623,UI_4d3e4
  .rva play_file,play_file+1483,UI_4d418
  .rva CustomAnim_Play,CustomAnim_Play+594,UI_4d468
  .rva fn_65f0,fn_65f0+1972,UI_4d4a4
  .rva fn_6db0,fn_6db0+69,UI_4d50c
  .rva fn_6e00,fn_6e00+7458,UI_4d510
  .rva fn_8b30,fn_8b30+7402,UI_4d5f0
  .rva fn_a820,fn_a820+1497,UI_4d67c
  .rva _Z7fprintfP6_iobufPKcz,_Z7fprintfP6_iobufPKcz+34,UI_4d6e4
  .rva _Z8snprintfPcyPKcz,_Z8snprintfPcyPKcz+29,UI_4d6ec
  .rva fn_1d2e0,fn_1d2e0+168,UI_4d804
  .rva fn_1d390,fn_1d390+39,UI_4d6fc
  .rva fn_1d3c0,fn_1d3c0+121,UI_4d6f4
  .rva fn_1d440,fn_1d440+524,UI_4d700
  .rva fn_1d650,fn_1d650+168,UI_4d744
  .rva fn_1d700,fn_1d700+91,UI_4d6f8
  .rva fn_1d760,fn_1d760+277,UI_4d72c
  .rva fn_1d880,fn_1d880+2871,UI_4db3c
  .rva fn_1e3c0,fn_1e3c0+1526,UI_4d87c
  .rva fn_1e9c0,fn_1e9c0+4165,UI_4db9c
  .rva fn_1fa10,fn_1fa10+1843,UI_4dd64
  .rva ewan_fit,ewan_fit+5719,UI_4ddb4
  .rva fn_217b0,fn_217b0+10313,UI_4dc9c
  .rva fn_24000,fn_24000+2044,UI_4d764
  .rva fn_24800,fn_24800+305,UI_4d7ec
  .rva vise_log,vise_log+180,UI_4d7d0
  .rva fn_24a00,fn_24a00+119,UI_4d7e0
  .rva fn_24a80,fn_24a80+789,UI_4dadc
  .rva fn_24da0,fn_24da0+442,UI_4dac8
  .rva fn_24f60,fn_24f60+698,UI_4dab0
  .rva fn_25220,fn_25220+394,UI_4da54
  .rva fn_253b0,fn_253b0+530,UI_4da98
  .rva fn_255d0,fn_255d0+554,UI_4da68
  .rva fn_25800,fn_25800+658,UI_4da80
  .rva fn_25aa0,fn_25aa0+352,UI_4da44
  .rva fn_25c00,fn_25c00+9468,UI_4de84
  .rva ewan_sample,ewan_sample+9375,UI_4dc5c
  .rva _ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_releaseEv,_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_releaseEv+133,UI_4d924
  .rva _ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv,_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv+84,UI_4d91c
  .rva ClipPtr_delete,ClipPtr_delete+10,UI_4d6cc
  .rva ClipPtr_dispose,ClipPtr_dispose+168,UI_4d6d8
  .rva ClipPtr_get_deleter,ClipPtr_get_deleter+59,UI_4d6c4
  .rva ClipPtr_destroy,ClipPtr_destroy+10,UI_4d044
  .rva ClipPtr_dtor,ClipPtr_dtor+1,UI_4d040
  .rva fn_34230,fn_34230+346,UI_4da0c
  .rva fn_34390,fn_34390+376,UI_4d9f4
  .rva fn_34510,fn_34510+375,UI_4db84
  .rva fn_34690,fn_34690+33,UI_4d6d0
  .rva fn_346c0,fn_346c0+370,UI_4da18
  .rva fn_34840,fn_34840+375,UI_4d944
  .rva fn_349c0,fn_349c0+72,UI_4d95c
  .rva fn_34a10,fn_34a10+33,UI_4d6d4
  .rva fn_34a40,fn_34a40+418,UI_4d960
  .rva fn_34bf0,fn_34bf0+466,UI_4dc44
  .rva fn_34dd0,fn_34dd0+33,UI_4d908
  .rva fn_34e00,fn_34e00+564,UI_4db0c
  .rva fn_35040,fn_35040+913,UI_4d9b4
  .rva fn_353e0,fn_353e0+1079,UI_4db24
  .rva fn_35820,fn_35820+104,UI_4d864
  .rva fn_35890,fn_35890+433,UI_4dc2c
  .rva fn_35a50,fn_35a50+376,UI_4de6c
  .rva fn_35bd0,fn_35bd0+33,UI_4d918
  .rva fn_35c00,fn_35c00+353,UI_4d990
  .rva fn_35d70,fn_35d70+33,UI_4d90c
  .rva fn_35da0,fn_35da0+383,UI_4d978
  .rva fn_35f20,fn_35f20+33,UI_4d904
  .rva fn_35f50,fn_35f50+398,UI_4da24
  .rva fn_360e0,fn_360e0+33,UI_4d910
  .rva fn_36110,fn_36110+381,UI_4d9a8
  .rva fn_36290,fn_36290+430,UI_4daf4
  .rva fn_36440,fn_36440+367,UI_4dc14
  .rva fn_365b0,fn_365b0+367,UI_4d92c
  .rva fn_36720,fn_36720+383,UI_4da38
  .rva fn_368a0,fn_368a0+33,UI_4d914
  .rva fn_3e1f0,fn_3e1f0+288,UI_4d870
  .rva fn_3e960,fn_3e960+77,UI_4d738
  .rva fn_3e9b0,fn_3e9b0+456,UI_4d7c8
  .rva fn_3eb80,fn_3eb80+185,UI_4d750
  .rva fn_3ec40,fn_3ec40+723,UI_4d834
  .rva fn_3ef20,fn_3ef20+177,UI_4d820
  .rva fn_3efe0,fn_3efe0+368,UI_4d810
  .rva static_init,static_init+308,UI_4df60

  .ident "GCC: (GNU) 13-win32"
  .section .drectve,"yn"
  .ascii " -export:\"CustomAnim_Play\" -export:\"CustomAnim_State\" -export:\"CustomAnim_Stop\" -export:\"vise_plugin_init\" -export:\"vise_plugin_shutdown\""
