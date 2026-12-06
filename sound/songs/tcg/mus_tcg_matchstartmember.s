	.include "MPlayDef.s"

	.equ mus_tcg_matchstartmember_grp, voicegroup_tcg_gbc
	.equ mus_tcg_matchstartmember_pri, 0
	.equ mus_tcg_matchstartmember_rev, reverb_set+50
	.equ mus_tcg_matchstartmember_mvl, 80
	.equ mus_tcg_matchstartmember_key, 0
	.equ mus_tcg_matchstartmember_tbs, 1

	.section .rodata
	.global mus_tcg_matchstartmember
	.align 2

mus_tcg_matchstartmember_1:
	.byte KEYSH, mus_tcg_matchstartmember_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
    .byte VOICE, 2
    .byte VOL, 120
    .byte N02, Cn4
    .byte N02, Cn5
    .byte N02, Gn4
    .byte N02, Gn5
    .byte N02, Dn4
    .byte N02, Dn5
    .byte N02, An4
    .byte N02, An5
    .byte VOICE, 1
    .byte N02, Cn5
    .byte N02, Cn6
    .byte N02, Gn5
    .byte N02, Gn6
    .byte N02, Dn5
    .byte N02, Dn6
    .byte N02, An5
    .byte N02, An6
    .byte VOICE, 2
    .byte VOL, 120
    .byte N02, Cn4
    .byte N02, Cn5
    .byte N02, Gn4
    .byte N02, Gn5
    .byte N02, Dn4
    .byte N02, Dn5
    .byte N02, An4
    .byte N02, An5
    .byte VOICE, 1
    .byte N02, Cn5
    .byte N02, Cn6
    .byte N02, Gn5
    .byte N02, Gn6
    .byte N02, Dn5
    .byte N02, Dn6
    .byte N02, An5
    .byte N02, An6
    .byte VOICE, 2
    .byte VOL, 120
    .byte N02, Cn4
    .byte N02, Cn5
    .byte N02, Gn4
    .byte N02, Gn5
    .byte N02, Dn4
    .byte N02, Dn5
    .byte N02, An4
    .byte N02, An5
    .byte VOICE, 1
    .byte N02, Cn5
    .byte N02, Cn6
    .byte N02, Gn5
    .byte N02, Gn6
    .byte N02, Dn5
    .byte N02, Dn6
    .byte N02, An5
    .byte N02, An6
    .byte VOL, 48
    .byte N02, En5
    .byte N02, En6
    .byte N02, Bn4
    .byte N02, Bn5
    .byte N02, En5
    .byte N02, En6
    .byte N02, Bn4
    .byte N02, Bn5
    .byte FINE

mus_tcg_matchstartmember_2:
	.byte KEYSH, mus_tcg_matchstartmember_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
    .byte FINE

mus_tcg_matchstartmember_3:
	.byte KEYSH, mus_tcg_matchstartmember_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte FINE

mus_tcg_matchstartmember_4:
	.byte KEYSH, mus_tcg_matchstartmember_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
    .byte FINE

@******************************************************@
	.align 2

mus_tcg_matchstartmember:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_matchstartmember_pri	@ Priority
	.byte mus_tcg_matchstartmember_rev	@ Reverb

	.word mus_tcg_matchstartmember_grp

	.word mus_tcg_matchstartmember_1
	.word mus_tcg_matchstartmember_2
	.word mus_tcg_matchstartmember_3
	.word mus_tcg_matchstartmember_4

	.end
