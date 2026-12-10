.text
.p2align 2
.global __quick_sort
.def __quick_sort; .scl 2; .type 32; .endef

__quick_sort:
    // x0 = arr
    // w1 = low
    // w2 = high

    cmp w1, w2
    b.ge .Lreturn

    // Save registers
    stp x29, x30, [sp, #-48]!
    mov x29, sp

    stp x19, x20, [sp, #16]
    stp x21, x22, [sp, #32]

    mov x19, x0 // arr
    mov w20, w1 // low
    mov w21, w2 // high

    // pi = partition(arr, low, high)
    bl .L_partition
    mov w22, w0 // pi

    // QuickSort(arr, low, pi - 1)
    mov x0, x19
    mov w1, w20
    sub w2, w22, #1
    bl __quick_sort

    // QUickSort(arr, pi + 1, high)
    mov x0, x19
    add w1, w22, #1
    mov w2, w21
    bl __quick_sort

    // Restore registers
    ldp x21, x22, [sp, #32]
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp], #48

.Lreturn:
    ret

.p2align 2
.L_partition:
    // x0 = arr
    // w1 = low 
    // w2 = high

    // pivot = arr[high]
    ldr w3, [sp, w2, sxtw #2]

    // i = low - 1
    sub w4, w1, #1

    // j = low
    mov w5, w1

.L_partition_loop:
    cmp w5, w2
    b.ge .L_partition_done

    // arr[i]
    ldr w6, [x0, w5, sxtw #2]

    cmp w6, w3
    b.gt .L_partition_next

    add w4, w4, #1

    // swap(&arr[i], &arr[j])
    ldr w7, [x0, w4, sxtw #2]
    str w6, [x0, w4, sxtw #2]
    str w7, [x0, w5, sxtw #2]

.L_partition_next:
    add w5, w5, #1
    b .L_partition_loop

.L_partition_done:
    add w4, w4, #1

    // swap(&arr[i + 1], &arr[high])
    ldr w6, [x0, w4, sxtw #2]
    str w3, [x0, w4, sxtw #2]
    str w6, [x0, w2, sxtw #2]

    mov w0, w4
    ret