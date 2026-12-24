; PAL A500 OCS 512 KiB Chip KS 1.3
; Raw boot. Reset to exit.
start:
        lea     $dff000,a6
        move.w  #0,$100(a6) ; no planes
scan:   move.l  4(a6),d0    ; beam
        andi.l  #$1ff00,d0  ; line bits
        move.w  #$00f,d1    ; sky
        cmpi.l  #$9600,d0   ; line 150
        blo.s   paint       ; above
        move.w  #$0a2,d1    ; grass
paint:  move.w  d1,$180(a6)
        bra.s   scan        ; keep painting
