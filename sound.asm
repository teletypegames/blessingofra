; -----------------------------------------------------------
; sound.asm - single-voice SFX driver: each effect is a
; waveform + start pitch + per-frame pitch slide + duration,
; played on SID voice 1 (sustain 0, the decay shapes it)
; -----------------------------------------------------------

!source "lib/acmelib/core/c64/sfx1.asm"

; ---- effect tables:
; cursor, select, rotate, deny, win, lose, shot, hit ----
sfxfreq:  !byte $50, $20, $12, $06, $20, $38, $60, $40
sfxslide: !byte $00, $04, $fe, $00, $02, $ff, $fa, $fc
sfxctrl:  !byte $11, $21, $81, $21, $11, $21, $11, $81
sfxad:    !byte $06, $08, $08, $08, $0a, $0a, $05, $08
sfxdur:   !byte $04, $0a, $08, $0c, $28, $30, $03, $08

!source "lib/acmelib/core/c64/sfx1_vars.asm"
