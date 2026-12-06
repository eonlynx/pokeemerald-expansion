	.include "MPlayDef.s"

	.equ mus_tcg_credits_grp, voicegroup_tcg_gbc
	.equ mus_tcg_credits_pri, 0
	.equ mus_tcg_credits_rev, reverb_set+50
	.equ mus_tcg_credits_mvl, 80
	.equ mus_tcg_credits_key, 0
	.equ mus_tcg_credits_tbs, 1

	.section .rodata
	.global mus_tcg_credits
	.align 2

mus_tcg_credits_1:
	.byte KEYSH, mus_tcg_credits_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
    .byte VOICE, 2
    .byte VOL, 96
    .byte W16
    .byte N15, Dn3
    .byte N16, An3
    .byte N96, Bn3
    .byte N96, Bn3
    .byte N09, Bn3
    .byte W16
    .byte N15, En3
    .byte N16, Gn3
    .byte N96, Cn4
    .byte N96, Cn4
    .byte N09, Cn4
    .byte W16
    .byte N15, Dn3
    .byte N16, An3
    .byte N96, Bn3
    .byte N96, Bn3
    .byte N09, Bn3
    .byte W16
    .byte N15, En3
    .byte N16, Gn3
    .byte N96, Cn4
    .byte N96, Cn4
    .byte N09, Cn4
    .byte VOL, 96
    .byte N30, Gn2
    .byte N01, Gn2
    .byte N30, Gn3
    .byte N01, Gn3
    .byte N30, Gn3
    .byte N01, Gn3
    .byte N30, Bn4
    .byte N01, Bn4
    .byte N30, Dn2
    .byte N01, Dn2
    .byte N30, Dn3
    .byte N01, Dn3
    .byte N30, Fn3
    .byte N01, Fn3
    .byte N30, Cn4
    .byte N01, Cn4
    .byte N30, Gn2
    .byte N01, Gn2
    .byte N30, Gn3
    .byte N01, Gn3
    .byte N30, Bn3
    .byte N01, Bn3
    .byte N30, Bn4
    .byte N01, Bn4
    .byte N30, Dn2
    .byte N01, Dn2
    .byte N30, Dn3
    .byte N01, Dn3
    .byte N30, Fn3
    .byte N01, Fn3
    .byte N30, Cn4
    .byte N01, Cn4
    .byte N30, Gn2
    .byte N01, Gn2
    .byte N30, Gn3
    .byte N01, Gn3
    .byte N30, Gn3
    .byte N01, Gn3
    .byte N30, Bn4
    .byte N01, Bn4
    .byte N30, Dn2
    .byte N01, Dn2
    .byte N30, Dn3
    .byte N01, Dn3
    .byte N30, Fn3
    .byte N01, Fn3
    .byte N30, Cn4
    .byte N01, Cn4
    .byte N30, Gn2
    .byte N01, Gn2
    .byte N30, Gn3
    .byte N01, Gn3
    .byte N30, Bn3
    .byte N01, Bn3
    .byte N30, Bn4
    .byte N01, Bn4
    .byte N30, Gn2
    .byte N01, Gn2
    .byte N30, Fn3
    .byte N01, Fn3
    .byte N30, Bn3
    .byte N01, Bn3
    .byte N30, Dn4
    .byte N01, Dn4
    .byte N30, Cn3
    .byte N01, Cn3
    .byte N30, Dn4
    .byte N01, Dn4
    .byte N30, Gn4
    .byte N01, Gn4
    .byte N30, Cn5
    .byte N01, Cn5
    .byte N30, Cn2
    .byte N01, Cn2
    .byte N30, Dn3
    .byte N01, Dn3
    .byte N30, Gn3
    .byte N01, Gn3
    .byte N30, Cn4
    .byte N01, Cn4
    .byte N30, Bn2
    .byte N01, Bn2
    .byte N30, An3
    .byte N01, An3
    .byte N30, Dn4
    .byte N01, Dn4
    .byte N30, Dn5
    .byte N01, Dn5
    .byte N30, En2
    .byte N01, En2
    .byte N30, Fs3
    .byte N01, Fs3
    .byte N30, Dn4
    .byte N01, Dn4
    .byte N30, Fs4
    .byte N01, Fs4
    .byte N30, An2
    .byte N01, An2
    .byte N30, Bn3
    .byte N01, Bn3
    .byte N30, Gn4
    .byte N01, Gn4
    .byte N30, Bn3
    .byte N01, Bn3
    .byte N30, An2
    .byte N01, An2
    .byte N30, Bn3
    .byte N01, Bn3
    .byte N30, Gn4
    .byte N01, Gn4
    .byte N30, Bn3
    .byte N01, Bn3
    .byte N30, Cn3
    .byte N01, Cn3
    .byte N30, Ds4
    .byte N01, Ds4
    .byte N30, Dn5
    .byte N01, Dn5
    .byte N30, Dn4
    .byte N01, Dn4
    .byte N30, Dn3
    .byte N01, Dn3
    .byte N30, En4
    .byte N01, En4
    .byte N16, Fs4
    .byte N15, Dn4
    .byte N16, Cn4
    .byte N15, An3
    .byte N16, Gn2
    .byte N15, Dn3
    .byte N16, Gn3
    .byte N15, Dn3
    .byte N16, Gn3
    .byte N15, An4
    .byte N16, Bn4
    .byte N15, Dn5
    .byte N16, Dn2
    .byte N15, An2
    .byte N16, Dn3
    .byte N15, En3
    .byte N16, Fn3
    .byte N15, Bn3
    .byte N16, Cn4
    .byte N15, Gn4
    .byte N16, Gn2
    .byte N15, Dn3
    .byte N16, Gn3
    .byte N15, An3
    .byte N16, Bn3
    .byte N15, An4
    .byte N16, Bn4
    .byte W15
    .byte N16, Dn2
    .byte N15, An2
    .byte N16, Dn3
    .byte N15, En3
    .byte N16, Fn3
    .byte N15, Bn3
    .byte N16, Cn4
    .byte W15
    .byte N16, Gn2
    .byte N15, Dn3
    .byte N16, Gn3
    .byte N15, Dn3
    .byte N16, Gn3
    .byte N15, An4
    .byte N16, Bn4
    .byte N15, Dn5
    .byte N16, Dn2
    .byte N15, An2
    .byte N16, Dn3
    .byte N15, En3
    .byte N16, Fn3
    .byte N15, Bn3
    .byte N16, Cn4
    .byte N15, Gn4
    .byte N16, Gn2
    .byte N15, Dn3
    .byte N16, Gn3
    .byte N15, An3
    .byte N16, Bn3
    .byte N15, An4
    .byte N16, Bn4
    .byte N15, Dn5
    .byte W16
    .byte N15, Dn3
    .byte N16, Fn3
    .byte N15, An3
    .byte N16, Bn3
    .byte N15, Fn4
    .byte N16, Dn4
    .byte N15, Ds4
    .byte N16, Cn3
    .byte N15, Gn3
    .byte N16, Dn4
    .byte N15, En4
    .byte N16, Gn4
    .byte N15, Dn5
    .byte N16, Cn5
    .byte N15, Gn4
    .byte W16
    .byte N15, Gn3
    .byte N16, Dn4
    .byte N15, Ds4
    .byte N16, Gn4
    .byte N15, Dn5
    .byte N16, Cn5
    .byte N15, Cn4
    .byte W16
    .byte N15, Fs3
    .byte N16, An3
    .byte N15, Cs4
    .byte N16, Dn4
    .byte N15, An4
    .byte N16, Dn5
    .byte N15, Fs5
    .byte W16
    .byte N15, Bn2
    .byte N16, Fs3
    .byte N15, Gn3
    .byte N16, Dn4
    .byte N15, Bn3
    .byte N16, Fs4
    .byte N15, Gn4
    .byte W16
    .byte N15, En3
    .byte N16, Cn4
    .byte N15, Bn3
    .byte N16, Cn4
    .byte N15, Gn4
    .byte N16, Cn4
    .byte N15, Bn3
    .byte W16
    .byte N15, An3
    .byte N16, Cn4
    .byte N15, Gn4
    .byte N16, Fs4
    .byte N15, Dn4
    .byte N16, Cn4
    .byte N15, Dn4
    .byte W16
    .byte N15, An3
    .byte N16, Cn4
    .byte N15, Bn3
    .byte N16, Cn4
    .byte N15, Gn4
    .byte N16, An3
    .byte N11, Cn4
    .byte VOL, 96
    .byte N68, Dn4
    .byte N01, Dn4
    .byte N60, Gn4
    .byte N09, Cn4
    .byte N08, Cn4
    .byte N08, En4
    .byte N08, Cn4
    .byte N09, Gn4
    .byte N08, En4
    .byte N08, En4
    .byte N08, Gn4
    .byte N09, Bn4
    .byte N08, En4
    .byte N08, En4
    .byte N08, Bn4
    .byte N09, Gn4
    .byte N08, En4
    .byte N08, En4
    .byte N08, Gn4
    .byte N09, Cn4
    .byte N08, En4
    .byte N08, Ds4
    .byte N08, Cn4
    .byte N09, An4
    .byte N08, Ds4
    .byte N08, Fs4
    .byte N08, An4
    .byte N09, Cn5
    .byte N08, Fs4
    .byte N08, An4
    .byte N08, Cn5
    .byte N09, Fs4
    .byte N08, An4
    .byte N08, An4
    .byte N08, Fs4
    .byte N09, Dn4
    .byte N08, An4
    .byte N08, Fs4
    .byte N08, Dn4
    .byte N09, An4
    .byte N08, Fs4
    .byte N08, Fs4
    .byte N08, An4
    .byte N09, Dn5
    .byte N08, Fs4
    .byte N08, Fs4
    .byte N08, Dn5
    .byte N09, An4
    .byte N08, Fs4
    .byte N08, Fs4
    .byte N08, An4
    .byte N09, Bn3
    .byte N08, Fs4
    .byte N08, En4
    .byte N08, Bn3
    .byte N09, Gn4
    .byte N08, En4
    .byte N08, En4
    .byte N08, Gn4
    .byte N09, Bn4
    .byte N08, En4
    .byte N08, Gn4
    .byte N08, Bn4
    .byte N09, Dn5
    .byte N08, Gn4
    .byte N08, Gn4
    .byte N08, Dn5
    .byte N09, Cn4
    .byte N08, Gn4
    .byte N08, En4
    .byte N08, Cn4
    .byte N09, Gn4
    .byte N08, En4
    .byte N08, En4
    .byte N08, Gn4
    .byte N09, Bn4
    .byte N08, En4
    .byte N08, En4
    .byte N08, Bn4
    .byte N09, Gn4
    .byte N08, En4
    .byte N08, En4
    .byte N08, Gn4
    .byte N09, Cn4
    .byte N08, Gn4
    .byte N08, En4
    .byte N08, Cn4
    .byte N09, Gn4
    .byte N08, En4
    .byte N08, En4
    .byte N08, Gn4
    .byte N09, Bn4
    .byte N08, En4
    .byte N08, En4
    .byte N08, Bn4
    .byte N09, Gn4
    .byte N08, En4
    .byte N08, En4
    .byte N08, Gn4
    .byte N09, Cn4
    .byte N08, En4
    .byte N08, Dn4
    .byte N08, Cn4
    .byte N09, Gn4
    .byte N08, Dn4
    .byte N08, Cn5
    .byte N08, Gn4
    .byte N09, Dn5
    .byte N08, Cn5
    .byte N08, Gn5
    .byte N08, Dn5
    .byte N09, Dn5
    .byte N08, Gn5
    .byte N08, Cn5
    .byte N08, Dn5
    .byte N09, Bn4
    .byte N08, Cn5
    .byte N08, Gn4
    .byte N08, Bn4
    .byte N09, Dn4
    .byte N08, Gn4
    .byte N08, Cn4
    .byte N08, Dn4
    .byte N09, Bn3
    .byte N08, Cn4
    .byte N08, Dn4
    .byte N08, Bn3
    .byte N09, Gn4
    .byte N08, Dn4
    .byte N08, Bn4
    .byte N08, Gn4
    .byte N09, Cn4
    .byte N08, Bn4
    .byte N08, En4
    .byte N08, Cn4
    .byte N09, Gn4
    .byte N08, En4
    .byte N08, En4
    .byte N08, Gn4
    .byte N09, Bn4
    .byte N08, En4
    .byte N08, En4
    .byte N08, Bn4
    .byte N09, Gn4
    .byte N08, En4
    .byte N08, En4
    .byte N08, Gn4
    .byte N09, Cn4
    .byte N08, En4
    .byte N08, Ds4
    .byte N08, Cn4
    .byte N09, An4
    .byte N08, Ds4
    .byte N08, Ds4
    .byte N08, An4
    .byte N09, Cn5
    .byte N08, Ds4
    .byte N08, Ds4
    .byte N08, Cn5
    .byte N09, Ds5
    .byte N08, Ds4
    .byte N08, An4
    .byte N08, Ds5
    .byte N09, Dn4
    .byte N08, An4
    .byte N08, Fs4
    .byte N08, Dn4
    .byte N09, An4
    .byte N08, Fs4
    .byte N08, Fs4
    .byte N08, An4
    .byte N09, Dn5
    .byte N08, Fs4
    .byte N08, Fs4
    .byte N08, Dn5
    .byte N09, An4
    .byte N08, Fs4
    .byte N08, Fs4
    .byte N08, An4
    .byte N09, As3
    .byte N08, Fs4
    .byte N08, Cs4
    .byte N08, As3
    .byte N09, En4
    .byte N08, Cs4
    .byte N08, Cs4
    .byte N08, En4
    .byte N09, Gn4
    .byte N08, Cs4
    .byte N08, En4
    .byte N08, Gn4
    .byte N09, As4
    .byte N08, En4
    .byte N08, Gn4
    .byte N08, As4
    .byte N09, Gn3
    .byte N08, Gn4
    .byte N08, Cn4
    .byte N08, Gn3
    .byte N09, Dn4
    .byte N08, Cn4
    .byte N08, Cn4
    .byte N08, Dn4
    .byte N09, Gn4
    .byte N08, Cn4
    .byte N08, Cn4
    .byte N08, Gn4
    .byte N09, Dn4
    .byte N08, Cn4
    .byte N08, Cn4
    .byte N08, Dn4
    .byte N09, Gn4
    .byte N08, Cn4
    .byte N08, Cn5
    .byte N08, Gn4
    .byte N09, Dn5
    .byte N08, Cn5
    .byte N08, Cn5
    .byte N08, Dn5
    .byte N09, Gn5
    .byte N08, Cn5
    .byte N08, Cn5
    .byte N08, Gn5
    .byte N09, Dn5
    .byte N08, Cn5
    .byte N08, Cn5
    .byte N08, Dn5
    .byte N09, Gn3
    .byte N08, Cn5
    .byte N08, Cn4
    .byte N08, Gn3
    .byte N09, Dn4
    .byte N08, Cn4
    .byte N08, Gn4
    .byte N08, Dn4
    .byte N09, Cn5
    .byte N08, Gn4
    .byte N08, Dn5
    .byte N08, Cn5
    .byte N09, Gn5
    .byte N08, Dn5
    .byte N08, Dn5
    .byte N08, Gn5
    .byte N09, Fs5
    .byte N08, Dn5
    .byte N08, Dn5
    .byte N08, Fs5
    .byte N09, Cn5
    .byte N08, Dn5
    .byte N08, An4
    .byte N08, Cn5
    .byte N09, Fs4
    .byte N08, An4
    .byte N08, Dn4
    .byte N08, Fs4
    .byte N05, Dn3
    .byte N05, En3
    .byte N05, Fs3
    .byte N04, Gn3
    .byte N05, An3
    .byte N04, Bn3
    .byte N05, Cn4
    .byte N13, Dn4
    .byte N08, Dn4
    .byte N08, Dn4
    .byte W08
    .byte N09, Gn4
    .byte N08, Dn4
    .byte N08, Dn4
    .byte N08, Gn4
    .byte N09, An4
    .byte N08, Dn4
    .byte N08, Dn4
    .byte N08, An4
    .byte N09, Bn4
    .byte N08, Dn4
    .byte N08, Dn4
    .byte N08, Bn4
    .byte W09
    .byte N08, Dn4
    .byte N08, Dn4
    .byte W08
    .byte N09, Fs4
    .byte N08, Dn4
    .byte N08, Dn4
    .byte N08, Fs4
    .byte N09, An4
    .byte N08, Dn4
    .byte N08, Dn4
    .byte N08, An4
    .byte N09, Dn5
    .byte N08, Dn4
    .byte N08, Dn4
    .byte N08, Dn5
    .byte W09
    .byte N08, Dn4
    .byte N08, Dn4
    .byte W08
    .byte N09, Fn4
    .byte N08, Dn4
    .byte N08, Dn4
    .byte N08, Fn4
    .byte N09, An4
    .byte N08, Dn4
    .byte N08, Dn4
    .byte N08, An4
    .byte N09, Dn5
    .byte N08, Dn4
    .byte N08, Dn4
    .byte N08, Dn5
    .byte W09
    .byte N08, Dn4
    .byte N08, Dn4
    .byte W08
    .byte N09, Fn4
    .byte N08, Dn4
    .byte N08, Dn4
    .byte N08, Fn4
    .byte N09, An4
    .byte N08, Dn4
    .byte N08, Dn4
    .byte N08, An4
    .byte N09, Bn4
    .byte N08, Dn4
    .byte N08, Dn4
    .byte N08, Bn4
    .byte W09
    .byte N08, Dn4
    .byte N08, En4
    .byte W08
    .byte N09, Gn4
    .byte N08, En4
    .byte N08, En4
    .byte N08, Gn4
    .byte N09, An4
    .byte N08, En4
    .byte N08, En4
    .byte N08, An4
    .byte N09, Bn4
    .byte N08, En4
    .byte N08, En4
    .byte N08, Bn4
    .byte W09
    .byte N08, En4
    .byte N08, Dn4
    .byte W08
    .byte N09, Gn4
    .byte N08, Dn4
    .byte N08, Dn4
    .byte N08, Gn4
    .byte N09, An4
    .byte N08, Dn4
    .byte N08, Dn4
    .byte N08, An4
    .byte N09, Bn4
    .byte N08, Dn4
    .byte N08, Dn4
    .byte N08, Bn4
    .byte W09
    .byte N08, Dn4
    .byte N08, En4
    .byte W08
    .byte N09, Gn4
    .byte N08, En4
    .byte N08, En5
    .byte N08, Gn4
    .byte N09, En4
    .byte N08, En5
    .byte N08, Gn5
    .byte N08, En4
    .byte N09, En4
    .byte N08, Gn5
    .byte N04, Fn5
    .byte N21, Fs5
    .byte N08, Fs5
    .byte N08, En5
    .byte N08, Fs5
    .byte N09, Dn5
    .byte N08, En5
    .byte N08, Cn5
    .byte N08, Dn5
    .byte N09, Bn4
    .byte N08, Cn5
    .byte N08, An4
    .byte N08, Bn4
    .byte N09, Gn4
    .byte N08, An4
    .byte N08, An4
    .byte N08, Gn4
    .byte W09
    .byte N08, An4
    .byte N08, Dn4
    .byte W08
    .byte N09, Gn4
    .byte N08, Dn4
    .byte N08, Dn4
    .byte N08, Gn4
    .byte N09, An4
    .byte N08, Dn4
    .byte N08, Dn4
    .byte N08, An4
    .byte N09, Bn4
    .byte N08, Dn4
    .byte N08, Dn4
    .byte N08, Bn4
    .byte W09
    .byte N08, Dn4
    .byte N08, Dn4
    .byte W08
    .byte N09, Fs4
    .byte N08, Dn4
    .byte N08, Dn4
    .byte N08, Fs4
    .byte N09, An4
    .byte N08, Dn4
    .byte N08, Dn4
    .byte N08, An4
    .byte N09, Dn5
    .byte N08, Dn4
    .byte N08, Dn4
    .byte N08, Dn5
    .byte W09
    .byte N08, Dn4
    .byte N08, Dn4
    .byte W08
    .byte N09, Fn4
    .byte N08, Dn4
    .byte N08, Dn5
    .byte N08, Fn4
    .byte N09, Dn4
    .byte N08, Dn5
    .byte N08, Fn5
    .byte N08, Dn4
    .byte N09, Dn4
    .byte N08, Fn5
    .byte N04, Ds5
    .byte N21, En5
    .byte N08, En5
    .byte N08, Dn5
    .byte N08, En5
    .byte N09, Cn5
    .byte N08, Dn5
    .byte N08, Bn4
    .byte N08, Cn5
    .byte N09, An4
    .byte N08, Bn4
    .byte N08, Gs4
    .byte N08, An4
    .byte N09, An4
    .byte N08, Gs4
    .byte N08, Bn4
    .byte N08, An4
    .byte W09
    .byte N08, Bn4
    .byte N08, En4
    .byte W08
    .byte N09, Gn4
    .byte N08, En4
    .byte N08, En4
    .byte N08, Gn4
    .byte N09, Cn5
    .byte N08, En4
    .byte N08, En4
    .byte N08, Cn5
    .byte N09, En5
    .byte N08, En4
    .byte N08, En4
    .byte N08, En5
    .byte W09
    .byte N08, En4
    .byte N08, Ds4
    .byte W08
    .byte N09, An4
    .byte N08, Ds4
    .byte N08, Ds4
    .byte N08, An4
    .byte N09, Cn5
    .byte N08, Ds4
    .byte N08, Ds4
    .byte N08, Cn5
    .byte N09, Ds5
    .byte N08, Ds4
    .byte N08, Ds4
    .byte N08, Ds5
    .byte W09
    .byte N08, Ds4
    .byte N08, An4
    .byte W08
    .byte N09, Cn5
    .byte N08, An4
    .byte N08, An4
    .byte N08, Cn5
    .byte N09, Ds5
    .byte N08, An4
    .byte N08, Cn5
    .byte N08, Ds5
    .byte N09, Gn5
    .byte N08, Cn5
    .byte N08, Cn5
    .byte N05, Fs5
    .byte N04, Gn5
    .byte N09, Fs5
    .byte N08, Fs5
    .byte N08, En5
    .byte N08, Fs5
    .byte N09, Dn5
    .byte N08, En5
    .byte N08, Cn5
    .byte N08, Dn5
    .byte N09, Bn4
    .byte N08, Cn5
    .byte N08, An4
    .byte N08, Bn4
    .byte N09, Gn4
    .byte N08, An4
    .byte N08, Fs4
    .byte N08, Gn4
    .byte W16
    .byte N15, Dn3
    .byte N16, Gn3
    .byte N15, Bn3
    .byte N16, Dn4
    .byte N15, Gn3
    .byte N16, Bn3
    .byte N08, Fn3
    .byte N96, Fn4
    .byte N05, Fn4
    .byte W16
    .byte W15
    .byte W16
    .byte N15, Dn3
    .byte N16, Gn3
    .byte N15, Bn3
    .byte N16, Dn4
    .byte N15, Gn3
    .byte N16, Bn3
    .byte N08, Fn3
    .byte N96, Fn4
    .byte N05, Fn4
    .byte W16
    .byte W15
    .byte W16
    .byte N15, Dn3
    .byte N16, Gn3
    .byte N15, Bn3
    .byte N16, Dn4
    .byte N15, Gn3
    .byte N16, Bn3
    .byte N08, Fn3
    .byte N96, Fn4
    .byte N05, Fn4
    .byte W16
    .byte W15
    .byte W16
    .byte N15, Dn3
    .byte N16, Gn3
    .byte N15, Bn3
    .byte N16, Dn4
    .byte N15, Gn3
    .byte N16, Bn3
    .byte N08, Fn3
    .byte N96, Fn4
    .byte N05, Fn4
    .byte W16
    .byte W15
    .byte N16, Gn2
    .byte N15, Dn3
    .byte N16, Gn3
    .byte N15, Dn3
    .byte N16, Gn3
    .byte N15, An4
    .byte N16, Bn4
    .byte N15, Dn5
    .byte N16, Dn2
    .byte N15, An2
    .byte N16, Dn3
    .byte N15, En3
    .byte N16, Fn3
    .byte N15, Bn3
    .byte N16, Cn4
    .byte N15, Gn4
    .byte N16, Gn2
    .byte N15, Dn3
    .byte N16, Gn3
    .byte N15, An3
    .byte N16, Bn3
    .byte N15, An4
    .byte N16, Bn4
    .byte N04, Bn4
    .byte N42, Cn5
    .byte N01, Cn5
    .byte N16, An4
    .byte N15, Fn4
    .byte W16
    .byte N15, Cn5
    .byte W16
    .byte N15, Bn4
    .byte N16, Gn2
    .byte N15, Dn3
    .byte N16, Gn3
    .byte N15, Dn3
    .byte N16, Gn3
    .byte N15, An4
    .byte N16, Bn4
    .byte N15, Dn5
    .byte N16, Dn2
    .byte N15, An2
    .byte N16, Dn3
    .byte N15, En3
    .byte N16, Fn3
    .byte N15, Bn3
    .byte N16, Cn4
    .byte N15, Gn4
    .byte N16, Gn2
    .byte N15, Dn3
    .byte N16, Gn3
    .byte N15, An3
    .byte N16, Bn3
    .byte N15, An4
    .byte N16, Bn4
    .byte N15, Dn5
    .byte W16
    .byte N15, Dn3
    .byte N16, Fn3
    .byte N15, An3
    .byte N16, Bn3
    .byte N15, Fn4
    .byte N16, Dn4
    .byte N15, Ds4
    .byte N16, Cn3
    .byte N15, Gn3
    .byte N16, Dn4
    .byte N15, En4
    .byte N16, Gn4
    .byte N15, Dn5
    .byte N16, Cn5
    .byte N15, Gn4
    .byte W16
    .byte N15, Gn3
    .byte N16, Dn4
    .byte N15, Ds4
    .byte N16, Gn4
    .byte N15, Dn5
    .byte N16, Cn5
    .byte N15, Cn4
    .byte W16
    .byte N15, Fs3
    .byte N16, An3
    .byte N15, Fs5
    .byte N16, Dn4
    .byte N15, En5
    .byte N16, Dn4
    .byte N30, Bn4
    .byte N01, Bn4
    .byte N15, Bn2
    .byte N16, Fs3
    .byte N15, Gn3
    .byte N16, Dn4
    .byte N15, Bn3
    .byte N16, Fs4
    .byte N15, Gn4
    .byte W16
    .byte N15, En3
    .byte N16, Cn4
    .byte N15, Bn3
    .byte N16, Cn4
    .byte N15, Gn4
    .byte N16, Cn4
    .byte N15, Bn3
    .byte W16
    .byte N15, An3
    .byte N16, Cn4
    .byte N15, Gn4
    .byte N16, Fs4
    .byte N15, Dn4
    .byte N16, Cn4
    .byte N15, Dn4
    .byte W16
    .byte N08, Cn4
    .byte W08
    .byte N09, Ds4
    .byte N08, Cn4
    .byte N08, Cn4
    .byte N08, Ds4
    .byte N09, Gn4
    .byte N08, Cn4
    .byte N08, Ds4
    .byte N08, Gn4
    .byte N09, As4
    .byte N08, Ds4
    .byte N08, Ds4
    .byte N08, As4
    .byte W09
    .byte N08, Ds4
    .byte N08, Cn4
    .byte W08
    .byte N09, Ds4
    .byte N08, Cn4
    .byte N08, Cn4
    .byte N08, Ds4
    .byte N09, Gn4
    .byte N08, Cn4
    .byte N08, Ds4
    .byte N08, Gn4
    .byte N09, As4
    .byte N08, Ds4
    .byte N08, Ds4
    .byte N08, As4
    .byte W09
    .byte N08, Ds4
    .byte N08, Fn4
    .byte W08
    .byte N09, Gs4
    .byte N08, Fn4
    .byte N08, Fn4
    .byte N08, Gs4
    .byte N09, Cn5
    .byte N08, Fn4
    .byte N08, Gs4
    .byte N08, Cn5
    .byte N09, Ds5
    .byte N08, Gs4
    .byte N08, Gs4
    .byte N08, Ds5
    .byte W09
    .byte N08, Gs4
    .byte N08, Fn4
    .byte W08
    .byte N09, Gs4
    .byte N08, Fn4
    .byte N08, Fn4
    .byte N08, Gs4
    .byte N09, Cn5
    .byte N08, Fn4
    .byte N08, Gs4
    .byte N08, Cn5
    .byte N09, Ds5
    .byte N08, Gs4
    .byte N08, Gs4
    .byte N08, Ds5
    .byte W09
    .byte N08, Gs4
    .byte N08, Dn4
    .byte W08
    .byte N09, Fs4
    .byte N08, Dn4
    .byte N08, Dn4
    .byte N08, Fs4
    .byte N09, An4
    .byte N08, Dn4
    .byte N08, Fs4
    .byte N08, An4
    .byte N09, Dn5
    .byte N08, Fs4
    .byte N08, Fs4
    .byte N08, Dn5
    .byte W09
    .byte N08, Fs4
    .byte N08, Dn4
    .byte W08
    .byte N09, Fs4
    .byte N08, Dn4
    .byte N08, Dn4
    .byte N08, Fs4
    .byte N09, An4
    .byte N08, Dn4
    .byte N08, Fs4
    .byte N08, An4
    .byte N09, Dn5
    .byte N08, Fs4
    .byte N08, Fs4
    .byte N08, Dn5
    .byte W09
    .byte N08, Fs4
    .byte N08, En4
    .byte W08
    .byte N09, Gn4
    .byte N08, En4
    .byte N08, En4
    .byte N08, Gn4
    .byte N09, Bn4
    .byte N08, En4
    .byte N08, Gn4
    .byte N08, Bn4
    .byte N09, En5
    .byte N08, Gn4
    .byte N08, Gn4
    .byte N08, En5
    .byte W09
    .byte N08, Gn4
    .byte N08, En4
    .byte W08
    .byte N09, Gn4
    .byte N08, En4
    .byte N08, En4
    .byte N08, Gn4
    .byte N09, Bn4
    .byte N08, En4
    .byte N08, Gn4
    .byte N08, Bn4
    .byte N09, En5
    .byte N08, Gn4
    .byte N08, Gn4
    .byte N08, En5
    .byte N16, Fs5
    .byte N05, Fs4
    .byte N04, Dn4
    .byte N05, Dn4
    .byte N04, Fs4
    .byte N05, An4
    .byte N05, Dn4
    .byte N05, Dn5
    .byte N04, An4
    .byte N15, Dn5
    .byte N05, Dn6
    .byte N05, An5
    .byte N05, An5
    .byte N04, Dn6
    .byte N15, Bn4
    .byte N16, En4
    .byte N05, Bn4
    .byte N04, En4
    .byte N05, En4
    .byte N04, Bn4
    .byte N05, Bn4
    .byte N05, En4
    .byte N05, En5
    .byte N04, Bn4
    .byte N15, Dn5
    .byte N05, En6
    .byte N05, Bn5
    .byte N05, Bn5
    .byte N04, En6
    .byte N15, Gn4
    .byte N05, An4
    .byte N05, En5
    .byte W08
    .byte N08, Gn4
    .byte W08
    .byte N09, Cn5
    .byte N08, Gn4
    .byte N08, Gn4
    .byte N08, Cn5
    .byte N09, Gn5
    .byte N08, Gn4
    .byte N08, Gn4
    .byte N08, Gn5
    .byte N05, Cn4
    .byte N05, Dn4
    .byte N05, En4
    .byte N04, Fn4
    .byte N05, Gn4
    .byte N04, An4
    .byte N05, As4
    .byte N04, Bn4
    .byte N44, Cn5
    .byte N03, Cn5
    .byte N15, Cn5
    .byte N44, An4
    .byte N03, An4
    .byte N15, An4
    .byte W09
    .byte N05, Bn3
    .byte W04
    .byte N05, Dn4
    .byte N04, Bn3
    .byte N05, Bn3
    .byte N04, Dn4
    .byte N05, Gn4
    .byte N05, Bn3
    .byte N05, Bn3
    .byte N04, Gn4
    .byte N05, Dn4
    .byte N04, Bn3
    .byte N05, Gn4
    .byte N04, Dn4
    .byte W05
    .byte N05, Gn4
    .byte N05, Bn3
    .byte W04
    .byte N05, Dn4
    .byte N04, Bn3
    .byte N05, Bn3
    .byte N04, Dn4
    .byte N05, Gn4
    .byte N05, Bn3
    .byte N05, Bn3
    .byte N04, Gn4
    .byte N05, Dn4
    .byte N04, Bn3
    .byte N05, Gn4
    .byte N04, Dn4
    .byte W05
    .byte N05, Gn4
    .byte N05, An3
    .byte W04
    .byte N05, Cn4
    .byte N04, An3
    .byte N05, An3
    .byte N04, Cn4
    .byte N05, Fn4
    .byte N05, An3
    .byte N05, An3
    .byte N04, Fn4
    .byte N05, Cn4
    .byte N04, An3
    .byte N05, Fn4
    .byte N04, Cn4
    .byte W05
    .byte N05, Fn4
    .byte N05, An3
    .byte W04
    .byte N05, Cn4
    .byte N04, An3
    .byte N05, An3
    .byte N04, Cn4
    .byte N05, Fn4
    .byte N05, An3
    .byte N05, An3
    .byte N04, Fn4
    .byte N05, Cn4
    .byte N04, An3
    .byte N05, Fn4
    .byte N04, Cn4
    .byte W05
    .byte N05, Fn4
    .byte N05, Bn3
    .byte W04
    .byte N05, Dn4
    .byte N04, Bn3
    .byte N05, Bn3
    .byte N04, Dn4
    .byte N05, Gn4
    .byte N05, Bn3
    .byte N05, Bn3
    .byte N04, Gn4
    .byte N05, Dn4
    .byte N04, Bn3
    .byte N05, Gn4
    .byte N04, Dn4
    .byte W05
    .byte N05, Gn4
    .byte N05, Bn3
    .byte W04
    .byte N05, Dn4
    .byte N04, Bn3
    .byte N05, Bn3
    .byte N04, Dn4
    .byte N05, Gn4
    .byte N05, Bn3
    .byte N05, Bn3
    .byte N04, Gn4
    .byte N05, Dn4
    .byte N04, Bn3
    .byte N05, Gn4
    .byte N04, Dn4
    .byte W05
    .byte N05, Gn4
    .byte N05, An3
    .byte W04
    .byte N05, Cn4
    .byte N04, An3
    .byte N05, An3
    .byte W04
    .byte N05, Fn4
    .byte N05, An3
    .byte N05, An3
    .byte N04, Fn4
    .byte N05, Cn4
    .byte N04, An3
    .byte N05, Fn4
    .byte N04, Cn4
    .byte W05
    .byte N05, Fn4
    .byte N05, An3
    .byte W04
    .byte N05, Cn4
    .byte N04, An3
    .byte N05, An3
    .byte N04, Cn4
    .byte N05, Fn4
    .byte N05, An3
    .byte N05, An3
    .byte N04, Fn4
    .byte N05, Cn4
    .byte N04, An3
    .byte N05, Fn4
    .byte N04, Cn4
    .byte W05
    .byte N05, Fn4
    .byte N05, Bn3
    .byte W04
    .byte N05, Dn4
    .byte N04, Bn3
    .byte N05, Bn3
    .byte N04, Dn4
    .byte N05, Gn4
    .byte N05, Bn3
    .byte N05, Bn3
    .byte N04, Gn4
    .byte N05, Dn4
    .byte N04, Bn3
    .byte N05, Gn4
    .byte N04, Dn4
    .byte W05
    .byte N05, Gn4
    .byte N05, Bn3
    .byte W04
    .byte N05, Dn4
    .byte N04, Bn3
    .byte N05, Bn3
    .byte N04, Dn4
    .byte N05, Gn4
    .byte N05, Bn3
    .byte N05, Bn3
    .byte N04, Gn4
    .byte N05, Dn4
    .byte N04, Bn3
    .byte N05, Gn4
    .byte N04, Dn4
    .byte W05
    .byte N05, Gn4
    .byte N05, An3
    .byte W04
    .byte N05, Cn4
    .byte N04, An3
    .byte N05, An3
    .byte N04, Cn4
    .byte N05, Fn4
    .byte N05, An3
    .byte N05, An3
    .byte N04, Fn4
    .byte N05, Cn4
    .byte N04, An3
    .byte N05, Fn4
    .byte N04, Cn4
    .byte W05
    .byte N05, Fn4
    .byte N05, An3
    .byte W04
    .byte N05, Cn4
    .byte N04, An3
    .byte N05, An3
    .byte N04, Cn4
    .byte N05, Fn4
    .byte N05, An3
    .byte N05, An3
    .byte N04, Fn4
    .byte N05, Cn4
    .byte N04, An3
    .byte N05, Fn4
    .byte N04, Cn4
    .byte N05, Bn3
    .byte N05, Fn4
    .byte N05, Gn3
    .byte N04, Bn3
    .byte N05, Dn4
    .byte N04, Gn3
    .byte N05, Bn3
    .byte N04, Dn4
    .byte N05, Gn4
    .byte N05, Bn3
    .byte N05, Dn4
    .byte N04, Gn4
    .byte N05, Bn4
    .byte N04, Dn4
    .byte N05, Gn4
    .byte N04, Bn4
    .byte N05, Dn5
    .byte N05, Gn4
    .byte N05, Bn4
    .byte N04, Dn5
    .byte N05, Gn5
    .byte N04, Bn4
    .byte N05, Dn5
    .byte N04, Gn5
    .byte N05, An3
    .byte N05, Bn3
    .byte N05, Dn4
    .byte N04, Gn4
    .byte N05, Bn4
    .byte N04, Dn5
    .byte N05, Gn5
    .byte N04, An5
    .byte N96, Gn6
    .byte N28, Gn6
    .byte N30, Gn6
    .byte FINE

