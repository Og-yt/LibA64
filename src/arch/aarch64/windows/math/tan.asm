.text
.p2align 2
.global __tan
.def __tan; .scl 2; .type 32; .endef

__tan:
    stp x29, x30, [sp, #-16]!
    mov x29, sp

    bl tan

    ldp x29, x30, [sp], #16
    ret