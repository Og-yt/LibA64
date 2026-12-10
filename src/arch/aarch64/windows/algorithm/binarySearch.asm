.text
.p2align 2
.global __binary_search
.def __binary_search; .scl 2; .type 32; .endef

__binary_search:
    mov w3, #0
    mov w4, w1

1:  cmp w3, w4
    b.ge 3f

    sub w5, w4, w3
    add w5, w3, w5, lsr #1

    ldr w6, [x0, w5, sxtw #2]

    cmp w6, w2
    b.eq 4f
    b.gt 2f

    add w3, w5, #1
    b 1b

2:  mov w4, w5
    b 1b

3:  mov w0, #-1
    ret

4:  mov w0, w5
    ret