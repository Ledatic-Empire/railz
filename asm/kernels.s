# x86/kernels.s: the lowbit kernels and helpers for x86-64 Linux (System V), the scalar mirror of
# l2/quant_blk8.s, l2/qmatvec4.s, l3/helpers.s, l4/attn.s and l4/pool.s (lowbit x86 row, 2026-11-05).
# Every float64 step is the same IEEE operation in the same order as the arm64 kernel it mirrors
# (and so as the Rail loops those were held to): scalar mulsd then addsd, accumulators from +0.0,
# no fma, no vector lane. The integer parts (nibble products, their sums) are exact in any order.
# Rail's x86 backend ignores `link`, so this file is handed to gcc beside the emitted program; the
# names are bare ELF symbols, which is what the backend's `call name@PLT` resolves.
#
# The l2/, l3/, l4/ and l6/ names are files of the engine's source tree, which is not in this
# repository; NUMERICS.md R2 and R3 are src/MODEL.md's M2 and M3. This file is hand-written. In
# the engine's own tests it is held to the Python reference's dumps and to the Rail loops on an
# x86-64 runner. The 1-bit kernels at the end serve other checkpoints, not this model.
.intel_syntax noprefix
.text

# ---- helpers (l3/helpers.s, l4/pool.s) ----
.globl lb_ptr_add
.globl lb_set_bits
.globl lb_bits_at
.globl lb_sign_at
.globl lb_copy_at
.globl lb_f32_to_f64
.globl lb_put64
.globl lb_bf16_to_f64
.globl lb_argmax
.globl lb_f64_copy
.p2align 4
lb_ptr_add:                         # (p, n) -> p + n
    lea rax, [rdi+rsi]
    ret
lb_set_bits:                        # (fa, i, bits): fa[i] = the double with these bits (doubles at +8)
    mov qword ptr [rdi+rsi*8+8], rdx
    ret
lb_bits_at:                         # (p, off) -> the int64 at p + off
    mov rax, qword ptr [rdi+rsi]
    ret
lb_sign_at:                         # (p, off) -> bit 63 of the int64 at p + off (a double's sign)
    mov rax, qword ptr [rdi+rsi]
    shr rax, 63
    ret
lb_f32_to_f64:                      # (fa, src, n): fa[0..n) = the n float32 values at src, widened exactly
    add rdi, 8
    test rdx, rdx
    jz .Lf32_done
.Lf32_loop:
    movss xmm0, dword ptr [rsi]
    cvtss2sd xmm0, xmm0
    movsd qword ptr [rdi], xmm0
    add rsi, 4
    add rdi, 8
    dec rdx
    jnz .Lf32_loop
.Lf32_done:
    ret
lb_copy_at:                         # (dst, base, off, n): n bytes from base + off to dst (the source may be odd)
    add rsi, rdx
    mov rdx, rcx
    test rdx, rdx
    jz .Lcp_done
.Lcp_loop:
    movzx eax, byte ptr [rsi]
    mov byte ptr [rdi], al
    inc rsi
    inc rdi
    dec rdx
    jnz .Lcp_loop
.Lcp_done:
    ret
lb_put64:                           # (p, off, v): the int64 v at p + off
    mov qword ptr [rdi+rsi], rdx
    ret
lb_bf16_to_f64:                     # (fa, src, n): fa[0..n) = the n bf16 values at src, widened exactly
    add rdi, 8
    test rdx, rdx
    jz .Lbf_done
.Lbf_loop:
    movzx eax, word ptr [rsi]
    shl eax, 16
    movd xmm0, eax
    cvtss2sd xmm0, xmm0
    movsd qword ptr [rdi], xmm0
    add rsi, 2
    add rdi, 8
    dec rdx
    jnz .Lbf_loop
.Lbf_done:
    ret
lb_argmax:                          # (fa, n) -> the index of the largest double, the lowest on a tie
    lea rdx, [rdi+8]
    movsd xmm0, qword ptr [rdx]
    xor eax, eax
    mov rcx, 1
.Lam_loop:
    cmp rcx, rsi
    jge .Lam_done
    movsd xmm1, qword ptr [rdx+rcx*8]
    ucomisd xmm1, xmm0
    jbe .Lam_next
    movsd xmm0, xmm1
    mov rax, rcx
