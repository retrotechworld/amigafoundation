; Byte Blast by White Records. One signed mono sample.
; Screen pair occupies the first 32,000 bytes at pixels.
sound:  lea pixels(pc),a0
        adda.l #32000,a0
        move.l a0,$a0(a6)
        move.l a0,$b0(a6)
        ; 129724 bytes / 2 = 64862 words.
        move.w #64862,$a4(a6)
        move.w #64862,$b4(a6)
        move.w #682,$a6(a6)
        move.w #682,$b6(a6)
        clr.w $a8(a6)
        clr.w $b8(a6)
        move.w #1,loaded(a4)
        lea noise(pc),a0
        move.l a0,$d0(a6)
        move.w #16,$d4(a6)
        move.w #160,$d6(a6)
        clr.w $d8(a6)
        move.w #$820b,$96(a6)
        rts
play:   moveq #0,d0
        tst.w paused(a4)
        bne.s volumes
        tst.w muteMusic(a4)
        bne.s volumes
        moveq #32,d0
volumes:
        move.w d0,$a8(a6)
        move.w d0,$b8(a6)
fx:     clr.w $d8(a6)
        tst.w paused(a4)
        bne.s fxDone
        tst.w effect(a4)
        beq.s fxDone
        subq.w #1,effect(a4)
        tst.w muteFx(a4)
        bne.s fxDone
        move.w effect(a4),d0
        lsl.w #5,d0
        addi.w #160,d0
        move.w d0,$d6(a6)
        ; Fade the original noise as the timer runs down.
        move.w effect(a4),d0
        lsl.w #2,d0
        addq.w #4,d0
        move.w d0,$d8(a6)
fxDone: rts
noise:  dc.b 53,-21,60,-8,-55,4,-7,3
        dc.b -61,5,32,-42,28,7,-40,8
        dc.b 38,-6,-20,50,-52,27,3,0
        dc.b -1,43,-36,-8,40,-33,8,-5
