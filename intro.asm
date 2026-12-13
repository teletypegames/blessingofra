; -----------------------------------------------------------
; intro.asm - boot screen ported from rabbitc64: giant TTG
; letters built from 8x8 bitmaps with a gold color wash
; running down them, TELETYPE GAMES / PRESENTS below;
; advances to the pyramid title card after a few seconds or
; on fire
; -----------------------------------------------------------

INTRO_LROW = 3           ; top cell row of the giant letters
INTRO_TIME = 250         ; frames before it advances on its own

TTG_INTRO_INK      = YELLOW
TTG_INTRO_PRESENTS = LGREY
TTG_INTRO_WASH     = washtbl
TTG_INTRO_POST_CLEAR = 1
!macro ttg_intro_post_clear {
    lda #MUS_TITLE
    jsr music_play       ; the song of the pyramid carries the whole front end
}
!macro ttg_intro_next {
    +fadeto pyramid_init
}

!source "lib/acmelib/ttg/screens/intro.asm"

; ---- 8x8 letter bitmaps (assets_src/*.aseprite, exported by WarpEngine Paint) ----
!source "gfx/glyph_t.asm"
!source "gfx/glyph_g.asm"

; ---- intro variables ----
introt:    !byte 0       ; frames left before auto-advancing
g8row:     !byte 0       ; glyph renderer / wash internals
g8col:     !byte 0