.Lam_next:
    inc rcx
    jmp .Lam_loop
.Lam_done:
    ret
lb_f64_copy:                        # (dst_fa, src, n): dst_fa[0..n) = the n doubles at src
    add rdi, 8
    mov rcx, rdx
    rep movsq
    ret

# ---- l2/quant_blk8.s: the blk8 activation rule (NUMERICS.md R2) ----
#   lb_quant_blk8(x, k, x_even, x_odd, act)
#   per group of 64: amax as bits with the sign cleared; a = the power of two with amax / a <= 127
#   by frexp of amax / 127.0 (a block of zeros gets 1.0); xq = round_half_away(x / a) clipped to
#   [-127, 127]; X = sum of xq; even xq to x_even, odd to x_odd; act[16g] = a bits, act[16g+8] = X.
# ROUND_AWAY: xmm12 (finite, |v| small) to the nearest int64 in rax, ties away from zero, exactly
# as fcvtas does: t = trunc(v), frac = v - t (exact), then up at frac >= 0.5, down at frac <= -0.5.
.macro ROUND_AWAY
    cvttsd2si rax, xmm12
    cvtsi2sd xmm13, rax
    subsd xmm12, xmm13
    comisd xmm12, xmm14
    jb 1f
    inc rax
    jmp 2f
1:
    comisd xmm12, xmm15
    ja 2f
    dec rax
2:
.endm
.globl lb_quant_blk8
.p2align 4
lb_quant_blk8:
    push rbx
    push r12
    push r13
    push r14
    shr rsi, 6                      # groups
    jz .Lqb_ret
    mov rax, 0x405FC00000000000     # 127.0
    movq xmm9, rax
    mov rax, 0x3FE0000000000000     # 0.5
    movq xmm14, rax
    mov rax, 0xBFE0000000000000     # -0.5
    movq xmm15, rax
    mov r10, 127
    mov r11, -127
    mov r9, 0x7fffffffffffffff
.Lqb_grp:
    mov r14, rdi                    # the group's start, read twice
    xor ebx, ebx                    # amax bits
    mov r12, 64
.Lqb_max:
    mov rax, qword ptr [rdi]
    add rdi, 8
    and rax, r9
    cmp rax, rbx
    cmova rbx, rax
    dec r12
    jnz .Lqb_max
    test rbx, rbx
    jz .Lqb_one                     # all zero: a = 1.0
    movq xmm10, rbx                 # amax
    divsd xmm10, xmm9               # t = amax / 127.0, one IEEE division
    movq rax, xmm10
    mov r13, rax
    shr r13, 52
    and r13, 0x7ff                  # the biased exponent of t (t is normal here)
    sub r13, 1022                   # frexp: t = m * 2^ex, m in [0.5, 1)
    mov r12, 0xfffffffffffff
    and rax, r12                    # the mantissa bits
    test rax, rax
    setz al                         # m == 0.5 exactly: a power of two needs no extra bit
    movzx eax, al
    sub r13, rax
    add r13, 1023
    shl r13, 52                     # a = 2^ex as float64 bits
    jmp .Lqb_scale
.Lqb_one:
    mov r13, 0x3FF0000000000000     # 1.0
.Lqb_scale:
    movq xmm11, r13                 # a
    mov qword ptr [r8], r13
    add r8, 8
    xor r13, r13                    # X
    mov r12, 32
.Lqb_pair:
    movsd xmm12, qword ptr [r14]
    divsd xmm12, xmm11              # x / a, exact
    ROUND_AWAY
    cmp rax, r10
    cmovg rax, r10
    cmp rax, r11
    cmovl rax, r11
    add r13, rax
    mov byte ptr [rdx], al
    inc rdx
    movsd xmm12, qword ptr [r14+8]
    divsd xmm12, xmm11
    ROUND_AWAY
    cmp rax, r10
    cmovg rax, r10
    cmp rax, r11
    cmovl rax, r11
    add r13, rax
    mov byte ptr [rcx], al
    inc rcx
    add r14, 16
    dec r12
    jnz .Lqb_pair
    mov qword ptr [r8], r13
    add r8, 8
    dec rsi
    jnz .Lqb_grp
.Lqb_ret:
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

