.text
.p2align 2
.global __bst_insert
.def __bst_insert; .scl 2; .type 32; .endef

__bst_insert:
    cbz x0, 4f
    mov x2, x0
    
    ldr w3, [x1]

1:  ldr w4, [x2]
    cmp w3, w4
    b.eq 5f

    mov x5, #8
    mov x6, #16

    csel x5, x5, x6, lt
    ldr x6, [x2, x5]

    cbz x6, 3f
    mov x2, x6
    b 1b

3:  str x1, [x2, x5]
    ret

4:  mov x0, x1

5:  ret