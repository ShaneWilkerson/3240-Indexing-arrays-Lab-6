//   w0 = length
//   x1 = X 
//   x2 = Y 

    .text
    .global sdot
    .align  2
sdot:
    //floating move
    fmov    s0, wzr

    // if (length <= 0) return 0.0f;
    cmp     w0, wzr
    b.le    .done

.loop:
    ldr     s1, [x1], #4       // s1 = *X;  X += 4
    ldr     s2, [x2], #4       // s2 = *Y;  Y += 4

    // mulitply add
    fmadd   s0, s1, s2, s0

    // length-- ; loop if not zero
    subs    w0, w0, #1
    b.ne    .loop

.done:
    ret

