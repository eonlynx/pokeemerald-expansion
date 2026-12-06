	.include "MPlayDef.s"

	.equ mus_tcg_matchvictory_grp, voicegroup_tcg_gbc
	.equ mus_tcg_matchvictory_pri, 0
	.equ mus_tcg_matchvictory_rev, reverb_set+50
	.equ mus_tcg_matchvictory_mvl, 80
	.equ mus_tcg_matchvictory_key, 0
	.equ mus_tcg_matchvictory_tbs, 1

	.section .rodata
	.global mus_tcg_matchvictory
	.align 2

mus_tcg_matchvictory_1:
	.byte KEYSH, mus_tcg_matchvictory_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
    .byte VOL, 88
    .byte N06, Fn4
    .byte VOL, 16
    .byte N06, Fn4
    .byte VOL, 88
    .byte N06, An3
    .byte N06, Cn4
    .byte N06, Fn4
    .byte VOL, 16
    .byte N05, Fn4
    .byte VOL, 88
    .byte N08, Cn4
    .byte VOL, 16
    .byte N04, Cn4
    .byte VOL, 88
    .byte N08, An3
    .byte VOL, 16
    .byte N04, An3
    .byte VOL, 88
    .byte N08, Cn4
    .byte VOL, 16
    .byte N03, Cn4
    .byte VOL, 88
    .byte N12, Gn4
    .byte VOL, 16
    .byte N11, Gn4
    .byte VOL, 88
    .byte N11, An4
    .byte VOL, 16
    .byte N12, An4
    .byte VOL, 88
    .byte N11, Bn4
    .byte VOL, 16
    .byte N11, Bn4
    .byte VOL, 88
    .byte N09, An4
    .byte VOL, 16
    .byte N14, An4
    .byte VOL, 88
    .byte N06, Bn4
    .byte VOL, 16
    .byte N07, Bn4
    .byte VOL, 88
    .byte N96, Cs5
    .byte TIE, Cs5
    .byte W08
    .byte VOL, 16
    .byte N40, Cs5
    .byte FINE

mus_tcg_matchvictory_2:
	.byte KEYSH, mus_tcg_matchvictory_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
    .byte VOL, 88
    .byte N24, An4
    .byte TIE, An4
    .byte W02
    .byte VOL, 16
    .byte N06, An4
    .byte VOL, 88
    .byte N08, An4
    .byte VOL, 16
    .byte N04, An4
    .byte VOL, 88
    .byte N08, Fn4
    .byte VOL, 16
    .byte N04, Fn4
    .byte VOL, 88
    .byte N08, An4
    .byte VOL, 16
    .byte N03, An4
    .byte VOL, 88
    .byte N12, Bn4
    .byte VOL, 16
    .byte N11, Bn4
    .byte VOL, 88
    .byte N11, Cn5
    .byte VOL, 16
    .byte N12, Cn5
    .byte VOL, 88
    .byte N11, Dn5
    .byte VOL, 16
    .byte N11, Dn5
    .byte VOL, 88
    .byte N09, Cs5
    .byte VOL, 16
    .byte N14, Cs5
    .byte VOL, 88
    .byte N06, Dn5
    .byte VOL, 16
    .byte N07, Dn5
    .byte VOL, 88
    .byte N96, En5
    .byte TIE, En5
    .byte W08
    .byte VOL, 16
    .byte N40, En5
    .byte FINE

mus_tcg_matchvictory_3:
	.byte KEYSH, mus_tcg_matchvictory_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte VOICE, 9
    .byte VOL, 16
    .byte N24, Fn2
    .byte TIE, Fn2
    .byte W02
    .byte W06
    .byte N08, Fn2
    .byte W04
    .byte N08, Fn2
    .byte W04
    .byte N08, Fn2
    .byte W03
    .byte N12, Gn2
    .byte W11
    .byte N12, Gn2
    .byte W11
    .byte N11, Gn2
    .byte W11
    .byte N09, An2
    .byte W14
    .byte N06, En2
    .byte W07
    .byte N96, An2
    .byte TIE, An2
    .byte W08
    .byte FINE

mus_tcg_matchvictory_4:
	.byte KEYSH, mus_tcg_matchvictory_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
    .byte FINE

@******************************************************@
	.align 2

mus_tcg_matchvictory:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_matchvictory_pri	@ Priority
	.byte mus_tcg_matchvictory_rev	@ Reverb

	.word mus_tcg_matchvictory_grp

	.word mus_tcg_matchvictory_1
	.word mus_tcg_matchvictory_2
	.word mus_tcg_matchvictory_3
	.word mus_tcg_matchvictory_4

	.end
