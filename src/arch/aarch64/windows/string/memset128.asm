.text
.p2align 2
.global __memset128_
.def __memset128_; .scl 2; .type 32; .endef

__memset128_:
    mov x3, x0
    dup v0.16b, w1

.__memset128_loop:
    cmp x2, #16
    b.lo .__memset128_remain

    str q0, [x3], #16
    sub x2, x2, #16

    b .__memset128_loop

.__memset128_remain:
    cbz x2, .__memset128_loop_end

.__memset128_byte_loop:
    strb w1, [x3], #1
    
    subs x2, x2, #1
    b.ne .__memset128_byte_loop

.__memset128_loop_end:
    ret