	.include "MPlayDef.s"

	.equ mus_tcg_matchstartgrexecs_grp, voicegroup_tcg_gbc
	.equ mus_tcg_matchstartgrexecs_pri, 0
	.equ mus_tcg_matchstartgrexecs_rev, reverb_set+50
	.equ mus_tcg_matchstartgrexecs_mvl, 80
	.equ mus_tcg_matchstartgrexecs_key, 0
	.equ mus_tcg_matchstartgrexecs_tbs, 1

	.section .rodata
	.global mus_tcg_matchstartgrexecs
	.align 2

mus_tcg_matchstartgrexecs_1:
	.byte KEYSH, mus_tcg_matchstartgrexecs_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
    .byte N05, Fn3
    .byte N05, Gs2
    .byte N05, Bn2
    .byte N05, Dn3
    .byte N05, Fn3
    .byte N05, Gs3
    .byte N05, Bn3
    .byte N05, Dn3
    .byte N05, Fn3
    .byte N05, Gs3
    .byte N05, Bn3
    .byte N05, Dn4
    .byte N05, Fn4
    .byte N05, Gs3
    .byte N05, Bn3
    .byte N05, Dn4
    .byte N05, Fn4
    .byte N05, Gs4
    .byte N05, Bn4
    .byte N05, Bn3
    .byte N05, Dn4
    .byte N05, Fn4
    .byte N05, Gs4
    .byte N05, An4
    .byte N05, Bn4
    .byte N04, Cn5
    .byte N04, Bn4
    .byte N04, Cn5
    .byte N04, Bn4
    .byte N04, Cn5
    .byte N04, Bn4
    .byte N04, Cn5
    .byte N05, Bn4
    .byte N04, Cn5
    .byte N04, Bn4
    .byte N04, Cn5
    .byte N04, Bn4
    .byte N04, Cn5
    .byte N04, Bn4
    .byte N04, Cn5
    .byte N04, Bn4
    .byte N04, Cn5
    .byte N05, Bn4
    .byte N04, Cn5
    .byte N04, Bn4
    .byte N04, Cn5
    .byte N04, Bn4
    .byte N04, Cn5
    .byte N04, Bn4
    .byte N04, Cn5
    .byte N05, Bn4
    .byte N04, Cn5
    .byte FINE

mus_tcg_matchstartgrexecs_2:
	.byte KEYSH, mus_tcg_matchstartgrexecs_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
    .byte N06, Bn3
    .byte N05, Dn3
    .byte N05, Fn3
    .byte N05, Gs3
    .byte N05, Bn3
    .byte N05, Dn4
    .byte N06, Fn4
    .byte N05, Gs3
    .byte N05, Bn3
    .byte N05, Dn4
    .byte N05, Fn4
    .byte N05, Gs4
    .byte N06, Bn4
    .byte N05, Dn4
    .byte N05, Fn4
    .byte N05, Gs4
    .byte N05, Bn4
    .byte N05, Dn5
    .byte N06, Fn5
    .byte N05, Fn4
    .byte N05, Gs4
    .byte N05, Bn4
    .byte N05, Dn5
    .byte N05, Fn5
    .byte N05, Gn5
    .byte N04, Gs5
    .byte N04, Gn5
    .byte N04, Gs5
    .byte N04, Gn5
    .byte N04, Gs5
    .byte N04, Gn5
    .byte N04, Gs5
    .byte N05, Gn5
    .byte N04, Gs5
    .byte N04, Gn5
    .byte N04, Gs5
    .byte N04, Gn5
    .byte N04, Gs5
    .byte N04, Gn5
    .byte N04, Gs5
    .byte N04, Gn5
    .byte N04, Gs5
    .byte N05, Gn5
    .byte N04, Gs5
    .byte N04, Gn5
    .byte N04, Gs5
    .byte N04, Gn5
    .byte N04, Gs5
    .byte N04, Gn5
    .byte N04, Gs5
    .byte N05, Gn5
    .byte N04, Gs5
    .byte FINE

mus_tcg_matchstartgrexecs_3:
	.byte KEYSH, mus_tcg_matchstartgrexecs_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte VOICE, 12
    .byte VOL, 16
    .byte N06, Gn2
    .byte VOL, 32
    .byte N05, Gn2
    .byte N05, Gn2
    .byte N05, Gn2
    .byte N05, Gn2
    .byte N05, Gn2
    .byte N06, Gn2
    .byte N05, Gn2
    .byte N05, Gn2
    .byte N05, Gn2
    .byte N05, Gn2
    .byte N05, Gn2
    .byte VOL, 48
    .byte N06, Gn2
    .byte N05, Gn2
    .byte N05, Gn2
    .byte N05, Gn2
    .byte N05, Gn2
    .byte N05, Gn2
    .byte VOL, 48
    .byte N06, Gn2
    .byte N05, Gn2
    .byte N05, Gn2
    .byte VOL, 48
    .byte N05, Gn2
    .byte VOL, 32
    .byte N05, Gn2
    .byte N05, Gn2
    .byte VOL, 16
    .byte N06, Gn2
    .byte N05, Gn2
    .byte N05, Gn2
    .byte N05, Gn2
    .byte N05, Gn2
    .byte N05, Gn2
    .byte VOL, 32
    .byte N06, Gn2
    .byte N05, Gn2
    .byte N05, Gn2
    .byte N05, Gn2
    .byte N05, Gn2
    .byte N05, Gn2
    .byte VOL, 48
    .byte N06, Gn2
    .byte N05, Gn2
    .byte N05, Gn2
    .byte N05, Gn2
    .byte N05, Gn2
    .byte N05, Gn2
    .byte FINE

mus_tcg_matchstartgrexecs_4:
	.byte KEYSH, mus_tcg_matchstartgrexecs_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
    .byte FINE

@******************************************************@
	.align 2

mus_tcg_matchstartgrexecs:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_matchstartgrexecs_pri	@ Priority
	.byte mus_tcg_matchstartgrexecs_rev	@ Reverb

	.word mus_tcg_matchstartgrexecs_grp

	.word mus_tcg_matchstartgrexecs_1
	.word mus_tcg_matchstartgrexecs_2
	.word mus_tcg_matchstartgrexecs_3
	.word mus_tcg_matchstartgrexecs_4

	.end
