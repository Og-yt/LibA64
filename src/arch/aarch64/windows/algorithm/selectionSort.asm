.text
.p2align 2
.global __selection_sort
.def __selection_sort; .scl 2; .type 32; .endef

__selection_sort:
    cmp w1, #1
    b.le .__selection_sort_done

    mov w2, #0
    sub w8, w1, #1

.__selection_sort_outer:
    cmp w2, w8
    b.ge .__selection_sort_done

    mov w3, w2
    add w4, w2, #1
    ldr w5, [x0, w2, sxtw #2]

.__selection_sort_inner:
    cmp w4, w1
    b.ge .__selection_sort_swap

    ldr w6, [x0, w4, sxtw #2]

    cmp w6, w5
    csel w3, w4, w3, lt
    csel w5, w6, w5, lt

    add w4, w4, #1
    b .__selection_sort_inner

.__selection_sort_swap:
    cmp w2, w3
    b.eq .__selection_sort_next


    ldr w7, [x0, w2, sxtw #2]
    str w5, [x0, w2, sxtw #2]
    str w7, [x0, w3, sxtw #2]

.__selection_sort_next:
    add w2, w2, #1
    b .__selection_sort_outer

.__selection_sort_done:
    ret