# ---- l2/qmatvec4.s: one 4-bit matrix times one int8 vector (NUMERICS.md R3) ----
#   lb_qmatvec4(codes, scales, biases, x_even, x_odd, act, out, dims)
#   out and dims arrive on the stack (System V's 7th and 8th arguments): [rsp+8], [rsp+16] at entry.
#   Per row o, groups in ascending order: acc = acc + a[g] * (s[o,g] * G[o,g] + b[o,g] * X[g]),
#   G the exact integer sum over the group's 32 code bytes of lo * x_even[j] + hi * x_odd[j].
#   The group counter and the byte loop's end live in the red zone ([rsp-8], [rsp-16]); no calls.
.globl lb_qmatvec4
.p2align 4
lb_qmatvec4:
    push rbx
    push r12
    push r13
    push r14
    push r15
    push rbp
    mov r10, qword ptr [rsp+56]     # out
    mov r11, qword ptr [rsp+64]     # dims
    mov r12, qword ptr [r11]        # rows
    test r12, r12
    jz .Lqmv_done
    cmp qword ptr [r11+8], 0        # groups
    je .Lqmv_done
    mov rbx, rcx                    # x_even start
    mov r14, r8                     # x_odd start
    mov r15, r9                     # act start
.Lqmv_row:
    mov rcx, rbx
    mov r8, r14
    mov r9, r15
    mov rax, qword ptr [rsp+64]
    mov rax, qword ptr [rax+8]
    mov qword ptr [rsp-8], rax      # groups left
    xorpd xmm5, xmm5                # acc = +0.0
.Lqmv_grp:
    xor r11d, r11d                  # G
    lea rax, [rdi+32]
    mov qword ptr [rsp-16], rax     # the group's last code byte + 1
.Lqmv_byte:
    movzx eax, byte ptr [rdi]
    mov r13d, eax
    and eax, 15                     # the low nibble, code 2j
    shr r13d, 4                     # the high nibble, code 2j + 1
    movsx rbp, byte ptr [rcx]
    imul rax, rbp
    add r11, rax
    movsx rbp, byte ptr [r8]
    imul r13, rbp
    add r11, r13
    inc rdi
    inc rcx
    inc r8
    cmp rdi, qword ptr [rsp-16]
    jne .Lqmv_byte
    cvtsi2sd xmm0, r11              # G, exact in a double
    movzx eax, word ptr [rsi]
    shl eax, 16
    movd xmm1, eax
    cvtss2sd xmm1, xmm1             # s[o,g], bf16 widened exactly
    add rsi, 2
    movzx eax, word ptr [rdx]
    shl eax, 16
    movd xmm2, eax
    cvtss2sd xmm2, xmm2             # b[o,g]
    add rdx, 2
    movsd xmm3, qword ptr [r9]      # a[g]
    mov rax, qword ptr [r9+8]
    cvtsi2sd xmm4, rax              # X[g], an exact integer, to a double
    add r9, 16
    mulsd xmm1, xmm0                # s * G
    mulsd xmm2, xmm4                # b * X
    addsd xmm1, xmm2
    mulsd xmm1, xmm3                # a * (...)
    addsd xmm5, xmm1                # acc
    dec qword ptr [rsp-8]
    jnz .Lqmv_grp
    movsd qword ptr [r10], xmm5
    add r10, 8
    dec r12
    jnz .Lqmv_row
.Lqmv_done:
    pop rbp
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

# ---- l4/attn.s: the two attention inner loops (NUMERICS.md R5, R7) ----
#   lb_attn_scores(q, kc, n, stride, cptr, sc, hd): sc[j] = (((0.0 + q0*k0) + ... + q[hd-1]*k[hd-1]) * c
#   hd (128 or 256) is the seventh argument, on the stack: [rsp+8] at entry.
.globl lb_attn_scores
.globl lb_attn_out
.p2align 4
lb_attn_scores:
    movsd xmm4, qword ptr [r8]      # c
    mov rax, qword ptr [rsp+8]
    mov qword ptr [rsp-8], rax      # hd, in the red zone (no calls here)
    xor r10, r10                    # j
.Ls_j:
    cmp r10, rdx
    jge .Ls_done
    mov r11, r10
    imul r11, rcx
    add r11, rsi                    # key row j
    xorpd xmm0, xmm0
    xor eax, eax
    mov r8, rdi
