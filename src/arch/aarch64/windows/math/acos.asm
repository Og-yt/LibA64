.text
.p2align 2
.global __acos
.def __acos; .scl 2; .type 32; .endef

__acos:
    stp x29, x30, [sp, #-16]!
    mov x29, sp

    bl acos

    ldp x29, x30, [sp], #16
    ret