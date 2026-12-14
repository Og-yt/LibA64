.text
.p2align 2
.global __memset
.def __memset; .scl 2; .type 32; .endef

__memset:
    mov x3, x0
    cbz x2, .__memset_end

.__memset_loop:
    strb w1, [x3], #1
    
    subs x2, x2, #1
    b.ne .__memset_loop

.__memset_end:
    ret