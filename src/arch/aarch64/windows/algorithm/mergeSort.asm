.text
.p2align 2
.global __merge_sort
.def __merge_sort; .scl 2; .type 32; .endef

__merge_sort:
    cmp w1, #1
    b.le 9f

    sxtw x1, w1
    mov x3, #1

1:  mov x4, #0
2:  add x5, x4, x3
    cmp x5, x1
    csel x5, x5, x1, lt

    add x6, x5, x3
    
    cmp x6, x1
    csel x6, x6, x1, lt

    mov x7, x4
    mov x9, x5
    mov x10, x4

3:  cmp x10, x6
    b.ge 7f

    cmp x7, x5
    b.ge 5f

    cmp x9, x6
    b.ge 4f

    ldr w11, [x0, x7, lsl #2]
    ldr w12, [x0, x9, lsl #2]

    cmp w11, w12
    b.gt 5f

4:  ldr w11, [x0, x7, lsl #2]
    add x7, x7, #1
    b 6f

5:  ldr w11, [x0, x9, lsl #2]
    add x9, x9, #1

6:  str w11, [x2, x10, lsl #2]
    add x10, x10, #1
    b 3b

7:  mov x10, x4

8:  cmp x10, x6
    b.ge 10f

    ldr w11, [x2, x10, lsl #2]
    str w11, [x0, x10, lsl #2]
    
    add x10, x10, #1
    b 8b

10: mov x4, x6
    cmp x4, x1
    b.lt 2b

    lsl x3, x3, #1

    cmp x3, x1
    b.lt 1b

9:  ret