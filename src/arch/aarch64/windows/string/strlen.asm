.text
.p2align 2
.global __strlen
.def __strlen; .scl 2; .type 32; .endef

__strlen:
    mov x1, x0

.__loop:
    ldrb w2, [x1], #1
    cbnz w2, .__loop

    sub x0, x1, x0
    sub x0, x0, #1

    ret