//   w0 = length
//   w1 = a
//   x2 = x 
//   x3 = y 
//   x4 = result 

    .text
    .global iaxpy
    .align  2
iaxpy:
    // i = 0
    mov     w5, wzr

.loop:
    // if (i >= length) break;
    cmp     w5, w0
    b.ge    .done

    ldr     w6, [x2, w5, uxtw #2]     // w6 = xi
    ldr     w7, [x3, w5, uxtw #2]     // w7 = yi

    // a * xi + yi
    madd    w6, w1, w6, w7           // w6 = w7 + w1*w6

    // store the results
    str     w6, [x4, w5, uxtw #2]

    // increment
    add     w5, w5, #1
    b       .loop

.done:
    ret

