.text
.p2align 2
.global __heap_sort
.def __heap_sort; .scl 2; .type 32; .endef

__heap_sort:
    cmp w1, #1
    b.le 9f

    mov w3, w1
    lsr w4, w1, #1

1:  sub w4, w4, #1
    mov w2, w4
    mov w8, #0

    b 3f

2:  sub w3, w3, #1
    ldr w6, [x0]
    ldr w7, [x0, w3, sxtw #2]
    
    str w6, [x0]
    str w6, [x0, w3, sxtw #2]

    mov w2, #0
    mov w8, #1

3:  lsr w9, w3, #1
    cmp w2, w9
    b.ge 6f

    lsl w5, w2, #1
    add w5, w5, #1

    ldr w6, [x0, w5, sxtw #2]

    add w9, w5, #1
    
    cmp w9, w3
    b.ge 4f

    ldr w7, [x0, w9, sxtw #2]
    
    cmp w7, w6
    csel w5, w9, w5, gt
    csel w6, w7, w6, gt

4:  ldr w7, [x0, w2, sxtw #2]
    cmp w7, w6
    b.ge 6f

    str w6, [x0, w2, sxtw #2]
    str w7, [x0, w5, sxtw #2]

    mov w2, w5
    b 3b

6:  cbnz w8, 7f
    cbnz w4, 1b

7:  cmp w3, #1
    b.gt 2b

9:  ret