.text
.p2align 2
.global __cos
.def __cos; .scl 2; .type 32; .endef

__cos:
    stp x29, x30, [sp, #-16]!
    mov x29, sp

    bl cos

    ldp x29, x30, [sp], #16
    ret