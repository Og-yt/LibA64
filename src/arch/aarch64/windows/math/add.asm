.text
.p2align 2
.global arm64asm_add_f64
.def arm64asm_add_f64; .scl 2; .type 32; .endef

arm64asm_add_f64:
    fadd d0, d0, d1
    ret