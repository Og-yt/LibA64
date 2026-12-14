.text
.p2align 2
.global __memcmp
.def __memcmp; .scl 2; .type 32; .endef

__memcmp:
    cbz x2, .__memcmp_equal

.__memcmp_loop:
    ldrb w3, [x0], #1
    ldrb w4, [x1], #1

    cmp w3, w4
    b.ne .__memcmp_diff

    subs x2, x2, #1
    b.ne .__memcmp_loop

.__memcmp_equal:
    mov w0, #0
    ret

.__memcmp_diff:
    sub w0, w3, w4
    ret