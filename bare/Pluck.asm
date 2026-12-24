; Raw PAL. Start with speakers low.
        lea $dff000,a6
        clr.w $100(a6)
        move.w #$014,$180(a6)
        move.w #$7fff,$9e(a6)
        lea pluck(pc),a0
        move.l a0,$a0(a6)
        move.w #128,$a4(a6)
        move.w #400,$a6(a6)
        move.w #0,$a8(a6)
        moveq #0,d7
next:   bsr sync
        tst.w d7
        bne.s off
        move.w #$8201,$96(a6)
        move.w #36,$a8(a6)
off:    cmpi.w #6,d7
        bne.s skip
        move.w #1,$96(a6)
        clr.w $a8(a6)
skip:   addq.w #1,d7
        andi.w #31,d7
        bra next
tone:   dc.b 0,24,45,59,64,59,45,24
        dc.b 0,-24,-45,-59,-64,-59,-45,-24
pluck:  incbin "Pluck.raw"
        include "Frame.i"
