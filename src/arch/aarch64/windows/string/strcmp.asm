.text
.p2align 2
.global __strcmp
.def __strcmp; .scl 2; .type 32; .endef

__strcmp:
.__loop:
    ldrb w2, [x0], #1
    ldrb w3, [x1], #1

    cmp w2, #0
    ccmp w2, w3, #0, ne
    b.eq .__loop

    sub w0, w2, w3
    ret