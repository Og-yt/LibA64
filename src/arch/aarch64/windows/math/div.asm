.text
.p2align 2
.global __div
.def __div; .scl 2; .type 32; .endef

__div:
    fdiv d0, d1, d2
    ret