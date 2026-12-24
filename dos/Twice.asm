; PAL A500 OCS 512 KiB Chip KS 1.3
; CLI. Keep Digit.i beside this file.
        section first,code
start:
        moveq   #3,d0   ; argument
        bsr.s   double  ; call
        bra.s   show    ; skip body
double: add.w   d0,d0   ; replace by 2x
        rts             ; return
show:
        include "Digit.i"
