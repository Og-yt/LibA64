.text
.p2align 2
.global __bubble_sort
.def __bubble_sort; .scl 2; .type 32; .endef

__bubble_sort:
    sub w2, w1, #1
    cmp w1, #1
    b.le 4f

1:  mov w3, #0 
2:  ldr w4, [x0, w3, sxtw #2]
    add w6, w3, #1
    ldr w5, [x0, w6, sxtw #2]

    cmp w4, w5
    b.le 3f

    str w5, [x0, w3, sxtw #2]
    str w4, [x0, w6, sxtw #2]

3:  add w3, w3, #1
    cmp w3, w2
    b.lt 2b

    subs w2, w2, #1
    b.gt 1b

4:  ret