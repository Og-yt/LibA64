.text
.p2align 2
.global __memcpy
.def __memcpy; .scl 2; .type 32; .endef

__memcpy:
    mov x3, x0
    cbz x2, .__memcpy_done

.__memcpy_copy_QWORD:
    cmp x2, #8
    b.lo .__memcpy_copy_byte
    
    ldr x4, [x1], #8
    str x4, [x3], #8
    sub x2, x2, #8
    b .__memcpy_copy_QWORD

.__memcpy_copy_byte:
    cbz x2, .__memcpy_done

    ldrb w4, [x1], #1
    strb w4, [x3], #1

    sub x2, x2, #1

    b .__memcpy_copy_byte

.__memcpy_done:
    ret