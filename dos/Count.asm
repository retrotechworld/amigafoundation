; PAL A500 OCS 512 KiB Chip KS 1.3
; CLI. Keep Digit.i beside this file.
        section first,code
start:
        moveq   #0,d0   ; total
        moveq   #4,d1   ; four visits
again:  addq.w  #2,d0   ; two per visit
        subq.w  #1,d1   ; one fewer left
        bne.s   again   ; repeat if nonzero
        include "Digit.i"
