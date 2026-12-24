; A500 PAL OCS, 512 KiB Chip, Kickstart 1.3. Raw boot entry.
; No operating system calls. Quit or reset the emulator to leave.
        lea     $dff000,a6
        clr.w   $100(a6)        ; zero bitplanes
loop:   move.b  6(a6),d0        ; low eight bits of raster line
        move.w  #$014,d1        ; midnight blue
        cmpi.b  #80,d0
        blo.s   paint
        move.w  #$0cd,d1        ; turquoise
        cmpi.b  #130,d0
        blo.s   paint
        move.w  #$fc0,d1        ; amber
        cmpi.b  #180,d0
        blo.s   paint
        move.w  #$014,d1
paint:  move.w  d1,$180(a6)     ; COLOR00
        bra.s   loop
