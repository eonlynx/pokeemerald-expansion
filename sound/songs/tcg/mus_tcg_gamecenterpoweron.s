	.include "MPlayDef.s"

	.equ mus_tcg_gamecenterpoweron_grp, voicegroup_tcg_gbc
	.equ mus_tcg_gamecenterpoweron_pri, 0
	.equ mus_tcg_gamecenterpoweron_rev, reverb_set+50
	.equ mus_tcg_gamecenterpoweron_mvl, 80
	.equ mus_tcg_gamecenterpoweron_key, 0
	.equ mus_tcg_gamecenterpoweron_tbs, 1

	.section .rodata
	.global mus_tcg_gamecenterpoweron
	.align 2

mus_tcg_gamecenterpoweron_1:
	.byte KEYSH, mus_tcg_gamecenterpoweron_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
    .byte W02
    .byte N04, Cn6
    .byte N03, Cn5
    .byte N02, Cn5
    .byte N04, Gn5
    .byte N04, Cn6
    .byte N04, Gn6
    .byte N06, Cn7
    .byte N07, Cn7
    .byte FINE

mus_tcg_gamecenterpoweron_2:
	.byte KEYSH, mus_tcg_gamecenterpoweron_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
    .byte N04, Cn6
    .byte N03, Cn5
    .byte N02, Cn5
    .byte N04, Gn5
    .byte N04, Cn6
    .byte N04, Gn6
    .byte N06, Cn7
    .byte N07, Cn7
    .byte FINE

mus_tcg_gamecenterpoweron_3:
	.byte KEYSH, mus_tcg_gamecenterpoweron_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte VOICE, 13
    .byte VOL, 32
    .byte N04, Gn5
    .byte N04, Gn4
    .byte N04, En4
    .byte N04, Cn5
    .byte N04, En5
    .byte N05, Cn6
    .byte VOL, 64
    .byte N05, Cn6
    .byte FINE

mus_tcg_gamecenterpoweron_4:
	.byte KEYSH, mus_tcg_gamecenterpoweron_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
    .byte FINE

@******************************************************@
	.align 2

mus_tcg_gamecenterpoweron:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_gamecenterpoweron_pri	@ Priority
	.byte mus_tcg_gamecenterpoweron_rev	@ Reverb

	.word mus_tcg_gamecenterpoweron_grp

	.word mus_tcg_gamecenterpoweron_1
	.word mus_tcg_gamecenterpoweron_2
	.word mus_tcg_gamecenterpoweron_3
	.word mus_tcg_gamecenterpoweron_4

	.end
