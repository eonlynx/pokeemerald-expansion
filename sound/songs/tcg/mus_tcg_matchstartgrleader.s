	.include "MPlayDef.s"

	.equ mus_tcg_matchstartgrleader_grp, voicegroup_tcg_gbc
	.equ mus_tcg_matchstartgrleader_pri, 0
	.equ mus_tcg_matchstartgrleader_rev, reverb_set+50
	.equ mus_tcg_matchstartgrleader_mvl, 80
	.equ mus_tcg_matchstartgrleader_key, 0
	.equ mus_tcg_matchstartgrleader_tbs, 1

	.section .rodata
	.global mus_tcg_matchstartgrleader
	.align 2

mus_tcg_matchstartgrleader_1:
	.byte KEYSH, mus_tcg_matchstartgrleader_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
    .byte N03, Gn2
    .byte N04, Gs2
    .byte N04, Gn2
    .byte N04, Gs2
    .byte N03, Gn2
    .byte N04, Gs2
    .byte N04, Gn2
    .byte N04, Gs2
    .byte N03, Gn2
    .byte N04, Gs2
    .byte N04, Gn2
    .byte N04, Gs2
    .byte N03, Gn2
    .byte N04, Gs2
    .byte N04, Bn2
    .byte N04, Dn3
    .byte N03, Bn2
    .byte N04, Dn3
    .byte N04, Bn2
    .byte N04, Dn3
    .byte N03, Bn2
    .byte N04, Dn3
    .byte N04, En3
    .byte N04, Gs3
    .byte N03, As3
    .byte N04, Dn4
    .byte N04, As3
    .byte N04, Dn4
    .byte N03, En4
    .byte N04, Dn4
    .byte N04, En4
    .byte N04, Gs4
    .byte N03, En4
    .byte N04, Gs4
    .byte N04, As4
    .byte N04, Gs4
    .byte N03, As4
    .byte N04, Dn5
    .byte N04, Gs4
    .byte N04, As4
    .byte N03, As4
    .byte N04, Dn5
    .byte N04, Gs4
    .byte N04, As4
    .byte N03, As4
    .byte N04, Dn5
    .byte N04, Gs4
    .byte N04, As4
    .byte N03, As4
    .byte N04, Dn5
    .byte N04, Gs4
    .byte N04, As4
    .byte N03, As4
    .byte N04, Dn5
    .byte N04, Gs4
    .byte N04, As4
    .byte FINE

mus_tcg_matchstartgrleader_2:
	.byte KEYSH, mus_tcg_matchstartgrleader_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
    .byte N03, Ds3
    .byte N04, En3
    .byte N04, Ds3
    .byte N04, En3
    .byte N03, Ds3
    .byte N04, En3
    .byte N04, Ds3
    .byte N04, En3
    .byte N03, Ds3
    .byte N04, En3
    .byte N04, Ds3
    .byte N04, En3
    .byte N03, Ds3
    .byte N04, En3
    .byte N04, Ds3
    .byte N04, En3
    .byte N03, Fn3
    .byte N04, Gs3
    .byte N04, Fn3
    .byte N04, Gs3
    .byte N03, Bn3
    .byte N04, Dn4
    .byte N04, Fn4
    .byte N04, Gs4
    .byte N03, Fn4
    .byte N04, Gs4
    .byte N04, Bn4
    .byte N04, Dn5
    .byte N03, Fn5
    .byte N04, Bn4
    .byte N04, Dn5
    .byte N03, Fn5
    .byte N04, Gs5
    .byte N04, Bn5
    .byte N04, Dn6
    .byte N03, Gs5
    .byte N04, Bn5
    .byte N04, Dn6
    .byte N04, Fn6
    .byte N03, Gs5
    .byte N04, Bn5
    .byte N04, Dn6
    .byte N04, Fn6
    .byte N03, Gs5
    .byte N04, Bn5
    .byte N04, Dn6
    .byte N04, Fn6
    .byte N03, Gs5
    .byte N04, Bn5
    .byte N04, Dn6
    .byte N04, Fn6
    .byte N03, Gs5
    .byte N04, Bn5
    .byte N04, Dn6
    .byte N04, Fn6
    .byte FINE

mus_tcg_matchstartgrleader_3:
	.byte KEYSH, mus_tcg_matchstartgrleader_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte VOICE, 13
    .byte VOL, 16
    .byte N03, Cn2
    .byte N04, Cs2
    .byte VOL, 32
    .byte N04, Cn2
    .byte N04, Cs2
    .byte N03, Cn2
    .byte N04, Cs2
    .byte N04, Cn2
    .byte N04, Cs2
    .byte N03, Cn2
    .byte N04, Cs2
    .byte N04, Cn2
    .byte N04, Cs2
    .byte N03, Cn2
    .byte N04, Cs2
    .byte N04, En2
    .byte N04, Gn2
    .byte N03, En2
    .byte N04, Gn2
    .byte N04, As2
    .byte VOL, 16
    .byte N04, Cn3
    .byte N03, Gn2
    .byte N04, As2
    .byte N04, Cn3
    .byte N04, En3
    .byte N03, As2
    .byte N04, Cn3
    .byte N04, En3
    .byte N04, Gn3
    .byte N03, Cn3
    .byte N04, En3
    .byte N04, Gn3
    .byte N04, As3
    .byte N03, En3
    .byte N04, Gn3
    .byte N04, As3
    .byte N04, Cn4
    .byte N03, Gn3
    .byte N04, As3
    .byte N04, Cn4
    .byte N04, En4
    .byte VOL, 32
    .byte N03, Gn3
    .byte N04, As3
    .byte N04, Cn4
    .byte N04, En4
    .byte VOL, 64
    .byte N03, Gn3
    .byte N04, As3
    .byte N04, Cn4
    .byte N04, En4
    .byte FINE

mus_tcg_matchstartgrleader_4:
	.byte KEYSH, mus_tcg_matchstartgrleader_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
    .byte FINE

@******************************************************@
	.align 2

mus_tcg_matchstartgrleader:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_matchstartgrleader_pri	@ Priority
	.byte mus_tcg_matchstartgrleader_rev	@ Reverb

	.word mus_tcg_matchstartgrleader_grp

	.word mus_tcg_matchstartgrleader_1
	.word mus_tcg_matchstartgrleader_2
	.word mus_tcg_matchstartgrleader_3
	.word mus_tcg_matchstartgrleader_4

	.end
