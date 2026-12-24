 ; The demo steers towards the next ring.
pilot:  nop
        move.w gateY(a4),d0
        cmp.w y(a4),d0
        beq.s announce
        blo.s rise
        addq.w #1,y(a4)
        bra.s announce
rise:   subq.w #1,y(a4)
announce:
        lea demoMsg(pc),a0
        moveq #9,d0
        move.w #192,d1
        bra drawText
demoMsg: dc.b 'DEMO  FIRE TO TAKE OFF',0
        even
; Each foe owns a signed vertical step.
dive:   cmpi.w #2,waveNo(a4)
        blo.s flat
        cmpi.w #3,waveNo(a4)
        bhs.s weave
        tst.w d7
        bne.s flat
weave:  move.w d7,d2
        lsr.w #1,d2
        move.w stepY(a4,d2.w),d3
        bne.s speedSet
        moveq #1,d3
speedSet:
        cmpi.w #174,d6
        blo.s floorTest
        moveq #-1,d3
floorTest:
        cmpi.w #30,d6
        bhi.s tilt
        moveq #1,d3
tilt:   move.w d3,stepY(a4,d2.w)
        add.w d3,d6
flat:   rts
explode:
        move.w d5,blastX(a4)
        move.w d6,blastY(a4)
        move.w #12,burst(a4)
        rts
debris: tst.w burst(a4)
        beq.s noDust
        subq.w #1,burst(a4)
        lea spark(pc),a0
        cmpi.w #8,burst(a4)
        bhs.s flash
        lea flare(pc),a0
        cmpi.w #4,burst(a4)
        bhs.s flash
        lea dust(pc),a0
flash:  move.w blastX(a4),d0
        move.w blastY(a4),d1
        lea 8000(a5),a5
        bsr stamp
        suba.w #8000,a5
noDust: rts
; Copy 64 rows from each plane. No display DMA writes.
poster: lea banner(pc),a0
        lea 1280(a5),a1
        move.w #639,d0
paint:  move.l (a0),(a1)
        move.l 2560(a0),8000(a1)
        addq.l #4,a0
        addq.l #4,a1
        dbra d0,paint
        lea prompt(pc),a0
        moveq #13,d0
        moveq #111,d1
        bsr drawText
        lea hint(pc),a0
        moveq #6,d0
        move.w #139,d1
        bsr drawText
        lea bestMsg(pc),a0
        moveq #12,d0
        move.w #165,d1
        bsr drawText
        lea names(a4),a0
        moveq #18,d0
        move.w #165,d1
        bsr drawText
        move.w scores(a4),d2
        moveq #23,d0
        move.w #165,d1
        bra number
bestMsg: dc.b 'BEST',0
        even
; Search highest first. Copy from the bottom up.
enterScore:
        move.w points(a4),d0
        moveq #0,d1
seek:   cmp.w scores(a4,d1.w),d0
        bhi.s found
        addq.w #2,d1
        cmpi.w #6,d1
        blo.s seek
        rts
found:  moveq #4,d2
shift:  cmp.w d1,d2
        beq.s insert
        move.w scores-2(a4,d2.w),scores(a4,d2.w)
        move.w d2,d3
        add.w d3,d3
        move.l names-4(a4,d3.w),names(a4,d3.w)
        subq.w #2,d2
        bra.s shift
insert: move.w d0,scores(a4,d1.w)
        add.w d1,d1
        move.l #$41414100,names(a4,d1.w)
        addq.w #1,d1
        move.w d1,place(a4)
        clr.w cursor(a4)
        clr.w edge(a4)
        move.w $a(a6),mouse(a4)
        rts
; A nonzero place means we are editing a name.
initials:
        tst.w place(a4)
        beq doneName
        move.w place(a4),d2
        subq.w #1,d2
        add.w cursor(a4),d2
        lea names(a4,d2.w),a2
        move.w $a(a6),d0
        move.w d0,d1
        sub.w mouse(a4),d1
        andi.w #$ff00,d1
        move.w d0,mouse(a4)
        tst.w d1
        bmi.s previous
        bne.s nextChar
        cmpi.w #$4c,tapKey(a4)
        beq.s previous
        cmpi.w #$4d,tapKey(a4)
        beq.s nextChar
        move.w clock(a4),d0
        andi.w #7,d0
        bne.s accept
        move.w $c(a6),d0
        move.w d0,d1
        lsr.w #1,d1
        eor.w d0,d1
        btst #8,d1
        bne.s previous
        btst #0,d1
        beq.s accept
nextChar:
        addq.b #1,(a2)
        cmpi.b #90,(a2)
        bls.s accept
        move.b #65,(a2)
        bra.s accept
previous:
        subq.b #1,(a2)
        cmpi.b #65,(a2)
        bhs.s accept
        move.b #90,(a2)
accept: cmpi.w #$44,tapKey(a4)
        beq.s confirm
        cmpi.w #$43,tapKey(a4)
        beq.s confirm
        tst.w edge(a4)
        beq.s showName
confirm: clr.w edge(a4)
        addq.w #1,cursor(a4)
        cmpi.w #3,cursor(a4)
        blo.s showName
        clr.w place(a4)
        rts
showName:
        lea editMsg(pc),a0
        moveq #5,d0
        move.w #136,d1
        bsr drawText
        move.w place(a4),d1
        subq.w #1,d1
        add.w d1,d1
        addi.w #80,d1
        moveq #14,d0
        add.w cursor(a4),d0
        mulu #40,d1
        add.w d0,d1
        lea 8000(a5),a1
        moveq #6,d0
mark:   st (a1)
        lea 40(a1),a1
        dbra d0,mark
doneName:
        rts
editMsg: dc.b 'UP DOWN CHOOSE   ENTER OR FIRE',0
        even
