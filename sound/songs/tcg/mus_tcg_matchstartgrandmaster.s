	.include "MPlayDef.s"

	.equ mus_tcg_matchstartgrandmaster_grp, voicegroup_tcg_gbc
	.equ mus_tcg_matchstartgrandmaster_pri, 0
	.equ mus_tcg_matchstartgrandmaster_rev, reverb_set+50
	.equ mus_tcg_matchstartgrandmaster_mvl, 80
	.equ mus_tcg_matchstartgrandmaster_key, 0
	.equ mus_tcg_matchstartgrandmaster_tbs, 1

	.section .rodata
	.global mus_tcg_matchstartgrandmaster
	.align 2

mus_tcg_matchstartgrandmaster_1:
	.byte KEYSH, mus_tcg_matchstartgrandmaster_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
    .byte VOL, 120
    .byte VOICE, 1
    .byte N02, Cn3
    .byte N02, En3
    .byte N02, Gn3
    .byte N02, Bn3
    .byte N02, Dn3
    .byte N02, Fn3
    .byte N02, An3
    .byte N02, En3
    .byte N02, Gn3
    .byte N02, Bn3
    .byte N02, Cn4
    .byte N02, En4
    .byte N02, Gn4
    .byte N02, Bn4
    .byte N02, Dn4
    .byte N02, Fn4
    .byte N02, An4
    .byte N02, En4
    .byte N02, Gn4
    .byte N02, Bn4
    .byte N02, Cn5
    .byte N02, En5
    .byte N02, Gn5
    .byte N02, Bn5
    .byte N02, Dn5
    .byte N02, Fn5
    .byte N02, An5
    .byte N02, En5
    .byte N02, Gn5
    .byte N02, Bn5
    .byte N02, Cn6
    .byte N02, En6
    .byte N02, Gn6
    .byte N02, Bn6
    .byte VOICE, 3
    .byte N02, Dn3
    .byte N02, Fn3
    .byte N02, An3
    .byte N02, Cn4
    .byte N02, En3
    .byte N02, Gn3
    .byte N02, Bn3
    .byte N02, Fn3
    .byte N02, An3
    .byte N02, Cn4
    .byte N02, Dn4
    .byte N02, Fn4
    .byte N02, An4
    .byte N02, Cn5
    .byte N02, En4
    .byte N02, Gn4
    .byte N02, Bn4
    .byte N02, Fn4
    .byte N02, An4
    .byte N02, Cn5
    .byte N02, Dn5
    .byte N02, Fn5
    .byte N02, An5
    .byte N02, Cn6
    .byte N02, En5
    .byte N02, Gn5
    .byte N02, Bn5
    .byte N02, Fn5
    .byte N02, An5
    .byte N02, Cn6
    .byte N02, Dn6
    .byte N02, Fn6
    .byte N02, An6
    .byte N02, Cn7
    .byte VOICE, 1
    .byte N02, En3
    .byte N02, Gn3
    .byte N02, Bn3
    .byte N02, Dn4
    .byte N02, Fn3
    .byte N02, An3
    .byte N02, Cn4
    .byte N02, Gn3
    .byte N02, Bn3
    .byte N02, Dn4
    .byte N02, En4
    .byte N02, Gn4
    .byte N02, Bn4
    .byte N02, Dn5
    .byte N02, Fn4
    .byte N02, An4
    .byte N02, Cn5
    .byte N02, Gn4
    .byte N02, Bn4
    .byte N02, Dn5
    .byte N02, En5
    .byte N02, Gn5
    .byte N02, Bn5
    .byte N02, Dn6
    .byte N02, Fn5
    .byte N02, An5
    .byte N02, Cn6
    .byte N02, Gn5
    .byte N02, Bn5
    .byte N02, Dn6
    .byte N02, En6
    .byte N02, Gn6
    .byte N02, Bn6
    .byte N02, Dn7
    .byte VOL, 48
    .byte N02, Fn5
    .byte N02, An5
    .byte N02, Cn6
    .byte VOL, 16
    .byte N02, Gn6
    .byte N02, Bn6
    .byte N02, Dn7
    .byte FINE

