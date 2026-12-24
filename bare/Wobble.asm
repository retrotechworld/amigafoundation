; Raw PAL. Start with speakers low.
        lea $dff000,a6
        clr.w $100(a6)
        move.w #$014,$180(a6)
        move.w #$7fff,$9e(a6)
        lea modsrc(pc),a0
        move.l a0,$a0(a6)
        move.w #4,$a4(a6)
        move.w #3000,$a6(a6)
        move.w #0,$a8(a6)
        lea tone(pc),a0
        move.l a0,$b0(a6)
        move.w #8,$b4(a6)
        move.w #508,$b6(a6)
        move.w #32,$b8(a6)
        move.w #$8010,$9e(a6)
        move.w #$8203,$96(a6)
next:   bsr sync
        nop
        bra next
tone:   dc.b 0,24,45,59,64,59,45,24
        dc.b 0,-24,-45,-59,-64,-59,-45,-24
modsrc: dc.w 480,520,560,520
        include "Frame.i"
