; Raw PAL. Start with speakers low.
        lea $dff000,a6
        clr.w $100(a6)
        move.w #$014,$180(a6)
        move.w #$7fff,$9e(a6)
        lea tone(pc),a0
        move.l a0,$a0(a6)
        move.w #8,$a4(a6)
        move.w #508,$a6(a6)
        move.w #0,$a8(a6)
        lea tone(pc),a0
        move.l a0,$d0(a6)
        move.w #8,$d4(a6)
        move.w #180,$d6(a6)
        move.w #0,$d8(a6)
        move.w #$8209,$96(a6)
        moveq #0,d7
next:   bsr sync
        move.w d7,d0
        lsr.w #3,d0
        andi.w #7,d0
        lea rows(pc),a0
        moveq #0,d1
        move.b (a0,d0.w),d1
        move.w d1,$a8(a6)
        move.w d1,$180(a6)
        addq.w #1,d7
        clr.w $d8(a6)
        btst #6,$bfe001
        bne.s quiet
        move.w #24,$d8(a6)
quiet:  nop
        bra next
tone:   dc.b 0,24,45,59,64,59,45,24
        dc.b 0,-24,-45,-59,-64,-59,-45,-24
rows:   dc.b 0,6,12,18,24,18,12,6
        include "Frame.i"
