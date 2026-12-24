; CLI, PAL A500. No other display clients.
        section view,code
        movem.l d2-d7/a2-a6,-(sp)
        movea.l 4.w,a6
        lea gfx(pc),a1
        moveq #0,d0
        jsr -552(a6)
        tst.l d0
        beq failed
        movea.l d0,a5
        movea.l a5,a6
        movea.l 34(a6),a4 ; ActiView
        jsr -456(a6)      ; OwnBlitter
        jsr -228(a6)      ; WaitBlit
        suba.l a1,a1
        jsr -222(a6)      ; LoadView NULL
        jsr -270(a6)      ; WaitTOF twice
        jsr -270(a6)
        movea.l 4.w,a6
        jsr -120(a6)      ; Disable
        lea $dff000,a3
        move.w 2(a3),d2
        andi.w #$07ff,d2
        ori.w #$8000,d2
        move.w #$01e0,$96(a3)
        moveq #2,d3
frame:  bsr sync
        move.w #$0ac,$180(a3)
        dbra d3,frame
        move.w d2,$96(a3)
        jsr -126(a6)      ; Enable
        movea.l a5,a6
        movea.l a4,a1
        jsr -222(a6)
        jsr -270(a6)
        jsr -270(a6)
        jsr -462(a6)      ; DisownBlitter
        movea.l a5,a1
        movea.l 4.w,a6
        jsr -414(a6)
        moveq #0,d0
        bra.s done
failed: moveq #20,d0
done:   movem.l (sp)+,d2-d7/a2-a6
        rts
sync:   move.l 4(a3),d0
        andi.l #$1ff00,d0
        cmpi.l #$12c00,d0
        bne.s sync
out:    cmpi.b #44,6(a3)
        beq.s out
        rts
gfx:    dc.b 'graphics.library',0
        even
