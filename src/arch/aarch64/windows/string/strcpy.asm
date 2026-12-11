.text
.p2align 2
.global __strcpy
.def __strcpy; .scl 2; .type 32; .endef 

__strcpy:
    mov x2, x0 

.__loop:
    ldrb w3, [x1], #1
    strb w3, [x2], #1

    cbnz w3, .__loop

    ret