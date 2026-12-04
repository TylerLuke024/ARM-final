// x0=array, x1=length, x2=capacity, x3=value -> x0=new length/-1 duplicate/-2 full.
.text
.global insert
.type insert, %function


// LDP = load pair of registers (save)


insert:

    // save the registers
    stp     x29, x30, [sp, #-48]!
    mov     x29, sp
    stp     x19, x20, [sp, #16]
    stp     x21, x22, [sp, #32]

    // Keep array, length, capacity, value
    mov     x19, x0
    mov     x20, x1
    mov     x21, x2
    mov     x22, x3

    // finds the index
    mov     x1, x20
    mov     x2, x22
    bl      find_position

    // makes anotherd if the index is less than the length and the value matches
    cmp     x0, x20
    b.hs    check_full
    ldr     x9, [x19, x0, lsl #3]
    cmp     x9, x22
    b.eq    is_duplicate

check_full:
    cmp     x20, x21
    b.hs    is_full

    // here to keep the index
    mov     x21, x0

    mov     x0, x19
    mov     x1, x21
    mov     x2, x20
    bl      shift_right

    str     x22, [x19, x21, lsl #3]
    add     x0, x20, #1
    b       done

is_duplicate:
    mov     x0, #-1
    b       done

is_full:
    mov     x0, #-2

done:
// restore the registers
    ldp     x21, x22, [sp, #32]
    ldp     x19, x20, [sp, #16]
    ldp     x29, x30, [sp], #48
    ret
.size insert, .-insert
.section .note.GNU-stack,"",@progbits
