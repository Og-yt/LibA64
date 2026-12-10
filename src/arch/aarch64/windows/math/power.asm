.text
.p2align 2
.global __power
.def __power; .scl 2; .type 32; .endef

__power:
    mov x2, #1
    cbz x1, .Ldone

.Lloop:
    tbz x1, #0, .Lsquare
    mul x2, x2, x0

.Lsquare:
    lsr x1, x1, #1
    cbz x1, .Ldone
    mul x0, x0, x0
    b   .Lloop

.Ldone:
    mov x0, x2
    ret