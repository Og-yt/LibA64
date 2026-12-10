.text
.p2align 2
.global __sin
.def __sin; .scl 2; .type 32; .endef

__sin:
    stp x29, x30, [sp, #-16]!
    mov x29, sp

    bl sin

    ldp x29, x30, [sp], #16
    ret