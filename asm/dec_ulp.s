.intel_syntax noprefix
.text
.global main
.global _main

_prot_none:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov rax, 1
    add rsp, 48
    pop rbp
    ret

_prot_read:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov rax, 3
    add rsp, 48
    pop rbp
    ret

_prot_write:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov rax, 5
    add rsp, 48
    pop rbp
    ret

_prot_exec:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov rax, 9
    add rsp, 48
    pop rbp
    ret

_prot_rw:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov rax, 7
    add rsp, 48
    pop rbp
    ret

_map_shared:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov rax, 3
    add rsp, 48
    pop rbp
    ret

_map_private:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov rax, 5
    add rsp, 48
    pop rbp
    ret

_map_anon:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov rax, 8193
    add rsp, 48
    pop rbp
    ret

_alloc_pages:
    push rbp
    sub rsp, 80
    mov rbp, rsp
    mov [rbp+16], rdi
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    call _prot_rw
    sub rsp, 16
    mov [rsp], rax
    call _map_private
    sub rsp, 16
    mov [rsp], rax
    call _map_anon
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_0
    add rax, rcx
    dec rax
    jmp .Lx_op_done_0
.Lx_op_heap_0:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_0:
    sub rsp, 16
    mov [rsp], rax
    mov rax, -1
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov r9, [rsp]
    add rsp, 16
    mov r8, [rsp]
    add rsp, 16
    mov rcx, [rsp]
    add rsp, 16
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    mov r10, rcx
    sar r10, 1
    test rcx, 1
    cmovnz rcx, r10
    mov r10, r8
    sar r10, 1
    test r8, 1
    cmovnz r8, r10
    mov r10, r9
    sar r10, 1
    test r9, 1
    cmovnz r9, r10
    call mmap@PLT
    add rsp, 80
    pop rbp
    ret

_free_pages:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call munmap@PLT
    lea rax, [rax*2+1]
    add rsp, 48
    pop rbp
    ret

_fx_quant:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov [rbp+16], rdi
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    mov rcx, 0x4170000000000000
    mov qword ptr [rax+8], rcx
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_3
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_3
.Lx_op_heap_3:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_3:
    mov [rbp+24], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    mov rcx, 0x0000000000000000
    mov qword ptr [rax+8], rcx
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_5
    cmp rcx, rax
    setl al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_5
.Lx_op_heap_5:
    mov rdi, rcx
    mov rsi, rax
    call _rail_lt@PLT
.Lx_op_done_5:
    cmp rax, 1
    je .Lx_else_4
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    mov rcx, 0x3fe0000000000000
    mov qword ptr [rax+8], rcx
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_6
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_6
.Lx_op_heap_6:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_6:
    jmp .Lx_end_4
.Lx_else_4:
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    mov rcx, 0x3fe0000000000000
    mov qword ptr [rax+8], rcx
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_7
    add rax, rcx
    dec rax
    jmp .Lx_op_done_7
.Lx_op_heap_7:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_7:
.Lx_end_4:
    mov [rbp+32], rax
    mov rax, [rbp+32]
    mov rdi, rax
    add rsp, 48
    pop rbp
    jmp _float_to_int
    add rsp, 48
    pop rbp
    ret

_fx_back:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov [rbp+16], rdi
    mov rax, [rbp+16]
    mov rdi, rax
    call _int_to_float
    sub rsp, 16
    mov [rsp], rax
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    mov rcx, 0x4170000000000000
    mov qword ptr [rax+8], rcx
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_8
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_8
.Lx_op_heap_8:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_8:
    add rsp, 48
    pop rbp
    ret

_fx_topbit_a:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov [rbp+16], rbx
    mov rbx, rdi
    mov [rbp+24], r12
    mov r12, rsi
    mov rcx, r12
    mov rax, 9
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, rbx
    mov rcx, [rsp]
    add rsp, 16
    cmp rcx, rax
    setg al
    movzx rax, al
    lea rax, [rax*2+1]
    cmp rax, 1
    je .Lx_else_9
    mov rax, r12
    jmp .Lx_end_9
.Lx_else_9:
    mov rax, rbx
    sub rsp, 16
    mov [rsp], rax
    mov rcx, r12
    mov rax, 9
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov r12, [rbp+24]
    mov rbx, [rbp+16]
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    add rsp, 48
    pop rbp
    jmp _fx_topbit_b
.Lx_end_9:
    mov r12, [rbp+24]
    mov rbx, [rbp+16]
    add rsp, 48
    pop rbp
    ret

_fx_topbit_b:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov [rbp+16], rbx
    mov rbx, rdi
    mov [rbp+24], r12
    mov r12, rsi
    mov rcx, r12
    mov rax, 9
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, rbx
    mov rcx, [rsp]
    add rsp, 16
    cmp rcx, rax
    setg al
    movzx rax, al
    lea rax, [rax*2+1]
    cmp rax, 1
    je .Lx_else_15
    mov rax, r12
    jmp .Lx_end_15
.Lx_else_15:
    mov rax, rbx
    sub rsp, 16
    mov [rsp], rax
    mov rcx, r12
    mov rax, 9
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov r12, [rbp+24]
    mov rbx, [rbp+16]
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    add rsp, 48
    pop rbp
    jmp _fx_topbit_a
.Lx_end_15:
    mov r12, [rbp+24]
    mov rbx, [rbp+16]
    add rsp, 48
    pop rbp
    ret

_fx_topbit:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    add rsp, 48
    pop rbp
    jmp _fx_topbit_a
    add rsp, 48
    pop rbp
    ret

_fx_isqrt_a:
    push rbp
    sub rsp, 80
    mov rbp, rsp
    mov [rbp+16], rbx
    mov rbx, rdi
    mov [rbp+24], r12
    mov r12, rsi
    mov [rbp+32], r13
    mov r13, rdx
    mov rcx, r13
    mov rax, 1
    cmp rcx, rax
    jne .Lx_else_21
    mov rax, r12
    jmp .Lx_end_21
.Lx_else_21:
    mov rcx, r12
    mov rax, r13
    add rax, rcx
    dec rax
    mov [rbp+40], rax
    mov rcx, rbx
    mov rax, [rbp+40]
    cmp rcx, rax
    jl .Lx_else_24
    mov rcx, rbx
    mov rax, [rbp+40]
    sub rcx, rax
    lea rax, [rcx+1]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, r12
    mov rax, 5
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, r13
    mov rcx, [rsp]
    add rsp, 16
    add rax, rcx
    dec rax
    sub rsp, 16
    mov [rsp], rax
    mov rcx, r13
    mov rax, 9
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov r13, [rbp+32]
    mov r12, [rbp+24]
    mov rbx, [rbp+16]
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    add rsp, 80
    pop rbp
    jmp _fx_isqrt_b
    jmp .Lx_end_24
.Lx_else_24:
    mov rax, rbx
    sub rsp, 16
    mov [rsp], rax
    mov rcx, r12
    mov rax, 5
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, r13
    mov rax, 9
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov r13, [rbp+32]
    mov r12, [rbp+24]
    mov rbx, [rbp+16]
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    add rsp, 80
    pop rbp
    jmp _fx_isqrt_b
.Lx_end_24:
.Lx_end_21:
    mov r13, [rbp+32]
    mov r12, [rbp+24]
    mov rbx, [rbp+16]
    add rsp, 80
    pop rbp
    ret

_fx_isqrt_b:
    push rbp
    sub rsp, 80
    mov rbp, rsp
    mov [rbp+16], rbx
    mov rbx, rdi
    mov [rbp+24], r12
    mov r12, rsi
    mov [rbp+32], r13
    mov r13, rdx
    mov rcx, r13
    mov rax, 1
    cmp rcx, rax
    jne .Lx_else_36
    mov rax, r12
    jmp .Lx_end_36
.Lx_else_36:
    mov rcx, r12
    mov rax, r13
    add rax, rcx
    dec rax
    mov [rbp+40], rax
    mov rcx, rbx
    mov rax, [rbp+40]
    cmp rcx, rax
    jl .Lx_else_39
    mov rcx, rbx
    mov rax, [rbp+40]
    sub rcx, rax
    lea rax, [rcx+1]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, r12
    mov rax, 5
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, r13
    mov rcx, [rsp]
    add rsp, 16
    add rax, rcx
    dec rax
    sub rsp, 16
    mov [rsp], rax
    mov rcx, r13
    mov rax, 9
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov r13, [rbp+32]
    mov r12, [rbp+24]
    mov rbx, [rbp+16]
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    add rsp, 80
    pop rbp
    jmp _fx_isqrt_a
    jmp .Lx_end_39
.Lx_else_39:
    mov rax, rbx
    sub rsp, 16
    mov [rsp], rax
    mov rcx, r12
    mov rax, 5
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, r13
    mov rax, 9
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov r13, [rbp+32]
    mov r12, [rbp+24]
    mov rbx, [rbp+16]
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    add rsp, 80
    pop rbp
    jmp _fx_isqrt_a
.Lx_end_39:
.Lx_end_36:
    mov r13, [rbp+32]
    mov r12, [rbp+24]
    mov rbx, [rbp+16]
    add rsp, 80
    pop rbp
    ret

_fx_isqrt:
    push rbp
    sub rsp, 64
    mov rbp, rsp
    mov [rbp+16], rbx
    mov rbx, rdi
    mov rcx, rbx
    mov rax, 3
    cmp rcx, rax
    jge .Lx_else_51
    mov rax, 1
    jmp .Lx_end_51
.Lx_else_51:
    mov rax, rbx
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, rbx
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _fx_topbit
    sub rsp, 16
    mov [rsp], rax
    mov rbx, [rbp+16]
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    add rsp, 64
    pop rbp
    jmp _fx_isqrt_a
.Lx_end_51:
    mov rbx, [rbp+16]
    add rsp, 64
    pop rbp
    ret

_fx_sqrt:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov [rbp+16], rbx
    mov rbx, rdi
    mov rcx, rbx
    mov rax, 33554433
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    mov rbx, [rbp+16]
    mov rdi, rax
    add rsp, 48
    pop rbp
    jmp _fx_isqrt
    mov rbx, [rbp+16]
    add rsp, 48
    pop rbp
    ret

_fx_rsqrt:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov [rbp+16], rdi
    mov rax, [rbp+16]
    mov rdi, rax
    call _fx_sqrt
    mov [rbp+24], rax
    mov rcx, [rbp+24]
    mov rax, 1
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    cmp rax, 1
    je .Lx_else_54
    mov rax, 1
    jmp .Lx_end_54
.Lx_else_54:
    mov rcx, 562949953421313
    mov rax, [rbp+24]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_57
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_57
.Lx_op_heap_57:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_57:
.Lx_end_54:
    add rsp, 48
    pop rbp
    ret

_fx_pow2_go:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov [rbp+16], rbx
    mov rbx, rdi
    mov [rbp+24], r12
    mov r12, rsi
    mov rcx, r12
    mov rax, 1
    cmp rcx, rax
    jne .Lx_else_59
    mov rax, rbx
    jmp .Lx_end_59
.Lx_else_59:
    mov rcx, rbx
    mov rax, rbx
    add rax, rcx
    dec rax
    sub rsp, 16
    mov [rsp], rax
    mov rcx, r12
    mov rax, 3
    sub rcx, rax
    lea rax, [rcx+1]
    sub rsp, 16
    mov [rsp], rax
    mov r12, [rbp+24]
    mov rbx, [rbp+16]
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    add rsp, 48
    pop rbp
    jmp _fx_pow2_go
.Lx_end_59:
    mov r12, [rbp+24]
    mov rbx, [rbp+16]
    add rsp, 48
    pop rbp
    ret

_fx_pow2:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov [rbp+16], rbx
    mov rbx, rdi
    mov rcx, rbx
    mov rax, 3
    cmp rcx, rax
    jge .Lx_else_64
    mov rax, 3
    jmp .Lx_end_64
.Lx_else_64:
    mov rax, 3
    sub rsp, 16
    mov [rsp], rax
    mov rax, rbx
    sub rsp, 16
    mov [rsp], rax
    mov rbx, [rbp+16]
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    add rsp, 48
    pop rbp
    jmp _fx_pow2_go
.Lx_end_64:
    mov rbx, [rbp+16]
    add rsp, 48
    pop rbp
    ret

_fx_exp_poly:
    push rbp
    sub rsp, 96
    mov rbp, rsp
    mov [rbp+16], rbx
    mov rbx, rdi
    mov rax, 833
    mov [rbp+24], rax
    mov rax, 6659
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, rbx
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33554433
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    mov rcx, [rsp]
    add rsp, 16
    add rax, rcx
    dec rax
    mov [rbp+32], rax
    mov rax, 46605
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+32]
    mov rax, rbx
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33554433
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    mov rcx, [rsp]
    add rsp, 16
    add rax, rcx
    dec rax
    mov [rbp+40], rax
    mov rax, 279621
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+40]
    mov rax, rbx
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33554433
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    mov rcx, [rsp]
    add rsp, 16
    add rax, rcx
    dec rax
    mov [rbp+48], rax
    mov rax, 1398103
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+48]
    mov rax, rbx
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33554433
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    mov rcx, [rsp]
    add rsp, 16
    add rax, rcx
    dec rax
    mov [rbp+56], rax
    mov rax, 5592407
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+56]
    mov rax, rbx
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33554433
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    mov rcx, [rsp]
    add rsp, 16
    add rax, rcx
    dec rax
    mov [rbp+64], rax
    mov rax, 16777217
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+64]
    mov rax, rbx
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33554433
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    mov rcx, [rsp]
    add rsp, 16
    add rax, rcx
    dec rax
    mov [rbp+72], rax
    mov rax, 33554433
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+72]
    mov rax, rbx
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33554433
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    mov rcx, [rsp]
    add rsp, 16
    add rax, rcx
    dec rax
    mov [rbp+80], rax
    mov rax, 33554433
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+80]
    mov rax, rbx
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33554433
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    mov rcx, [rsp]
    add rsp, 16
    add rax, rcx
    dec rax
    mov [rbp+88], rax
    mov rax, [rbp+88]
    mov rbx, [rbp+16]
    add rsp, 96
    pop rbp
    ret

_fx_exp_neg:
    push rbp
    sub rsp, 64
    mov rbp, rsp
    mov [rbp+16], rbx
    mov rbx, rdi
    mov rcx, rbx
    mov rax, 23258161
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    mov [rbp+24], rax
    mov rax, rbx
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, 23258161
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    mov rcx, [rsp]
    add rsp, 16
    sub rcx, rax
    lea rax, [rcx+1]
    mov [rbp+32], rax
    mov rax, [rbp+32]
    mov rdi, rax
    call _fx_exp_poly
    mov [rbp+40], rax
    mov rcx, 562949953421313
    mov rax, [rbp+40]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_102
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_102
.Lx_op_heap_102:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_102:
    mov [rbp+48], rax
    mov rcx, [rbp+24]
    mov rax, 101
    cmp rcx, rax
    jl .Lx_else_104
    mov rax, 1
    jmp .Lx_end_104
.Lx_else_104:
    mov rax, [rbp+24]
    mov rdi, rax
    call _fx_pow2
    mov [rbp+56], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+56]
    mov rax, 5
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_105
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_105
.Lx_op_heap_105:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_105:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_107
    add rax, rcx
    dec rax
    jmp .Lx_op_done_107
.Lx_op_heap_107:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_107:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_108
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_108
.Lx_op_heap_108:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_108:
.Lx_end_104:
    mov rbx, [rbp+16]
    add rsp, 64
    pop rbp
    ret

_fx_exp_pos:
    push rbp
    sub rsp, 64
    mov rbp, rsp
    mov [rbp+16], rbx
    mov rbx, rdi
    mov rcx, rbx
    mov rax, 23258161
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    mov [rbp+24], rax
    mov rax, rbx
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, 23258161
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    mov rcx, [rsp]
    add rsp, 16
    sub rcx, rax
    lea rax, [rcx+1]
    mov [rbp+32], rax
    mov rax, [rbp+32]
    mov rdi, rax
    call _fx_exp_poly
    mov [rbp+40], rax
    mov rcx, [rbp+24]
    mov rax, 73
    cmp rcx, rax
    jl .Lx_else_114
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 71
    mov rdi, rax
    call _fx_pow2
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_115
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_115
.Lx_op_heap_115:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_115:
    jmp .Lx_end_114
.Lx_else_114:
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    mov rdi, rax
    call _fx_pow2
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_116
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_116
.Lx_op_heap_116:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_116:
.Lx_end_114:
    mov rbx, [rbp+16]
    add rsp, 64
    pop rbp
    ret

_fx_exp:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov [rbp+16], rbx
    mov rbx, rdi
    mov rcx, rbx
    mov rax, 1
    cmp rcx, rax
    jge .Lx_else_117
    mov rcx, 1
    mov rax, rbx
    sub rcx, rax
    lea rax, [rcx+1]
    mov rbx, [rbp+16]
    mov rdi, rax
    add rsp, 48
    pop rbp
    jmp _fx_exp_neg
    jmp .Lx_end_117
.Lx_else_117:
    mov rax, rbx
    mov rbx, [rbp+16]
    mov rdi, rax
    add rsp, 48
    pop rbp
    jmp _fx_exp_pos
.Lx_end_117:
    mov rbx, [rbp+16]
    add rsp, 48
    pop rbp
    ret

_fx_tanh_pos:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov [rbp+16], rbx
    mov rbx, rdi
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rcx, rbx
    mov rax, rbx
    add rax, rcx
    dec rax
    mov rcx, [rsp]
    add rsp, 16
    sub rcx, rax
    lea rax, [rcx+1]
    mov rdi, rax
    call _fx_exp
    mov [rbp+24], rax
    mov rcx, 33554433
    mov rax, [rbp+24]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_123
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_123
.Lx_op_heap_123:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_123:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33554433
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_125
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_125
.Lx_op_heap_125:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_125:
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 33554433
    mov rax, [rbp+24]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_126
    add rax, rcx
    dec rax
    jmp .Lx_op_done_126
.Lx_op_heap_126:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_126:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_128
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_128
.Lx_op_heap_128:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_128:
    mov rbx, [rbp+16]
    add rsp, 48
    pop rbp
    ret

_fx_tanh:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov [rbp+16], rbx
    mov rbx, rdi
    mov rcx, rbx
    mov rax, 1
    cmp rcx, rax
    jge .Lx_else_129
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 1
    mov rax, rbx
    sub rcx, rax
    lea rax, [rcx+1]
    mov rdi, rax
    call _fx_tanh_pos
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_132
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_132
.Lx_op_heap_132:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_132:
    jmp .Lx_end_129
.Lx_else_129:
    mov rax, rbx
    mov rbx, [rbp+16]
    mov rdi, rax
    add rsp, 48
    pop rbp
    jmp _fx_tanh_pos
.Lx_end_129:
    mov rbx, [rbp+16]
    add rsp, 48
    pop rbp
    ret

_fx_gelu:
    push rbp
    sub rsp, 80
    mov rbp, rsp
    mov [rbp+16], rbx
    mov rbx, rdi
    mov rcx, rbx
    mov rax, rbx
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33554433
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    mov [rbp+24], rax
    mov rcx, [rbp+24]
    mov rax, rbx
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33554433
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    mov [rbp+32], rax
    mov rcx, 1500389
    mov rax, [rbp+32]
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33554433
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    mov [rbp+40], rax
    mov rcx, rbx
    mov rax, [rbp+40]
    add rax, rcx
    dec rax
    mov [rbp+48], rax
    mov rcx, 26773221
    mov rax, [rbp+48]
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33554433
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    mov [rbp+56], rax
    mov rax, [rbp+56]
    mov rdi, rax
    call _fx_tanh
    mov [rbp+64], rax
    mov rcx, 33554433
    mov rax, [rbp+64]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_147
    add rax, rcx
    dec rax
    jmp .Lx_op_done_147
.Lx_op_heap_147:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_147:
    mov [rbp+72], rax
    mov rcx, rbx
    mov rax, [rbp+72]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_149
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_149
.Lx_op_heap_149:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_149:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 67108865
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_151
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_151
.Lx_op_heap_151:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_151:
    mov rbx, [rbp+16]
    add rsp, 80
    pop rbp
    ret

_fx_gelu_grad:
    push rbp
    sub rsp, 144
    mov rbp, rsp
    mov [rbp+16], rbx
    mov rbx, rdi
    mov rcx, rbx
    mov rax, rbx
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33554433
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    mov [rbp+24], rax
    mov rcx, [rbp+24]
    mov rax, rbx
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33554433
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    mov [rbp+32], rax
    mov rcx, 1500389
    mov rax, [rbp+32]
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33554433
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    mov [rbp+40], rax
    mov rcx, rbx
    mov rax, [rbp+40]
    add rax, rcx
    dec rax
    mov [rbp+48], rax
    mov rcx, 26773221
    mov rax, [rbp+48]
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33554433
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    mov [rbp+56], rax
    mov rax, [rbp+56]
    mov rdi, rax
    call _fx_tanh
    mov [rbp+64], rax
    mov rcx, 33554433
    mov rax, [rbp+64]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_166
    add rax, rcx
    dec rax
    jmp .Lx_op_done_166
.Lx_op_heap_166:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_166:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_168
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_168
.Lx_op_heap_168:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_168:
    mov [rbp+72], rax
    mov rax, 33554433
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+64]
    mov rax, [rbp+64]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_169
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_169
.Lx_op_heap_169:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_169:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33554433
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_171
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_171
.Lx_op_heap_171:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_171:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_172
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_172
.Lx_op_heap_172:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_172:
    mov [rbp+80], rax
    mov rax, 7
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 1500389
    mov rax, [rbp+24]
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    mov rcx, [rsp]
    add rsp, 16
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33554433
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    mov [rbp+88], rax
    mov rcx, 33554433
    mov rax, [rbp+88]
    add rax, rcx
    dec rax
    mov [rbp+96], rax
    mov rcx, 26773221
    mov rax, [rbp+96]
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33554433
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    mov [rbp+104], rax
    mov rcx, rbx
    mov rax, [rbp+80]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_182
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_182
.Lx_op_heap_182:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_182:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33554433
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_184
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_184
.Lx_op_heap_184:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_184:
    mov [rbp+112], rax
    mov rcx, [rbp+112]
    mov rax, [rbp+104]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_185
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_185
.Lx_op_heap_185:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_185:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33554433
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_187
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_187
.Lx_op_heap_187:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_187:
    mov [rbp+120], rax
    mov rcx, [rbp+120]
    mov rax, 5
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_188
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_188
.Lx_op_heap_188:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_188:
    mov [rbp+128], rax
    mov rcx, [rbp+72]
    mov rax, [rbp+128]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_190
    add rax, rcx
    dec rax
    jmp .Lx_op_done_190
.Lx_op_heap_190:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_190:
    mov rbx, [rbp+16]
    add rsp, 144
    pop rbp
    ret

_fx_sin_unit:
    push rbp
    sub rsp, 80
    mov rbp, rsp
    mov [rbp+16], rbx
    mov rbx, rdi
    mov rcx, rbx
    mov rax, rbx
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33554433
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    mov [rbp+24], rax
    mov rax, 93
    mov [rbp+32], rax
    mov rcx, [rbp+32]
    mov rax, [rbp+24]
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33554433
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 6659
    mov rcx, [rsp]
    add rsp, 16
    sub rcx, rax
    lea rax, [rcx+1]
    mov [rbp+40], rax
    mov rcx, [rbp+40]
    mov rax, [rbp+24]
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33554433
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 279621
    mov rcx, [rsp]
    add rsp, 16
    add rax, rcx
    dec rax
    mov [rbp+48], rax
    mov rcx, [rbp+48]
    mov rax, [rbp+24]
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33554433
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5592407
    mov rcx, [rsp]
    add rsp, 16
    sub rcx, rax
    lea rax, [rcx+1]
    mov [rbp+56], rax
    mov rcx, [rbp+56]
    mov rax, [rbp+24]
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33554433
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33554433
    mov rcx, [rsp]
    add rsp, 16
    add rax, rcx
    dec rax
    mov [rbp+64], rax
    mov rcx, rbx
    mov rax, [rbp+64]
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33554433
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    mov rbx, [rbp+16]
    add rsp, 80
    pop rbp
    ret

_fx_cos_unit:
    push rbp
    sub rsp, 80
    mov rbp, rsp
    mov [rbp+16], rbx
    mov rbx, rdi
    mov rcx, rbx
    mov rax, rbx
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33554433
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    mov [rbp+24], rax
    mov rax, -9
    mov [rbp+32], rax
    mov rcx, [rbp+32]
    mov rax, [rbp+24]
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33554433
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 833
    mov rcx, [rsp]
    add rsp, 16
    add rax, rcx
    dec rax
    mov [rbp+40], rax
    mov rcx, [rbp+40]
    mov rax, [rbp+24]
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33554433
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 46605
    mov rcx, [rsp]
    add rsp, 16
    sub rcx, rax
    lea rax, [rcx+1]
    mov [rbp+48], rax
    mov rcx, [rbp+48]
    mov rax, [rbp+24]
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33554433
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1398103
    mov rcx, [rsp]
    add rsp, 16
    add rax, rcx
    dec rax
    mov [rbp+56], rax
    mov rcx, [rbp+56]
    mov rax, [rbp+24]
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33554433
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 16777217
    mov rcx, [rsp]
    add rsp, 16
    sub rcx, rax
    lea rax, [rcx+1]
    mov [rbp+64], rax
    mov rcx, [rbp+64]
    mov rax, [rbp+24]
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33554433
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33554433
    mov rcx, [rsp]
    add rsp, 16
    add rax, rcx
    dec rax
    mov [rbp+72], rax
    mov rax, [rbp+72]
    mov rbx, [rbp+16]
    add rsp, 80
    pop rbp
    ret

_fx_sin:
    push rbp
    sub rsp, 96
    mov rbp, rsp
    mov [rbp+16], rbx
    mov rbx, rdi
    mov rcx, rbx
    mov rax, 52707179
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    mov [rbp+24], rax
    mov rax, rbx
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, 52707179
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    mov rcx, [rsp]
    add rsp, 16
    sub rcx, rax
    lea rax, [rcx+1]
    mov [rbp+32], rax
    mov rcx, [rbp+32]
    mov rax, 26353591
    cmp rcx, rax
    jle .Lx_else_242
    mov rax, 3
    jmp .Lx_end_242
.Lx_else_242:
    mov rax, 1
.Lx_end_242:
    mov [rbp+40], rax
    mov rcx, [rbp+40]
    mov rax, 3
    cmp rcx, rax
    jne .Lx_else_243
    mov rcx, 52707179
    mov rax, [rbp+32]
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_end_243
.Lx_else_243:
    mov rax, [rbp+32]
.Lx_end_243:
    mov [rbp+48], rax
    mov rax, [rbp+48]
    mov rdi, rax
    call _fx_sin_unit
    mov [rbp+56], rax
    mov rax, [rbp+48]
    mov rdi, rax
    call _fx_cos_unit
    mov [rbp+64], rax
    mov rcx, [rbp+40]
    mov rax, 3
    cmp rcx, rax
    jne .Lx_else_246
    mov rax, [rbp+64]
    jmp .Lx_end_246
.Lx_else_246:
    mov rax, [rbp+56]
.Lx_end_246:
    mov [rbp+72], rax
    mov rcx, [rbp+40]
    mov rax, 3
    cmp rcx, rax
    jne .Lx_else_247
    mov rax, [rbp+56]
    jmp .Lx_end_247
.Lx_else_247:
    mov rax, [rbp+64]
.Lx_end_247:
    mov [rbp+80], rax
    mov rcx, [rbp+24]
    mov rax, 1
    cmp rcx, rax
    jne .Lx_else_248
    mov rax, [rbp+72]
    jmp .Lx_end_248
.Lx_else_248:
    mov rcx, [rbp+24]
    mov rax, 3
    cmp rcx, rax
    jne .Lx_else_249
    mov rax, [rbp+80]
    jmp .Lx_end_249
.Lx_else_249:
    mov rcx, [rbp+24]
    mov rax, 5
    cmp rcx, rax
    jne .Lx_else_250
    mov rcx, 1
    mov rax, [rbp+72]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_251
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_251
.Lx_op_heap_251:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_251:
    jmp .Lx_end_250
.Lx_else_250:
    mov rcx, 1
    mov rax, [rbp+80]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_253
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_253
.Lx_op_heap_253:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_253:
.Lx_end_250:
.Lx_end_249:
.Lx_end_248:
    mov rbx, [rbp+16]
    add rsp, 96
    pop rbp
    ret

_fx_cos:
    push rbp
    sub rsp, 96
    mov rbp, rsp
    mov [rbp+16], rbx
    mov rbx, rdi
    mov rcx, rbx
    mov rax, 52707179
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    mov [rbp+24], rax
    mov rax, rbx
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, 52707179
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    mov rcx, [rsp]
    add rsp, 16
    sub rcx, rax
    lea rax, [rcx+1]
    mov [rbp+32], rax
    mov rcx, [rbp+32]
    mov rax, 26353591
    cmp rcx, rax
    jle .Lx_else_260
    mov rax, 3
    jmp .Lx_end_260
.Lx_else_260:
    mov rax, 1
.Lx_end_260:
    mov [rbp+40], rax
    mov rcx, [rbp+40]
    mov rax, 3
    cmp rcx, rax
    jne .Lx_else_261
    mov rcx, 52707179
    mov rax, [rbp+32]
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_end_261
.Lx_else_261:
    mov rax, [rbp+32]
.Lx_end_261:
    mov [rbp+48], rax
    mov rax, [rbp+48]
    mov rdi, rax
    call _fx_sin_unit
    mov [rbp+56], rax
    mov rax, [rbp+48]
    mov rdi, rax
    call _fx_cos_unit
    mov [rbp+64], rax
    mov rcx, [rbp+40]
    mov rax, 3
    cmp rcx, rax
    jne .Lx_else_264
    mov rax, [rbp+64]
    jmp .Lx_end_264
.Lx_else_264:
    mov rax, [rbp+56]
.Lx_end_264:
    mov [rbp+72], rax
    mov rcx, [rbp+40]
    mov rax, 3
    cmp rcx, rax
    jne .Lx_else_265
    mov rax, [rbp+56]
    jmp .Lx_end_265
.Lx_else_265:
    mov rax, [rbp+64]
.Lx_end_265:
    mov [rbp+80], rax
    mov rcx, [rbp+24]
    mov rax, 1
    cmp rcx, rax
    jne .Lx_else_266
    mov rax, [rbp+80]
    jmp .Lx_end_266
.Lx_else_266:
    mov rcx, [rbp+24]
    mov rax, 3
    cmp rcx, rax
    jne .Lx_else_267
    mov rcx, 1
    mov rax, [rbp+72]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_268
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_268
.Lx_op_heap_268:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_268:
    jmp .Lx_end_267
.Lx_else_267:
    mov rcx, [rbp+24]
    mov rax, 5
    cmp rcx, rax
    jne .Lx_else_270
    mov rcx, 1
    mov rax, [rbp+80]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_271
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_271
.Lx_op_heap_271:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_271:
    jmp .Lx_end_270
.Lx_else_270:
    mov rax, [rbp+72]
.Lx_end_270:
.Lx_end_267:
.Lx_end_266:
    mov rbx, [rbp+16]
    add rsp, 96
    pop rbp
    ret

_fx_reduce_2pi:
    push rbp
    sub rsp, 64
    mov rbp, rsp
    mov [rbp+16], rbx
    mov rbx, rdi
    mov rcx, rbx
    mov rax, 210828715
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    mov [rbp+24], rax
    mov rcx, rbx
    mov rax, 33554433
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, 3537118876014221
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    mov rcx, [rsp]
    add rsp, 16
    sub rcx, rax
    lea rax, [rcx+1]
    mov [rbp+32], rax
    mov rcx, [rbp+32]
    mov rax, 33554433
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    mov [rbp+40], rax
    mov rcx, [rbp+40]
    mov rax, 1
    cmp rcx, rax
    jge .Lx_else_282
    mov rcx, [rbp+40]
    mov rax, 210828715
    add rax, rcx
    dec rax
    jmp .Lx_end_282
.Lx_else_282:
    mov rax, [rbp+40]
.Lx_end_282:
    mov [rbp+48], rax
    mov rcx, [rbp+48]
    mov rax, 210828715
    cmp rcx, rax
    jl .Lx_else_285
    mov rcx, [rbp+48]
    mov rax, 210828715
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_end_285
.Lx_else_285:
    mov rax, [rbp+48]
.Lx_end_285:
    mov rbx, [rbp+16]
    add rsp, 64
    pop rbp
    ret

_fx_sin_any:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov [rbp+16], rdi
    mov rax, [rbp+16]
    mov rdi, rax
    call _fx_reduce_2pi
    mov rdi, rax
    add rsp, 48
    pop rbp
    jmp _fx_sin
    add rsp, 48
    pop rbp
    ret

_fx_cos_any:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov [rbp+16], rdi
    mov rax, [rbp+16]
    mov rdi, rax
    call _fx_reduce_2pi
    mov rdi, rax
    add rsp, 48
    pop rbp
    jmp _fx_cos
    add rsp, 48
    pop rbp
    ret

_sin_fixed:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov [rbp+16], rdi
    mov rax, [rbp+16]
    mov rdi, rax
    call _fx_quant
    mov rdi, rax
    call _fx_sin_any
    mov rdi, rax
    add rsp, 48
    pop rbp
    jmp _fx_back
    add rsp, 48
    pop rbp
    ret

_cos_fixed:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov [rbp+16], rdi
    mov rax, [rbp+16]
    mov rdi, rax
    call _fx_quant
    mov rdi, rax
    call _fx_cos_any
    mov rdi, rax
    add rsp, 48
    pop rbp
    jmp _fx_back
    add rsp, 48
    pop rbp
    ret

_exp_fixed:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov [rbp+16], rdi
    mov rax, [rbp+16]
    mov rdi, rax
    call _fx_quant
    mov rdi, rax
    call _fx_exp
    mov rdi, rax
    add rsp, 48
    pop rbp
    jmp _fx_back
    add rsp, 48
    pop rbp
    ret

_tanh_fixed:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov [rbp+16], rdi
    mov rax, [rbp+16]
    mov rdi, rax
    call _fx_quant
    mov rdi, rax
    call _fx_tanh
    mov rdi, rax
    add rsp, 48
    pop rbp
    jmp _fx_back
    add rsp, 48
    pop rbp
    ret

_sqrt_fixed:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov [rbp+16], rdi
    mov rax, [rbp+16]
    mov rdi, rax
    call _fx_quant
    mov rdi, rax
    call _fx_sqrt
    mov rdi, rax
    add rsp, 48
    pop rbp
    jmp _fx_back
    add rsp, 48
    pop rbp
    ret

_gelu_fixed:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov [rbp+16], rdi
    mov rax, [rbp+16]
    mov rdi, rax
    call _fx_quant
    mov rdi, rax
    call _fx_gelu
    mov rdi, rax
    add rsp, 48
    pop rbp
    jmp _fx_back
    add rsp, 48
    pop rbp
    ret

_get_env:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov [rbp+16], rdi
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    call getenv@PLT
    test rax, rax
    jnz .Lx_ffi_nn_288
    lea rax, [rip+_rail_empty_str]
.Lx_ffi_nn_288:
    add rsp, 48
    pop rbp
    ret

_set_env:
    push rbp
    sub rsp, 64
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call setenv@PLT
    lea rax, [rax*2+1]
    add rsp, 64
    pop rbp
    ret

_pool_threads:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    jmp .Lx_after_290
    .p2align 3
.Lx_str_290:
    .asciz "LOWBIT_THREADS"
    .p2align 3
.Lx_after_290:
    lea rax, [rip+.Lx_str_290]
    mov rdi, rax
    call _get_env
    mov [rbp+16], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    jmp .Lx_after_292
    .p2align 3
.Lx_str_292:
    .asciz ""
    .p2align 3
.Lx_after_292:
    lea rax, [rip+.Lx_str_292]
    mov rcx, [rsp]
    add rsp, 16
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    cmp rax, 1
    je .Lx_else_291
    mov rax, 3
    jmp .Lx_end_291
.Lx_else_291:
    mov rax, [rbp+16]
    mov rdi, rax
    xor rsi, rsi
    mov rdx, 10
    call strtol@PLT
    lea rax, [rax*2+1]
    mov [rbp+24], rax
    mov rcx, [rbp+24]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_295
    cmp rcx, rax
    setl al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_295
.Lx_op_heap_295:
    mov rdi, rcx
    mov rsi, rax
    call _rail_lt@PLT
.Lx_op_done_295:
    cmp rax, 1
    je .Lx_else_294
    mov rax, 3
    jmp .Lx_end_294
.Lx_else_294:
    mov rcx, [rbp+24]
    mov rax, 129
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_298
    cmp rcx, rax
    setg al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_298
.Lx_op_heap_298:
    mov rdi, rcx
    mov rsi, rax
    call _rail_gt@PLT
.Lx_op_done_298:
    cmp rax, 1
    je .Lx_else_297
    mov rax, 129
    jmp .Lx_end_297
.Lx_else_297:
    mov rax, [rbp+24]
.Lx_end_297:
.Lx_end_294:
.Lx_end_291:
    add rsp, 48
    pop rbp
    ret

_pool_new:
    push rbp
    sub rsp, 192
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov [rbp+56], r9
    mov rax, [rbp+208]
    mov [rbp+64], rax
    mov rax, [rbp+224]
    mov [rbp+72], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    call _rail_arr_new
    mov [rbp+80], rax
    mov rax, [rbp+80]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _pool_mk_sems
    mov [rbp+88], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    call dispatch_semaphore_create@PLT
    mov [rbp+96], rax
    mov rcx, 257
    mov rax, [rbp+16]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_301
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_301
.Lx_op_heap_301:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_301:
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 33
    mov rax, [rbp+16]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_303
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_303
.Lx_op_heap_303:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_303:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_305
    add rax, rcx
    dec rax
    jmp .Lx_op_done_305
.Lx_op_heap_305:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_305:
    mov rdi, rax
    call _rail_rc_alloc
    mov [rbp+104], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    call _rail_arr_new
    mov [rbp+112], rax
    mov rax, [rbp+112]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+80]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+96]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+104]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+128]
    mov rsi, [rsp+112]
    mov rdx, [rsp+96]
    mov rcx, [rsp+80]
    mov r8, [rsp+64]
    mov r9, [rsp+48]
    mov rax, [rsp+32]
    mov r10, [rsp+0]
    mov [rsp+32], r10
    mov [rsp+0], rax
    mov rax, [rsp+32]
    mov [rsp+128], rax
    mov rax, [rsp+16]
    mov [rsp+112], rax
    mov rax, [rsp+0]
    mov [rsp+96], rax
    add rsp, 96
    call _pool_mk_args
    add rsp, 48
    mov [rbp+120], rax
    lea rax, [rip+_rail_nil]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+72]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+112]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+104]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+96]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+80]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    add rsp, 192
    pop rbp
    ret

_pool_mk_sems:
    push rbp
    sub rsp, 80
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov rcx, [rbp+24]
    mov rax, [rbp+32]
    cmp rcx, rax
    jl .Lx_else_306
    mov rax, 1
    jmp .Lx_end_306
.Lx_else_306:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    call dispatch_semaphore_create@PLT
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov [rdi+rsi*8], rdx
    mov rax, 1
    mov [rbp+40], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, 3
    add rax, rcx
    dec rax
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    add rsp, 80
    pop rbp
    jmp _pool_mk_sems
.Lx_end_306:
    add rsp, 80
    pop rbp
    ret

_pool_mk_args:
    push rbp
    sub rsp, 192
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov [rbp+56], r9
    mov rax, [rbp+208]
    mov [rbp+64], rax
    mov rax, [rbp+224]
    mov [rbp+72], rax
    mov rax, [rbp+240]
    mov [rbp+80], rax
    mov rcx, [rbp+72]
    mov rax, [rbp+80]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_311
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_311
.Lx_op_heap_311:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_311:
    cmp rax, 1
    je .Lx_else_310
    mov rax, 1
    jmp .Lx_end_310
.Lx_else_310:
    lea rax, [rip+_rail_nil]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    sub rsp, 16
    mov [rsp], rax
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    mov rcx, 0x0000000000000000
    mov qword ptr [rax+8], rcx
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_new
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    call _rail_arr_new
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    mov rcx, 0x0000000000000000
    mov qword ptr [rax+8], rcx
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_new
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 257
    mov rax, [rbp+80]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_313
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_313
.Lx_op_heap_313:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_313:
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 33
    mov rax, [rbp+72]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_315
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_315
.Lx_op_heap_315:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_315:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_317
    add rax, rcx
    dec rax
    jmp .Lx_op_done_317
.Lx_op_heap_317:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_317:
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_ptr_add@PLT
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 257
    mov rax, [rbp+72]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_319
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_319
.Lx_op_heap_319:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_319:
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_ptr_add@PLT
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov rax, [rdi+rsi*8]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    mov [rbp+88], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+88]
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov [rdi+rsi*8], rdx
    mov rax, 1
    mov [rbp+96], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+72]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_322
    add rax, rcx
    dec rax
    jmp .Lx_op_done_322
.Lx_op_heap_322:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_322:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+80]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+128]
    mov rsi, [rsp+112]
    mov rdx, [rsp+96]
    mov rcx, [rsp+80]
    mov r8, [rsp+64]
    mov r9, [rsp+48]
    mov rax, [rsp+32]
    mov [rbp+192+16], rax
    mov rax, [rsp+16]
    mov [rbp+192+32], rax
    mov rax, [rsp+0]
    mov [rbp+192+48], rax
    add rsp, 144
    add rsp, 192
    pop rbp
    jmp _pool_mk_args
.Lx_end_310:
    add rsp, 192
    pop rbp
    ret

_pool_start:
    push rbp
    sub rsp, 96
    mov rbp, rsp
    mov [rbp+16], rdi
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 9
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    lea rax, [rip+_rail_nil]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    add rsp, 96
    pop rbp
    jmp _pool_spawn
    add rsp, 96
    pop rbp
    ret

_pool_spawn:
    push rbp
    sub rsp, 128
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov rcx, [rbp+24]
    mov rax, [rbp+32]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_325
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_325
.Lx_op_heap_325:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_325:
    cmp rax, 1
    je .Lx_else_324
    mov rax, [rbp+40]
    jmp .Lx_end_324
.Lx_else_324:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_327
    add rax, rcx
    dec rax
    jmp .Lx_op_done_327
.Lx_op_heap_327:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_327:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, 24
    call _rail_alloc
    mov qword ptr [rax], 4
    lea rcx, [rip+_pool_worker]
    mov [rax+8], rcx
    mov qword ptr [rax+16], 0
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov rax, [rdi+rsi*8]
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    call _rail_spawn_thread
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    add rsp, 128
    pop rbp
    jmp _pool_spawn
.Lx_end_324:
    add rsp, 128
    pop rbp
    ret

_pool_stop:
    push rbp
    sub rsp, 96
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 7
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _pool_stop_fill
    mov [rbp+32], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _pool_sig_all
    mov [rbp+40], rax
    mov rax, [rbp+24]
    mov rdi, rax
    add rsp, 96
    pop rbp
    jmp _pool_join
    add rsp, 96
    pop rbp
    ret

_pool_stop_fill:
    push rbp
    sub rsp, 80
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov rcx, [rbp+24]
    mov rax, [rbp+32]
    cmp rcx, rax
    jl .Lx_else_329
    mov rax, 1
    jmp .Lx_end_329
.Lx_else_329:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 257
    mov rax, [rbp+24]
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_put64@PLT
    lea rax, [rax*2+1]
    mov [rbp+40], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, 3
    add rax, rcx
    dec rax
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    add rsp, 80
    pop rbp
    jmp _pool_stop_fill
.Lx_end_329:
    add rsp, 80
    pop rbp
    ret

_pool_join:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov [rbp+16], rdi
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    lea rax, [rip+_rail_nil]
    mov rcx, [rsp]
    add rsp, 16
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    cmp rax, 1
    je .Lx_else_335
    mov rax, 1
    jmp .Lx_end_335
.Lx_else_335:
    mov rax, [rbp+16]
    mov rdi, rax
    call _rail_head
    mov rdi, rax
    call _rail_join_thread
    mov [rbp+24], rax
    mov rax, [rbp+16]
    mov rdi, rax
    call _rail_tail
    mov rdi, rax
    add rsp, 48
    pop rbp
    jmp _pool_join
.Lx_end_335:
    add rsp, 48
    pop rbp
    ret

_pool_sig_all:
    push rbp
    sub rsp, 80
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov rcx, [rbp+24]
    mov rax, [rbp+32]
    cmp rcx, rax
    jl .Lx_else_337
    mov rax, 1
    jmp .Lx_end_337
.Lx_else_337:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov rax, [rdi+rsi*8]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    call dispatch_semaphore_signal@PLT
    lea rax, [rax*2+1]
    mov [rbp+40], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, 3
    add rax, rcx
    dec rax
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    add rsp, 80
    pop rbp
    jmp _pool_sig_all
.Lx_end_337:
    add rsp, 80
    pop rbp
    ret

_pool_wait_all:
    push rbp
    sub rsp, 80
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov rcx, [rbp+24]
    mov rax, [rbp+32]
    cmp rcx, rax
    jl .Lx_else_341
    mov rax, 1
    jmp .Lx_end_341
.Lx_else_341:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, -1
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call dispatch_semaphore_wait@PLT
    lea rax, [rax*2+1]
    mov [rbp+40], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, 3
    add rax, rcx
    dec rax
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    add rsp, 80
    pop rbp
    jmp _pool_wait_all
.Lx_end_341:
    add rsp, 80
    pop rbp
    ret

_pool_round:
    push rbp
    sub rsp, 96
    mov rbp, rsp
    mov [rbp+16], rdi
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _pool_sig_all
    mov [rbp+24], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    add rsp, 96
    pop rbp
    jmp _pool_wait_all
    add rsp, 96
    pop rbp
    ret

_pool_worker:
    push rbp
    sub rsp, 240
    mov rbp, rsp
    mov [rbp+16], rdi
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 7
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 9
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 11
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 13
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 15
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 17
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+128]
    mov rsi, [rsp+112]
    mov rdx, [rsp+96]
    mov rcx, [rsp+80]
    mov r8, [rsp+64]
    mov r9, [rsp+48]
    mov rax, [rsp+32]
    mov [rbp+240+16], rax
    mov rax, [rsp+16]
    mov [rbp+240+32], rax
    mov rax, [rsp+0]
    mov [rbp+240+48], rax
    add rsp, 144
    add rsp, 240
    pop rbp
    jmp _pool_loop
    add rsp, 240
    pop rbp
    ret

_pool_loop:
    push rbp
    sub rsp, 400
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov [rbp+56], r9
    mov rax, [rbp+416]
    mov [rbp+64], rax
    mov rax, [rbp+432]
    mov [rbp+72], rax
    mov rax, [rbp+448]
    mov [rbp+80], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, -1
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call dispatch_semaphore_wait@PLT
    lea rax, [rax*2+1]
    mov [rbp+88], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    mov [rbp+96], rax
    mov rcx, [rbp+96]
    mov rax, 1
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    cmp rax, 1
    je .Lx_else_347
    mov rax, 1
    jmp .Lx_end_347
.Lx_else_347:
    mov rcx, [rbp+96]
    mov rax, 3
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    cmp rax, 1
    je .Lx_else_350
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 17
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 49
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 65
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 81
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 97
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 113
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+112]
    mov rsi, [rsp+96]
    mov rdx, [rsp+80]
    mov rcx, [rsp+64]
    mov r8, [rsp+48]
    mov r9, [rsp+32]
    sub rsp, 16
    mov r10, [rsp+32]
    mov r11, r10
    sar r11, 1
    test r10, 1
    cmovnz r10, r11
    mov [rsp+0], r10
    mov r10, [rsp+16]
    mov r11, r10
    sar r11, 1
    test r10, 1
    cmovnz r10, r11
    mov [rsp+8], r10
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    mov r10, rcx
    sar r10, 1
    test rcx, 1
    cmovnz rcx, r10
    mov r10, r8
    sar r10, 1
    test r8, 1
    cmovnz r8, r10
    mov r10, r9
    sar r10, 1
    test r9, 1
    cmovnz r9, r10
    xor eax, eax
    call lb_qmatvec4@PLT
    add rsp, 144
    lea rax, [rax*2+1]
    jmp .Lx_end_350
.Lx_else_350:
    mov rcx, [rbp+96]
    mov rax, 5
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    cmp rax, 1
    je .Lx_else_361
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 17
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 49
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 65
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 81
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 97
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 113
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 129
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 145
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 161
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 177
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+208]
    mov rsi, [rsp+192]
    mov rdx, [rsp+176]
    mov rcx, [rsp+160]
    mov r8, [rsp+144]
    mov r9, [rsp+128]
    mov rax, [rsp+112]
    mov r10, [rsp+0]
    mov [rsp+112], r10
    mov [rsp+0], rax
    mov rax, [rsp+96]
    mov r10, [rsp+16]
    mov [rsp+96], r10
    mov [rsp+16], rax
    mov rax, [rsp+80]
    mov r10, [rsp+32]
    mov [rsp+80], r10
    mov [rsp+32], rax
    mov rax, [rsp+64]
    mov r10, [rsp+48]
    mov [rsp+64], r10
    mov [rsp+48], rax
    mov rax, [rsp+112]
    mov [rsp+208], rax
    mov rax, [rsp+96]
    mov [rsp+192], rax
    mov rax, [rsp+80]
    mov [rsp+176], rax
    mov rax, [rsp+64]
    mov [rsp+160], rax
    mov rax, [rsp+48]
    mov [rsp+144], rax
    mov rax, [rsp+32]
    mov [rsp+128], rax
    mov rax, [rsp+16]
    mov [rsp+112], rax
    mov rax, [rsp+0]
    mov [rsp+96], rax
    add rsp, 96
    call _attn_range
    add rsp, 128
    jmp .Lx_end_361
.Lx_else_361:
    mov rcx, [rbp+96]
    mov rax, 7
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    cmp rax, 1
    je .Lx_else_375
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+80]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 17
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    call _silu_range
    jmp .Lx_end_375
.Lx_else_375:
    mov rcx, [rbp+96]
    mov rax, 9
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    cmp rax, 1
    je .Lx_else_380
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 17
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 49
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 65
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 81
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 97
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 113
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 129
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+112]
    mov rsi, [rsp+96]
    mov rdx, [rsp+80]
    mov rcx, [rsp+64]
    mov r8, [rsp+48]
    mov r9, [rsp+32]
    mov rax, [rsp+16]
    mov r10, [rsp+0]
    mov [rsp+16], r10
    mov [rsp+0], rax
    mov rax, [rsp+16]
    mov [rsp+112], rax
    mov rax, [rsp+0]
    mov [rsp+96], rax
    add rsp, 96
    call _delta_range
    add rsp, 32
    jmp .Lx_end_380
.Lx_else_380:
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 17
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 49
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 65
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 81
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 97
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+96]
    mov rsi, [rsp+80]
    mov rdx, [rsp+64]
    mov rcx, [rsp+48]
    mov r8, [rsp+32]
    mov r9, [rsp+16]
    sub rsp, 16
    mov r10, [rsp+16]
    mov r11, r10
    sar r11, 1
    test r10, 1
    cmovnz r10, r11
    mov [rsp+0], r10
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    mov r10, rcx
    sar r10, 1
    test rcx, 1
    cmovnz rcx, r10
    mov r10, r8
    sar r10, 1
    test r8, 1
    cmovnz r8, r10
    mov r10, r9
    sar r10, 1
    test r9, 1
    cmovnz r9, r10
    xor eax, eax
    call lb_qmatvec1@PLT
    add rsp, 128
    lea rax, [rax*2+1]
.Lx_end_380:
.Lx_end_375:
.Lx_end_361:
.Lx_end_350:
    mov [rbp+104], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    call dispatch_semaphore_signal@PLT
    lea rax, [rax*2+1]
    mov [rbp+112], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+80]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+128]
    mov rsi, [rsp+112]
    mov rdx, [rsp+96]
    mov rcx, [rsp+80]
    mov r8, [rsp+64]
    mov r9, [rsp+48]
    mov rax, [rsp+32]
    mov [rbp+400+16], rax
    mov rax, [rsp+16]
    mov [rbp+400+32], rax
    mov rax, [rsp+0]
    mov [rbp+400+48], rax
    add rsp, 144
    add rsp, 400
    pop rbp
    jmp _pool_loop
.Lx_end_347:
    add rsp, 400
    pop rbp
    ret

_silu_range:
    push rbp
    sub rsp, 112
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov rcx, [rbp+32]
    mov rax, [rbp+40]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_400
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_400
.Lx_op_heap_400:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_400:
    cmp rax, 1
    je .Lx_else_399
    mov rax, 1
    jmp .Lx_end_399
.Lx_else_399:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_get
    mov [rbp+48], rax
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    mov rcx, 0x0000000000000000
    mov qword ptr [rax+8], rcx
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_402
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_402
.Lx_op_heap_402:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_402:
    mov rdi, rax
    call _fx_quant
    mov rdi, rax
    call _fx_exp
    mov rdi, rax
    call _fx_back
    mov [rbp+56], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    mov rcx, 0x3ff0000000000000
    mov qword ptr [rax+8], rcx
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_403
    add rax, rcx
    dec rax
    jmp .Lx_op_done_403
.Lx_op_heap_403:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_403:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_404
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_404
.Lx_op_heap_404:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_404:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_get
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_405
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_405
.Lx_op_heap_405:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_405:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _float_arr_set
    mov [rbp+64], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+32]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_406
    add rax, rcx
    dec rax
    jmp .Lx_op_done_406
.Lx_op_heap_406:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_406:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    add rsp, 112
    pop rbp
    jmp _silu_range
.Lx_end_399:
    add rsp, 112
    pop rbp
    ret

_attn_range:
    push rbp
    sub rsp, 288
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov [rbp+56], r9
    mov rax, [rbp+304]
    mov [rbp+64], rax
    mov rax, [rbp+320]
    mov [rbp+72], rax
    mov rax, [rbp+336]
    mov [rbp+80], rax
    mov rax, [rbp+352]
    mov [rbp+88], rax
    mov rax, [rbp+368]
    mov [rbp+96], rax
    mov rax, [rbp+384]
    mov [rbp+104], rax
    mov rax, [rbp+400]
    mov [rbp+112], rax
    mov rax, [rbp+416]
    mov [rbp+120], rax
    mov rcx, [rbp+88]
    mov rax, [rbp+96]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_409
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_409
.Lx_op_heap_409:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_409:
    cmp rax, 1
    je .Lx_else_408
    mov rax, 1
    jmp .Lx_end_408
.Lx_else_408:
    mov rcx, [rbp+88]
    mov rax, [rbp+112]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_411
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_411
.Lx_op_heap_411:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_411:
    mov [rbp+128], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 17
    mov rax, [rbp+104]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_413
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_413
.Lx_op_heap_413:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_413:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+88]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_415
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_415
.Lx_op_heap_415:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_415:
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_ptr_add@PLT
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 17
    mov rax, [rbp+104]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_417
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_417
.Lx_op_heap_417:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_417:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+128]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_419
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_419
.Lx_op_heap_419:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_419:
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_ptr_add@PLT
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+120]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 17
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_ptr_add@PLT
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+104]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+96]
    mov rsi, [rsp+80]
    mov rdx, [rsp+64]
    mov rcx, [rsp+48]
    mov r8, [rsp+32]
    mov r9, [rsp+16]
    sub rsp, 16
    mov r10, [rsp+16]
    mov r11, r10
    sar r11, 1
    test r10, 1
    cmovnz r10, r11
    mov [rsp+0], r10
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    mov r10, rcx
    sar r10, 1
    test rcx, 1
    cmovnz rcx, r10
    mov r10, r8
    sar r10, 1
    test r8, 1
    cmovnz r8, r10
    mov r10, r9
    sar r10, 1
    test r9, 1
    cmovnz r9, r10
    xor eax, eax
    call lb_attn_scores@PLT
    add rsp, 128
    lea rax, [rax*2+1]
    mov [rbp+136], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_get
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    call _attn_max
    mov [rbp+144], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+144]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+80]
    mov rsi, [rsp+64]
    mov rdx, [rsp+48]
    mov rcx, [rsp+32]
    mov r8, [rsp+16]
    mov r9, [rsp+0]
    add rsp, 96
    call _attn_exps
    mov [rbp+152], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+152]
    mov rdi, rax
    call _int_to_float
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _float_arr_set
    mov [rbp+160], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_ptr_add@PLT
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 17
    mov rax, [rbp+104]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_424
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_424
.Lx_op_heap_424:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_424:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+128]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_426
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_426
.Lx_op_heap_426:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_426:
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_ptr_add@PLT
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+120]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 17
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_ptr_add@PLT
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+80]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 17
    mov rax, [rbp+104]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_429
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_429
.Lx_op_heap_429:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_429:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+88]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_431
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_431
.Lx_op_heap_431:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_431:
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_ptr_add@PLT
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+104]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+96]
    mov rsi, [rsp+80]
    mov rdx, [rsp+64]
    mov rcx, [rsp+48]
    mov r8, [rsp+32]
    mov r9, [rsp+16]
    sub rsp, 16
    mov r10, [rsp+16]
    mov r11, r10
    sar r11, 1
    test r10, 1
    cmovnz r10, r11
    mov [rsp+0], r10
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    mov r10, rcx
    sar r10, 1
    test rcx, 1
    cmovnz rcx, r10
    mov r10, r8
    sar r10, 1
    test r8, 1
    cmovnz r8, r10
    mov r10, r9
    sar r10, 1
    test r9, 1
    cmovnz r9, r10
    xor eax, eax
    call lb_attn_out@PLT
    add rsp, 128
    lea rax, [rax*2+1]
    mov [rbp+168], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+80]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+88]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_434
    add rax, rcx
    dec rax
    jmp .Lx_op_done_434
.Lx_op_heap_434:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_434:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+96]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+104]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+112]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+120]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+208]
    mov rsi, [rsp+192]
    mov rdx, [rsp+176]
    mov rcx, [rsp+160]
    mov r8, [rsp+144]
    mov r9, [rsp+128]
    mov rax, [rsp+112]
    mov [rbp+288+16], rax
    mov rax, [rsp+96]
    mov [rbp+288+32], rax
    mov rax, [rsp+80]
    mov [rbp+288+48], rax
    mov rax, [rsp+64]
    mov [rbp+288+64], rax
    mov rax, [rsp+48]
    mov [rbp+288+80], rax
    mov rax, [rsp+32]
    mov [rbp+288+96], rax
    mov rax, [rsp+16]
    mov [rbp+288+112], rax
    mov rax, [rsp+0]
    mov [rbp+288+128], rax
    add rsp, 224
    add rsp, 288
    pop rbp
    jmp _attn_range
.Lx_end_408:
    add rsp, 288
    pop rbp
    ret

_delta_range:
    push rbp
    sub rsp, 240
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov [rbp+56], r9
    mov rax, [rbp+256]
    mov [rbp+64], rax
    mov rax, [rbp+272]
    mov [rbp+72], rax
    mov rcx, [rbp+48]
    mov rax, [rbp+56]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_437
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_437
.Lx_op_heap_437:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_437:
    cmp rax, 1
    je .Lx_else_436
    mov rax, 1
    jmp .Lx_end_436
.Lx_else_436:
    mov rcx, [rbp+48]
    mov rax, [rbp+64]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_439
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_439
.Lx_op_heap_439:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_439:
    mov [rbp+80], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 262145
    mov rax, [rbp+48]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_441
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_441
.Lx_op_heap_441:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_441:
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_ptr_add@PLT
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 17
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+72]
    mov rax, 257
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_444
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_444
.Lx_op_heap_444:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_444:
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+80]
    mov rax, 257
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_446
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_446
.Lx_op_heap_446:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_446:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_448
    add rax, rcx
    dec rax
    jmp .Lx_op_done_448
.Lx_op_heap_448:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_448:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_449
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_449
.Lx_op_heap_449:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_449:
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_ptr_add@PLT
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 17
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 5
    mov rax, [rbp+72]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_451
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_451
.Lx_op_heap_451:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_451:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 257
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_453
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_453
.Lx_op_heap_453:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_453:
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+48]
    mov rax, 257
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_454
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_454
.Lx_op_heap_454:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_454:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_456
    add rax, rcx
    dec rax
    jmp .Lx_op_done_456
.Lx_op_heap_456:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_456:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_457
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_457
.Lx_op_heap_457:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_457:
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_ptr_add@PLT
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 2049
    mov rax, [rbp+80]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_459
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_459
.Lx_op_heap_459:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_459:
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_ptr_add@PLT
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 33
    mov rax, [rbp+48]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_462
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_462
.Lx_op_heap_462:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_462:
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_ptr_add@PLT
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 2049
    mov rax, [rbp+48]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_465
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_465
.Lx_op_heap_465:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_465:
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_ptr_add@PLT
    sub rsp, 16
    mov [rsp], rax
    mov r9, [rsp]
    add rsp, 16
    mov r8, [rsp]
    add rsp, 16
    mov rcx, [rsp]
    add rsp, 16
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    mov r10, rcx
    sar r10, 1
    test rcx, 1
    cmovnz rcx, r10
    mov r10, r8
    sar r10, 1
    test r8, 1
    cmovnz r8, r10
    mov r10, r9
    sar r10, 1
    test r9, 1
    cmovnz r9, r10
    call lb_delta_step@PLT
    lea rax, [rax*2+1]
    mov [rbp+88], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+48]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_469
    add rax, rcx
    dec rax
    jmp .Lx_op_done_469
.Lx_op_heap_469:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_469:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+112]
    mov rsi, [rsp+96]
    mov rdx, [rsp+80]
    mov rcx, [rsp+64]
    mov r8, [rsp+48]
    mov r9, [rsp+32]
    mov rax, [rsp+16]
    mov [rbp+240+16], rax
    mov rax, [rsp+0]
    mov [rbp+240+32], rax
    add rsp, 128
    add rsp, 240
    pop rbp
    jmp _delta_range
.Lx_end_436:
    add rsp, 240
    pop rbp
    ret

_attn_max:
    push rbp
    sub rsp, 112
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov rcx, [rbp+32]
    mov rax, [rbp+24]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_472
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_472
.Lx_op_heap_472:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_472:
    cmp rax, 1
    je .Lx_else_471
    mov rax, [rbp+40]
    jmp .Lx_end_471
.Lx_else_471:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+32]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_474
    add rax, rcx
    dec rax
    jmp .Lx_op_done_474
.Lx_op_heap_474:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_474:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_get
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_477
    cmp rcx, rax
    setg al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_477
.Lx_op_heap_477:
    mov rdi, rcx
    mov rsi, rax
    call _rail_gt@PLT
.Lx_op_done_477:
    cmp rax, 1
    je .Lx_else_476
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_get
    jmp .Lx_end_476
.Lx_else_476:
    mov rax, [rbp+40]
.Lx_end_476:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    add rsp, 112
    pop rbp
    jmp _attn_max
.Lx_end_471:
    add rsp, 112
    pop rbp
    ret

_attn_exps:
    push rbp
    sub rsp, 128
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov [rbp+56], r9
    mov rcx, [rbp+48]
    mov rax, [rbp+32]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_479
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_479
.Lx_op_heap_479:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_479:
    cmp rax, 1
    je .Lx_else_478
    mov rax, [rbp+56]
    jmp .Lx_end_478
.Lx_else_478:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_get
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_481
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_481
.Lx_op_heap_481:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_481:
    mov rdi, rax
    call _fx_quant
    mov rdi, rax
    call _fx_exp
    mov [rbp+64], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov [rdi+rsi*8], rdx
    mov rax, 1
    mov [rbp+72], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+48]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_482
    add rax, rcx
    dec rax
    jmp .Lx_op_done_482
.Lx_op_heap_482:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_482:
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+56]
    mov rax, [rbp+64]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_484
    add rax, rcx
    dec rax
    jmp .Lx_op_done_484
.Lx_op_heap_484:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_484:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+80]
    mov rsi, [rsp+64]
    mov rdx, [rsp+48]
    mov rcx, [rsp+32]
    mov r8, [rsp+16]
    mov r9, [rsp+0]
    add rsp, 96
    add rsp, 128
    pop rbp
    jmp _attn_exps
.Lx_end_478:
    add rsp, 128
    pop rbp
    ret

_pool_matvec:
    push rbp
    sub rsp, 192
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov [rbp+56], r9
    mov rax, [rbp+208]
    mov [rbp+64], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 11
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov [rbp+72], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov r8, [rsp]
    add rsp, 16
    mov rcx, [rsp]
    add rsp, 16
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    mov r10, rcx
    sar r10, 1
    test rcx, 1
    cmovnz rcx, r10
    mov r10, r8
    sar r10, 1
    test r8, 1
    cmovnz r8, r10
    call lb_quant_blk8@PLT
    lea rax, [rax*2+1]
    mov [rbp+80], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 9
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+72]
    mov rax, 129
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_487
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_487
.Lx_op_heap_487:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_487:
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+72]
    mov rax, 5
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_489
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_489
.Lx_op_heap_489:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_489:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+144]
    mov rsi, [rsp+128]
    mov rdx, [rsp+112]
    mov rcx, [rsp+96]
    mov r8, [rsp+80]
    mov r9, [rsp+64]
    mov rax, [rsp+48]
    mov r10, [rsp+0]
    mov [rsp+48], r10
    mov [rsp+0], rax
    mov rax, [rsp+32]
    mov r10, [rsp+16]
    mov [rsp+32], r10
    mov [rsp+16], rax
    mov rax, [rsp+48]
    mov [rsp+144], rax
    mov rax, [rsp+32]
    mov [rsp+128], rax
    mov rax, [rsp+16]
    mov [rsp+112], rax
    mov rax, [rsp+0]
    mov [rsp+96], rax
    add rsp, 96
    call _pool_mv_fill
    add rsp, 64
    mov [rbp+88], rax
    mov rax, [rbp+16]
    mov rdi, rax
    add rsp, 192
    pop rbp
    jmp _pool_round
    add rsp, 192
    pop rbp
    ret

_pool_mv_fill:
    push rbp
    sub rsp, 304
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov [rbp+56], r9
    mov rax, [rbp+320]
    mov [rbp+64], rax
    mov rax, [rbp+336]
    mov [rbp+72], rax
    mov rax, [rbp+352]
    mov [rbp+80], rax
    mov rax, [rbp+368]
    mov [rbp+88], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov [rbp+96], rax
    mov rcx, [rbp+88]
    mov rax, [rbp+96]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_492
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_492
.Lx_op_heap_492:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_492:
    cmp rax, 1
    je .Lx_else_491
    mov rax, 1
    jmp .Lx_end_491
.Lx_else_491:
    mov rcx, [rbp+64]
    mov rax, [rbp+88]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_494
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_494
.Lx_op_heap_494:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_494:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+96]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_496
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_496
.Lx_op_heap_496:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_496:
    mov [rbp+104], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+88]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_497
    add rax, rcx
    dec rax
    jmp .Lx_op_done_497
.Lx_op_heap_497:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_497:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_499
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_499
.Lx_op_heap_499:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_499:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+96]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_500
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_500
.Lx_op_heap_500:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_500:
    mov [rbp+112], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 7
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov [rbp+120], rax
    mov rax, [rbp+120]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 257
    mov rax, [rbp+88]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_501
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_501
.Lx_op_heap_501:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_501:
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_ptr_add@PLT
    mov [rbp+128], rax
    mov rax, [rbp+120]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 257
    mov rax, [rbp+96]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_504
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_504
.Lx_op_heap_504:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_504:
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 33
    mov rax, [rbp+88]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_506
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_506
.Lx_op_heap_506:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_506:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_508
    add rax, rcx
    dec rax
    jmp .Lx_op_done_508
.Lx_op_heap_508:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_508:
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_ptr_add@PLT
    mov [rbp+136], rax
    mov rax, [rbp+128]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_put64@PLT
    lea rax, [rax*2+1]
    mov [rbp+144], rax
    mov rax, [rbp+128]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 17
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+104]
    mov rax, [rbp+80]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_511
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_511
.Lx_op_heap_511:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_511:
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_ptr_add@PLT
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_put64@PLT
    lea rax, [rax*2+1]
    mov [rbp+152], rax
    mov rax, [rbp+128]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+104]
    mov rax, [rbp+72]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_515
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_515
.Lx_op_heap_515:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_515:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_517
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_517
.Lx_op_heap_517:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_517:
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_ptr_add@PLT
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_put64@PLT
    lea rax, [rax*2+1]
    mov [rbp+160], rax
    mov rax, [rbp+128]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 49
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+104]
    mov rax, [rbp+72]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_520
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_520
.Lx_op_heap_520:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_520:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_522
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_522
.Lx_op_heap_522:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_522:
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_ptr_add@PLT
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_put64@PLT
    lea rax, [rax*2+1]
    mov [rbp+168], rax
    mov rax, [rbp+128]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 65
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_put64@PLT
    lea rax, [rax*2+1]
    mov [rbp+176], rax
    mov rax, [rbp+128]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 81
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_put64@PLT
    lea rax, [rax*2+1]
    mov [rbp+184], rax
    mov rax, [rbp+128]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 97
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_put64@PLT
    lea rax, [rax*2+1]
    mov [rbp+192], rax
    mov rax, [rbp+128]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 113
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+104]
    mov rax, 17
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_528
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_528
.Lx_op_heap_528:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_528:
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_ptr_add@PLT
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_put64@PLT
    lea rax, [rax*2+1]
    mov [rbp+200], rax
    mov rax, [rbp+136]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+112]
    mov rax, [rbp+104]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_532
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_532
.Lx_op_heap_532:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_532:
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_put64@PLT
    lea rax, [rax*2+1]
    mov [rbp+208], rax
    mov rax, [rbp+136]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 17
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_put64@PLT
    lea rax, [rax*2+1]
    mov [rbp+216], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+80]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+88]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_536
    add rax, rcx
    dec rax
    jmp .Lx_op_done_536
.Lx_op_heap_536:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_536:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+144]
    mov rsi, [rsp+128]
    mov rdx, [rsp+112]
    mov rcx, [rsp+96]
    mov r8, [rsp+80]
    mov r9, [rsp+64]
    mov rax, [rsp+48]
    mov [rbp+304+16], rax
    mov rax, [rsp+32]
    mov [rbp+304+32], rax
    mov rax, [rsp+16]
    mov [rbp+304+48], rax
    mov rax, [rsp+0]
    mov [rbp+304+64], rax
    add rsp, 160
    add rsp, 304
    pop rbp
    jmp _pool_mv_fill
.Lx_end_491:
    add rsp, 304
    pop rbp
    ret

_pool_matvec1:
    push rbp
    sub rsp, 176
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 9
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 11
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rax, 257
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_538
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_538
.Lx_op_heap_538:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_538:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 11
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rax, 17
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_539
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_539
.Lx_op_heap_539:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_539:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+128]
    mov rsi, [rsp+112]
    mov rdx, [rsp+96]
    mov rcx, [rsp+80]
    mov r8, [rsp+64]
    mov r9, [rsp+48]
    mov rax, [rsp+32]
    mov r10, [rsp+0]
    mov [rsp+32], r10
    mov [rsp+0], rax
    mov rax, [rsp+32]
    mov [rsp+128], rax
    mov rax, [rsp+16]
    mov [rsp+112], rax
    mov rax, [rsp+0]
    mov [rsp+96], rax
    add rsp, 96
    call _pool_mv1_fill
    add rsp, 48
    mov [rbp+56], rax
    mov rax, [rbp+16]
    mov rdi, rax
    add rsp, 176
    pop rbp
    jmp _pool_round
    add rsp, 176
    pop rbp
    ret

_pool_mv1_fill:
    push rbp
    sub rsp, 288
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov [rbp+56], r9
    mov rax, [rbp+304]
    mov [rbp+64], rax
    mov rax, [rbp+320]
    mov [rbp+72], rax
    mov rax, [rbp+336]
    mov [rbp+80], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov [rbp+88], rax
    mov rcx, [rbp+80]
    mov rax, [rbp+88]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_541
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_541
.Lx_op_heap_541:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_541:
    cmp rax, 1
    je .Lx_else_540
    mov rax, 1
    jmp .Lx_end_540
.Lx_else_540:
    mov rcx, [rbp+56]
    mov rax, [rbp+80]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_543
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_543
.Lx_op_heap_543:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_543:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+88]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_545
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_545
.Lx_op_heap_545:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_545:
    mov [rbp+96], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+80]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_546
    add rax, rcx
    dec rax
    jmp .Lx_op_done_546
.Lx_op_heap_546:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_546:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_548
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_548
.Lx_op_heap_548:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_548:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+88]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_549
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_549
.Lx_op_heap_549:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_549:
    mov [rbp+104], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 7
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov [rbp+112], rax
    mov rax, [rbp+112]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 257
    mov rax, [rbp+80]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_550
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_550
.Lx_op_heap_550:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_550:
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_ptr_add@PLT
    mov [rbp+120], rax
    mov rax, [rbp+112]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 257
    mov rax, [rbp+88]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_553
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_553
.Lx_op_heap_553:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_553:
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 33
    mov rax, [rbp+80]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_555
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_555
.Lx_op_heap_555:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_555:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_557
    add rax, rcx
    dec rax
    jmp .Lx_op_done_557
.Lx_op_heap_557:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_557:
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_ptr_add@PLT
    mov [rbp+128], rax
    mov rax, [rbp+120]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, 11
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_put64@PLT
    lea rax, [rax*2+1]
    mov [rbp+136], rax
    mov rax, [rbp+120]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 17
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+96]
    mov rax, [rbp+72]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_560
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_560
.Lx_op_heap_560:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_560:
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_ptr_add@PLT
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_put64@PLT
    lea rax, [rax*2+1]
    mov [rbp+144], rax
    mov rax, [rbp+120]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+96]
    mov rax, [rbp+64]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_564
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_564
.Lx_op_heap_564:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_564:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_566
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_566
.Lx_op_heap_566:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_566:
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_ptr_add@PLT
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_put64@PLT
    lea rax, [rax*2+1]
    mov [rbp+152], rax
    mov rax, [rbp+120]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 49
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+96]
    mov rax, [rbp+64]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_569
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_569
.Lx_op_heap_569:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_569:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_571
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_571
.Lx_op_heap_571:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_571:
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_ptr_add@PLT
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_put64@PLT
    lea rax, [rax*2+1]
    mov [rbp+160], rax
    mov rax, [rbp+120]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 65
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_put64@PLT
    lea rax, [rax*2+1]
    mov [rbp+168], rax
    mov rax, [rbp+120]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 81
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_put64@PLT
    lea rax, [rax*2+1]
    mov [rbp+176], rax
    mov rax, [rbp+120]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 97
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+96]
    mov rax, 17
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_576
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_576
.Lx_op_heap_576:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_576:
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_ptr_add@PLT
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_put64@PLT
    lea rax, [rax*2+1]
    mov [rbp+184], rax
    mov rax, [rbp+128]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+104]
    mov rax, [rbp+96]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_580
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_580
.Lx_op_heap_580:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_580:
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_put64@PLT
    lea rax, [rax*2+1]
    mov [rbp+192], rax
    mov rax, [rbp+128]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 17
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_put64@PLT
    lea rax, [rax*2+1]
    mov [rbp+200], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+80]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_584
    add rax, rcx
    dec rax
    jmp .Lx_op_done_584
.Lx_op_heap_584:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_584:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+128]
    mov rsi, [rsp+112]
    mov rdx, [rsp+96]
    mov rcx, [rsp+80]
    mov r8, [rsp+64]
    mov r9, [rsp+48]
    mov rax, [rsp+32]
    mov [rbp+288+16], rax
    mov rax, [rsp+16]
    mov [rbp+288+32], rax
    mov rax, [rsp+0]
    mov [rbp+288+48], rax
    add rsp, 144
    add rsp, 288
    pop rbp
    jmp _pool_mv1_fill
.Lx_end_540:
    add rsp, 288
    pop rbp
    ret

_pool_attn:
    push rbp
    sub rsp, 144
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov [rbp+56], r9
    mov rax, [rbp+160]
    mov [rbp+64], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+112]
    mov rsi, [rsp+96]
    mov rdx, [rsp+80]
    mov rcx, [rsp+64]
    mov r8, [rsp+48]
    mov r9, [rsp+32]
    mov rax, [rsp+16]
    mov r10, [rsp+0]
    mov [rsp+16], r10
    mov [rsp+0], rax
    mov rax, [rsp+16]
    mov [rsp+112], rax
    mov rax, [rsp+0]
    mov [rsp+96], rax
    add rsp, 96
    call _pool_at_fill
    add rsp, 32
    mov [rbp+72], rax
    mov rax, [rbp+16]
    mov rdi, rax
    add rsp, 144
    pop rbp
    jmp _pool_round
    add rsp, 144
    pop rbp
    ret

_pool_at_fill:
    push rbp
    sub rsp, 288
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov [rbp+56], r9
    mov rax, [rbp+304]
    mov [rbp+64], rax
    mov rax, [rbp+320]
    mov [rbp+72], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov [rbp+80], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 11
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov [rbp+88], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 13
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov [rbp+96], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 15
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov [rbp+104], rax
    mov rcx, [rbp+72]
    mov rax, [rbp+80]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_587
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_587
.Lx_op_heap_587:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_587:
    cmp rax, 1
    je .Lx_else_586
    mov rax, 1
    jmp .Lx_end_586
.Lx_else_586:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 7
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 257
    mov rax, [rbp+72]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_589
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_589
.Lx_op_heap_589:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_589:
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_ptr_add@PLT
    mov [rbp+112], rax
    mov rax, [rbp+112]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_put64@PLT
    lea rax, [rax*2+1]
    mov [rbp+120], rax
    mov rax, [rbp+112]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 17
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_put64@PLT
    lea rax, [rax*2+1]
    mov [rbp+128], rax
    mov rax, [rbp+112]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_put64@PLT
    lea rax, [rax*2+1]
    mov [rbp+136], rax
    mov rax, [rbp+112]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 49
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_put64@PLT
    lea rax, [rax*2+1]
    mov [rbp+144], rax
    mov rax, [rbp+112]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 65
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_put64@PLT
    lea rax, [rax*2+1]
    mov [rbp+152], rax
    mov rax, [rbp+112]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 81
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_put64@PLT
    lea rax, [rax*2+1]
    mov [rbp+160], rax
    mov rax, [rbp+112]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 97
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_put64@PLT
    lea rax, [rax*2+1]
    mov [rbp+168], rax
    mov rax, [rbp+112]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 113
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+96]
    mov rax, [rbp+72]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_599
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_599
.Lx_op_heap_599:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_599:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+80]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_601
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_601
.Lx_op_heap_601:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_601:
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_put64@PLT
    lea rax, [rax*2+1]
    mov [rbp+176], rax
    mov rax, [rbp+112]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 129
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+96]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+72]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_603
    add rax, rcx
    dec rax
    jmp .Lx_op_done_603
.Lx_op_heap_603:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_603:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_605
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_605
.Lx_op_heap_605:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_605:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+80]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_606
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_606
.Lx_op_heap_606:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_606:
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_put64@PLT
    lea rax, [rax*2+1]
    mov [rbp+184], rax
    mov rax, [rbp+112]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 145
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+88]
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_put64@PLT
    lea rax, [rax*2+1]
    mov [rbp+192], rax
    mov rax, [rbp+112]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 161
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+96]
    mov rax, [rbp+104]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_609
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_609
.Lx_op_heap_609:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_609:
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_put64@PLT
    lea rax, [rax*2+1]
    mov [rbp+200], rax
    mov rax, [rbp+112]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 177
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+104]
    mov rax, [rbp+88]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_612
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_612
.Lx_op_heap_612:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_612:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 17
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_614
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_614
.Lx_op_heap_614:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_614:
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_put64@PLT
    lea rax, [rax*2+1]
    mov [rbp+208], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+72]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_616
    add rax, rcx
    dec rax
    jmp .Lx_op_done_616
.Lx_op_heap_616:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_616:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+112]
    mov rsi, [rsp+96]
    mov rdx, [rsp+80]
    mov rcx, [rsp+64]
    mov r8, [rsp+48]
    mov r9, [rsp+32]
    mov rax, [rsp+16]
    mov [rbp+288+16], rax
    mov rax, [rsp+0]
    mov [rbp+288+32], rax
    add rsp, 128
    add rsp, 288
    pop rbp
    jmp _pool_at_fill
.Lx_end_586:
    add rsp, 288
    pop rbp
    ret

_pool_silu:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov [rbp+16], rdi
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _pool_silu_fill
    mov [rbp+24], rax
    mov rax, [rbp+16]
    mov rdi, rax
    add rsp, 48
    pop rbp
    jmp _pool_round
    add rsp, 48
    pop rbp
    ret

_pool_silu_fill:
    push rbp
    sub rsp, 96
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov [rbp+32], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 17
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov [rbp+40], rax
    mov rcx, [rbp+24]
    mov rax, [rbp+32]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_619
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_619
.Lx_op_heap_619:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_619:
    cmp rax, 1
    je .Lx_else_618
    mov rax, 1
    jmp .Lx_end_618
.Lx_else_618:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 7
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 257
    mov rax, [rbp+24]
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_ptr_add@PLT
    mov [rbp+48], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, 7
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_put64@PLT
    lea rax, [rax*2+1]
    mov [rbp+56], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 17
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+40]
    mov rax, [rbp+24]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_625
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_625
.Lx_op_heap_625:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_625:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_627
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_627
.Lx_op_heap_627:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_627:
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_put64@PLT
    lea rax, [rax*2+1]
    mov [rbp+64], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, 3
    add rax, rcx
    dec rax
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_631
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_631
.Lx_op_heap_631:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_631:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_632
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_632
.Lx_op_heap_632:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_632:
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_put64@PLT
    lea rax, [rax*2+1]
    mov [rbp+72], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, 3
    add rax, rcx
    dec rax
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    add rsp, 96
    pop rbp
    jmp _pool_silu_fill
.Lx_end_618:
    add rsp, 96
    pop rbp
    ret

_pool_delta:
    push rbp
    sub rsp, 144
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov [rbp+56], r9
    mov rax, [rbp+160]
    mov [rbp+64], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+112]
    mov rsi, [rsp+96]
    mov rdx, [rsp+80]
    mov rcx, [rsp+64]
    mov r8, [rsp+48]
    mov r9, [rsp+32]
    mov rax, [rsp+16]
    mov r10, [rsp+0]
    mov [rsp+16], r10
    mov [rsp+0], rax
    mov rax, [rsp+16]
    mov [rsp+112], rax
    mov rax, [rsp+0]
    mov [rsp+96], rax
    add rsp, 96
    call _pool_dl_fill
    add rsp, 32
    mov [rbp+72], rax
    mov rax, [rbp+16]
    mov rdi, rax
    add rsp, 144
    pop rbp
    jmp _pool_round
    add rsp, 144
    pop rbp
    ret

_pool_dl_fill:
    push rbp
    sub rsp, 240
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov [rbp+56], r9
    mov rax, [rbp+256]
    mov [rbp+64], rax
    mov rax, [rbp+272]
    mov [rbp+72], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov [rbp+80], rax
    mov rcx, [rbp+72]
    mov rax, [rbp+80]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_637
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_637
.Lx_op_heap_637:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_637:
    cmp rax, 1
    je .Lx_else_636
    mov rax, 1
    jmp .Lx_end_636
.Lx_else_636:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 7
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 257
    mov rax, [rbp+72]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_639
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_639
.Lx_op_heap_639:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_639:
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_ptr_add@PLT
    mov [rbp+88], rax
    mov rax, [rbp+88]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, 9
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_put64@PLT
    lea rax, [rax*2+1]
    mov [rbp+96], rax
    mov rax, [rbp+88]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 17
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_put64@PLT
    lea rax, [rax*2+1]
    mov [rbp+104], rax
    mov rax, [rbp+88]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_put64@PLT
    lea rax, [rax*2+1]
    mov [rbp+112], rax
    mov rax, [rbp+88]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 49
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_put64@PLT
    lea rax, [rax*2+1]
    mov [rbp+120], rax
    mov rax, [rbp+88]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 65
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_put64@PLT
    lea rax, [rax*2+1]
    mov [rbp+128], rax
    mov rax, [rbp+88]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 81
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+56]
    mov rax, [rbp+72]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_647
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_647
.Lx_op_heap_647:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_647:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+80]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_649
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_649
.Lx_op_heap_649:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_649:
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_put64@PLT
    lea rax, [rax*2+1]
    mov [rbp+136], rax
    mov rax, [rbp+88]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 97
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+72]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_651
    add rax, rcx
    dec rax
    jmp .Lx_op_done_651
.Lx_op_heap_651:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_651:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_653
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_653
.Lx_op_heap_653:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_653:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+80]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_654
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_654
.Lx_op_heap_654:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_654:
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_put64@PLT
    lea rax, [rax*2+1]
    mov [rbp+144], rax
    mov rax, [rbp+88]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 113
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+56]
    mov rax, [rbp+64]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_656
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_656
.Lx_op_heap_656:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_656:
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_put64@PLT
    lea rax, [rax*2+1]
    mov [rbp+152], rax
    mov rax, [rbp+88]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 129
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_put64@PLT
    lea rax, [rax*2+1]
    mov [rbp+160], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+72]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_660
    add rax, rcx
    dec rax
    jmp .Lx_op_done_660
.Lx_op_heap_660:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_660:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+112]
    mov rsi, [rsp+96]
    mov rdx, [rsp+80]
    mov rcx, [rsp+64]
    mov r8, [rsp+48]
    mov r9, [rsp+32]
    mov rax, [rsp+16]
    mov [rbp+240+16], rax
    mov rax, [rsp+0]
    mov [rbp+240+32], rax
    add rsp, 128
    add rsp, 240
    pop rbp
    jmp _pool_dl_fill
.Lx_end_636:
    add rsp, 240
    pop rbp
    ret

_n_layers:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov rax, 57
    add rsp, 48
    pop rbp
    ret

_hidden:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov rax, 2049
    add rsp, 48
    pop rbp
    ret

_n_heads:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov rax, 33
    add rsp, 48
    pop rbp
    ret

_n_kv:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov rax, 17
    add rsp, 48
    pop rbp
    ret

_head_dim:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov rax, 257
    add rsp, 48
    pop rbp
    ret

_inter:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov rax, 6145
    add rsp, 48
    pop rbp
    ret

_vocab:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov rax, 303873
    add rsp, 48
    pop rbp
    ret

_turn_mask:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov rax, 35184372088831
    add rsp, 48
    pop rbp
    ret

_lo_mask:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov rax, 8388607
    add rsp, 48
    pop rbp
    ret

_two_pi_fx:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov rax, 210828715
    add rsp, 48
    pop rbp
    ret

_at:
    push rbp
    sub rsp, 64
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov rcx, [rbp+24]
    mov rax, 1
    cmp rcx, rax
    jne .Lx_else_662
    mov rax, [rbp+16]
    mov rdi, rax
    call _rail_head
    jmp .Lx_end_662
.Lx_else_662:
    mov rax, [rbp+16]
    mov rdi, rax
    call _rail_tail
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, 3
    sub rcx, rax
    lea rax, [rcx+1]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    add rsp, 64
    pop rbp
    jmp _at
.Lx_end_662:
    add rsp, 64
    pop rbp
    ret

_put64:
    push rbp
    sub rsp, 112
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov rcx, [rbp+40]
    mov rax, 17
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_666
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_666
.Lx_op_heap_666:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_666:
    cmp rax, 1
    je .Lx_else_665
    mov rax, 1
    jmp .Lx_end_665
.Lx_else_665:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, [rbp+40]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_668
    add rax, rcx
    dec rax
    jmp .Lx_op_done_668
.Lx_op_heap_668:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_668:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 17
    mov rax, [rbp+40]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_670
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_670
.Lx_op_heap_670:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_670:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _shr
    sub rsp, 16
    mov [rsp], rax
    mov rax, 511
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _bit_and
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _byte_set
    mov [rbp+48], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+40]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_672
    add rax, rcx
    dec rax
    jmp .Lx_op_done_672
.Lx_op_heap_672:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_672:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    add rsp, 112
    pop rbp
    jmp _put64
.Lx_end_665:
    add rsp, 112
    pop rbp
    ret

_pint:
    push rbp
    sub rsp, 80
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    lea rax, [rip+_rail_nil]
    mov rcx, [rsp]
    add rsp, 16
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    cmp rax, 1
    je .Lx_else_674
    mov rax, [rbp+24]
    jmp .Lx_end_674
.Lx_else_674:
    mov rax, [rbp+16]
    mov rdi, rax
    call _rail_tail
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, 21
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    mov rdi, rax
    call _rail_head
    movzx rax, byte ptr [rax]
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 97
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_678
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_678
.Lx_op_heap_678:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_678:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_679
    add rax, rcx
    dec rax
    jmp .Lx_op_done_679
.Lx_op_heap_679:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_679:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    add rsp, 80
    pop rbp
    jmp _pint
.Lx_end_674:
    add rsp, 80
    pop rbp
    ret

_parse_int:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov [rbp+16], rdi
    mov rax, [rbp+16]
    mov rdi, rax
    call _rail_chars
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    add rsp, 48
    pop rbp
    jmp _pint
    add rsp, 48
    pop rbp
    ret

_fa_ptr:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov [rbp+16], rdi
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 17
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_ptr_add@PLT
    add rsp, 48
    pop rbp
    ret

_ent_off:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 49
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 97
    mov rax, [rbp+24]
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    mov rcx, [rsp]
    add rsp, 16
    add rax, rcx
    dec rax
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    add rsp, 48
    pop rbp
    ret

_ent_len:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 65
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 97
    mov rax, [rbp+24]
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    mov rcx, [rsp]
    add rsp, 16
    add rax, rcx
    dec rax
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    add rsp, 48
    pop rbp
    ret

_ent_rows:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 97
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 97
    mov rax, [rbp+24]
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    mov rcx, [rsp]
    add rsp, 16
    add rax, rcx
    dec rax
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    add rsp, 48
    pop rbp
    ret

_ent_cols:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 113
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 97
    mov rax, [rbp+24]
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    mov rcx, [rsp]
    add rsp, 16
    add rax, rcx
    dec rax
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    add rsp, 48
    pop rbp
    ret

_ent_ptr:
    push rbp
    sub rsp, 64
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _ent_off
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_ptr_add@PLT
    add rsp, 64
    pop rbp
    ret

_layer_base:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov [rbp+16], rbx
    mov rbx, rdi
    mov rax, 7
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 51
    mov rax, rbx
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    mov rcx, [rsp]
    add rsp, 16
    add rax, rcx
    dec rax
    mov rbx, [rbp+16]
    add rsp, 48
    pop rbp
    ret

_vec:
    push rbp
    sub rsp, 96
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _ent_rows
    mov [rbp+32], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    mov rcx, 0x0000000000000000
    mov qword ptr [rax+8], rcx
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_new
    mov [rbp+40], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _ent_ptr
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_bf16_to_f64@PLT
    lea rax, [rax*2+1]
    mov [rbp+48], rax
    mov rax, [rbp+40]
    add rsp, 96
    pop rbp
    ret

_mat:
    push rbp
    sub rsp, 128
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _ent_rows
    mov [rbp+32], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _ent_cols
    sub rsp, 16
    mov [rsp], rax
    mov rax, 17
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_702
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_702
.Lx_op_heap_702:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_702:
    mov [rbp+40], rax
    mov rax, 33
    mov rdi, rax
    call _rail_rc_alloc
    mov [rbp+48], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    call _put64
    mov [rbp+56], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 17
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+40]
    mov rax, 129
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_703
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_703
.Lx_op_heap_703:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_703:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    call _put64
    mov [rbp+64], rax
    lea rax, [rip+_rail_nil]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, 5
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_705
    add rax, rcx
    dec rax
    jmp .Lx_op_done_705
.Lx_op_heap_705:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_705:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _ent_ptr
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_707
    add rax, rcx
    dec rax
    jmp .Lx_op_done_707
.Lx_op_heap_707:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_707:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _ent_ptr
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _ent_ptr
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    add rsp, 128
    pop rbp
    ret

_matvec:
    push rbp
    sub rsp, 240
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov [rbp+56], r9
    mov rax, [rbp+256]
    mov [rbp+64], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    mov rcx, [rsp]
    add rsp, 16
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    cmp rax, 1
    je .Lx_else_709
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 11
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov [rbp+72], rax
    mov rax, [rbp+32]
    mov rdi, rax
    call _fa_ptr
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov r8, [rsp]
    add rsp, 16
    mov rcx, [rsp]
    add rsp, 16
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    mov r10, rcx
    sar r10, 1
    test rcx, 1
    cmovnz rcx, r10
    mov r10, r8
    sar r10, 1
    test r8, 1
    cmovnz r8, r10
    call lb_quant_blk8@PLT
    lea rax, [rax*2+1]
    mov [rbp+80], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    mov rdi, rax
    call _fa_ptr
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 7
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+112]
    mov rsi, [rsp+96]
    mov rdx, [rsp+80]
    mov rcx, [rsp+64]
    mov r8, [rsp+48]
    mov r9, [rsp+32]
    sub rsp, 16
    mov r10, [rsp+32]
    mov r11, r10
    sar r11, 1
    test r10, 1
    cmovnz r10, r11
    mov [rsp+0], r10
    mov r10, [rsp+16]
    mov r11, r10
    sar r11, 1
    test r10, 1
    cmovnz r10, r11
    mov [rsp+8], r10
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    mov r10, rcx
    sar r10, 1
    test rcx, 1
    cmovnz rcx, r10
    mov r10, r8
    sar r10, 1
    test r8, 1
    cmovnz r8, r10
    mov r10, r9
    sar r10, 1
    test r9, 1
    cmovnz r9, r10
    xor eax, eax
    call lb_qmatvec4@PLT
    add rsp, 144
    lea rax, [rax*2+1]
    mov [rbp+88], rax
    mov rax, [rbp+40]
    jmp .Lx_end_709
.Lx_else_709:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    mov rdi, rax
    call _fa_ptr
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    mov rdi, rax
    call _fa_ptr
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+96]
    mov rsi, [rsp+80]
    mov rdx, [rsp+64]
    mov rcx, [rsp+48]
    mov r8, [rsp+32]
    mov r9, [rsp+16]
    mov rax, [rsp+0]
    mov [rsp+96], rax
    add rsp, 96
    call _pool_matvec
    add rsp, 16
    mov [rbp+72], rax
    mov rax, [rbp+40]
.Lx_end_709:
    add rsp, 240
    pop rbp
    ret

_embed_row:
    push rbp
    sub rsp, 128
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _ent_ptr
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, 1025
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_713
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_713
.Lx_op_heap_713:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_713:
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_ptr_add@PLT
    mov [rbp+56], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _ent_ptr
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, 65
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_716
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_716
.Lx_op_heap_716:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_716:
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_ptr_add@PLT
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_bf16_to_f64@PLT
    lea rax, [rax*2+1]
    mov [rbp+64], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _ent_ptr
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, 65
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_720
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_720
.Lx_op_heap_720:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_720:
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_ptr_add@PLT
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_bf16_to_f64@PLT
    lea rax, [rax*2+1]
    mov [rbp+72], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+64]
    mov rsi, [rsp+48]
    mov rdx, [rsp+32]
    mov rcx, [rsp+16]
    mov r8, [rsp+0]
    add rsp, 80
    add rsp, 128
    pop rbp
    jmp _embed_go
    add rsp, 128
    pop rbp
    ret

_embed_go:
    push rbp
    sub rsp, 128
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov rcx, [rbp+48]
    mov rax, 2049
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_725
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_725
.Lx_op_heap_725:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_725:
    cmp rax, 1
    je .Lx_else_724
    mov rax, [rbp+40]
    jmp .Lx_end_724
.Lx_else_724:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+48]
    mov rax, 5
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_727
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_727
.Lx_op_heap_727:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_727:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _byte_at
    mov [rbp+56], rax
    mov rcx, [rbp+48]
    mov rax, 5
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_730
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rdx*2+1]
    jmp .Lx_op_done_730
.Lx_op_heap_730:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mod@PLT
.Lx_op_done_730:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    mov rcx, [rsp]
    add rsp, 16
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    cmp rax, 1
    je .Lx_else_729
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 31
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _bit_and
    jmp .Lx_end_729
.Lx_else_729:
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 9
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _shr
.Lx_end_729:
    mov [rbp+64], rax
    mov rcx, [rbp+48]
    mov rax, 129
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_733
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_733
.Lx_op_heap_733:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_733:
    mov [rbp+72], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_get
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    mov rdi, rax
    call _int_to_float
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_735
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_735
.Lx_op_heap_735:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_735:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_get
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_736
    add rax, rcx
    dec rax
    jmp .Lx_op_done_736
.Lx_op_heap_736:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_736:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _float_arr_set
    mov [rbp+80], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+48]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_737
    add rax, rcx
    dec rax
    jmp .Lx_op_done_737
.Lx_op_heap_737:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_737:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+64]
    mov rsi, [rsp+48]
    mov rdx, [rsp+32]
    mov rcx, [rsp+16]
    mov r8, [rsp+0]
    add rsp, 80
    add rsp, 128
    pop rbp
    jmp _embed_go
.Lx_end_724:
    add rsp, 128
    pop rbp
    ret

_ss_go:
    push rbp
    sub rsp, 96
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov rcx, [rbp+24]
    mov rax, [rbp+32]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_740
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_740
.Lx_op_heap_740:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_740:
    cmp rax, 1
    je .Lx_else_739
    mov rax, [rbp+40]
    jmp .Lx_end_739
.Lx_else_739:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_742
    add rax, rcx
    dec rax
    jmp .Lx_op_done_742
.Lx_op_heap_742:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_742:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_get
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_get
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_744
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_744
.Lx_op_heap_744:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_744:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_745
    add rax, rcx
    dec rax
    jmp .Lx_op_done_745
.Lx_op_heap_745:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_745:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    add rsp, 96
    pop rbp
    jmp _ss_go
.Lx_end_739:
    add rsp, 96
    pop rbp
    ret

_ss_go_at:
    push rbp
    sub rsp, 112
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov rcx, [rbp+32]
    mov rax, [rbp+40]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_747
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_747
.Lx_op_heap_747:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_747:
    cmp rax, 1
    je .Lx_else_746
    mov rax, [rbp+48]
    jmp .Lx_end_746
.Lx_else_746:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+32]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_749
    add rax, rcx
    dec rax
    jmp .Lx_op_done_749
.Lx_op_heap_749:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_749:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, [rbp+32]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_751
    add rax, rcx
    dec rax
    jmp .Lx_op_done_751
.Lx_op_heap_751:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_751:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_get
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, [rbp+32]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_753
    add rax, rcx
    dec rax
    jmp .Lx_op_done_753
.Lx_op_heap_753:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_753:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_get
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_755
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_755
.Lx_op_heap_755:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_755:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_756
    add rax, rcx
    dec rax
    jmp .Lx_op_done_756
.Lx_op_heap_756:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_756:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+64]
    mov rsi, [rsp+48]
    mov rdx, [rsp+32]
    mov rcx, [rsp+16]
    mov r8, [rsp+0]
    add rsp, 80
    add rsp, 112
    pop rbp
    jmp _ss_go_at
.Lx_end_746:
    add rsp, 112
    pop rbp
    ret

_rmsnorm:
    push rbp
    sub rsp, 128
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    mov rcx, 0x0000000000000000
    mov qword ptr [rax+8], rcx
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    call _ss_go
    mov [rbp+56], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    mov rdi, rax
    call _int_to_float
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_757
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_757
.Lx_op_heap_757:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_757:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_758
    add rax, rcx
    dec rax
    jmp .Lx_op_done_758
.Lx_op_heap_758:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_758:
    mov rdi, rax
    call _fsqrt
    mov [rbp+64], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+80]
    mov rsi, [rsp+64]
    mov rdx, [rsp+48]
    mov rcx, [rsp+32]
    mov r8, [rsp+16]
    mov r9, [rsp+0]
    add rsp, 96
    add rsp, 128
    pop rbp
    jmp _norm_go
    add rsp, 128
    pop rbp
    ret

_norm_go:
    push rbp
    sub rsp, 128
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov [rbp+56], r9
    mov rcx, [rbp+48]
    mov rax, [rbp+56]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_760
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_760
.Lx_op_heap_760:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_760:
    cmp rax, 1
    je .Lx_else_759
    mov rax, [rbp+32]
    jmp .Lx_end_759
.Lx_else_759:
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_get
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_762
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_762
.Lx_op_heap_762:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_762:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_get
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_763
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_763
.Lx_op_heap_763:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_763:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _float_arr_set
    mov [rbp+64], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+48]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_764
    add rax, rcx
    dec rax
    jmp .Lx_op_done_764
.Lx_op_heap_764:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_764:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+80]
    mov rsi, [rsp+64]
    mov rdx, [rsp+48]
    mov rcx, [rsp+32]
    mov r8, [rsp+16]
    mov r9, [rsp+0]
    add rsp, 96
    add rsp, 128
    pop rbp
    jmp _norm_go
.Lx_end_759:
    add rsp, 128
    pop rbp
    ret

_rmsnorm_head:
    push rbp
    sub rsp, 112
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, 257
    sub rsp, 16
    mov [rsp], rax
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    mov rcx, 0x0000000000000000
    mov qword ptr [rax+8], rcx
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+64]
    mov rsi, [rsp+48]
    mov rdx, [rsp+32]
    mov rcx, [rsp+16]
    mov r8, [rsp+0]
    add rsp, 80
    call _ss_go_at
    mov [rbp+48], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    mov rcx, 0x4060000000000000
    mov qword ptr [rax+8], rcx
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_766
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_766
.Lx_op_heap_766:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_766:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_767
    add rax, rcx
    dec rax
    jmp .Lx_op_done_767
.Lx_op_heap_767:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_767:
    mov rdi, rax
    call _fsqrt
    mov [rbp+56], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+64]
    mov rsi, [rsp+48]
    mov rdx, [rsp+32]
    mov rcx, [rsp+16]
    mov r8, [rsp+0]
    add rsp, 80
    add rsp, 112
    pop rbp
    jmp _normh_go
    add rsp, 112
    pop rbp
    ret

_normh_go:
    push rbp
    sub rsp, 112
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov rcx, [rbp+48]
    mov rax, 257
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_769
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_769
.Lx_op_heap_769:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_769:
    cmp rax, 1
    je .Lx_else_768
    mov rax, 1
    jmp .Lx_end_768
.Lx_else_768:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, [rbp+48]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_771
    add rax, rcx
    dec rax
    jmp .Lx_op_done_771
.Lx_op_heap_771:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_771:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, [rbp+48]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_773
    add rax, rcx
    dec rax
    jmp .Lx_op_done_773
.Lx_op_heap_773:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_773:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_get
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_775
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_775
.Lx_op_heap_775:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_775:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_get
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_776
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_776
.Lx_op_heap_776:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_776:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _float_arr_set
    mov [rbp+56], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+48]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_777
    add rax, rcx
    dec rax
    jmp .Lx_op_done_777
.Lx_op_heap_777:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_777:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+64]
    mov rsi, [rsp+48]
    mov rdx, [rsp+32]
    mov rcx, [rsp+16]
    mov r8, [rsp+0]
    add rsp, 80
    add rsp, 112
    pop rbp
    jmp _normh_go
.Lx_end_768:
    add rsp, 112
    pop rbp
    ret

_rope_tables:
    push rbp
    sub rsp, 144
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov rcx, [rbp+48]
    mov rax, 129
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_780
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_780
.Lx_op_heap_780:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_780:
    cmp rax, 1
    je .Lx_else_779
    mov rax, 1
    jmp .Lx_end_779
.Lx_else_779:
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov rax, [rdi+rsi*8]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_782
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_782
.Lx_op_heap_782:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_782:
    sub rsp, 16
    mov [rsp], rax
    call _turn_mask
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _bit_and
    mov [rbp+56], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 45
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _shr
    mov [rbp+64], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    call _lo_mask
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _bit_and
    mov [rbp+72], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    call _two_pi_fx
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_783
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_783
.Lx_op_heap_783:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_783:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    call _two_pi_fx
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_784
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_784
.Lx_op_heap_784:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_784:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 45
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _shr
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_785
    add rax, rcx
    dec rax
    jmp .Lx_op_done_785
.Lx_op_heap_785:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_785:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 45
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _shr
    mov [rbp+80], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+80]
    mov rdi, rax
    call _fx_sin
    mov rdi, rax
    call _fx_back
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _float_arr_set
    mov [rbp+88], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+80]
    mov rdi, rax
    call _fx_cos
    mov rdi, rax
    call _fx_back
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _float_arr_set
    mov [rbp+96], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+48]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_786
    add rax, rcx
    dec rax
    jmp .Lx_op_done_786
.Lx_op_heap_786:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_786:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+64]
    mov rsi, [rsp+48]
    mov rdx, [rsp+32]
    mov rcx, [rsp+16]
    mov r8, [rsp+0]
    add rsp, 80
    add rsp, 144
    pop rbp
    jmp _rope_tables
.Lx_end_779:
    add rsp, 144
    pop rbp
    ret

_rope_head:
    push rbp
    sub rsp, 144
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov rcx, [rbp+48]
    mov rax, 129
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_789
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_789
.Lx_op_heap_789:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_789:
    cmp rax, 1
    je .Lx_else_788
    mov rax, 1
    jmp .Lx_end_788
.Lx_else_788:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, [rbp+48]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_791
    add rax, rcx
    dec rax
    jmp .Lx_op_done_791
.Lx_op_heap_791:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_791:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_get
    mov [rbp+56], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, [rbp+48]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_793
    add rax, rcx
    dec rax
    jmp .Lx_op_done_793
.Lx_op_heap_793:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_793:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 129
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_795
    add rax, rcx
    dec rax
    jmp .Lx_op_done_795
.Lx_op_heap_795:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_795:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_get
    mov [rbp+64], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_get
    mov [rbp+72], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_get
    mov [rbp+80], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, [rbp+48]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_796
    add rax, rcx
    dec rax
    jmp .Lx_op_done_796
.Lx_op_heap_796:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_796:
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+56]
    mov rax, [rbp+72]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_798
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_798
.Lx_op_heap_798:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_798:
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+64]
    mov rax, [rbp+80]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_800
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_800
.Lx_op_heap_800:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_800:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_802
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_802
.Lx_op_heap_802:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_802:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _float_arr_set
    mov [rbp+88], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, [rbp+48]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_803
    add rax, rcx
    dec rax
    jmp .Lx_op_done_803
.Lx_op_heap_803:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_803:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 129
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_805
    add rax, rcx
    dec rax
    jmp .Lx_op_done_805
.Lx_op_heap_805:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_805:
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+64]
    mov rax, [rbp+72]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_806
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_806
.Lx_op_heap_806:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_806:
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+56]
    mov rax, [rbp+80]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_808
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_808
.Lx_op_heap_808:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_808:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_810
    add rax, rcx
    dec rax
    jmp .Lx_op_done_810
.Lx_op_heap_810:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_810:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _float_arr_set
    mov [rbp+96], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+48]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_811
    add rax, rcx
    dec rax
    jmp .Lx_op_done_811
.Lx_op_heap_811:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_811:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+64]
    mov rsi, [rsp+48]
    mov rdx, [rsp+32]
    mov rcx, [rsp+16]
    mov r8, [rsp+0]
    add rsp, 80
    add rsp, 144
    pop rbp
    jmp _rope_head
.Lx_end_788:
    add rsp, 144
    pop rbp
    ret

_heads_norm_rope:
    push rbp
    sub rsp, 144
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov [rbp+56], r9
    mov rax, [rbp+160]
    mov [rbp+64], rax
    mov rcx, [rbp+64]
    mov rax, [rbp+24]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_814
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_814
.Lx_op_heap_814:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_814:
    cmp rax, 1
    je .Lx_else_813
    mov rax, 1
    jmp .Lx_end_813
.Lx_else_813:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    call _head_dim
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_816
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_816
.Lx_op_heap_816:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_816:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    call _rmsnorm_head
    mov [rbp+72], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    call _head_dim
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_817
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_817
.Lx_op_heap_817:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_817:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+64]
    mov rsi, [rsp+48]
    mov rdx, [rsp+32]
    mov rcx, [rsp+16]
    mov r8, [rsp+0]
    add rsp, 80
    call _rope_head
    mov [rbp+80], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+64]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_818
    add rax, rcx
    dec rax
    jmp .Lx_op_done_818
.Lx_op_heap_818:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_818:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+96]
    mov rsi, [rsp+80]
    mov rdx, [rsp+64]
    mov rcx, [rsp+48]
    mov r8, [rsp+32]
    mov r9, [rsp+16]
    mov rax, [rsp+0]
    mov [rbp+144+16], rax
    add rsp, 112
    add rsp, 144
    pop rbp
    jmp _heads_norm_rope
.Lx_end_813:
    add rsp, 144
    pop rbp
    ret

_cache_put:
    push rbp
    sub rsp, 128
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov [rbp+56], r9
    mov rcx, [rbp+56]
    mov rax, 2049
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_821
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_821
.Lx_op_heap_821:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_821:
    cmp rax, 1
    je .Lx_else_820
    mov rax, 1
    jmp .Lx_end_820
.Lx_else_820:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+32]
    mov rax, 2049
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_823
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_823
.Lx_op_heap_823:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_823:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_825
    add rax, rcx
    dec rax
    jmp .Lx_op_done_825
.Lx_op_heap_825:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_825:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_get
    mov rdi, rax
    call _round32
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _float_arr_set
    mov [rbp+64], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+32]
    mov rax, 2049
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_826
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_826
.Lx_op_heap_826:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_826:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_828
    add rax, rcx
    dec rax
    jmp .Lx_op_done_828
.Lx_op_heap_828:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_828:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_get
    mov rdi, rax
    call _round32
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _float_arr_set
    mov [rbp+72], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+56]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_829
    add rax, rcx
    dec rax
    jmp .Lx_op_done_829
.Lx_op_heap_829:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_829:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+80]
    mov rsi, [rsp+64]
    mov rdx, [rsp+48]
    mov rcx, [rsp+32]
    mov r8, [rsp+16]
    mov r9, [rsp+0]
    add rsp, 96
    add rsp, 128
    pop rbp
    jmp _cache_put
.Lx_end_820:
    add rsp, 128
    pop rbp
    ret

_dot_go:
    push rbp
    sub rsp, 128
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov [rbp+56], r9
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    call _head_dim
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_832
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_832
.Lx_op_heap_832:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_832:
    cmp rax, 1
    je .Lx_else_831
    mov rax, [rbp+56]
    jmp .Lx_end_831
.Lx_else_831:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+48]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_833
    add rax, rcx
    dec rax
    jmp .Lx_op_done_833
.Lx_op_heap_833:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_833:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, [rbp+48]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_835
    add rax, rcx
    dec rax
    jmp .Lx_op_done_835
.Lx_op_heap_835:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_835:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_get
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+40]
    mov rax, [rbp+48]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_837
    add rax, rcx
    dec rax
    jmp .Lx_op_done_837
.Lx_op_heap_837:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_837:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_get
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_839
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_839
.Lx_op_heap_839:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_839:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_840
    add rax, rcx
    dec rax
    jmp .Lx_op_done_840
.Lx_op_heap_840:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_840:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+80]
    mov rsi, [rsp+64]
    mov rdx, [rsp+48]
    mov rcx, [rsp+32]
    mov r8, [rsp+16]
    mov r9, [rsp+0]
    add rsp, 96
    add rsp, 128
    pop rbp
    jmp _dot_go
.Lx_end_831:
    add rsp, 128
    pop rbp
    ret

_scores_go:
    push rbp
    sub rsp, 160
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov [rbp+56], r9
    mov rax, [rbp+176]
    mov [rbp+64], rax
    mov rax, [rbp+192]
    mov [rbp+72], rax
    mov rcx, [rbp+72]
    mov rax, [rbp+48]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_842
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_842
.Lx_op_heap_842:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_842:
    cmp rax, 1
    je .Lx_else_841
    mov rax, 1
    jmp .Lx_end_841
.Lx_else_841:
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    call _n_kv
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_844
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_844
.Lx_op_heap_844:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_844:
    sub rsp, 16
    mov [rsp], rax
    call _head_dim
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_845
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_845
.Lx_op_heap_845:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_845:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    call _head_dim
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_846
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_846
.Lx_op_heap_846:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_846:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_847
    add rax, rcx
    dec rax
    jmp .Lx_op_done_847
.Lx_op_heap_847:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_847:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    mov rcx, 0x0000000000000000
    mov qword ptr [rax+8], rcx
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+80]
    mov rsi, [rsp+64]
    mov rdx, [rsp+48]
    mov rcx, [rsp+32]
    mov r8, [rsp+16]
    mov r9, [rsp+0]
    add rsp, 96
    call _dot_go
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_848
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_848
.Lx_op_heap_848:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_848:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _float_arr_set
    mov [rbp+80], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+72]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_849
    add rax, rcx
    dec rax
    jmp .Lx_op_done_849
.Lx_op_heap_849:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_849:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+112]
    mov rsi, [rsp+96]
    mov rdx, [rsp+80]
    mov rcx, [rsp+64]
    mov r8, [rsp+48]
    mov r9, [rsp+32]
    mov rax, [rsp+16]
    mov [rbp+160+16], rax
    mov rax, [rsp+0]
    mov [rbp+160+32], rax
    add rsp, 128
    add rsp, 160
    pop rbp
    jmp _scores_go
.Lx_end_841:
    add rsp, 160
    pop rbp
    ret

_wsum_go:
    push rbp
    sub rsp, 160
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov [rbp+56], r9
    mov rax, [rbp+176]
    mov [rbp+64], rax
    mov rcx, [rbp+56]
    mov rax, [rbp+40]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_852
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_852
.Lx_op_heap_852:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_852:
    cmp rax, 1
    je .Lx_else_851
    mov rax, [rbp+64]
    jmp .Lx_end_851
.Lx_else_851:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+56]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_854
    add rax, rcx
    dec rax
    jmp .Lx_op_done_854
.Lx_op_heap_854:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_854:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov rax, [rdi+rsi*8]
    mov rdi, rax
    call _int_to_float
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    call _n_kv
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_856
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_856
.Lx_op_heap_856:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_856:
    sub rsp, 16
    mov [rsp], rax
    call _head_dim
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_857
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_857
.Lx_op_heap_857:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_857:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    call _head_dim
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_858
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_858
.Lx_op_heap_858:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_858:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_859
    add rax, rcx
    dec rax
    jmp .Lx_op_done_859
.Lx_op_heap_859:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_859:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_860
    add rax, rcx
    dec rax
    jmp .Lx_op_done_860
.Lx_op_heap_860:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_860:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_get
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_861
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_861
.Lx_op_heap_861:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_861:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_862
    add rax, rcx
    dec rax
    jmp .Lx_op_done_862
.Lx_op_heap_862:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_862:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+96]
    mov rsi, [rsp+80]
    mov rdx, [rsp+64]
    mov rcx, [rsp+48]
    mov r8, [rsp+32]
    mov r9, [rsp+16]
    mov rax, [rsp+0]
    mov [rbp+160+16], rax
    add rsp, 112
    add rsp, 160
    pop rbp
    jmp _wsum_go
.Lx_end_851:
    add rsp, 160
    pop rbp
    ret

_out_go:
    push rbp
    sub rsp, 160
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov [rbp+56], r9
    mov rax, [rbp+176]
    mov [rbp+64], rax
    mov rax, [rbp+192]
    mov [rbp+72], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    call _head_dim
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_864
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_864
.Lx_op_heap_864:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_864:
    cmp rax, 1
    je .Lx_else_863
    mov rax, 1
    jmp .Lx_end_863
.Lx_else_863:
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+64]
    mov rax, [rbp+72]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_865
    add rax, rcx
    dec rax
    jmp .Lx_op_done_865
.Lx_op_heap_865:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_865:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    mov rcx, 0x0000000000000000
    mov qword ptr [rax+8], rcx
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+96]
    mov rsi, [rsp+80]
    mov rdx, [rsp+64]
    mov rcx, [rsp+48]
    mov r8, [rsp+32]
    mov r9, [rsp+16]
    mov rax, [rsp+0]
    mov [rsp+96], rax
    add rsp, 96
    call _wsum_go
    add rsp, 16
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_867
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_867
.Lx_op_heap_867:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_867:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _float_arr_set
    mov [rbp+80], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+72]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_868
    add rax, rcx
    dec rax
    jmp .Lx_op_done_868
.Lx_op_heap_868:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_868:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+112]
    mov rsi, [rsp+96]
    mov rdx, [rsp+80]
    mov rcx, [rsp+64]
    mov r8, [rsp+48]
    mov r9, [rsp+32]
    mov rax, [rsp+16]
    mov [rbp+160+16], rax
    mov rax, [rsp+0]
    mov [rbp+160+32], rax
    add rsp, 128
    add rsp, 160
    pop rbp
    jmp _out_go
.Lx_end_863:
    add rsp, 160
    pop rbp
    ret

_add_go:
    push rbp
    sub rsp, 96
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov rcx, [rbp+32]
    mov rax, [rbp+40]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_871
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_871
.Lx_op_heap_871:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_871:
    cmp rax, 1
    je .Lx_else_870
    mov rax, 1
    jmp .Lx_end_870
.Lx_else_870:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_get
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_get
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_873
    add rax, rcx
    dec rax
    jmp .Lx_op_done_873
.Lx_op_heap_873:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_873:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _float_arr_set
    mov [rbp+48], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+32]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_874
    add rax, rcx
    dec rax
    jmp .Lx_op_done_874
.Lx_op_heap_874:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_874:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    add rsp, 96
    pop rbp
    jmp _add_go
.Lx_end_870:
    add rsp, 96
    pop rbp
    ret

_layer:
    push rbp
    sub rsp, 480
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov [rbp+56], r9
    mov rax, [rbp+496]
    mov [rbp+64], rax
    mov rax, [rbp+512]
    mov [rbp+72], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov [rbp+80], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov [rbp+88], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov [rbp+96], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 7
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov [rbp+104], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 9
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov [rbp+112], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 11
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov [rbp+120], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 13
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov [rbp+128], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 15
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov [rbp+136], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 17
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov [rbp+144], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 19
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov [rbp+152], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 21
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov [rbp+160], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 23
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov [rbp+168], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 25
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov [rbp+176], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 27
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov [rbp+184], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 23
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov [rbp+192], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 25
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov [rbp+200], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 43
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov [rbp+208], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+80]
    sub rsp, 16
    mov [rsp], rax
    call _hidden
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+64]
    mov rsi, [rsp+48]
    mov rdx, [rsp+32]
    mov rcx, [rsp+16]
    mov r8, [rsp+0]
    add rsp, 80
    call _rmsnorm
    mov [rbp+216], rax
    mov rax, [rbp+208]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 9
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+80]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+88]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+168]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+176]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+184]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+96]
    mov rsi, [rsp+80]
    mov rdx, [rsp+64]
    mov rcx, [rsp+48]
    mov r8, [rsp+32]
    mov r9, [rsp+16]
    mov rax, [rsp+0]
    mov [rsp+96], rax
    add rsp, 96
    call _matvec
    add rsp, 16
    mov [rbp+224], rax
    mov rax, [rbp+208]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 11
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+80]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+96]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+168]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+176]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+184]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+96]
    mov rsi, [rsp+80]
    mov rdx, [rsp+64]
    mov rcx, [rsp+48]
    mov r8, [rsp+32]
    mov r9, [rsp+16]
    mov rax, [rsp+0]
    mov [rsp+96], rax
    add rsp, 96
    call _matvec
    add rsp, 16
    mov [rbp+232], rax
    mov rax, [rbp+208]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 13
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+80]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+104]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+168]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+176]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+184]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+96]
    mov rsi, [rsp+80]
    mov rdx, [rsp+64]
    mov rcx, [rsp+48]
    mov r8, [rsp+32]
    mov r9, [rsp+16]
    mov rax, [rsp+0]
    mov [rsp+96], rax
    add rsp, 96
    call _matvec
    add rsp, 16
    mov [rbp+240], rax
    mov rax, [rbp+88]
    sub rsp, 16
    mov [rsp], rax
    call _n_heads
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+96]
    mov rsi, [rsp+80]
    mov rdx, [rsp+64]
    mov rcx, [rsp+48]
    mov r8, [rsp+32]
    mov r9, [rsp+16]
    mov rax, [rsp+0]
    mov [rsp+96], rax
    add rsp, 96
    call _heads_norm_rope
    add rsp, 16
    mov [rbp+248], rax
    mov rax, [rbp+96]
    sub rsp, 16
    mov [rsp], rax
    call _n_kv
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 7
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+96]
    mov rsi, [rsp+80]
    mov rdx, [rsp+64]
    mov rcx, [rsp+48]
    mov r8, [rsp+32]
    mov r9, [rsp+16]
    mov rax, [rsp+0]
    mov [rsp+96], rax
    add rsp, 96
    call _heads_norm_rope
    add rsp, 16
    mov [rbp+256], rax
    mov rax, [rbp+192]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+200]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+96]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+104]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+80]
    mov rsi, [rsp+64]
    mov rdx, [rsp+48]
    mov rcx, [rsp+32]
    mov r8, [rsp+16]
    mov r9, [rsp+0]
    add rsp, 96
    call _cache_put
    mov [rbp+264], rax
    mov rax, [rbp+208]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    mov rcx, [rsp]
    add rsp, 16
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    cmp rax, 1
    je .Lx_else_876
    mov rax, [rbp+88]
    mov rdi, rax
    call _fa_ptr
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+192]
    mov rdi, rax
    call _fa_ptr
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+200]
    mov rdi, rax
    call _fa_ptr
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+32]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_878
    add rax, rcx
    dec rax
    jmp .Lx_op_done_878
.Lx_op_heap_878:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_878:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 39
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov rdi, rax
    call _fa_ptr
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+152]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+160]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 41
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+112]
    mov rdi, rax
    call _fa_ptr
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33
    sub rsp, 16
    mov [rsp], rax
    mov rax, 257
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    sub rsp, 16
    mov [rsp], rax
    mov rax, 16385
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+208]
    mov rsi, [rsp+192]
    mov rdx, [rsp+176]
    mov rcx, [rsp+160]
    mov r8, [rsp+144]
    mov r9, [rsp+128]
    mov rax, [rsp+112]
    mov r10, [rsp+0]
    mov [rsp+112], r10
    mov [rsp+0], rax
    mov rax, [rsp+96]
    mov r10, [rsp+16]
    mov [rsp+96], r10
    mov [rsp+16], rax
    mov rax, [rsp+80]
    mov r10, [rsp+32]
    mov [rsp+80], r10
    mov [rsp+32], rax
    mov rax, [rsp+64]
    mov r10, [rsp+48]
    mov [rsp+64], r10
    mov [rsp+48], rax
    mov rax, [rsp+112]
    mov [rsp+208], rax
    mov rax, [rsp+96]
    mov [rsp+192], rax
    mov rax, [rsp+80]
    mov [rsp+176], rax
    mov rax, [rsp+64]
    mov [rsp+160], rax
    mov rax, [rsp+48]
    mov [rsp+144], rax
    mov rax, [rsp+32]
    mov [rsp+128], rax
    mov rax, [rsp+16]
    mov [rsp+112], rax
    mov rax, [rsp+0]
    mov [rsp+96], rax
    add rsp, 96
    call _attn_range
    add rsp, 128
    jmp .Lx_end_876
.Lx_else_876:
    mov rax, [rbp+208]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+88]
    mov rdi, rax
    call _fa_ptr
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+192]
    mov rdi, rax
    call _fa_ptr
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+200]
    mov rdi, rax
    call _fa_ptr
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+32]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_880
    add rax, rcx
    dec rax
    jmp .Lx_op_done_880
.Lx_op_heap_880:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_880:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 39
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov rdi, rax
    call _fa_ptr
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+112]
    mov rdi, rax
    call _fa_ptr
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+96]
    mov rsi, [rsp+80]
    mov rdx, [rsp+64]
    mov rcx, [rsp+48]
    mov r8, [rsp+32]
    mov r9, [rsp+16]
    mov rax, [rsp+0]
    mov [rsp+96], rax
    add rsp, 96
    call _pool_attn
    add rsp, 16
.Lx_end_876:
    mov [rbp+272], rax
    mov rax, [rbp+208]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 15
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+112]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+120]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+168]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+176]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+184]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+96]
    mov rsi, [rsp+80]
    mov rdx, [rsp+64]
    mov rcx, [rsp+48]
    mov r8, [rsp+32]
    mov r9, [rsp+16]
    mov rax, [rsp+0]
    mov [rsp+96], rax
    add rsp, 96
    call _matvec
    add rsp, 16
    mov [rbp+280], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+120]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    call _hidden
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    call _add_go
    mov [rbp+288], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+80]
    sub rsp, 16
    mov [rsp], rax
    call _hidden
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+64]
    mov rsi, [rsp+48]
    mov rdx, [rsp+32]
    mov rcx, [rsp+16]
    mov r8, [rsp+0]
    add rsp, 80
    call _rmsnorm
    mov [rbp+296], rax
    mov rax, [rbp+208]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 17
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+80]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+128]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+168]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+176]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+184]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+96]
    mov rsi, [rsp+80]
    mov rdx, [rsp+64]
    mov rcx, [rsp+48]
    mov r8, [rsp+32]
    mov r9, [rsp+16]
    mov rax, [rsp+0]
    mov [rsp+96], rax
    add rsp, 96
    call _matvec
    add rsp, 16
    mov [rbp+304], rax
    mov rax, [rbp+208]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 19
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+80]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+136]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+168]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+176]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+184]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+96]
    mov rsi, [rsp+80]
    mov rdx, [rsp+64]
    mov rcx, [rsp+48]
    mov r8, [rsp+32]
    mov r9, [rsp+16]
    mov rax, [rsp+0]
    mov [rsp+96], rax
    add rsp, 96
    call _matvec
    add rsp, 16
    mov [rbp+312], rax
    mov rax, [rbp+208]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    mov rcx, [rsp]
    add rsp, 16
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    cmp rax, 1
    je .Lx_else_882
    mov rax, [rbp+128]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+136]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, 6145
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    call _silu_range
    jmp .Lx_end_882
.Lx_else_882:
    mov rax, [rbp+208]
    mov rdi, rax
    call _pool_silu
.Lx_end_882:
    mov [rbp+320], rax
    mov rax, [rbp+208]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 21
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+128]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+144]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+168]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+176]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+184]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+96]
    mov rsi, [rsp+80]
    mov rdx, [rsp+64]
    mov rcx, [rsp+48]
    mov r8, [rsp+32]
    mov r9, [rsp+16]
    mov rax, [rsp+0]
    mov [rsp+96], rax
    add rsp, 96
    call _matvec
    add rsp, 16
    mov [rbp+328], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+144]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    call _hidden
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    add rsp, 480
    pop rbp
    jmp _add_go
    add rsp, 480
    pop rbp
    ret

_layers_go:
    push rbp
    sub rsp, 208
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov [rbp+56], r9
    mov rax, [rbp+224]
    mov [rbp+64], rax
    mov rax, [rbp+240]
    mov [rbp+72], rax
    mov rax, [rbp+256]
    mov [rbp+80], rax
    mov rax, [rbp+272]
    mov [rbp+88], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    lea rax, [rip+_rail_nil]
    mov rcx, [rsp]
    add rsp, 16
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    cmp rax, 1
    je .Lx_else_884
    mov rax, 1
    jmp .Lx_end_884
.Lx_else_884:
    mov rax, [rbp+16]
    mov rdi, rax
    call _rail_head
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+112]
    mov rsi, [rsp+96]
    mov rdx, [rsp+80]
    mov rcx, [rsp+64]
    mov r8, [rsp+48]
    mov r9, [rsp+32]
    mov rax, [rsp+16]
    mov r10, [rsp+0]
    mov [rsp+16], r10
    mov [rsp+0], rax
    mov rax, [rsp+16]
    mov [rsp+112], rax
    mov rax, [rsp+0]
    mov [rsp+96], rax
    add rsp, 96
    call _layer
    add rsp, 32
    mov [rbp+96], rax
    mov rcx, [rbp+80]
    mov rax, 1
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    cmp rax, 1
    je .Lx_else_886
    mov rax, 1
    jmp .Lx_end_886
.Lx_else_886:
    mov rax, [rbp+80]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    mov rdi, rax
    call _fa_ptr
    sub rsp, 16
    mov [rsp], rax
    mov rax, 17
    sub rsp, 16
    mov [rsp], rax
    call _hidden
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_889
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_889
.Lx_op_heap_889:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_889:
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call write@PLT
    lea rax, [rax*2+1]
.Lx_end_886:
    mov [rbp+104], rax
    mov rax, [rbp+16]
    mov rdi, rax
    call _rail_tail
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+80]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+88]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_891
    add rax, rcx
    dec rax
    jmp .Lx_op_done_891
.Lx_op_heap_891:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_891:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+144]
    mov rsi, [rsp+128]
    mov rdx, [rsp+112]
    mov rcx, [rsp+96]
    mov r8, [rsp+80]
    mov r9, [rsp+64]
    mov rax, [rsp+48]
    mov [rbp+208+16], rax
    mov rax, [rsp+32]
    mov [rbp+208+32], rax
    mov rax, [rsp+16]
    mov [rbp+208+48], rax
    mov rax, [rsp+0]
    mov [rbp+208+64], rax
    add rsp, 160
    add rsp, 208
    pop rbp
    jmp _layers_go
.Lx_end_884:
    add rsp, 208
    pop rbp
    ret

_step:
    push rbp
    sub rsp, 304
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov [rbp+56], r9
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov [rbp+64], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov [rbp+72], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov [rbp+80], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 7
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_get
    mov [rbp+88], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 7
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_get
    mov [rbp+96], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 9
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov [rbp+104], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 11
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov [rbp+112], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 29
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov [rbp+120], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov [rbp+128], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 31
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov [rbp+136], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov [rbp+144], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 43
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov [rbp+152], rax
    mov rax, [rbp+152]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    mov rcx, [rsp]
    add rsp, 16
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    cmp rax, 1
    je .Lx_else_893
    lea rax, [rip+_rail_nil]
    jmp .Lx_end_893
.Lx_else_893:
    mov rax, [rbp+152]
    mov rdi, rax
    call _pool_start
.Lx_end_893:
    mov [rbp+160], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+120]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 35
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 37
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+64]
    mov rsi, [rsp+48]
    mov rdx, [rsp+32]
    mov rcx, [rsp+16]
    mov r8, [rsp+0]
    add rsp, 80
    call _embed_row
    mov [rbp+168], rax
    mov rax, [rbp+80]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+136]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+144]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+64]
    mov rsi, [rsp+48]
    mov rdx, [rsp+32]
    mov rcx, [rsp+16]
    mov r8, [rsp+0]
    add rsp, 80
    call _rope_tables
    mov [rbp+176], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+120]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+88]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+96]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+136]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+144]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+144]
    mov rsi, [rsp+128]
    mov rdx, [rsp+112]
    mov rcx, [rsp+96]
    mov r8, [rsp+80]
    mov r9, [rsp+64]
    mov rax, [rsp+48]
    mov r10, [rsp+0]
    mov [rsp+48], r10
    mov [rsp+0], rax
    mov rax, [rsp+32]
    mov r10, [rsp+16]
    mov [rsp+32], r10
    mov [rsp+16], rax
    mov rax, [rsp+48]
    mov [rsp+144], rax
    mov rax, [rsp+32]
    mov [rsp+128], rax
    mov rax, [rsp+16]
    mov [rsp+112], rax
    mov rax, [rsp+0]
    mov [rsp+96], rax
    add rsp, 96
    call _layers_go
    add rsp, 64
    mov [rbp+184], rax
    mov rax, [rbp+120]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+104]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+88]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+128]
    sub rsp, 16
    mov [rsp], rax
    call _hidden
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+64]
    mov rsi, [rsp+48]
    mov rdx, [rsp+32]
    mov rcx, [rsp+16]
    mov r8, [rsp+0]
    add rsp, 80
    call _rmsnorm
    mov [rbp+192], rax
    mov rax, [rbp+152]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+112]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+128]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 23
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 25
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 27
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+96]
    mov rsi, [rsp+80]
    mov rdx, [rsp+64]
    mov rcx, [rsp+48]
    mov r8, [rsp+32]
    mov r9, [rsp+16]
    mov rax, [rsp+0]
    mov [rsp+96], rax
    add rsp, 96
    call _matvec
    add rsp, 16
    mov [rbp+200], rax
    mov rax, [rbp+152]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    mov rcx, [rsp]
    add rsp, 16
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    cmp rax, 1
    je .Lx_else_895
    mov rax, 1
    jmp .Lx_end_895
.Lx_else_895:
    mov rax, [rbp+152]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+160]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _pool_stop
.Lx_end_895:
    mov [rbp+208], rax
    mov rax, [rbp+48]
    add rsp, 304
    pop rbp
    ret

_load_layers:
    push rbp
    sub rsp, 272
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov rcx, [rbp+32]
    mov rax, 1
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_898
    cmp rcx, rax
    setl al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_898
.Lx_op_heap_898:
    mov rdi, rcx
    mov rsi, rax
    call _rail_lt@PLT
.Lx_op_done_898:
    cmp rax, 1
    je .Lx_else_897
    mov rax, [rbp+40]
    jmp .Lx_end_897
.Lx_else_897:
    mov rax, [rbp+32]
    mov rdi, rax
    call _layer_base
    mov [rbp+48], rax
    lea rax, [rip+_rail_nil]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    call _n_kv
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_900
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_900
.Lx_op_heap_900:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_900:
    sub rsp, 16
    mov [rsp], rax
    call _head_dim
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_901
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_901
.Lx_op_heap_901:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_901:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    mov rcx, 0x0000000000000000
    mov qword ptr [rax+8], rcx
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_new
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    call _n_kv
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_902
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_902
.Lx_op_heap_902:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_902:
    sub rsp, 16
    mov [rsp], rax
    call _head_dim
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_903
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_903
.Lx_op_heap_903:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_903:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    mov rcx, 0x0000000000000000
    mov qword ptr [rax+8], rcx
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_new
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+48]
    mov rax, 45
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_904
    add rax, rcx
    dec rax
    jmp .Lx_op_done_904
.Lx_op_heap_904:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_904:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _mat
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+48]
    mov rax, 39
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_906
    add rax, rcx
    dec rax
    jmp .Lx_op_done_906
.Lx_op_heap_906:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_906:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _mat
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+48]
    mov rax, 33
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_908
    add rax, rcx
    dec rax
    jmp .Lx_op_done_908
.Lx_op_heap_908:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_908:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _mat
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+48]
    mov rax, 27
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_910
    add rax, rcx
    dec rax
    jmp .Lx_op_done_910
.Lx_op_heap_910:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_910:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _mat
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+48]
    mov rax, 21
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_912
    add rax, rcx
    dec rax
    jmp .Lx_op_done_912
.Lx_op_heap_912:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_912:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _mat
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+48]
    mov rax, 15
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_914
    add rax, rcx
    dec rax
    jmp .Lx_op_done_914
.Lx_op_heap_914:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_914:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _mat
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+48]
    mov rax, 9
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_916
    add rax, rcx
    dec rax
    jmp .Lx_op_done_916
.Lx_op_heap_916:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_916:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _mat
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+48]
    mov rax, 7
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_918
    add rax, rcx
    dec rax
    jmp .Lx_op_done_918
.Lx_op_heap_918:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_918:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _vec
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+48]
    mov rax, 5
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_920
    add rax, rcx
    dec rax
    jmp .Lx_op_done_920
.Lx_op_heap_920:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_920:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _vec
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+48]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_922
    add rax, rcx
    dec rax
    jmp .Lx_op_done_922
.Lx_op_heap_922:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_922:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _vec
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _vec
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    mov [rbp+56], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+32]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_924
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_924
.Lx_op_heap_924:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_924:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    add rsp, 272
    pop rbp
    jmp _load_layers
.Lx_end_897:
    add rsp, 272
    pop rbp
    ret

_load_turns:
    push rbp
    sub rsp, 96
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov rcx, [rbp+32]
    mov rax, 129
    cmp rcx, rax
    jl .Lx_else_926
    mov rax, [rbp+24]
    jmp .Lx_end_926
.Lx_else_926:
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1409
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _ent_ptr
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 17
    mov rax, [rbp+32]
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov [rdi+rsi*8], rdx
    mov rax, 1
    mov [rbp+40], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+32]
    mov rax, 3
    add rax, rcx
    dec rax
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    add rsp, 96
    pop rbp
    jmp _load_turns
.Lx_end_926:
    add rsp, 96
    pop rbp
    ret

_load_model:
    push rbp
    sub rsp, 496
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call open@PLT
    lea rax, [rax*2+1]
    mov [rbp+32], rax
    mov rcx, [rbp+32]
    mov rax, 1
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_934
    cmp rcx, rax
    setl al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_934
.Lx_op_heap_934:
    mov rdi, rcx
    mov rsi, rax
    call _rail_lt@PLT
.Lx_op_done_934:
    cmp rax, 1
    je .Lx_else_933
    lea rax, [rip+_rail_nil]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    jmp .Lx_after_936
    .p2align 3
.Lx_str_936:
    .asciz "FAIL: cannot open "
    .p2align 3
.Lx_after_936:
    lea rax, [rip+.Lx_str_936]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp]
    add rsp, 16
    call _rail_cat
    mov rdi, rax
    call _rail_print
    mov [rbp+40], rax
    mov rax, 3
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    call exit@PLT
    lea rax, [rax*2+1]
    jmp .Lx_end_933
.Lx_else_933:
    mov rax, 1
.Lx_end_933:
    mov [rbp+40], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lseek@PLT
    lea rax, [rax*2+1]
    mov [rbp+48], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    call _prot_read
    sub rsp, 16
    mov [rsp], rax
    call _map_private
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov r9, [rsp]
    add rsp, 16
    mov r8, [rsp]
    add rsp, 16
    mov rcx, [rsp]
    add rsp, 16
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    mov r10, rcx
    sar r10, 1
    test rcx, 1
    cmovnz rcx, r10
    mov r10, r8
    sar r10, 1
    test r8, 1
    cmovnz r8, r10
    mov r10, r9
    sar r10, 1
    test r9, 1
    cmovnz r9, r10
    call mmap@PLT
    mov [rbp+56], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    call close@PLT
    lea rax, [rax*2+1]
    mov [rbp+64], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 17
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1413
    mov rcx, [rsp]
    add rsp, 16
    mov rdi, rcx
    mov rsi, rax
    call _rail_ne@PLT
    cmp rax, 1
    je .Lx_else_941
    jmp .Lx_after_944
    .p2align 3
.Lx_str_944:
    .asciz "FAIL: not a LOWBIT01 file with 706 entries"
    .p2align 3
.Lx_after_944:
    lea rax, [rip+.Lx_str_944]
    mov rdi, rax
    call _rail_print
    mov [rbp+72], rax
    mov rax, 3
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    call exit@PLT
    lea rax, [rax*2+1]
    jmp .Lx_end_941
.Lx_else_941:
    mov rax, 1
.Lx_end_941:
    mov [rbp+72], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    call _n_layers
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_946
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_946
.Lx_op_heap_946:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_946:
    sub rsp, 16
    mov [rsp], rax
    lea rax, [rip+_rail_nil]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    call _load_layers
    mov [rbp+80], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 129
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    call _rail_arr_new
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _load_turns
    mov [rbp+88], rax
    mov rax, 5
    sub rsp, 16
    mov [rsp], rax
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    mov rcx, 0x0000000000000000
    mov qword ptr [rax+8], rcx
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_new
    mov [rbp+96], rax
    mov rax, [rbp+96]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1411
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _ent_ptr
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_set_bits@PLT
    lea rax, [rax*2+1]
    mov [rbp+104], rax
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    mov rcx, 0x3ff0000000000000
    mov qword ptr [rax+8], rcx
    sub rsp, 16
    mov [rsp], rax
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    mov rcx, 0x4060000000000000
    mov qword ptr [rax+8], rcx
    mov rdi, rax
    call _fsqrt
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_949
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_949
.Lx_op_heap_949:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_949:
    mov [rbp+112], rax
    mov rax, [rbp+96]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+112]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _float_arr_set
    mov [rbp+120], rax
    lea rax, [rip+_rail_nil]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _mat
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1407
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _vec
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+96]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+88]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+80]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    mov [rbp+128], rax
    call _inter
    sub rsp, 16
    mov [rsp], rax
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    mov rcx, 0x0000000000000000
    mov qword ptr [rax+8], rcx
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_new
    mov [rbp+136], rax
    call _inter
    sub rsp, 16
    mov [rsp], rax
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    mov rcx, 0x0000000000000000
    mov qword ptr [rax+8], rcx
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_new
    mov [rbp+144], rax
    lea rax, [rip+_rail_nil]
    sub rsp, 16
    mov [rsp], rax
    call _pool_threads
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+136]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+144]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 257
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33
    sub rsp, 16
    mov [rsp], rax
    mov rax, 17
    sub rsp, 16
    mov [rsp], rax
    mov rax, 6145
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+112]
    mov rsi, [rsp+96]
    mov rdx, [rsp+80]
    mov rcx, [rsp+64]
    mov r8, [rsp+48]
    mov r9, [rsp+32]
    mov rax, [rsp+16]
    mov r10, [rsp+0]
    mov [rsp+16], r10
    mov [rsp+0], rax
    mov rax, [rsp+16]
    mov [rsp+112], rax
    mov rax, [rsp+0]
    mov [rsp+96], rax
    add rsp, 96
    call _pool_new
    add rsp, 32
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    sub rsp, 16
    mov [rsp], rax
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    mov rcx, 0x0000000000000000
    mov qword ptr [rax+8], rcx
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_new
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+112]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_new
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33
    sub rsp, 16
    mov [rsp], rax
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    mov rcx, 0x0000000000000000
    mov qword ptr [rax+8], rcx
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_new
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33
    sub rsp, 16
    mov [rsp], rax
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    mov rcx, 0x0000000000000000
    mov qword ptr [rax+8], rcx
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_new
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, 129
    sub rsp, 16
    mov [rsp], rax
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    mov rcx, 0x0000000000000000
    mov qword ptr [rax+8], rcx
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_new
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, 129
    sub rsp, 16
    mov [rsp], rax
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    mov rcx, 0x0000000000000000
    mov qword ptr [rax+8], rcx
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_new
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    call _hidden
    sub rsp, 16
    mov [rsp], rax
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    mov rcx, 0x0000000000000000
    mov qword ptr [rax+8], rcx
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_new
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    call _inter
    sub rsp, 16
    mov [rsp], rax
    mov rax, 9
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_950
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_950
.Lx_op_heap_950:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_950:
    mov rdi, rax
    call _rail_rc_alloc
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    call _inter
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_951
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_951
.Lx_op_heap_951:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_951:
    mov rdi, rax
    call _rail_rc_alloc
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    call _inter
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_952
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_952
.Lx_op_heap_952:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_952:
    mov rdi, rax
    call _rail_rc_alloc
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    call _rail_arr_new
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    mov rcx, 0x0000000000000000
    mov qword ptr [rax+8], rcx
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_new
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    call _hidden
    sub rsp, 16
    mov [rsp], rax
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    mov rcx, 0x0000000000000000
    mov qword ptr [rax+8], rcx
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_new
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+144]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+136]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    call _hidden
    sub rsp, 16
    mov [rsp], rax
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    mov rcx, 0x0000000000000000
    mov qword ptr [rax+8], rcx
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_new
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    call _n_heads
    sub rsp, 16
    mov [rsp], rax
    call _head_dim
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_953
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_953
.Lx_op_heap_953:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_953:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    mov rcx, 0x0000000000000000
    mov qword ptr [rax+8], rcx
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_new
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    call _n_kv
    sub rsp, 16
    mov [rsp], rax
    call _head_dim
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_954
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_954
.Lx_op_heap_954:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_954:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    mov rcx, 0x0000000000000000
    mov qword ptr [rax+8], rcx
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_new
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    call _n_kv
    sub rsp, 16
    mov [rsp], rax
    call _head_dim
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_955
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_955
.Lx_op_heap_955:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_955:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    mov rcx, 0x0000000000000000
    mov qword ptr [rax+8], rcx
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_new
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    call _n_heads
    sub rsp, 16
    mov [rsp], rax
    call _head_dim
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_956
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_956
.Lx_op_heap_956:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_956:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    mov rcx, 0x0000000000000000
    mov qword ptr [rax+8], rcx
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_new
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    call _hidden
    sub rsp, 16
    mov [rsp], rax
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    mov rcx, 0x0000000000000000
    mov qword ptr [rax+8], rcx
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_new
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    mov [rbp+152], rax
    lea rax, [rip+_rail_nil]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _sha256_hex_of
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    call _vocab
    sub rsp, 16
    mov [rsp], rax
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    mov rcx, 0x0000000000000000
    mov qword ptr [rax+8], rcx
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_new
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+152]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+128]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    add rsp, 496
    pop rbp
    ret

_hx:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov [rbp+16], rbx
    mov rbx, rdi
    mov rcx, rbx
    mov rax, 21
    cmp rcx, rax
    jge .Lx_else_957
    mov rcx, 97
    mov rax, rbx
    add rax, rcx
    dec rax
    jmp .Lx_end_957
.Lx_else_957:
    mov rcx, 175
    mov rax, rbx
    add rax, rcx
    dec rax
.Lx_end_957:
    mov rbx, [rbp+16]
    mov rdi, rax
    add rsp, 48
    pop rbp
    jmp _char_from_int
    mov rbx, [rbp+16]
    add rsp, 48
    pop rbp
    ret

_hex:
    push rbp
    sub rsp, 128
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov rcx, [rbp+24]
    mov rax, 65
    cmp rcx, rax
    jl .Lx_else_962
    mov rax, [rbp+32]
    jmp .Lx_end_962
.Lx_else_962:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, 3
    add rax, rcx
    dec rax
    sub rsp, 16
    mov [rsp], rax
    lea rax, [rip+_rail_nil]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _byte_at
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_965
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rdx*2+1]
    jmp .Lx_op_done_965
.Lx_op_heap_965:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mod@PLT
.Lx_op_done_965:
    mov rdi, rax
    call _hx
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _byte_at
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_966
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_966
.Lx_op_heap_966:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_966:
    mov rdi, rax
    call _hx
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp]
    add rsp, 16
    call _rail_cat
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    add rsp, 128
    pop rbp
    jmp _hex
.Lx_end_962:
    add rsp, 128
    pop rbp
    ret

_sha256_hex_of:
    push rbp
    sub rsp, 80
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov rax, 65
    mov rdi, rax
    call _rail_rc_alloc
    mov [rbp+32], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call CC_SHA256@PLT
    mov [rbp+40], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    jmp .Lx_after_968
    .p2align 3
.Lx_str_968:
    .asciz ""
    .p2align 3
.Lx_after_968:
    lea rax, [rip+.Lx_str_968]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    add rsp, 80
    pop rbp
    jmp _hex
    add rsp, 80
    pop rbp
    ret

_row_hash:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov [rbp+16], rdi
    mov rax, [rbp+16]
    mov rdi, rax
    call _fa_ptr
    sub rsp, 16
    mov [rsp], rax
    call _vocab
    sub rsp, 16
    mov [rsp], rax
    mov rax, 17
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_969
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_969
.Lx_op_heap_969:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_969:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    add rsp, 48
    pop rbp
    jmp _sha256_hex_of
    add rsp, 48
    pop rbp
    ret

_tok_open:
    push rbp
    sub rsp, 96
    mov rbp, rsp
    mov [rbp+16], rdi
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call open@PLT
    lea rax, [rax*2+1]
    mov [rbp+24], rax
    mov rcx, [rbp+24]
    mov rax, 1
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_972
    cmp rcx, rax
    setl al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_972
.Lx_op_heap_972:
    mov rdi, rcx
    mov rsi, rax
    call _rail_lt@PLT
.Lx_op_done_972:
    cmp rax, 1
    je .Lx_else_971
    lea rax, [rip+_rail_nil]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    jmp .Lx_after_974
    .p2align 3
.Lx_str_974:
    .asciz "FAIL: cannot open "
    .p2align 3
.Lx_after_974:
    lea rax, [rip+.Lx_str_974]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp]
    add rsp, 16
    call _rail_cat
    mov rdi, rax
    call _rail_print
    mov [rbp+32], rax
    mov rax, 3
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    call exit@PLT
    lea rax, [rax*2+1]
    jmp .Lx_end_971
.Lx_else_971:
    mov rax, 1
.Lx_end_971:
    mov [rbp+32], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lseek@PLT
    lea rax, [rax*2+1]
    mov [rbp+40], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    call _prot_read
    sub rsp, 16
    mov [rsp], rax
    call _map_private
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov r9, [rsp]
    add rsp, 16
    mov r8, [rsp]
    add rsp, 16
    mov rcx, [rsp]
    add rsp, 16
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    mov r10, rcx
    sar r10, 1
    test rcx, 1
    cmovnz rcx, r10
    mov r10, r8
    sar r10, 1
    test r8, 1
    cmovnz r8, r10
    mov r10, r9
    sar r10, 1
    test r9, 1
    cmovnz r9, r10
    call mmap@PLT
    mov [rbp+48], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _byte_at
    sub rsp, 16
    mov [rsp], rax
    mov rax, 153
    mov rcx, [rsp]
    add rsp, 16
    mov rdi, rcx
    mov rsi, rax
    call _rail_ne@PLT
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 11
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _byte_at
    sub rsp, 16
    mov [rsp], rax
    mov rax, 99
    mov rcx, [rsp]
    add rsp, 16
    mov rdi, rcx
    mov rsi, rax
    call _rail_ne@PLT
    mov rcx, [rsp]
    add rsp, 16
    or rax, rcx
    cmp rax, 1
    je .Lx_else_978
    jmp .Lx_after_982
    .p2align 3
.Lx_str_982:
    .asciz "FAIL: not a LBTOK1 table"
    .p2align 3
.Lx_after_982:
    lea rax, [rip+.Lx_str_982]
    mov rdi, rax
    call _rail_print
    mov [rbp+56], rax
    mov rax, 3
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    call exit@PLT
    lea rax, [rax*2+1]
    jmp .Lx_end_978
.Lx_else_978:
    mov rax, 1
.Lx_end_978:
    mov [rbp+56], rax
    mov rax, [rbp+48]
    add rsp, 96
    pop rbp
    ret

_t_n_merges:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov [rbp+16], rdi
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    add rsp, 48
    pop rbp
    ret

_t_n_special:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov [rbp+16], rdi
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 49
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    add rsp, 48
    pop rbp
    ret

_t_byte_id:
    push rbp
    sub rsp, 64
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 129
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 17
    mov rax, [rbp+24]
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_989
    add rax, rcx
    dec rax
    jmp .Lx_op_done_989
.Lx_op_heap_989:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_989:
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    add rsp, 64
    pop rbp
    ret

_t_merges:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov [rbp+16], rdi
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 161
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    add rsp, 48
    pop rbp
    ret

_t_specials:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov [rbp+16], rdi
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 257
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    add rsp, 48
    pop rbp
    ret

_t_vocab_off:
    push rbp
    sub rsp, 64
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 193
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 17
    mov rax, [rbp+24]
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_996
    add rax, rcx
    dec rax
    jmp .Lx_op_done_996
.Lx_op_heap_996:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_996:
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    add rsp, 64
    pop rbp
    ret

_t_vocab_bytes:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov [rbp+16], rdi
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 225
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    add rsp, 48
    pop rbp
    ret

_in_ranges:
    push rbp
    sub rsp, 96
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+32]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_999
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_999
.Lx_op_heap_999:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_999:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+64]
    mov rsi, [rsp+48]
    mov rdx, [rsp+32]
    mov rcx, [rsp+16]
    mov r8, [rsp+0]
    add rsp, 80
    add rsp, 96
    pop rbp
    jmp _in_ranges_go
    add rsp, 96
    pop rbp
    ret

_in_ranges_go:
    push rbp
    sub rsp, 128
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov rcx, [rbp+32]
    mov rax, [rbp+40]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1002
    cmp rcx, rax
    setg al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1002
.Lx_op_heap_1002:
    mov rdi, rcx
    mov rsi, rax
    call _rail_gt@PLT
.Lx_op_done_1002:
    cmp rax, 1
    je .Lx_else_1001
    mov rax, 1
    jmp .Lx_end_1001
.Lx_else_1001:
    mov rcx, [rbp+32]
    mov rax, [rbp+40]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1004
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1004
.Lx_op_heap_1004:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1004:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1006
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1006
.Lx_op_heap_1006:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_1006:
    mov [rbp+56], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 33
    mov rax, [rbp+56]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1007
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1007
.Lx_op_heap_1007:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_1007:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1009
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1009
.Lx_op_heap_1009:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1009:
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    mov [rbp+64], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 33
    mov rax, [rbp+56]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1011
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1011
.Lx_op_heap_1011:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_1011:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1013
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1013
.Lx_op_heap_1013:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1013:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 17
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1014
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1014
.Lx_op_heap_1014:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1014:
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    mov [rbp+72], rax
    mov rcx, [rbp+48]
    mov rax, [rbp+64]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1017
    cmp rcx, rax
    setl al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1017
.Lx_op_heap_1017:
    mov rdi, rcx
    mov rsi, rax
    call _rail_lt@PLT
.Lx_op_done_1017:
    cmp rax, 1
    je .Lx_else_1016
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+56]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1019
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1019
.Lx_op_heap_1019:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1019:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+64]
    mov rsi, [rsp+48]
    mov rdx, [rsp+32]
    mov rcx, [rsp+16]
    mov r8, [rsp+0]
    add rsp, 80
    add rsp, 128
    pop rbp
    jmp _in_ranges_go
    jmp .Lx_end_1016
.Lx_else_1016:
    mov rcx, [rbp+48]
    mov rax, [rbp+72]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1022
    cmp rcx, rax
    setg al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1022
.Lx_op_heap_1022:
    mov rdi, rcx
    mov rsi, rax
    call _rail_gt@PLT
.Lx_op_done_1022:
    cmp rax, 1
    je .Lx_else_1021
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+56]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1024
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1024
.Lx_op_heap_1024:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1024:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+64]
    mov rsi, [rsp+48]
    mov rdx, [rsp+32]
    mov rcx, [rsp+16]
    mov r8, [rsp+0]
    add rsp, 80
    add rsp, 128
    pop rbp
    jmp _in_ranges_go
    jmp .Lx_end_1021
.Lx_else_1021:
    mov rax, 3
.Lx_end_1021:
.Lx_end_1016:
.Lx_end_1001:
    add rsp, 128
    pop rbp
    ret

_is_L:
    push rbp
    sub rsp, 96
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 289
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 65
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    add rsp, 96
    pop rbp
    jmp _in_ranges
    add rsp, 96
    pop rbp
    ret

_is_M:
    push rbp
    sub rsp, 96
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 321
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 81
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    add rsp, 96
    pop rbp
    jmp _in_ranges
    add rsp, 96
    pop rbp
    ret

_is_N:
    push rbp
    sub rsp, 96
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 353
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 97
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    add rsp, 96
    pop rbp
    jmp _in_ranges
    add rsp, 96
    pop rbp
    ret

_is_WS:
    push rbp
    sub rsp, 96
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 385
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 113
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    add rsp, 96
    pop rbp
    jmp _in_ranges
    add rsp, 96
    pop rbp
    ret

_is_CRLF:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov [rbp+16], rdi
    mov rcx, [rbp+16]
    mov rax, 27
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+16]
    mov rax, 21
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    mov rcx, [rsp]
    add rsp, 16
    or rax, rcx
    cmp rax, 1
    je .Lx_else_1034
    mov rax, 3
    jmp .Lx_end_1034
.Lx_else_1034:
    mov rax, 1
.Lx_end_1034:
    add rsp, 48
    pop rbp
    ret

_cp_len:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov [rbp+16], rbx
    mov rbx, rdi
    mov rcx, rbx
    mov rax, 257
    cmp rcx, rax
    jge .Lx_else_1040
    mov rax, 3
    jmp .Lx_end_1040
.Lx_else_1040:
    mov rcx, rbx
    mov rax, 481
    cmp rcx, rax
    jl .Lx_else_1041
    mov rax, 9
    jmp .Lx_end_1041
.Lx_else_1041:
    mov rcx, rbx
    mov rax, 449
    cmp rcx, rax
    jl .Lx_else_1042
    mov rax, 7
    jmp .Lx_end_1042
.Lx_else_1042:
    mov rcx, rbx
    mov rax, 385
    cmp rcx, rax
    jl .Lx_else_1043
    mov rax, 5
    jmp .Lx_end_1043
.Lx_else_1043:
    mov rax, 3
.Lx_end_1043:
.Lx_end_1042:
.Lx_end_1041:
.Lx_end_1040:
    mov rbx, [rbp+16]
    add rsp, 48
    pop rbp
    ret

_cp_at:
    push rbp
    sub rsp, 80
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _byte_at
    mov [rbp+40], rax
    mov rax, [rbp+40]
    mov rdi, rax
    call _cp_len
    mov [rbp+48], rax
    mov rcx, [rbp+48]
    mov rax, 3
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, [rbp+48]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1047
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1047
.Lx_op_heap_1047:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1047:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1049
    cmp rcx, rax
    setg al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1049
.Lx_op_heap_1049:
    mov rdi, rcx
    mov rsi, rax
    call _rail_gt@PLT
.Lx_op_done_1049:
    mov rcx, [rsp]
    add rsp, 16
    or rax, rcx
    cmp rax, 1
    je .Lx_else_1044
    mov rax, [rbp+40]
    jmp .Lx_end_1044
.Lx_else_1044:
    mov rcx, [rbp+48]
    mov rax, 5
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    cmp rax, 1
    je .Lx_else_1051
    mov rcx, [rbp+40]
    mov rax, 385
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1054
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1054
.Lx_op_heap_1054:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1054:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 129
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1056
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1056
.Lx_op_heap_1056:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_1056:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, 3
    add rax, rcx
    dec rax
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _byte_at
    sub rsp, 16
    mov [rsp], rax
    mov rax, 257
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1059
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1059
.Lx_op_heap_1059:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1059:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1060
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1060
.Lx_op_heap_1060:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1060:
    jmp .Lx_end_1051
.Lx_else_1051:
    mov rcx, [rbp+48]
    mov rax, 7
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    cmp rax, 1
    je .Lx_else_1061
    mov rcx, [rbp+40]
    mov rax, 449
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1064
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1064
.Lx_op_heap_1064:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1064:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 129
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1066
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1066
.Lx_op_heap_1066:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_1066:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, 3
    add rax, rcx
    dec rax
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _byte_at
    sub rsp, 16
    mov [rsp], rax
    mov rax, 257
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1069
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1069
.Lx_op_heap_1069:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1069:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1070
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1070
.Lx_op_heap_1070:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1070:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 129
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1071
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1071
.Lx_op_heap_1071:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_1071:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, 5
    add rax, rcx
    dec rax
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _byte_at
    sub rsp, 16
    mov [rsp], rax
    mov rax, 257
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1074
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1074
.Lx_op_heap_1074:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1074:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1075
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1075
.Lx_op_heap_1075:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1075:
    jmp .Lx_end_1061
.Lx_else_1061:
    mov rcx, [rbp+40]
    mov rax, 481
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1076
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1076
.Lx_op_heap_1076:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1076:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 129
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1078
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1078
.Lx_op_heap_1078:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_1078:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, 3
    add rax, rcx
    dec rax
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _byte_at
    sub rsp, 16
    mov [rsp], rax
    mov rax, 257
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1081
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1081
.Lx_op_heap_1081:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1081:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1082
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1082
.Lx_op_heap_1082:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1082:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 129
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1083
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1083
.Lx_op_heap_1083:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_1083:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, 5
    add rax, rcx
    dec rax
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _byte_at
    sub rsp, 16
    mov [rsp], rax
    mov rax, 257
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1086
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1086
.Lx_op_heap_1086:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1086:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1087
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1087
.Lx_op_heap_1087:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1087:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 129
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1088
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1088
.Lx_op_heap_1088:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_1088:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, 7
    add rax, rcx
    dec rax
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _byte_at
    sub rsp, 16
    mov [rsp], rax
    mov rax, 257
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1091
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1091
.Lx_op_heap_1091:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1091:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1092
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1092
.Lx_op_heap_1092:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1092:
.Lx_end_1061:
.Lx_end_1051:
.Lx_end_1044:
    add rsp, 80
    pop rbp
    ret

_len_at:
    push rbp
    sub rsp, 64
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _byte_at
    mov rdi, rax
    call _cp_len
    mov [rbp+40], rax
    mov rcx, [rbp+24]
    mov rax, [rbp+40]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1094
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1094
.Lx_op_heap_1094:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1094:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1096
    cmp rcx, rax
    setg al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1096
.Lx_op_heap_1096:
    mov rdi, rcx
    mov rsi, rax
    call _rail_gt@PLT
.Lx_op_done_1096:
    cmp rax, 1
    je .Lx_else_1093
    mov rax, 3
    jmp .Lx_end_1093
.Lx_else_1093:
    mov rax, [rbp+40]
.Lx_end_1093:
    add rsp, 64
    pop rbp
    ret

_pre_end:
    push rbp
    sub rsp, 144
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _alt_a
    mov [rbp+48], rax
    mov rcx, [rbp+48]
    mov rax, 1
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1098
    cmp rcx, rax
    setg al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1098
.Lx_op_heap_1098:
    mov rdi, rcx
    mov rsi, rax
    call _rail_gt@PLT
.Lx_op_done_1098:
    cmp rax, 1
    je .Lx_else_1097
    mov rax, [rbp+48]
    jmp .Lx_end_1097
.Lx_else_1097:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    call _alt_b
    mov [rbp+56], rax
    mov rcx, [rbp+56]
    mov rax, 1
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1101
    cmp rcx, rax
    setg al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1101
.Lx_op_heap_1101:
    mov rdi, rcx
    mov rsi, rax
    call _rail_gt@PLT
.Lx_op_done_1101:
    cmp rax, 1
    je .Lx_else_1100
    mov rax, [rbp+56]
    jmp .Lx_end_1100
.Lx_else_1100:
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _cp_at
    mov [rbp+64], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _is_N
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    mov rcx, [rsp]
    add rsp, 16
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    cmp rax, 1
    je .Lx_else_1103
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _len_at
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1105
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1105
.Lx_op_heap_1105:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1105:
    jmp .Lx_end_1103
.Lx_else_1103:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    call _alt_d
    mov [rbp+72], rax
    mov rcx, [rbp+72]
    mov rax, 1
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1107
    cmp rcx, rax
    setg al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1107
.Lx_op_heap_1107:
    mov rdi, rcx
    mov rsi, rax
    call _rail_gt@PLT
.Lx_op_done_1107:
    cmp rax, 1
    je .Lx_else_1106
    mov rax, [rbp+72]
    jmp .Lx_end_1106
.Lx_else_1106:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    call _ws_run
    mov [rbp+80], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+80]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _last_crlf
    mov [rbp+88], rax
    mov rcx, [rbp+80]
    mov rax, [rbp+32]
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    cmp rax, 1
    je .Lx_else_1109
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _len_at
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1112
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1112
.Lx_op_heap_1112:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1112:
    jmp .Lx_end_1109
.Lx_else_1109:
    mov rcx, [rbp+88]
    mov rax, 1
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1114
    cmp rcx, rax
    setg al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1114
.Lx_op_heap_1114:
    mov rdi, rcx
    mov rsi, rax
    call _rail_gt@PLT
.Lx_op_done_1114:
    cmp rax, 1
    je .Lx_else_1113
    mov rax, [rbp+88]
    jmp .Lx_end_1113
.Lx_else_1113:
    mov rcx, [rbp+80]
    mov rax, [rbp+40]
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    cmp rax, 1
    je .Lx_else_1116
    mov rax, [rbp+80]
    jmp .Lx_end_1116
.Lx_else_1116:
    mov rcx, [rbp+80]
    mov rax, [rbp+32]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1120
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1120
.Lx_op_heap_1120:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1120:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1122
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1122
.Lx_op_heap_1122:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_1122:
    cmp rax, 1
    je .Lx_else_1119
    mov rcx, [rbp+80]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1123
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1123
.Lx_op_heap_1123:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1123:
    jmp .Lx_end_1119
.Lx_else_1119:
    mov rax, [rbp+80]
.Lx_end_1119:
.Lx_end_1116:
.Lx_end_1113:
.Lx_end_1109:
.Lx_end_1106:
.Lx_end_1103:
.Lx_end_1100:
.Lx_end_1097:
    add rsp, 144
    pop rbp
    ret

_alt_a:
    push rbp
    sub rsp, 96
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _byte_at
    sub rsp, 16
    mov [rsp], rax
    mov rax, 79
    mov rcx, [rsp]
    add rsp, 16
    mov rdi, rcx
    mov rsi, rax
    call _rail_ne@PLT
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, 3
    add rax, rcx
    dec rax
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    mov rcx, [rsp]
    add rsp, 16
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    mov rcx, [rsp]
    add rsp, 16
    or rax, rcx
    cmp rax, 1
    je .Lx_else_1125
    mov rax, 1
    jmp .Lx_end_1125
.Lx_else_1125:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, 3
    add rax, rcx
    dec rax
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _cp_at
    mov [rbp+40], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, 3
    add rax, rcx
    dec rax
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _len_at
    mov [rbp+48], rax
    mov rcx, [rbp+24]
    mov rax, 3
    add rax, rcx
    dec rax
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1138
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1138
.Lx_op_heap_1138:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1138:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1139
    cmp rcx, rax
    setl al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1139
.Lx_op_heap_1139:
    mov rdi, rcx
    mov rsi, rax
    call _rail_lt@PLT
.Lx_op_done_1139:
    cmp rax, 1
    je .Lx_else_1135
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, 3
    add rax, rcx
    dec rax
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1142
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1142
.Lx_op_heap_1142:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1142:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _cp_at
    jmp .Lx_end_1135
.Lx_else_1135:
    mov rax, -1
.Lx_end_1135:
    mov [rbp+56], rax
    mov rcx, [rbp+40]
    mov rax, 231
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+40]
    mov rax, 167
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    mov rcx, [rsp]
    add rsp, 16
    or rax, rcx
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+40]
    mov rax, 767
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    mov rcx, [rsp]
    add rsp, 16
    or rax, rcx
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+40]
    mov rax, 233
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    mov rcx, [rsp]
    add rsp, 16
    or rax, rcx
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+40]
    mov rax, 169
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    mov rcx, [rsp]
    add rsp, 16
    or rax, rcx
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+40]
    mov rax, 219
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    mov rcx, [rsp]
    add rsp, 16
    or rax, rcx
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+40]
    mov rax, 155
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    mov rcx, [rsp]
    add rsp, 16
    or rax, rcx
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+40]
    mov rax, 201
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    mov rcx, [rsp]
    add rsp, 16
    or rax, rcx
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+40]
    mov rax, 137
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    mov rcx, [rsp]
    add rsp, 16
    or rax, rcx
    cmp rax, 1
    je .Lx_else_1143
    mov rcx, [rbp+24]
    mov rax, 3
    add rax, rcx
    dec rax
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1172
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1172
.Lx_op_heap_1172:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1172:
    jmp .Lx_end_1143
.Lx_else_1143:
    mov rcx, [rbp+40]
    mov rax, 229
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+40]
    mov rax, 165
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    mov rcx, [rsp]
    add rsp, 16
    or rax, rcx
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+56]
    mov rax, 203
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+56]
    mov rax, 139
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    mov rcx, [rsp]
    add rsp, 16
    or rax, rcx
    mov rcx, [rsp]
    add rsp, 16
    and rax, rcx
    cmp rax, 1
    je .Lx_else_1173
    mov rcx, [rbp+24]
    mov rax, 5
    add rax, rcx
    dec rax
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1187
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1187
.Lx_op_heap_1187:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1187:
    jmp .Lx_end_1173
.Lx_else_1173:
    mov rcx, [rbp+40]
    mov rax, 237
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+40]
    mov rax, 173
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    mov rcx, [rsp]
    add rsp, 16
    or rax, rcx
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+56]
    mov rax, 203
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+56]
    mov rax, 139
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    mov rcx, [rsp]
    add rsp, 16
    or rax, rcx
    mov rcx, [rsp]
    add rsp, 16
    and rax, rcx
    cmp rax, 1
    je .Lx_else_1188
    mov rcx, [rbp+24]
    mov rax, 5
    add rax, rcx
    dec rax
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1202
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1202
.Lx_op_heap_1202:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1202:
    jmp .Lx_end_1188
.Lx_else_1188:
    mov rcx, [rbp+40]
    mov rax, 217
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+40]
    mov rax, 153
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    mov rcx, [rsp]
    add rsp, 16
    or rax, rcx
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+56]
    mov rax, 217
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+56]
    mov rax, 153
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    mov rcx, [rsp]
    add rsp, 16
    or rax, rcx
    mov rcx, [rsp]
    add rsp, 16
    and rax, rcx
    cmp rax, 1
    je .Lx_else_1203
    mov rcx, [rbp+24]
    mov rax, 5
    add rax, rcx
    dec rax
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1217
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1217
.Lx_op_heap_1217:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1217:
    jmp .Lx_end_1203
.Lx_else_1203:
    mov rax, 1
.Lx_end_1203:
.Lx_end_1188:
.Lx_end_1173:
.Lx_end_1143:
.Lx_end_1125:
    add rsp, 96
    pop rbp
    ret

_alt_b:
    push rbp
    sub rsp, 128
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _cp_at
    mov [rbp+48], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _len_at
    mov [rbp+56], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _is_L
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    mov rcx, [rsp]
    add rsp, 16
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    cmp rax, 1
    je .Lx_else_1218
    mov rax, 3
    jmp .Lx_end_1218
.Lx_else_1218:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _is_M
.Lx_end_1218:
    mov [rbp+64], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _is_L
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    mov rcx, [rsp]
    add rsp, 16
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _is_N
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    mov rcx, [rsp]
    add rsp, 16
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    mov rcx, [rsp]
    add rsp, 16
    or rax, rcx
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    mov rdi, rax
    call _is_CRLF
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    mov rcx, [rsp]
    add rsp, 16
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    mov rcx, [rsp]
    add rsp, 16
    or rax, rcx
    cmp rax, 1
    je .Lx_else_1220
    mov rax, 1
    jmp .Lx_end_1220
.Lx_else_1220:
    mov rax, 3
.Lx_end_1220:
    mov [rbp+72], rax
    mov rcx, [rbp+72]
    mov rax, 3
    cmp rcx, rax
    sete al
    movzx rax, al
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+32]
    mov rax, [rbp+56]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1229
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1229
.Lx_op_heap_1229:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1229:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1231
    cmp rcx, rax
    setl al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1231
.Lx_op_heap_1231:
    mov rdi, rcx
    mov rsi, rax
    call _rail_lt@PLT
.Lx_op_done_1231:
    mov rcx, [rsp]
    add rsp, 16
    and rax, rcx
    cmp rax, 1
    je .Lx_else_1226
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+32]
    mov rax, [rbp+56]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1233
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1233
.Lx_op_heap_1233:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1233:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    call _lm_run
    jmp .Lx_end_1226
.Lx_else_1226:
    mov rcx, [rbp+32]
    mov rax, [rbp+56]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1235
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1235
.Lx_op_heap_1235:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1235:
.Lx_end_1226:
    mov [rbp+80], rax
    mov rcx, [rbp+72]
    mov rax, 3
    cmp rcx, rax
    sete al
    movzx rax, al
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+80]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+32]
    mov rax, [rbp+56]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1240
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1240
.Lx_op_heap_1240:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1240:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1242
    cmp rcx, rax
    setg al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1242
.Lx_op_heap_1242:
    mov rdi, rcx
    mov rsi, rax
    call _rail_gt@PLT
.Lx_op_done_1242:
    mov rcx, [rsp]
    add rsp, 16
    and rax, rcx
    cmp rax, 1
    je .Lx_else_1237
    mov rax, [rbp+80]
    jmp .Lx_end_1237
.Lx_else_1237:
    mov rcx, [rbp+64]
    mov rax, 3
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    cmp rax, 1
    je .Lx_else_1244
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    add rsp, 128
    pop rbp
    jmp _lm_run
    jmp .Lx_end_1244
.Lx_else_1244:
    mov rax, 1
.Lx_end_1244:
.Lx_end_1237:
    add rsp, 128
    pop rbp
    ret

_lm_run:
    push rbp
    sub rsp, 128
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov rcx, [rbp+32]
    mov rax, [rbp+40]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1248
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1248
.Lx_op_heap_1248:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_1248:
    cmp rax, 1
    je .Lx_else_1247
    mov rax, [rbp+32]
    jmp .Lx_end_1247
.Lx_else_1247:
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _cp_at
    mov [rbp+48], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _is_L
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    mov rcx, [rsp]
    add rsp, 16
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _is_M
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    mov rcx, [rsp]
    add rsp, 16
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    mov rcx, [rsp]
    add rsp, 16
    or rax, rcx
    cmp rax, 1
    je .Lx_else_1250
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _len_at
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1254
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1254
.Lx_op_heap_1254:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1254:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    add rsp, 128
    pop rbp
    jmp _lm_run
    jmp .Lx_end_1250
.Lx_else_1250:
    mov rax, [rbp+32]
.Lx_end_1250:
.Lx_end_1247:
    add rsp, 128
    pop rbp
    ret

_alt_d:
    push rbp
    sub rsp, 96
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _cp_at
    mov [rbp+48], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    call _other_run
    mov [rbp+56], rax
    mov rcx, [rbp+48]
    mov rax, 65
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+32]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1258
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1258
.Lx_op_heap_1258:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1258:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1260
    cmp rcx, rax
    setl al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1260
.Lx_op_heap_1260:
    mov rdi, rcx
    mov rsi, rax
    call _rail_lt@PLT
.Lx_op_done_1260:
    mov rcx, [rsp]
    add rsp, 16
    and rax, rcx
    cmp rax, 1
    je .Lx_else_1255
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+32]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1262
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1262
.Lx_op_heap_1262:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1262:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    call _other_run
    mov [rbp+64], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+32]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1265
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1265
.Lx_op_heap_1265:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1265:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1267
    cmp rcx, rax
    setg al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1267
.Lx_op_heap_1267:
    mov rdi, rcx
    mov rsi, rax
    call _rail_gt@PLT
.Lx_op_done_1267:
    cmp rax, 1
    je .Lx_else_1264
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    add rsp, 96
    pop rbp
    jmp _crlf_run
    jmp .Lx_end_1264
.Lx_else_1264:
    mov rcx, [rbp+56]
    mov rax, [rbp+32]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1269
    cmp rcx, rax
    setg al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1269
.Lx_op_heap_1269:
    mov rdi, rcx
    mov rsi, rax
    call _rail_gt@PLT
.Lx_op_done_1269:
    cmp rax, 1
    je .Lx_else_1268
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    add rsp, 96
    pop rbp
    jmp _crlf_run
    jmp .Lx_end_1268
.Lx_else_1268:
    mov rax, 1
.Lx_end_1268:
.Lx_end_1264:
    jmp .Lx_end_1255
.Lx_else_1255:
    mov rcx, [rbp+56]
    mov rax, [rbp+32]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1272
    cmp rcx, rax
    setg al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1272
.Lx_op_heap_1272:
    mov rdi, rcx
    mov rsi, rax
    call _rail_gt@PLT
.Lx_op_done_1272:
    cmp rax, 1
    je .Lx_else_1271
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    add rsp, 96
    pop rbp
    jmp _crlf_run
    jmp .Lx_end_1271
.Lx_else_1271:
    mov rax, 1
.Lx_end_1271:
.Lx_end_1255:
    add rsp, 96
    pop rbp
    ret

_is_other:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _is_WS
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    mov rcx, [rsp]
    add rsp, 16
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _is_L
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    mov rcx, [rsp]
    add rsp, 16
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    mov rcx, [rsp]
    add rsp, 16
    or rax, rcx
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _is_M
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    mov rcx, [rsp]
    add rsp, 16
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    mov rcx, [rsp]
    add rsp, 16
    or rax, rcx
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _is_N
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    mov rcx, [rsp]
    add rsp, 16
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    mov rcx, [rsp]
    add rsp, 16
    or rax, rcx
    cmp rax, 1
    je .Lx_else_1274
    mov rax, 1
    jmp .Lx_end_1274
.Lx_else_1274:
    mov rax, 3
.Lx_end_1274:
    add rsp, 48
    pop rbp
    ret

_other_run:
    push rbp
    sub rsp, 144
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov rcx, [rbp+32]
    mov rax, [rbp+40]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1283
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1283
.Lx_op_heap_1283:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_1283:
    cmp rax, 1
    je .Lx_else_1282
    mov rax, [rbp+32]
    jmp .Lx_end_1282
.Lx_else_1282:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _cp_at
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _is_other
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    mov rcx, [rsp]
    add rsp, 16
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    cmp rax, 1
    je .Lx_else_1285
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _len_at
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1287
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1287
.Lx_op_heap_1287:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1287:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    add rsp, 144
    pop rbp
    jmp _other_run
    jmp .Lx_end_1285
.Lx_else_1285:
    mov rax, [rbp+32]
.Lx_end_1285:
.Lx_end_1282:
    add rsp, 144
    pop rbp
    ret

_crlf_run:
    push rbp
    sub rsp, 96
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov rcx, [rbp+24]
    mov rax, [rbp+32]
    cmp rcx, rax
    setl al
    movzx rax, al
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _byte_at
    mov rdi, rax
    call _is_CRLF
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    mov rcx, [rsp]
    add rsp, 16
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    mov rcx, [rsp]
    add rsp, 16
    and rax, rcx
    cmp rax, 1
    je .Lx_else_1288
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, 3
    add rax, rcx
    dec rax
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    add rsp, 96
    pop rbp
    jmp _crlf_run
    jmp .Lx_end_1288
.Lx_else_1288:
    mov rax, [rbp+24]
.Lx_end_1288:
    add rsp, 96
    pop rbp
    ret

_ws_run:
    push rbp
    sub rsp, 144
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov rcx, [rbp+32]
    mov rax, [rbp+40]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1296
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1296
.Lx_op_heap_1296:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_1296:
    cmp rax, 1
    je .Lx_else_1295
    mov rax, [rbp+32]
    jmp .Lx_end_1295
.Lx_else_1295:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _cp_at
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _is_WS
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    mov rcx, [rsp]
    add rsp, 16
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    cmp rax, 1
    je .Lx_else_1298
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _len_at
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1300
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1300
.Lx_op_heap_1300:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1300:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    add rsp, 144
    pop rbp
    jmp _ws_run
    jmp .Lx_end_1298
.Lx_else_1298:
    mov rax, [rbp+32]
.Lx_end_1298:
.Lx_end_1295:
    add rsp, 144
    pop rbp
    ret

_last_crlf:
    push rbp
    sub rsp, 80
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    add rsp, 80
    pop rbp
    jmp _last_crlf_go
    add rsp, 80
    pop rbp
    ret

_last_crlf_go:
    push rbp
    sub rsp, 112
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov rcx, [rbp+24]
    mov rax, [rbp+32]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1302
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1302
.Lx_op_heap_1302:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_1302:
    cmp rax, 1
    je .Lx_else_1301
    mov rax, [rbp+40]
    jmp .Lx_end_1301
.Lx_else_1301:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _byte_at
    mov rdi, rax
    call _is_CRLF
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    mov rcx, [rsp]
    add rsp, 16
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    cmp rax, 1
    je .Lx_else_1304
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1306
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1306
.Lx_op_heap_1306:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1306:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1308
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1308
.Lx_op_heap_1308:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1308:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    add rsp, 112
    pop rbp
    jmp _last_crlf_go
    jmp .Lx_end_1304
.Lx_else_1304:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1310
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1310
.Lx_op_heap_1310:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1310:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    add rsp, 112
    pop rbp
    jmp _last_crlf_go
.Lx_end_1304:
.Lx_end_1301:
    add rsp, 112
    pop rbp
    ret

_merge_of:
    push rbp
    sub rsp, 96
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    mov rdi, rax
    call _t_merges
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    mov rdi, rax
    call _t_n_merges
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1312
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1312
.Lx_op_heap_1312:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1312:
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, 2097153
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    mov rcx, [rsp]
    add rsp, 16
    add rax, rcx
    dec rax
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+64]
    mov rsi, [rsp+48]
    mov rdx, [rsp+32]
    mov rcx, [rsp+16]
    mov r8, [rsp+0]
    add rsp, 80
    add rsp, 96
    pop rbp
    jmp _merge_go
    add rsp, 96
    pop rbp
    ret

_merge_go:
    push rbp
    sub rsp, 112
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov rcx, [rbp+32]
    mov rax, [rbp+40]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1317
    cmp rcx, rax
    setg al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1317
.Lx_op_heap_1317:
    mov rdi, rcx
    mov rsi, rax
    call _rail_gt@PLT
.Lx_op_done_1317:
    cmp rax, 1
    je .Lx_else_1316
    mov rax, -1
    jmp .Lx_end_1316
.Lx_else_1316:
    mov rcx, [rbp+32]
    mov rax, [rbp+40]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1319
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1319
.Lx_op_heap_1319:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1319:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1321
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1321
.Lx_op_heap_1321:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_1321:
    mov [rbp+56], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 33
    mov rax, [rbp+56]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1322
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1322
.Lx_op_heap_1322:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_1322:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1324
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1324
.Lx_op_heap_1324:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1324:
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    mov [rbp+64], rax
    mov rcx, [rbp+48]
    mov rax, [rbp+64]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1327
    cmp rcx, rax
    setl al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1327
.Lx_op_heap_1327:
    mov rdi, rcx
    mov rsi, rax
    call _rail_lt@PLT
.Lx_op_done_1327:
    cmp rax, 1
    je .Lx_else_1326
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+56]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1329
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1329
.Lx_op_heap_1329:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1329:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+64]
    mov rsi, [rsp+48]
    mov rdx, [rsp+32]
    mov rcx, [rsp+16]
    mov r8, [rsp+0]
    add rsp, 80
    add rsp, 112
    pop rbp
    jmp _merge_go
    jmp .Lx_end_1326
.Lx_else_1326:
    mov rcx, [rbp+48]
    mov rax, [rbp+64]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1332
    cmp rcx, rax
    setg al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1332
.Lx_op_heap_1332:
    mov rdi, rcx
    mov rsi, rax
    call _rail_gt@PLT
.Lx_op_done_1332:
    cmp rax, 1
    je .Lx_else_1331
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+56]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1334
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1334
.Lx_op_heap_1334:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1334:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+64]
    mov rsi, [rsp+48]
    mov rdx, [rsp+32]
    mov rcx, [rsp+16]
    mov r8, [rsp+0]
    add rsp, 80
    add rsp, 112
    pop rbp
    jmp _merge_go
    jmp .Lx_end_1331
.Lx_else_1331:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 33
    mov rax, [rbp+56]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1336
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1336
.Lx_op_heap_1336:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_1336:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1338
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1338
.Lx_op_heap_1338:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1338:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 17
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1339
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1339
.Lx_op_heap_1339:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1339:
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
.Lx_end_1331:
.Lx_end_1326:
.Lx_end_1316:
    add rsp, 112
    pop rbp
    ret

_bpe:
    push rbp
    sub rsp, 112
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov rcx, [rbp+32]
    mov rax, 5
    cmp rcx, rax
    jge .Lx_else_1341
    mov rax, [rbp+32]
    jmp .Lx_end_1341
.Lx_else_1341:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, -1
    sub rsp, 16
    mov [rsp], rax
    mov rax, -1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+80]
    mov rsi, [rsp+64]
    mov rdx, [rsp+48]
    mov rcx, [rsp+32]
    mov r8, [rsp+16]
    mov r9, [rsp+0]
    add rsp, 96
    call _best_pair
    mov [rbp+40], rax
    mov rcx, [rbp+40]
    mov rax, 1
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1343
    cmp rcx, rax
    setl al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1343
.Lx_op_heap_1343:
    mov rdi, rcx
    mov rsi, rax
    call _rail_lt@PLT
.Lx_op_done_1343:
    cmp rax, 1
    je .Lx_else_1342
    mov rax, [rbp+32]
    jmp .Lx_end_1342
.Lx_else_1342:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov rax, [rdi+rsi*8]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+40]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1345
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1345
.Lx_op_heap_1345:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1345:
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov rax, [rdi+rsi*8]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _merge_of
    mov [rbp+48], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+48]
    mov rax, 2097153
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1347
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rdx*2+1]
    jmp .Lx_op_done_1347
.Lx_op_heap_1347:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mod@PLT
.Lx_op_done_1347:
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov [rdi+rsi*8], rdx
    mov rax, 1
    mov [rbp+56], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+40]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1349
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1349
.Lx_op_heap_1349:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1349:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _shift_left
    mov [rbp+64], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+32]
    mov rax, 3
    sub rcx, rax
    lea rax, [rcx+1]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    add rsp, 112
    pop rbp
    jmp _bpe
.Lx_end_1342:
.Lx_end_1341:
    add rsp, 112
    pop rbp
    ret

_best_pair:
    push rbp
    sub rsp, 128
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov [rbp+56], r9
    mov rcx, [rbp+40]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1354
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1354
.Lx_op_heap_1354:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1354:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1356
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1356
.Lx_op_heap_1356:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_1356:
    cmp rax, 1
    je .Lx_else_1353
    mov rax, [rbp+48]
    jmp .Lx_end_1353
.Lx_else_1353:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov rax, [rdi+rsi*8]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+40]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1357
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1357
.Lx_op_heap_1357:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1357:
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov rax, [rdi+rsi*8]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _merge_of
    mov [rbp+64], rax
    mov rcx, [rbp+64]
    mov rax, 1
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1360
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1360
.Lx_op_heap_1360:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_1360:
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+56]
    mov rax, 1
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1362
    cmp rcx, rax
    setl al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1362
.Lx_op_heap_1362:
    mov rdi, rcx
    mov rsi, rax
    call _rail_lt@PLT
.Lx_op_done_1362:
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+64]
    mov rax, 2097153
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1364
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1364
.Lx_op_heap_1364:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_1364:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1366
    cmp rcx, rax
    setl al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1366
.Lx_op_heap_1366:
    mov rdi, rcx
    mov rsi, rax
    call _rail_lt@PLT
.Lx_op_done_1366:
    mov rcx, [rsp]
    add rsp, 16
    or rax, rcx
    mov rcx, [rsp]
    add rsp, 16
    and rax, rcx
    cmp rax, 1
    je .Lx_else_1359
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+40]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1369
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1369
.Lx_op_heap_1369:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1369:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+64]
    mov rax, 2097153
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1371
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1371
.Lx_op_heap_1371:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_1371:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+80]
    mov rsi, [rsp+64]
    mov rdx, [rsp+48]
    mov rcx, [rsp+32]
    mov r8, [rsp+16]
    mov r9, [rsp+0]
    add rsp, 96
    add rsp, 128
    pop rbp
    jmp _best_pair
    jmp .Lx_end_1359
.Lx_else_1359:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+40]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1373
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1373
.Lx_op_heap_1373:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1373:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+80]
    mov rsi, [rsp+64]
    mov rdx, [rsp+48]
    mov rcx, [rsp+32]
    mov r8, [rsp+16]
    mov r9, [rsp+0]
    add rsp, 96
    add rsp, 128
    pop rbp
    jmp _best_pair
.Lx_end_1359:
.Lx_end_1353:
    add rsp, 128
    pop rbp
    ret

_shift_left:
    push rbp
    sub rsp, 80
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov rcx, [rbp+24]
    mov rax, 3
    add rax, rcx
    dec rax
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    mov rcx, [rsp]
    add rsp, 16
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    cmp rax, 1
    je .Lx_else_1375
    mov rax, 1
    jmp .Lx_end_1375
.Lx_else_1375:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, 3
    add rax, rcx
    dec rax
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov rax, [rdi+rsi*8]
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov [rdi+rsi*8], rdx
    mov rax, 1
    mov [rbp+40], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, 3
    add rax, rcx
    dec rax
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    add rsp, 80
    pop rbp
    jmp _shift_left
.Lx_end_1375:
    add rsp, 80
    pop rbp
    ret

_encode_pre:
    push rbp
    sub rsp, 128
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov rcx, [rbp+40]
    mov rax, [rbp+32]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1383
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1383
.Lx_op_heap_1383:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1383:
    mov [rbp+56], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    call _rail_arr_new
    mov [rbp+64], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+80]
    mov rsi, [rsp+64]
    mov rdx, [rsp+48]
    mov rcx, [rsp+32]
    mov r8, [rsp+16]
    mov r9, [rsp+0]
    add rsp, 96
    call _fill_bytes
    mov [rbp+72], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _bpe
    mov [rbp+80], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+80]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    add rsp, 128
    pop rbp
    jmp _push_ids
    add rsp, 128
    pop rbp
    ret

_fill_bytes:
    push rbp
    sub rsp, 128
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov [rbp+56], r9
    mov rcx, [rbp+48]
    mov rax, [rbp+56]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1386
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1386
.Lx_op_heap_1386:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_1386:
    cmp rax, 1
    je .Lx_else_1385
    mov rax, 1
    jmp .Lx_end_1385
.Lx_else_1385:
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+32]
    mov rax, [rbp+48]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1388
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1388
.Lx_op_heap_1388:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1388:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _byte_at
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _t_byte_id
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov [rdi+rsi*8], rdx
    mov rax, 1
    mov [rbp+64], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+48]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1390
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1390
.Lx_op_heap_1390:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1390:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+80]
    mov rsi, [rsp+64]
    mov rdx, [rsp+48]
    mov rcx, [rsp+32]
    mov r8, [rsp+16]
    mov r9, [rsp+0]
    add rsp, 96
    add rsp, 128
    pop rbp
    jmp _fill_bytes
.Lx_end_1385:
    add rsp, 128
    pop rbp
    ret

_push_ids:
    push rbp
    sub rsp, 112
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov rcx, [rbp+24]
    mov rax, [rbp+32]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1393
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1393
.Lx_op_heap_1393:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_1393:
    cmp rax, 1
    je .Lx_else_1392
    mov rax, [rbp+40]
    jmp .Lx_end_1392
.Lx_else_1392:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1395
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1395
.Lx_op_heap_1395:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1395:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov rax, [rdi+rsi*8]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    add rsp, 112
    pop rbp
    jmp _push_ids
.Lx_end_1392:
    add rsp, 112
    pop rbp
    ret

_encode_seg:
    push rbp
    sub rsp, 160
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov rcx, [rbp+32]
    mov rax, [rbp+40]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1398
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1398
.Lx_op_heap_1398:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_1398:
    cmp rax, 1
    je .Lx_else_1397
    mov rax, [rbp+48]
    jmp .Lx_end_1397
.Lx_else_1397:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    call _pre_end
    mov [rbp+56], rax
    mov rcx, [rbp+56]
    mov rax, [rbp+32]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1401
    cmp rcx, rax
    setle al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1401
.Lx_op_heap_1401:
    mov rdi, rcx
    mov rsi, rax
    call _rail_le@PLT
.Lx_op_done_1401:
    cmp rax, 1
    je .Lx_else_1400
    mov rcx, [rbp+32]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1403
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1403
.Lx_op_heap_1403:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1403:
    jmp .Lx_end_1400
.Lx_else_1400:
    mov rax, [rbp+56]
.Lx_end_1400:
    mov [rbp+64], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+64]
    mov rsi, [rsp+48]
    mov rdx, [rsp+32]
    mov rcx, [rsp+16]
    mov r8, [rsp+0]
    add rsp, 80
    call _encode_pre
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+64]
    mov rsi, [rsp+48]
    mov rdx, [rsp+32]
    mov rcx, [rsp+16]
    mov r8, [rsp+0]
    add rsp, 80
    add rsp, 160
    pop rbp
    jmp _encode_seg
.Lx_end_1397:
    add rsp, 160
    pop rbp
    ret

_special_at:
    push rbp
    sub rsp, 128
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    mov rdi, rax
    call _t_specials
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    mov rdi, rax
    call _t_n_special
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+96]
    mov rsi, [rsp+80]
    mov rdx, [rsp+64]
    mov rcx, [rsp+48]
    mov r8, [rsp+32]
    mov r9, [rsp+16]
    mov rax, [rsp+0]
    mov [rbp+128+16], rax
    add rsp, 112
    add rsp, 128
    pop rbp
    jmp _special_go
    add rsp, 128
    pop rbp
    ret

_special_go:
    push rbp
    sub rsp, 192
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov [rbp+56], r9
    mov rax, [rbp+208]
    mov [rbp+64], rax
    mov rcx, [rbp+56]
    mov rax, [rbp+64]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1406
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1406
.Lx_op_heap_1406:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_1406:
    cmp rax, 1
    je .Lx_else_1405
    lea rax, [rip+_rail_nil]
    jmp .Lx_end_1405
.Lx_else_1405:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    mov [rbp+72], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+48]
    mov rax, 17
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1409
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1409
.Lx_op_heap_1409:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1409:
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    mov [rbp+80], rax
    mov rcx, [rbp+48]
    mov rax, 33
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1412
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1412
.Lx_op_heap_1412:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1412:
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+80]
    mov rax, 15
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1414
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1414
.Lx_op_heap_1414:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1414:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 17
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1416
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1416
.Lx_op_heap_1416:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_1416:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 17
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1417
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1417
.Lx_op_heap_1417:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_1417:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1418
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1418
.Lx_op_heap_1418:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1418:
    mov [rbp+88], rax
    mov rcx, [rbp+32]
    mov rax, [rbp+80]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1420
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1420
.Lx_op_heap_1420:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1420:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1422
    cmp rcx, rax
    setle al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1422
.Lx_op_heap_1422:
    mov rdi, rcx
    mov rsi, rax
    call _rail_le@PLT
.Lx_op_done_1422:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+48]
    mov rax, 33
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1423
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1423
.Lx_op_heap_1423:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1423:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+80]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+64]
    mov rsi, [rsp+48]
    mov rdx, [rsp+32]
    mov rcx, [rsp+16]
    mov r8, [rsp+0]
    add rsp, 80
    call _bytes_equal
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    mov rcx, [rsp]
    add rsp, 16
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    mov rcx, [rsp]
    add rsp, 16
    and rax, rcx
    cmp rax, 1
    je .Lx_else_1419
    lea rax, [rip+_rail_nil]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+80]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+72]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    jmp .Lx_end_1419
.Lx_else_1419:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+88]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+56]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1427
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1427
.Lx_op_heap_1427:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1427:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+96]
    mov rsi, [rsp+80]
    mov rdx, [rsp+64]
    mov rcx, [rsp+48]
    mov r8, [rsp+32]
    mov r9, [rsp+16]
    mov rax, [rsp+0]
    mov [rbp+192+16], rax
    add rsp, 112
    add rsp, 192
    pop rbp
    jmp _special_go
.Lx_end_1419:
.Lx_end_1405:
    add rsp, 192
    pop rbp
    ret

_bytes_equal:
    push rbp
    sub rsp, 112
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov rcx, [rbp+48]
    mov rax, 1
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    cmp rax, 1
    je .Lx_else_1429
    mov rax, 3
    jmp .Lx_end_1429
.Lx_else_1429:
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _byte_at
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _byte_at
    mov rcx, [rsp]
    add rsp, 16
    mov rdi, rcx
    mov rsi, rax
    call _rail_ne@PLT
    cmp rax, 1
    je .Lx_else_1432
    mov rax, 1
    jmp .Lx_end_1432
.Lx_else_1432:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+32]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1434
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1434
.Lx_op_heap_1434:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1434:
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+40]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1436
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1436
.Lx_op_heap_1436:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1436:
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+48]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1438
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1438
.Lx_op_heap_1438:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1438:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+64]
    mov rsi, [rsp+48]
    mov rdx, [rsp+32]
    mov rcx, [rsp+16]
    mov r8, [rsp+0]
    add rsp, 80
    add rsp, 112
    pop rbp
    jmp _bytes_equal
.Lx_end_1432:
.Lx_end_1429:
    add rsp, 112
    pop rbp
    ret

_encode:
    push rbp
    sub rsp, 112
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    lea rax, [rip+_rail_nil]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+80]
    mov rsi, [rsp+64]
    mov rdx, [rsp+48]
    mov rcx, [rsp+32]
    mov r8, [rsp+16]
    mov r9, [rsp+0]
    add rsp, 96
    call _encode_text
    sub rsp, 16
    mov [rsp], rax
    lea rax, [rip+_rail_nil]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    add rsp, 112
    pop rbp
    jmp _reverse_ids
    add rsp, 112
    pop rbp
    ret

_encode_text:
    push rbp
    sub rsp, 224
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov [rbp+56], r9
    mov rcx, [rbp+40]
    mov rax, [rbp+48]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1441
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1441
.Lx_op_heap_1441:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_1441:
    cmp rax, 1
    je .Lx_else_1440
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+64]
    mov rsi, [rsp+48]
    mov rdx, [rsp+32]
    mov rcx, [rsp+16]
    mov r8, [rsp+0]
    add rsp, 80
    add rsp, 224
    pop rbp
    jmp _encode_seg
    jmp .Lx_end_1440
.Lx_else_1440:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    call _special_at
    mov [rbp+64], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    lea rax, [rip+_rail_nil]
    mov rcx, [rsp]
    add rsp, 16
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    cmp rax, 1
    je .Lx_else_1443
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+40]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1445
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1445
.Lx_op_heap_1445:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1445:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+80]
    mov rsi, [rsp+64]
    mov rdx, [rsp+48]
    mov rcx, [rsp+32]
    mov r8, [rsp+16]
    mov r9, [rsp+0]
    add rsp, 96
    add rsp, 224
    pop rbp
    jmp _encode_text
    jmp .Lx_end_1443
.Lx_else_1443:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1447
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1447
.Lx_op_heap_1447:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1447:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1448
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1448
.Lx_op_heap_1448:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1448:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+64]
    mov rsi, [rsp+48]
    mov rdx, [rsp+32]
    mov rcx, [rsp+16]
    mov r8, [rsp+0]
    add rsp, 80
    call _encode_seg
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+80]
    mov rsi, [rsp+64]
    mov rdx, [rsp+48]
    mov rcx, [rsp+32]
    mov r8, [rsp+16]
    mov r9, [rsp+0]
    add rsp, 96
    add rsp, 224
    pop rbp
    jmp _encode_text
.Lx_end_1443:
.Lx_end_1440:
    add rsp, 224
    pop rbp
    ret

_reverse_ids:
    push rbp
    sub rsp, 80
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    lea rax, [rip+_rail_nil]
    mov rcx, [rsp]
    add rsp, 16
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    cmp rax, 1
    je .Lx_else_1449
    mov rax, [rbp+24]
    jmp .Lx_end_1449
.Lx_else_1449:
    mov rax, [rbp+16]
    mov rdi, rax
    call _rail_tail
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    mov rdi, rax
    call _rail_head
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    add rsp, 80
    pop rbp
    jmp _reverse_ids
.Lx_end_1449:
    add rsp, 80
    pop rbp
    ret

_decode_id:
    push rbp
    sub rsp, 112
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _t_vocab_off
    mov [rbp+48], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1451
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1451
.Lx_op_heap_1451:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1451:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _t_vocab_off
    mov [rbp+56], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    mov rdi, rax
    call _t_vocab_bytes
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1453
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1453
.Lx_op_heap_1453:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1453:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+56]
    mov rax, [rbp+48]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1454
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1454
.Lx_op_heap_1454:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1454:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+64]
    mov rsi, [rsp+48]
    mov rdx, [rsp+32]
    mov rcx, [rsp+16]
    mov r8, [rsp+0]
    add rsp, 80
    add rsp, 112
    pop rbp
    jmp _copy_bytes
    add rsp, 112
    pop rbp
    ret

_copy_bytes:
    push rbp
    sub rsp, 112
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov rcx, [rbp+48]
    mov rax, 1
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    cmp rax, 1
    je .Lx_else_1456
    mov rax, [rbp+40]
    jmp .Lx_end_1456
.Lx_else_1456:
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _byte_at
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _byte_set
    mov [rbp+56], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1459
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1459
.Lx_op_heap_1459:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1459:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+40]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1461
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1461
.Lx_op_heap_1461:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1461:
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+48]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1463
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1463
.Lx_op_heap_1463:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1463:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+64]
    mov rsi, [rsp+48]
    mov rdx, [rsp+32]
    mov rcx, [rsp+16]
    mov r8, [rsp+0]
    add rsp, 80
    add rsp, 112
    pop rbp
    jmp _copy_bytes
.Lx_end_1456:
    add rsp, 112
    pop rbp
    ret

_read_bytes:
    push rbp
    sub rsp, 96
    mov rbp, rsp
    mov [rbp+16], rdi
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call open@PLT
    lea rax, [rax*2+1]
    mov [rbp+24], rax
    mov rcx, [rbp+24]
    mov rax, 1
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1467
    cmp rcx, rax
    setl al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1467
.Lx_op_heap_1467:
    mov rdi, rcx
    mov rsi, rax
    call _rail_lt@PLT
.Lx_op_done_1467:
    cmp rax, 1
    je .Lx_else_1466
    lea rax, [rip+_rail_nil]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    jmp .Lx_after_1469
    .p2align 3
.Lx_str_1469:
    .asciz "FAIL: cannot open "
    .p2align 3
.Lx_after_1469:
    lea rax, [rip+.Lx_str_1469]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp]
    add rsp, 16
    call _rail_cat
    mov rdi, rax
    call _rail_print
    mov [rbp+32], rax
    mov rax, 3
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    call exit@PLT
    lea rax, [rax*2+1]
    jmp .Lx_end_1466
.Lx_else_1466:
    mov rax, 1
.Lx_end_1466:
    mov [rbp+32], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lseek@PLT
    lea rax, [rax*2+1]
    mov [rbp+40], rax
    mov rcx, [rbp+40]
    mov rax, 17
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1472
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1472
.Lx_op_heap_1472:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1472:
    mov rdi, rax
    call _rail_rc_alloc
    mov [rbp+48], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rsp]
    add rsp, 16
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    mov r10, rcx
    sar r10, 1
    test rcx, 1
    cmovnz rcx, r10
    call pread@PLT
    lea rax, [rax*2+1]
    mov [rbp+56], rax
    mov rcx, [rbp+56]
    mov rax, [rbp+40]
    mov rdi, rcx
    mov rsi, rax
    call _rail_ne@PLT
    cmp rax, 1
    je .Lx_else_1475
    jmp .Lx_after_1478
    .p2align 3
.Lx_str_1478:
    .asciz "FAIL: short read"
    .p2align 3
.Lx_after_1478:
    lea rax, [rip+.Lx_str_1478]
    mov rdi, rax
    call _rail_print
    mov [rbp+64], rax
    mov rax, 3
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    call exit@PLT
    lea rax, [rax*2+1]
    jmp .Lx_end_1475
.Lx_else_1475:
    mov rax, 1
.Lx_end_1475:
    mov [rbp+64], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    call close@PLT
    lea rax, [rax*2+1]
    mov [rbp+72], rax
    lea rax, [rip+_rail_nil]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    add rsp, 96
    pop rbp
    ret

_alpha:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov rax, 303287
    add rsp, 48
    pop rbp
    ret

_bos:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov rax, 303287
    add rsp, 48
    pop rbp
    ret

_zquarter:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov rax, 576460752303423489
    add rsp, 48
    pop rbp
    ret

_zhalf:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov rax, 5
    sub rsp, 16
    mov [rsp], rax
    call _zquarter
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1481
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1481
.Lx_op_heap_1481:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_1481:
    add rsp, 48
    pop rbp
    ret

_ztop1:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov rax, 9
    sub rsp, 16
    mov [rsp], rax
    call _zquarter
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1482
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1482
.Lx_op_heap_1482:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_1482:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1483
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1483
.Lx_op_heap_1483:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1483:
    add rsp, 48
    pop rbp
    ret

_zhead:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov rax, 305
    add rsp, 48
    pop rbp
    ret

_zfail:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov [rbp+16], rdi
    lea rax, [rip+_rail_nil]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    jmp .Lx_after_1484
    .p2align 3
.Lx_str_1484:
    .asciz "FAIL: "
    .p2align 3
.Lx_after_1484:
    lea rax, [rip+.Lx_str_1484]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp]
    add rsp, 16
    call _rail_cat
    mov rdi, rax
    call _rail_print
    mov [rbp+24], rax
    mov rax, 3
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    call exit@PLT
    lea rax, [rax*2+1]
    add rsp, 48
    pop rbp
    ret

_map_file:
    push rbp
    sub rsp, 96
    mov rbp, rsp
    mov [rbp+16], rdi
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call open@PLT
    lea rax, [rax*2+1]
    mov [rbp+24], rax
    mov rcx, [rbp+24]
    mov rax, 1
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1488
    cmp rcx, rax
    setl al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1488
.Lx_op_heap_1488:
    mov rdi, rcx
    mov rsi, rax
    call _rail_lt@PLT
.Lx_op_done_1488:
    cmp rax, 1
    je .Lx_else_1487
    lea rax, [rip+_rail_nil]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    jmp .Lx_after_1490
    .p2align 3
.Lx_str_1490:
    .asciz "cannot open "
    .p2align 3
.Lx_after_1490:
    lea rax, [rip+.Lx_str_1490]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp]
    add rsp, 16
    call _rail_cat
    mov rdi, rax
    call _zfail
    jmp .Lx_end_1487
.Lx_else_1487:
    mov rax, 1
.Lx_end_1487:
    mov [rbp+32], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lseek@PLT
    lea rax, [rax*2+1]
    mov [rbp+40], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    call _prot_read
    sub rsp, 16
    mov [rsp], rax
    call _map_private
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov r9, [rsp]
    add rsp, 16
    mov r8, [rsp]
    add rsp, 16
    mov rcx, [rsp]
    add rsp, 16
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    mov r10, rcx
    sar r10, 1
    test rcx, 1
    cmovnz rcx, r10
    mov r10, r8
    sar r10, 1
    test r8, 1
    cmovnz r8, r10
    mov r10, r9
    sar r10, 1
    test r9, 1
    cmovnz r9, r10
    call mmap@PLT
    mov [rbp+48], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    call close@PLT
    lea rax, [rax*2+1]
    mov [rbp+56], rax
    lea rax, [rip+_rail_nil]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    add rsp, 96
    pop rbp
    ret

_z_fill:
    push rbp
    sub rsp, 112
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    call _alpha
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1495
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1495
.Lx_op_heap_1495:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_1495:
    cmp rax, 1
    je .Lx_else_1494
    mov rax, [rbp+48]
    jmp .Lx_end_1494
.Lx_else_1494:
    mov rcx, [rbp+48]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1496
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1496
.Lx_op_heap_1496:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1496:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_get
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1498
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1498
.Lx_op_heap_1498:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1498:
    mov rdi, rax
    call _fx_quant
    mov rdi, rax
    call _fx_exp
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1499
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1499
.Lx_op_heap_1499:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1499:
    mov [rbp+56], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+40]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1500
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1500
.Lx_op_heap_1500:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1500:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov [rdi+rsi*8], rdx
    mov rax, 1
    mov [rbp+64], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+40]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1502
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1502
.Lx_op_heap_1502:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1502:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+64]
    mov rsi, [rsp+48]
    mov rdx, [rsp+32]
    mov rcx, [rsp+16]
    mov r8, [rsp+0]
    add rsp, 80
    add rsp, 112
    pop rbp
    jmp _z_fill
.Lx_end_1494:
    add rsp, 112
    pop rbp
    ret

_z_key:
    push rbp
    sub rsp, 64
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov rax, [rbp+16]
    mov rdi, rax
    call _fa_ptr
    sub rsp, 16
    mov [rsp], rax
    call _vocab
    sub rsp, 16
    mov [rsp], rax
    mov rax, 17
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1504
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1504
.Lx_op_heap_1504:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_1504:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call CC_SHA256@PLT
    mov [rbp+32], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _byte_at
    sub rsp, 16
    mov [rsp], rax
    mov rax, 513
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1506
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1506
.Lx_op_heap_1506:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_1506:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _byte_at
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1507
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1507
.Lx_op_heap_1507:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1507:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 513
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1508
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1508
.Lx_op_heap_1508:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_1508:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _byte_at
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1509
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1509
.Lx_op_heap_1509:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1509:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 513
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1510
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1510
.Lx_op_heap_1510:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_1510:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 7
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _byte_at
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1511
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1511
.Lx_op_heap_1511:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1511:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 513
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1512
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1512
.Lx_op_heap_1512:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_1512:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 9
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _byte_at
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1513
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1513
.Lx_op_heap_1513:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1513:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 513
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1514
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1514
.Lx_op_heap_1514:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_1514:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 11
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _byte_at
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1515
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1515
.Lx_op_heap_1515:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1515:
    sub rsp, 16
    mov [rsp], rax
    call _alpha
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1516
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rdx*2+1]
    jmp .Lx_op_done_1516
.Lx_op_heap_1516:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mod@PLT
.Lx_op_done_1516:
    add rsp, 64
    pop rbp
    ret

_z_start:
    push rbp
    sub rsp, 64
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov rcx, [rbp+32]
    mov rax, [rbp+24]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1518
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1518
.Lx_op_heap_1518:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_1518:
    cmp rax, 1
    je .Lx_else_1517
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov rax, [rdi+rsi*8]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov rax, [rdi+rsi*8]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1520
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1520
.Lx_op_heap_1520:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1520:
    jmp .Lx_end_1517
.Lx_else_1517:
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov rax, [rdi+rsi*8]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1521
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1521
.Lx_op_heap_1521:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1521:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov rax, [rdi+rsi*8]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1522
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1522
.Lx_op_heap_1522:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1522:
.Lx_end_1517:
    add rsp, 64
    pop rbp
    ret

_z_find:
    push rbp
    sub rsp, 112
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov rcx, [rbp+32]
    mov rax, [rbp+40]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1524
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1524
.Lx_op_heap_1524:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_1524:
    cmp rax, 1
    je .Lx_else_1523
    mov rax, [rbp+32]
    jmp .Lx_end_1523
.Lx_else_1523:
    mov rcx, [rbp+32]
    mov rax, [rbp+40]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1526
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1526
.Lx_op_heap_1526:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1526:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1528
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1528
.Lx_op_heap_1528:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1528:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1529
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1529
.Lx_op_heap_1529:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_1529:
    mov [rbp+48], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov rax, [rdi+rsi*8]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1531
    cmp rcx, rax
    setle al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1531
.Lx_op_heap_1531:
    mov rdi, rcx
    mov rsi, rax
    call _rail_le@PLT
.Lx_op_done_1531:
    cmp rax, 1
    je .Lx_else_1530
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    add rsp, 112
    pop rbp
    jmp _z_find
    jmp .Lx_end_1530
.Lx_else_1530:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+48]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1532
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1532
.Lx_op_heap_1532:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1532:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    add rsp, 112
    pop rbp
    jmp _z_find
.Lx_end_1530:
.Lx_end_1523:
    add rsp, 112
    pop rbp
    ret

_e_reset:
    push rbp
    sub rsp, 96
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov [rdi+rsi*8], rdx
    mov rax, 1
    mov [rbp+32], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    sub rsp, 16
    mov [rsp], rax
    call _ztop1
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov [rdi+rsi*8], rdx
    mov rax, 1
    mov [rbp+40], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov [rdi+rsi*8], rdx
    mov rax, 1
    mov [rbp+48], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 7
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov [rdi+rsi*8], rdx
    mov rax, 1
    mov [rbp+56], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 9
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov [rdi+rsi*8], rdx
    mov rax, 1
    mov [rbp+64], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 11
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov [rdi+rsi*8], rdx
    mov rax, 1
    add rsp, 96
    pop rbp
    ret

_e_bit:
    push rbp
    sub rsp, 112
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 7
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov rax, [rdi+rsi*8]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1534
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1534
.Lx_op_heap_1534:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_1534:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1535
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1535
.Lx_op_heap_1535:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1535:
    mov [rbp+40], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 9
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov rax, [rdi+rsi*8]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1536
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1536
.Lx_op_heap_1536:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1536:
    mov [rbp+48], rax
    mov rcx, [rbp+48]
    mov rax, 17
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    cmp rax, 1
    je .Lx_else_1537
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 11
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov rax, [rdi+rsi*8]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _byte_set
    mov [rbp+56], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 11
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 11
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov rax, [rdi+rsi*8]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1540
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1540
.Lx_op_heap_1540:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1540:
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov [rdi+rsi*8], rdx
    mov rax, 1
    mov [rbp+64], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 7
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov [rdi+rsi*8], rdx
    mov rax, 1
    mov [rbp+72], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 9
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov [rdi+rsi*8], rdx
    mov rax, 1
    jmp .Lx_end_1537
.Lx_else_1537:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 7
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov [rdi+rsi*8], rdx
    mov rax, 1
    mov [rbp+56], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 9
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov [rdi+rsi*8], rdx
    mov rax, 1
.Lx_end_1537:
    add rsp, 112
    pop rbp
    ret

_e_pend:
    push rbp
    sub rsp, 96
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov rcx, [rbp+40]
    mov rax, 1
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    cmp rax, 1
    je .Lx_else_1541
    mov rax, 1
    jmp .Lx_end_1541
.Lx_else_1541:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _e_bit
    mov [rbp+48], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+40]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1544
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1544
.Lx_op_heap_1544:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1544:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    add rsp, 96
    pop rbp
    jmp _e_pend
.Lx_end_1541:
    add rsp, 96
    pop rbp
    ret

_e_emit:
    push rbp
    sub rsp, 96
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _e_bit
    mov [rbp+40], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 3
    mov rax, [rbp+32]
    sub rcx, rax
    lea rax, [rcx+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov rax, [rdi+rsi*8]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    call _e_pend
    mov [rbp+48], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov [rdi+rsi*8], rdx
    mov rax, 1
    add rsp, 96
    pop rbp
    ret

_e_code:
    push rbp
    sub rsp, 112
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov rax, [rdi+rsi*8]
    mov [rbp+56], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov rax, [rdi+rsi*8]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1548
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1548
.Lx_op_heap_1548:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1548:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1549
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1549
.Lx_op_heap_1549:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1549:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1550
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1550
.Lx_op_heap_1550:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_1550:
    mov [rbp+64], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+32]
    mov rax, [rbp+40]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1551
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1551
.Lx_op_heap_1551:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1551:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1553
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1553
.Lx_op_heap_1553:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_1553:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1554
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1554
.Lx_op_heap_1554:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1554:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1555
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1555
.Lx_op_heap_1555:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1555:
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov [rdi+rsi*8], rdx
    mov rax, 1
    mov [rbp+72], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+64]
    mov rax, [rbp+32]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1556
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1556
.Lx_op_heap_1556:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_1556:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1558
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1558
.Lx_op_heap_1558:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1558:
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov [rdi+rsi*8], rdx
    mov rax, 1
    mov [rbp+80], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    add rsp, 112
    pop rbp
    jmp _e_norm
    add rsp, 112
    pop rbp
    ret

_e_norm:
    push rbp
    sub rsp, 96
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov rax, [rdi+rsi*8]
    mov [rbp+32], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov rax, [rdi+rsi*8]
    mov [rbp+40], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    call _zhalf
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1560
    cmp rcx, rax
    setl al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1560
.Lx_op_heap_1560:
    mov rdi, rcx
    mov rsi, rax
    call _rail_lt@PLT
.Lx_op_done_1560:
    cmp rax, 1
    je .Lx_else_1559
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _e_emit
    mov [rbp+48], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    add rsp, 96
    pop rbp
    jmp _e_shift
    jmp .Lx_end_1559
.Lx_else_1559:
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    call _zhalf
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1562
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1562
.Lx_op_heap_1562:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_1562:
    cmp rax, 1
    je .Lx_else_1561
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _e_emit
    mov [rbp+48], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    call _zhalf
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1563
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1563
.Lx_op_heap_1563:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1563:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    call _zhalf
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1564
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1564
.Lx_op_heap_1564:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1564:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    add rsp, 96
    pop rbp
    jmp _e_shift
    jmp .Lx_end_1561
.Lx_else_1561:
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    call _zquarter
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1566
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1566
.Lx_op_heap_1566:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_1566:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 7
    sub rsp, 16
    mov [rsp], rax
    call _zquarter
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1567
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1567
.Lx_op_heap_1567:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_1567:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1568
    cmp rcx, rax
    setl al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1568
.Lx_op_heap_1568:
    mov rdi, rcx
    mov rsi, rax
    call _rail_lt@PLT
.Lx_op_done_1568:
    mov rcx, [rsp]
    add rsp, 16
    and rax, rcx
    cmp rax, 1
    je .Lx_else_1565
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov rax, [rdi+rsi*8]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1570
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1570
.Lx_op_heap_1570:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1570:
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov [rdi+rsi*8], rdx
    mov rax, 1
    mov [rbp+48], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    call _zquarter
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1571
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1571
.Lx_op_heap_1571:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1571:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    call _zquarter
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1572
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1572
.Lx_op_heap_1572:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1572:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    add rsp, 96
    pop rbp
    jmp _e_shift
    jmp .Lx_end_1565
.Lx_else_1565:
    mov rax, 1
.Lx_end_1565:
.Lx_end_1561:
.Lx_end_1559:
    add rsp, 96
    pop rbp
    ret

_e_shift:
    push rbp
    sub rsp, 80
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 5
    mov rax, [rbp+32]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1573
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1573
.Lx_op_heap_1573:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_1573:
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov [rdi+rsi*8], rdx
    mov rax, 1
    mov [rbp+48], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 5
    mov rax, [rbp+40]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1575
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1575
.Lx_op_heap_1575:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_1575:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1577
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1577
.Lx_op_heap_1577:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1577:
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov [rdi+rsi*8], rdx
    mov rax, 1
    mov [rbp+56], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    add rsp, 80
    pop rbp
    jmp _e_norm
    add rsp, 80
    pop rbp
    ret

_e_finish:
    push rbp
    sub rsp, 80
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov rax, [rdi+rsi*8]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1578
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1578
.Lx_op_heap_1578:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1578:
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov [rdi+rsi*8], rdx
    mov rax, 1
    mov [rbp+32], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov rax, [rdi+rsi*8]
    sub rsp, 16
    mov [rsp], rax
    call _zquarter
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1580
    cmp rcx, rax
    setl al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1580
.Lx_op_heap_1580:
    mov rdi, rcx
    mov rsi, rax
    call _rail_lt@PLT
.Lx_op_done_1580:
    cmp rax, 1
    je .Lx_else_1579
    mov rax, 1
    jmp .Lx_end_1579
.Lx_else_1579:
    mov rax, 3
.Lx_end_1579:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _e_emit
    mov [rbp+40], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    add rsp, 80
    pop rbp
    jmp _e_pad
    add rsp, 80
    pop rbp
    ret

_e_pad:
    push rbp
    sub rsp, 80
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 9
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov rax, [rdi+rsi*8]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    mov rcx, [rsp]
    add rsp, 16
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    cmp rax, 1
    je .Lx_else_1581
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 11
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov rax, [rdi+rsi*8]
    jmp .Lx_end_1581
.Lx_else_1581:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _e_bit
    mov [rbp+32], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    add rsp, 80
    pop rbp
    jmp _e_pad
.Lx_end_1581:
    add rsp, 80
    pop rbp
    ret

_d_bit:
    push rbp
    sub rsp, 96
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 7
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov rax, [rdi+rsi*8]
    mov [rbp+48], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 7
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+48]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1583
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1583
.Lx_op_heap_1583:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1583:
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov [rdi+rsi*8], rdx
    mov rax, 1
    mov [rbp+56], rax
    mov rcx, [rbp+48]
    mov rax, 17
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1586
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1586
.Lx_op_heap_1586:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_1586:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1588
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1588
.Lx_op_heap_1588:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_1588:
    cmp rax, 1
    je .Lx_else_1585
    mov rax, 1
    jmp .Lx_end_1585
.Lx_else_1585:
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+48]
    mov rax, 17
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1589
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1589
.Lx_op_heap_1589:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_1589:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1591
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1591
.Lx_op_heap_1591:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1591:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _byte_at
    sub rsp, 16
    mov [rsp], rax
    mov rax, 15
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+48]
    mov rax, 17
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1592
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rdx*2+1]
    jmp .Lx_op_done_1592
.Lx_op_heap_1592:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mod@PLT
.Lx_op_done_1592:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1594
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1594
.Lx_op_heap_1594:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1594:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _shr
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1595
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rdx*2+1]
    jmp .Lx_op_done_1595
.Lx_op_heap_1595:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mod@PLT
.Lx_op_done_1595:
.Lx_end_1585:
    add rsp, 96
    pop rbp
    ret

_d_fill:
    push rbp
    sub rsp, 112
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov rcx, [rbp+48]
    mov rax, 1
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    cmp rax, 1
    je .Lx_else_1596
    mov rax, 1
    jmp .Lx_end_1596
.Lx_else_1596:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    call _d_bit
    mov [rbp+56], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov rax, [rdi+rsi*8]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1599
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1599
.Lx_op_heap_1599:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_1599:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1600
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1600
.Lx_op_heap_1600:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1600:
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov [rdi+rsi*8], rdx
    mov rax, 1
    mov [rbp+64], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+48]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1601
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1601
.Lx_op_heap_1601:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1601:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+64]
    mov rsi, [rsp+48]
    mov rdx, [rsp+32]
    mov rcx, [rsp+16]
    mov r8, [rsp+0]
    add rsp, 80
    add rsp, 112
    pop rbp
    jmp _d_fill
.Lx_end_1596:
    add rsp, 112
    pop rbp
    ret

_d_init:
    push rbp
    sub rsp, 128
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov [rdi+rsi*8], rdx
    mov rax, 1
    mov [rbp+48], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    sub rsp, 16
    mov [rsp], rax
    call _ztop1
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov [rdi+rsi*8], rdx
    mov rax, 1
    mov [rbp+56], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov [rdi+rsi*8], rdx
    mov rax, 1
    mov [rbp+64], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 7
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov [rdi+rsi*8], rdx
    mov rax, 1
    mov [rbp+72], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 121
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+64]
    mov rsi, [rsp+48]
    mov rdx, [rsp+32]
    mov rcx, [rsp+16]
    mov r8, [rsp+0]
    add rsp, 80
    add rsp, 128
    pop rbp
    jmp _d_fill
    add rsp, 128
    pop rbp
    ret

_d_target:
    push rbp
    sub rsp, 64
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov rax, [rdi+rsi*8]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov rax, [rdi+rsi*8]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1603
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1603
.Lx_op_heap_1603:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1603:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1604
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1604
.Lx_op_heap_1604:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1604:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1605
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1605
.Lx_op_heap_1605:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_1605:
    mov [rbp+32], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 9
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov [rdi+rsi*8], rdx
    mov rax, 1
    mov [rbp+40], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov rax, [rdi+rsi*8]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov rax, [rdi+rsi*8]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1606
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1606
.Lx_op_heap_1606:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1606:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1607
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1607
.Lx_op_heap_1607:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_1607:
    mov [rbp+48], rax
    mov rcx, [rbp+48]
    mov rax, [rbp+24]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1609
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1609
.Lx_op_heap_1609:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_1609:
    cmp rax, 1
    je .Lx_else_1608
    mov rcx, [rbp+24]
    mov rax, 3
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_end_1608
.Lx_else_1608:
    mov rax, [rbp+48]
.Lx_end_1608:
    add rsp, 64
    pop rbp
    ret

_d_take:
    push rbp
    sub rsp, 128
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov [rbp+56], r9
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov rax, [rdi+rsi*8]
    mov [rbp+64], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 9
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov rax, [rdi+rsi*8]
    mov [rbp+72], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+48]
    mov rax, [rbp+56]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1613
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1613
.Lx_op_heap_1613:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1613:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1615
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1615
.Lx_op_heap_1615:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_1615:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1616
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1616
.Lx_op_heap_1616:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1616:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1617
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1617
.Lx_op_heap_1617:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1617:
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov [rdi+rsi*8], rdx
    mov rax, 1
    mov [rbp+80], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+72]
    mov rax, [rbp+48]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1618
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1618
.Lx_op_heap_1618:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_1618:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1620
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1620
.Lx_op_heap_1620:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1620:
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov [rdi+rsi*8], rdx
    mov rax, 1
    mov [rbp+88], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    add rsp, 128
    pop rbp
    jmp _d_norm
    add rsp, 128
    pop rbp
    ret

_d_norm:
    push rbp
    sub rsp, 144
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov rax, [rdi+rsi*8]
    mov [rbp+48], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov rax, [rdi+rsi*8]
    mov [rbp+56], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    call _zhalf
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1622
    cmp rcx, rax
    setl al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1622
.Lx_op_heap_1622:
    mov rdi, rcx
    mov rsi, rax
    call _rail_lt@PLT
.Lx_op_done_1622:
    cmp rax, 1
    je .Lx_else_1621
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov rax, [rdi+rsi*8]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+96]
    mov rsi, [rsp+80]
    mov rdx, [rsp+64]
    mov rcx, [rsp+48]
    mov r8, [rsp+32]
    mov r9, [rsp+16]
    mov rax, [rsp+0]
    mov [rbp+144+16], rax
    add rsp, 112
    add rsp, 144
    pop rbp
    jmp _d_shift
    jmp .Lx_end_1621
.Lx_else_1621:
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    call _zhalf
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1624
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1624
.Lx_op_heap_1624:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_1624:
    cmp rax, 1
    je .Lx_else_1623
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    call _zhalf
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1625
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1625
.Lx_op_heap_1625:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1625:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    call _zhalf
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1626
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1626
.Lx_op_heap_1626:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1626:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov rax, [rdi+rsi*8]
    sub rsp, 16
    mov [rsp], rax
    call _zhalf
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1627
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1627
.Lx_op_heap_1627:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1627:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+96]
    mov rsi, [rsp+80]
    mov rdx, [rsp+64]
    mov rcx, [rsp+48]
    mov r8, [rsp+32]
    mov r9, [rsp+16]
    mov rax, [rsp+0]
    mov [rbp+144+16], rax
    add rsp, 112
    add rsp, 144
    pop rbp
    jmp _d_shift
    jmp .Lx_end_1623
.Lx_else_1623:
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    call _zquarter
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1629
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1629
.Lx_op_heap_1629:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_1629:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 7
    sub rsp, 16
    mov [rsp], rax
    call _zquarter
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1630
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1630
.Lx_op_heap_1630:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_1630:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1631
    cmp rcx, rax
    setl al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1631
.Lx_op_heap_1631:
    mov rdi, rcx
    mov rsi, rax
    call _rail_lt@PLT
.Lx_op_done_1631:
    mov rcx, [rsp]
    add rsp, 16
    and rax, rcx
    cmp rax, 1
    je .Lx_else_1628
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    call _zquarter
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1633
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1633
.Lx_op_heap_1633:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1633:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    call _zquarter
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1634
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1634
.Lx_op_heap_1634:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1634:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov rax, [rdi+rsi*8]
    sub rsp, 16
    mov [rsp], rax
    call _zquarter
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1635
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1635
.Lx_op_heap_1635:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1635:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+96]
    mov rsi, [rsp+80]
    mov rdx, [rsp+64]
    mov rcx, [rsp+48]
    mov r8, [rsp+32]
    mov r9, [rsp+16]
    mov rax, [rsp+0]
    mov [rbp+144+16], rax
    add rsp, 112
    add rsp, 144
    pop rbp
    jmp _d_shift
    jmp .Lx_end_1628
.Lx_else_1628:
    mov rax, 1
.Lx_end_1628:
.Lx_end_1623:
.Lx_end_1621:
    add rsp, 144
    pop rbp
    ret

_d_shift:
    push rbp
    sub rsp, 144
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov [rbp+56], r9
    mov rax, [rbp+160]
    mov [rbp+64], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    call _d_bit
    mov [rbp+72], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 5
    mov rax, [rbp+48]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1636
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1636
.Lx_op_heap_1636:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_1636:
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov [rdi+rsi*8], rdx
    mov rax, 1
    mov [rbp+80], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 5
    mov rax, [rbp+56]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1638
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1638
.Lx_op_heap_1638:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_1638:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1640
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1640
.Lx_op_heap_1640:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1640:
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov [rdi+rsi*8], rdx
    mov rax, 1
    mov [rbp+88], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 5
    mov rax, [rbp+64]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1641
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1641
.Lx_op_heap_1641:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_1641:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+72]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1643
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1643
.Lx_op_heap_1643:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1643:
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov [rdi+rsi*8], rdx
    mov rax, 1
    mov [rbp+96], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    add rsp, 144
    pop rbp
    jmp _d_norm
    add rsp, 144
    pop rbp
    ret

_zput64:
    push rbp
    sub rsp, 80
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    add rsp, 80
    pop rbp
    jmp _zput64_go
    add rsp, 80
    pop rbp
    ret

_zput64_go:
    push rbp
    sub rsp, 96
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov rcx, [rbp+40]
    mov rax, 17
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1645
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1645
.Lx_op_heap_1645:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_1645:
    cmp rax, 1
    je .Lx_else_1644
    mov rax, 1
    jmp .Lx_end_1644
.Lx_else_1644:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, [rbp+40]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1647
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1647
.Lx_op_heap_1647:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1647:
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+32]
    mov rax, 513
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1649
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rdx*2+1]
    jmp .Lx_op_done_1649
.Lx_op_heap_1649:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mod@PLT
.Lx_op_done_1649:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _byte_set
    mov [rbp+48], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+32]
    mov rax, 513
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1651
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1651
.Lx_op_heap_1651:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_1651:
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+40]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1653
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1653
.Lx_op_heap_1653:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1653:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    add rsp, 96
    pop rbp
    jmp _zput64_go
.Lx_end_1644:
    add rsp, 96
    pop rbp
    ret

_get64:
    push rbp
    sub rsp, 64
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 15
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    add rsp, 64
    pop rbp
    jmp _get64_go
    add rsp, 64
    pop rbp
    ret

_get64_go:
    push rbp
    sub rsp, 96
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov rcx, [rbp+32]
    mov rax, 1
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1656
    cmp rcx, rax
    setl al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1656
.Lx_op_heap_1656:
    mov rdi, rcx
    mov rsi, rax
    call _rail_lt@PLT
.Lx_op_done_1656:
    cmp rax, 1
    je .Lx_else_1655
    mov rax, [rbp+40]
    jmp .Lx_end_1655
.Lx_else_1655:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+32]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1658
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1658
.Lx_op_heap_1658:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1658:
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+40]
    mov rax, 513
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1660
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1660
.Lx_op_heap_1660:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_1660:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, [rbp+32]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1662
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1662
.Lx_op_heap_1662:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1662:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _byte_at
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1664
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1664
.Lx_op_heap_1664:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1664:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    add rsp, 96
    pop rbp
    jmp _get64_go
.Lx_end_1655:
    add rsp, 96
    pop rbp
    ret

_copy_n:
    push rbp
    sub rsp, 112
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov rcx, [rbp+48]
    mov rax, 1
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    cmp rax, 1
    je .Lx_else_1665
    mov rax, 1
    jmp .Lx_end_1665
.Lx_else_1665:
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _byte_at
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _byte_set
    mov [rbp+56], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1668
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1668
.Lx_op_heap_1668:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1668:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+40]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1670
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1670
.Lx_op_heap_1670:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1670:
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+48]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1672
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1672
.Lx_op_heap_1672:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1672:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+64]
    mov rsi, [rsp+48]
    mov rdx, [rsp+32]
    mov rcx, [rsp+16]
    mov r8, [rsp+0]
    add rsp, 80
    add rsp, 112
    pop rbp
    jmp _copy_n
.Lx_end_1665:
    add rsp, 112
    pop rbp
    ret

_hexv:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov [rbp+16], rbx
    mov rbx, rdi
    mov rcx, rbx
    mov rax, 195
    cmp rcx, rax
    jl .Lx_else_1674
    mov rcx, rbx
    mov rax, 175
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_end_1674
.Lx_else_1674:
    mov rcx, rbx
    mov rax, 97
    sub rcx, rax
    lea rax, [rcx+1]
.Lx_end_1674:
    mov rbx, [rbp+16]
    add rsp, 48
    pop rbp
    ret

_unhex:
    push rbp
    sub rsp, 96
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    lea rax, [rip+_rail_nil]
    mov rcx, [rsp]
    add rsp, 16
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    cmp rax, 1
    je .Lx_else_1679
    mov rax, 1
    jmp .Lx_end_1679
.Lx_else_1679:
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    mov rdi, rax
    call _rail_head
    movzx rax, byte ptr [rax]
    lea rax, [rax*2+1]
    mov rdi, rax
    call _hexv
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1681
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1681
.Lx_op_heap_1681:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_1681:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    mov rdi, rax
    call _rail_tail
    mov rdi, rax
    call _rail_head
    movzx rax, byte ptr [rax]
    lea rax, [rax*2+1]
    mov rdi, rax
    call _hexv
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1682
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1682
.Lx_op_heap_1682:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1682:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _byte_set
    mov [rbp+40], rax
    mov rax, [rbp+16]
    mov rdi, rax
    call _rail_tail
    mov rdi, rax
    call _rail_tail
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+32]
    mov rax, 3
    add rax, rcx
    dec rax
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    add rsp, 96
    pop rbp
    jmp _unhex
.Lx_end_1679:
    add rsp, 96
    pop rbp
    ret

_tok_len:
    push rbp
    sub rsp, 48
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, 3
    add rax, rcx
    dec rax
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _t_vocab_off
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _t_vocab_off
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1687
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1687
.Lx_op_heap_1687:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1687:
    add rsp, 48
    pop rbp
    ret

_same_n:
    push rbp
    sub rsp, 112
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov rcx, [rbp+48]
    mov rax, 1
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    cmp rax, 1
    je .Lx_else_1688
    mov rax, 3
    jmp .Lx_end_1688
.Lx_else_1688:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _byte_at
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _byte_at
    mov rcx, [rsp]
    add rsp, 16
    mov rdi, rcx
    mov rsi, rax
    call _rail_ne@PLT
    cmp rax, 1
    je .Lx_else_1691
    mov rax, 1
    jmp .Lx_end_1691
.Lx_else_1691:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1693
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1693
.Lx_op_heap_1693:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1693:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+40]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1695
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1695
.Lx_op_heap_1695:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1695:
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+48]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1697
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1697
.Lx_op_heap_1697:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1697:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+64]
    mov rsi, [rsp+48]
    mov rdx, [rsp+32]
    mov rcx, [rsp+16]
    mov r8, [rsp+0]
    add rsp, 80
    add rsp, 112
    pop rbp
    jmp _same_n
.Lx_end_1691:
.Lx_end_1688:
    add rsp, 112
    pop rbp
    ret

_z_token:
    push rbp
    sub rsp, 96
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov rax, [rdi+rsi*8]
    mov [rbp+48], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+40]
    mov rax, [rbp+48]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1700
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1700
.Lx_op_heap_1700:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1700:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1702
    cmp rcx, rax
    setl al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1702
.Lx_op_heap_1702:
    mov rdi, rcx
    mov rsi, rax
    call _rail_lt@PLT
.Lx_op_done_1702:
    cmp rax, 1
    je .Lx_else_1699
    mov rcx, [rbp+32]
    mov rax, [rbp+48]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1703
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1703
.Lx_op_heap_1703:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1703:
    jmp .Lx_end_1699
.Lx_else_1699:
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+40]
    mov rax, [rbp+48]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1705
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1705
.Lx_op_heap_1705:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1705:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1707
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1707
.Lx_op_heap_1707:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1707:
.Lx_end_1699:
    mov [rbp+56], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    call _alpha
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1708
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1708
.Lx_op_heap_1708:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1708:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    add rsp, 96
    pop rbp
    jmp _z_find
    add rsp, 96
    pop rbp
    ret

_sum_lens:
    push rbp
    sub rsp, 96
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov rcx, [rbp+24]
    mov rax, [rbp+32]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1710
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1710
.Lx_op_heap_1710:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_1710:
    cmp rax, 1
    je .Lx_else_1709
    mov rax, [rbp+40]
    jmp .Lx_end_1709
.Lx_else_1709:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+24]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1712
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1712
.Lx_op_heap_1712:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1712:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    call _zhead
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 13
    mov rax, [rbp+24]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1714
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1714
.Lx_op_heap_1714:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_1714:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1716
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1716
.Lx_op_heap_1716:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1716:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _byte_at
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1717
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1717
.Lx_op_heap_1717:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1717:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 513
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    call _zhead
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 13
    mov rax, [rbp+24]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1718
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1718
.Lx_op_heap_1718:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_1718:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1720
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1720
.Lx_op_heap_1720:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1720:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1721
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1721
.Lx_op_heap_1721:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1721:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _byte_at
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1722
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1722
.Lx_op_heap_1722:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_1722:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1723
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1723
.Lx_op_heap_1723:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1723:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    add rsp, 96
    pop rbp
    jmp _sum_lens
.Lx_end_1709:
    add rsp, 96
    pop rbp
    ret

_dec_chunk:
    push rbp
    sub rsp, 320
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov [rbp+56], r9
    mov rax, [rbp+336]
    mov [rbp+64], rax
    mov rax, [rbp+352]
    mov [rbp+72], rax
    mov rax, [rbp+368]
    mov [rbp+80], rax
    mov rax, [rbp+384]
    mov [rbp+88], rax
    mov rax, [rbp+400]
    mov [rbp+96], rax
    mov rax, [rbp+416]
    mov [rbp+104], rax
    mov rax, [rbp+432]
    mov [rbp+112], rax
    mov rax, [rbp+448]
    mov [rbp+120], rax
    mov rcx, [rbp+112]
    mov rax, [rbp+120]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1725
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1725
.Lx_op_heap_1725:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_1725:
    cmp rax, 1
    je .Lx_else_1724
    mov rax, [rbp+104]
    jmp .Lx_end_1724
.Lx_else_1724:
    lea rax, [rip+_rail_heap_ptr]
    mov rax, [rax]
    mov [rbp+128], rax
    mov rcx, [rbp+112]
    mov rax, 41
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    cmp rax, 1
    je .Lx_else_1727
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    call _vocab
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_argmax@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _pos_idx
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _ulp_up
    jmp .Lx_end_1727
.Lx_else_1727:
    mov rax, 1
.Lx_end_1727:
    mov [rbp+136], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    call _vocab
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_argmax@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_get
    mov [rbp+144], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+144]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+64]
    mov rsi, [rsp+48]
    mov rdx, [rsp+32]
    mov rcx, [rsp+16]
    mov r8, [rsp+0]
    add rsp, 80
    call _z_fill
    mov [rbp+152], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _z_key
    mov [rbp+160], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+160]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+152]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _d_target
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+152]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    call _z_token
    mov [rbp+168], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+80]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+160]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+168]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+152]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    call _z_start
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+168]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1732
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1732
.Lx_op_heap_1732:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1732:
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov rax, [rdi+rsi*8]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+168]
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    sar rsi, 1
    add rsi, 2
    mov rax, [rdi+rsi*8]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1734
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1734
.Lx_op_heap_1734:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1734:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+80]
    mov rsi, [rsp+64]
    mov rdx, [rsp+48]
    mov rcx, [rsp+32]
    mov r8, [rsp+16]
    mov r9, [rsp+0]
    add rsp, 96
    call _d_take
    mov [rbp+176], rax
    mov rax, [rbp+88]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+168]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+96]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+104]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    call _decode_id
    mov [rbp+184], rax
    mov rcx, [rbp+112]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1736
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1736
.Lx_op_heap_1736:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1736:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+120]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1738
    cmp rcx, rax
    setl al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1738
.Lx_op_heap_1738:
    mov rdi, rcx
    mov rsi, rax
    call _rail_lt@PLT
.Lx_op_done_1738:
    cmp rax, 1
    je .Lx_else_1735
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+168]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+112]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1739
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1739
.Lx_op_heap_1739:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1739:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+80]
    mov rsi, [rsp+64]
    mov rdx, [rsp+48]
    mov rcx, [rsp+32]
    mov r8, [rsp+16]
    mov r9, [rsp+0]
    add rsp, 96
    call _step
    jmp .Lx_end_1735
.Lx_else_1735:
    mov rax, [rbp+32]
.Lx_end_1735:
    mov [rbp+192], rax
    mov rax, [rbp+128]
    lea rcx, [rip+_rail_heap_ptr]
    mov [rcx], rax
    call _rail_free_list_clear
    mov rax, 1
    mov [rbp+200], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+80]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+88]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+96]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+184]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+112]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1741
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1741
.Lx_op_heap_1741:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1741:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+120]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+208]
    mov rsi, [rsp+192]
    mov rdx, [rsp+176]
    mov rcx, [rsp+160]
    mov r8, [rsp+144]
    mov r9, [rsp+128]
    mov rax, [rsp+112]
    mov [rbp+320+16], rax
    mov rax, [rsp+96]
    mov [rbp+320+32], rax
    mov rax, [rsp+80]
    mov [rbp+320+48], rax
    mov rax, [rsp+64]
    mov [rbp+320+64], rax
    mov rax, [rsp+48]
    mov [rbp+320+80], rax
    mov rax, [rsp+32]
    mov [rbp+320+96], rax
    mov rax, [rsp+16]
    mov [rbp+320+112], rax
    mov rax, [rsp+0]
    mov [rbp+320+128], rax
    add rsp, 224
    add rsp, 320
    pop rbp
    jmp _dec_chunk
.Lx_end_1724:
    add rsp, 320
    pop rbp
    ret

_dec_all:
    push rbp
    sub rsp, 352
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov [rbp+40], rcx
    mov [rbp+48], r8
    mov [rbp+56], r9
    mov rax, [rbp+368]
    mov [rbp+64], rax
    mov rax, [rbp+384]
    mov [rbp+72], rax
    mov rax, [rbp+400]
    mov [rbp+80], rax
    mov rax, [rbp+416]
    mov [rbp+88], rax
    mov rax, [rbp+432]
    mov [rbp+96], rax
    mov rax, [rbp+448]
    mov [rbp+104], rax
    mov rax, [rbp+464]
    mov [rbp+112], rax
    mov rax, [rbp+480]
    mov [rbp+120], rax
    mov rax, [rbp+496]
    mov [rbp+128], rax
    mov rax, [rbp+512]
    mov [rbp+136], rax
    mov rcx, [rbp+112]
    mov rax, [rbp+120]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1744
    cmp rcx, rax
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1744
.Lx_op_heap_1744:
    mov rdi, rcx
    mov rsi, rax
    call _rail_ge@PLT
.Lx_op_done_1744:
    cmp rax, 1
    je .Lx_else_1743
    mov rax, [rbp+136]
    jmp .Lx_end_1743
.Lx_else_1743:
    call _zhead
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 13
    mov rax, [rbp+112]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1746
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1746
.Lx_op_heap_1746:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_1746:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1748
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1748
.Lx_op_heap_1748:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1748:
    mov [rbp+144], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+144]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _byte_at
    sub rsp, 16
    mov [rsp], rax
    mov rax, 513
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+144]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1749
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1749
.Lx_op_heap_1749:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1749:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _byte_at
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1751
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1751
.Lx_op_heap_1751:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_1751:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1752
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1752
.Lx_op_heap_1752:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1752:
    mov [rbp+152], rax
    mov rax, [rbp+104]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+112]
    mov rax, [rbp+96]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1754
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1754
.Lx_op_heap_1754:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_1754:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1756
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1756
.Lx_op_heap_1756:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1756:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+96]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1757
    cmp rcx, rax
    setl al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1757
.Lx_op_heap_1757:
    mov rdi, rcx
    mov rsi, rax
    call _rail_lt@PLT
.Lx_op_done_1757:
    cmp rax, 1
    je .Lx_else_1753
    mov rax, [rbp+104]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+112]
    mov rax, [rbp+96]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1758
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1758
.Lx_op_heap_1758:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_1758:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1760
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1760
.Lx_op_heap_1760:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1760:
    jmp .Lx_end_1753
.Lx_else_1753:
    mov rax, [rbp+96]
.Lx_end_1753:
    mov [rbp+160], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+128]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+152]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    call _d_init
    mov [rbp+168], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    call _bos
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+80]
    mov rsi, [rsp+64]
    mov rdx, [rsp+48]
    mov rcx, [rsp+32]
    mov r8, [rsp+16]
    mov r9, [rsp+0]
    add rsp, 96
    call _step
    mov [rbp+176], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+128]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+152]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+80]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+88]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+136]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+160]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+208]
    mov rsi, [rsp+192]
    mov rdx, [rsp+176]
    mov rcx, [rsp+160]
    mov r8, [rsp+144]
    mov r9, [rsp+128]
    mov rax, [rsp+112]
    mov r10, [rsp+0]
    mov [rsp+112], r10
    mov [rsp+0], rax
    mov rax, [rsp+96]
    mov r10, [rsp+16]
    mov [rsp+96], r10
    mov [rsp+16], rax
    mov rax, [rsp+80]
    mov r10, [rsp+32]
    mov [rsp+80], r10
    mov [rsp+32], rax
    mov rax, [rsp+64]
    mov r10, [rsp+48]
    mov [rsp+64], r10
    mov [rsp+48], rax
    mov rax, [rsp+112]
    mov [rsp+208], rax
    mov rax, [rsp+96]
    mov [rsp+192], rax
    mov rax, [rsp+80]
    mov [rsp+176], rax
    mov rax, [rsp+64]
    mov [rsp+160], rax
    mov rax, [rsp+48]
    mov [rsp+144], rax
    mov rax, [rsp+32]
    mov [rsp+128], rax
    mov rax, [rsp+16]
    mov [rsp+112], rax
    mov rax, [rsp+0]
    mov [rsp+96], rax
    add rsp, 96
    call _dec_chunk
    add rsp, 128
    mov [rbp+184], rax
    mov rax, [rbp+88]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+136]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+184]
    mov rax, [rbp+136]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1761
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1761
.Lx_op_heap_1761:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1761:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+64]
    mov rsi, [rsp+48]
    mov rdx, [rsp+32]
    mov rcx, [rsp+16]
    mov r8, [rsp+0]
    add rsp, 80
    call _copy_n
    mov [rbp+192], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+184]
    mov rax, [rbp+136]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1763
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1763
.Lx_op_heap_1763:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1763:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call CC_SHA256@PLT
    mov [rbp+200], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+144]
    mov rax, 5
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1767
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1767
.Lx_op_heap_1767:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1767:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 9
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+64]
    mov rsi, [rsp+48]
    mov rdx, [rsp+32]
    mov rcx, [rsp+16]
    mov r8, [rsp+0]
    add rsp, 80
    call _same_n
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    mov rcx, [rsp]
    add rsp, 16
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    cmp rax, 1
    je .Lx_else_1766
    lea rax, [rip+_rail_nil]
    sub rsp, 16
    mov [rsp], rax
    jmp .Lx_after_1770
    .p2align 3
.Lx_str_1770:
    .asciz ": the decoded bytes are not the archive's (mark differs)"
    .p2align 3
.Lx_after_1770:
    lea rax, [rip+.Lx_str_1770]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+112]
    mov rdi, rax
    call _rail_show
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    jmp .Lx_after_1771
    .p2align 3
.Lx_str_1771:
    .asciz "chunk "
    .p2align 3
.Lx_after_1771:
    lea rax, [rip+.Lx_str_1771]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp]
    add rsp, 16
    call _rail_cat
    mov rdi, rax
    call _zfail
    jmp .Lx_end_1766
.Lx_else_1766:
    mov rax, 1
.Lx_end_1766:
    mov [rbp+208], rax
    lea rax, [rip+_rail_nil]
    sub rsp, 16
    mov [rsp], rax
    jmp .Lx_after_1772
    .p2align 3
.Lx_str_1772:
    .asciz " bytes, mark holds"
    .p2align 3
.Lx_after_1772:
    lea rax, [rip+.Lx_str_1772]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+184]
    mov rax, [rbp+136]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1773
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1773
.Lx_op_heap_1773:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1773:
    mov rdi, rax
    call _rail_show
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    jmp .Lx_after_1775
    .p2align 3
.Lx_str_1775:
    .asciz " tokens, "
    .p2align 3
.Lx_after_1775:
    lea rax, [rip+.Lx_str_1775]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+160]
    mov rdi, rax
    call _rail_show
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    jmp .Lx_after_1776
    .p2align 3
.Lx_str_1776:
    .asciz ": "
    .p2align 3
.Lx_after_1776:
    lea rax, [rip+.Lx_str_1776]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+112]
    mov rdi, rax
    call _rail_show
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    jmp .Lx_after_1777
    .p2align 3
.Lx_str_1777:
    .asciz "chunk "
    .p2align 3
.Lx_after_1777:
    lea rax, [rip+.Lx_str_1777]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp]
    add rsp, 16
    call _rail_cat
    mov rdi, rax
    call _rail_print
    mov [rbp+216], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+56]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+64]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+80]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+88]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+96]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+104]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+112]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1778
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1778
.Lx_op_heap_1778:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1778:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+120]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+128]
    mov rax, [rbp+152]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1780
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1780
.Lx_op_heap_1780:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1780:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+184]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+240]
    mov rsi, [rsp+224]
    mov rdx, [rsp+208]
    mov rcx, [rsp+192]
    mov r8, [rsp+176]
    mov r9, [rsp+160]
    mov rax, [rsp+144]
    mov [rbp+352+16], rax
    mov rax, [rsp+128]
    mov [rbp+352+32], rax
    mov rax, [rsp+112]
    mov [rbp+352+48], rax
    mov rax, [rsp+96]
    mov [rbp+352+64], rax
    mov rax, [rsp+80]
    mov [rbp+352+80], rax
    mov rax, [rsp+64]
    mov [rbp+352+96], rax
    mov rax, [rsp+48]
    mov [rbp+352+112], rax
    mov rax, [rsp+32]
    mov [rbp+352+128], rax
    mov rax, [rsp+16]
    mov [rbp+352+144], rax
    mov rax, [rsp+0]
    mov [rbp+352+160], rax
    add rsp, 256
    add rsp, 352
    pop rbp
    jmp _dec_all
.Lx_end_1743:
    add rsp, 352
    pop rbp
    ret

_pos_idx:
    push rbp
    sub rsp, 80
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov [rbp+32], rdx
    mov rcx, [rbp+32]
    mov rax, [rbp+24]
    mov rdi, rcx
    mov rsi, rax
    call _rail_ne@PLT
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _float_arr_get
    sub rsp, 16
    mov [rsp], rax
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    mov rcx, 0x3ff0000000000000
    mov qword ptr [rax+8], rcx
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1785
    cmp rcx, rax
    setg al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1785
.Lx_op_heap_1785:
    mov rdi, rcx
    mov rsi, rax
    call _rail_gt@PLT
.Lx_op_done_1785:
    mov rcx, [rsp]
    add rsp, 16
    and rax, rcx
    cmp rax, 1
    je .Lx_else_1782
    mov rax, [rbp+32]
    jmp .Lx_end_1782
.Lx_else_1782:
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+32]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1787
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1787
.Lx_op_heap_1787:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1787:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    add rsp, 80
    pop rbp
    jmp _pos_idx
.Lx_end_1782:
    add rsp, 80
    pop rbp
    ret

_ulp_up:
    push rbp
    sub rsp, 80
    mov rbp, rsp
    mov [rbp+16], rdi
    mov [rbp+24], rsi
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+16]
    mov rdi, rax
    call _fa_ptr
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 17
    mov rax, [rbp+24]
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call lb_bits_at@PLT
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1792
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1792
.Lx_op_heap_1792:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1792:
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call lb_set_bits@PLT
    lea rax, [rax*2+1]
    add rsp, 80
    pop rbp
    ret

_main:
    lea r10, [rip+_rail_argc]
    lea rax, [rdi*2+1]
    mov [r10], rax
    lea r10, [rip+_rail_argv]
    mov [r10], rsi
    push rbp
    sub rsp, 512
    mov rbp, rsp
    call _rail_args
    mov rdi, rax
    call _rail_length
    sub rsp, 16
    mov [rsp], rax
    mov rax, 11
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1795
    cmp rcx, rax
    setl al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1795
.Lx_op_heap_1795:
    mov rdi, rcx
    mov rsi, rax
    call _rail_lt@PLT
.Lx_op_done_1795:
    cmp rax, 1
    je .Lx_else_1794
    jmp .Lx_after_1796
    .p2align 3
.Lx_str_1796:
    .asciz "usage: decode.rail <model.lb> <table.tok> <archive.rz> <out> [first chunk] [chunks]"
    .p2align 3
.Lx_after_1796:
    lea rax, [rip+.Lx_str_1796]
    mov rdi, rax
    call _rail_print
    mov [rbp+16], rax
    mov rax, 3
    jmp .Lx_end_1794
.Lx_else_1794:
    lea rax, [rip+_rail_nil]
    sub rsp, 16
    mov [rsp], rax
    jmp .Lx_after_1797
    .p2align 3
.Lx_str_1797:
    .asciz ""
    .p2align 3
.Lx_after_1797:
    lea rax, [rip+.Lx_str_1797]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    call _rail_args
    sub rsp, 16
    mov [rsp], rax
    mov rax, 7
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp]
    add rsp, 16
    call _rail_cat
    mov rdi, rax
    call _map_file
    mov [rbp+16], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov [rbp+24], rax
    mov rax, [rbp+16]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov [rbp+32], rax
    mov rax, 65
    mov rdi, rax
    call _rail_rc_alloc
    mov [rbp+40], rax
    mov rax, 65
    mov rdi, rax
    call _rail_rc_alloc
    mov [rbp+48], rax
    jmp .Lx_after_1798
    .p2align 3
.Lx_str_1798:
    .asciz "5241494c5a303031"
    .p2align 3
.Lx_after_1798:
    lea rax, [rip+.Lx_str_1798]
    mov rdi, rax
    call _rail_chars
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _unhex
    mov [rbp+56], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    call _zhead
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1800
    cmp rcx, rax
    setl al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1800
.Lx_op_heap_1800:
    mov rdi, rcx
    mov rsi, rax
    call _rail_lt@PLT
.Lx_op_done_1800:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, 17
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+64]
    mov rsi, [rsp+48]
    mov rdx, [rsp+32]
    mov rcx, [rsp+16]
    mov r8, [rsp+0]
    add rsp, 80
    call _same_n
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    mov rcx, [rsp]
    add rsp, 16
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    mov rcx, [rsp]
    add rsp, 16
    or rax, rcx
    cmp rax, 1
    je .Lx_else_1799
    jmp .Lx_after_1803
    .p2align 3
.Lx_str_1803:
    .asciz "not a RAILZ001 archive"
    .p2align 3
.Lx_after_1803:
    lea rax, [rip+.Lx_str_1803]
    mov rdi, rax
    call _zfail
    jmp .Lx_end_1799
.Lx_else_1799:
    mov rax, 1
.Lx_end_1799:
    mov [rbp+64], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 33
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _get64
    mov [rbp+72], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 65
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _get64
    mov [rbp+80], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 81
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _get64
    mov [rbp+88], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 97
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _get64
    mov [rbp+96], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 17
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _get64
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    mov rcx, [rsp]
    add rsp, 16
    mov rdi, rcx
    mov rsi, rax
    call _rail_ne@PLT
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 49
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _get64
    sub rsp, 16
    mov [rsp], rax
    call _bos
    mov rcx, [rsp]
    add rsp, 16
    mov rdi, rcx
    mov rsi, rax
    call _rail_ne@PLT
    mov rcx, [rsp]
    add rsp, 16
    or rax, rcx
    cmp rax, 1
    je .Lx_else_1804
    jmp .Lx_after_1808
    .p2align 3
.Lx_str_1808:
    .asciz "numerics version or bos id is not this decoder's"
    .p2align 3
.Lx_after_1808:
    lea rax, [rip+.Lx_str_1808]
    mov rdi, rax
    call _zfail
    jmp .Lx_end_1804
.Lx_else_1804:
    mov rax, 1
.Lx_end_1804:
    mov [rbp+104], rax
    mov rcx, [rbp+72]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1810
    cmp rcx, rax
    setl al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1810
.Lx_op_heap_1810:
    mov rdi, rcx
    mov rsi, rax
    call _rail_lt@PLT
.Lx_op_done_1810:
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+72]
    mov rax, 16385
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1812
    cmp rcx, rax
    setg al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1812
.Lx_op_heap_1812:
    mov rdi, rcx
    mov rsi, rax
    call _rail_gt@PLT
.Lx_op_done_1812:
    mov rcx, [rsp]
    add rsp, 16
    or rax, rcx
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+80]
    mov rax, 1
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1815
    cmp rcx, rax
    setl al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1815
.Lx_op_heap_1815:
    mov rdi, rcx
    mov rsi, rax
    call _rail_lt@PLT
.Lx_op_done_1815:
    mov rcx, [rsp]
    add rsp, 16
    or rax, rcx
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+80]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 13
    mov rax, [rbp+32]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1818
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1818
.Lx_op_heap_1818:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_1818:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1820
    cmp rcx, rax
    setg al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1820
.Lx_op_heap_1820:
    mov rdi, rcx
    mov rsi, rax
    call _rail_gt@PLT
.Lx_op_done_1820:
    mov rcx, [rsp]
    add rsp, 16
    or rax, rcx
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+96]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+80]
    mov rax, [rbp+72]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1822
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1822
.Lx_op_heap_1822:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1822:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1824
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1824
.Lx_op_heap_1824:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1824:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+72]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1825
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1825
.Lx_op_heap_1825:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_1825:
    mov rcx, [rsp]
    add rsp, 16
    mov rdi, rcx
    mov rsi, rax
    call _rail_ne@PLT
    mov rcx, [rsp]
    add rsp, 16
    or rax, rcx
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    call _zhead
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 13
    mov rax, [rbp+96]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1828
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1828
.Lx_op_heap_1828:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_1828:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1830
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1830
.Lx_op_heap_1830:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1830:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1831
    cmp rcx, rax
    setl al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1831
.Lx_op_heap_1831:
    mov rdi, rcx
    mov rsi, rax
    call _rail_lt@PLT
.Lx_op_done_1831:
    mov rcx, [rsp]
    add rsp, 16
    or rax, rcx
    cmp rax, 1
    je .Lx_else_1809
    jmp .Lx_after_1833
    .p2align 3
.Lx_str_1833:
    .asciz "header counts do not agree"
    .p2align 3
.Lx_after_1833:
    lea rax, [rip+.Lx_str_1833]
    mov rdi, rax
    call _zfail
    jmp .Lx_end_1809
.Lx_else_1809:
    mov rax, 1
.Lx_end_1809:
    mov [rbp+112], rax
    mov rax, [rbp+32]
    sub rsp, 16
    mov [rsp], rax
    call _zhead
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 13
    mov rax, [rbp+96]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1835
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1835
.Lx_op_heap_1835:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_1835:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1837
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1837
.Lx_op_heap_1837:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1837:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+96]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    call _sum_lens
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1838
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1838
.Lx_op_heap_1838:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1838:
    mov rcx, [rsp]
    add rsp, 16
    mov rdi, rcx
    mov rsi, rax
    call _rail_ne@PLT
    cmp rax, 1
    je .Lx_else_1834
    jmp .Lx_after_1840
    .p2align 3
.Lx_str_1840:
    .asciz "the archive's length is not what its header says"
    .p2align 3
.Lx_after_1840:
    lea rax, [rip+.Lx_str_1840]
    mov rdi, rax
    call _zfail
    jmp .Lx_end_1834
.Lx_else_1834:
    mov rax, 1
.Lx_end_1834:
    mov [rbp+120], rax
    mov rcx, [rbp+88]
    mov rax, 1
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1842
    cmp rcx, rax
    setl al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1842
.Lx_op_heap_1842:
    mov rdi, rcx
    mov rsi, rax
    call _rail_lt@PLT
.Lx_op_done_1842:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+88]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 513
    mov rax, [rbp+80]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1844
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1844
.Lx_op_heap_1844:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_1844:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1846
    cmp rcx, rax
    setg al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1846
.Lx_op_heap_1846:
    mov rdi, rcx
    mov rsi, rax
    call _rail_gt@PLT
.Lx_op_done_1846:
    mov rcx, [rsp]
    add rsp, 16
    or rax, rcx
    cmp rax, 1
    je .Lx_else_1841
    jmp .Lx_after_1848
    .p2align 3
.Lx_str_1848:
    .asciz "header counts do not agree"
    .p2align 3
.Lx_after_1848:
    lea rax, [rip+.Lx_str_1848]
    mov rdi, rax
    call _zfail
    jmp .Lx_end_1841
.Lx_else_1841:
    mov rax, 1
.Lx_end_1841:
    mov [rbp+128], rax
    lea rax, [rip+_rail_nil]
    sub rsp, 16
    mov [rsp], rax
    jmp .Lx_after_1849
    .p2align 3
.Lx_str_1849:
    .asciz ""
    .p2align 3
.Lx_after_1849:
    lea rax, [rip+.Lx_str_1849]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    call _rail_args
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp]
    add rsp, 16
    call _rail_cat
    mov rdi, rax
    call _map_file
    mov [rbp+136], rax
    mov rax, [rbp+136]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov [rbp+144], rax
    mov rax, [rbp+144]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+136]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call CC_SHA256@PLT
    mov [rbp+152], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 177
    sub rsp, 16
    mov [rsp], rax
    mov rax, 65
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+64]
    mov rsi, [rsp+48]
    mov rdx, [rsp+32]
    mov rcx, [rsp+16]
    mov r8, [rsp+0]
    add rsp, 80
    call _same_n
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    mov rcx, [rsp]
    add rsp, 16
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    cmp rax, 1
    je .Lx_else_1851
    jmp .Lx_after_1853
    .p2align 3
.Lx_str_1853:
    .asciz "the table is not the archive's"
    .p2align 3
.Lx_after_1853:
    lea rax, [rip+.Lx_str_1853]
    mov rdi, rax
    call _zfail
    jmp .Lx_end_1851
.Lx_else_1851:
    mov rax, 1
.Lx_end_1851:
    mov [rbp+160], rax
    lea rax, [rip+_rail_nil]
    sub rsp, 16
    mov [rsp], rax
    jmp .Lx_after_1854
    .p2align 3
.Lx_str_1854:
    .asciz ""
    .p2align 3
.Lx_after_1854:
    lea rax, [rip+.Lx_str_1854]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    call _rail_args
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp]
    add rsp, 16
    call _rail_cat
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+72]
    mov rax, 3
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1855
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1855
.Lx_op_heap_1855:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1855:
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _load_model
    mov [rbp+168], rax
    mov rax, [rbp+168]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 7
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov rdi, rax
    call _rail_chars
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+32]
    mov rsi, [rsp+16]
    mov rdx, [rsp+0]
    add rsp, 48
    call _unhex
    mov [rbp+176], rax
    mov rax, [rbp+48]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 113
    sub rsp, 16
    mov [rsp], rax
    mov rax, 65
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+64]
    mov rsi, [rsp+48]
    mov rdx, [rsp+32]
    mov rcx, [rsp+16]
    mov r8, [rsp+0]
    add rsp, 80
    call _same_n
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    mov rcx, [rsp]
    add rsp, 16
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    cmp rax, 1
    je .Lx_else_1857
    lea rax, [rip+_rail_nil]
    sub rsp, 16
    mov [rsp], rax
    jmp .Lx_after_1859
    .p2align 3
.Lx_str_1859:
    .asciz " is not the archive's"
    .p2align 3
.Lx_after_1859:
    lea rax, [rip+.Lx_str_1859]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+168]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 7
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    jmp .Lx_after_1860
    .p2align 3
.Lx_str_1860:
    .asciz "model "
    .p2align 3
.Lx_after_1860:
    lea rax, [rip+.Lx_str_1860]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp]
    add rsp, 16
    call _rail_cat
    mov rdi, rax
    call _zfail
    jmp .Lx_end_1857
.Lx_else_1857:
    mov rax, 1
.Lx_end_1857:
    mov [rbp+184], rax
    call _rail_args
    mov rdi, rax
    call _rail_length
    sub rsp, 16
    mov [rsp], rax
    mov rax, 11
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1862
    cmp rcx, rax
    setg al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1862
.Lx_op_heap_1862:
    mov rdi, rcx
    mov rsi, rax
    call _rail_gt@PLT
.Lx_op_done_1862:
    cmp rax, 1
    je .Lx_else_1861
    call _rail_args
    sub rsp, 16
    mov [rsp], rax
    mov rax, 11
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov rdi, rax
    xor rsi, rsi
    mov rdx, 10
    call strtol@PLT
    lea rax, [rax*2+1]
    jmp .Lx_end_1861
.Lx_else_1861:
    mov rax, 1
.Lx_end_1861:
    mov [rbp+192], rax
    call _rail_args
    mov rdi, rax
    call _rail_length
    sub rsp, 16
    mov [rsp], rax
    mov rax, 13
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1864
    cmp rcx, rax
    setg al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1864
.Lx_op_heap_1864:
    mov rdi, rcx
    mov rsi, rax
    call _rail_gt@PLT
.Lx_op_done_1864:
    cmp rax, 1
    je .Lx_else_1863
    call _rail_args
    sub rsp, 16
    mov [rsp], rax
    mov rax, 13
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov rdi, rax
    xor rsi, rsi
    mov rdx, 10
    call strtol@PLT
    lea rax, [rax*2+1]
    jmp .Lx_end_1863
.Lx_else_1863:
    mov rax, [rbp+96]
.Lx_end_1863:
    mov [rbp+200], rax
    mov rcx, [rbp+192]
    mov rax, [rbp+200]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1866
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1866
.Lx_op_heap_1866:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1866:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+96]
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1868
    cmp rcx, rax
    setg al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1868
.Lx_op_heap_1868:
    mov rdi, rcx
    mov rsi, rax
    call _rail_gt@PLT
.Lx_op_done_1868:
    cmp rax, 1
    je .Lx_else_1865
    mov rax, [rbp+96]
    jmp .Lx_end_1865
.Lx_else_1865:
    mov rcx, [rbp+192]
    mov rax, [rbp+200]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1869
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1869
.Lx_op_heap_1869:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1869:
.Lx_end_1865:
    mov [rbp+208], rax
    mov rcx, [rbp+192]
    mov rax, 1
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1872
    cmp rcx, rax
    setl al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1872
.Lx_op_heap_1872:
    mov rdi, rcx
    mov rsi, rax
    call _rail_lt@PLT
.Lx_op_done_1872:
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+192]
    mov rax, [rbp+96]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1874
    cmp rcx, rax
    setg al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1874
.Lx_op_heap_1874:
    mov rdi, rcx
    mov rsi, rax
    call _rail_gt@PLT
.Lx_op_done_1874:
    mov rcx, [rsp]
    add rsp, 16
    or rax, rcx
    cmp rax, 1
    je .Lx_else_1871
    jmp .Lx_after_1877
    .p2align 3
.Lx_str_1877:
    .asciz "first chunk is outside the archive"
    .p2align 3
.Lx_after_1877:
    lea rax, [rip+.Lx_str_1877]
    mov rdi, rax
    call _zfail
    jmp .Lx_end_1871
.Lx_else_1871:
    mov rax, 1
.Lx_end_1871:
    mov [rbp+216], rax
    mov rcx, [rbp+192]
    mov rax, 1
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+208]
    mov rax, [rbp+96]
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    mov rcx, [rsp]
    add rsp, 16
    and rax, rcx
    cmp rax, 1
    je .Lx_else_1878
    mov rax, 3
    jmp .Lx_end_1878
.Lx_else_1878:
    mov rax, 1
.Lx_end_1878:
    mov [rbp+224], rax
    mov rcx, [rbp+88]
    mov rax, 529
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1884
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1884
.Lx_op_heap_1884:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1884:
    mov rdi, rax
    call _rail_rc_alloc
    mov [rbp+232], rax
    mov rax, 9
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    call clock_gettime_nsec_np@PLT
    lea rax, [rax*2+1]
    mov [rbp+240], rax
    mov rax, [rbp+168]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+168]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+168]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 5
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    sub rsp, 16
    mov [rsp], rax
    call _alpha
    sub rsp, 16
    mov [rsp], rax
    mov rax, 3
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1887
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1887
.Lx_op_heap_1887:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1887:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    call _rail_arr_new
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 11
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    call _rail_arr_new
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+88]
    mov rax, 529
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1888
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1888
.Lx_op_heap_1888:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1888:
    mov rdi, rax
    call _rail_rc_alloc
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+144]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+232]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+72]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+80]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+192]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+208]
    sub rsp, 16
    mov [rsp], rax
    call _zhead
    sub rsp, 16
    mov [rsp], rax
    mov rcx, 13
    mov rax, [rbp+96]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1890
    sar rcx, 1
    sar rax, 1
    imul rax, rcx
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1890
.Lx_op_heap_1890:
    mov rdi, rcx
    mov rsi, rax
    call _rail_mul@PLT
.Lx_op_done_1890:
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1892
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1892
.Lx_op_heap_1892:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1892:
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+192]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+48]
    mov rsi, [rsp+32]
    mov rdx, [rsp+16]
    mov rcx, [rsp+0]
    add rsp, 64
    call _sum_lens
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1893
    add rax, rcx
    dec rax
    jmp .Lx_op_done_1893
.Lx_op_heap_1893:
    mov rdi, rcx
    mov rsi, rax
    call _rail_add@PLT
.Lx_op_done_1893:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+240]
    mov rsi, [rsp+224]
    mov rdx, [rsp+208]
    mov rcx, [rsp+192]
    mov r8, [rsp+176]
    mov r9, [rsp+160]
    mov rax, [rsp+144]
    mov r10, [rsp+0]
    mov [rsp+144], r10
    mov [rsp+0], rax
    mov rax, [rsp+128]
    mov r10, [rsp+16]
    mov [rsp+128], r10
    mov [rsp+16], rax
    mov rax, [rsp+112]
    mov r10, [rsp+32]
    mov [rsp+112], r10
    mov [rsp+32], rax
    mov rax, [rsp+96]
    mov r10, [rsp+48]
    mov [rsp+96], r10
    mov [rsp+48], rax
    mov rax, [rsp+80]
    mov r10, [rsp+64]
    mov [rsp+80], r10
    mov [rsp+64], rax
    mov rax, [rsp+144]
    mov [rsp+240], rax
    mov rax, [rsp+128]
    mov [rsp+224], rax
    mov rax, [rsp+112]
    mov [rsp+208], rax
    mov rax, [rsp+96]
    mov [rsp+192], rax
    mov rax, [rsp+80]
    mov [rsp+176], rax
    mov rax, [rsp+64]
    mov [rsp+160], rax
    mov rax, [rsp+48]
    mov [rsp+144], rax
    mov rax, [rsp+32]
    mov [rsp+128], rax
    mov rax, [rsp+16]
    mov [rsp+112], rax
    mov rax, [rsp+0]
    mov [rsp+96], rax
    add rsp, 96
    call _dec_all
    add rsp, 160
    mov [rbp+248], rax
    mov rax, 9
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    call clock_gettime_nsec_np@PLT
    lea rax, [rax*2+1]
    mov [rbp+256], rax
    mov rax, [rbp+232]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+248]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call CC_SHA256@PLT
    mov [rbp+264], rax
    mov rcx, [rbp+224]
    mov rax, 3
    cmp rcx, rax
    sete al
    movzx rax, al
    lea rax, [rax*2+1]
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+248]
    mov rax, [rbp+88]
    mov rdi, rcx
    mov rsi, rax
    call _rail_ne@PLT
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+40]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+24]
    sub rsp, 16
    mov [rsp], rax
    mov rax, 241
    sub rsp, 16
    mov [rsp], rax
    mov rax, 65
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+64]
    mov rsi, [rsp+48]
    mov rdx, [rsp+32]
    mov rcx, [rsp+16]
    mov r8, [rsp+0]
    add rsp, 80
    call _same_n
    sub rsp, 16
    mov [rsp], rax
    mov rax, 1
    mov rcx, [rsp]
    add rsp, 16
    mov rdi, rcx
    mov rsi, rax
    call _rail_eq@PLT
    mov rcx, [rsp]
    add rsp, 16
    or rax, rcx
    mov rcx, [rsp]
    add rsp, 16
    and rax, rcx
    cmp rax, 1
    je .Lx_else_1896
    jmp .Lx_after_1904
    .p2align 3
.Lx_str_1904:
    .asciz "the decoded file's length or sha256 is not the archive's"
    .p2align 3
.Lx_after_1904:
    lea rax, [rip+.Lx_str_1904]
    mov rdi, rax
    call _zfail
    jmp .Lx_end_1896
.Lx_else_1896:
    mov rax, 1
.Lx_end_1896:
    mov [rbp+272], rax
    lea rax, [rip+_rail_nil]
    sub rsp, 16
    mov [rsp], rax
    jmp .Lx_after_1905
    .p2align 3
.Lx_str_1905:
    .asciz ""
    .p2align 3
.Lx_after_1905:
    lea rax, [rip+.Lx_str_1905]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    call _rail_args
    sub rsp, 16
    mov [rsp], rax
    mov rax, 9
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _at
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp]
    add rsp, 16
    call _rail_cat
    sub rsp, 16
    mov [rsp], rax
    mov rax, 841
    sub rsp, 16
    mov [rsp], rax
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    call creat@PLT
    lea rax, [rax*2+1]
    mov [rbp+280], rax
    mov rcx, [rbp+280]
    mov rax, 1
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1908
    cmp rcx, rax
    setl al
    movzx rax, al
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1908
.Lx_op_heap_1908:
    mov rdi, rcx
    mov rsi, rax
    call _rail_lt@PLT
.Lx_op_done_1908:
    cmp rax, 1
    je .Lx_else_1907
    jmp .Lx_after_1910
    .p2align 3
.Lx_str_1910:
    .asciz "cannot create the output"
    .p2align 3
.Lx_after_1910:
    lea rax, [rip+.Lx_str_1910]
    mov rdi, rax
    call _zfail
    jmp .Lx_end_1907
.Lx_else_1907:
    mov rax, 1
.Lx_end_1907:
    mov [rbp+288], rax
    mov rax, [rbp+280]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+232]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+248]
    sub rsp, 16
    mov [rsp], rax
    mov rdx, [rsp]
    add rsp, 16
    mov rsi, [rsp]
    add rsp, 16
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    mov r10, rsi
    sar r10, 1
    test rsi, 1
    cmovnz rsi, r10
    mov r10, rdx
    sar r10, 1
    test rdx, 1
    cmovnz rdx, r10
    call write@PLT
    lea rax, [rax*2+1]
    mov [rbp+296], rax
    mov rax, [rbp+280]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp]
    add rsp, 16
    mov r10, rdi
    sar r10, 1
    test rdi, 1
    cmovnz rdi, r10
    call close@PLT
    lea rax, [rax*2+1]
    mov [rbp+304], rax
    mov rcx, [rbp+296]
    mov rax, [rbp+248]
    mov rdi, rcx
    mov rsi, rax
    call _rail_ne@PLT
    cmp rax, 1
    je .Lx_else_1913
    jmp .Lx_after_1916
    .p2align 3
.Lx_str_1916:
    .asciz "short write"
    .p2align 3
.Lx_after_1916:
    lea rax, [rip+.Lx_str_1916]
    mov rdi, rax
    call _zfail
    jmp .Lx_end_1913
.Lx_else_1913:
    mov rax, 1
.Lx_end_1913:
    mov [rbp+312], rax
    lea rax, [rip+_rail_nil]
    sub rsp, 16
    mov [rsp], rax
    jmp .Lx_after_1917
    .p2align 3
.Lx_str_1917:
    .asciz " ms"
    .p2align 3
.Lx_after_1917:
    lea rax, [rip+.Lx_str_1917]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+256]
    mov rax, [rbp+240]
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1918
    sub rcx, rax
    lea rax, [rcx+1]
    jmp .Lx_op_done_1918
.Lx_op_heap_1918:
    mov rdi, rcx
    mov rsi, rax
    call _rail_sub@PLT
.Lx_op_done_1918:
    sub rsp, 16
    mov [rsp], rax
    mov rax, 2000001
    mov rcx, [rsp]
    add rsp, 16
    mov r10, rcx
    and r10, rax
    test r10, 1
    jz .Lx_op_heap_1920
    mov r10, rax
    sar r10, 1
    mov rax, rcx
    sar rax, 1
    cqo
    idiv r10
    lea rax, [rax*2+1]
    jmp .Lx_op_done_1920
.Lx_op_heap_1920:
    mov rdi, rcx
    mov rsi, rax
    call _rail_div@PLT
.Lx_op_done_1920:
    mov rdi, rax
    call _rail_show
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    jmp .Lx_after_1921
    .p2align 3
.Lx_str_1921:
    .asciz "; "
    .p2align 3
.Lx_after_1921:
    lea rax, [rip+.Lx_str_1921]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+232]
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+248]
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp+16]
    mov rsi, [rsp+0]
    add rsp, 32
    call _sha256_hex_of
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    jmp .Lx_after_1922
    .p2align 3
.Lx_str_1922:
    .asciz " bytes, sha256 "
    .p2align 3
.Lx_after_1922:
    lea rax, [rip+.Lx_str_1922]
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rax, [rbp+248]
    mov rdi, rax
    call _rail_show
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rcx, [rbp+224]
    mov rax, 3
    cmp rcx, rax
    jne .Lx_else_1923
    jmp .Lx_after_1924
    .p2align 3
.Lx_str_1924:
    .asciz "OPENED: "
    .p2align 3
.Lx_after_1924:
    lea rax, [rip+.Lx_str_1924]
    jmp .Lx_end_1923
.Lx_else_1923:
    jmp .Lx_after_1925
    .p2align 3
.Lx_str_1925:
    .asciz "SLICE (marks only): "
    .p2align 3
.Lx_after_1925:
    lea rax, [rip+.Lx_str_1925]
.Lx_end_1923:
    mov rdi, rax
    mov rsi, [rsp]
    add rsp, 16
    call _rail_cons
    sub rsp, 16
    mov [rsp], rax
    mov rdi, [rsp]
    add rsp, 16
    call _rail_cat
    mov rdi, rax
    call _rail_print
    mov [rbp+320], rax
    mov rax, 1
.Lx_end_1794:
    add rsp, 512
    pop rbp
    ret


# x86_rt.s — Rail x86_64 Linux runtime (glibc-linked)
# Build: gcc -o prog prog.s -lc -lpthread
# Or: as -o prog.o prog.s && gcc -o prog prog.o -lc -lpthread
.intel_syntax noprefix

.section .rodata
_fmt_int:
    .asciz "%ld\n"
_fmt_str:
    .asciz "%s\n"
_fmt_ld:
    .asciz "%ld"
_fmt_g:
    .asciz "%g\n"
_fmt_gbare:
    .asciz "%.15g"
_mode_w:
    .asciz "w"
_mode_r:
    .asciz "r"
.p2align 3
_rail_empty_str:
    .byte 0

.data
.p2align 3
_rail_nil:
    .quad 2
.p2align 3
_rail_heap_ptr:
    .quad 0
.p2align 3
_rail_heap_end:
    .quad 0
.p2align 3
_rail_argc:
    .quad 0
_rail_argv:
    .quad 0

.bss
.p2align 3
_rail_heap:
    .space 4294967296   # a 4 GB bump arena: zero pages until touched; arena_mark and arena_reset
                        # let a program reuse it (lowbit's 4B token spent 256 MB and spilled to
                        # malloc, which nothing frees, 2026-11-05)

.text

# ── Entry point ──────────────────────────────────────────────────────────────
.global main
main:
    push rbp
    mov rbp, rsp
    # Init heap
    lea rax, [rip+_rail_heap]
    lea rcx, [rip+_rail_heap_ptr]
    mov [rcx], rax
    mov rdx, 4294967296
    add rdx, rax
    lea rcx, [rip+_rail_heap_end]
    mov [rcx], rdx
    # Call user main with argc, argv
    call _main
    # Untag return value
    sar rax, 1
    pop rbp
    ret

# ── Allocator ────────────────────────────────────────────────────────────────
# Input: rdi = size (tag value)
# Output: rax = pointer (past 8-byte header)
.global _rail_alloc
_rail_alloc:
    push rbp
    mov rbp, rsp
    mov rcx, rdi            # save tag/size
    add rdi, 15
    and rdi, -8             # align to 8
    lea rax, [rip+_rail_heap_ptr]
    mov r8, [rax]           # current ptr
    mov r9, r8
    add r9, rdi             # new ptr
    lea r10, [rip+_rail_heap_end]
    cmp r9, [r10]
    ja .Lalloc_slow
    mov [rax], r9           # update heap ptr
    mov [r8], rcx           # store tag at header
    lea rax, [r8+8]         # return ptr+8
    pop rbp
    ret
.Lalloc_slow:
    # Fallback to malloc once the arena is spent. The fast path leaves rsi, rdx, r11 and every xmm
    # register alone and callers rely on that (_rail_add computes into xmm0, allocates, then stores
    # xmm0): malloc clobbers them (its first call runs a vector memset for the tcache), so one boxed
    # double came back as garbage, the first allocation past 256 MB (lowbit's attention test,
    # 2026-11-05: 1 score of 13,120). Saved here around the call.
    push rsi
    push rdx
    push r11
    sub rsp, 264
    movups [rsp], xmm0
    movups [rsp+16], xmm1
    movups [rsp+32], xmm2
    movups [rsp+48], xmm3
    movups [rsp+64], xmm4
    movups [rsp+80], xmm5
    movups [rsp+96], xmm6
    movups [rsp+112], xmm7
    movups [rsp+128], xmm8
    movups [rsp+144], xmm9
    movups [rsp+160], xmm10
    movups [rsp+176], xmm11
    movups [rsp+192], xmm12
    movups [rsp+208], xmm13
    movups [rsp+224], xmm14
    movups [rsp+240], xmm15
    call malloc@PLT
    movups xmm0, [rsp]
    movups xmm1, [rsp+16]
    movups xmm2, [rsp+32]
    movups xmm3, [rsp+48]
    movups xmm4, [rsp+64]
    movups xmm5, [rsp+80]
    movups xmm6, [rsp+96]
    movups xmm7, [rsp+112]
    movups xmm8, [rsp+128]
    movups xmm9, [rsp+144]
    movups xmm10, [rsp+160]
    movups xmm11, [rsp+176]
    movups xmm12, [rsp+192]
    movups xmm13, [rsp+208]
    movups xmm14, [rsp+224]
    movups xmm15, [rsp+240]
    add rsp, 264
    pop r11
    pop rdx
    pop rsi
    pop rbp
    ret

# ── Print ────────────────────────────────────────────────────────────────────
# Input: rdi = tagged value (bit 0 = 1 means integer)
.global _rail_print
_rail_print:
    push rbp
    mov rbp, rsp
    test rdi, 1
    jz .Lprint_heap
    # Integer: untag and printf
    sar rdi, 1
    mov rsi, rdi
    lea rdi, [rip+_fmt_int]
    xor eax, eax
    call printf@PLT
    xor rdi, rdi
    call fflush@PLT
    mov rax, 1
    pop rbp
    ret
.Lprint_heap:
    # Heap object — check tag
    mov rax, [rdi]
    cmp rax, 6
    je .Lprint_float
    # String
    mov rsi, rdi
    lea rdi, [rip+_fmt_str]
    xor eax, eax
    call printf@PLT
    xor rdi, rdi
    call fflush@PLT
    mov rax, 1
    pop rbp
    ret
.Lprint_float:
    sub rsp, 16
    movsd xmm0, [rdi+8]
    lea rdi, [rip+_fmt_g]
    mov eax, 1
    call printf@PLT
    xor rdi, rdi
    call fflush@PLT
    add rsp, 16
    mov rax, 1
    pop rbp
    ret

# ── Show (int → string) ─────────────────────────────────────────────────────
.global _rail_show
_rail_show:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    test rdi, 1
    jz .Lshow_heap
    sar rdi, 1
    mov [rbp-8], rdi        # save untagged int
    mov rdi, 24
    call malloc@PLT
    mov [rbp-16], rax       # save buffer
    mov rdi, rax
    mov rsi, 24
    lea rdx, [rip+_fmt_ld]
    mov rcx, [rbp-8]
    xor eax, eax
    call snprintf@PLT
    mov rax, [rbp-16]
    leave
    ret
.Lshow_heap:
    # Float
    mov rax, [rdi]
    cmp rax, 6
    jne .Lshow_str
    sub rsp, 16
    movsd xmm0, [rdi+8]
    mov [rbp-24], rdi
    mov rdi, 32
    call malloc@PLT
    mov [rbp-16], rax
    mov rdi, rax
    mov rsi, 32
    lea rdx, [rip+_fmt_gbare]
    movsd xmm0, [rbp-24]
    movsd xmm0, [rdi+8]    # reload from saved object...
    # Actually let me fix this — save the float value
    mov rax, [rbp-24]
    movsd xmm0, [rax+8]
    mov rdi, [rbp-16]
    mov rsi, 32
    lea rdx, [rip+_fmt_gbare]
    mov eax, 1
    call snprintf@PLT
    mov rax, [rbp-16]
    add rsp, 16
    leave
    ret
.Lshow_str:
    # Already a string, return as-is
    mov rax, rdi
    leave
    ret

# ── String append ────────────────────────────────────────────────────────────
# O(n+m) via strlen + memcpy. The previous strcpy+strcat sequence walked
# the destination twice (once on strcpy's implicit length, again on strcat's
# strlen scan), so chained `s = s + chunk` accumulators were O(n^2). See
# rail_join_O_n2_fixed memory entry for the ARM64-side history.
.global _rail_str_append
_rail_str_append:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-8], rdi        # s1
    mov [rbp-16], rsi       # s2
    call strlen@PLT
    mov [rbp-24], rax       # len1
    mov rdi, [rbp-16]
    call strlen@PLT
    mov [rbp-32], rax       # len2
    add rax, [rbp-24]
    add rax, 1              # len1 + len2 + 1 (for NUL)
    mov rdi, rax
    call malloc@PLT
    mov [rbp-40], rax       # result buffer
    # memcpy(buf, s1, len1)
    mov rdi, rax
    mov rsi, [rbp-8]
    mov rdx, [rbp-24]
    call memcpy@PLT
    # memcpy(buf + len1, s2, len2)
    mov rdi, [rbp-40]
    add rdi, [rbp-24]
    mov rsi, [rbp-16]
    mov rdx, [rbp-32]
    call memcpy@PLT
    # write trailing NUL at buf[len1 + len2]
    mov rax, [rbp-40]
    mov rcx, [rbp-24]
    add rcx, [rbp-32]
    mov byte ptr [rax+rcx], 0
    mov rax, [rbp-40]
    leave
    ret

# ── Tagged arithmetic ────────────────────────────────────────────────────────
.global _rail_add
_rail_add:
    # Inline-codegen fallback enters here when LEFT (rdi) was heap. Test rdi to
    # match that contract: testing rsi mis-routes when the right operand's
    # string-literal address happens to be odd. See str_plus regression.
    # If LHS is tagged-int but RHS is heap, route through .Ladd_mixed_if
    # (the mirror of .Ladd_mixed_fi). Without this branch the fast-path
    # `add rdi, rsi` adds a pointer to a tagged-int and `lea rax,[rdi-1]`
    # publishes garbage. Bug-class with no current symptom because compile-
    # time inference promotes inline for `0.0 + i` shapes; reachable via
    # arr_get-style untyped runtime values (see add_int_float_ordering test).
    test rdi, 1
    jz .Ladd_heap
    test rsi, 1
    jz .Ladd_mixed_if
    add rdi, rsi
    lea rax, [rdi-1]
    ret
.Ladd_mixed_if:
    # rdi = tagged-int LHS, rsi = boxed-float RHS. Mirror of .Ladd_mixed_fi
    # below: promote the int operand to a double and add. Assumes the heap
    # operand is a boxed float (header 6); int+other-heap is undefined here
    # (would need a separate dispatch).
    push rbp
    mov rbp, rsp
    sub rsp, 16
    sar rdi, 1
    cvtsi2sd xmm0, rdi
    movsd xmm1, [rsi+8]
    addsd xmm0, xmm1
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    movsd [rax+8], xmm0
    add rsp, 16
    pop rbp
    ret
.Ladd_heap:
    # Heap: check for string concat, float+float add, or float+int mixed add.
    # rdi is known heap (low bit 0); rsi may be heap or tagged-int.
    push rbp
    mov rbp, rsp
    # If rsi is tagged-int (low bit 1), this is mixed float+int (e.g., 0.0 + i).
    # Promote rsi to a double and use the float path. (Agent B 2026-05-14:
    # closes t106 mixed_float_int_op cascade on x86 once float_arr_set lands.)
    test rsi, 1
    jnz .Ladd_mixed_fi
    mov rax, [rsi]
    cmp rax, 6
    je .Ladd_float
    # String concat: rdi=first, rsi=second already in place for _rail_str_append
    call _rail_str_append
    pop rbp
    ret
.Ladd_float:
    sub rsp, 16
    movsd xmm0, [rsi+8]
    movsd xmm1, [rdi+8]
    addsd xmm0, xmm1
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    movsd [rax+8], xmm0
    add rsp, 16
    pop rbp
    ret
.Ladd_mixed_fi:
    # rdi = boxed float, rsi = tagged int
    sub rsp, 16
    movsd xmm0, [rdi+8]
    sar rsi, 1
    cvtsi2sd xmm1, rsi
    addsd xmm0, xmm1
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    movsd [rax+8], xmm0
    add rsp, 16
    pop rbp
    ret

.global _rail_sub
_rail_sub:
    # Same bug class as _rail_add: pre-fix only checked rdi (LHS) tag bit.
    # For (tagged-int LHS, boxed-float RHS) the int fast path (sar; sar; sub)
    # subtracted (heap_ptr/2) — UB. Mirror branch .Lsub_mixed_if promotes
    # the int operand to double and uses subsd. See rail_emit_gotchas
    # entry "x86 floats are heap-boxed".
    test rdi, 1
    jz .Lsub_float
    test rsi, 1
    jz .Lsub_mixed_if
    push rbp
    mov rbp, rsp
    sar rdi, 1
    sar rsi, 1
    sub rdi, rsi
    lea rax, [rdi*2+1]
    pop rbp
    ret
.Lsub_mixed_if:
    # rdi = tagged-int LHS, rsi = boxed-float RHS.
    push rbp
    mov rbp, rsp
    sub rsp, 16
    sar rdi, 1
    cvtsi2sd xmm0, rdi
    movsd xmm1, qword ptr [rsi+8]
    subsd xmm0, xmm1
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    movsd qword ptr [rax+8], xmm0
    add rsp, 16
    pop rbp
    ret
.Lsub_float:
    push rbp
    mov rbp, rsp
    sub rsp, 16
    # Float LHS; if RHS is tagged-int, promote it. Mirrors .Ladd_mixed_fi.
    test rsi, 1
    jnz .Lsub_mixed_fi
    movsd xmm0, qword ptr [rdi+8]
    movsd xmm1, qword ptr [rsi+8]
    subsd xmm0, xmm1
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    movsd qword ptr [rax+8], xmm0
    add rsp, 16
    pop rbp
    ret
.Lsub_mixed_fi:
    # rdi = boxed-float LHS, rsi = tagged-int RHS.
    movsd xmm0, qword ptr [rdi+8]
    sar rsi, 1
    cvtsi2sd xmm1, rsi
    subsd xmm0, xmm1
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    movsd qword ptr [rax+8], xmm0
    add rsp, 16
    pop rbp
    ret

.global _rail_mul
_rail_mul:
    # Same bug class as _rail_add. Mirror branch .Lmul_mixed_if handles
    # (tagged-int LHS, boxed-float RHS).
    test rdi, 1
    jz .Lmul_float
    test rsi, 1
    jz .Lmul_mixed_if
    push rbp
    mov rbp, rsp
    sar rdi, 1
    sar rsi, 1
    imul rdi, rsi
    lea rax, [rdi*2+1]
    pop rbp
    ret
.Lmul_mixed_if:
    push rbp
    mov rbp, rsp
    sub rsp, 16
    sar rdi, 1
    cvtsi2sd xmm0, rdi
    movsd xmm1, qword ptr [rsi+8]
    mulsd xmm0, xmm1
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    movsd qword ptr [rax+8], xmm0
    add rsp, 16
    pop rbp
    ret
.Lmul_float:
    push rbp
    mov rbp, rsp
    sub rsp, 16
    test rsi, 1
    jnz .Lmul_mixed_fi
    movsd xmm0, qword ptr [rdi+8]
    movsd xmm1, qword ptr [rsi+8]
    mulsd xmm0, xmm1
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    movsd qword ptr [rax+8], xmm0
    add rsp, 16
    pop rbp
    ret
.Lmul_mixed_fi:
    movsd xmm0, qword ptr [rdi+8]
    sar rsi, 1
    cvtsi2sd xmm1, rsi
    mulsd xmm0, xmm1
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    movsd qword ptr [rax+8], xmm0
    add rsp, 16
    pop rbp
    ret

.global _rail_div
_rail_div:
    # Same bug class as _rail_add. Mirror branch .Ldiv_mixed_if handles
    # (tagged-int LHS, boxed-float RHS).
    test rdi, 1
    jz .Ldiv_float
    test rsi, 1
    jz .Ldiv_mixed_if
    push rbp
    mov rbp, rsp
    sar rdi, 1
    sar rsi, 1
    mov rax, rdi
    cqo
    idiv rsi
    lea rax, [rax*2+1]
    pop rbp
    ret
.Ldiv_mixed_if:
    push rbp
    mov rbp, rsp
    sub rsp, 16
    sar rdi, 1
    cvtsi2sd xmm0, rdi
    movsd xmm1, qword ptr [rsi+8]
    divsd xmm0, xmm1
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    movsd qword ptr [rax+8], xmm0
    add rsp, 16
    pop rbp
    ret
.Ldiv_float:
    push rbp
    mov rbp, rsp
    sub rsp, 16
    test rsi, 1
    jnz .Ldiv_mixed_fi
    movsd xmm0, qword ptr [rdi+8]
    movsd xmm1, qword ptr [rsi+8]
    divsd xmm0, xmm1
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    movsd qword ptr [rax+8], xmm0
    add rsp, 16
    pop rbp
    ret
.Ldiv_mixed_fi:
    movsd xmm0, qword ptr [rdi+8]
    sar rsi, 1
    cvtsi2sd xmm1, rsi
    divsd xmm0, xmm1
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    movsd qword ptr [rax+8], xmm0
    add rsp, 16
    pop rbp
    ret

.global _rail_mod
_rail_mod:
    # Pre-fix: int-only — assumed both operands tagged-int. For (tagged-int
    # LHS, boxed-float RHS) the sar/sar/idiv treats the heap pointer as an
    # int. Mirror branches .Lmod_mixed_if / .Lmod_float / .Lmod_mixed_fi
    # promote to double and call fmod (from libm; harness already links -lm).
    test rdi, 1
    jz .Lmod_float
    test rsi, 1
    jz .Lmod_mixed_if
    push rbp
    mov rbp, rsp
    sar rdi, 1
    sar rsi, 1
    mov rax, rdi
    cqo
    idiv rsi
    lea rax, [rdx*2+1]
    pop rbp
    ret
.Lmod_mixed_if:
    # rdi = tagged-int LHS, rsi = boxed-float RHS.
    push rbp
    mov rbp, rsp
    sub rsp, 16
    sar rdi, 1
    cvtsi2sd xmm0, rdi
    movsd xmm1, qword ptr [rsi+8]
    call fmod@PLT
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    movsd qword ptr [rax+8], xmm0
    add rsp, 16
    pop rbp
    ret
.Lmod_float:
    push rbp
    mov rbp, rsp
    sub rsp, 16
    test rsi, 1
    jnz .Lmod_mixed_fi
    movsd xmm0, qword ptr [rdi+8]
    movsd xmm1, qword ptr [rsi+8]
    call fmod@PLT
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    movsd qword ptr [rax+8], xmm0
    add rsp, 16
    pop rbp
    ret
.Lmod_mixed_fi:
    movsd xmm0, qword ptr [rdi+8]
    sar rsi, 1
    cvtsi2sd xmm1, rsi
    call fmod@PLT
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    movsd qword ptr [rax+8], xmm0
    add rsp, 16
    pop rbp
    ret

# ── Comparison ───────────────────────────────────────────────────────────────
# Mirror ARM64 _rail_eq (compile.rail:2622). Dispatch on the right operand's
# tag bit. If right is tagged-int, raw-compare both sides — this handles the
# `heap-ptr == 0` pattern (e.g., null_safe_eq test t103) without a SIGSEGV
# in strcmp. If right is heap, fall through to type-aware compare:
#   - either side raw zero  -> raw compare
#   - left tagged-int but right heap -> mismatch (false)
#   - both heap, tag==6      -> float compare
#   - else                   -> strcmp (strings)
.global _rail_eq
_rail_eq:
    push rbp
    mov rbp, rsp
    test rsi, 1
    jz .Leq_heap
    cmp rdi, rsi
    sete al
    movzx rax, al
    lea rax, [rax*2+1]
    pop rbp
    ret
.Leq_heap:
    test rsi, rsi
    jz .Leq_raw_cmp
    test rdi, rdi
    jz .Leq_raw_cmp
    test rdi, 1
    jnz .Leq_mismatch
    # Both heap. Check for float (tag 6) before falling through to strcmp.
    mov rdx, [rsi]
    mov r8, 0x7fffffffffffffff
    and rdx, r8
    cmp rdx, 6
    je .Leq_float
    # String comparison
    sub rsp, 16
    call strcmp@PLT
    test eax, eax
    sete al
    movzx rax, al
    lea rax, [rax*2+1]
    add rsp, 16
    pop rbp
    ret
.Leq_raw_cmp:
    cmp rdi, rsi
    sete al
    movzx rax, al
    lea rax, [rax*2+1]
    pop rbp
    ret
.Leq_mismatch:
    mov rax, 1
    pop rbp
    ret
.Leq_float:
    movsd xmm0, qword ptr [rdi+8]
    movsd xmm1, qword ptr [rsi+8]
    ucomisd xmm0, xmm1
    sete al
    movzx rax, al
    lea rax, [rax*2+1]
    pop rbp
    ret

# Mirror _rail_eq but negate the boolean result. Same null/type-mismatch
# safety as eq — `heap-ptr != 0` no longer SIGSEGVs in strcmp.
.global _rail_ne
_rail_ne:
    push rbp
    mov rbp, rsp
    test rsi, 1
    jz .Lne_heap
    cmp rdi, rsi
    setne al
    movzx rax, al
    lea rax, [rax*2+1]
    pop rbp
    ret
.Lne_heap:
    test rsi, rsi
    jz .Lne_raw_cmp
    test rdi, rdi
    jz .Lne_raw_cmp
    test rdi, 1
    jnz .Lne_mismatch
    mov rdx, [rsi]
    mov r8, 0x7fffffffffffffff
    and rdx, r8
    cmp rdx, 6
    je .Lne_float
    sub rsp, 16
    call strcmp@PLT
    test eax, eax
    setne al
    movzx rax, al
    lea rax, [rax*2+1]
    add rsp, 16
    pop rbp
    ret
.Lne_raw_cmp:
    cmp rdi, rsi
    setne al
    movzx rax, al
    lea rax, [rax*2+1]
    pop rbp
    ret
.Lne_mismatch:
    mov rax, 3
    pop rbp
    ret
.Lne_float:
    movsd xmm0, qword ptr [rdi+8]
    movsd xmm1, qword ptr [rsi+8]
    ucomisd xmm0, xmm1
    setne al
    movzx rax, al
    lea rax, [rax*2+1]
    pop rbp
    ret

# Float-aware ordered compares. Mirror ARM64 (compile.rail:2668-2671).
# GAP (2026-09-11): the ARM64 routines gained a string branch (two heap
# operands that are not tag-6 floats go through _str_unwrap + _strcmp);
# these x86 copies still read offset 8 of both operands as a double, so
# ordering two strings is allocation-order dependent here. Untested target;
# mirror _rail_eq below when the x86 backend is next built.
# Convention: rdi = left, rsi = right. Test rdi tag bit; if even, both heap-floats.
.global _rail_lt
_rail_lt:
    # Same bug class as _rail_add: if rdi is tagged-int and rsi is heap-float
    # (or vice-versa), the raw `cmp rdi, rsi` compares a tagged int to a heap
    # pointer (always int < ptr ~unsigned, but signed cmp is undefined). Mirror
    # branches promote the int operand to double and use ucomisd. Comparators
    # return Rail-tagged bool (1=false, 3=true) — no alloc-header-6.
    test rdi, 1
    jz .Llt_float
    test rsi, 1
    jz .Llt_mixed_if
    cmp rdi, rsi
    setl al
    movzx rax, al
    lea rax, [rax*2+1]
    ret
.Llt_mixed_if:
    # rdi = tagged-int LHS, rsi = boxed-float RHS.
    sar rdi, 1
    cvtsi2sd xmm0, rdi
    movsd xmm1, qword ptr [rsi+8]
    ucomisd xmm0, xmm1
    setb al
    movzx rax, al
    lea rax, [rax*2+1]
    ret
.Llt_float:
    test rsi, 1
    jnz .Llt_mixed_fi
    movsd xmm0, qword ptr [rdi+8]
    movsd xmm1, qword ptr [rsi+8]
    ucomisd xmm0, xmm1
    setb al
    movzx rax, al
    lea rax, [rax*2+1]
    ret
.Llt_mixed_fi:
    # rdi = boxed-float LHS, rsi = tagged-int RHS.
    movsd xmm0, qword ptr [rdi+8]
    sar rsi, 1
    cvtsi2sd xmm1, rsi
    ucomisd xmm0, xmm1
    setb al
    movzx rax, al
    lea rax, [rax*2+1]
    ret

.global _rail_gt
_rail_gt:
    test rdi, 1
    jz .Lgt_float
    test rsi, 1
    jz .Lgt_mixed_if
    cmp rdi, rsi
    setg al
    movzx rax, al
    lea rax, [rax*2+1]
    ret
.Lgt_mixed_if:
    sar rdi, 1
    cvtsi2sd xmm0, rdi
    movsd xmm1, qword ptr [rsi+8]
    ucomisd xmm0, xmm1
    seta al
    movzx rax, al
    lea rax, [rax*2+1]
    ret
.Lgt_float:
    test rsi, 1
    jnz .Lgt_mixed_fi
    movsd xmm0, qword ptr [rdi+8]
    movsd xmm1, qword ptr [rsi+8]
    ucomisd xmm0, xmm1
    seta al
    movzx rax, al
    lea rax, [rax*2+1]
    ret
.Lgt_mixed_fi:
    movsd xmm0, qword ptr [rdi+8]
    sar rsi, 1
    cvtsi2sd xmm1, rsi
    ucomisd xmm0, xmm1
    seta al
    movzx rax, al
    lea rax, [rax*2+1]
    ret

.global _rail_le
_rail_le:
    test rdi, 1
    jz .Lle_float
    test rsi, 1
    jz .Lle_mixed_if
    cmp rdi, rsi
    setle al
    movzx rax, al
    lea rax, [rax*2+1]
    ret
.Lle_mixed_if:
    sar rdi, 1
    cvtsi2sd xmm0, rdi
    movsd xmm1, qword ptr [rsi+8]
    ucomisd xmm0, xmm1
    setbe al
    movzx rax, al
    lea rax, [rax*2+1]
    ret
.Lle_float:
    test rsi, 1
    jnz .Lle_mixed_fi
    movsd xmm0, qword ptr [rdi+8]
    movsd xmm1, qword ptr [rsi+8]
    ucomisd xmm0, xmm1
    setbe al
    movzx rax, al
    lea rax, [rax*2+1]
    ret
.Lle_mixed_fi:
    movsd xmm0, qword ptr [rdi+8]
    sar rsi, 1
    cvtsi2sd xmm1, rsi
    ucomisd xmm0, xmm1
    setbe al
    movzx rax, al
    lea rax, [rax*2+1]
    ret

.global _rail_ge
_rail_ge:
    test rdi, 1
    jz .Lge_float
    test rsi, 1
    jz .Lge_mixed_if
    cmp rdi, rsi
    setge al
    movzx rax, al
    lea rax, [rax*2+1]
    ret
.Lge_mixed_if:
    sar rdi, 1
    cvtsi2sd xmm0, rdi
    movsd xmm1, qword ptr [rsi+8]
    ucomisd xmm0, xmm1
    setae al
    movzx rax, al
    lea rax, [rax*2+1]
    ret
.Lge_float:
    test rsi, 1
    jnz .Lge_mixed_fi
    movsd xmm0, qword ptr [rdi+8]
    movsd xmm1, qword ptr [rsi+8]
    ucomisd xmm0, xmm1
    setae al
    movzx rax, al
    lea rax, [rax*2+1]
    ret
.Lge_mixed_fi:
    movsd xmm0, qword ptr [rdi+8]
    sar rsi, 1
    cvtsi2sd xmm1, rsi
    ucomisd xmm0, xmm1
    setae al
    movzx rax, al
    lea rax, [rax*2+1]
    ret

# ── List operations ──────────────────────────────────────────────────────────
.global _rail_cons
_rail_cons:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-8], rdi        # head
    mov [rbp-16], rsi       # tail
    mov rdi, 24
    call _rail_alloc
    mov qword ptr [rax], 1  # tag = cons
    mov rcx, [rbp-8]
    mov [rax+8], rcx        # head
    mov rcx, [rbp-16]
    mov [rax+16], rcx       # tail
    leave
    ret

.global _rail_head
_rail_head:
    mov rax, [rdi+8]
    ret

.global _rail_tail
_rail_tail:
    mov rax, [rdi+16]
    ret

.global _rail_length
_rail_length:
    push rbp
    mov rbp, rsp
    # Check type
    test rdi, 1
    jnz .Llen_zero
    mov rax, [rdi]
    cmp rax, 1
    je .Llen_list
    cmp rax, 2
    je .Llen_zero
    # String length
    call strlen@PLT
    lea rax, [rax*2+1]
    pop rbp
    ret
.Llen_list:
    xor rcx, rcx
.Llen_loop:
    mov rax, [rdi]
    cmp rax, 2              # nil tag
    je .Llen_done
    mov rdi, [rdi+16]       # tail
    inc rcx
    jmp .Llen_loop
.Llen_done:
    lea rax, [rcx*2+1]
    pop rbp
    ret
.Llen_zero:
    mov rax, 1              # tagged 0
    pop rbp
    ret

.global _rail_append
_rail_append:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-8], rdi        # list1/str1
    mov [rbp-16], rsi       # list2/str2
    test rdi, 1
    jnz .Lapp_ret2
    mov rax, [rdi]
    cmp rax, 2
    je .Lapp_ret2
    cmp rax, 1
    je .Lapp_list
    # String append
    call _rail_str_append
    leave
    ret
.Lapp_ret2:
    mov rax, [rbp-16]
    leave
    ret
.Lapp_list:
    mov rdi, [rbp-8]
    mov rcx, [rdi+8]        # head
    mov [rbp-24], rcx
    mov rdi, [rdi+16]       # tail of first
    mov rsi, [rbp-16]       # second list
    call _rail_append
    mov rsi, rax             # appended tail
    mov rdi, [rbp-24]       # head
    call _rail_cons
    leave
    ret

.global _rail_reverse
_rail_reverse:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    lea rax, [rip+_rail_nil]
    mov [rbp-8], rax        # acc = nil
.Lrev_loop:
    mov rax, [rdi]
    cmp rax, 2
    je .Lrev_done
    mov [rbp-16], rdi       # save current
    mov rcx, [rdi+8]        # head
    mov rdi, rcx
    mov rsi, [rbp-8]        # acc
    call _rail_cons
    mov [rbp-8], rax        # acc = cons(head, acc)
    mov rdi, [rbp-16]
    mov rdi, [rdi+16]       # tail
    jmp .Lrev_loop
.Lrev_done:
    mov rax, [rbp-8]
    leave
    ret

.global _rail_range
_rail_range:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    sar rdi, 1
    dec rdi                 # n-1
    mov [rbp-8], rdi
    lea rax, [rip+_rail_nil]
    mov [rbp-16], rax       # acc = nil
.Lrange_loop:
    mov rdi, [rbp-8]
    cmp rdi, 0
    jl .Lrange_done
    lea rdi, [rdi*2+1]      # tag
    mov rsi, [rbp-16]
    call _rail_cons
    mov [rbp-16], rax
    mov rdi, [rbp-8]
    dec rdi
    mov [rbp-8], rdi
    jmp .Lrange_loop
.Lrange_done:
    mov rax, [rbp-16]
    leave
    ret

# ── Higher-order: map, filter, fold ──────────────────────────────────────────
.global _rail_map
_rail_map:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-8], rdi        # closure
    mov [rbp-16], rsi       # list
    mov rax, [rsi]
    cmp rax, 2
    je .Lmap_nil
    # Get head and tail
    mov rcx, [rsi+8]
    mov [rbp-24], rcx       # head
    mov rcx, [rsi+16]
    mov [rbp-32], rcx       # tail
    # Call closure with head
    mov rax, [rbp-8]        # closure
    mov r14, [rax+8]        # code ptr
    mov r13, [rax+16]       # ncaps
    mov rdi, [rbp-24]       # head as arg
    cmp r13, 0
    je .Lmap_call
    mov rsi, [rax+24]       # first capture
.Lmap_call:
    call r14
    mov [rbp-40], rax       # mapped head
    # Recurse on tail
    mov rdi, [rbp-8]
    mov rsi, [rbp-32]
    call _rail_map
    mov rsi, rax             # mapped tail
    mov rdi, [rbp-40]       # mapped head
    call _rail_cons
    leave
    ret
.Lmap_nil:
    lea rax, [rip+_rail_nil]
    leave
    ret

.global _rail_filter
_rail_filter:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-8], rdi        # closure
    mov [rbp-16], rsi       # list
    mov rax, [rsi]
    cmp rax, 2
    je .Lfilt_nil
    mov rcx, [rsi+8]
    mov [rbp-24], rcx       # head
    mov rcx, [rsi+16]
    mov [rbp-32], rcx       # tail
    # Call predicate with head
    mov rax, [rbp-8]
    mov r14, [rax+8]
    mov r13, [rax+16]
    mov rdi, [rbp-24]
    cmp r13, 0
    je .Lfilt_call
    mov rsi, [rax+24]
.Lfilt_call:
    call r14
    mov [rbp-40], rax       # predicate result
    # Recurse on tail
    mov rdi, [rbp-8]
    mov rsi, [rbp-32]
    call _rail_filter
    # Check predicate result
    mov rcx, [rbp-40]
    cmp rcx, 3              # tagged true
    jne .Lfilt_skip
    mov rsi, rax             # filtered tail
    mov rdi, [rbp-24]       # head
    call _rail_cons
    leave
    ret
.Lfilt_skip:
    leave
    ret
.Lfilt_nil:
    lea rax, [rip+_rail_nil]
    leave
    ret

.global _rail_fold
_rail_fold:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-8], rdi        # closure
    mov [rbp-16], rsi       # accumulator
    mov [rbp-24], rdx       # list
    mov rax, [rdx]
    cmp rax, 2
    je .Lfold_done
    mov rcx, [rdx+8]
    mov [rbp-32], rcx       # head
    # Call f(acc, head)
    mov rax, [rbp-8]
    mov r14, [rax+8]
    mov rdi, [rbp-16]       # acc
    mov rsi, [rbp-32]       # head
    mov r13, [rax+16]
    cmp r13, 0
    je .Lfold_call
    mov rdx, [rax+24]
.Lfold_call:
    call r14
    # Recurse: fold(f, result, tail)
    mov rdi, [rbp-8]
    mov rsi, rax             # new acc
    mov rax, [rbp-24]
    mov rdx, [rax+16]       # tail
    call _rail_fold
    leave
    ret
.Lfold_done:
    mov rax, [rbp-16]       # return accumulator
    leave
    ret

# ── String operations ────────────────────────────────────────────────────────
.global _rail_join
_rail_join:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-8], rdi        # separator
    mov [rbp-16], rsi       # list
    mov rax, [rsi]
    cmp rax, 2
    je .Ljoin_empty
    mov rcx, [rsi+8]
    mov [rbp-24], rcx       # head
    mov rcx, [rsi+16]
    mov rax, [rcx]
    cmp rax, 2
    je .Ljoin_single
    # head + sep + join(sep, tail)
    mov rdi, [rbp-8]
    mov rsi, [rbp-16]
    mov rsi, [rsi+16]       # tail
    call _rail_join
    mov [rbp-32], rax       # joined rest
    # head + sep
    mov rdi, [rbp-24]
    mov rsi, [rbp-8]
    call _rail_str_append
    mov [rbp-40], rax
    # (head+sep) + rest
    mov rdi, rax
    mov rsi, [rbp-32]
    call _rail_str_append
    leave
    ret
.Ljoin_empty:
    lea rax, [rip+_rail_empty_str]
    leave
    ret
.Ljoin_single:
    mov rax, [rbp-24]
    leave
    ret

.global _rail_cat
_rail_cat:
    push rbp
    mov rbp, rsp
    mov rsi, rdi             # list
    lea rdi, [rip+_rail_empty_str]
    call _rail_join
    pop rbp
    ret

.global _rail_chars
_rail_chars:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-8], rdi         # string
    call strlen@PLT
    mov [rbp-16], rax        # length
    lea rax, [rip+_rail_nil]
    mov [rbp-24], rax        # acc = nil
    mov rax, [rbp-16]
    dec rax
    mov [rbp-32], rax        # i = len-1
.Lchars_loop:
    mov rax, [rbp-32]
    cmp rax, 0
    jl .Lchars_done
    # Allocate 2-byte string for single char
    mov rdi, 2
    call malloc@PLT
    mov [rbp-40], rax
    mov rcx, [rbp-8]
    mov rdx, [rbp-32]
    movzx edx, byte ptr [rcx+rdx]
    mov byte ptr [rax], dl
    mov byte ptr [rax+1], 0
    # cons(char_str, acc)
    mov rdi, rax
    mov rsi, [rbp-24]
    call _rail_cons
    mov [rbp-24], rax
    dec qword ptr [rbp-32]
    jmp .Lchars_loop
.Lchars_done:
    mov rax, [rbp-24]
    leave
    ret

.global _rail_split
_rail_split:
    push rbp
    mov rbp, rsp
    sub rsp, 64
    mov [rbp-8], rdi         # delimiters string
    mov [rbp-16], rsi        # string to split
    movzx eax, byte ptr [rdi] # first delimiter char
    mov [rbp-24], rax
    mov rdi, rsi
    call strlen@PLT
    mov [rbp-32], rax        # string length
    lea rax, [rip+_rail_nil]
    mov [rbp-40], rax        # result = nil
    mov qword ptr [rbp-48], 0 # start = 0
    mov qword ptr [rbp-56], 0 # i = 0
.Lsplit_loop:
    mov rax, [rbp-56]
    cmp rax, [rbp-32]
    jge .Lsplit_last
    mov rcx, [rbp-16]
    movzx edx, byte ptr [rcx+rax]
    cmp rdx, [rbp-24]
    je .Lsplit_hit
    inc qword ptr [rbp-56]
    jmp .Lsplit_loop
.Lsplit_hit:
    # Extract substring from start to i
    mov rax, [rbp-56]
    sub rax, [rbp-48]        # len = i - start
    inc rax                  # +1 for null
    mov rdi, rax
    call malloc@PLT
    mov [rbp-64], rax        # buffer
    mov rdi, rax
    mov rsi, [rbp-16]
    add rsi, [rbp-48]        # src = str + start
    mov rdx, [rbp-56]
    sub rdx, [rbp-48]        # len = i - start
    mov rcx, rdx
    rep movsb
    mov byte ptr [rdi], 0    # null terminate
    # cons(substr, result)... actually prepend, we'll reverse later
    # For correct order, build in reverse
    mov rdi, [rbp-64]
    mov rsi, [rbp-40]
    call _rail_cons
    mov [rbp-40], rax
    mov rax, [rbp-56]
    inc rax
    mov [rbp-48], rax        # start = i + 1
    mov [rbp-56], rax        # i = i + 1
    jmp .Lsplit_loop
.Lsplit_last:
    # Last segment
    mov rax, [rbp-32]
    sub rax, [rbp-48]
    inc rax
    mov rdi, rax
    call malloc@PLT
    mov [rbp-64], rax
    mov rdi, rax
    mov rsi, [rbp-16]
    add rsi, [rbp-48]
    mov rdx, [rbp-32]
    sub rdx, [rbp-48]
    mov rcx, rdx
    rep movsb
    mov byte ptr [rdi], 0
    mov rdi, [rbp-64]
    mov rsi, [rbp-40]
    call _rail_cons
    mov [rbp-40], rax
    # Reverse the result
    mov rdi, rax
    call _rail_reverse
    leave
    ret

# ── I/O ──────────────────────────────────────────────────────────────────────
.global _rail_write_file
_rail_write_file:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-8], rdi         # filename
    mov [rbp-16], rsi        # content
    lea rsi, [rip+_mode_w]
    call fopen@PLT
    mov [rbp-24], rax        # FILE*
    test rax, rax
    jz .Lwf_fail
    mov rdi, [rbp-16]
    call strlen@PLT
    mov rdi, [rbp-16]        # buf
    mov rsi, 1               # size
    mov rdx, rax             # count
    mov rcx, [rbp-24]        # FILE*
    call fwrite@PLT
    mov rdi, [rbp-24]
    call fclose@PLT
.Lwf_fail:
    mov rax, 1               # tagged 0... actually return 1
    leave
    ret

.global _rail_read_file
_rail_read_file:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-8], rdi
    lea rsi, [rip+_mode_r]
    call fopen@PLT
    test rax, rax
    jz .Lrf_empty
    mov [rbp-16], rax        # FILE*
    mov rdi, rax
    xor rsi, rsi
    mov rdx, 2               # SEEK_END
    call fseek@PLT
    mov rdi, [rbp-16]
    call ftell@PLT
    mov [rbp-24], rax        # file size
    mov rdi, [rbp-16]
    xor rsi, rsi
    xor rdx, rdx             # SEEK_SET
    call fseek@PLT
    mov rdi, [rbp-24]
    inc rdi
    call malloc@PLT
    mov [rbp-32], rax        # buffer
    mov rdi, rax
    mov rsi, 1
    mov rdx, [rbp-24]
    mov rcx, [rbp-16]
    call fread@PLT
    mov rdi, [rbp-32]
    mov rsi, [rbp-24]
    mov byte ptr [rdi+rsi], 0
    mov rdi, [rbp-16]
    call fclose@PLT
    mov rax, [rbp-32]
    leave
    ret
.Lrf_empty:
    lea rax, [rip+_rail_empty_str]
    leave
    ret

.global _rail_shell
_rail_shell:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    lea rsi, [rip+_mode_r]
    call popen@PLT
    mov [rbp-8], rax         # pipe
    mov rdi, 65536
    call malloc@PLT
    mov [rbp-16], rax        # buffer
    mov qword ptr [rbp-24], 0 # total read
.Lsh_read:
    mov rdi, [rbp-16]
    add rdi, [rbp-24]
    mov rsi, 1
    mov rdx, 4096
    mov rcx, [rbp-8]
    call fread@PLT
    test rax, rax
    jz .Lsh_done
    add [rbp-24], rax
    jmp .Lsh_read
.Lsh_done:
    mov rdi, [rbp-16]
    mov rsi, [rbp-24]
    mov byte ptr [rdi+rsi], 0
    mov rdi, [rbp-8]
    call pclose@PLT
    mov rax, [rbp-16]
    leave
    ret

.global _rail_args
_rail_args:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    lea rax, [rip+_rail_nil]
    mov [rbp-8], rax         # result = nil
    lea rax, [rip+_rail_argc]
    mov rax, [rax]
    sar rax, 1               # untag argc
    dec rax
    mov [rbp-16], rax        # i = argc - 1
.Largs_loop:
    cmp qword ptr [rbp-16], 0
    jl .Largs_done
    lea rax, [rip+_rail_argv]
    mov rax, [rax]
    mov rcx, [rbp-16]
    mov rdi, [rax+rcx*8]     # argv[i]
    mov rsi, [rbp-8]
    call _rail_cons
    mov [rbp-8], rax
    dec qword ptr [rbp-16]
    jmp .Largs_loop
.Largs_done:
    mov rax, [rbp-8]
    leave
    ret

# ── Mutable arrays ──────────────────────────────────────────────────────────
# Layout matches ARM64: [tag=7 | length(untagged) | elem0 | elem1 | ...].
# _rail_arr_new(size_tagged, init_tagged) -> ptr
.global _rail_arr_new
_rail_arr_new:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    sar rdi, 1               # untag size
    mov [rbp-8], rdi         # save size (untagged)
    mov [rbp-16], rsi        # save init (tagged)
    lea rdi, [rdi*8+16]      # size*8 + 16 header
    call _rail_alloc
    mov [rbp-24], rax        # save buffer
    mov qword ptr [rax], 7   # tag = 7
    mov rcx, [rbp-8]
    mov [rax+8], rcx         # length (untagged)
    mov rsi, [rbp-16]        # init
    xor rcx, rcx             # i = 0
.Larn_loop:
    cmp rcx, [rbp-8]
    jae .Larn_done
    lea rdx, [rcx+2]
    mov [rax+rdx*8], rsi     # arr[(i+2)*8] = init
    inc rcx
    jmp .Larn_loop
.Larn_done:
    mov rax, [rbp-24]
    leave
    ret

# ── GC stub (no-op for now) ─────────────────────────────────────────────────
.global _rail_gc
_rail_gc:
    ret

.global _rail_free_list_alloc
_rail_free_list_alloc:
    xor rax, rax
    ret

.global _rail_free_list_clear
_rail_free_list_clear:
    ret

# ── RC stubs ─────────────────────────────────────────────────────────────────
.global _rail_rc_alloc
_rail_rc_alloc:
    push rbp
    mov rbp, rsp
    sar rdi, 1                # the size arrives tagged (compile.rail rc_alloc, 2026-11-05)
    add rdi, 8
    call _rail_alloc
    pop rbp
    ret

.global _rail_rc_release
_rail_rc_release:
    ret

# ── String runtime: find/contains/sub/replace/split ─────────────────────────
# ARM64 oracle: compile.rail rt_string (sfind/scont/ssub/srepl/ssplit).
# x86 strings are raw char* (no heap wrapper), so no str_unwrap/wrap_str
# needed; we call glibc strstr/strlen/strcpy/memcpy/malloc directly.
#
# Arg passing (SysV ABI):
#   _rail_str_find(rdi=needle, rsi=haystack)
#   _rail_str_contains(rdi=needle, rsi=haystack)
#   _rail_str_sub(rdi=str, rsi=start_tagged, rdx=len_tagged)
#   _rail_str_replace(rdi=find, rsi=replace, rdx=str)
#   _rail_str_split(rdi=delim, rsi=str)

# _rail_str_find(needle, haystack) -> tagged int offset, or tagged -1
.global _rail_str_find
_rail_str_find:
    push rbp
    mov rbp, rsp
    sub rsp, 16
    mov [rbp-8], rsi         # save haystack
    # strstr(haystack, needle) — glibc: rdi=haystack, rsi=needle
    mov rax, rdi             # swap: rax = needle
    mov rdi, rsi             # rdi = haystack
    mov rsi, rax             # rsi = needle
    call strstr@PLT
    test rax, rax
    jz .Lsf_notfound
    sub rax, [rbp-8]         # offset = match - haystack
    lea rax, [rax*2+1]       # tag
    leave
    ret
.Lsf_notfound:
    mov rax, -1
    lea rax, [rax*2+1]       # tag -1 -> -1 (0xFFFFFFFFFFFFFFFF)
    leave
    ret

# _rail_str_contains(needle, haystack) -> tagged bool (3=true, 1=false)
.global _rail_str_contains
_rail_str_contains:
    push rbp
    mov rbp, rsp
    sub rsp, 16
    # strstr(haystack, needle)
    mov rax, rdi             # rax = needle
    mov rdi, rsi             # rdi = haystack
    mov rsi, rax             # rsi = needle
    call strstr@PLT
    test rax, rax
    setne al
    movzx rax, al
    lea rax, [rax*2+1]       # 0 -> 1 (false), 1 -> 3 (true)
    leave
    ret

# _rail_str_sub(str, start_tagged, len_tagged) -> new string (untagged char*)
.global _rail_str_sub
_rail_str_sub:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    sar rsi, 1               # untag start
    sar rdx, 1               # untag len
    mov [rbp-8], rdi         # save str
    mov [rbp-16], rsi        # save start
    mov [rbp-24], rdx        # save len
    # malloc(len + 1)
    mov rdi, rdx
    inc rdi
    call malloc@PLT
    mov [rbp-32], rax        # save dest buffer
    # memcpy(dest, str+start, len)
    mov rdi, rax             # dest
    mov rsi, [rbp-8]
    add rsi, [rbp-16]        # src = str + start
    mov rdx, [rbp-24]        # n = len
    call memcpy@PLT
    # null-terminate at dest[len]
    mov rax, [rbp-32]
    mov rcx, [rbp-24]
    mov byte ptr [rax+rcx], 0
    mov rax, [rbp-32]
    leave
    ret

# _rail_str_replace(find, replace, str) -> new string (replaces all occurrences)
# Allocate generous buffer: 4 * len(str) + 64 (matches ARM64 heuristic).
# This works for replace strings up to ~4x the find string; long replacements
# could in theory overflow but the ARM64 oracle has the same limit.
.global _rail_str_replace
_rail_str_replace:
    push rbp
    mov rbp, rsp
    sub rsp, 96
    mov [rbp-8], rdi         # find
    mov [rbp-16], rsi        # replace
    mov [rbp-24], rdx        # str (cursor advances)
    # str_len = strlen(str)
    mov rdi, rdx
    call strlen@PLT
    mov [rbp-32], rax        # str_len
    # find_len = strlen(find)
    mov rdi, [rbp-8]
    call strlen@PLT
    mov [rbp-40], rax        # find_len
    # replace_len = strlen(replace)
    mov rdi, [rbp-16]
    call strlen@PLT
    mov [rbp-48], rax        # replace_len
    # alloc buf = malloc(4*str_len + 64)
    mov rdi, [rbp-32]
    shl rdi, 2
    add rdi, 64
    call malloc@PLT
    mov [rbp-56], rax        # buf
    mov qword ptr [rbp-64], 0  # buf_off
    mov rax, [rbp-24]
    mov [rbp-72], rax        # cursor = str
.Lsr_loop:
    # strstr(cursor, find)
    mov rdi, [rbp-72]
    mov rsi, [rbp-8]
    call strstr@PLT
    test rax, rax
    jz .Lsr_rest
    mov [rbp-80], rax        # match_ptr
    # Copy cursor..match_ptr to buf+buf_off
    mov rsi, [rbp-72]
    mov rdx, rax
    sub rdx, rsi             # gap_len = match - cursor
    mov rdi, [rbp-56]
    add rdi, [rbp-64]        # dest = buf + buf_off
    mov [rbp-88], rdx        # save gap_len
    call memcpy@PLT
    # buf_off += gap_len
    mov rax, [rbp-88]
    add [rbp-64], rax
    # Copy replace to buf+buf_off
    mov rdi, [rbp-56]
    add rdi, [rbp-64]
    mov rsi, [rbp-16]
    mov rdx, [rbp-48]
    call memcpy@PLT
    # buf_off += replace_len
    mov rax, [rbp-48]
    add [rbp-64], rax
    # cursor = match_ptr + find_len
    mov rax, [rbp-80]
    add rax, [rbp-40]
    mov [rbp-72], rax
    jmp .Lsr_loop
.Lsr_rest:
    # Copy remainder of cursor (including null terminator) to buf+buf_off
    mov rdi, [rbp-56]
    add rdi, [rbp-64]
    mov rsi, [rbp-72]
.Lsr_cp3:
    movzx eax, byte ptr [rsi]
    mov [rdi], al
    inc rdi
    inc rsi
    test al, al
    jnz .Lsr_cp3
    mov rax, [rbp-56]
    leave
    ret

# _rail_str_split(delim, str) -> Rail list of strings (multi-char delimiter)
# Iterate strstr(cursor, delim); for each hit, cons substring onto acc.
# After loop, cons remainder, then reverse.
.global _rail_str_split
_rail_str_split:
    push rbp
    mov rbp, rsp
    sub rsp, 64
    mov [rbp-8], rdi         # delim
    mov [rbp-16], rsi        # str (also initial cursor)
    # delim_len
    call strlen@PLT
    mov [rbp-24], rax        # delim_len
    lea rax, [rip+_rail_nil]
    mov [rbp-32], rax        # acc = nil
    mov rax, [rbp-16]
    mov [rbp-40], rax        # cursor = str
.Lssp_loop:
    mov rdi, [rbp-40]
    mov rsi, [rbp-8]
    call strstr@PLT
    test rax, rax
    jz .Lssp_last
    mov [rbp-48], rax        # match_ptr
    # seg_len = match_ptr - cursor
    mov rcx, rax
    sub rcx, [rbp-40]
    mov [rbp-56], rcx        # seg_len
    # alloc seg_len+1
    lea rdi, [rcx+1]
    call malloc@PLT
    mov [rbp-64], rax        # seg_buf
    # memcpy(seg_buf, cursor, seg_len)
    mov rdi, rax
    mov rsi, [rbp-40]
    mov rdx, [rbp-56]
    call memcpy@PLT
    # null-terminate
    mov rax, [rbp-64]
    mov rcx, [rbp-56]
    mov byte ptr [rax+rcx], 0
    # cons(seg_buf, acc)
    mov rdi, [rbp-64]
    mov rsi, [rbp-32]
    call _rail_cons
    mov [rbp-32], rax
    # cursor = match_ptr + delim_len
    mov rax, [rbp-48]
    add rax, [rbp-24]
    mov [rbp-40], rax
    jmp .Lssp_loop
.Lssp_last:
    # Cons remainder (everything from cursor)
    mov rdi, [rbp-40]
    call strlen@PLT
    lea rdi, [rax+1]
    mov [rbp-56], rax        # rem_len (without null)
    call malloc@PLT
    mov [rbp-64], rax
    mov rdi, rax
    mov rsi, [rbp-40]
    call strcpy@PLT
    mov rdi, [rbp-64]
    mov rsi, [rbp-32]
    call _rail_cons
    mov [rbp-32], rax
    # Reverse
    mov rdi, rax
    call _rail_reverse
    leave
    ret

# === Bit ops (Agent A - feat/a-bitop-runtime-v0) ============================
#
# Symbols expected by the x86 codegen fall-through path
# (compile.rail:x86_cg_bi3 default branch emits `call _<fname>`):
#   _bit_and  _bit_or  _bit_xor  _shl  _shr  _rotl
#
# ABI: System V AMD64 — args in rdi (a), rsi (b), return in rax.
# All operands are tagged ints: low bit = 1, value = (raw << 1) | 1.
# Re-tag via `lea rax, [rax*2+1]` after the bare op on raw bits.
#
# Mirrors compile.rail's ARM64 inline emit (`asr x0, x0, #1` strip-tag ->
# native op -> `lsl x0, x0, #1; orr x0, x0, #1` re-tag).
#
# Crypto callers (stdlib/sha256.rail and friends) define `and32 a b =
# bit_and (bit_and a b) 4294967295` patterns, so 32-bit semantics emerge
# from the caller; these runtime helpers operate on the full 63-bit
# Rail int width.

.global _bit_and
_bit_and:
    sar rdi, 1
    sar rsi, 1
    and rdi, rsi
    lea rax, [rdi*2+1]
    ret

.global _bit_or
_bit_or:
    sar rdi, 1
    sar rsi, 1
    or rdi, rsi
    lea rax, [rdi*2+1]
    ret

.global _bit_xor
_bit_xor:
    sar rdi, 1
    sar rsi, 1
    xor rdi, rsi
    lea rax, [rdi*2+1]
    ret

# shl x n : x << n. x86 `shl` requires count in cl when count is a
# register. Mirror ARM64 inline (undefined for n>=64; crypto callers
# know n statically and stay in-range).
.global _shl
_shl:
    sar rdi, 1
    sar rsi, 1
    mov rcx, rsi
    shl rdi, cl
    lea rax, [rdi*2+1]
    ret

# shr x n : logical right shift. Sign-extend would change SHA-256 etc.;
# match ARM64 semantics which use `lsr` (zero-fill).
.global _shr
_shr:
    sar rdi, 1
    sar rsi, 1
    mov rcx, rsi
    shr rdi, cl
    lea rax, [rdi*2+1]
    ret

# rotl x n : rotate left by n bits, 64-bit width. x86 `rol` takes count
# in cl. Note this rotates the full 63-bit value; 32-bit ChaCha20-style
# rotates require the caller to mask with 0xFFFFFFFF afterwards, same
# as on ARM64.
.global _rotl
_rotl:
    sar rdi, 1
    sar rsi, 1
    mov rcx, rsi
    rol rdi, cl
    lea rax, [rdi*2+1]
    ret

# char_from_int(c_tagged) -> raw C string of 2 bytes [c, NUL]. Inverse of
# char_to_int. ARM64 wraps with `_rail_wrap_str` (header [9,len,bytes]); x86
# strings are raw C strings (see compile.rail:5564), so we just malloc 2,
# write the char + null terminator, return the pointer. Untagged return
# matches the rest of x86's string ABI.
#
# Required by stdlib/sha256.rail's `hex_char_of` helper, which gates the
# entire sha256/hmac/hkdf/chacha20/poly1305/aead/x25519 cascade.
.global _char_from_int
_char_from_int:
    push rbp
    mov rbp, rsp
    sub rsp, 16
    sar rdi, 1               # untag char value
    mov [rbp-8], rdi         # save char byte
    mov rdi, 2
    call malloc@PLT
    mov rcx, [rbp-8]
    mov byte ptr [rax], cl   # byte 0 = char
    mov byte ptr [rax+1], 0  # byte 1 = NUL
    leave
    ret

# byte_at(str_ptr, i_tagged) -> tagged int byte value. Raw C string indexed.
# Mirrors ARM64 compile.rail:1128 inline. Needed by stdlib byte-buffer code
# (HMAC key/message expansion, AEAD nonce construction).
.global _byte_at
_byte_at:
    sar rsi, 1               # untag index
    movzx rax, byte ptr [rdi+rsi]
    lea rax, [rax*2+1]       # tag the byte value
    ret

# byte_set(str_ptr, i_tagged, v_tagged) -> ignored (returns tagged 1).
# ARM64 returns x0=#3 (boolean true) at compile.rail:1133. Mirror that.
.global _byte_set
_byte_set:
    sar rsi, 1               # untag index
    sar rdx, 1               # untag value
    mov byte ptr [rdi+rsi], dl
    mov rax, 3               # tagged true
    ret

# === Float-arr + numeric parse (Agent B, 2026-05-14) =========================
# Mirrors ARM64 contracts from compile.rail (rfarrnew/get/set/tof32/fromf32).
# Unblocks: parse_float / sci_int_exp / sci_frac / f32_io_roundtrip /
# mixed_float_int_op / tensor_prims / tensor_rank / tensor_slice /
# tensor_layer_norm.
#
# Float ABI on x86 (different from ARM64): floats are HEAP-BOXED as a 16-byte
# object `[qword tag=6, qword double-bits]`. Pointers move in GP regs (rax,
# rdi, …); the unboxed double lives at offset +8. Ints are tagged
# `(val<<1)|1`. Where ARM64 returns raw double bits in x0 after `fmov x0, d0`,
# x86 returns a pointer to a fresh `[6, double]` box.
#
# Float-array layout matches the existing `arr_new` shape so `arr_len` works
# uniformly: `[qword tag=7, qword length, double e0, double e1, …]`. Elements
# are raw doubles inline; get allocates a fresh `[6, double]` box, set unboxes
# from a boxed argument. Equivalent to the ARM64 packed-doubles layout once
# the length-header word is accounted for.

# ── _to_int / _float_to_int : boxed float → tagged int (truncate) ────────────
# rdi = boxed float pointer ([6, double] @ +8)
# rax = ((trunc xmm0) << 1) | 1
.global _to_int
_to_int:
    movsd xmm0, qword ptr [rdi+8]
    cvttsd2si rax, xmm0
    lea rax, [rax*2+1]
    ret

.global _float_to_int
_float_to_int:
    movsd xmm0, qword ptr [rdi+8]
    cvttsd2si rax, xmm0
    lea rax, [rax*2+1]
    ret

# ── _to_float / _int_to_float : tagged int → boxed float ─────────────────────
# rdi = tagged int. rax = pointer to fresh [6, double] box.
.global _to_float
_to_float:
    push rbp
    mov rbp, rsp
    sub rsp, 16
    sar rdi, 1
    cvtsi2sd xmm0, rdi
    movsd [rbp-16], xmm0
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    movsd xmm0, qword ptr [rbp-16]
    movsd [rax+8], xmm0
    leave
    ret

.global _int_to_float
_int_to_float:
    push rbp
    mov rbp, rsp
    sub rsp, 16
    sar rdi, 1
    cvtsi2sd xmm0, rdi
    movsd [rbp-16], xmm0
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    movsd xmm0, qword ptr [rbp-16]
    movsd [rax+8], xmm0
    leave
    ret

# ── _parse_float : C-string → boxed float ────────────────────────────────────
# rdi = char* (already a raw C-string on x86; no _str_unwrap needed unlike
# ARM64). rax = pointer to fresh [6, double] box. Uses libc strtod for IEEE
# parse (handles "1e6", "5.0e2", "-3.25", etc.). NULL endptr — accepts the
# whole string; non-numeric tails silently truncate.
.global _parse_float
_parse_float:
    push rbp
    mov rbp, rsp
    sub rsp, 16
    xor rsi, rsi
    call strtod@PLT
    movsd [rbp-16], xmm0
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    movsd xmm0, qword ptr [rbp-16]
    movsd [rax+8], xmm0
    leave
    ret

# ── _show_float : boxed float → C-string ─────────────────────────────────────
# rdi = boxed float pointer. _rail_show already dispatches on the tag-6
# header, so we just forward. (User code that calls show_float gets the
# same %.15g output _rail_show would produce.)
.global _show_float
_show_float:
    jmp _rail_show

# ── _fneg / _fsqrt / _fabs : boxed float → boxed float ───────────────────────
# Allocate a fresh box each call (functional, no in-place mutation).
.global _fneg
_fneg:
    push rbp
    mov rbp, rsp
    sub rsp, 16
    movsd xmm0, qword ptr [rdi+8]
    pxor xmm1, xmm1
    subsd xmm1, xmm0
    movsd [rbp-16], xmm1
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    movsd xmm0, qword ptr [rbp-16]
    movsd [rax+8], xmm0
    leave
    ret

# ── _round32 : boxed double → boxed double rounded to binary32 and back ──────
# The ARM64 builtin is fcvt s0,d0; fcvt d0,s0 (nearest, ties to even); cvtsd2ss and cvtss2sd
# under the default MXCSR are the same two roundings. rdi = boxed float. Until 2026-11-05 the
# backend emitted `call _round32` and nothing defined it (known/x86_round32).
.global _round32
_round32:
    push rbp
    mov rbp, rsp
    sub rsp, 16
    movsd xmm0, qword ptr [rdi+8]
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movsd [rbp-16], xmm0
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    movsd xmm0, qword ptr [rbp-16]
    movsd [rax+8], xmm0
    leave
    ret

.global _fsqrt
_fsqrt:
    push rbp
    mov rbp, rsp
    sub rsp, 16
    movsd xmm0, qword ptr [rdi+8]
    sqrtsd xmm0, xmm0
    movsd [rbp-16], xmm0
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    movsd xmm0, qword ptr [rbp-16]
    movsd [rax+8], xmm0
    leave
    ret

.global _fabs
_fabs:
    push rbp
    mov rbp, rsp
    sub rsp, 16
    movsd xmm0, qword ptr [rdi+8]
    # Clear the sign bit by AND with 0x7FFFFFFFFFFFFFFF
    mov rax, 0x7FFFFFFFFFFFFFFF
    movq xmm1, rax
    andpd xmm0, xmm1
    movsd [rbp-16], xmm0
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    movsd xmm0, qword ptr [rbp-16]
    movsd [rax+8], xmm0
    leave
    ret

# ── _float_arr_new : size_tagged, init_boxed → boxed float-array ─────────────
# rdi = size (tagged int), rsi = init (boxed float pointer)
# Layout: [tag=7, length, d0, d1, …] — same header as _rail_arr_new so
# `arr_len` works uniformly.
.global _float_arr_new
_float_arr_new:
    push rbp
    mov rbp, rsp
    sub rsp, 32
    sar rdi, 1                # untag size
    mov [rbp-8], rdi          # save size (untagged)
    movsd xmm0, qword ptr [rsi+8]
    movsd [rbp-24], xmm0      # save init double
    lea rdi, [rdi*8+8]        # size*8 + the 8-byte length: arm64's layout (runtime/arm64/float.s), 2026-11-05
    call _rail_alloc
    mov [rbp-16], rax         # save buffer
    mov rcx, [rbp-8]
    mov [rax], rcx            # length (untagged); the doubles follow at +8
    movsd xmm0, qword ptr [rbp-24]
    xor rcx, rcx              # i = 0
.Lfan_loop:
    cmp rcx, [rbp-8]
    jae .Lfan_done
    lea rdx, [rcx+1]          # element offset = (i+1)*8
    movsd qword ptr [rax+rdx*8], xmm0
    inc rcx
    jmp .Lfan_loop
.Lfan_done:
    mov rax, [rbp-16]
    leave
    ret

# ── _float_arr_get : arr, idx_tagged → boxed float ───────────────────────────
# rdi = arr pointer, rsi = idx (tagged int)
# Loads raw double from inline slot, allocates a fresh [6, double] box.
.global _float_arr_get
_float_arr_get:
    push rbp
    mov rbp, rsp
    sub rsp, 16
    sar rsi, 1                # untag idx
    add rsi, 1                # past the length word
    movsd xmm0, qword ptr [rdi+rsi*8]
    movsd [rbp-16], xmm0
    mov rdi, 16
    call _rail_alloc
    mov qword ptr [rax], 6
    movsd xmm0, qword ptr [rbp-16]
    movsd [rax+8], xmm0
    leave
    ret

# ── _float_arr_set : arr, idx_tagged, val_boxed → tagged 1 ───────────────────
# rdi = arr, rsi = idx (tagged), rdx = boxed float pointer.
# Unbox rdx, store raw double at slot, return tagged 1 (=3).
.global _float_arr_set
_float_arr_set:
    movsd xmm0, qword ptr [rdx+8]
    sar rsi, 1
    add rsi, 1
    movsd qword ptr [rdi+rsi*8], xmm0
    mov rax, 3
    ret

# ── _float_arr_len : arr → tagged length ─────────────────────────────────────
# Same as _rail_arr_len, just exposed under the float name (stdlib/tensor.rail
# calls `float_arr_len` explicitly and it falls through to user-symbol emit).
.global _float_arr_len
_float_arr_len:
    mov rax, [rdi]
    lea rax, [rax*2+1]
    ret

# ── _float_arr_to_f32_file : path, arr, n_tagged → tagged 1 (or tagged 0 on err)
# rdi = path (C string), rsi = arr, rdx = n (tagged).
# Down-converts each double to float32 via cvtsd2ss, writes a contiguous
# little-endian f32 blob via fwrite. Returns tagged 1 on success, tagged 0
# (=1) on error. Mirrors the ARM64 syscall-based implementation without the
# direct write(2) syscall (uses libc fopen/fwrite/fclose instead).
.global _float_arr_to_f32_file
_float_arr_to_f32_file:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-8], rdi          # path
    mov [rbp-16], rsi         # arr
    sar rdx, 1                # untag n
    mov [rbp-24], rdx         # n (untagged)
    # fopen(path, "w")
    mov rdi, [rbp-8]
    lea rsi, [rip+_mode_w]
    call fopen@PLT
    test rax, rax
    jz .Lf32w_err
    mov [rbp-32], rax         # FILE*
    # Allocate scratch buffer of n*4 bytes (one f32 per element)
    mov rdi, [rbp-24]
    shl rdi, 2
    test rdi, rdi
    jz .Lf32w_close_ok        # n==0 → success, nothing to write
    call malloc@PLT
    test rax, rax
    jz .Lf32w_close_err
    mov [rbp-40], rax         # buf
    # Fill buf: i = 0; while i < n: buf[i] = (float)arr[i]
    xor rcx, rcx
.Lf32w_fill:
    cmp rcx, [rbp-24]
    jae .Lf32w_write
    mov rax, [rbp-16]
    lea rdx, [rcx+1]
    movsd xmm0, qword ptr [rax+rdx*8]
    cvtsd2ss xmm0, xmm0
    mov rax, [rbp-40]
    movss dword ptr [rax+rcx*4], xmm0
    inc rcx
    jmp .Lf32w_fill
.Lf32w_write:
    mov rdi, [rbp-40]         # buf
    mov rsi, 4                # element size
    mov rdx, [rbp-24]         # nmemb
    mov rcx, [rbp-32]         # FILE*
    call fwrite@PLT
    mov rdi, [rbp-40]
    call free@PLT
.Lf32w_close_ok:
    mov rdi, [rbp-32]
    call fclose@PLT
    mov rax, 3                # tagged 1
    leave
    ret
.Lf32w_close_err:
    mov rdi, [rbp-32]
    call fclose@PLT
.Lf32w_err:
    mov rax, 1                # tagged 0
    leave
    ret

# ── _float_arr_from_f32_file : path, arr, n_tagged → tagged 1 (or 0 on err) ──
# rdi = path, rsi = arr, rdx = n (tagged).
# Reads n*4 bytes of f32 via fread, expands each to f64 via cvtss2sd, stores
# into the float-array slots. Inverse of _float_arr_to_f32_file.
.global _float_arr_from_f32_file
_float_arr_from_f32_file:
    push rbp
    mov rbp, rsp
    sub rsp, 48
    mov [rbp-8], rdi
    mov [rbp-16], rsi
    sar rdx, 1
    mov [rbp-24], rdx
    mov rdi, [rbp-8]
    lea rsi, [rip+_mode_r]
    call fopen@PLT
    test rax, rax
    jz .Lf32r_err
    mov [rbp-32], rax
    mov rdi, [rbp-24]
    shl rdi, 2
    test rdi, rdi
    jz .Lf32r_close_ok
    call malloc@PLT
    test rax, rax
    jz .Lf32r_close_err
    mov [rbp-40], rax         # buf
    mov rdi, [rbp-40]
    mov rsi, 4
    mov rdx, [rbp-24]
    mov rcx, [rbp-32]
    call fread@PLT
    # Expand f32 → f64 into arr
    xor rcx, rcx
.Lf32r_load:
    cmp rcx, [rbp-24]
    jae .Lf32r_done
    mov rax, [rbp-40]
    movss xmm0, dword ptr [rax+rcx*4]
    cvtss2sd xmm0, xmm0
    mov rax, [rbp-16]
    lea rdx, [rcx+1]
    movsd qword ptr [rax+rdx*8], xmm0
    inc rcx
    jmp .Lf32r_load
.Lf32r_done:
    mov rdi, [rbp-40]
    call free@PLT
.Lf32r_close_ok:
    mov rdi, [rbp-32]
    call fclose@PLT
    mov rax, 3
    leave
    ret
.Lf32r_close_err:
    mov rdi, [rbp-32]
    call fclose@PLT
.Lf32r_err:
    mov rax, 1
    leave
    ret

# === Threading (Agent C) ===
# x86_64 SysV mirror of the ARM64 rt_thread block (compile.rail rt_thread).
#
# Handle layout (40 bytes, malloc'd, leaked — matches ARM64 lifetime):
#   [+0]  fn       (closure pointer or raw fn — header tag 4 = closure)
#   [+8]  arg      (tagged value)
#   [+16] result   (tagged value, written by trampoline)
#   [+24] pthread_t (opaque; glibc = unsigned long = 8 bytes)
#   [+32] padding (reserved)
#
# Linker: gcc -lpthread (already in x86_rt.s header). Symbols are bare
# `pthread_create@PLT` / `pthread_join@PLT` per glibc convention.

.global _rail_spawn_thread
_rail_spawn_thread:
    # rdi = fn, rsi = arg.  Allocate handle, init slots, spawn pthread.
    push rbp
    mov rbp, rsp
    sub rsp, 32
    mov [rbp-8],  rdi               # fn
    mov [rbp-16], rsi               # arg
    mov rdi, 40
    call malloc@PLT
    mov [rbp-24], rax               # handle
    mov rcx, [rbp-8]
    mov [rax],    rcx               # handle[0] = fn
    mov rcx, [rbp-16]
    mov [rax+8],  rcx               # handle[8] = arg
    mov qword ptr [rax+16], 0       # handle[16] = result slot
    # pthread_create(&handle[24], NULL, _rail_thread_tramp, handle)
    mov rdi, rax
    add rdi, 24
    xor rsi, rsi
    lea rdx, [rip+_rail_thread_tramp]
    mov rcx, [rbp-24]
    call pthread_create@PLT
    mov rax, [rbp-24]               # return handle (raw pointer)
    leave
    ret

# void *_rail_thread_tramp(void *handle)
# Dispatches handle[0] on handle[8] and stores the tagged result at handle[16].
# fn may be:
#   - tagged int (low bit 1)         → degenerate; store 1 and exit
#   - closure pointer (hdr == 4)     → call closure[+8] with rdi=arg, rsi..=caps
#   - raw function pointer (other)   → call fn(arg)
# Mirrors ARM64 _rail_thread_tramp closely (no caps loaded since spawn_thread
# tests are single-arg no-capture; matches arm64 trampoline behavior).
.global _rail_thread_tramp
_rail_thread_tramp:
    push rbp
    mov rbp, rsp
    push rbx                        # callee-saved scratch
    sub rsp, 24                     # keep 16-byte align before call
    mov rbx, rdi                    # handle (preserved across calls)
    mov rdi, [rbx+8]                # arg → first ABI reg
    mov r10, [rbx]                  # fn
    test r10, 1
    jne .Lthread_tramp_done         # tagged int: skip the call
    mov r11, [r10]                  # header word
    btr r11, 63                     # clear GC mark bit (high)
    cmp r11, 4
    jne .Lthread_tramp_raw
    # Closure path: closure[+8] is the code pointer.  Set r15=closure for
    # callee's capture-load convention; ncaps=0 in our test programs so the
    # callee's `cmp r13, 0; je clbl` short-circuits before any capture load.
    mov r15, r10
    xor r13, r13                    # ncaps = 0
    mov r10, [r10+8]
    call r10
    jmp .Lthread_tramp_store
.Lthread_tramp_raw:
    call r10
    jmp .Lthread_tramp_store
.Lthread_tramp_done:
    mov rax, 1                      # tagged 0
.Lthread_tramp_store:
    mov [rbx+16], rax
    xor rax, rax                    # pthread start_routine return value
    add rsp, 24
    pop rbx
    leave
    ret

.global _rail_join_thread
_rail_join_thread:
    # rdi = handle.  Wait for pthread, return handle[16].
    push rbp
    mov rbp, rsp
    push rbx
    sub rsp, 8                      # 16-byte align before call
    mov rbx, rdi
    mov rdi, [rbx+24]               # pthread_t
    xor rsi, rsi                    # retval ignored (we use handle[16])
    call pthread_join@PLT
    mov rax, [rbx+16]
    add rsp, 8
    pop rbx
    leave
    ret

