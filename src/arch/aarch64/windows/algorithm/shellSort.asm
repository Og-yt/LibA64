.text
.p2align 2
.global __shell_sort
.def __shell_sort; .scl 2; .type 32; .endef

__shell_sort:
    cmp x1, #2
    b.lt .__shell_sort_done

    lsr x2, x1, #1

.__gap_loop:
    cbz x2, .__shell_sort_done
    mov x3, x2

.__i_loop:
    cmp x3, x1
    b.ge .__shell_sort_next_gap

    ldr w5, [x0, x3, lsl #2]
    mov x4, x3

.__j_loop:
    cmp x4, x2
    b.lt .__shell_sort_insert_temp

    sub x6, x4, x2
    ldr w7, [x0, x6, lsl #2]

    cmp w7, w5
    b.le .__shell_sort_insert_temp

    str w7, [x0, x4, lsl #2]
    mov x4, x6

    b .__j_loop

.__shell_sort_insert_temp:
    str w5, [x0, x4, lsl #2]
    add x3, x3, #1

    b .__i_loop

.__shell_sort_next_gap:
    lsr x2, x2, #1

    b .__gap_loop

.__shell_sort_done:
    ret