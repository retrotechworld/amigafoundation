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
        clr.w $1fc(a6)    ; compatible fetch
        clr.w $106(a6)
        move.w #$fa2,$1be(a6)
        move.w #$200,$106(a6)
        move.w #$175,$1be(a6)
        clr.w $106(a6)
        move.w #$f84,$182(a6)
        move.w #1999,d0
p0:     move.l #$00ffff00,(a0)+
        dbra d0,p0
        move.w #1999,d0
p1:     move.l #$0000ffff,(a0)+
        dbra d0,p1
        move.w #1999,d0
p2:     move.l #$ffffffff,(a0)+
        dbra d0,p2
        move.w #1999,d0
p3:     move.l #$55555555,(a0)+
        dbra d0,p3
        move.w #1999,d0
p4:     move.l #$33333333,(a0)+
        dbra d0,p4
        move.w #1999,d0
p5:     move.l #$0f0f0f0f,(a0)+
        dbra d0,p5
        move.w #1999,d0
p6:     move.l #$00ff00ff,(a0)+
        dbra d0,p6
        move.w #1999,d0
p7:     move.l #$0000ffff,(a0)+
        dbra d0,p7
        move.w #$0a11,$100(a6)
again:  bsr sync
        movea.l a5,a0
        move.l a0,$e0(a6)
        adda.l #8000,a0
        move.l a0,$e4(a6)
        adda.l #8000,a0
        move.l a0,$e8(a6)
        adda.l #8000,a0
        move.l a0,$ec(a6)
        adda.l #8000,a0
        move.l a0,$f0(a6)
        adda.l #8000,a0
        move.l a0,$f4(a6)
        adda.l #8000,a0
        move.l a0,$f8(a6)
        adda.l #8000,a0
        move.l a0,$fc(a6)
        move.w #$8300,$96(a6)
        bra again
        include "Frame.i"
        even
pixels: ds.b 64000
