; Yufan Weng, Junfan Zhu
; Version 1: without ADDV, loop unrolled by 2
; x2 = base of a
; x3 = base of b
; x4 = n - 1
; x1 = branch target
; x0 = 0
;
; This version assumes n is even.
; It processes 2 array elements per loop iteration.

        INC  x4, x4, 1        ; x4 = n
        NEG  x4, x4           ; x4 = -n

        SVPC x1, 1            ; x1 = address of LOOP

LOOP:   LD   x5, x2           ; x5 = a[i]
        LD   x6, x3           ; x6 = b[i]

        INC  x8, x2, 1        ; x8 = address of a[i+1]
        INC  x9, x3, 1        ; x9 = address of b[i+1]

        LD   x10, x8          ; x10 = a[i+1]
        LD   x11, x9          ; x11 = b[i+1]

        ADD  x7, x5, x6       ; x7 = a[i] + b[i]
        ADD  x12, x10, x11    ; x12 = a[i+1] + b[i+1]

        ST   x7, x2           ; a[i] = x7
        ST   x12, x8          ; a[i+1] = x12

        INC  x2, x2, 2        ; move a pointer forward by 2
        INC  x3, x3, 2        ; move b pointer forward by 2
        INC  x4, x4, 2        ; counter += 2

        BRN  x1               ; if x4 is still negative, repeat loop

STOP:   NOP