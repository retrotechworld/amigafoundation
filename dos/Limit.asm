; PAL A500 OCS 512 KiB Chip KS 1.3
; CLI. Keep Digit.i beside this file.
        section first,code
start:
        moveq   #8,d0   ; score
        addq.w  #3,d0   ; bonus
        cmpi.w  #9,d0   ; compare only
        bls.s   show    ; already fits
        moveq   #9,d0   ; cap the score
show:
        include "Digit.i"
