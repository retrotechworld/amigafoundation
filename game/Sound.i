 ; Loop after both screens. Paula
 ; reads word counts, not byte counts.
sound:  lea pixels(pc),a0
        adda.l #32000,a0
        move.l a0,$a0(a6)
        move.l a0,$b0(a6)
        move.w #24000,$a4(a6)
        move.w #24000,$b4(a6)
        move.w #591,$a6(a6)
        move.w #591,$b6(a6)
        move.w #24,$a8(a6)
        move.w #24,$b8(a6)
        lea noise(pc),a0
        move.l a0,$d0(a6)
        move.w #16,$d4(a6)
        move.w #160,$d6(a6)
        clr.w $d8(a6)
        move.w #$820b,$96(a6)
        rts
play:   nop
fx:     clr.w $d8(a6)
        tst.w effect(a4)
        beq.s fxDone
        subq.w #1,effect(a4)
        move.w effect(a4),d0
        lsl.w #5,d0
        addi.w #160,d0
        move.w d0,$d6(a6)
        move.w #24,$d8(a6)
fxDone: rts
noise:  dc.b 53,-21,60,-8,-55,4,-7,3
        dc.b -61,5,32,-42,28,7,-40,8
        dc.b 38,-6,-20,50,-52,27,3,0
        dc.b -1,43,-36,-8,40,-33,8,-5
