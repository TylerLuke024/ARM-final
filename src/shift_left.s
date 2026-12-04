// x0=array, x1=from, x2=to; move [from,to) one slot left, copying forward.
.text
.global shift_left
.type shift_left, %function


shift_left:
    cmp     x1, x2
    b.hs    sldone

slloop:
    ldr     x9, [x0, x1, lsl #3]
    sub     x10, x1, #1
    str     x9, [x0, x10, lsl #3]
    add     x1, x1, #1
    cmp     x1, x2
    b.lo    slloop

sldone:
    ret



.size shift_left, .-shift_left
.section .note.GNU-stack,"",@progbits
