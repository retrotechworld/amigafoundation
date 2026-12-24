; Kickstart 1.3 loads the first 1024 bytes and enters at byte 12.
; A1 = trackdisk IO request. A6 = Exec. No filesystem needed.
        dc.b    'DOS',0
        dc.l    0,880
        bra.s   boot
        nop
length: dc.l    0               ; disk builder patches rounded size
boot:   movea.l a1,a5
        move.l  length(pc),d0
        moveq   #2,d1           ; MEMF_CHIP
        jsr     -198(a6)        ; AllocMem
        tst.l   d0
        beq.s   error
        movea.l d0,a4
        move.l  d0,40(a5)       ; io_Data
        move.l  length(pc),36(a5)
        move.l  #1024,44(a5)    ; byte offset after boot block
        move.w  #2,28(a5)       ; CMD_READ
        movea.l a5,a1
        jsr     -456(a6)        ; DoIO
        tst.b   31(a5)
        bne.s   error
        move.l  32(a5),d0
        cmp.l   length(pc),d0
        bne.s   error
        clr.l   36(a5)
        move.w  #9,28(a5)       ; TD_MOTOR off
        movea.l a5,a1
        jsr     -456(a6)
        jsr     -120(a6)        ; Disable
        move.w  #$7fff,$dff09a
        move.w  #$7fff,$dff096
        move.w  #$7fff,$dff09c
        move.w  #$7fff,$dff09c
        jmp     (a4)
error:  move.w  #$7fff,$dff096
red:    move.w  #$f00,$dff180
        bra.s   red
