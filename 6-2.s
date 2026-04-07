        .file   "2.c"
        .text
        .globl  f
        .type   f, @function
f:
.LFB2:
        .cfi_startproc
        pushq   %rbp
        .cfi_def_cfa_offset 16
        .cfi_offset 6, -16
        movq    %rsp, %rbp
        .cfi_def_cfa_register 6
        pushq   %rbx
        subq    $56, %rsp
        .cfi_offset 3, -24
        movq    %fs:40, %rax
        movq    %rax, -24(%rbp)
        xorl    %eax, %eax
        leaq    -48(%rbp), %rax
        movq    %rax, %rdi
        movl    $0, %eax
        call    gets
        leaq    -32(%rbp), %rax
        movq    %rax, %rdi
        movl    $0, %eax
        call    gets
        leaq    -48(%rbp), %rax
        movq    %rax, %rdi
        call    strlen
        movq    %rax, %rbx
        leaq    -32(%rbp), %rax
        movq    %rax, %rdi
        call    strlen
        addq    %rbx, %rax
        movq    %rax, %rdi
        call    malloc
        movq    %rax, -56(%rbp)
        leaq    -48(%rbp), %rdx
        movq    -56(%rbp), %rax
        movq    %rdx, %rsi
        movq    %rax, %rdi
        call    strcat
        leaq    -32(%rbp), %rdx
        movq    -56(%rbp), %rax
        movq    %rdx, %rsi
        movq    %rax, %rdi
        call    strcat
        movq    -56(%rbp), %rax
        movq    %rax, %rdi
        call    puts
        nop
        movq    -24(%rbp), %rax
        xorq    %fs:40, %rax
        je      .L2
        call    __stack_chk_fail
.L2:
        addq    $56, %rsp
        popq    %rbx
        popq    %rbp
        .cfi_def_cfa 7, 8
        ret
        .cfi_endproc
.LFE2:
        .size   f, .-f
        .globl  main
        .type   main, @function
main:
.LFB3:
        .cfi_startproc
        pushq   %rbp
        .cfi_def_cfa_offset 16
        .cfi_offset 6, -16
        movq    %rsp, %rbp
        .cfi_def_cfa_register 6
        movl    $0, %eax
        call    f
        movl    $0, %eax
        popq    %rbp
        .cfi_def_cfa 7, 8
        ret
        .cfi_endproc
.LFE3:
        .size   main, .-main
        .ident  "GCC: (Ubuntu 5.4.0-6ubuntu1~16.04.12) 5.4.0 20160609"
        .section        .note.GNU-stack,"",@progbits
