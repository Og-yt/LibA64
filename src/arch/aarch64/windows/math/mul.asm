.text
.p2align 2
.global __mul
.def __mul; .scl 2; .type 32; .endef

__mul:
    fmul d0, d1, d2
    ret