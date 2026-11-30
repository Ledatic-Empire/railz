# x86/shims.s: the macOS names the lowbit engine calls, on x86-64 Linux (lowbit x86 row, 2026-11-05).
# The engine's source is one file for every machine; these names are the whole of what macOS
# gave it that glibc does not.
#   CC_SHA256(data, len, md)       CommonCrypto's one-call SHA-256: OpenSSL's SHA256 has the same
#                                  three arguments and the same 32 bytes out (the transcript's row
#                                  hashes; anyone's sha256sum agrees)
#   CC_SHA256_Init/Update/Final    the running digest (L7 hashes a streamed file in pieces): OpenSSL's
#                                  SHA256_Init, SHA256_Update, SHA256_Final, the same arguments
#   clock_gettime_nsec_np(clk)     nanoseconds from clock_gettime; 4 is CLOCK_MONOTONIC_RAW on both
#                                  systems (timing lines only, never in a transcript)
#   dispatch_semaphore_*           the L4 pool's semaphores. LOWBIT_THREADS unset is one thread,
#                                  which creates the semaphores at load and never signals or waits
#                                  on them; create returns a harmless handle, signal and wait trap
#                                  (ud2), so a threaded run on Linux dies loudly instead of racing.
.intel_syntax noprefix
.text
.globl CC_SHA256
.globl CC_SHA256_Init
.globl CC_SHA256_Update
.globl CC_SHA256_Final
.globl clock_gettime_nsec_np
.globl dispatch_semaphore_create
.globl dispatch_semaphore_signal
.globl dispatch_semaphore_wait
.p2align 4
CC_SHA256:
    jmp SHA256@PLT
CC_SHA256_Init:
    jmp SHA256_Init@PLT
CC_SHA256_Update:
    jmp SHA256_Update@PLT
CC_SHA256_Final:
    jmp SHA256_Final@PLT
clock_gettime_nsec_np:
    sub rsp, 24
    mov rsi, rsp
    call clock_gettime@PLT
    mov rax, qword ptr [rsp]
    imul rax, rax, 1000000000
    add rax, qword ptr [rsp+8]
    add rsp, 24
    ret
dispatch_semaphore_create:
    mov rax, 8
    ret
dispatch_semaphore_signal:
dispatch_semaphore_wait:
    ud2
.section .note.GNU-stack,"",@progbits
