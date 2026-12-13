; -----------------------------------------------------------
; common.asm - routines shared by the states: screen drawing,
; text printing, big block font, input and the RNG
; (ported from rabbitc64, trimmed to what this game needs)
; -----------------------------------------------------------

!source "lib/acmelib/core/common/cls.asm"

!source "lib/acmelib/core/common/print.asm"

!source "lib/acmelib/core/common/row_ptr.asm"

!source "lib/acmelib/core/c64/joy_wasd.asm"

; read joystick port 1 merged with i/j/k/l + return (the wall
; spinner), active-high bits in A and joyb2
read_joy2:
    lda #$ff             ; no column selected: port B = joystick 1
    sta CIA1_PA
    lda CIA1_PB
    eor #$ff
    and #$1f
    sta joyb2            ; joystick 1 bits
    sta jmask            ; ... which also ground the key rows below
    lda #$ef             ; keyboard column 4: i / j / k
    sta CIA1_PA
    lda CIA1_PB
    ora jmask
    and #$02             ; 'i' = up: row bit 1
    bne rk_noi
    lda joyb2
    ora #JOY_UP
    sta joyb2
rk_noi:
    lda CIA1_PB
    ora jmask
    and #$04             ; 'j' = left: row bit 2
    bne rk_noj
    lda joyb2
    ora #JOY_LEFT
    sta joyb2
rk_noj:
    lda CIA1_PB
    ora jmask
    and #$20             ; 'k' = down: row bit 5
    bne rk_nok
    lda joyb2
    ora #JOY_DOWN
    sta joyb2
rk_nok:
    lda #$df             ; 'l' = right: keyboard column 5, row bit 2
    sta CIA1_PA
    lda CIA1_PB
    ora jmask
    and #$04
    bne rk_nol
    lda joyb2
    ora #JOY_RIGHT
    sta joyb2
rk_nol:
    lda #$fe             ; return = fire: keyboard column 0, row bit 1
    sta CIA1_PA
    lda CIA1_PB
    ora jmask
    and #$02
    bne rk_noret
    lda joyb2
    ora #JOY_FIRE
    sta joyb2
rk_noret:
    lda #$ff
    sta CIA1_PA
    lda joyb2
    rts

; fire held on either side? (stick fire, space or return)
; returns A != 0 when pressed
start_pressed:
    jsr read_joy
    and #JOY_FIRE
    bne sp_done
    jsr read_joy2
    and #JOY_FIRE
sp_done:
    rts

!source "lib/acmelib/core/common/start_edge.asm"

!source "lib/acmelib/core/common/rand8.asm"

!source "lib/acmelib/core/common/big.asm"

!source "lib/acmelib/core/common/mul40.asm"

; 3x5 block font for the big titles (5 bytes per glyph,
; low 3 bits used, MSB side = left)
bigglyphs:
    !byte 0, 0, 0, 0, 0          ;  0 space
    !byte 2, 5, 7, 5, 5          ;  1 A
    !byte 3, 4, 4, 4, 3          ;  2 C
    !byte 6, 5, 5, 5, 6          ;  3 D
    !byte 7, 4, 6, 4, 7          ;  4 E
    !byte 7, 4, 6, 4, 4          ;  5 F
    !byte 7, 2, 2, 2, 7          ;  6 I
    !byte 4, 4, 4, 4, 7          ;  7 L
    !byte 5, 7, 7, 5, 5          ;  8 M
    !byte 6, 5, 5, 5, 5          ;  9 N
    !byte 7, 5, 5, 5, 7          ; 10 O
    !byte 6, 5, 6, 4, 4          ; 11 P
    !byte 6, 5, 6, 5, 5          ; 12 R
    !byte 3, 4, 2, 1, 6          ; 13 S
    !byte 7, 2, 2, 2, 2          ; 14 T
    !byte 5, 5, 2, 2, 2          ; 15 Y
    !byte 3, 4, 5, 5, 7          ; 16 G
    !byte 6, 5, 6, 5, 6          ; 17 B
    !byte 5, 5, 5, 5, 2          ; 18 V
    !byte 5, 5, 7, 5, 5          ; 19 H
    !byte 5, 5, 5, 5, 7          ; 20 U
    !byte 5, 5, 7, 7, 5          ; 21 W

bigmap:                  ; screen code (a=1..z=26) -> glyph index
    !byte  0             ; (unused)
    !byte  1, 17,  2,  3,  4,  5, 16, 19,  6,  0   ; a-j
    !byte  0,  7,  8,  9, 10, 11,  0, 12, 13, 14   ; k-t
    !byte 20, 18, 21,  0, 15,  0                   ; u-z

!source "lib/acmelib/core/common/wash.asm"

wtrows: !byte 1, 2, 3, 4, 5, 7, 8, 9, 10, 11

; ---- shared texts (screen codes) ----
; the title is split so the two lines can be placed apart
txt_t1:      !scr "blessing"
txt_t2:      !scr "of ra"
txt_ttgname: !scr "teletype games"
txt_presents:!scr "presents"
txt_return:  !scr "fire = return"
txt_blank:   !fill 16, $20

washtbl:                 ; gold glow ramp (16 entries, cyclic)
    !byte $09, $02, $08, $0a, $07, $07, $01, $01
    !byte $01, $01, $07, $07, $0a, $08, $02, $09

; ---- shared variables ----
framectr:  !byte 0       ; frame counter, incremented by the main loop
washphase: !byte 0       ; gold wash offset on the big letters
seed:      !byte $a7     ; rand8 LFSR state
fheld:     !byte 0       ; fire/space edge detection state
joyb:      !byte 0       ; player 1 input bits from read_joy
joyb2:     !byte 0       ; player 2 input bits from read_joy2
jmask:     !byte 0       ; key rows grounded by joystick 1 this scan
prow:      !byte 0       ; print_text: row, column, color, length
pcol:      !byte 0
pcolor:    !byte 0
plen:      !byte 0
bigrow:    !byte 0       ; draw_big: row, column, color, length
bigcol:    !byte 0
bigcolor:  !byte 0
biglen:    !byte 0
bigi:      !byte 0       ; draw_big internals
glyphbase: !byte 0
charx:     !byte 0
rowidx:    !byte 0
bitcnt:    !byte 0
curbits:   !byte 0
rtmp:      !byte 0       ; scratch
rtmp2:     !byte 0
