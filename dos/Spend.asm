; PAL A500 OCS 512 KiB Chip KS 1.3
; CLI. Keep Digit.i beside this file.
        section first,code
start:
        moveq   #8,d0   ; fuel
        moveq   #3,d1   ; cost
        sub.w   d1,d0   ; fuel remaining
        include "Digit.i"