mus_tcg_credits_2:
	.byte KEYSH, mus_tcg_credits_key+0
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
    .byte VOICE, 6
    .byte VOL, 120
    .byte N96, Gn2
    .byte N96, Gn2
    .byte N56, Gn2
    .byte N96, Gn2
    .byte N96, Gn2
    .byte N56, Gn2
    .byte N96, Gn2
    .byte N96, Gn2
    .byte N56, Gn2
    .byte N96, Gn2
    .byte N96, Gn2
    .byte N56, Gn2
    .byte VOL, 96
    .byte W16
    .byte N30, Dn3
    .byte N01, Dn3
    .byte N30, Dn3
    .byte N01, Dn3
    .byte N30, An4
    .byte N01, An4
    .byte N30, Dn5
    .byte N01, Dn5
    .byte N30, An2
    .byte N01, An2
    .byte N30, En3
    .byte N01, En3
    .byte N30, Bn3
    .byte N01, Bn3
    .byte N30, Gn4
    .byte N01, Gn4
    .byte N30, Dn3
    .byte N01, Dn3
    .byte N30, An3
    .byte N01, An3
    .byte N30, An4
    .byte N01, An4
    .byte N30, Dn5
    .byte N01, Dn5
    .byte N30, An2
    .byte N01, An2
    .byte N30, En3
    .byte N01, En3
    .byte N30, Bn3
    .byte N01, Bn3
    .byte N30, Gn4
    .byte N01, Gn4
    .byte N30, Dn3
    .byte N01, Dn3
    .byte N30, Dn3
    .byte N01, Dn3
    .byte N30, An4
    .byte N01, An4
    .byte N30, Dn5
    .byte N01, Dn5
    .byte N30, An2
    .byte N01, An2
    .byte N30, En3
    .byte N01, En3
    .byte N30, Bn3
    .byte N01, Bn3
    .byte N30, Gn4
    .byte N01, Gn4
    .byte N30, Dn3
    .byte N01, Dn3
    .byte N30, An3
    .byte N01, An3
    .byte N30, An4
    .byte N01, An4
    .byte N30, Dn5
    .byte N01, Dn5
    .byte N30, Dn3
    .byte N01, Dn3
    .byte N30, An3
    .byte N01, An3
    .byte N30, Fn4
    .byte N01, Fn4
    .byte N30, Ds4
    .byte N01, Ds4
    .byte N30, Gn3
    .byte N01, Gn3
    .byte N30, En4
    .byte N01, En4
    .byte N30, Dn5
    .byte N01, Dn5
    .byte N30, Gn4
    .byte N01, Gn4
    .byte N30, Gn2
    .byte N01, Gn2
    .byte N30, Ds3
    .byte N01, Ds3
    .byte N30, Dn4
    .byte N01, Dn4
    .byte N15, Cn3
    .byte W16
    .byte N30, Fs3
    .byte N01, Fs3
    .byte N30, Cs4
    .byte N01, Cs4
    .byte N30, An4
    .byte N01, An4
    .byte N30, Fs5
    .byte N01, Fs5
    .byte N30, Bn2
    .byte N01, Bn2
    .byte N30, Gn3
    .byte N01, Gn3
    .byte N30, Bn3
    .byte N01, Bn3
    .byte N30, Gn4
    .byte N01, Gn4
    .byte N30, En3
    .byte N01, En3
    .byte N30, Cn4
    .byte N01, Cn4
    .byte N30, En4
    .byte N01, En4
    .byte N30, Cn4
    .byte N01, Cn4
    .byte N30, En3
    .byte N01, En3
    .byte N30, Cn4
    .byte N01, Cn4
    .byte N30, En4
    .byte N01, En4
    .byte N30, Cn4
    .byte N01, Cn4
    .byte N30, Gn3
    .byte N01, Gn3
    .byte N30, Gn4
    .byte N01, Gn4
    .byte N30, Cn5
    .byte N01, Cn5
    .byte N30, Ds4
    .byte N01, Ds4
    .byte N30, An3
    .byte N01, An3
    .byte N15, Gn4
    .byte VOICE, 5
    .byte VOL, 72
    .byte N19, Dn3
    .byte VOL, 112
    .byte N56, Dn3
    .byte N96, Gn2
    .byte N28, Gn2
    .byte N96, Dn2
    .byte N28, Dn2
    .byte N96, Gn2
    .byte N13, Gn2
    .byte N04, Bn4
    .byte N42, Cn5
    .byte N01, Cn5
    .byte N16, An4
    .byte N15, Fn4
    .byte N16, Fn4
    .byte N15, Cn5
    .byte N16, Cn5
    .byte N15, Bn4
    .byte VOICE, 5
    .byte VOL, 72
    .byte N16, Gn2
    .byte VOL, 112
    .byte N96, Gn2
    .byte N12, Gn2
    .byte N96, Dn2
    .byte N28, Dn2
    .byte N96, Gn2
    .byte N13, Gn2
    .byte N17, Dn3
    .byte VOL, 72
    .byte N16, Gn3
    .byte VOL, 112
    .byte N30, Gn3
    .byte N01, Gn3
    .byte N32, Gn3
    .byte N01, Gn3
    .byte N15, Dn3
    .byte N21, Gn2
    .byte N09, Fs2
    .byte N04, Fn2
    .byte N96, Cn2
    .byte N13, Cn2
    .byte N15, Gn2
    .byte VOL, 72
    .byte N19, Cn3
    .byte VOL, 112
    .byte N96, Cn3
    .byte N12, Cn3
    .byte N96, Bn2
    .byte N22, Bn2
    .byte N05, As2
    .byte N04, An2
    .byte N96, En2
    .byte N28, En2
    .byte N96, An2
    .byte N28, An2
    .byte N68, Dn3
    .byte N01, Dn3
    .byte N60, Dn2
    .byte N02, Dn2
    .byte N60, Gn2
    .byte N02, Gn2
    .byte N16, Gn2
    .byte N15, Dn3
    .byte N16, Gn3
    .byte N05, An3
    .byte VOICE, 6
    .byte VOL, 96
    .byte N11, Bn3
    .byte N96, Gn4
    .byte N28, Gn4
    .byte VOICE, 5
    .byte VOL, 112
    .byte N96, Cn2
    .byte N13, Cn2
    .byte N17, Gn2
    .byte N96, Cn3
    .byte N28, Cn3
    .byte N96, Bn2
    .byte N22, Bn2
    .byte N05, As2
    .byte N04, An2
    .byte N96, En2
    .byte N28, En2
    .byte N78, An2
    .byte N15, Bn2
    .byte N16, Cn3
    .byte N15, Cs3
    .byte N68, Dn3
    .byte N01, Dn3
    .byte N60, Dn2
    .byte N02, Dn2
    .byte N36, Gn2
    .byte N10, Fs2
    .byte N04, Fn2
    .byte N44, Dn2
    .byte N02, Dn2
    .byte N78, Gn2
    .byte N15, An2
    .byte W16
    .byte N30, Bn2
    .byte N01, Bn2
    .byte N15, Gn2
    .byte N96, Cn3
    .byte N13, Cn3
    .byte N05, Fs2
    .byte N12, Gn2
    .byte N96, Cn2
    .byte N28, Cn2
    .byte N96, Bn2
    .byte N28, Bn2
    .byte N96, As2
    .byte N28, As2
    .byte N96, An2
    .byte N13, An2
    .byte N05, Ds3
    .byte N12, En3
    .byte N44, An3
    .byte N03, An3
    .byte N30, En3
    .byte N01, En3
    .byte N15, An2
    .byte N16, En3
    .byte N15, Ds3
    .byte N96, Dn3
    .byte N13, Dn3
    .byte N15, An2
    .byte N44, Dn2
    .byte N03, Dn2
    .byte N44, En2
    .byte N02, En2
    .byte N30, Fs2
    .byte N01, Fs2
    .byte N96, Gn2
    .byte N13, Gn2
    .byte N17, Dn3
    .byte VOL, 72
    .byte N16, Gn3
    .byte VOL, 112
    .byte N96, Gn3
    .byte N15, Gn3
    .byte N96, Gn2
    .byte N96, Gn2
    .byte N24, Gn2
    .byte N01, Gn2
    .byte N16, An2
    .byte N15, Bn2
    .byte N96, Cn3
    .byte N28, Cn3
    .byte N96, Bn2
    .byte N28, Bn2
    .byte N78, An2
    .byte N15, Cn3
    .byte N16, Cs3
    .byte N32, Dn3
    .byte N15, An2
    .byte N60, Dn2
    .byte N02, Dn2
    .byte N16, En2
    .byte N15, Fs2
    .byte N96, Gn2
    .byte N28, Gn2
    .byte N96, Fs2
    .byte N28, Fs2
    .byte N96, Fn2
    .byte N28, Fn2
    .byte N96, En2
    .byte N28, En2
    .byte N96, An2
    .byte N13, An2
    .byte N15, Bn2
    .byte N64, Cn3
    .byte N01, Cn3
    .byte N60, Cn2
    .byte N02, Cn2
    .byte VOL, 72
    .byte N16, Dn2
    .byte VOL, 112
    .byte N92, Dn2
    .byte N01, Dn2
    .byte N15, An2
    .byte N16, Dn3
    .byte N08, Bn3
    .byte W08
    .byte N09, An3
    .byte W08
    .byte N08, Gn3
    .byte W08
    .byte N09, Fs3
    .byte W08
    .byte N08, En3
    .byte W08
    .byte N09, Dn3
    .byte W08
    .byte N08, Cn3
    .byte W08
    .byte VOICE, 5
    .byte VOL, 112
    .byte N44, Gn2
    .byte N03, Gn2
    .byte N15, Dn2
    .byte N16, Gn2
    .byte N15, Dn2
    .byte W16
    .byte VOICE, 6
    .byte VOL, 96
    .byte W05
    .byte N96, Cn4
    .byte N09, Cn4
    .byte W16
    .byte VOICE, 5
    .byte VOL, 112
    .byte N15, Dn2
    .byte N44, Gn2
    .byte N03, Gn2
    .byte N15, Dn2
    .byte N16, Gn2
    .byte N15, Dn2
    .byte W16
    .byte VOICE, 6
    .byte VOL, 96
    .byte W05
    .byte N56, Cn4
    .byte N03, Cn4
    .byte VOICE, 5
    .byte VOL, 112
    .byte N05, As2
    .byte N28, Bn2
    .byte N15, Cn3
    .byte N16, Cs3
    .byte N15, Dn3
    .byte N44, Gn2
    .byte N03, Gn2
    .byte N15, Dn2
    .byte N16, Gn2
    .byte N15, Dn2
    .byte W16
    .byte VOICE, 6
    .byte VOL, 96
    .byte W05
    .byte N96, Cn4
    .byte N09, Cn4
    .byte W16
    .byte VOICE, 5
    .byte VOL, 112
    .byte N15, Dn2
    .byte N44, Gn2
    .byte N03, Gn2
    .byte N15, Dn2
    .byte N16, Gn2
    .byte N15, Dn2
    .byte W16
    .byte N15, Fn2
    .byte N44, Fn2
    .byte N03, Fn2
    .byte N05, As2
    .byte N28, Bn2
    .byte N01, Bn2
    .byte N08, Cn3
    .byte W08
    .byte N16, Cs3
    .byte N12, Dn3
    .byte W04
    .byte N44, Gn2
    .byte N03, Gn2
    .byte N15, Dn2
    .byte N16, Gn2
    .byte N15, Dn2
    .byte W16
    .byte N15, Cn2
    .byte N44, Dn2
    .byte N03, Dn2
    .byte N32, Dn3
    .byte N02, Dn3
    .byte N15, An2
    .byte N16, Dn2
    .byte N15, An2
    .byte N44, Gn2
    .byte N03, Gn2
    .byte N15, Gn3
    .byte W16
    .byte N15, Dn3
    .byte N16, Gn2
    .byte N15, Cn2
    .byte N16, Dn2
    .byte N15, An2
    .byte N16, Cn3
    .byte N32, Dn3
    .byte N02, Dn3
    .byte N15, An2
    .byte N16, Dn2
    .byte N15, An2
    .byte N44, Gn2
    .byte N03, Gn2
    .byte N15, Dn2
    .byte N16, Gn2
    .byte N15, Dn2
    .byte W16
    .byte N15, Cn2
    .byte N44, Dn2
    .byte N03, Dn2
    .byte N32, Dn3
    .byte N02, Dn3
    .byte N15, An2
    .byte N16, Dn2
    .byte N15, An2
    .byte N44, Gn2
    .byte N03, Gn2
    .byte N15, Gn3
    .byte W16
    .byte N15, Dn3
    .byte N16, Gn2
    .byte N15, Dn2
    .byte N30, Gn2
    .byte N01, Gn2
    .byte N16, Dn4
    .byte N15, Cn4
    .byte N16, Bn3
    .byte N15, Gn2
    .byte N16, An2
    .byte N15, Bn2
    .byte VOL, 48
    .byte N30, Cn3
    .byte N01, Cn3
    .byte VOL, 112
    .byte N44, Cn3
    .byte N03, Cn3
    .byte N30, Gn2
    .byte N01, Gn2
    .byte N32, Dn3
    .byte N02, Dn3
    .byte N15, Cn3
    .byte N16, Gn2
    .byte N30, Cn2
    .byte N01, Cn2
    .byte N15, Cn3
    .byte N16, An2
    .byte N15, As2
    .byte N40, Bn2
    .byte W08
    .byte N14, As2
    .byte N20, Bn2
    .byte N15, Fs2
    .byte N16, Fn2
    .byte N15, Ds2
    .byte N16, En2
    .byte N15, Bn2
    .byte N16, Dn3
    .byte N30, En3
    .byte N01, En3
    .byte N15, Bn2
    .byte N30, En2
    .byte N01, En2
    .byte N44, An2
    .byte N03, An2
    .byte N15, En2
    .byte N16, An2
    .byte N15, En2
    .byte N16, Ds2
    .byte N15, Dn2
    .byte N16, Dn2
    .byte N15, An2
    .byte N16, Cn3
    .byte N44, Dn3
    .byte N02, Dn3
    .byte N30, Dn2
    .byte N01, Dn2
    .byte N12, Gs2
    .byte W05
    .byte N12, Gs2
    .byte W04
    .byte N12, Gs2
    .byte W05
    .byte N12, Gs2
    .byte W04
    .byte N12, Gs2
    .byte W05
    .byte N12, Gs2
    .byte W04
    .byte N12, Gs2
    .byte W05
    .byte N12, Gs2
    .byte W04
    .byte N12, Gs2
    .byte W05
    .byte N12, Gs2
    .byte W04
    .byte N12, Gs2
    .byte W05
    .byte N12, Gs2
    .byte W04
    .byte N12, Gs2
    .byte W05
    .byte N12, Gs2
    .byte W04
    .byte N12, Gs2
    .byte W05
    .byte N12, Gs2
    .byte W04
    .byte N12, Cs2
    .byte W05
    .byte N12, Cs2
    .byte W04
    .byte N12, Cs2
    .byte W05
    .byte N12, Cs2
    .byte W04
    .byte N12, Cs2
    .byte W05
    .byte N12, Cs2
    .byte W04
    .byte N12, Cs2
    .byte W05
    .byte N12, Cs2
    .byte W04
    .byte N12, Cs2
    .byte W05
    .byte N12, Cs2
    .byte W04
    .byte N12, Cs2
    .byte W05
    .byte N12, Cs2
    .byte W04
    .byte N12, Cs2
    .byte W05
    .byte N12, Cs2
    .byte W04
    .byte N12, Cs2
    .byte W05
    .byte N12, Cs2
    .byte W04
    .byte N12, Gn2
    .byte W05
    .byte N12, Gn2
    .byte W04
    .byte N12, Gn2
    .byte W05
    .byte N12, Gn2
    .byte W04
    .byte N12, Gn2
    .byte W05
    .byte N12, Gn2
    .byte W04
    .byte N12, Gn2
    .byte W05
    .byte N12, Gn2
    .byte W04
    .byte N12, Gn2
    .byte W05
    .byte N12, Gn2
    .byte W04
    .byte N12, Gn2
    .byte W05
    .byte N12, Gn2
    .byte W04
    .byte N12, Gn2
    .byte W05
    .byte N12, Gn2
    .byte W04
    .byte N12, Gn2
    .byte W05
    .byte N12, Gn2
    .byte W04
    .byte N12, Cs2
    .byte W05
    .byte N12, Cs2
    .byte W04
    .byte N12, Cs2
    .byte W05
    .byte N12, Cs2
    .byte W04
    .byte N12, Cs2
    .byte W05
    .byte N12, Cs2
    .byte W04
    .byte N12, Cs2
    .byte W05
    .byte N12, Cs2
    .byte W04
    .byte N12, Cn2
    .byte W05
    .byte N12, Cn2
    .byte W04
    .byte N12, Cn2
    .byte W05
    .byte N12, Cn2
    .byte W04
    .byte N12, Cn2
    .byte W05
    .byte N12, Cn2
    .byte W04
    .byte N12, Cn2
    .byte W05
    .byte N12, Cn2
    .byte W04
    .byte N09, Bn2
    .byte N05, Bn3
    .byte W04
    .byte N05, An3
    .byte W04
    .byte N05, Bn3
    .byte W04
    .byte N09, Fs3
    .byte N05, Dn3
    .byte W04
    .byte N05, An2
    .byte W04
    .byte N05, Bn2
    .byte W04
    .byte N05, Dn3
    .byte W05
    .byte N05, Fs3
    .byte W04
    .byte N05, An3
    .byte W04
    .byte N05, Bn3
    .byte W04
    .byte N09, En2
    .byte N05, En3
    .byte W04
    .byte N05, Dn3
    .byte W04
    .byte N05, En3
    .byte W04
    .byte N09, Bn2
    .byte N05, Gn2
    .byte W04
    .byte N05, En2
    .byte W04
    .byte N05, Bn2
    .byte W04
    .byte N05, En3
    .byte W05
    .byte N05, Gn3
    .byte W04
    .byte N05, Bn3
    .byte W04
    .byte N05, En4
    .byte W04
    .byte N12, An2
    .byte W05
    .byte N12, An2
    .byte W04
    .byte N12, An2
    .byte W05
    .byte N12, An2
    .byte W04
    .byte N12, An2
    .byte W05
    .byte N12, An2
    .byte W04
    .byte N12, Cn3
    .byte W05
    .byte N12, Cs3
    .byte W04
    .byte N60, Dn3
    .byte N02, Dn3
    .byte N60, Dn2
    .byte N02, Dn2
    .byte N12, Gn2
    .byte W05
    .byte N12, Gn2
    .byte W04
    .byte N12, Gn2
    .byte W05
    .byte N12, Gn2
    .byte W04
    .byte N12, Gn2
    .byte W05
    .byte N12, Gn2
    .byte W04
    .byte N12, Gn2
    .byte W05
    .byte N12, Gn2
    .byte W04
    .byte N12, Dn2
    .byte W05
    .byte N12, Dn2
    .byte W04
    .byte N12, Dn2
    .byte W05
    .byte N12, Dn2
    .byte W04
    .byte N12, Dn2
    .byte W05
    .byte N12, Dn2
    .byte W04
    .byte N12, Dn2
    .byte W05
    .byte N12, Dn2
    .byte W04
    .byte N12, Gn2
    .byte W05
    .byte N12, Gn2
    .byte W04
    .byte N12, Gn2
    .byte W05
    .byte N12, Gn2
    .byte W04
    .byte N12, Gn2
    .byte W05
    .byte N12, Gn2
    .byte W04
    .byte N12, Gn2
    .byte W05
    .byte N12, Gn2
    .byte W04
    .byte N12, Dn2
    .byte W05
    .byte N12, Dn2
    .byte W04
    .byte N12, Dn2
    .byte W05
    .byte N12, Dn2
    .byte W04
    .byte N12, Dn2
    .byte W05
    .byte N12, Dn2
    .byte W04
    .byte N12, Dn2
    .byte W05
    .byte N12, Dn2
    .byte W04
    .byte N12, Gn2
    .byte W05
    .byte N12, Gn2
    .byte W04
    .byte N12, Gn2
    .byte W05
    .byte N12, Gn2
    .byte W04
    .byte N12, Gn2
    .byte W05
    .byte N12, Gn2
    .byte W04
    .byte N12, Gn2
    .byte W05
    .byte N12, Gn2
    .byte W04
    .byte N12, Dn2
    .byte W05
    .byte N12, Dn2
    .byte W04
    .byte N12, Dn2
    .byte W05
    .byte N12, Dn2
    .byte W04
    .byte N12, Dn2
    .byte W05
    .byte N12, Dn2
    .byte W04
    .byte N12, Dn2
    .byte W05
    .byte N12, Dn2
    .byte W04
    .byte N12, Gn2
    .byte W05
    .byte N12, Dn2
    .byte W04
    .byte N12, Gn2
    .byte W05
    .byte N12, Dn2
    .byte W04
    .byte N12, Gn2
    .byte W05
    .byte N12, Dn2
    .byte W04
    .byte N12, Gn2
    .byte W05
    .byte N12, Dn2
    .byte W04
    .byte N96, Gn2
    .byte N28, Gn2
    .byte N30, Gn2
    .byte FINE

