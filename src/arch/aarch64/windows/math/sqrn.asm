.text
.p2align 2
.global __sqrn
.def __sqrn; .scl 2; .type 32; .endef

__sqrn:
    mul x0, x0, x0
    ret