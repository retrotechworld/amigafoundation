; PAL A500, OCS, 512K Chip, KS 1.3
; Run from CLI with console output.
        section first,code
start:
        move.l  a6,-(sp) ; save base
        move.l  d2,-(sp)
        move.l  d3,-(sp)
        movea.l 4.w,a6   ; Exec
        lea msg(pc),a0
        moveq #-1,d0       ; $ff in low byte
        cmpi.b #1,d0
        blt.s lower
        bra.s unsigned
lower:  move.b #'Y',(a0)
unsigned:
        cmpi.b #1,d0
        bls.s endtest
        move.b #'Y',2(a0)
endtest:
        lea     lib(pc),a1
        moveq   #0,d0    ; any version
        jsr     -552(a6) ; OpenLibrary
        tst.l   d0
        beq.s   failed
        movea.l d0,a6    ; DOS
        jsr     -60(a6)  ; Output
        move.l  d0,d1    ; destination
        lea     msg(pc),a0
        move.l  a0,d2    ; first byte
        moveq   #sizeMsg,d3
        jsr     -48(a6)  ; Write
        move.l  d0,d3    ; bytes sent
        movea.l a6,a1    ; DOS base
        movea.l 4.w,a6
        jsr     -414(a6) ; CloseLibrary
        cmpi.l  #sizeMsg,d3
        bne.s   failed
        moveq   #0,d0    ; success
        bra.s   done
failed:
        moveq   #20,d0   ; failure
done:
        move.l  (sp)+,d3
        move.l  (sp)+,d2
        movea.l (sp)+,a6
        rts              ; back to CLI
lib:    dc.b    'dos.library',0
msg:    dc.b    'N N',10
sizeMsg equ     *-msg
        even
