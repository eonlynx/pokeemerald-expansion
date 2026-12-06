	.include "MPlayDef.s"

	.equ mus_tcg_fanfare1_grp, voicegroup_tcg_gbc
	.equ mus_tcg_fanfare1_pri, 0
	.equ mus_tcg_fanfare1_rev, reverb_set+50
	.equ mus_tcg_fanfare1_mvl, 80
	.equ mus_tcg_fanfare1_key, 0
	.equ mus_tcg_fanfare1_tbs, 1

	.section .rodata
	.global mus_tcg_fanfare1
	.align 2

mus_tcg_fanfare1_1:
	.byte KEYSH, mus_tcg_fanfare1_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
    .byte N05, An3
    .byte N03, An3
    .byte N05, Cn4
    .byte N03, Cn4
    .byte N05, An3
    .byte N03, An3
    .byte N05, Fn4
    .byte N02, Fn4
    .byte N05, Cn4
    .byte N03, Cn4
    .byte N16, An4
    .byte N12, An4
    .byte FINE

mus_tcg_fanfare1_2:
	.byte KEYSH, mus_tcg_fanfare1_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
    .byte N05, Cn4
    .byte N03, Cn4
    .byte N05, An4
    .byte N03, An4
    .byte N05, Fn4
    .byte N03, Fn4
    .byte N05, Cn5
    .byte N02, Cn5
    .byte N05, An4
    .byte N03, An4
    .byte N16, Fn5
    .byte N12, Fn5
    .byte FINE

mus_tcg_fanfare1_3:
	.byte KEYSH, mus_tcg_fanfare1_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte VOICE, 12
    .byte VOL, 32
    .byte W07
    .byte W06
    .byte W07
    .byte W06
    .byte W07
    .byte N24, Fn4
    .byte FINE

mus_tcg_fanfare1_4:
	.byte KEYSH, mus_tcg_fanfare1_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
    .byte FINE

@******************************************************@
	.align 2

mus_tcg_fanfare1:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_fanfare1_pri	@ Priority
	.byte mus_tcg_fanfare1_rev	@ Reverb

	.word mus_tcg_fanfare1_grp

	.word mus_tcg_fanfare1_1
	.word mus_tcg_fanfare1_2
	.word mus_tcg_fanfare1_3
	.word mus_tcg_fanfare1_4

	.end
