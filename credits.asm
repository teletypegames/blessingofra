; -----------------------------------------------------------
; credits.asm - the same crew as rabbitc64, but a new look:
; rainbow bars scrolling along the top and bottom edges in
; opposite directions, a rainbow sweep across the big
; CREDITS, each crew line in its own fixed color and the
; ai warning pulsing grey-white (no scroller, no parade)
; -----------------------------------------------------------

TTG_CREDITS_INK0   = YELLOW
TTG_CREDITS_INK1   = LGREEN
TTG_CREDITS_INK2   = CYAN
TTG_CREDITS_INK3   = LRED
TTG_CREDITS_PROMPT = YELLOW
TTG_CREDITS_POST_CLEAR = 1
!macro ttg_credits_post_clear {
    lda #MUS_TITLE
    jsr music_play       ; already playing: it rolls on unbroken
}
!macro ttg_credits_next {
    +fadeto menu_init    ; back to the menu
}

!source "lib/acmelib/ttg/screens/credits.asm"

; ---- tables ----
pulsetbl:                ; grey-white pulse (8 entries, cyclic)
    !byte $0b, $0c, $0f, $01, $01, $0f, $0c, $0b

raintbl:                 ; rainbow ramp
    !byte $02, $08, $07, $0d, $03, $0e, $04, $0a

; ---- the crew (content ported from rabbitc64) ----
txt_crew0: !scr "mr.zero - tasnadi zsolt"
txt_crew0e:
txt_crew1: !scr "mr.one - tari balazs"
txt_crew1e:
txt_crew2: !scr "mr.two - timar zoltan"
txt_crew2e:
txt_crew3: !scr "mr.three - mezo bela"
txt_crew3e:
txt_ai1:   !scr "warning: this game was"
txt_ai1e:
txt_ai2:   !scr "written by an ai"
txt_ai2e:

; ---- credits variables ----
barphase:  !byte 0       ; edge bar scroll offset
