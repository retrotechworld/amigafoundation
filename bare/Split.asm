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
paint:  move.l #$ffff0000,(a0)+
        dbra d0,paint
        lea copper(pc),a0
        move.l a0,$80(a6)
        clr.w $88(a6)
        move.w #$1200,$100(a6)
again:  bsr sync
        movea.l a5,a0
        move.l a0,$e0(a6)
        move.w #$8380,$96(a6)
        bra again
copper: dc.w $182,$0de
        dc.w $6001,$fffe
        dc.w $182,$fff
        dc.w $9001,$fffe
        dc.w $182,$f40
        dc.w $180,$203
        dc.w $c001,$fffe
        dc.w $182,$fc0
        dc.w $f401,$fffe
        dc.w $180,$012
        dc.w $ffff,$fffe
        include "Frame.i"
        even
pixels: ds.b 8000
