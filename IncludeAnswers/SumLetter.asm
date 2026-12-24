; PAL A500 OCS 512 KiB Chip KS 1.3
; CLI. Keep Letter.i beside this file.
        section first,code
start:
        moveq   #5,d0   ; starting score
        moveq   #4,d1   ; bonus
        add.w   d1,d0   ; total in D0
        include "Letter.i"
