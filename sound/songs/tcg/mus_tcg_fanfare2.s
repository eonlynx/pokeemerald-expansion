	.include "MPlayDef.s"

	.equ mus_tcg_fanfare2_grp, voicegroup_tcg_gbc
	.equ mus_tcg_fanfare2_pri, 0
	.equ mus_tcg_fanfare2_rev, reverb_set+50
	.equ mus_tcg_fanfare2_mvl, 80
	.equ mus_tcg_fanfare2_key, 0
	.equ mus_tcg_fanfare2_tbs, 1

	.section .rodata
	.global mus_tcg_fanfare2
	.align 2

mus_tcg_fanfare2_1:
	.byte KEYSH, mus_tcg_fanfare2_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
    .byte N03, Bn3
    .byte N04, Dn4
    .byte N04, Gn4
    .byte N04, Bn3
    .byte N03, Dn4
    .byte N04, Gn4
    .byte N04, Bn4
    .byte N04, Dn4
    .byte N03, Gn4
    .byte N04, Bn4
    .byte N04, Dn5
    .byte N04, Gn4
    .byte N03, Bn4
    .byte N04, Dn5
    .byte N04, Gn5
    .byte N04, Bn5
    .byte N04, Bn5
    .byte FINE

mus_tcg_fanfare2_2:
	.byte KEYSH, mus_tcg_fanfare2_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
    .byte N03, Gn4
    .byte N04, Bn4
    .byte N04, Dn5
    .byte N04, Gn5
    .byte N03, Bn4
    .byte N04, Dn5
    .byte N04, Gn5
    .byte N04, Bn5
    .byte N03, Dn5
    .byte N04, Gn5
    .byte N04, Bn5
    .byte N04, Dn6
    .byte N03, Gn5
    .byte N04, Bn5
    .byte N04, Dn6
    .byte N04, Gn6
    .byte N04, Gn6
    .byte FINE

mus_tcg_fanfare2_3:
	.byte KEYSH, mus_tcg_fanfare2_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte FINE

mus_tcg_fanfare2_4:
	.byte KEYSH, mus_tcg_fanfare2_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
    .byte FINE

@******************************************************@
	.align 2

mus_tcg_fanfare2:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_fanfare2_pri	@ Priority
	.byte mus_tcg_fanfare2_rev	@ Reverb

	.word mus_tcg_fanfare2_grp

	.word mus_tcg_fanfare2_1
	.word mus_tcg_fanfare2_2
	.word mus_tcg_fanfare2_3
	.word mus_tcg_fanfare2_4

	.end
