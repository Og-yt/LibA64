.text
.p2align 2
.global __atan
.def __atan; .scl 2; .type 32; .endef

__atan:
    stp x29, x30, [sp, #-16]!
    mov x29, sp

    bl atan

    ldp x29, x30, [sp], #16
    ret