.Ls_i:
    movsd xmm1, qword ptr [r8]
    movsd xmm2, qword ptr [r11]
    mulsd xmm1, xmm2
    addsd xmm0, xmm1
    add r8, 8
    add r11, 8
    inc eax
    cmp rax, qword ptr [rsp-8]
    jl .Ls_i
    mulsd xmm0, xmm4
    movsd qword ptr [r9+r10*8], xmm0
    inc r10
    jmp .Ls_j
.Ls_done:
    ret

#   lb_attn_out(e, vc, n, stride, sptr, out, hd): out[i] = (((0.0 + E0*v0[i]) + E1*v1[i]) + ...) / S
#   e holds Rail-tagged integers (value << 1 | 1); j outer so each value row is read once, every
#   out[i] still seeing its own products in ascending j from +0.0.
lb_attn_out:
    movsd xmm4, qword ptr [r8]      # S
    mov rax, qword ptr [rsp+8]
    mov qword ptr [rsp-8], rax      # hd
    xorpd xmm0, xmm0
    mov r11, r9
    xor eax, eax
.Lo_zero:
    movsd qword ptr [r11], xmm0
    add r11, 8
    inc eax
    cmp rax, qword ptr [rsp-8]
    jl .Lo_zero
    xor r10, r10                    # j
.Lo_j:
    cmp r10, rdx
    jge .Lo_div
    mov rax, qword ptr [rdi+r10*8]
    sar rax, 1
    cvtsi2sd xmm1, rax              # E_j
    mov r11, r10
    imul r11, rcx
    add r11, rsi                    # value row j
    mov r8, r9
    xor eax, eax
.Lo_i:
    movsd xmm2, qword ptr [r11]
    movsd xmm3, qword ptr [r8]
    mulsd xmm2, xmm1                # E_j * v_j[i]
    addsd xmm3, xmm2
    movsd qword ptr [r8], xmm3
    add r11, 8
    add r8, 8
    inc eax
    cmp rax, qword ptr [rsp-8]
    jl .Lo_i
    inc r10
    jmp .Lo_j
.Lo_div:
    mov r8, r9
    xor eax, eax
.Lo_d:
    movsd xmm3, qword ptr [r8]
    divsd xmm3, xmm4
    movsd qword ptr [r8], xmm3
    add r8, 8
    inc eax
    cmp rax, qword ptr [rsp-8]
    jl .Lo_d
    ret
# ---- l5/delta.s: one token of the gated delta rule for one value head (NUMERICS.md R17) ----
#   lb_delta_step(S, k, v, q, gb, y): S 128 rows of 128 doubles; k, v, q 128 doubles; gb = g, beta; y out.
#   Per row i: S[i][j] *= g; kv = sum_j S[i][j] k[j] (j ascending from +0.0); delta = (v[i] - kv) beta;
#   S[i][j] += k[j] delta; y[i] = sum_j S[i][j] q[j]. The same operations in the same order as l5/delta.s.
#   q's address sits in the red zone ([rsp-8]); no calls are made.
.globl lb_delta_step
.p2align 4
lb_delta_step:
    movsd xmm4, qword ptr [r8]      # g
    movsd xmm5, qword ptr [r8+8]    # beta
    mov qword ptr [rsp-8], rcx      # q
    xor r10, r10                    # i
.Ld_row:
    cmp r10, 128
    jge .Ld_done
    mov r11, r10
    shl r11, 10
    add r11, rdi                    # S row i
    xorpd xmm0, xmm0
    xor eax, eax
    mov r8, r11                     # S walker
    mov rcx, rsi                    # k walker
.Ld_kv:
    movsd xmm1, qword ptr [r8]
    mulsd xmm1, xmm4                # S * g
    movsd qword ptr [r8], xmm1
    movsd xmm2, qword ptr [rcx]
    mulsd xmm1, xmm2                # S * k
    addsd xmm0, xmm1
    add r8, 8
    add rcx, 8
    inc eax
    cmp eax, 128
    jl .Ld_kv
    movsd xmm3, qword ptr [rdx+r10*8]   # v[i]
    subsd xmm3, xmm0                # v - kv
    mulsd xmm3, xmm5                # delta
    xorpd xmm0, xmm0
    xor eax, eax
    mov r8, r11                     # S walker
    mov rcx, rsi                    # k walker
    mov r11, qword ptr [rsp-8]      # q walker
