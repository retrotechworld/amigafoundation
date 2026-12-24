; Wait for line 300 then leave it.
; D0 is scratch. PAL only.
sync:   move.l 4(a6),d0
        andi.l #$1ff00,d0
        cmpi.l #$12c00,d0
        bne.s sync
leave:  cmpi.b #44,6(a6)
        beq.s leave
        rts
idle:   tst.w 2(a6)
busy:   btst #6,2(a6)
        bne.s busy
        rts
