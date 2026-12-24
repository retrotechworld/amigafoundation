; PAL A500 OCS 512 KiB Chip KS 1.3
; CLI. Keep Digit.i beside this file.
        section first,code
start:
        moveq   #1,d0   ; one on board
        moveq   #3,d1   ; three pickups
take:   addq.w  #2,d0   ; two per stop
        subq.w  #1,d1   ; count stops
        bne.s   take
        cmpi.w  #9,d0   ; capacity
        bls.s   show
        moveq   #9,d0   ; full
show:
        include "Digit.i"
