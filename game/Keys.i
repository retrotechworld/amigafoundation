; CIA A supplies one serial byte per key change.
; Poll once per frame, even on the pause screen.
readKey:
        clr.w tapKey(a4)
        move.b $bfed01,d0
        btst #3,d0
        beq.s noKey
        moveq #0,d0
        move.b $bfec01,d0
        bset #6,$bfee01
        moveq #90,d1
keyAck: dbra d1,keyAck
        bclr #6,$bfee01
        lea held(a4),a0
        not.b d0
        ror.b #1,d0
        bmi.s releaseKey
        tst.b (a0,d0.w)
        bne.s noKey
        st (a0,d0.w)
        move.w d0,tapKey(a4)
        cmpi.b #$37,d0
        bne.s tryS
        not.w muteMusic(a4)
        bra.s notice
tryS:   cmpi.b #$21,d0
        bne.s tryP
        not.w muteFx(a4)
notice: move.w #75,noticeTime(a4)
        rts
tryP:   cmpi.b #$19,d0
        bne.s noKey
        cmpi.w #1,phase(a4)
        bne.s noKey
        tst.w demo(a4)
        bne.s noKey
        not.w paused(a4)
        move.w $a(a6),mouse(a4)
noKey:  rts
releaseKey:
        andi.w #127,d0
        clr.b (a0,d0.w)
        rts
; Called after drawing the stars, before advancing play.
soundLine:
        lea musicOn(pc),a0
        tst.w muteMusic(a4)
        beq.s haveTune
        lea musicOff(pc),a0
haveTune:
        tst.w loaded(a4)
        bne.s tuneText
        lea emptyTune(pc),a0
tuneText:
        moveq #5,d0
        move.w #192,d1
        bsr drawText
        lea fxOn(pc),a0
        tst.w muteFx(a4)
        beq.s fxText
        lea fxOff(pc),a0
fxText: moveq #24,d0
        move.w #192,d1
        bra drawText
pauseScreen:
        bsr hud
        lea pauseMsg(pc),a0
        moveq #9,d0
        moveq #82,d1
        bsr drawText
        lea keyMsg(pc),a0
        moveq #5,d0
        moveq #110,d1
        bsr drawText
        bsr soundLine
        bra frame
musicOn: dc.b 'M MUSIC ON',0
musicOff: dc.b 'M MUSIC OFF',0
emptyTune: dc.b 'NO MUSIC LOADED',0
fxOn:   dc.b 'S EFFECTS ON',0
fxOff:  dc.b 'S EFFECTS OFF',0
pauseMsg: dc.b 'PAUSED   P TO CONTINUE',0
keyMsg: dc.b 'ARROWS MOVE   SPACE FIRES',0
        even
