; PAL A500 OCS 512 KiB Chip KS 1.3
; CLI. Keep Letter.i beside this file.
        section first,code
start:
        moveq   #7,d0   ; choose seven
        include "Letter.i"