mus_tcg_matchstartgrandmaster_2:
	.byte KEYSH, mus_tcg_matchstartgrandmaster_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
    .byte W05
    .byte VOL, 48
    .byte VOICE, 5
    .byte N02, Cn3
    .byte N02, En3
    .byte N02, Gn3
    .byte N02, Bn3
    .byte N02, Dn3
    .byte N02, Fn3
    .byte N02, An3
    .byte N02, En3
    .byte N02, Gn3
    .byte N02, Bn3
    .byte N02, Cn4
    .byte N02, En4
    .byte N02, Gn4
    .byte N02, Bn4
    .byte N02, Dn4
    .byte N02, Fn4
    .byte N02, An4
    .byte N02, En4
    .byte N02, Gn4
    .byte N02, Bn4
    .byte N02, Cn5
    .byte N02, En5
    .byte N02, Gn5
    .byte N02, Bn5
    .byte N02, Dn5
    .byte N02, Fn5
    .byte N02, An5
    .byte N02, En5
    .byte N02, Gn5
    .byte N02, Bn5
    .byte N02, Cn6
    .byte N02, En6
    .byte N02, Gn6
    .byte N02, Bn6
    .byte VOICE, 7
    .byte N02, Dn3
    .byte N02, Fn3
    .byte N02, An3
    .byte N02, Cn4
    .byte N02, En3
    .byte N02, Gn3
    .byte N02, Bn3
    .byte N02, Fn3
    .byte N02, An3
    .byte N02, Cn4
    .byte N02, Dn4
    .byte N02, Fn4
    .byte N02, An4
    .byte N02, Cn5
    .byte N02, En4
    .byte N02, Gn4
    .byte N02, Bn4
    .byte N02, Fn4
    .byte N02, An4
    .byte N02, Cn5
    .byte N02, Dn5
    .byte N02, Fn5
    .byte N02, An5
    .byte N02, Cn6
    .byte N02, En5
    .byte N02, Gn5
    .byte N02, Bn5
    .byte N02, Fn5
    .byte N02, An5
    .byte N02, Cn6
    .byte N02, Dn6
    .byte N02, Fn6
    .byte N02, An6
    .byte N02, Cn7
    .byte VOICE, 5
    .byte N02, En3
    .byte N02, Gn3
    .byte N02, Bn3
    .byte N02, Dn4
    .byte N02, Fn3
    .byte N02, An3
    .byte N02, Cn4
    .byte N02, Gn3
    .byte N02, Bn3
    .byte N02, Dn4
    .byte N02, En4
    .byte N02, Gn4
    .byte N02, Bn4
    .byte N02, Dn5
    .byte N02, Fn4
    .byte N02, An4
    .byte N02, Cn5
    .byte N02, Gn4
    .byte N02, Bn4
    .byte N02, Dn5
    .byte N02, En5
    .byte N02, Gn5
    .byte N02, Bn5
    .byte N02, Dn6
    .byte N02, Fn5
    .byte N02, An5
    .byte N02, Cn6
    .byte N02, Gn5
    .byte N02, Bn5
    .byte N02, Dn6
    .byte N02, En6
    .byte N02, Gn6
    .byte N02, Bn6
    .byte N02, Dn7
    .byte VOL, 16
    .byte N02, Fn5
    .byte N02, An5
    .byte N02, Cn6
    .byte FINE

mus_tcg_matchstartgrandmaster_3:
	.byte KEYSH, mus_tcg_matchstartgrandmaster_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte FINE

mus_tcg_matchstartgrandmaster_4:
	.byte KEYSH, mus_tcg_matchstartgrandmaster_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
    .byte FINE

@******************************************************@
	.align 2

mus_tcg_matchstartgrandmaster:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_matchstartgrandmaster_pri	@ Priority
	.byte mus_tcg_matchstartgrandmaster_rev	@ Reverb

	.word mus_tcg_matchstartgrandmaster_grp

	.word mus_tcg_matchstartgrandmaster_1
	.word mus_tcg_matchstartgrandmaster_2
	.word mus_tcg_matchstartgrandmaster_3
	.word mus_tcg_matchstartgrandmaster_4

	.end
