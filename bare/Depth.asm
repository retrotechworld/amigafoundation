; PAL raw boot. A6 custom, A5 pixel store
start:  lea $dff000,a6
        lea pixels(pc),a5
        move.w #$2c81,$8e(a6)
        move.w #$f4c1,$90(a6)
        move.w #$38,$92(a6)
        move.w #$d0,$94(a6)
        clr.w $102(a6)
        clr.w $104(a6)
        clr.w $108(a6)
        clr.w $10a(a6)
        move.w #$012,$180(a6)
        move.w #$0ef,$182(a6)
        move.w #$fb1,$184(a6)
        move.w #$fff,$186(a6)
        move.w #$8240,$96(a6)
        movea.l a5,a0
        move.w #263,d0
rows:   moveq #7,d1
        move.w d0,d2
        andi.w #15,d2
cell:   move.l #$80000000,(a0)+
        move.l #$00800000,(a0)+
        tst.w d2
        bne.s thin
        move.l #-1,-8(a0)
thin:   dbra d1,cell
        dbra d0,rows
        move.w #4223,d0
rear:   move.l #$0f000000,(a0)+
        dbra d0,rear
        move.w #$e83,$192(a6)
        move.w #$0024,$104(a6)
        move.w #$30,$92(a6)
        move.w #22,$108(a6)
        move.w #22,$10a(a6)
        moveq #0,d7
        move.w #$2600,$100(a6)
again:  bsr sync
        addq.w #1,d7
        move.w d7,d1
        andi.w #15,d1
        eori.w #15,d1
        move.w d1,$102(a6)
        move.w d7,d2
        andi.w #127,d2
        lsr.w #4,d2
        add.w d2,d2
        move.w d7,d3
        lsr.w #2,d3
        andi.w #63,d3
        lsl.w #6,d3
        add.w d3,d2
        lea (a5,d2.w),a0
        move.l a0,$e0(a6)
        move.w d7,d4
        lsr.w #1,d4
        move.w d4,d5
        andi.w #15,d4
        eori.w #15,d4
        lsl.w #4,d4
        or.w d4,d1
        move.w d1,$102(a6)
        andi.w #127,d5
        lsr.w #4,d5
        add.w d5,d5
        lea 16896(a5),a0
        adda.w d5,a0
        move.l a0,$e4(a6)
        move.w #$8300,$96(a6)
        bra again
        include "Frame.i"
        even
pixels: ds.b 33792