mus_tcg_credits_3:
	.byte KEYSH, mus_tcg_credits_key+0
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte VOICE, 14
    .byte VOL, 16
    .byte VOL, 32
    .byte N04, Gs5
    .byte N44, An5
    .byte N44, Gn5
    .byte N02, Gn5
    .byte N30, Dn5
    .byte N01, Dn5
    .byte N04, Gs5
    .byte N56, An5
    .byte N03, An5
    .byte N22, Gn5
    .byte N24, An5
    .byte N02, An5
    .byte N15, Bn5
    .byte N04, Bn5
    .byte N21, Cn6
    .byte N24, Bn5
    .byte N96, Gn5
    .byte N96, Gn5
    .byte N09, Gn5
    .byte N04, Gs5
    .byte N44, An5
    .byte N44, Gn5
    .byte N02, Gn5
    .byte N30, Dn5
    .byte N01, Dn5
    .byte N04, Gs5
    .byte N44, An5
    .byte N30, Gn5
    .byte N01, Gn5
    .byte N15, An5
    .byte N16, Bn5
    .byte N15, Cn6
    .byte N04, Cs6
    .byte N21, Dn6
    .byte N24, Cn6
    .byte N30, Bn5
    .byte N01, Bn5
    .byte N96, Gn5
    .byte N76, Gn5
    .byte VOL, 16
    .byte W16
    .byte W15
    .byte W16
    .byte N15, An3
    .byte N16, Bn3
    .byte N15, Dn4
    .byte N16, Gn4
    .byte N60, Fn4
    .byte N02, Fn4
    .byte N30, An4
    .byte N01, An4
    .byte N30, Cn5
    .byte N01, Cn5
    .byte N44, Bn4
    .byte N02, Bn4
    .byte N16, Gn4
    .byte N30, Dn4
    .byte N01, Dn4
    .byte N30, Bn4
    .byte N01, Bn4
    .byte N44, An4
    .byte N02, An4
    .byte N16, Fn4
    .byte N30, Cn4
    .byte N01, Cn4
    .byte N30, An4
    .byte N01, An4
    .byte N60, Gn4
    .byte N02, Gn4
    .byte N15, An3
    .byte N16, Bn3
    .byte N15, Dn4
    .byte N16, Gn4
    .byte N30, Fn4
    .byte N01, Fn4
    .byte N30, An4
    .byte N01, An4
    .byte N30, Cn5
    .byte N01, Cn5
    .byte N30, En5
    .byte N01, En5
    .byte N44, Dn5
    .byte N02, Dn5
    .byte N16, Bn4
    .byte N30, Gn4
    .byte N01, Gn4
    .byte N30, Fs4
    .byte N01, Fs4
    .byte N96, Fn4
    .byte N28, Fn4
    .byte N15, Ds4
    .byte N44, En4
    .byte N03, En4
    .byte N30, Bn4
    .byte N01, Bn4
    .byte N30, An4
    .byte N01, An4
    .byte N60, Ds4
    .byte N02, Ds4
    .byte N04, Gs4
    .byte N28, An4
    .byte N15, Gn4
    .byte N16, An4
    .byte N04, As4
    .byte N42, Bn4
    .byte N01, Bn4
    .byte N16, Dn5
    .byte N30, Fs5
    .byte N01, Fs5
    .byte N30, Gn5
    .byte N01, Gn5
    .byte N76, Dn5
    .byte N01, Dn5
    .byte N04, Cs5
    .byte N21, Dn5
    .byte N24, Cn5
    .byte N15, Bn4
    .byte N30, Bn4
    .byte N01, Bn4
    .byte N16, Cn5
    .byte N96, En4
    .byte N42, En4
    .byte N01, En4
    .byte N04, Cs5
    .byte N21, Dn5
    .byte N24, Cn5
    .byte N15, Bn4
    .byte N30, Bn4
    .byte N01, Bn4
    .byte N16, Cn5
    .byte N76, Ds4
    .byte N01, Ds4
    .byte N60, Gn4
    .byte N02, Gn4
    .byte N60, An4
    .byte N02, An4
    .byte VOL, 32
    .byte N44, Bn4
    .byte N03, Bn4
    .byte VOL, 16
    .byte N15, An3
    .byte N16, Bn3
    .byte N15, Dn4
    .byte N16, Gn4
    .byte N60, Fn4
    .byte N02, Fn4
    .byte N30, An4
    .byte N01, An4
    .byte N30, Cn5
    .byte N01, Cn5
    .byte N44, Bn4
    .byte N02, Bn4
    .byte N16, Gn4
    .byte N30, Dn4
    .byte N01, Dn4
    .byte N30, Bn4
    .byte N01, Bn4
    .byte N44, An4
    .byte N02, An4
    .byte N16, Fn4
    .byte N30, Cn4
    .byte N01, Cn4
    .byte N30, An4
    .byte N01, An4
    .byte N60, Gn4
    .byte N02, Gn4
    .byte N15, An3
    .byte N16, Bn3
    .byte N15, Dn4
    .byte N16, Gn4
    .byte N30, Fn4
    .byte N01, Fn4
    .byte N30, An4
    .byte N01, An4
    .byte N30, Cn5
    .byte N01, Cn5
    .byte N30, En5
    .byte N01, En5
    .byte N44, Dn5
    .byte N02, Dn5
    .byte N16, Bn4
    .byte N30, Gn4
    .byte N01, Gn4
    .byte N30, Fs4
    .byte N01, Fs4
    .byte N96, Fn4
    .byte N28, Fn4
    .byte N15, Ds4
    .byte N44, En4
    .byte N03, En4
    .byte N30, Bn4
    .byte N01, Bn4
    .byte N30, An4
    .byte N01, An4
    .byte N60, Ds4
    .byte N02, Ds4
    .byte N04, Gs4
    .byte N28, An4
    .byte N15, Gn4
    .byte N16, An4
    .byte N04, As4
    .byte N42, Bn4
    .byte N01, Bn4
    .byte N16, Dn5
    .byte N30, An5
    .byte N01, An5
    .byte N30, Gn5
    .byte N01, Gn5
    .byte N76, Dn5
    .byte N01, Dn5
    .byte N04, Cs5
    .byte N21, Dn5
    .byte N24, Cn5
    .byte N15, Bn4
    .byte N30, Bn4
    .byte N01, Bn4
    .byte N16, Cn5
    .byte N30, En4
    .byte N01, En4
    .byte N04, Gs4
    .byte N32, An4
    .byte N01, An4
    .byte N06, Gn4
    .byte N06, An4
    .byte N30, Gn4
    .byte N01, Gn4
    .byte N30, Fs4
    .byte N01, Fs4
    .byte N16, En4
    .byte N30, Fs4
    .byte N01, Fs4
    .byte N96, Gn4
    .byte N72, Gn4
    .byte N01, Gn4
    .byte W02
    .byte W16
    .byte W15
    .byte W16
    .byte W15
    .byte W16
    .byte W15
    .byte N04, Ds4
    .byte N44, En4
    .byte N15, Cn4
    .byte N30, En4
    .byte N01, En4
    .byte N04, As4
    .byte N13, Bn4
    .byte N60, An4
    .byte N02, An4
    .byte N04, Fn4
    .byte N28, Fs4
    .byte N30, En4
    .byte N01, En4
    .byte N60, Dn4
    .byte N01, Dn4
    .byte N15, Bn3
    .byte N16, Dn4
    .byte N15, An4
    .byte N16, Fs4
    .byte N60, Gn4
    .byte N02, Gn4
    .byte N30, Dn4
    .byte N01, Dn4
    .byte N30, Bn3
    .byte N01, Bn3
    .byte N04, Bn3
    .byte N42, Cn4
    .byte N01, Cn4
    .byte N16, Gn4
    .byte N30, Gn4
    .byte N01, Gn4
    .byte N30, Cn4
    .byte N01, Cn4
    .byte N44, Bn3
    .byte N02, Bn3
    .byte N30, An3
    .byte N01, An3
    .byte N30, Gn3
    .byte N01, Gn3
    .byte N16, An3
    .byte N15, Gn3
    .byte N44, An3
    .byte N03, An3
    .byte N44, Dn4
    .byte N02, Dn4
    .byte N04, As3
    .byte N96, Bn3
    .byte N24, Bn3
    .byte N02, Bn3
    .byte W16
    .byte W15
    .byte N04, Ds4
    .byte N13, En4
    .byte N30, En4
    .byte N01, En4
    .byte N15, Cn4
    .byte N30, En4
    .byte N01, En4
    .byte N04, As4
    .byte N13, Bn4
    .byte N60, An4
    .byte N02, An4
    .byte N30, Bn4
    .byte N01, Bn4
    .byte N30, Cn5
    .byte N01, Cn5
    .byte N60, Dn5
    .byte N02, Dn5
    .byte N03, Cs5
    .byte N28, Dn5
    .byte N01, Dn5
    .byte N15, En5
    .byte N16, Fs5
    .byte N60, Gn5
    .byte N02, Gn5
    .byte N30, Fs5
    .byte N01, Fs5
    .byte N30, En5
    .byte N01, En5
    .byte N96, Dn5
    .byte N96, Dn5
    .byte N24, Dn5
    .byte N01, Dn5
    .byte N04, Fs5
    .byte N12, Gn5
    .byte N16, Fs5
    .byte N96, Dn5
    .byte N96, Dn5
    .byte N40, Dn5
    .byte N01, Dn5
    .byte N04, Cs5
    .byte N13, Dn5
    .byte N15, Cn5
    .byte N78, Bn4
    .byte N30, Dn5
    .byte N01, Dn5
    .byte N04, Gs5
    .byte N90, An5
    .byte N30, Gn5
    .byte N01, Gn5
    .byte N96, Dn5
    .byte N96, Dn5
    .byte N09, Dn5
    .byte N16, Bn4
    .byte N15, Cn5
    .byte N16, Dn5
    .byte N92, Dn5
    .byte N01, Dn5
    .byte N30, Cn5
    .byte N01, Cn5
    .byte N44, Bn4
    .byte N02, Bn4
    .byte N30, An4
    .byte N01, An4
    .byte N16, Gn4
    .byte N30, Bn4
    .byte N01, Bn4
    .byte N60, An4
    .byte N02, An4
    .byte VOL, 32
    .byte N32, Cn5
    .byte N32, En5
    .byte N30, Dn5
    .byte N01, Dn5
    .byte N15, Cn5
    .byte N16, Bn4
    .byte N15, An4
    .byte N16, Gn4
    .byte N15, Fs4
    .byte VOL, 16
    .byte N04, Cs5
    .byte N13, Dn5
    .byte N15, Cn5
    .byte N78, Bn4
    .byte N30, Dn5
    .byte N01, Dn5
    .byte N04, Gs5
    .byte N90, An5
    .byte N30, Bn5
    .byte N01, Bn5
    .byte N96, Dn5
    .byte N28, Dn5
    .byte VOL, 32
    .byte N04, Bn4
    .byte N28, Cn5
    .byte N15, Bn4
    .byte N16, An4
    .byte N15, Gs4
    .byte N16, Fn4
    .byte VOL, 16
    .byte N15, Cn5
    .byte N16, Bn4
    .byte N15, Cn5
    .byte N30, Cn5
    .byte N01, Cn5
    .byte N16, Gn5
    .byte N30, Gn5
    .byte N01, Gn5
    .byte N30, Cn5
    .byte N01, Cn5
    .byte N04, As4
    .byte N42, Bn4
    .byte N01, Bn4
    .byte N30, An4
    .byte N01, An4
    .byte N30, Gn4
    .byte N01, Gn4
    .byte N24, An4
    .byte N05, Gn4
    .byte N04, An4
    .byte N60, Bn4
    .byte N02, Bn4
    .byte N60, An4
    .byte N02, An4
    .byte N60, Gn4
    .byte N02, Gn4
    .byte N60, An4
    .byte N02, An4
    .byte N96, Gn4
    .byte N13, Gn4
    .byte N08, Gn3
    .byte VOL, 32
    .byte N68, Gn3
    .byte N02, Gn3
    .byte VOL, 32
    .byte N30, Gn3
    .byte N01, Gn3
    .byte W16
    .byte W15
    .byte W16
    .byte W15
    .byte W09
    .byte VOL, 32
    .byte N15, Dn3
    .byte N16, Gn3
    .byte N15, Bn3
    .byte N16, Dn4
    .byte N08, Gn3
    .byte VOL, 16
    .byte N08, Gn3
    .byte VOL, 32
    .byte N68, Gn3
    .byte N02, Gn3
    .byte VOL, 32
    .byte N30, Gn3
    .byte N01, Gn3
    .byte W16
    .byte W15
    .byte W16
    .byte W15
    .byte W09
    .byte VOL, 32
    .byte N15, Dn3
    .byte N16, Gn3
    .byte N15, Bn3
    .byte N16, Dn4
    .byte N08, Gn3
    .byte VOL, 16
    .byte N08, Gn3
    .byte VOL, 32
    .byte N68, Gn3
    .byte N02, Gn3
    .byte VOL, 32
    .byte N30, Gn3
    .byte N01, Gn3
    .byte W16
    .byte W15
    .byte W16
    .byte W15
    .byte W09
    .byte VOL, 32
    .byte N15, Dn3
    .byte N16, Gn3
    .byte N15, Bn3
    .byte N16, Dn4
    .byte N08, Gn3
    .byte VOL, 16
    .byte N08, Cn4
    .byte VOL, 32
    .byte N96, Cn4
    .byte N05, Cn4
    .byte VOL, 48
    .byte N16, Cn4
    .byte W15
    .byte VOL, 16
    .byte W16
    .byte W15
    .byte W16
    .byte N15, An3
    .byte N16, Bn3
    .byte N15, Dn4
    .byte N16, Gn4
    .byte N60, Fn4
    .byte N02, Fn4
    .byte N30, An4
    .byte N01, An4
    .byte N30, Cn5
    .byte N01, Cn5
    .byte N44, Bn4
    .byte N02, Bn4
    .byte N16, Gn4
    .byte N30, Dn4
    .byte N01, Dn4
    .byte N30, Bn4
    .byte N01, Bn4
    .byte N44, An4
    .byte N02, An4
    .byte N16, Fn4
    .byte N30, Cn4
    .byte N01, Cn4
    .byte N30, An4
    .byte N01, An4
    .byte N60, Gn4
    .byte N02, Gn4
    .byte N15, An3
    .byte N16, Bn3
    .byte N15, Dn4
    .byte N16, Gn4
    .byte N30, Fn4
    .byte N01, Fn4
    .byte N30, An4
    .byte N01, An4
    .byte N30, Cn5
    .byte N01, Cn5
    .byte N30, En5
    .byte N01, En5
    .byte N44, Dn5
    .byte N02, Dn5
    .byte N16, Bn4
    .byte N30, Gn4
    .byte N01, Gn4
    .byte N30, Fs4
    .byte N01, Fs4
    .byte N96, Fn4
    .byte N28, Fn4
    .byte N15, Ds4
    .byte N44, En4
    .byte N03, En4
    .byte N30, Bn4
    .byte N01, Bn4
    .byte N30, An4
    .byte N01, An4
    .byte N60, Ds4
    .byte N02, Ds4
    .byte N04, Gs4
    .byte N28, An4
    .byte N15, Gn4
    .byte N16, An4
    .byte N04, As4
    .byte N42, Bn4
    .byte N01, Bn4
    .byte N16, Dn5
    .byte N30, An5
    .byte N01, An5
    .byte N30, Gn5
    .byte N01, Gn5
    .byte N76, Dn5
    .byte N01, Dn5
    .byte N04, Cs5
    .byte N21, Dn5
    .byte N24, Cn5
    .byte N15, Bn4
    .byte N30, Bn4
    .byte N01, Bn4
    .byte N16, Cn5
    .byte N30, En4
    .byte N01, En4
    .byte N04, Gs4
    .byte N32, An4
    .byte N01, An4
    .byte N06, Gn4
    .byte N06, An4
    .byte N30, Gn4
    .byte N01, Gn4
    .byte N30, Fs4
    .byte N01, Fs4
    .byte N16, En4
    .byte N30, Fs4
    .byte N01, Fs4
    .byte N96, Gn4
    .byte N96, Gn4
    .byte N56, Gn4
    .byte N05, Cn5
    .byte N04, Dn5
    .byte N05, Ds5
    .byte N04, Fn5
    .byte N04, Fs5
    .byte N96, Gn5
    .byte N24, Gn5
    .byte N01, Gn5
    .byte N96, Fn5
    .byte N28, Fn5
    .byte N01, Fn5
    .byte N96, Fs5
    .byte N28, Fs5
    .byte N96, Dn5
    .byte N13, Dn5
    .byte N05, Fs5
    .byte N04, Gn5
    .byte N05, An5
    .byte N04, As5
    .byte N96, Bn5
    .byte N28, Bn5
    .byte N92, Gn5
    .byte N01, Gn5
    .byte N05, An4
    .byte N05, Bn4
    .byte N05, Cn5
    .byte N04, Dn5
    .byte N05, En5
    .byte N04, Fn5
    .byte N05, Gn5
    .byte N04, Gs5
    .byte N04, Gs5
    .byte N44, An5
    .byte N30, Fs5
    .byte N01, Fs5
    .byte N15, Dn5
    .byte N04, Fs5
    .byte N44, Gn5
    .byte N15, Fs5
    .byte N16, En5
    .byte N15, Bn4
    .byte N16, Cn5
    .byte N15, Gn5
    .byte N92, Gn5
    .byte N02, Gn5
    .byte N04, Fs5
    .byte N56, Gn5
    .byte N03, Gn5
    .byte N60, Fs5
    .byte N02, Fs5
    .byte N96, Gn5
    .byte N90, Gn5
    .byte N04, Gs5
    .byte N56, An5
    .byte N03, An5
    .byte N96, Gn5
    .byte N90, Gn5
    .byte N04, Gs5
    .byte N56, An5
    .byte N03, An5
    .byte N96, Gn5
    .byte N90, Gn5
    .byte N04, Gs5
    .byte N56, An5
    .byte N03, An5
    .byte N04, As5
    .byte N96, Bn5
    .byte N96, Bn5
    .byte N52, Bn5
    .byte N01, Bn5
    .byte VOL, 32
    .byte N15, Bn5
    .byte VOL, 48
    .byte N08, Bn5
    .byte W08
    .byte FINE

