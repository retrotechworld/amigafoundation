; PAL A500 OCS 512 KiB Chip KS 1.3
; Raw boot. Reset to exit.
start:
        lea     $dff000,a6 ; custom base
        move.w  #0,$100(a6) ; no planes
        move.w  #$00f,$180(a6) ; blue
stay:   bra.s   stay    ; hold until reset
