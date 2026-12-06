	.include "MPlayDef.s"

	.equ mus_tcg_medal_grp, voicegroup_tcg_gbc
	.equ mus_tcg_medal_pri, 0
	.equ mus_tcg_medal_rev, reverb_set+50
	.equ mus_tcg_medal_mvl, 80
	.equ mus_tcg_medal_key, 0
	.equ mus_tcg_medal_tbs, 1

	.section .rodata
	.global mus_tcg_medal
	.align 2

mus_tcg_medal_1:
	.byte KEYSH, mus_tcg_medal_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
    .byte VOL, 72
    .byte N06, An2
    .byte N06, Cs3
    .byte N06, En3
    .byte N06, An3
    .byte N06, Cs4
    .byte N06, En4
    .byte N06, Cs3
    .byte N06, En3
    .byte N06, An3
    .byte N06, Cs4
    .byte N06, En4
    .byte N06, An4
    .byte N56, Cn5
    .byte VOL, 16
    .byte N06, Cn5
    .byte VOL, 80
    .byte N06, Cn5
    .byte N06, Cn5
    .byte N06, Cn5
    .byte N16, Dn5
    .byte VOL, 24
    .byte N06, Dn5
    .byte VOL, 72
    .byte N17, Dn5
    .byte VOL, 16
    .byte N06, Dn5
    .byte VOL, 72
    .byte N17, Dn5
    .byte VOL, 24
    .byte N07, Dn5
    .byte VOL, 72
    .byte N96, Cs5
    .byte TIE, Cs5
    .byte W32
    .byte W01
    .byte VOL, 16
    .byte N17, Cs5
    .byte FINE

mus_tcg_medal_2:
	.byte KEYSH, mus_tcg_medal_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
    .byte VOICE, 5
    .byte VOL, 80
    .byte N06, En3
    .byte N06, An3
    .byte N06, Cs4
    .byte N06, En4
    .byte N06, An4
    .byte N06, Cs5
    .byte N06, An3
    .byte N06, Cs4
    .byte N06, En4
    .byte N06, An4
    .byte N06, Cs5
    .byte N06, En5
    .byte N56, An5
    .byte VOL, 24
    .byte N06, An5
    .byte VOL, 80
    .byte N06, An5
    .byte N06, An5
    .byte N06, An5
    .byte N16, An5
    .byte VOL, 24
    .byte N06, An5
    .byte VOL, 80
    .byte N17, An5
    .byte VOL, 24
    .byte N06, An5
    .byte VOL, 80
    .byte N17, An5
    .byte VOL, 24
    .byte N07, An5
    .byte VOL, 80
    .byte N96, An5
    .byte TIE, An5
    .byte W32
    .byte W01
    .byte VOL, 24
    .byte N17, An5
    .byte FINE

mus_tcg_medal_3:
	.byte KEYSH, mus_tcg_medal_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte VOICE, 9
    .byte VOL, 16
    .byte W72
    .byte W03
    .byte N56, Fn2
    .byte W06
    .byte N06, Fn2
    .byte N06, Fn2
    .byte N06, Fn2
    .byte N16, As2
    .byte W06
    .byte N17, As2
    .byte W06
    .byte N17, As2
    .byte W07
    .byte N96, An2
    .byte TIE, An2
    .byte W32
    .byte W01
    .byte FINE

mus_tcg_medal_4:
	.byte KEYSH, mus_tcg_medal_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
    .byte FINE

@******************************************************@
	.align 2

mus_tcg_medal:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_medal_pri	@ Priority
	.byte mus_tcg_medal_rev	@ Reverb

	.word mus_tcg_medal_grp

	.word mus_tcg_medal_1
	.word mus_tcg_medal_2
	.word mus_tcg_medal_3
	.word mus_tcg_medal_4

	.end
