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
        moveq #0,d7
        move.w #$1200,$100(a6)
again:  bsr sync
        move.w $a(a6),d1 ; mouse
        move.w $c(a6),d2 ; joystick
        andi.w #$303,d2
        beq.s mouse
        move.w #$fa0,d1
mouse:  btst #7,$bfe001
        bne.s key
        move.w #$fff,d1
key:    move.b $bfed01,d3 ; CIAA ICR
        btst #3,d3
        beq.s colour
        move.b $bfec01,d7 ; SDR
        not.b d7
        ror.b #1,d7
        bset #6,$bfee01   ; ACK
        move.w #90,d0
delay:  dbra d0,delay
        bclr #6,$bfee01
colour: eor.b d7,d1
        move.w d1,$180(a6)
        movea.l a5,a0
        move.l a0,$e0(a6)
        move.w #$8300,$96(a6)
        bra again
        include "Frame.i"
        even
pixels: ds.b 8000