.Ld_up:
    movsd xmm2, qword ptr [rcx]
    mulsd xmm2, xmm3                # k * delta
    movsd xmm1, qword ptr [r8]
    addsd xmm1, xmm2                # S + k delta
    movsd qword ptr [r8], xmm1
    movsd xmm2, qword ptr [r11]
    mulsd xmm1, xmm2                # S * q
    addsd xmm0, xmm1
    add r8, 8
    add rcx, 8
    add r11, 8
    inc eax
    cmp eax, 128
    jl .Ld_up
    movsd qword ptr [r9+r10*8], xmm0    # y[i]
    inc r10
    jmp .Ld_row
.Ld_done:
    ret
# ---- l6: the 1-bit kernels (NUMERICS.md R2, R3 over groups of 128), scalar mirrors of l6/quant_blk1.s and
# l6/qmatvec1.s. f16 widens through F16C's vcvtph2ps (every GitHub x86-64 runner has it).
.globl lb_f16_to_f64
.globl lb_quant_blk1
.globl lb_qmatvec1
.p2align 4
lb_f16_to_f64:                      # (fa, src, n): fa[0..n) = the n float16 values at src, widened exactly
    add rdi, 8
    test rdx, rdx
    jz .Lf16_done
.Lf16_loop:
    movzx eax, word ptr [rsi]
    movd xmm0, eax
    vcvtph2ps xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movsd qword ptr [rdi], xmm0
    add rsi, 2
    add rdi, 8
    dec rdx
    jnz .Lf16_loop
.Lf16_done:
    ret

#   lb_quant_blk1(x, k, xp, act): l2's blk8 rule over groups of 128; xp[128 g + 16 b + i] = xq[128 g + 8 i + b]
lb_quant_blk1:
    push rbx
    push r12
    push r13
    push r14
    shr rsi, 7                      # groups
    jz .Lq1_ret
    mov rax, 0x405FC00000000000     # 127.0
    movq xmm9, rax
    mov rax, 0x3FE0000000000000     # 0.5
    movq xmm14, rax
    mov rax, 0xBFE0000000000000     # -0.5
    movq xmm15, rax
    mov r10, 127
    mov r11, -127
    mov r9, 0x7fffffffffffffff
.Lq1_grp:
    mov r14, rdi                    # the group's start, read twice
    xor ebx, ebx                    # amax bits
    mov r12, 128
.Lq1_max:
    mov rax, qword ptr [rdi]
    add rdi, 8
    and rax, r9
    cmp rax, rbx
    cmova rbx, rax
    dec r12
    jnz .Lq1_max
    test rbx, rbx
    jz .Lq1_one
    movq xmm10, rbx
    divsd xmm10, xmm9               # t = amax / 127.0
    movq rax, xmm10
    mov r13, rax
    shr r13, 52
    and r13, 0x7ff
    sub r13, 1022
    mov r12, 0xfffffffffffff
    and rax, r12
    test rax, rax
    setz al
    movzx eax, al
    sub r13, rax
    add r13, 1023
    shl r13, 52
    jmp .Lq1_scale
.Lq1_one:
    mov r13, 0x3FF0000000000000
.Lq1_scale:
    movq xmm11, r13                 # a
    mov qword ptr [rcx], r13
    add rcx, 8
    xor r13, r13                    # X
    xor r12, r12                    # j
.Lq1_elem:
    movsd xmm12, qword ptr [r14+r12*8]
    divsd xmm12, xmm11
    ROUND_AWAY
    cmp rax, r10
    cmovg rax, r10
    cmp rax, r11
    cmovl rax, r11
    add r13, rax
    mov r8, r12
    and r8, 7                       # plane b = j & 7
    shl r8, 4
    mov rbx, r12
    shr rbx, 3                      # i = j >> 3
    add r8, rbx
    mov byte ptr [rdx+r8], al
    inc r12
    cmp r12, 128
    jl .Lq1_elem
    add rdx, 128
    mov qword ptr [rcx], r13
    add rcx, 8
    dec rsi
    jnz .Lq1_grp
