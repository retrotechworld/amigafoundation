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
        move.w #1999,d0
paint:  move.l #$ffffffff,(a0)+
        dbra d0,paint
        move.w #$f80,$1a2(a6)
        move.w #$0ff,$1aa(a6)
        move.w #$ff0,$1a4(a6)
        move.w #$fff,$1a6(a6)
        move.w #$07c,$1b2(a6)
        move.w #$0024,$104(a6)
        lea ship(pc),a0
        lea tail(pc),a1
        lea empty(pc),a2
        moveq #0,d7
        move.w #$1200,$100(a6)
again:  bsr sync
        lea ship(pc),a0
        lea tail(pc),a1
        move.l a0,$120(a6)
        move.l a1,$124(a6)
        lea empty(pc),a2
        lea $128(a6),a3
        moveq #5,d1
zero:   move.l a2,(a3)+
        dbra d1,zero
        move.w #$8020,$96(a6)
        addq.w #1,d7
        clr.w $104(a6)
        btst #6,d7
        beq.s behind
        move.w #$24,$104(a6)
behind: nop
        movea.l a5,a0
        move.l a0,$e0(a6)
        move.w #$8300,$96(a6)
        bra again
ship:   dc.w $7880,$8000
        dc.w $0180,0,$03c0,0
        dc.w $07e0,0,$ffff,0
        dc.w $7ffe,0,$399c,0
        dc.w $1008,0,$2004,0
        dc.l 0
tail:   dc.w $7880,$8080
        dc.w 0,0,0,0
        dc.w $0180,0,$03c0,0
        dc.w $0180,0,$0180,0
        dc.w 0,0,0,0
        dc.l 0
empty:  dc.l 0
        include "Frame.i"
        even
pixels: ds.b 8000
