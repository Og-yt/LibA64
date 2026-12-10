.text
.p2align 2
.global __insertion_sort
.def __insertion_sort; .scl 2; .type 32; .endef

__insertion_sort:
    mov w2, #1

1:  cmp w2, w1
    b.ge 4f

    ldr w3, [x0, w2, sxtw #2]
    mov w4, w2

2:  cbz w4, 3f
    sub w6, w4, #1

    ldr w5, [x0, w6, sxtw #2]
    
    cmp w5, w3
    b.le 3f

    str w5, [x0, w4, sxtw #2]
    mov w4, w6
    b 2b

3:  str w3, [x0, w4, sxtw #2]
    add w2, w2, #1
    b 1b

4:  ret