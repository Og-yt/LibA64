.text
.p2align 2
.global __strdup
.def __strdup; .scl 2; .type 32; .endef

__strdup:
    stp x29, x30, [sp, #-32]!
    mov x29, sp

    stp x19, x20, [sp, #-16]

    mov x19, x0

    mov x20, #0

.__strdup_loop:
    ldrb w0, [x19, x20]
    
    add x20, x20, #1
    cbnz w0, .__strdup_loop

    mov x0, x20
    bl malloc
    cbz x0, .__strdup_end

    mov x2, #0

.__strdup_copy:
    ldrb w1, [x19, x2]
    strb w1, [x0, x2]
    add x2, x2, #1

    cmp x2, x20
    b.lt .__strdup_copy

.__strdup_end:
    ldp x19, x20, [sp], #16
    ldp x29, x30, [sp], #32
    
    ret