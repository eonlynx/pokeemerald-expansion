	.include "MPlayDef.s"

	.equ mus_tcg_boosterpack_grp, voicegroup_tcg_gbc
	.equ mus_tcg_boosterpack_pri, 0
	.equ mus_tcg_boosterpack_rev, reverb_set+50
	.equ mus_tcg_boosterpack_mvl, 80
	.equ mus_tcg_boosterpack_key, 0
	.equ mus_tcg_boosterpack_tbs, 1

	.section .rodata
	.global mus_tcg_boosterpack
	.align 2

mus_tcg_boosterpack_1:
	.byte KEYSH, mus_tcg_boosterpack_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
    .byte VOICE, 1
    .byte VOL, 72
    .byte N06, As4
    .byte VOL, 16
    .byte N02, As4
    .byte VOL, 72
    .byte N06, Ds5
    .byte VOL, 16
    .byte N02, Ds5
    .byte VOL, 72
    .byte N06, Gn5
    .byte VOL, 16
    .byte N03, Gn5
    .byte VOL, 72
    .byte N06, Cn5
    .byte VOL, 16
    .byte N02, Cn5
    .byte VOL, 72
    .byte N06, Fn5
    .byte VOL, 16
    .byte N02, Fn5
    .byte VOL, 72
    .byte N06, An5
    .byte VOL, 16
    .byte N03, An5
    .byte VOL, 72
    .byte N40, Gn5
    .byte TIE, Gn5
    .byte W01
    .byte VOL, 16
    .byte N10, Gn5
    .byte FINE

mus_tcg_boosterpack_2:
	.byte KEYSH, mus_tcg_boosterpack_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
    .byte VOICE, 5
    .byte VOL, 80
    .byte N06, Ds5
    .byte VOL, 24
    .byte N02, Ds5
    .byte VOL, 80
    .byte N06, Gn5
    .byte VOL, 24
    .byte N02, Gn5
    .byte VOL, 80
    .byte N06, As5
    .byte VOL, 24
    .byte N03, As5
    .byte VOL, 80
    .byte N06, Fn5
    .byte VOL, 24
    .byte N02, Fn5
    .byte VOL, 80
    .byte N06, An5
    .byte VOL, 24
    .byte N02, An5
    .byte VOL, 80
    .byte N06, Cn6
    .byte VOL, 24
    .byte N03, Cn6
    .byte VOL, 80
    .byte N40, Bn5
    .byte TIE, Bn5
    .byte W01
    .byte VOL, 24
    .byte N10, Bn5
    .byte FINE

mus_tcg_boosterpack_3:
	.byte KEYSH, mus_tcg_boosterpack_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte VOICE, 9
    .byte VOL, 16
    .byte N07, Ds2
    .byte N07, As2
    .byte N08, Ds3
    .byte N07, Fn2
    .byte N07, Cn3
    .byte N08, Fn3
    .byte N40, Gn2
    .byte TIE, Gn2
    .byte W01
    .byte FINE

mus_tcg_boosterpack_4:
	.byte KEYSH, mus_tcg_boosterpack_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
    .byte FINE

@******************************************************@
	.align 2

mus_tcg_boosterpack:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_boosterpack_pri	@ Priority
	.byte mus_tcg_boosterpack_rev	@ Reverb

	.word mus_tcg_boosterpack_grp

	.word mus_tcg_boosterpack_1
	.word mus_tcg_boosterpack_2
	.word mus_tcg_boosterpack_3
	.word mus_tcg_boosterpack_4

	.end