.Lq1_ret:
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

#   lb_qmatvec1(codes, scales, biases, xp, act, out, dims): G over a group of 128 as the NEON kernel does it,
#   with SSE: the 16 code bytes, then for each plane b the bytes (byte >> b) & 1 (psrlw on the words,
#   pand with 0x01 bytes: the bits shifted across a byte boundary are masked away) times plane b's int8
#   through pmaddubsw (unsigned by signed, 8 int16 pair sums, no saturation: |x| <= 127), summed in int16
#   over the 8 planes (at most 8 * 254), widened by pmaddwd and added across the lanes. Then
#   acc = acc + a (s G + b X) as the 4-bit kernel, f16 scales through F16C. dims on the stack.
#   The scalar bit loop this replaces ran past 900 s on 21 tokens on a GitHub runner (2026-11-05).
lb_qmatvec1:
    push rbx
    push r12
    push r13
    push r14
    push r15
    push rbp
    mov r11, qword ptr [rsp+56]     # dims
    mov r12, qword ptr [r11]        # rows
    test r12, r12
    jz .Lq1v_done
    mov rbx, rcx                    # xp start
    mov r14, r8                     # act start
    mov qword ptr [rsp-16], r11     # dims, read per row for the group count
    mov rax, 0x0101010101010101
    movq xmm9, rax
    punpcklqdq xmm9, xmm9           # 16 bytes of 0x01
    mov rax, 0x0001000100010001
    movq xmm10, rax
    punpcklqdq xmm10, xmm10         # 8 words of 1
.Lq1v_row:
    mov rcx, rbx
    mov r8, r14
    mov rax, qword ptr [rsp-16]
    mov rax, qword ptr [rax+8]
    mov qword ptr [rsp-8], rax      # groups left
    xorpd xmm5, xmm5                # acc
.Lq1v_grp:
    movdqu xmm0, xmmword ptr [rdi]  # the group's 16 code bytes
    pxor xmm6, xmm6                 # int16 sums over the planes
    xor r13d, r13d                  # plane b
.Lq1v_plane:
    movdqa xmm1, xmm0
    movd xmm7, r13d
    psrlw xmm1, xmm7                # every word right by b
    pand xmm1, xmm9                 # bit b of each byte, as 0 or 1
    mov r15, r13
    shl r15, 4
    movdqu xmm2, xmmword ptr [rcx+r15]   # plane b: 16 int8
    pmaddubsw xmm1, xmm2            # 8 int16: pairs of (bit * x)
    paddw xmm6, xmm1
    inc r13d
    cmp r13d, 8
    jl .Lq1v_plane
    pmaddwd xmm6, xmm10             # 4 int32
    movdqa xmm7, xmm6
    psrldq xmm7, 8
    paddd xmm6, xmm7
    movdqa xmm7, xmm6
    psrldq xmm7, 4
    paddd xmm6, xmm7
    movd r11d, xmm6
    movsxd r11, r11d                # G
    add rdi, 16
    add rcx, 128
    cvtsi2sd xmm0, r11
    movzx eax, word ptr [rsi]
    movd xmm1, eax
    vcvtph2ps xmm1, xmm1
    cvtss2sd xmm1, xmm1             # s[o,g]
    add rsi, 2
    movzx eax, word ptr [rdx]
    movd xmm2, eax
    vcvtph2ps xmm2, xmm2
    cvtss2sd xmm2, xmm2             # b[o,g]
    add rdx, 2
    movsd xmm3, qword ptr [r8]      # a[g]
    mov rax, qword ptr [r8+8]
    cvtsi2sd xmm4, rax              # X[g]
    add r8, 16
    mulsd xmm1, xmm0                # s * G
    mulsd xmm2, xmm4                # b * X
    addsd xmm1, xmm2
    mulsd xmm1, xmm3                # a * (...)
    addsd xmm5, xmm1                # acc
    dec qword ptr [rsp-8]
    jnz .Lq1v_grp
    movsd qword ptr [r9], xmm5
    add r9, 8
    dec r12
    jnz .Lq1v_row
.Lq1v_done:
    pop rbp
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret
.section .note.GNU-stack,"",@progbits
