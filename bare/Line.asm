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
        bsr idle
        lea 2020(a5),a0
        move.l a0,$48(a6)
        move.l a0,$54(a6)
        move.l #-1,$44(a6)
        move.w #40,$60(a6)
        move.w #40,$66(a6)
        move.w #$8000,$74(a6)
        move.w #$ffff,$72(a6)
; dx=96 dy=32. error=4*dy-2*dx
        move.l #-64,$50(a6)
        move.w #-256,$64(a6)
        move.w #128,$62(a6)
        move.l #$0bca0051,$40(a6)
        move.w #97*64+2,$58(a6)
        bsr idle
        move.w #$1200,$100(a6)
again:  bsr sync
        movea.l a5,a0
        move.l a0,$e0(a6)
        move.w #$8300,$96(a6)
        bra again
        include "Frame.i"
        even
pixels: ds.b 8000
