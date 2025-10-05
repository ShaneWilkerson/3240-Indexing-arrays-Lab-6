    .text
    .global sscal
    .align  2
sscal:
    // w0 = length 
    // w1 = a      
    // x2 = x      
    // w3 = stride 

    // scvtf is to use signed int to float
    scvtf   s0, w1

    // i = 0 
    mov     w4, wzr

.loop:
    // breal if i >= length
    cmp     w4, w0
    b.ge    .done

    // 32 bit to 64 bit
    sxtw    x5, w4

    // multiply by 2
    lsl     x5, x5, #2

    // add 2 values store in x6
    add     x6, x2, x5
    
    // load memory
    ldr     s1, [x6]

    // float multiply
    fmul    s1, s1, s0

    // store memory 
    str     s1, [x6]

    add     w4, w4, w3
    b       .loop

.done:
    ret

