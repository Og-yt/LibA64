.text
.p2align 2
.global __avl_insert
.def __avl_insert; .scl 2; .type 32; .endef

__avl_insert:
    cbnz x0, 1f
    mov x0, x1
    ret

1:  stp x29, x30, [sp, #-32]!
    mov x29, sp

    stp x19, x20, [sp, #16]
    mov x19, x0
    mov x20, x1

    ldr w2, [x1]
    ldr w3, [x0]

    cmp w2, w3
    b.eq 8f
    b.gt 2f

    ldr x0, [x19, #8]
    bl __avl_insert

    str x0, [x19, #8]
    b 3f

2:  ldr x0, [x19, #16]
    bl __avl_insert

    str x0, [x19, #16]

3:  mov x0, x19
    bl .__avl_update

    mov x0, x19
    bl .__avl_balance

    cmp w0, #1
    b.gt 4f

    cmn w0, #1
    b.lt 6f
    b 8f

4:  ldr x0, [x19, #8]
    bl .__avl_balance

    cmp w0, #0
    b.ge 5f

    ldr x0, [x19, #8]
    bl .__avl_left

    str x0, [x19, #8]

5:  mov x0, x19
    bl .__avl_right
    
    mov x19, x0
    b 8f

6:  ldr x0, [x19, #16]
    bl .__avl_balance

    cmp w0, #0
    b.le 7f

    ldr x0, [x19, #16]
    bl .__avl_right

    str x0, [x19, #16]

7:  mov x0, x19
    bl .__avl_left

    mov x19, x0

8:  mov x0, x19
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp], #32

    ret

// Return child heights in w3, w4
.__avl_heights:
    ldr x1, [x0, #8]
    ldr x2, [x0, #16]

    mov w3, #0
    mov x4, #0

    cbz x1, 1f

    ldr w3, [x1, #4]

1:  cbz x2, 2f
    ldr w4, [x2, #4]

2:  ret

.__avl_update:
    ldr x1, [x0, #8]
    ldr x2, [x0, #16]

    mov w3, #0
    mov w4, #0

    cbz x1, 1f

    ldr w3, [x1, #4]

1:  cbz x2, 2f
    ldr w4, [x2, #4]

2:  cmp w3, w4
    csel w3, w3, w4, gt

    add w3, w3, #1

    str w3, [x0, #4]

    ret

.__avl_balance:
    stp x29, x30, [sp, #-16]!
    mov x29, sp
    
    bl .__avl_heights

    sub w0, w3, w4

    ldp x29, x30, [sp], #16

    ret

.__avl_left:
    ldr x5, [x0, #16]
    ldr x6, [x5, #8]
    
    str x6, [x0, #16]
    str x0, [x5, #8]

    b .__avl_rotate_finish

.__avl_right:
    ldr x5, [x0, #8]
    ldr x6, [x5, #16]

    str x6, [x0, #8]
    str x0, [x5, #16]

.__avl_rotate_finish:
    stp x29, x30, [sp, #-32]!
    mov x29, sp

    str x5, [sp, #16]
    bl .__avl_update

    ldr x0, [sp, #16]
    bl .__avl_update

    ldp x29, x30, [sp], #32

    ret