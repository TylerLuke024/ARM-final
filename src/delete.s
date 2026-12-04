// x0=array, x1=length, x2=value -> x0=new length/-1 missing.
.text
.global delete
.type delete, %function


delete:

    // saves registers
    stp     x29, x30, [sp, #-48]!
    mov     x29, sp
    stp     x19, x20, [sp, #16]
    stp     x21, x22, [sp, #32]

    // Keep array, length, value
    mov     x19, x0
    mov     x20, x1
    mov     x21, x2


    // finds the index
    bl      find_position


    // check if its missing
    cmp     x0, x20
    b.hs    delete_missing
    ldr     x9, [x19, x0, lsl #3]
    cmp     x9, x21
    b.ne    delete_missing


    // shift it left
    add     x1, x0, #1
    mov     x0, x19
    mov     x2, x20
    bl      shift_left

    sub     x0, x20, #1
    b       delete_done

delete_missing:
    mov     x0, #-1

delete_done:
    // restores the registers
    ldp     x21, x22, [sp, #32]
    ldp     x19, x20, [sp, #16]
    ldp     x29, x30, [sp], #48
    ret
.size delete, .-delete
.section .note.GNU-stack,"",@progbits
