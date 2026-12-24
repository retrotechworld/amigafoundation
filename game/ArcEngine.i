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
        lea state(pc),a4
        move.w #$2200,$100(a6)
        move.w #$057,$184(a6)
        move.w #$fc3,$186(a6)
        move.w #$6df,$182(a6)
        move.w #$7fff,$9e(a6)
        ifge stage-5
        bsr sound
        endc
        lea names(a4),a0
        moveq #2,d0
initTag: move.l #$41414100,(a0)+
        dbra d0,initTag
        move.w #100,y(a4)
        move.w #3,lives(a4)
        move.w #1,waveNo(a4)
        move.w #38,gateX(a4)
        move.w #96,gateY(a4)
        move.w #40,shipX(a4)
        move.w $a(a6),mouse(a4)
; Present the completed screen. Work
; on the other one during the scan.
frame:  bsr sync
        move.l a5,$e0(a6)
        lea 8000(a5),a0
        move.l a0,$e4(a6)
        move.w #$8340,$96(a6)
        lea pixels(pc),a0
        cmpa.l a0,a5
        bne.s front
        lea 16000(a0),a0
front:  movea.l a0,a5
        bsr idle
        move.l #$01000000,$40(a6)
        clr.w $66(a6)
        move.l a5,$54(a6)
        move.w #400*64+20,$58(a6)
        bsr readKey
        tst.w paused(a4)
        bne.s frozen
        addq.w #1,clock(a4)
frozen:
        ifge stage-5
        bsr play
        endc
        bsr idle
        bsr stars
        bsr button
        cmpi.w #$45,tapKey(a4)
        beq goTitle
        tst.w paused(a4)
        bne pauseScreen
        tst.w noticeTime(a4)
        beq.s normal
        subq.w #1,noticeTime(a4)
        tst.w demo(a4)
        bne.s normal
        tst.w phase(a4)
        beq.s normal
        bsr soundLine
normal: tst.w phase(a4)
        beq menu
        cmpi.w #2,phase(a4)
        beq finish
        ifge stage-2
        tst.w demo(a4)
        beq.s human
        tst.w edge(a4)
        bne beginRun
        subq.w #1,demo(a4)
        beq goTitle
        bsr pilot
        bra.s piloted
human:  bsr steer
piloted:
        endc
        ifge stage-3
        bsr shoot
        bsr swarm
        endc
        ifge stage-4
        cmpi.w #2,phase(a4)
        beq frame
        bsr gate
        endc
        bsr debris
        bsr drawShip
        bsr hud
        bra frame

; Byte offsets into the state array
phase   equ 0
clock   equ 2
y       equ 4
shipX   equ 6
mouse   equ 8
fire    equ 10
edge    equ 12
shotX   equ 14
shotY   equ 16
points  equ 18
lives   equ 20
waveNo  equ 22
gateX   equ 24
gateY   equ 26
shield  equ 28
effect  equ 30
gates   equ 32
speed   equ 34
foes    equ 36
scores  equ 48
waited  equ 54
demo    equ 56
burst   equ 58
blastX  equ 60
blastY  equ 62
place   equ 64
cursor  equ 66
names   equ 68
stepY   equ 80
tapKey  equ 86
paused  equ 88
muteMusic equ 90
muteFx  equ 92
noticeTime equ 94
loaded  equ 96
held    equ 98
state:  ds.b 226
        include "Keys.i"
        include "Pilot.i"
        include "ArcDraw.i"
        include "ArcFlight.i"
        ifd fullMix
        include "ByteSound.i"
        else
        include "ArcSound.i"
        endc
        include "Frame.i"
        include "ArcArt.i"
        even
pixels: ds.b 32000
        ifge stage-5
        ifd fullMix
        incbin "Byte.raw"
        else
        incbin "Loop.raw"
        incbin "PartB.raw"
        incbin "PartC.raw"
        endc
        endc