mus_tcg_credits_4:
	.byte KEYSH, mus_tcg_credits_key+0
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
    .byte W64
    .byte W60
    .byte W64
    .byte W60
    .byte W64
    .byte W60
    .byte W64
    .byte W60
    .byte W64
    .byte W60
    .byte W64
    .byte W60
    .byte W64
    .byte W60
    .byte W64
    .byte W60
    .byte W64
    .byte W60
    .byte W64
    .byte W60
    .byte W64
    .byte W60
    .byte W64
    .byte W60
    .byte W64
    .byte W60
    .byte W64
    .byte W60
    .byte W64
    .byte W60
    .byte W64
    .byte W60
    .byte W64
    .byte W60
    .byte W64
    .byte W60
    .byte W64
    .byte W60
    .byte W64
    .byte W60
    .byte W64
    .byte W60
    .byte W64
    .byte W60
    .byte W64
    .byte W60
    .byte W64
    .byte W60
    .byte W64
    .byte W60
    .byte W64
    .byte W60
    .byte W64
    .byte W60
    .byte W64
    .byte W60
    .byte W64
    .byte W60
    .byte W64
    .byte W60
    .byte W64
    .byte W60
    .byte W64
    .byte W60
    .byte W64
    .byte W60
    .byte W64
    .byte W60
    .byte W64
    .byte W60
    .byte W64
    .byte W60
    .byte W64
    .byte W60
    .byte W64
    .byte W60
    .byte W64
    .byte W60
    .byte W64
    .byte W60
    .byte N16, Fn2
    .byte N15, Fn2
    .byte W16
    .byte W15
    .byte W16
    .byte W15
    .byte W16
    .byte W15
    .byte N16, Fn2
    .byte N15, Fn2
    .byte W16
    .byte W15
    .byte W16
    .byte W15
    .byte W16
    .byte W15
    .byte N16, Fn2
    .byte N15, Fn2
    .byte W16
    .byte W15
    .byte W16
    .byte W15
    .byte W16
    .byte W15
    .byte N16, Fn2
    .byte N15, Fn2
    .byte W16
    .byte W15
    .byte W16
    .byte W15
    .byte W16
    .byte W15
    .byte N16, Fn2
    .byte N15, Fn2
    .byte W16
    .byte W15
    .byte W16
    .byte W15
    .byte W16
    .byte W15
    .byte N16, Fn2
    .byte N15, Fn2
    .byte W16
    .byte W15
    .byte W16
    .byte W15
    .byte W16
    .byte W15
    .byte N16, Fn2
    .byte N15, Fn2
    .byte W16
    .byte W15
    .byte W16
    .byte W15
    .byte W16
    .byte W15
    .byte N16, Fn2
    .byte N15, Fn2
    .byte W16
    .byte W15
    .byte W16
    .byte W15
    .byte W16
    .byte W15
    .byte N16, Fn2
    .byte N15, Fn2
    .byte W16
    .byte W15
    .byte W16
    .byte W15
    .byte W16
    .byte W15
    .byte N16, Fn2
    .byte N15, Fn2
    .byte W16
    .byte W15
    .byte W16
    .byte W15
    .byte W16
    .byte W15
    .byte N16, Fn2
    .byte N15, Fn2
    .byte W16
    .byte W15
    .byte W16
    .byte W15
    .byte W16
    .byte W15
    .byte N16, Fn2
    .byte N15, Fn2
    .byte W16
    .byte W15
    .byte W16
    .byte W15
    .byte W16
    .byte W15
    .byte N16, Fn2
    .byte N15, Fn2
    .byte W16
    .byte W15
    .byte W16
    .byte W15
    .byte W16
    .byte W15
    .byte N16, Fn2
    .byte N15, Fn2
    .byte W16
    .byte W15
    .byte W16
    .byte W15
    .byte W16
    .byte W15
    .byte N16, Fn2
    .byte N15, Fn2
    .byte W16
    .byte W15
    .byte W16
    .byte W15
    .byte W16
    .byte W15
    .byte N16, Fn2
    .byte N15, Fn2
    .byte W16
    .byte W15
    .byte W16
    .byte W15
    .byte N05, En2
    .byte N05, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N08, Cn2
    .byte N08, Cn2
    .byte N16, Dn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N15, Cn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N08, Cn2
    .byte N08, Cn2
    .byte N16, Dn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N15, Dn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N08, Cn2
    .byte N08, Cn2
    .byte N16, Dn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N15, Cn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N08, Cn2
    .byte N08, Cn2
    .byte N16, Dn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N15, Dn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N08, Cn2
    .byte N08, Cn2
    .byte N16, Dn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N15, Cn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N08, Cn2
    .byte N08, Cn2
    .byte N16, Dn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N15, Dn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N08, Cn2
    .byte N08, Cn2
    .byte N16, Dn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N15, Gn2
    .byte N16, Fn2
    .byte N15, Dn2
    .byte N16, Gn2
    .byte N05, Dn2
    .byte N06, Dn2
    .byte N06, Dn2
    .byte N16, Dn2
    .byte N15, Dn2
    .byte N16, Fn2
    .byte N15, Dn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N08, Cn2
    .byte N08, Cn2
    .byte N16, Dn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N15, Cn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N08, Cn2
    .byte N08, Cn2
    .byte N16, Dn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N15, Dn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N08, Cn2
    .byte N08, Cn2
    .byte N16, Dn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N15, Cn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N08, Cn2
    .byte N08, Cn2
    .byte N16, Dn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N15, Dn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N08, Cn2
    .byte N08, Cn2
    .byte N16, Dn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N15, Cn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N08, Cn2
    .byte N08, Cn2
    .byte N16, Dn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N15, Dn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N08, Cn2
    .byte N08, Cn2
    .byte N16, Dn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N15, Cn2
    .byte N16, Cn2
    .byte N15, Dn2
    .byte N16, Gn2
    .byte N05, Dn2
    .byte N06, Dn2
    .byte N06, Dn2
    .byte N16, Dn2
    .byte N15, Dn2
    .byte N16, Gn2
    .byte N15, Dn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N08, Cn2
    .byte N08, Cn2
    .byte N16, Dn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N15, Gn2
    .byte N16, Fn2
    .byte N15, Dn2
    .byte N16, Fn2
    .byte N15, Cn2
    .byte N16, Dn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N05, Dn2
    .byte N06, Dn2
    .byte N06, Dn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N08, Cn2
    .byte N08, Cn2
    .byte N16, Dn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N15, Gn2
    .byte N16, Fn2
    .byte N15, Dn2
    .byte N16, Fn2
    .byte N05, Dn2
    .byte N06, Dn2
    .byte N06, Dn2
    .byte N16, Dn2
    .byte N15, Dn2
    .byte N16, Gn2
    .byte N15, Cn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N08, Cn2
    .byte N08, Cn2
    .byte N16, Dn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N15, Gn2
    .byte N16, Fn2
    .byte N15, Dn2
    .byte N16, Fn2
    .byte N15, Cn2
    .byte N16, Dn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N05, Dn2
    .byte N06, Dn2
    .byte N06, Dn2
    .byte N16, Cn2
    .byte N15, Dn2
    .byte N16, Gn2
    .byte N05, Dn2
    .byte N06, Dn2
    .byte N06, Dn2
    .byte N16, Dn2
    .byte N15, Cn2
    .byte N16, Cn2
    .byte N60, Bn2
    .byte W05
    .byte W15
    .byte W16
    .byte N15, Fn2
    .byte N32, Gn2
    .byte W02
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N15, Cn2
    .byte N16, Dn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N15, Cn2
    .byte N16, Cn2
    .byte N15, Dn2
    .byte N16, Gn2
    .byte N08, Cn2
    .byte N08, Cn2
    .byte N16, Dn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N05, Dn2
    .byte N06, Dn2
    .byte N06, Dn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N15, Cn2
    .byte N16, Dn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N15, Cn2
    .byte N16, Cn2
    .byte N15, Dn2
    .byte N16, Gn2
    .byte N08, Cn2
    .byte N08, Cn2
    .byte N16, Dn2
    .byte N15, Dn2
    .byte N16, Cn2
    .byte N15, Dn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N15, Cn2
    .byte N16, Dn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N15, Cn2
    .byte N16, Cn2
    .byte N15, Dn2
    .byte N16, Gn2
    .byte N08, Cn2
    .byte N08, Cn2
    .byte N16, Dn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N05, Dn2
    .byte N06, Dn2
    .byte N06, Dn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N15, Cn2
    .byte N16, Dn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N15, Cn2
    .byte N16, Cn2
    .byte N15, Dn2
    .byte N16, Gn2
    .byte N08, Cn2
    .byte N08, Cn2
    .byte N16, Dn2
    .byte N15, Dn2
    .byte N16, Cn2
    .byte N15, Dn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N15, Cn2
    .byte N16, Dn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N15, Cn2
    .byte N16, Cn2
    .byte N15, Dn2
    .byte N16, Gn2
    .byte N08, Cn2
    .byte N08, Cn2
    .byte N16, Dn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N05, Dn2
    .byte N06, Dn2
    .byte N06, Dn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N15, Cn2
    .byte N16, Dn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N15, Cn2
    .byte N16, Cn2
    .byte N15, Dn2
    .byte N16, Gn2
    .byte N08, Cn2
    .byte N08, Cn2
    .byte N16, Dn2
    .byte N15, Dn2
    .byte N16, Cn2
    .byte N15, Dn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N15, Cn2
    .byte N16, Dn2
    .byte N15, Cn2
    .byte N16, Fn2
    .byte N15, Cn2
    .byte N16, Cn2
    .byte N15, Dn2
    .byte N16, Gn2
    .byte N05, Dn2
    .byte N06, Dn2
    .byte N06, Dn2
    .byte N16, Dn2
    .byte N15, Dn2
    .byte N16, Cn2
    .byte N15, Dn2
    .byte N16, Cn2
    .byte N15, Fn2
    .byte N16, Dn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N15, Fn2
    .byte N16, Dn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Fn2
    .byte N16, Dn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N15, Fn2
    .byte N16, Dn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Fn2
    .byte N16, Dn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N15, Fn2
    .byte N16, Dn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Fn2
    .byte N16, Dn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N15, Fn2
    .byte N16, Dn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Fn2
    .byte N16, Dn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N15, Fn2
    .byte N16, Dn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Fn2
    .byte N16, Dn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N15, Fn2
    .byte N16, Dn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Fn2
    .byte N16, Dn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N15, Fn2
    .byte N16, Dn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Fn2
    .byte N16, Dn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N15, Fn2
    .byte N16, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N16, Cn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N16, Dn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Dn2
    .byte N16, Cn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N16, Dn2
    .byte N05, Gn2
    .byte N06, Dn2
    .byte N06, Dn2
    .byte N09, Dn2
    .byte N08, Dn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Fn2
    .byte N16, Dn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Dn2
    .byte N09, Dn2
    .byte N08, Dn2
    .byte N15, Dn2
    .byte N96, Bn2
    .byte N23, Bn2
    .byte W05
    .byte N16, Cn2
    .byte N15, Fn2
    .byte N16, Dn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N15, Fn2
    .byte N16, Dn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Fn2
    .byte N16, Dn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N15, Fn2
    .byte N16, Dn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Fn2
    .byte N16, Dn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N15, Fn2
    .byte N16, Dn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Fn2
    .byte N16, Dn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N15, Fn2
    .byte N16, Dn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Fn2
    .byte N16, Dn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N15, Fn2
    .byte N16, Dn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Fn2
    .byte N16, Dn2
    .byte N15, Fn2
    .byte N09, Cn2
    .byte N08, Dn2
    .byte N08, Fn2
    .byte N05, Dn2
    .byte N04, Dn2
    .byte N09, Dn2
    .byte N08, Dn2
    .byte N15, Dn2
    .byte N16, Dn2
    .byte N08, Cn2
    .byte N08, Cn2
    .byte N16, Dn2
    .byte N15, Cn2
    .byte N09, Dn2
    .byte N15, Cn2
    .byte N08, Cn2
    .byte N16, Dn2
    .byte N15, Cn2
    .byte N96, Bn2
    .byte N23, Bn2
    .byte W05
    .byte FINE

@******************************************************@
	.align 2

mus_tcg_credits:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_credits_pri	@ Priority
	.byte mus_tcg_credits_rev	@ Reverb

	.word mus_tcg_credits_grp

	.word mus_tcg_credits_1
	.word mus_tcg_credits_2
	.word mus_tcg_credits_3
	.word mus_tcg_credits_4

	.end
