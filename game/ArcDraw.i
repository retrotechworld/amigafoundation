; Text uses byte columns and scanlines.
; D0 column, D1 line, A0 string
drawText: mulu #40,d1
        add.w d0,d1
        lea (a5,d1.w),a1
letter: moveq #0,d2
        move.b (a0)+,d2
        beq.s printed
        subi.w #32,d2
        lsl.w #3,d2
        lea font(pc),a2
        adda.w d2,a2
        movea.l a1,a3
        moveq #6,d3
row:    move.b (a2)+,(a3)
        lea 40(a3),a3
        dbra d3,row
        addq.l #1,a1
        bra.s letter
printed:
        rts
; D2 unsigned value, four digits
number: lea digits+4(pc),a0
        andi.l #$ffff,d2
        moveq #3,d4
digit:  divu #10,d2
        swap d2
        addi.b #48,d2
        move.b d2,-(a0)
        clr.w d2
        swap d2
        dbra d4,digit
        bra drawText
digits: dc.b '0000',0
        even
; Stamp a 16 by 8 image, x in pixels
; D0 0..296, D1 0..192. D5-D7 safe.
stamp:  mulu #40,d1
        move.w d0,d2
        andi.w #7,d2
        lsr.w #3,d0
        add.w d0,d1
        lea (a5,d1.w),a1
        moveq #7,d3
line:   moveq #0,d4
        move.w (a0)+,d4
        lsl.l #8,d4
        lsr.l d2,d4
        or.b d4,2(a1)
        lsr.l #8,d4
        or.b d4,1(a1)
        lsr.l #8,d4
        or.b d4,(a1)
        lea 40(a1),a1
        dbra d3,line
        rts
 ; Precomputed offsets spare 56 divisions each frame
stars:  lea 8000(a5),a1
        lea dots(pc),a3
        moveq #55,d5
star:   move.w (a3)+,d0
        move.w clock(a4),d1
        btst #0,d5
        beq.s rapid
        lsr.w #1,d1
rapid:  sub.w d1,d0
        andi.w #255,d0
        addi.w #32,d0
        move.w d0,d2
        not.w d2
        lsr.w #3,d0
        add.w (a3)+,d0
        bset d2,(a1,d0.w)
        dbra d5,star
        lea 800(a1),a2
        moveq #39,d0
rail:   move.b #$ff,(a2)
        move.b #$ff,6800(a2)
        addq.l #1,a2
        dbra d0,rail
        rts
hud:    lea labels(pc),a0
        moveq #1,d0
        moveq #6,d1
        bsr drawText
        move.w points(a4),d2
        moveq #7,d0
        moveq #6,d1
        bsr number
        move.w lives(a4),d2
        moveq #21,d0
        moveq #6,d1
        bsr number
        move.w waveNo(a4),d2
        moveq #32,d0
        moveq #6,d1
        bra number
menu:   bsr poster
        bsr soundLine
        tst.w edge(a4)
        bne beginRun
        addq.w #1,waited(a4)
        cmpi.w #300,waited(a4)
        blo frame
        move.w #500,demo(a4)
        bra.s fresh
beginRun:
        clr.w demo(a4)
fresh:  clr.w waited(a4)
        clr.l stepY(a4)
        clr.w stepY+4(a4)
        clr.w place(a4)
        clr.w burst(a4)
        move.w $a(a6),mouse(a4)
        move.w #1,phase(a4)
        clr.w points(a4)
        clr.w shotX(a4)
        clr.w gates(a4)
        clr.w shield(a4)
        move.w #3,lives(a4)
        move.w #1,waveNo(a4)
        move.w #2,speed(a4)
        move.w #100,y(a4)
        move.w #40,shipX(a4)
        move.w #296,gateX(a4)
        move.w #96,gateY(a4)
        lea foes(a4),a0
        move.w #206,(a0)+
        move.w #48,(a0)+
        move.w #260,(a0)+
        move.w #102,(a0)+
        move.w #296,(a0)+
        move.w #155,(a0)+
        bra frame
finish: bsr hud
        lea lost(pc),a0
        moveq #15,d0
        moveq #48,d1
        bsr drawText
        ifge stage-6
        bsr initials
        moveq #0,d6
rank:   move.w d6,d1
        lsl.w #3,d1
        addi.w #80,d1
        move.w d6,d4
        add.w d4,d4
        lea names(a4,d4.w),a0
        moveq #14,d0
        bsr drawText
        move.w d6,d1
        lsl.w #3,d1
        addi.w #80,d1
        move.w scores(a4,d6.w),d2
        moveq #18,d0
        bsr number
        addq.w #2,d6
        cmpi.w #6,d6
        blo.s rank
        endc
        tst.w place(a4)
        bne frame
        lea retry(pc),a0
        moveq #13,d0
        move.w #152,d1
        bsr drawText
        tst.w edge(a4)
        beq frame
goTitle:
        clr.w paused(a4)
        clr.w effect(a4)
        clr.w place(a4)
        clr.w waited(a4)
        clr.w demo(a4)
        clr.w phase(a4)
        bra frame
labels: dc.b 'SCORE         LIVES       WAVE',0
logo:   dc.b 'BEACON RUN',0
prompt: dc.b 'SPACE OR FIRE',0
hint:   dc.b 'SHOOT DRONES   FLY INTO RINGS',0
lost:   dc.b 'GAME OVER',0
retry:  dc.b 'FIRE FOR MENU',0
        even
