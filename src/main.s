// Insert 5, then delete 0; update demo_length after each success; return 0.
.text
.global main
.type main, %function


main:
    // Saves  the registers
    stp     x29, x30, [sp, #-32]!
    mov     x29, sp
    str     x19, [sp, #16]

    // Keeps the address of demo_length
    adrp    x19, demo_length
    add     x19, x19, :lo12:demo_length

    // insert 5 into demo_array
    adrp    x0, demo_array
    add     x0, x0, :lo12:demo_array
    ldr     x1, [x19]
    adrp    x2, demo_capacity
    add     x2, x2, :lo12:demo_capacity
    ldr     x2, [x2]
    mov     x3, #5
    bl      insert

    // updates the length if successful
    cmp     x0, #0
    b.lt    main_delete
    str     x0, [x19]

main_delete:
    // deletes 0 from demo_array
    adrp    x0, demo_array
    add     x0, x0, :lo12:demo_array
    ldr     x1, [x19]
    mov     x2, #0
    bl      delete

    // updates the length if successful
    cmp     x0, #0
    b.lt    main_done
    str     x0, [x19]

main_done:
    // restores registers
    mov     x0, #0
    ldr     x19, [sp, #16]
    ldp     x29, x30, [sp], #32
    ret




.size main, .-main
.section .note.GNU-stack,"",@progbits

.data
.balign 8
.global demo_array, demo_length, demo_capacity
demo_array: .quad -4, 0, 9, 0, 0, 0, 0, 0
demo_length: .quad 3
demo_capacity: .quad 8
