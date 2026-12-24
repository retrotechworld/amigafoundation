; Fire on port 2 or left mouse
button: moveq #1,d0
        tst.b held+$40(a4)
        bne.s pressed
        btst #7,$bfe001
        beq.s pressed
        btst #6,$bfe001
        beq.s pressed
        moveq #0,d0
pressed:
        move.w fire(a4),d1
        move.w d0,fire(a4)
        not.w d1
        and.w d0,d1
        move.w d1,edge(a4)
        rts
steer:  move.w $a(a6),d0
        move.w d0,d1
        andi.w #$ff00,d1
        andi.w #$ff00,mouse(a4)
        sub.w mouse(a4),d1
        move.w d0,mouse(a4)
        asr.w #8,d1
        add.w d1,y(a4)
        move.w $c(a6),d0
        move.w d0,d1
        lsr.w #1,d1
        eor.w d0,d1
        btst #8,d1
        bne.s upHeld
        tst.b held+$4c(a4)
        beq.s down
upHeld:
        subq.w #3,y(a4)
down:   btst #0,d1
        bne.s dnHeld
        tst.b held+$4d(a4)
        beq.s left
dnHeld:
        addq.w #3,y(a4)
left:   btst #9,d0
        bne.s ltHeld
        tst.b held+$4f(a4)
        beq.s right
ltHeld:
        subq.w #2,shipX(a4)
right:  btst #1,d0
        bne.s rtHeld
        tst.b held+$4e(a4)
        beq.s clamp
rtHeld:
        addq.w #2,shipX(a4)
clamp:  cmpi.w #24,y(a4)
        bge.s bottom
        move.w #24,y(a4)
bottom: cmpi.w #180,y(a4)
        ble.s xmin
        move.w #180,y(a4)
xmin:   cmpi.w #8,shipX(a4)
        bge.s xmax
        move.w #8,shipX(a4)
xmax:   cmpi.w #144,shipX(a4)
        ble safe
        move.w #144,shipX(a4)
safe:   rts
drawShip:
        tst.w shield(a4)
        beq.s solid
        subq.w #1,shield(a4)
        btst #2,shield+1(a4)
        bne safe
solid:  move.w shipX(a4),d0
        move.w y(a4),d1
        lea ship(pc),a0
        btst #2,clock+1(a4)
        beq.s shipReady
        lea jet(pc),a0
shipReady:
        bra stamp
shoot:  tst.w shotX(a4)
        bne.s travel
        tst.w demo(a4)
        bne.s emit
        tst.w fire(a4)
        beq safe
emit:   move.w shipX(a4),shotX(a4)
        addi.w #12,shotX(a4)
        move.w y(a4),shotY(a4)
        move.w #5,effect(a4)
travel: addq.w #6,shotX(a4)
        cmpi.w #296,shotX(a4)
        ble.s beam
        clr.w shotX(a4)
        rts
beam:   lea bolt(pc),a0
        move.w shotX(a4),d0
        move.w shotY(a4),d1
        bra stamp
; Compare object D5,D6 to D0,D1.
; Return Z set on overlap.
overlap:  sub.w d5,d0
        addi.w #13,d0
        cmpi.w #26,d0
        bhi.s miss
        sub.w d6,d1
        addq.w #7,d1
        cmpi.w #14,d1
        bhi.s miss
        moveq #0,d0
        rts
miss:   moveq #1,d0
        rts
swarm:  moveq #0,d7
enemy:  move.w foes(a4,d7.w),d5
        move.w foes+2(a4,d7.w),d6
        sub.w speed(a4),d5
        bmi respawn
        bsr dive
        tst.w shotX(a4)
        beq check
        move.w shotX(a4),d0
        move.w shotY(a4),d1
        bsr overlap
        bne check
        clr.w shotX(a4)
        bsr explode
        addi.w #10,points(a4)
        move.w #10,effect(a4)
        bra respawn
check:  tst.w shield(a4)
        bne draw
        move.w shipX(a4),d0
        move.w y(a4),d1
        bsr overlap
        bne draw
        ifge stage-4
        tst.w demo(a4)
        bne respawn
        bsr explode
        move.w #55,shield(a4)
        move.w #15,effect(a4)
        subq.w #1,lives(a4)
        bne respawn
        bsr enterScore
        move.w #2,phase(a4)
        rts
        endc
respawn:
        move.w #296,d5

        move.w clock(a4),d6
        mulu #13,d6
        lsr.l #2,d6
        andi.w #127,d6
        addi.w #38,d6
draw:   move.w d5,foes(a4,d7.w)
        move.w d6,foes+2(a4,d7.w)
        move.w d5,d0
        move.w d6,d1
        lea drone(pc),a0
        btst #3,clock+1(a4)
        beq.s wingReady
        lea wings(pc),a0
wingReady:
        bsr stamp
        addq.w #4,d7
        cmpi.w #12,d7
        blo enemy
        rts
gate:   subq.w #2,gateX(a4)
        bmi resetGate
        move.w gateX(a4),d5
        move.w gateY(a4),d6
        move.w shipX(a4),d0
        move.w y(a4),d1
        bsr overlap
        bne.s ring
        addi.w #50,points(a4)
        move.w #8,effect(a4)
        addq.w #1,gates(a4)
        cmpi.w #3,gates(a4)
        blo resetGate
        clr.w gates(a4)
        addq.w #1,waveNo(a4)
        cmpi.w #5,speed(a4)
        bge resetGate
        addq.w #1,speed(a4)
resetGate:
        move.w #296,gateX(a4)
        move.w clock(a4),d0
        andi.w #127,d0
        addi.w #36,d0
        move.w d0,gateY(a4)
ring:   move.w gateX(a4),d0
        move.w gateY(a4),d1
        lea hoop(pc),a0
        bsr stamp
        move.w gateX(a4),d0
        move.w gateY(a4),d1
        lea hoop(pc),a0
        lea 8000(a5),a5
        bsr stamp
        suba.w #8000,a5
        rts
