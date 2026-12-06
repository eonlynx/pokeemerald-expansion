	.include "MPlayDef.s"

	.equ mus_tcg_boop_grp, voicegroup_tcg_gbc
	.equ mus_tcg_boop_pri, 0
	.equ mus_tcg_boop_rev, reverb_set+50
	.equ mus_tcg_boop_mvl, 80
	.equ mus_tcg_boop_key, 0
	.equ mus_tcg_boop_tbs, 1

	.section .rodata
	.global mus_tcg_boop
	.align 2

mus_tcg_boop_1:
	.byte KEYSH, mus_tcg_boop_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
    .byte VOL, 24
    .byte VOICE, 1
    .byte N02, Cn2
    .byte N02, En2
    .byte N17, Gn2
    .byte FINE

mus_tcg_boop_2:
	.byte KEYSH, mus_tcg_boop_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
    .byte FINE

mus_tcg_boop_3:
	.byte KEYSH, mus_tcg_boop_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte FINE

mus_tcg_boop_4:
	.byte KEYSH, mus_tcg_boop_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
    .byte FINE

@******************************************************@
	.align 2

mus_tcg_boop:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_boop_pri	@ Priority
	.byte mus_tcg_boop_rev	@ Reverb

	.word mus_tcg_boop_grp

	.word mus_tcg_boop_1
	.word mus_tcg_boop_2
	.word mus_tcg_boop_3
	.word mus_tcg_boop_4

	.end
