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
paint:  move.l #$55555555,(a0)+
        dbra d0,paint
        bsr idle
        move.l #-1,$44(a6)
        clr.w $64(a6)
        move.w #38,$66(a6)
        lea mask(pc),a0
        move.l a0,$50(a6)
        lea 3220(a5),a1
        move.l a1,$54(a6)
        lea tile(pc),a0
        move.l a0,$4c(a6)
        move.l a1,$48(a6)
        clr.w $62(a6)
        move.w #38,$60(a6)
        move.l #$0fca0000,$40(a6)
        move.w #8*64+1,$58(a6)
        bsr idle
        move.w #$1200,$100(a6)
again:  bsr sync
        movea.l a5,a0
        move.l a0,$e0(a6)
        move.w #$8300,$96(a6)
        bra again
tile:   dc.w $0180,$03c0,$07e0,$ffff
        dc.w $7ffe,$399c,$1008,$2004
mask:   dc.w $03c0,$07e0,$0ff0,$ffff
        dc.w $ffff,$7ffe,$399c,$399c
        include "Frame.i"
        even
pixels: ds.b 8000
