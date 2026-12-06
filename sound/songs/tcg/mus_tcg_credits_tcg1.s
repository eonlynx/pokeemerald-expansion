	.include "MPlayDef.s"

	.equ mus_tcg_credits_tcg1_grp, voicegroup_tcg_gbc
	.equ mus_tcg_credits_tcg1_pri, 0
	.equ mus_tcg_credits_tcg1_rev, reverb_set+50
	.equ mus_tcg_credits_tcg1_mvl, 80
	.equ mus_tcg_credits_tcg1_key, 0
	.equ mus_tcg_credits_tcg1_tbs, 1

	.section .rodata
	.global mus_tcg_credits_tcg1
	.align 2

mus_tcg_credits_tcg1_1:
	.byte KEYSH, mus_tcg_credits_tcg1_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
    .byte VOICE, 1
    .byte VOL, 32
    .byte N24, Fn3
    .byte TIE, Fn3
    .byte W02
    .byte VOL, 48
    .byte N44, Fn3
    .byte TIE, Fn3
    .byte W02
    .byte VOL, 24
    .byte N08, Fn3
    .byte VOL, 48
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W02
    .byte VOL, 56
    .byte N44, Gn3
    .byte TIE, Gn3
    .byte W02
    .byte VOL, 32
    .byte N08, Gn3
    .byte VOL, 48
    .byte N24, An3
    .byte TIE, An3
    .byte W02
    .byte VOL, 64
    .byte N44, An3
    .byte TIE, An3
    .byte W02
    .byte VOL, 32
    .byte N08, An3
    .byte VOL, 64
    .byte N52, Bn3
    .byte VOL, 32
    .byte N24, Bn3
    .byte TIE, Bn3
    .byte W02
    .byte VOL, 64
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 24
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W36
    .byte W03
    .byte VOL, 64
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W02
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, An3
    .byte TIE, An3
    .byte W02
    .byte VOL, 24
    .byte N24, An3
    .byte TIE, An3
    .byte W02
    .byte W36
    .byte W03
    .byte VOL, 64
    .byte N24, Bn3
    .byte TIE, Bn3
    .byte W02
    .byte VOL, 24
    .byte N24, Bn3
    .byte TIE, Bn3
    .byte W02
    .byte VOL, 64
    .byte N24, An3
    .byte TIE, An3
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 24
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W52
    .byte VOL, 64
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W02
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Fn3
    .byte TIE, Fn3
    .byte W02
    .byte VOL, 24
    .byte N24, Fn3
    .byte TIE, Fn3
    .byte W02
    .byte VOL, 64
    .byte N24, An3
    .byte TIE, An3
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W02
    .byte VOL, 24
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W02
    .byte VOL, 64
    .byte N24, An3
    .byte TIE, An3
    .byte W02
    .byte N24, Bn3
    .byte TIE, Bn3
    .byte W02
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 24
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte W36
    .byte W03
    .byte VOL, 64
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W02
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, An3
    .byte TIE, An3
    .byte W02
    .byte VOL, 24
    .byte N24, An3
    .byte TIE, An3
    .byte W02
    .byte W36
    .byte W03
    .byte VOL, 64
    .byte N24, Bn3
    .byte TIE, Bn3
    .byte W02
    .byte VOL, 24
    .byte N24, Bn3
    .byte TIE, Bn3
    .byte W02
    .byte VOL, 64
    .byte N24, An3
    .byte TIE, An3
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 24
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W52
    .byte VOL, 64
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W02
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte N36, An3
    .byte TIE, An3
    .byte W03
    .byte N24, An3
    .byte TIE, An3
    .byte W02
    .byte VOL, 24
    .byte N24, An3
    .byte TIE, An3
    .byte W02
    .byte VOL, 64
    .byte N24, An3
    .byte TIE, An3
    .byte W02
    .byte VOL, 24
    .byte N24, An3
    .byte TIE, An3
    .byte W02
    .byte VOL, 64
    .byte N24, Bn3
    .byte TIE, Bn3
    .byte W02
    .byte VOL, 80
    .byte N04, Fs4
    .byte N11, Gn4
    .byte N07, Fn4
    .byte VOL, 24
    .byte N08, Fn4
    .byte VOL, 64
    .byte N64, En4
    .byte TIE, En4
    .byte W01
    .byte VOL, 24
    .byte N24, En4
    .byte TIE, En4
    .byte W02
    .byte VOL, 80
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W02
    .byte VOL, 24
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W02
    .byte VOL, 80
    .byte N04, Cs5
    .byte N76, Dn5
    .byte VOL, 24
    .byte N24, Dn5
    .byte TIE, Dn5
    .byte W02
    .byte VOL, 80
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte VOL, 24
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte VOL, 80
    .byte N96, Gn4
    .byte TIE, Gn4
    .byte W84
    .byte W02
    .byte VOL, 24
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W02
    .byte VOL, 80
    .byte N24, En4
    .byte TIE, En4
    .byte W02
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte N07, Gn4
    .byte VOL, 24
    .byte N08, Gn4
    .byte VOL, 80
    .byte N04, Fs4
    .byte N76, Gn4
    .byte VOL, 24
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W02
    .byte VOL, 80
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte VOL, 24
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte VOL, 80
    .byte N04, En4
    .byte N48, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte N32, En4
    .byte TIE, En4
    .byte W01
    .byte N05, Fn4
    .byte N04, En4
    .byte N14, Dn4
    .byte N14, Cn4
    .byte VOL, 24
    .byte N14, Cn4
    .byte VOL, 80
    .byte N04, Cs4
    .byte N96, Dn4
    .byte TIE, Dn4
    .byte W96
    .byte W01
    .byte VOL, 24
    .byte N36, Dn4
    .byte TIE, Dn4
    .byte W03
    .byte VOL, 80
    .byte N04, Fs4
    .byte N11, Gn4
    .byte N07, Fn4
    .byte VOL, 24
    .byte N08, Fn4
    .byte VOL, 64
    .byte N64, En4
    .byte TIE, En4
    .byte W01
    .byte VOL, 24
    .byte N24, En4
    .byte TIE, En4
    .byte W02
    .byte VOL, 80
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W02
    .byte VOL, 24
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W02
    .byte VOL, 80
    .byte N04, Cs5
    .byte N76, Dn5
    .byte VOL, 24
    .byte N24, Dn5
    .byte TIE, Dn5
    .byte W02
    .byte VOL, 80
    .byte N24, En5
    .byte TIE, En5
    .byte W02
    .byte VOL, 24
    .byte N24, En5
    .byte TIE, En5
    .byte W02
    .byte VOL, 80
    .byte N96, Gn4
    .byte TIE, Gn4
    .byte W84
    .byte W02
    .byte VOL, 24
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W02
    .byte VOL, 80
    .byte N24, En4
    .byte TIE, En4
    .byte W02
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte N07, Gn4
    .byte VOL, 24
    .byte N08, Gn4
    .byte VOL, 80
    .byte N04, Gn4
    .byte N24, Gs4
    .byte TIE, Gs4
    .byte W01
    .byte VOL, 24
    .byte N14, Gs4
    .byte VOL, 80
    .byte N14, Cn5
    .byte VOL, 24
    .byte N14, Cn5
    .byte VOL, 80
    .byte N04, Cs5
    .byte N11, Dn5
    .byte N14, Cn5
    .byte VOL, 24
    .byte N14, Cn5
    .byte VOL, 80
    .byte N04, Fs5
    .byte N48, Gn5
    .byte TIE, Gn5
    .byte W02
    .byte N24, Fn5
    .byte TIE, Fn5
    .byte W02
    .byte VOL, 24
    .byte N24, Fn5
    .byte TIE, Fn5
    .byte W02
    .byte VOL, 80
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte N24, Dn5
    .byte TIE, Dn5
    .byte W02
    .byte VOL, 24
    .byte N24, Dn5
    .byte TIE, Dn5
    .byte W02
    .byte VOL, 80
    .byte N04, Ds5
    .byte N96, En5
    .byte TIE, En5
    .byte W32
    .byte VOL, 24
    .byte N24, En5
    .byte TIE, En5
    .byte W02
    .byte VOL, 80
    .byte N04, Ds5
    .byte N11, En5
    .byte VOL, 24
    .byte N24, En5
    .byte TIE, En5
    .byte W02
    .byte VOL, 80
    .byte N24, Fn5
    .byte TIE, Fn5
    .byte W02
    .byte VOL, 24
    .byte N24, Fn5
    .byte TIE, Fn5
    .byte W02
    .byte VOL, 80
    .byte N24, Gn5
    .byte TIE, Gn5
    .byte W02
    .byte VOL, 24
    .byte N24, Gn5
    .byte TIE, Gn5
    .byte W02
    .byte VOL, 80
    .byte N04, Gs5
    .byte N96, An5
    .byte TIE, An5
    .byte W32
    .byte VOL, 24
    .byte N24, An5
    .byte TIE, An5
    .byte W02
    .byte VOL, 80
    .byte N04, Gs5
    .byte N11, An5
    .byte VOL, 24
    .byte N14, An5
    .byte VOL, 80
    .byte N14, Gn5
    .byte VOL, 24
    .byte N14, Gn5
    .byte VOL, 80
    .byte N14, Fn5
    .byte VOL, 24
    .byte N14, Fn5
    .byte VOL, 80
    .byte N04, Fs5
    .byte N96, Gn5
    .byte TIE, Gn5
    .byte W32
    .byte VOL, 24
    .byte N24, Gn5
    .byte TIE, Gn5
    .byte W02
    .byte VOL, 80
    .byte N04, Fs5
    .byte N11, Gn5
    .byte VOL, 24
    .byte N14, Gn5
    .byte VOL, 80
    .byte N14, Fn5
    .byte VOL, 24
    .byte N14, Fn5
    .byte VOL, 80
    .byte N14, En5
    .byte VOL, 24
    .byte N14, En5
    .byte VOL, 80
    .byte N07, En5
    .byte N08, Fn5
    .byte N14, En5
    .byte N07, An4
    .byte VOL, 24
    .byte N08, An4
    .byte VOL, 80
    .byte N07, Cn5
    .byte VOL, 24
    .byte N08, Cn5
    .byte VOL, 80
    .byte N07, Fn4
    .byte VOL, 24
    .byte N14, Fn4
    .byte W08
    .byte VOL, 80
    .byte N14, An4
    .byte N07, Cn5
    .byte VOL, 24
    .byte N08, Cn5
    .byte VOL, 80
    .byte N04, Ds5
    .byte N24, En5
    .byte TIE, En5
    .byte W01
    .byte N07, Fn5
    .byte VOL, 24
    .byte N08, Fn5
    .byte VOL, 80
    .byte N07, En5
    .byte VOL, 24
    .byte N08, En5
    .byte VOL, 80
    .byte N07, Cn5
    .byte VOL, 24
    .byte N14, Cn5
    .byte W08
    .byte VOL, 80
    .byte N04, Cs5
    .byte N24, Dn5
    .byte TIE, Dn5
    .byte W01
    .byte N07, Cs5
    .byte N08, Cn5
    .byte N14, Bn4
    .byte N07, Cn5
    .byte VOL, 24
    .byte N08, Cn5
    .byte VOL, 80
    .byte N07, Gn5
    .byte VOL, 24
    .byte N08, Gn5
    .byte VOL, 80
    .byte N78, En5
    .byte VOL, 24
    .byte N24, En5
    .byte TIE, En5
    .byte W02
    .byte VOL, 80
    .byte N04, Ds5
    .byte N11, En5
    .byte VOL, 24
    .byte N24, En5
    .byte TIE, En5
    .byte W02
    .byte VOL, 80
    .byte N24, Fn5
    .byte TIE, Fn5
    .byte W02
    .byte VOL, 24
    .byte N24, Fn5
    .byte TIE, Fn5
    .byte W02
    .byte VOL, 80
    .byte N24, Gn5
    .byte TIE, Gn5
    .byte W02
    .byte VOL, 24
    .byte N24, Gn5
    .byte TIE, Gn5
    .byte W02
    .byte VOL, 80
    .byte N04, Gs5
    .byte N96, An5
    .byte TIE, An5
    .byte W32
    .byte VOL, 24
    .byte N24, An5
    .byte TIE, An5
    .byte W02
    .byte VOL, 80
    .byte N04, Gs5
    .byte N11, An5
    .byte VOL, 24
    .byte N14, An5
    .byte VOL, 80
    .byte N14, Gn5
    .byte VOL, 24
    .byte N14, Gn5
    .byte VOL, 80
    .byte N14, Fn5
    .byte VOL, 24
    .byte N14, Fn5
    .byte VOL, 80
    .byte N04, Fs5
    .byte N60, Gn5
    .byte TIE, Gn5
    .byte W03
    .byte VOL, 24
    .byte N24, Gn5
    .byte TIE, Gn5
    .byte W02
    .byte VOL, 80
    .byte N24, Gn5
    .byte TIE, Gn5
    .byte W02
    .byte N07, An5
    .byte VOL, 24
    .byte N08, An5
    .byte VOL, 80
    .byte N07, Bn5
    .byte VOL, 24
    .byte N08, Bn5
    .byte VOL, 80
    .byte N04, Bn5
    .byte N11, Cn6
    .byte VOL, 24
    .byte N14, Cn6
    .byte VOL, 80
    .byte N04, Fs5
    .byte N11, Gn5
    .byte VOL, 24
    .byte N14, Gn5
    .byte VOL, 80
    .byte N14, Fn5
    .byte VOL, 24
    .byte N14, Fn5
    .byte VOL, 80
    .byte N14, En5
    .byte VOL, 24
    .byte N14, En5
    .byte VOL, 80
    .byte N04, En5
    .byte N24, Fn5
    .byte TIE, Fn5
    .byte W01
    .byte N14, En5
    .byte N07, Cn5
    .byte VOL, 24
    .byte N08, Cn5
    .byte VOL, 80
    .byte N07, An4
    .byte VOL, 24
    .byte N08, An4
    .byte W14
    .byte VOL, 80
    .byte N14, Cn5
    .byte N07, An4
    .byte VOL, 24
    .byte N08, An4
    .byte VOL, 80
    .byte N04, En5
    .byte N24, Fn5
    .byte TIE, Fn5
    .byte W01
    .byte N14, En5
    .byte N07, Cn5
    .byte VOL, 24
    .byte N08, Cn5
    .byte VOL, 80
    .byte N07, Gs4
    .byte VOL, 24
    .byte N08, Gs4
    .byte W14
    .byte VOL, 80
    .byte N07, Cn5
    .byte VOL, 24
    .byte N08, Cn5
    .byte W14
    .byte VOL, 80
    .byte N04, Fs5
    .byte N96, Gn5
    .byte TIE, Gn5
    .byte W32
    .byte VOL, 24
    .byte N24, Gn5
    .byte TIE, Gn5
    .byte W02
    .byte VOL, 64
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W02
    .byte VOL, 16
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W02
    .byte VOL, 64
    .byte N24, An3
    .byte TIE, An3
    .byte W02
    .byte VOL, 16
    .byte N24, An3
    .byte TIE, An3
    .byte W02
    .byte VOL, 64
    .byte N24, Bn3
    .byte TIE, Bn3
    .byte W02
    .byte VOL, 80
    .byte N04, Gn3
    .byte N04, An3
    .byte N04, Bn3
    .byte N05, Cn4
    .byte N04, Dn4
    .byte N04, En4
    .byte N04, Fn4
    .byte N05, Gn4
    .byte VOL, 80
    .byte N04, Ds4
    .byte N11, En4
    .byte N07, Fn4
    .byte VOL, 24
    .byte N08, Fn4
    .byte VOL, 80
    .byte N06, Gn4
    .byte VOL, 24
    .byte N09, Gn4
    .byte VOL, 80
    .byte N04, Cs5
    .byte N24, Dn5
    .byte TIE, Dn5
    .byte W01
    .byte N07, Cn5
    .byte VOL, 24
    .byte N14, Cn5
    .byte W08
    .byte VOL, 80
    .byte N96, Gn4
    .byte TIE, Gn4
    .byte W96
    .byte W96
    .byte W11
    .byte VOL, 24
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W02
    .byte VOL, 80
    .byte N04, Ds4
    .byte N11, En4
    .byte N06, Fn4
    .byte VOL, 24
    .byte N09, Fn4
    .byte VOL, 80
    .byte N06, Gn4
    .byte VOL, 24
    .byte N09, Gn4
    .byte VOL, 80
    .byte N04, Gs4
    .byte N24, An4
    .byte TIE, An4
    .byte W01
    .byte VOL, 24
    .byte N14, An4
    .byte VOL, 80
    .byte N14, Cn4
    .byte VOL, 24
    .byte N14, Cn4
    .byte VOL, 80
    .byte N04, Cs4
    .byte N11, Dn4
    .byte N14, Cn4
    .byte VOL, 24
    .byte N14, Cn4
    .byte VOL, 80
    .byte N04, Fs4
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W01
    .byte VOL, 24
    .byte N14, Gn4
    .byte VOL, 80
    .byte N04, Ds4
    .byte N11, En4
    .byte VOL, 24
    .byte N14, En4
    .byte VOL, 80
    .byte N14, Dn4
    .byte N14, Cn4
    .byte VOL, 24
    .byte N14, Cn4
    .byte VOL, 80
    .byte N04, Cs4
    .byte N96, Dn4
    .byte TIE, Dn4
    .byte W96
    .byte W01
    .byte VOL, 24
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte VOL, 64
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W02
    .byte N07, An3
    .byte VOL, 16
    .byte N08, An3
    .byte VOL, 64
    .byte N07, Bn3
    .byte VOL, 16
    .byte N08, Bn3
    .byte VOL, 80
    .byte N04, Ds4
    .byte N11, En4
    .byte N07, Fn4
    .byte VOL, 24
    .byte N08, Fn4
    .byte VOL, 80
    .byte N06, Gn4
    .byte VOL, 24
    .byte N09, Gn4
    .byte VOL, 80
    .byte N04, Cs5
    .byte N24, Dn5
    .byte TIE, Dn5
    .byte W01
    .byte N07, Cn5
    .byte VOL, 24
    .byte N14, Cn5
    .byte W08
    .byte VOL, 80
    .byte N96, Gn4
    .byte TIE, Gn4
    .byte W96
    .byte W96
    .byte W11
    .byte VOL, 24
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W02
    .byte VOL, 80
    .byte N04, Ds4
    .byte N11, En4
    .byte N06, Fn4
    .byte VOL, 24
    .byte N09, Fn4
    .byte VOL, 80
    .byte N06, Gn4
    .byte VOL, 24
    .byte N09, Gn4
    .byte VOL, 80
    .byte N04, Gn4
    .byte N24, Gs4
    .byte TIE, Gs4
    .byte W01
    .byte VOL, 24
    .byte N14, Gs4
    .byte VOL, 80
    .byte N14, Cn5
    .byte VOL, 24
    .byte N14, Cn5
    .byte VOL, 80
    .byte N04, Cs5
    .byte N11, Dn5
    .byte N14, Cn5
    .byte VOL, 24
    .byte N14, Cn5
    .byte VOL, 80
    .byte N04, Fs5
    .byte N48, Gn5
    .byte TIE, Gn5
    .byte W02
    .byte N24, Fn5
    .byte TIE, Fn5
    .byte W02
    .byte VOL, 24
    .byte N24, Fn5
    .byte TIE, Fn5
    .byte W02
    .byte VOL, 80
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte N24, Dn5
    .byte TIE, Dn5
    .byte W02
    .byte VOL, 24
    .byte N24, Dn5
    .byte TIE, Dn5
    .byte W02
    .byte VOL, 80
    .byte N04, Ds5
    .byte N76, En5
    .byte VOL, 24
    .byte N24, En5
    .byte TIE, En5
    .byte W02
    .byte VOL, 80
    .byte N24, Fn5
    .byte TIE, Fn5
    .byte W02
    .byte N06, Gn5
    .byte VOL, 24
    .byte N09, Gn5
    .byte VOL, 80
    .byte N78, En5
    .byte VOL, 24
    .byte N24, En5
    .byte TIE, En5
    .byte W02
    .byte VOL, 80
    .byte N24, Fn5
    .byte TIE, Fn5
    .byte W02
    .byte N06, Gn5
    .byte VOL, 24
    .byte N09, Gn5
    .byte VOL, 80
    .byte N78, Cn5
    .byte VOL, 24
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte VOL, 80
    .byte N07, An4
    .byte VOL, 24
    .byte N14, An4
    .byte W08
    .byte VOL, 80
    .byte N04, Cs5
    .byte N48, Dn5
    .byte TIE, Dn5
    .byte W02
    .byte VOL, 24
    .byte N24, Dn5
    .byte TIE, Dn5
    .byte W02
    .byte VOL, 80
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte VOL, 24
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte VOL, 80
    .byte N24, Gs4
    .byte TIE, Gs4
    .byte W02
    .byte VOL, 24
    .byte N24, Gs4
    .byte TIE, Gs4
    .byte W02
    .byte VOL, 80
    .byte N04, Fs4
    .byte N60, Gn4
    .byte TIE, Gn4
    .byte W03
    .byte VOL, 24
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W02
    .byte VOL, 80
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W02
    .byte N06, An4
    .byte VOL, 24
    .byte N09, An4
    .byte VOL, 80
    .byte N06, Bn4
    .byte VOL, 24
    .byte N09, Bn4
    .byte VOL, 80
    .byte N04, Bn4
    .byte N56, Cn5
    .byte TIE, Cn5
    .byte W01
    .byte VOL, 24
    .byte N14, Cn5
    .byte W08
    .byte VOL, 80
    .byte N04, Bn4
    .byte N11, Cn5
    .byte N06, Dn5
    .byte VOL, 24
    .byte N09, Dn5
    .byte VOL, 80
    .byte N06, En5
    .byte VOL, 24
    .byte N09, En5
    .byte VOL, 80
    .byte N52, Fn5
    .byte N24, En5
    .byte TIE, En5
    .byte W02
    .byte N07, Cn5
    .byte VOL, 24
    .byte N14, Cn5
    .byte W08
    .byte VOL, 80
    .byte N07, An4
    .byte VOL, 24
    .byte N14, An4
    .byte W08
    .byte VOL, 80
    .byte N04, Bn4
    .byte N56, Cn5
    .byte TIE, Cn5
    .byte W01
    .byte VOL, 24
    .byte N14, Cn5
    .byte W08
    .byte VOL, 80
    .byte N04, Cs5
    .byte N48, Dn5
    .byte TIE, Dn5
    .byte W02
    .byte VOL, 24
    .byte N24, Dn5
    .byte TIE, Dn5
    .byte W02
    .byte VOL, 80
    .byte N96, Cn5
    .byte TIE, Cn5
    .byte W96
    .byte W96
    .byte W60
    .byte W03
    .byte VOL, 24
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte VOL, 64
    .byte N24, An3
    .byte TIE, An3
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W02
    .byte VOL, 24
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W02
    .byte VOL, 64
    .byte N24, An3
    .byte TIE, An3
    .byte W02
    .byte N24, Bn3
    .byte TIE, Bn3
    .byte W02
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 24
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte W36
    .byte W03
    .byte VOL, 64
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W02
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, An3
    .byte TIE, An3
    .byte W02
    .byte VOL, 24
    .byte N24, An3
    .byte TIE, An3
    .byte W02
    .byte W36
    .byte W03
    .byte VOL, 64
    .byte N24, Bn3
    .byte TIE, Bn3
    .byte W02
    .byte VOL, 24
    .byte N24, Bn3
    .byte TIE, Bn3
    .byte W02
    .byte VOL, 64
    .byte N24, An3
    .byte TIE, An3
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 24
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W52
    .byte VOL, 64
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W02
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte N36, An3
    .byte TIE, An3
    .byte W03
    .byte N24, An3
    .byte TIE, An3
    .byte W02
    .byte VOL, 24
    .byte N24, An3
    .byte TIE, An3
    .byte W02
    .byte VOL, 64
    .byte N24, An3
    .byte TIE, An3
    .byte W02
    .byte VOL, 24
    .byte N24, An3
    .byte TIE, An3
    .byte W02
    .byte VOL, 64
    .byte N24, Bn3
    .byte TIE, Bn3
    .byte W02
    .byte VOL, 80
    .byte N04, Fs4
    .byte N11, Gn4
    .byte N07, Fn4
    .byte VOL, 24
    .byte N08, Fn4
    .byte VOL, 64
    .byte N64, En4
    .byte TIE, En4
    .byte W01
    .byte VOL, 24
    .byte N24, En4
    .byte TIE, En4
    .byte W02
    .byte VOL, 80
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W02
    .byte VOL, 24
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W02
    .byte VOL, 80
    .byte N04, Cs5
    .byte N76, Dn5
    .byte VOL, 24
    .byte N24, Dn5
    .byte TIE, Dn5
    .byte W02
    .byte VOL, 80
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte VOL, 24
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte VOL, 80
    .byte N96, Gn4
    .byte TIE, Gn4
    .byte W84
    .byte W02
    .byte VOL, 24
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W02
    .byte VOL, 80
    .byte N24, En4
    .byte TIE, En4
    .byte W02
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte N07, Gn4
    .byte VOL, 24
    .byte N08, Gn4
    .byte VOL, 80
    .byte N04, Fs4
    .byte N76, Gn4
    .byte VOL, 24
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W02
    .byte VOL, 80
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte VOL, 24
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte VOL, 80
    .byte N04, En4
    .byte N48, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte N32, En4
    .byte TIE, En4
    .byte W01
    .byte N05, Fn4
    .byte N04, En4
    .byte N14, Dn4
    .byte N14, Cn4
    .byte VOL, 24
    .byte N14, Cn4
    .byte VOL, 80
    .byte N04, Cs4
    .byte N96, Dn4
    .byte TIE, Dn4
    .byte W96
    .byte W01
    .byte VOL, 24
    .byte N36, Dn4
    .byte TIE, Dn4
    .byte W03
    .byte VOL, 80
    .byte N04, Fs4
    .byte N11, Gn4
    .byte N07, Fn4
    .byte VOL, 24
    .byte N08, Fn4
    .byte VOL, 64
    .byte N64, En4
    .byte TIE, En4
    .byte W01
    .byte VOL, 24
    .byte N24, En4
    .byte TIE, En4
    .byte W02
    .byte VOL, 80
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W02
    .byte VOL, 24
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W02
    .byte VOL, 80
    .byte N04, Cs5
    .byte N76, Dn5
    .byte VOL, 24
    .byte N24, Dn5
    .byte TIE, Dn5
    .byte W02
    .byte VOL, 80
    .byte N24, En5
    .byte TIE, En5
    .byte W02
    .byte VOL, 24
    .byte N24, En5
    .byte TIE, En5
    .byte W02
    .byte VOL, 80
    .byte N96, Gn4
    .byte TIE, Gn4
    .byte W84
    .byte W02
    .byte VOL, 24
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W02
    .byte VOL, 80
    .byte N24, En4
    .byte TIE, En4
    .byte W02
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte N07, Gn4
    .byte VOL, 24
    .byte N08, Gn4
    .byte VOL, 80
    .byte N04, Gn4
    .byte N24, Gs4
    .byte TIE, Gs4
    .byte W01
    .byte VOL, 24
    .byte N14, Gs4
    .byte VOL, 80
    .byte N14, Cn5
    .byte VOL, 24
    .byte N14, Cn5
    .byte VOL, 80
    .byte N04, Cs5
    .byte N11, Dn5
    .byte N14, Cn5
    .byte VOL, 24
    .byte N14, Cn5
    .byte VOL, 80
    .byte N04, Fs5
    .byte N48, Gn5
    .byte TIE, Gn5
    .byte W02
    .byte N24, Fn5
    .byte TIE, Fn5
    .byte W02
    .byte VOL, 24
    .byte N24, Fn5
    .byte TIE, Fn5
    .byte W02
    .byte VOL, 80
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte N24, Dn5
    .byte TIE, Dn5
    .byte W02
    .byte VOL, 24
    .byte N24, Dn5
    .byte TIE, Dn5
    .byte W02
    .byte VOL, 80
    .byte N04, Ds5
    .byte N96, En5
    .byte TIE, En5
    .byte W32
    .byte VOL, 24
    .byte N24, En5
    .byte TIE, En5
    .byte W02
    .byte VOL, 80
    .byte N04, Ds5
    .byte N11, En5
    .byte VOL, 24
    .byte N24, En5
    .byte TIE, En5
    .byte W02
    .byte VOL, 80
    .byte N24, Fn5
    .byte TIE, Fn5
    .byte W02
    .byte VOL, 24
    .byte N24, Fn5
    .byte TIE, Fn5
    .byte W02
    .byte VOL, 80
    .byte N24, Gn5
    .byte TIE, Gn5
    .byte W02
    .byte VOL, 24
    .byte N24, Gn5
    .byte TIE, Gn5
    .byte W02
    .byte VOL, 80
    .byte N04, Gs5
    .byte N96, An5
    .byte TIE, An5
    .byte W32
    .byte VOL, 24
    .byte N24, An5
    .byte TIE, An5
    .byte W02
    .byte VOL, 80
    .byte N04, Gs5
    .byte N11, An5
    .byte VOL, 24
    .byte N14, An5
    .byte VOL, 80
    .byte N14, Gn5
    .byte VOL, 24
    .byte N14, Gn5
    .byte VOL, 80
    .byte N14, Fn5
    .byte VOL, 24
    .byte N14, Fn5
    .byte VOL, 80
    .byte N04, Fs5
    .byte N96, Gn5
    .byte TIE, Gn5
    .byte W32
    .byte VOL, 24
    .byte N24, Gn5
    .byte TIE, Gn5
    .byte W02
    .byte VOL, 80
    .byte N04, Fs5
    .byte N11, Gn5
    .byte VOL, 24
    .byte N14, Gn5
    .byte VOL, 80
    .byte N14, Fn5
    .byte VOL, 24
    .byte N14, Fn5
    .byte VOL, 80
    .byte N14, En5
    .byte VOL, 24
    .byte N14, En5
    .byte VOL, 80
    .byte N07, En5
    .byte N08, Fn5
    .byte N14, En5
    .byte N07, An4
    .byte VOL, 24
    .byte N08, An4
    .byte VOL, 80
    .byte N07, Cn5
    .byte VOL, 24
    .byte N08, Cn5
    .byte VOL, 80
    .byte N07, Fn4
    .byte VOL, 24
    .byte N14, Fn4
    .byte W08
    .byte VOL, 80
    .byte N14, An4
    .byte N07, Cn5
    .byte VOL, 24
    .byte N08, Cn5
    .byte VOL, 80
    .byte N04, Ds5
    .byte N24, En5
    .byte TIE, En5
    .byte W01
    .byte N07, Fn5
    .byte VOL, 24
    .byte N08, Fn5
    .byte VOL, 80
    .byte N07, En5
    .byte VOL, 24
    .byte N08, En5
    .byte VOL, 80
    .byte N07, Cn5
    .byte VOL, 24
    .byte N14, Cn5
    .byte W08
    .byte VOL, 80
    .byte N04, Cs5
    .byte N24, Dn5
    .byte TIE, Dn5
    .byte W01
    .byte N07, Cs5
    .byte N08, Cn5
    .byte N14, Bn4
    .byte N07, Cn5
    .byte VOL, 24
    .byte N08, Cn5
    .byte VOL, 80
    .byte N07, Gn5
    .byte VOL, 24
    .byte N08, Gn5
    .byte VOL, 80
    .byte N78, En5
    .byte VOL, 24
    .byte N24, En5
    .byte TIE, En5
    .byte W02
    .byte VOL, 80
    .byte N04, Ds5
    .byte N11, En5
    .byte VOL, 24
    .byte N24, En5
    .byte TIE, En5
    .byte W02
    .byte VOL, 80
    .byte N24, Fn5
    .byte TIE, Fn5
    .byte W02
    .byte VOL, 24
    .byte N24, Fn5
    .byte TIE, Fn5
    .byte W02
    .byte VOL, 80
    .byte N24, Gn5
    .byte TIE, Gn5
    .byte W02
    .byte VOL, 24
    .byte N24, Gn5
    .byte TIE, Gn5
    .byte W02
    .byte VOL, 80
    .byte N04, Gs5
    .byte N96, An5
    .byte TIE, An5
    .byte W32
    .byte VOL, 24
    .byte N24, An5
    .byte TIE, An5
    .byte W02
    .byte VOL, 80
    .byte N04, Gs5
    .byte N11, An5
    .byte VOL, 24
    .byte N14, An5
    .byte VOL, 80
    .byte N14, Gn5
    .byte VOL, 24
    .byte N14, Gn5
    .byte VOL, 80
    .byte N14, Fn5
    .byte VOL, 24
    .byte N14, Fn5
    .byte VOL, 80
    .byte N04, Fs5
    .byte N60, Gn5
    .byte TIE, Gn5
    .byte W03
    .byte VOL, 24
    .byte N24, Gn5
    .byte TIE, Gn5
    .byte W02
    .byte VOL, 80
    .byte N24, Gn5
    .byte TIE, Gn5
    .byte W02
    .byte N07, An5
    .byte VOL, 24
    .byte N08, An5
    .byte VOL, 80
    .byte N07, Bn5
    .byte VOL, 24
    .byte N08, Bn5
    .byte VOL, 80
    .byte N04, Bn5
    .byte N11, Cn6
    .byte VOL, 24
    .byte N14, Cn6
    .byte VOL, 80
    .byte N04, Fs5
    .byte N11, Gn5
    .byte VOL, 24
    .byte N14, Gn5
    .byte VOL, 80
    .byte N14, Fn5
    .byte VOL, 24
    .byte N14, Fn5
    .byte VOL, 80
    .byte N14, En5
    .byte VOL, 24
    .byte N14, En5
    .byte VOL, 80
    .byte N04, En5
    .byte N24, Fn5
    .byte TIE, Fn5
    .byte W01
    .byte N14, En5
    .byte N07, Cn5
    .byte VOL, 24
    .byte N08, Cn5
    .byte VOL, 80
    .byte N07, An4
    .byte VOL, 24
    .byte N08, An4
    .byte W14
    .byte VOL, 80
    .byte N14, Cn5
    .byte N07, An4
    .byte VOL, 24
    .byte N08, An4
    .byte VOL, 80
    .byte N04, En5
    .byte N24, Fn5
    .byte TIE, Fn5
    .byte W01
    .byte N14, En5
    .byte N07, Cn5
    .byte VOL, 24
    .byte N08, Cn5
    .byte VOL, 80
    .byte N07, Gs4
    .byte VOL, 24
    .byte N08, Gs4
    .byte W14
    .byte VOL, 80
    .byte N07, Cn5
    .byte VOL, 24
    .byte N08, Cn5
    .byte W14
    .byte VOL, 80
    .byte N04, Fs5
    .byte N96, Gn5
    .byte TIE, Gn5
    .byte W32
    .byte VOL, 24
    .byte N24, Gn5
    .byte TIE, Gn5
    .byte W02
    .byte VOL, 64
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W02
    .byte VOL, 16
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W02
    .byte VOL, 64
    .byte N24, An3
    .byte TIE, An3
    .byte W02
    .byte VOL, 16
    .byte N24, An3
    .byte TIE, An3
    .byte W02
    .byte VOL, 64
    .byte N24, Bn3
    .byte TIE, Bn3
    .byte W02
    .byte VOL, 80
    .byte N04, Gn3
    .byte N04, An3
    .byte N04, Bn3
    .byte N05, Cn4
    .byte N04, Dn4
    .byte N04, En4
    .byte N04, Fn4
    .byte N05, Gn4
    .byte VOL, 80
    .byte N04, Ds4
    .byte N11, En4
    .byte N07, Fn4
    .byte VOL, 24
    .byte N08, Fn4
    .byte VOL, 80
    .byte N06, Gn4
    .byte VOL, 24
    .byte N09, Gn4
    .byte VOL, 80
    .byte N04, Cs5
    .byte N24, Dn5
    .byte TIE, Dn5
    .byte W01
    .byte N07, Cn5
    .byte VOL, 24
    .byte N14, Cn5
    .byte W08
    .byte VOL, 80
    .byte N96, Gn4
    .byte TIE, Gn4
    .byte W96
    .byte W96
    .byte W11
    .byte VOL, 24
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W02
    .byte VOL, 80
    .byte N04, Ds4
    .byte N11, En4
    .byte N06, Fn4
    .byte VOL, 24
    .byte N09, Fn4
    .byte VOL, 80
    .byte N06, Gn4
    .byte VOL, 24
    .byte N09, Gn4
    .byte VOL, 80
    .byte N04, Gs4
    .byte N24, An4
    .byte TIE, An4
    .byte W01
    .byte VOL, 24
    .byte N14, An4
    .byte VOL, 80
    .byte N14, Cn4
    .byte VOL, 24
    .byte N14, Cn4
    .byte VOL, 80
    .byte N04, Cs4
    .byte N11, Dn4
    .byte N14, Cn4
    .byte VOL, 24
    .byte N14, Cn4
    .byte VOL, 80
    .byte N04, Fs4
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W01
    .byte VOL, 24
    .byte N14, Gn4
    .byte VOL, 80
    .byte N04, Ds4
    .byte N11, En4
    .byte VOL, 24
    .byte N14, En4
    .byte VOL, 80
    .byte N14, Dn4
    .byte N14, Cn4
    .byte VOL, 24
    .byte N14, Cn4
    .byte VOL, 80
    .byte N04, Cs4
    .byte N96, Dn4
    .byte TIE, Dn4
    .byte W96
    .byte W01
    .byte VOL, 24
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte VOL, 64
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W02
    .byte N07, An3
    .byte VOL, 16
    .byte N08, An3
    .byte VOL, 64
    .byte N07, Bn3
    .byte VOL, 16
    .byte N08, Bn3
    .byte VOL, 80
    .byte N04, Ds4
    .byte N11, En4
    .byte N07, Fn4
    .byte VOL, 24
    .byte N08, Fn4
    .byte VOL, 80
    .byte N06, Gn4
    .byte VOL, 24
    .byte N09, Gn4
    .byte VOL, 80
    .byte N04, Cs5
    .byte N24, Dn5
    .byte TIE, Dn5
    .byte W01
    .byte N07, Cn5
    .byte VOL, 24
    .byte N14, Cn5
    .byte W08
    .byte VOL, 80
    .byte N96, Gn4
    .byte TIE, Gn4
    .byte W96
    .byte W96
    .byte W11
    .byte VOL, 24
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W02
    .byte VOL, 80
    .byte N04, Ds4
    .byte N11, En4
    .byte N06, Fn4
    .byte VOL, 24
    .byte N09, Fn4
    .byte VOL, 80
    .byte N06, Gn4
    .byte VOL, 24
    .byte N09, Gn4
    .byte VOL, 80
    .byte N04, Gn4
    .byte N24, Gs4
    .byte TIE, Gs4
    .byte W01
    .byte VOL, 24
    .byte N14, Gs4
    .byte VOL, 80
    .byte N14, Cn5
    .byte VOL, 24
    .byte N14, Cn5
    .byte VOL, 80
    .byte N04, Cs5
    .byte N11, Dn5
    .byte N14, Cn5
    .byte VOL, 24
    .byte N14, Cn5
    .byte VOL, 80
    .byte N04, Fs5
    .byte N48, Gn5
    .byte TIE, Gn5
    .byte W02
    .byte N24, Fn5
    .byte TIE, Fn5
    .byte W02
    .byte VOL, 24
    .byte N24, Fn5
    .byte TIE, Fn5
    .byte W02
    .byte VOL, 80
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte N24, Dn5
    .byte TIE, Dn5
    .byte W02
    .byte VOL, 24
    .byte N24, Dn5
    .byte TIE, Dn5
    .byte W02
    .byte VOL, 80
    .byte N04, Dn5
    .byte N76, Ds5
    .byte VOL, 24
    .byte N24, Ds5
    .byte TIE, Ds5
    .byte W02
    .byte VOL, 80
    .byte N24, Dn5
    .byte TIE, Dn5
    .byte W02
    .byte N07, Cn5
    .byte VOL, 24
    .byte N08, Cn5
    .byte VOL, 80
    .byte N04, En5
    .byte N60, Fn5
    .byte TIE, Fn5
    .byte W03
    .byte VOL, 24
    .byte N24, Fn5
    .byte TIE, Fn5
    .byte W02
    .byte VOL, 80
    .byte N24, Ds5
    .byte TIE, Ds5
    .byte W02
    .byte N24, Fn5
    .byte TIE, Fn5
    .byte W02
    .byte VOL, 24
    .byte N24, Fn5
    .byte TIE, Fn5
    .byte W02
    .byte VOL, 80
    .byte N04, Fs5
    .byte N76, Gn5
    .byte VOL, 72
    .byte N07, En3
    .byte N08, An3
    .byte N07, Cn4
    .byte N08, An3
    .byte N07, Gn3
    .byte N08, Cn4
    .byte N07, Fn4
    .byte N08, Dn4
    .byte N96, En4
    .byte TIE, En4
    .byte W44
    .byte W03
    .byte VOL, 24
    .byte N36, En4
    .byte TIE, En4
    .byte W03
    .byte FINE

mus_tcg_credits_tcg1_2:
	.byte KEYSH, mus_tcg_credits_tcg1_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
    .byte VOICE, 5
    .byte VOL, 24
    .byte N24, An3
    .byte TIE, An3
    .byte W02
    .byte VOL, 56
    .byte N44, An3
    .byte TIE, An3
    .byte W02
    .byte VOL, 16
    .byte N08, An3
    .byte VOL, 56
    .byte N24, Bn3
    .byte TIE, Bn3
    .byte W02
    .byte VOL, 64
    .byte N44, Bn3
    .byte TIE, Bn3
    .byte W02
    .byte VOL, 24
    .byte N08, Bn3
    .byte VOL, 40
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 72
    .byte N44, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 24
    .byte N08, Cn4
    .byte VOL, 72
    .byte N52, Dn4
    .byte VOL, 24
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte VOL, 72
    .byte N24, En4
    .byte TIE, En4
    .byte W02
    .byte VOL, 24
    .byte N24, En4
    .byte TIE, En4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte N24, En4
    .byte TIE, En4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 72
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte VOL, 24
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 72
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W02
    .byte VOL, 24
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W02
    .byte VOL, 72
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 72
    .byte N24, En4
    .byte TIE, En4
    .byte W02
    .byte VOL, 24
    .byte N24, En4
    .byte TIE, En4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte N24, En4
    .byte TIE, En4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 72
    .byte N24, An3
    .byte TIE, An3
    .byte W02
    .byte VOL, 24
    .byte N24, An3
    .byte TIE, An3
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 72
    .byte N24, Bn3
    .byte TIE, Bn3
    .byte W02
    .byte VOL, 24
    .byte N24, Bn3
    .byte TIE, Bn3
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte N24, En4
    .byte TIE, En4
    .byte W02
    .byte VOL, 24
    .byte N24, En4
    .byte TIE, En4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte N24, En4
    .byte TIE, En4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 72
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte VOL, 24
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 72
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W02
    .byte VOL, 24
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W02
    .byte VOL, 72
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 72
    .byte N24, En4
    .byte TIE, En4
    .byte W02
    .byte VOL, 24
    .byte N24, En4
    .byte TIE, En4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte N24, En4
    .byte TIE, En4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 72
    .byte N04, En4
    .byte N36, Fn4
    .byte TIE, Fn4
    .byte W01
    .byte N24, En4
    .byte TIE, En4
    .byte W02
    .byte VOL, 24
    .byte N24, En4
    .byte TIE, En4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 24
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 72
    .byte N52, Dn4
    .byte VOL, 72
    .byte VOICE, 5
    .byte W36
    .byte W03
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte W36
    .byte W03
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte W36
    .byte W03
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte W24
    .byte W02
    .byte W36
    .byte W03
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte W24
    .byte W02
    .byte W36
    .byte W03
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W36
    .byte W03
    .byte VOICE, 6
    .byte VOL, 56
    .byte N04, Fs5
    .byte N11, Gn5
    .byte VOICE, 5
    .byte VOL, 72
    .byte N14, Cn4
    .byte VOICE, 6
    .byte VOL, 56
    .byte N06, En5
    .byte VOL, 16
    .byte N09, En5
    .byte VOL, 56
    .byte N04, En5
    .byte N11, Fn5
    .byte N06, En5
    .byte VOL, 16
    .byte N09, En5
    .byte VOICE, 5
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOICE, 6
    .byte VOL, 56
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W02
    .byte W36
    .byte W03
    .byte VOICE, 5
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte W36
    .byte W03
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte W36
    .byte W03
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte W36
    .byte W03
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte W36
    .byte W03
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte W36
    .byte W03
    .byte VOICE, 6
    .byte VOL, 56
    .byte N04, En4
    .byte N11, Fn4
    .byte N06, An4
    .byte VOL, 16
    .byte N09, An4
    .byte VOL, 56
    .byte N06, Cn5
    .byte VOL, 16
    .byte N09, Cn5
    .byte VOL, 56
    .byte N06, En5
    .byte VOL, 16
    .byte N09, En5
    .byte VOL, 72
    .byte VOICE, 5
    .byte N14, Cn4
    .byte VOICE, 6
    .byte VOL, 56
    .byte N04, En5
    .byte N24, Fn5
    .byte TIE, Fn5
    .byte W01
    .byte N06, En5
    .byte N05, Fn5
    .byte N05, En5
    .byte VOICE, 5
    .byte VOL, 72
    .byte N14, Cn4
    .byte VOICE, 6
    .byte VOL, 56
    .byte N06, An4
    .byte VOL, 16
    .byte N09, An4
    .byte VOL, 56
    .byte N06, Cn5
    .byte VOL, 16
    .byte N09, Cn5
    .byte VOL, 56
    .byte N04, Cs5
    .byte N11, Dn5
    .byte VOICE, 5
    .byte VOL, 72
    .byte N14, Cn4
    .byte W14
    .byte VOL, 64
    .byte N04, Bn3
    .byte N60, Cn4
    .byte TIE, Cn4
    .byte W03
    .byte W24
    .byte W02
    .byte N24, En4
    .byte TIE, En4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N04, As4
    .byte N76, Bn4
    .byte W24
    .byte W02
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte VOICE, 5
    .byte VOL, 72
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte VOL, 64
    .byte N78, En4
    .byte W24
    .byte W02
    .byte VOICE, 6
    .byte VOL, 56
    .byte N04, Fs5
    .byte N11, Gn5
    .byte VOICE, 5
    .byte VOL, 72
    .byte N14, Cn4
    .byte VOICE, 6
    .byte VOL, 56
    .byte N06, En5
    .byte VOL, 16
    .byte N09, En5
    .byte VOL, 56
    .byte N04, En5
    .byte N11, Fn5
    .byte N06, En5
    .byte VOL, 16
    .byte N09, En5
    .byte VOICE, 5
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOICE, 6
    .byte VOL, 56
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W02
    .byte VOICE, 5
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N04, En4
    .byte N36, Fn4
    .byte TIE, Fn4
    .byte W01
    .byte W24
    .byte W02
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Gs4
    .byte TIE, Gs4
    .byte W02
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N04, Dn5
    .byte N48, Ds5
    .byte TIE, Ds5
    .byte W02
    .byte VOL, 72
    .byte N24, Gs3
    .byte TIE, Gs3
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 64
    .byte N24, Gs4
    .byte TIE, Gs4
    .byte W02
    .byte N24, As4
    .byte TIE, As4
    .byte W02
    .byte VOL, 72
    .byte N24, Gs3
    .byte TIE, Gs3
    .byte W02
    .byte VOL, 64
    .byte N52, Cn5
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 64
    .byte N04, Fs4
    .byte N11, Gn4
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte N24, Bn4
    .byte TIE, Bn4
    .byte W02
    .byte N24, As4
    .byte TIE, As4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, As4
    .byte TIE, As4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, As4
    .byte TIE, As4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, As4
    .byte TIE, As4
    .byte W02
    .byte W24
    .byte W02
    .byte N52, Cn5
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 64
    .byte N24, An4
    .byte TIE, An4
    .byte W02
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N04, As4
    .byte N17, Bn4
    .byte W08
    .byte N04, As4
    .byte N11, Bn4
    .byte VOL, 72
    .byte N24, Bn3
    .byte TIE, Bn3
    .byte W02
    .byte VOL, 64
    .byte N24, Bn4
    .byte TIE, Bn4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, An4
    .byte TIE, An4
    .byte W02
    .byte VOL, 72
    .byte N24, Bn3
    .byte TIE, Bn3
    .byte W02
    .byte VOL, 64
    .byte N52, Bn4
    .byte VOL, 72
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 64
    .byte N24, Bn4
    .byte TIE, Bn4
    .byte W02
    .byte N24, Dn5
    .byte TIE, Dn5
    .byte W02
    .byte VOL, 72
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte VOL, 64
    .byte N04, Bn4
    .byte N11, Cn5
    .byte W24
    .byte W02
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N36, Cn5
    .byte TIE, Cn5
    .byte W03
    .byte N24, Dn5
    .byte TIE, Dn5
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N24, An4
    .byte TIE, An4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Bn4
    .byte TIE, Bn4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N24, An4
    .byte TIE, An4
    .byte W02
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W02
    .byte N24, An4
    .byte TIE, An4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N36, Cn5
    .byte TIE, Cn5
    .byte W03
    .byte N04, Bn4
    .byte N11, Cn5
    .byte N24, Bn4
    .byte TIE, Bn4
    .byte W02
    .byte N36, As4
    .byte TIE, As4
    .byte W03
    .byte N24, As4
    .byte TIE, As4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, As4
    .byte TIE, As4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, As4
    .byte TIE, As4
    .byte W02
    .byte W24
    .byte W02
    .byte N52, Cn5
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 64
    .byte N24, An4
    .byte TIE, An4
    .byte W02
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N04, As4
    .byte N17, Bn4
    .byte W08
    .byte N04, As4
    .byte N11, Bn4
    .byte VOL, 72
    .byte N24, Bn3
    .byte TIE, Bn3
    .byte W02
    .byte VOL, 64
    .byte N24, Bn4
    .byte TIE, Bn4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, An4
    .byte TIE, An4
    .byte W02
    .byte VOL, 72
    .byte N24, Bn3
    .byte TIE, Bn3
    .byte W02
    .byte VOL, 64
    .byte N52, Bn4
    .byte VOL, 72
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 64
    .byte N24, Bn4
    .byte TIE, Bn4
    .byte W02
    .byte N24, Dn5
    .byte TIE, Dn5
    .byte W02
    .byte N24, Gn5
    .byte TIE, Gn5
    .byte W02
    .byte N24, En5
    .byte TIE, En5
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N36, Cn5
    .byte TIE, Cn5
    .byte W03
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, An4
    .byte TIE, An4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N36, Cn5
    .byte TIE, Cn5
    .byte W03
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Gs4
    .byte TIE, Gs4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N04, Bn4
    .byte N60, Cn5
    .byte TIE, Cn5
    .byte W03
    .byte W24
    .byte W02
    .byte N24, An4
    .byte TIE, An4
    .byte W02
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N04, As4
    .byte N11, Bn4
    .byte W14
    .byte VOL, 72
    .byte N04, As3
    .byte N11, Bn3
    .byte VOL, 16
    .byte N14, Bn3
    .byte VOL, 72
    .byte N14, Cn4
    .byte VOL, 16
    .byte N14, Cn4
    .byte VOL, 72
    .byte N36, Dn4
    .byte TIE, Dn4
    .byte W03
    .byte VOL, 16
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte VOL, 64
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N36, Bn4
    .byte TIE, Bn4
    .byte W03
    .byte N24, An4
    .byte TIE, An4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N04, Ds4
    .byte N48, En4
    .byte TIE, En4
    .byte W02
    .byte VOL, 72
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte VOICE, 6
    .byte VOL, 56
    .byte N06, Gn5
    .byte VOL, 16
    .byte N09, Gn5
    .byte VOL, 56
    .byte N06, Fn5
    .byte N05, Gn5
    .byte N05, Fn5
    .byte N06, En5
    .byte VOL, 16
    .byte N09, En5
    .byte VOICE, 5
    .byte VOL, 72
    .byte N14, Dn4
    .byte VOICE, 6
    .byte VOL, 56
    .byte N06, Cn5
    .byte VOL, 16
    .byte N09, Cn5
    .byte VOL, 56
    .byte N14, Dn5
    .byte N06, En5
    .byte VOL, 16
    .byte N09, En5
    .byte VOL, 56
    .byte N06, Cn5
    .byte VOL, 16
    .byte N09, Cn5
    .byte VOL, 56
    .byte N64, En4
    .byte TIE, En4
    .byte W01
    .byte N06, Cn6
    .byte VOL, 16
    .byte N09, Cn6
    .byte VOL, 56
    .byte N14, Bn5
    .byte N06, Cn6
    .byte VOL, 16
    .byte N09, Cn6
    .byte VOL, 56
    .byte N06, Bn5
    .byte VOL, 16
    .byte N09, Bn5
    .byte VOL, 56
    .byte N06, Gn5
    .byte VOL, 16
    .byte N09, Gn5
    .byte VOICE, 5
    .byte VOL, 64
    .byte N04, Bn3
    .byte N11, Cn4
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte N24, En4
    .byte TIE, En4
    .byte W02
    .byte N36, Fn4
    .byte TIE, Fn4
    .byte W03
    .byte W24
    .byte W02
    .byte N24, An3
    .byte TIE, An3
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Bn3
    .byte TIE, Bn3
    .byte W02
    .byte N24, An3
    .byte TIE, An3
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N36, En4
    .byte TIE, En4
    .byte W03
    .byte W24
    .byte W02
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W02
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N04, En3
    .byte N36, Fn3
    .byte TIE, Fn3
    .byte W01
    .byte W24
    .byte W02
    .byte VOICE, 6
    .byte VOL, 56
    .byte N14, Fn4
    .byte N07, An4
    .byte VOL, 16
    .byte N08, An4
    .byte VOL, 56
    .byte N07, Cn5
    .byte VOL, 16
    .byte N08, Cn5
    .byte VOL, 56
    .byte N07, En5
    .byte VOL, 16
    .byte N08, En5
    .byte VOICE, 5
    .byte VOL, 72
    .byte N14, Cn4
    .byte VOICE, 6
    .byte VOL, 56
    .byte N04, Ds5
    .byte N36, En5
    .byte TIE, En5
    .byte W01
    .byte N24, Fn5
    .byte TIE, Fn5
    .byte W02
    .byte N06, En5
    .byte VOL, 16
    .byte N09, En5
    .byte VOL, 56
    .byte N06, Dn5
    .byte VOL, 16
    .byte N09, Dn5
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte VOICE, 5
    .byte N24, Bn3
    .byte TIE, Bn3
    .byte W02
    .byte N07, Cn4
    .byte VOL, 16
    .byte N08, Cn4
    .byte VOL, 72
    .byte N07, Dn4
    .byte VOL, 16
    .byte N08, Dn4
    .byte VOL, 64
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N36, Bn4
    .byte TIE, Bn4
    .byte W03
    .byte N24, An4
    .byte TIE, An4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N04, Ds4
    .byte N48, En4
    .byte TIE, En4
    .byte W02
    .byte VOL, 72
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte VOICE, 6
    .byte VOL, 56
    .byte N06, Gn5
    .byte VOL, 16
    .byte N09, Gn5
    .byte VOL, 56
    .byte N06, Fn5
    .byte N05, Gn5
    .byte N05, Fn5
    .byte N06, En5
    .byte VOL, 16
    .byte N09, En5
    .byte VOICE, 5
    .byte VOL, 72
    .byte N14, Dn4
    .byte VOICE, 6
    .byte VOL, 56
    .byte N06, Cn5
    .byte VOL, 16
    .byte N09, Cn5
    .byte VOL, 56
    .byte N14, Dn5
    .byte N06, En5
    .byte VOL, 16
    .byte N09, En5
    .byte VOL, 56
    .byte N06, Cn5
    .byte VOL, 16
    .byte N09, Cn5
    .byte VOL, 56
    .byte N64, En4
    .byte TIE, En4
    .byte W01
    .byte N06, Cn6
    .byte VOL, 16
    .byte N09, Cn6
    .byte VOL, 56
    .byte N14, Bn5
    .byte N06, Cn6
    .byte VOL, 16
    .byte N09, Cn6
    .byte VOL, 56
    .byte N06, Bn5
    .byte VOL, 16
    .byte N09, Bn5
    .byte VOL, 56
    .byte N06, Gn5
    .byte VOL, 16
    .byte N09, Gn5
    .byte VOICE, 5
    .byte VOL, 64
    .byte N04, Bn3
    .byte N11, Cn4
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte N24, En4
    .byte TIE, En4
    .byte W02
    .byte N36, Fn4
    .byte TIE, Fn4
    .byte W03
    .byte W24
    .byte W02
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Gs4
    .byte TIE, Gs4
    .byte W02
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N04, Dn5
    .byte N48, Ds5
    .byte TIE, Ds5
    .byte W02
    .byte VOL, 72
    .byte N24, Gs3
    .byte TIE, Gs3
    .byte W02
    .byte W24
    .byte W02
    .byte W07
    .byte VOL, 72
    .byte N08, Gs3
    .byte N07, Cn4
    .byte N08, Ds4
    .byte N07, Gn4
    .byte N08, As4
    .byte VOL, 64
    .byte N52, Cn5
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W36
    .byte W03
    .byte VOL, 64
    .byte N24, Dn5
    .byte TIE, Dn5
    .byte W02
    .byte N24, En5
    .byte TIE, En5
    .byte W02
    .byte N52, Cn5
    .byte VOL, 72
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte W36
    .byte W03
    .byte VOL, 64
    .byte N24, Dn5
    .byte TIE, Dn5
    .byte W02
    .byte N24, En5
    .byte TIE, En5
    .byte W02
    .byte N52, An4
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W36
    .byte W03
    .byte VOL, 64
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N52, Gs4
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N24, Gs4
    .byte TIE, Gs4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N52, En4
    .byte VOL, 72
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 64
    .byte N24, Bn3
    .byte TIE, Bn3
    .byte W02
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 72
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte VOL, 64
    .byte N52, En4
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 64
    .byte N24, En4
    .byte TIE, En4
    .byte W02
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N52, An4
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte N24, An4
    .byte TIE, An4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N52, An4
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 64
    .byte N52, Gs4
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte N24, En4
    .byte TIE, En4
    .byte W02
    .byte VOL, 24
    .byte N24, En4
    .byte TIE, En4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte N24, En4
    .byte TIE, En4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 72
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte VOL, 24
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 72
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W02
    .byte VOL, 24
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W02
    .byte VOL, 72
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 72
    .byte N24, En4
    .byte TIE, En4
    .byte W02
    .byte VOL, 24
    .byte N24, En4
    .byte TIE, En4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte N24, En4
    .byte TIE, En4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 72
    .byte N24, An3
    .byte TIE, An3
    .byte W02
    .byte VOL, 24
    .byte N24, An3
    .byte TIE, An3
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 72
    .byte N24, Bn3
    .byte TIE, Bn3
    .byte W02
    .byte VOL, 24
    .byte N24, Bn3
    .byte TIE, Bn3
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte N24, En4
    .byte TIE, En4
    .byte W02
    .byte VOL, 24
    .byte N24, En4
    .byte TIE, En4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte N24, En4
    .byte TIE, En4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 72
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte VOL, 24
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 72
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W02
    .byte VOL, 24
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W02
    .byte VOL, 72
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 72
    .byte N24, En4
    .byte TIE, En4
    .byte W02
    .byte VOL, 24
    .byte N24, En4
    .byte TIE, En4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte N24, En4
    .byte TIE, En4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 72
    .byte N04, En4
    .byte N36, Fn4
    .byte TIE, Fn4
    .byte W01
    .byte N24, En4
    .byte TIE, En4
    .byte W02
    .byte VOL, 24
    .byte N24, En4
    .byte TIE, En4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 24
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 72
    .byte N52, Dn4
    .byte VOL, 72
    .byte VOICE, 5
    .byte W36
    .byte W03
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte W36
    .byte W03
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte W36
    .byte W03
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte W24
    .byte W02
    .byte W36
    .byte W03
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte W24
    .byte W02
    .byte W36
    .byte W03
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W36
    .byte W03
    .byte VOICE, 6
    .byte VOL, 56
    .byte N04, Fs5
    .byte N11, Gn5
    .byte VOICE, 5
    .byte VOL, 72
    .byte N14, Cn4
    .byte VOICE, 6
    .byte VOL, 56
    .byte N06, En5
    .byte VOL, 16
    .byte N09, En5
    .byte VOL, 56
    .byte N04, En5
    .byte N11, Fn5
    .byte N06, En5
    .byte VOL, 16
    .byte N09, En5
    .byte VOICE, 5
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOICE, 6
    .byte VOL, 56
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W02
    .byte W36
    .byte W03
    .byte VOICE, 5
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte W36
    .byte W03
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte W36
    .byte W03
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte W36
    .byte W03
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte W36
    .byte W03
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte W36
    .byte W03
    .byte VOICE, 6
    .byte VOL, 56
    .byte N04, En4
    .byte N11, Fn4
    .byte N06, An4
    .byte VOL, 16
    .byte N09, An4
    .byte VOL, 56
    .byte N06, Cn5
    .byte VOL, 16
    .byte N09, Cn5
    .byte VOL, 56
    .byte N06, En5
    .byte VOL, 16
    .byte N09, En5
    .byte VOL, 72
    .byte VOICE, 5
    .byte N14, Cn4
    .byte VOICE, 6
    .byte VOL, 56
    .byte N04, En5
    .byte N24, Fn5
    .byte TIE, Fn5
    .byte W01
    .byte N06, En5
    .byte N05, Fn5
    .byte N05, En5
    .byte VOICE, 5
    .byte VOL, 72
    .byte N14, Cn4
    .byte VOICE, 6
    .byte VOL, 56
    .byte N06, An4
    .byte VOL, 16
    .byte N09, An4
    .byte VOL, 56
    .byte N06, Cn5
    .byte VOL, 16
    .byte N09, Cn5
    .byte VOL, 56
    .byte N04, Cs5
    .byte N11, Dn5
    .byte VOICE, 5
    .byte VOL, 72
    .byte N14, Cn4
    .byte W14
    .byte VOL, 64
    .byte N04, Bn3
    .byte N60, Cn4
    .byte TIE, Cn4
    .byte W03
    .byte W24
    .byte W02
    .byte N24, En4
    .byte TIE, En4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N04, As4
    .byte N76, Bn4
    .byte W24
    .byte W02
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte VOICE, 5
    .byte VOL, 72
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte VOL, 64
    .byte N78, En4
    .byte W24
    .byte W02
    .byte VOICE, 6
    .byte VOL, 56
    .byte N04, Fs5
    .byte N11, Gn5
    .byte VOICE, 5
    .byte VOL, 72
    .byte N14, Cn4
    .byte VOICE, 6
    .byte VOL, 56
    .byte N06, En5
    .byte VOL, 16
    .byte N09, En5
    .byte VOL, 56
    .byte N04, En5
    .byte N11, Fn5
    .byte N06, En5
    .byte VOL, 16
    .byte N09, En5
    .byte VOICE, 5
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOICE, 6
    .byte VOL, 56
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W02
    .byte VOICE, 5
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N04, En4
    .byte N36, Fn4
    .byte TIE, Fn4
    .byte W01
    .byte W24
    .byte W02
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Gs4
    .byte TIE, Gs4
    .byte W02
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N04, Dn5
    .byte N48, Ds5
    .byte TIE, Ds5
    .byte W02
    .byte VOL, 72
    .byte N24, Gs3
    .byte TIE, Gs3
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 64
    .byte N24, Gs4
    .byte TIE, Gs4
    .byte W02
    .byte N24, As4
    .byte TIE, As4
    .byte W02
    .byte VOL, 72
    .byte N24, Gs3
    .byte TIE, Gs3
    .byte W02
    .byte VOL, 64
    .byte N52, Cn5
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 64
    .byte N04, Fs4
    .byte N11, Gn4
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte N24, Bn4
    .byte TIE, Bn4
    .byte W02
    .byte N24, As4
    .byte TIE, As4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, As4
    .byte TIE, As4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, As4
    .byte TIE, As4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, As4
    .byte TIE, As4
    .byte W02
    .byte W24
    .byte W02
    .byte N52, Cn5
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 64
    .byte N24, An4
    .byte TIE, An4
    .byte W02
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N04, As4
    .byte N17, Bn4
    .byte W08
    .byte N04, As4
    .byte N11, Bn4
    .byte VOL, 72
    .byte N24, Bn3
    .byte TIE, Bn3
    .byte W02
    .byte VOL, 64
    .byte N24, Bn4
    .byte TIE, Bn4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, An4
    .byte TIE, An4
    .byte W02
    .byte VOL, 72
    .byte N24, Bn3
    .byte TIE, Bn3
    .byte W02
    .byte VOL, 64
    .byte N52, Bn4
    .byte VOL, 72
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 64
    .byte N24, Bn4
    .byte TIE, Bn4
    .byte W02
    .byte N24, Dn5
    .byte TIE, Dn5
    .byte W02
    .byte VOL, 72
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte VOL, 64
    .byte N04, Bn4
    .byte N11, Cn5
    .byte W24
    .byte W02
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N36, Cn5
    .byte TIE, Cn5
    .byte W03
    .byte N24, Dn5
    .byte TIE, Dn5
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N24, An4
    .byte TIE, An4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Bn4
    .byte TIE, Bn4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N24, An4
    .byte TIE, An4
    .byte W02
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W02
    .byte N24, An4
    .byte TIE, An4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N36, Cn5
    .byte TIE, Cn5
    .byte W03
    .byte N04, Bn4
    .byte N11, Cn5
    .byte N24, Bn4
    .byte TIE, Bn4
    .byte W02
    .byte N36, As4
    .byte TIE, As4
    .byte W03
    .byte N24, As4
    .byte TIE, As4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, As4
    .byte TIE, As4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, As4
    .byte TIE, As4
    .byte W02
    .byte W24
    .byte W02
    .byte N52, Cn5
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 64
    .byte N24, An4
    .byte TIE, An4
    .byte W02
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N04, As4
    .byte N17, Bn4
    .byte W08
    .byte N04, As4
    .byte N11, Bn4
    .byte VOL, 72
    .byte N24, Bn3
    .byte TIE, Bn3
    .byte W02
    .byte VOL, 64
    .byte N24, Bn4
    .byte TIE, Bn4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, An4
    .byte TIE, An4
    .byte W02
    .byte VOL, 72
    .byte N24, Bn3
    .byte TIE, Bn3
    .byte W02
    .byte VOL, 64
    .byte N52, Bn4
    .byte VOL, 72
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 64
    .byte N24, Bn4
    .byte TIE, Bn4
    .byte W02
    .byte N24, Dn5
    .byte TIE, Dn5
    .byte W02
    .byte N24, Gn5
    .byte TIE, Gn5
    .byte W02
    .byte N24, En5
    .byte TIE, En5
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N36, Cn5
    .byte TIE, Cn5
    .byte W03
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, An4
    .byte TIE, An4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N36, Cn5
    .byte TIE, Cn5
    .byte W03
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Gs4
    .byte TIE, Gs4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N04, Bn4
    .byte N60, Cn5
    .byte TIE, Cn5
    .byte W03
    .byte W24
    .byte W02
    .byte N24, An4
    .byte TIE, An4
    .byte W02
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N04, As4
    .byte N11, Bn4
    .byte W14
    .byte VOL, 72
    .byte N04, As3
    .byte N11, Bn3
    .byte VOL, 16
    .byte N14, Bn3
    .byte VOL, 72
    .byte N14, Cn4
    .byte VOL, 16
    .byte N14, Cn4
    .byte VOL, 72
    .byte N36, Dn4
    .byte TIE, Dn4
    .byte W03
    .byte VOL, 16
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte VOL, 64
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N36, Bn4
    .byte TIE, Bn4
    .byte W03
    .byte N24, An4
    .byte TIE, An4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N04, Ds4
    .byte N48, En4
    .byte TIE, En4
    .byte W02
    .byte VOL, 72
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte VOICE, 6
    .byte VOL, 56
    .byte N06, Gn5
    .byte VOL, 16
    .byte N09, Gn5
    .byte VOL, 56
    .byte N06, Fn5
    .byte N05, Gn5
    .byte N05, Fn5
    .byte N06, En5
    .byte VOL, 16
    .byte N09, En5
    .byte VOICE, 5
    .byte VOL, 72
    .byte N14, Dn4
    .byte VOICE, 6
    .byte VOL, 56
    .byte N06, Cn5
    .byte VOL, 16
    .byte N09, Cn5
    .byte VOL, 56
    .byte N14, Dn5
    .byte N06, En5
    .byte VOL, 16
    .byte N09, En5
    .byte VOL, 56
    .byte N06, Cn5
    .byte VOL, 16
    .byte N09, Cn5
    .byte VOL, 56
    .byte N64, En4
    .byte TIE, En4
    .byte W01
    .byte N06, Cn6
    .byte VOL, 16
    .byte N09, Cn6
    .byte VOL, 56
    .byte N14, Bn5
    .byte N06, Cn6
    .byte VOL, 16
    .byte N09, Cn6
    .byte VOL, 56
    .byte N06, Bn5
    .byte VOL, 16
    .byte N09, Bn5
    .byte VOL, 56
    .byte N06, Gn5
    .byte VOL, 16
    .byte N09, Gn5
    .byte VOICE, 5
    .byte VOL, 64
    .byte N04, Bn3
    .byte N11, Cn4
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte N24, En4
    .byte TIE, En4
    .byte W02
    .byte N36, Fn4
    .byte TIE, Fn4
    .byte W03
    .byte W24
    .byte W02
    .byte N24, An3
    .byte TIE, An3
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Bn3
    .byte TIE, Bn3
    .byte W02
    .byte N24, An3
    .byte TIE, An3
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N36, En4
    .byte TIE, En4
    .byte W03
    .byte W24
    .byte W02
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W02
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N04, En3
    .byte N36, Fn3
    .byte TIE, Fn3
    .byte W01
    .byte W24
    .byte W02
    .byte VOICE, 6
    .byte VOL, 56
    .byte N14, Fn4
    .byte N07, An4
    .byte VOL, 16
    .byte N08, An4
    .byte VOL, 56
    .byte N07, Cn5
    .byte VOL, 16
    .byte N08, Cn5
    .byte VOL, 56
    .byte N07, En5
    .byte VOL, 16
    .byte N08, En5
    .byte VOICE, 5
    .byte VOL, 72
    .byte N14, Cn4
    .byte VOICE, 6
    .byte VOL, 56
    .byte N04, Ds5
    .byte N36, En5
    .byte TIE, En5
    .byte W01
    .byte N24, Fn5
    .byte TIE, Fn5
    .byte W02
    .byte N06, En5
    .byte VOL, 16
    .byte N09, En5
    .byte VOL, 56
    .byte N06, Dn5
    .byte VOL, 16
    .byte N09, Dn5
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte VOICE, 5
    .byte N24, Bn3
    .byte TIE, Bn3
    .byte W02
    .byte N07, Cn4
    .byte VOL, 16
    .byte N08, Cn4
    .byte VOL, 72
    .byte N07, Dn4
    .byte VOL, 16
    .byte N08, Dn4
    .byte VOL, 64
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N36, Bn4
    .byte TIE, Bn4
    .byte W03
    .byte N24, An4
    .byte TIE, An4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N04, Ds4
    .byte N48, En4
    .byte TIE, En4
    .byte W02
    .byte VOL, 72
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte VOICE, 6
    .byte VOL, 56
    .byte N06, Gn5
    .byte VOL, 16
    .byte N09, Gn5
    .byte VOL, 56
    .byte N06, Fn5
    .byte N05, Gn5
    .byte N05, Fn5
    .byte N06, En5
    .byte VOL, 16
    .byte N09, En5
    .byte VOICE, 5
    .byte VOL, 72
    .byte N14, Dn4
    .byte VOICE, 6
    .byte VOL, 56
    .byte N06, Cn5
    .byte VOL, 16
    .byte N09, Cn5
    .byte VOL, 56
    .byte N14, Dn5
    .byte N06, En5
    .byte VOL, 16
    .byte N09, En5
    .byte VOL, 56
    .byte N06, Cn5
    .byte VOL, 16
    .byte N09, Cn5
    .byte VOL, 56
    .byte N64, En4
    .byte TIE, En4
    .byte W01
    .byte N06, Cn6
    .byte VOL, 16
    .byte N09, Cn6
    .byte VOL, 56
    .byte N14, Bn5
    .byte N06, Cn6
    .byte VOL, 16
    .byte N09, Cn6
    .byte VOL, 56
    .byte N06, Bn5
    .byte VOL, 16
    .byte N09, Bn5
    .byte VOL, 56
    .byte N06, Gn5
    .byte VOL, 16
    .byte N09, Gn5
    .byte VOICE, 5
    .byte VOL, 64
    .byte N04, Bn3
    .byte N11, Cn4
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte N24, En4
    .byte TIE, En4
    .byte W02
    .byte N36, Fn4
    .byte TIE, Fn4
    .byte W03
    .byte W24
    .byte W02
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Gs4
    .byte TIE, Gs4
    .byte W02
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N04, Dn5
    .byte N48, Ds5
    .byte TIE, Ds5
    .byte W02
    .byte VOL, 72
    .byte N24, Gs3
    .byte TIE, Gs3
    .byte W02
    .byte W24
    .byte W02
    .byte W07
    .byte VOL, 72
    .byte N08, Gs3
    .byte N07, Cn4
    .byte N08, Ds4
    .byte N07, Gn4
    .byte N08, As4
    .byte VOL, 64
    .byte N64, Cn5
    .byte TIE, Cn5
    .byte W01
    .byte VOL, 72
    .byte N24, Gs3
    .byte TIE, Gs3
    .byte W02
    .byte W36
    .byte W03
    .byte VOL, 64
    .byte N24, As4
    .byte TIE, As4
    .byte W02
    .byte VOL, 72
    .byte N24, Gs3
    .byte TIE, Gs3
    .byte W02
    .byte VOL, 64
    .byte N64, Cn5
    .byte TIE, Cn5
    .byte W01
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 64
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte VOL, 72
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte VOL, 64
    .byte N90, En5
    .byte TIE, En5
    .byte W01
    .byte VOL, 64
    .byte N07, Cn3
    .byte N08, Fn3
    .byte N07, An3
    .byte N08, Fn3
    .byte N07, En3
    .byte N08, Gn3
    .byte N07, Dn4
    .byte N08, Bn3
    .byte N96, Cn4
    .byte TIE, Cn4
    .byte W44
    .byte W03
    .byte VOL, 16
    .byte N36, Cn4
    .byte TIE, Cn4
    .byte W03
    .byte FINE

mus_tcg_credits_tcg1_3:
	.byte KEYSH, mus_tcg_credits_tcg1_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte VOL, 16
    .byte VOICE, 9
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte N08, An2
    .byte N07, Bn2
    .byte N08, Cn3
    .byte N07, Dn3
    .byte N08, En3
    .byte N07, Fn3
    .byte N08, Gn3
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn3
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn3
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, An3
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Fn3
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn3
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn3
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, An3
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Cn4
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn3
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn3
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, An3
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Fn3
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn3
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn3
    .byte N96, Gn2
    .byte TIE, Gn2
    .byte W22
    .byte W24
    .byte W02
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn3
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn3
    .byte N07, Cn3
    .byte W08
    .byte N07, Bn2
    .byte W08
    .byte N07, Bn2
    .byte W08
    .byte N14, Gn3
    .byte N07, Bn2
    .byte W08
    .byte N07, Bn2
    .byte W08
    .byte N07, Bn2
    .byte W08
    .byte N14, Gn3
    .byte N07, Bn2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N14, Gn3
    .byte N07, An2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N14, Gn3
    .byte N07, An2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N14, Gn3
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N14, Gn3
    .byte N07, Gn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Fn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Fn2
    .byte W08
    .byte N07, En2
    .byte W08
    .byte N07, En2
    .byte W08
    .byte N14, En3
    .byte N07, En2
    .byte W08
    .byte N07, En2
    .byte W08
    .byte N07, En2
    .byte W08
    .byte N14, En3
    .byte N07, En2
    .byte W08
    .byte N07, Dn2
    .byte W08
    .byte N07, Dn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Dn2
    .byte W08
    .byte N07, Dn2
    .byte W08
    .byte N07, Dn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Dn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Gn2
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn3
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn3
    .byte N07, Cn3
    .byte W08
    .byte N07, Bn2
    .byte W08
    .byte N07, Bn2
    .byte W08
    .byte N14, Gn3
    .byte N07, Bn2
    .byte W08
    .byte N07, Bn2
    .byte W08
    .byte N07, Bn2
    .byte W08
    .byte N14, Gn3
    .byte N07, Bn2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N14, Gn3
    .byte N07, An2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N14, Gn3
    .byte N07, An2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N14, Gn3
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N14, Gn3
    .byte N07, Gn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N14, Gs3
    .byte N07, Fn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N14, Gs3
    .byte N07, Fn2
    .byte W08
    .byte N07, As2
    .byte W08
    .byte N07, As2
    .byte W08
    .byte N14, Fn3
    .byte N07, As2
    .byte W08
    .byte N07, As2
    .byte W08
    .byte N07, As2
    .byte W08
    .byte N14, Fn3
    .byte N07, As2
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn3
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn3
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Cn2
    .byte W14
    .byte N14, Dn2
    .byte W14
    .byte N14, En2
    .byte W14
    .byte N07, Cn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Fn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Fn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Gn2
    .byte W08
    .byte N07, En2
    .byte W08
    .byte N07, En2
    .byte W08
    .byte N14, Gn3
    .byte N07, En2
    .byte W08
    .byte N07, En2
    .byte W08
    .byte N07, En2
    .byte W08
    .byte N14, Gn3
    .byte N07, En2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N14, Gn3
    .byte N07, An2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N14, Gn3
    .byte N07, An2
    .byte W08
    .byte N07, Dn2
    .byte W08
    .byte N07, Dn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Dn2
    .byte W08
    .byte N07, Dn2
    .byte W08
    .byte N07, Dn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Dn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Gn2
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn3
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn3
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Cn2
    .byte W14
    .byte N14, Dn2
    .byte W14
    .byte N14, En2
    .byte W14
    .byte N07, Cn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Fn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Fn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Gn2
    .byte W08
    .byte N07, En2
    .byte W08
    .byte N07, En2
    .byte W08
    .byte N14, Gn3
    .byte N07, En2
    .byte W08
    .byte N07, En2
    .byte W08
    .byte N07, En2
    .byte W08
    .byte N14, Gn3
    .byte N07, En2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N14, Gn3
    .byte N07, An2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N14, Gn3
    .byte N07, An2
    .byte W08
    .byte N07, Dn2
    .byte W08
    .byte N07, Dn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Dn2
    .byte W08
    .byte N07, Dn2
    .byte W08
    .byte N07, Dn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Dn2
    .byte W08
    .byte N07, As2
    .byte W08
    .byte N07, As2
    .byte W08
    .byte N14, Fn3
    .byte N07, As2
    .byte W08
    .byte N07, As2
    .byte W08
    .byte N07, As2
    .byte W08
    .byte N14, Fn3
    .byte N07, As2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N14, Gn2
    .byte N07, Gn3
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N36, Bn2
    .byte TIE, Bn2
    .byte W03
    .byte N24, Gn2
    .byte TIE, Gn2
    .byte W02
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn3
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn3
    .byte N07, Cn3
    .byte W08
    .byte N07, Bn2
    .byte W08
    .byte N07, Bn2
    .byte W08
    .byte N14, Gn3
    .byte N07, Bn2
    .byte W08
    .byte N07, Bn2
    .byte W08
    .byte N07, Bn2
    .byte W08
    .byte N14, Gn3
    .byte N07, Bn2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N14, Gn3
    .byte N07, An2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N14, Gn3
    .byte N07, An2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N14, Gn3
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N14, Gn3
    .byte N07, Gn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Fn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Fn2
    .byte W08
    .byte N07, En2
    .byte W08
    .byte N07, En2
    .byte W08
    .byte N14, En3
    .byte N07, En2
    .byte W08
    .byte N07, En2
    .byte W08
    .byte N07, En2
    .byte W08
    .byte N14, En3
    .byte N07, En2
    .byte W08
    .byte N07, Dn2
    .byte W08
    .byte N07, Dn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Dn2
    .byte W08
    .byte N07, Dn2
    .byte W08
    .byte N07, Dn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Dn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N14, Gn2
    .byte N14, An2
    .byte N07, Bn2
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn3
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn3
    .byte N07, Cn3
    .byte W08
    .byte N07, Bn2
    .byte W08
    .byte N07, Bn2
    .byte W08
    .byte N14, Gn3
    .byte N07, Bn2
    .byte W08
    .byte N07, Bn2
    .byte W08
    .byte N07, Bn2
    .byte W08
    .byte N14, Gn3
    .byte N07, Bn2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N14, Gn3
    .byte N07, An2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N14, Gn3
    .byte N07, An2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N14, Gn3
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N14, Gn3
    .byte N07, Gn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N14, Gs3
    .byte N07, Fn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N14, Gs3
    .byte N07, Fn2
    .byte W08
    .byte N07, As2
    .byte W08
    .byte N07, As2
    .byte W08
    .byte N14, Fn3
    .byte N07, As2
    .byte W08
    .byte N07, As2
    .byte N08, Fn3
    .byte N07, Gs3
    .byte N08, Cn4
    .byte N07, Ds4
    .byte N08, Gn4
    .byte N07, As2
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn3
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn3
    .byte N07, Cn3
    .byte W08
    .byte N07, Bn2
    .byte W08
    .byte N07, Bn2
    .byte W08
    .byte N14, Gn3
    .byte N07, Bn2
    .byte W08
    .byte N07, Bn2
    .byte W08
    .byte N07, Bn2
    .byte W08
    .byte N14, Gn3
    .byte N07, Bn2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N14, Fn3
    .byte N07, An2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N14, Fn3
    .byte N07, An2
    .byte W08
    .byte N07, Gs2
    .byte W08
    .byte N07, Gs2
    .byte W08
    .byte N14, Fn3
    .byte N07, Gs2
    .byte W08
    .byte N07, Gs2
    .byte W08
    .byte N07, Gs2
    .byte W08
    .byte N14, Fn3
    .byte N07, Gs2
    .byte W08
    .byte N07, En2
    .byte W08
    .byte N07, En2
    .byte W08
    .byte N14, Gn3
    .byte N07, En2
    .byte W08
    .byte N07, En2
    .byte W08
    .byte N07, En2
    .byte W08
    .byte N14, Gn3
    .byte N07, En2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N14, Gn3
    .byte N07, An2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N14, Gn3
    .byte N07, An2
    .byte W08
    .byte N07, Dn2
    .byte W08
    .byte N07, Dn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Dn2
    .byte W08
    .byte N07, Dn2
    .byte W08
    .byte N07, Dn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Dn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N14, Gn2
    .byte N14, An2
    .byte N14, Bn2
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn3
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn3
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, An3
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Fn3
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn3
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn3
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, An3
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Cn4
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn3
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn3
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, An3
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Fn3
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn3
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn3
    .byte N96, Gn2
    .byte TIE, Gn2
    .byte W22
    .byte W24
    .byte W02
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn3
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn3
    .byte N07, Cn3
    .byte W08
    .byte N07, Bn2
    .byte W08
    .byte N07, Bn2
    .byte W08
    .byte N14, Gn3
    .byte N07, Bn2
    .byte W08
    .byte N07, Bn2
    .byte W08
    .byte N07, Bn2
    .byte W08
    .byte N14, Gn3
    .byte N07, Bn2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N14, Gn3
    .byte N07, An2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N14, Gn3
    .byte N07, An2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N14, Gn3
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N14, Gn3
    .byte N07, Gn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Fn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Fn2
    .byte W08
    .byte N07, En2
    .byte W08
    .byte N07, En2
    .byte W08
    .byte N14, En3
    .byte N07, En2
    .byte W08
    .byte N07, En2
    .byte W08
    .byte N07, En2
    .byte W08
    .byte N14, En3
    .byte N07, En2
    .byte W08
    .byte N07, Dn2
    .byte W08
    .byte N07, Dn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Dn2
    .byte W08
    .byte N07, Dn2
    .byte W08
    .byte N07, Dn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Dn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Gn2
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn3
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn3
    .byte N07, Cn3
    .byte W08
    .byte N07, Bn2
    .byte W08
    .byte N07, Bn2
    .byte W08
    .byte N14, Gn3
    .byte N07, Bn2
    .byte W08
    .byte N07, Bn2
    .byte W08
    .byte N07, Bn2
    .byte W08
    .byte N14, Gn3
    .byte N07, Bn2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N14, Gn3
    .byte N07, An2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N14, Gn3
    .byte N07, An2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N14, Gn3
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N14, Gn3
    .byte N07, Gn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N14, Gs3
    .byte N07, Fn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N14, Gs3
    .byte N07, Fn2
    .byte W08
    .byte N07, As2
    .byte W08
    .byte N07, As2
    .byte W08
    .byte N14, Fn3
    .byte N07, As2
    .byte W08
    .byte N07, As2
    .byte W08
    .byte N07, As2
    .byte W08
    .byte N14, Fn3
    .byte N07, As2
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn3
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn3
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Cn2
    .byte W14
    .byte N14, Dn2
    .byte W14
    .byte N14, En2
    .byte W14
    .byte N07, Cn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Fn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Fn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Gn2
    .byte W08
    .byte N07, En2
    .byte W08
    .byte N07, En2
    .byte W08
    .byte N14, Gn3
    .byte N07, En2
    .byte W08
    .byte N07, En2
    .byte W08
    .byte N07, En2
    .byte W08
    .byte N14, Gn3
    .byte N07, En2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N14, Gn3
    .byte N07, An2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N14, Gn3
    .byte N07, An2
    .byte W08
    .byte N07, Dn2
    .byte W08
    .byte N07, Dn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Dn2
    .byte W08
    .byte N07, Dn2
    .byte W08
    .byte N07, Dn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Dn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Gn2
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn3
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn3
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Cn2
    .byte W14
    .byte N14, Dn2
    .byte W14
    .byte N14, En2
    .byte W14
    .byte N07, Cn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Fn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Fn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Gn2
    .byte W08
    .byte N07, En2
    .byte W08
    .byte N07, En2
    .byte W08
    .byte N14, Gn3
    .byte N07, En2
    .byte W08
    .byte N07, En2
    .byte W08
    .byte N07, En2
    .byte W08
    .byte N14, Gn3
    .byte N07, En2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N14, Gn3
    .byte N07, An2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N14, Gn3
    .byte N07, An2
    .byte W08
    .byte N07, Dn2
    .byte W08
    .byte N07, Dn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Dn2
    .byte W08
    .byte N07, Dn2
    .byte W08
    .byte N07, Dn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Dn2
    .byte W08
    .byte N07, As2
    .byte W08
    .byte N07, As2
    .byte W08
    .byte N14, Fn3
    .byte N07, As2
    .byte W08
    .byte N07, As2
    .byte W08
    .byte N07, As2
    .byte W08
    .byte N14, Fn3
    .byte N07, As2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N14, Gn2
    .byte N07, Gn3
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N36, Bn2
    .byte TIE, Bn2
    .byte W03
    .byte N24, Gn2
    .byte TIE, Gn2
    .byte W02
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn3
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn3
    .byte N07, Cn3
    .byte W08
    .byte N07, Bn2
    .byte W08
    .byte N07, Bn2
    .byte W08
    .byte N14, Gn3
    .byte N07, Bn2
    .byte W08
    .byte N07, Bn2
    .byte W08
    .byte N07, Bn2
    .byte W08
    .byte N14, Gn3
    .byte N07, Bn2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N14, Gn3
    .byte N07, An2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N14, Gn3
    .byte N07, An2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N14, Gn3
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N14, Gn3
    .byte N07, Gn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Fn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Fn2
    .byte W08
    .byte N07, En2
    .byte W08
    .byte N07, En2
    .byte W08
    .byte N14, En3
    .byte N07, En2
    .byte W08
    .byte N07, En2
    .byte W08
    .byte N07, En2
    .byte W08
    .byte N14, En3
    .byte N07, En2
    .byte W08
    .byte N07, Dn2
    .byte W08
    .byte N07, Dn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Dn2
    .byte W08
    .byte N07, Dn2
    .byte W08
    .byte N07, Dn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Dn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N14, Fn3
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N14, Gn2
    .byte N14, An2
    .byte N07, Bn2
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn3
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn3
    .byte N07, Cn3
    .byte W08
    .byte N07, Bn2
    .byte W08
    .byte N07, Bn2
    .byte W08
    .byte N14, Gn3
    .byte N07, Bn2
    .byte W08
    .byte N07, Bn2
    .byte W08
    .byte N07, Bn2
    .byte W08
    .byte N14, Gn3
    .byte N07, Bn2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N14, Gn3
    .byte N07, An2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N07, An2
    .byte W08
    .byte N14, Gn3
    .byte N07, An2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N14, Gn3
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N14, Gn3
    .byte N07, Gn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N14, Gs3
    .byte N07, Fn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N07, Fn2
    .byte W08
    .byte N14, Gs3
    .byte N07, Fn2
    .byte W08
    .byte N07, As2
    .byte W08
    .byte N07, As2
    .byte W08
    .byte N14, Fn3
    .byte N07, As2
    .byte W08
    .byte N07, As2
    .byte N08, Fn3
    .byte N07, Gs3
    .byte N08, Cn4
    .byte N07, Ds4
    .byte N08, Gn4
    .byte N07, As2
    .byte W08
    .byte N07, Gs2
    .byte W08
    .byte N07, Gs2
    .byte W08
    .byte N14, Ds4
    .byte N07, Gs2
    .byte W08
    .byte N07, Gs2
    .byte W08
    .byte N07, Gs2
    .byte W08
    .byte N14, Ds4
    .byte N07, Gs2
    .byte W08
    .byte N07, Cs3
    .byte W08
    .byte N07, Cs3
    .byte W08
    .byte N14, Fn4
    .byte N07, Cs3
    .byte W08
    .byte N07, Cs3
    .byte W08
    .byte N07, Cs3
    .byte W08
    .byte N14, Fn4
    .byte N07, Cs3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N14, Cn4
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Cn3
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N07, Gn2
    .byte W08
    .byte N96, Cn2
    .byte TIE, Cn2
    .byte W44
    .byte W03
    .byte W36
    .byte W03
    .byte FINE

mus_tcg_credits_tcg1_4:
	.byte KEYSH, mus_tcg_credits_tcg1_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
    .byte N14, En2
    .byte N14, En2
    .byte N14, En2
    .byte N14, En2
    .byte N14, En2
    .byte N14, En2
    .byte N14, En2
    .byte N14, En2
    .byte N14, Dn2
    .byte N14, Dn2
    .byte N14, Dn2
    .byte N14, Dn2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N96, Bn2
    .byte TIE, Bn2
    .byte W08
    .byte N36, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N07, Fn2
    .byte N08, En2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N05, En2
    .byte N04, En2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N05, En2
    .byte N04, En2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N14, Dn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N07, Fn2
    .byte N08, En2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N05, En2
    .byte N04, En2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N05, En2
    .byte N04, En2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N14, Dn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N05, En2
    .byte N04, En2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N14, Dn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N07, Fn2
    .byte N05, En2
    .byte N04, En2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N14, Dn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N05, En2
    .byte N04, En2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N14, Dn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N05, En2
    .byte N04, En2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N96, Bn2
    .byte TIE, Bn2
    .byte W08
    .byte N36, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N07, Fn2
    .byte N08, En2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N05, En2
    .byte N04, En2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N05, En2
    .byte N04, En2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N14, Dn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N07, Fn2
    .byte N08, En2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N05, En2
    .byte N04, En2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N05, En2
    .byte N04, En2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N14, Dn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N05, En2
    .byte N04, En2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N14, Dn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N07, Fn2
    .byte N05, En2
    .byte N04, En2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N14, Dn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N05, En2
    .byte N04, En2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N14, Dn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N05, En2
    .byte N04, En2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N14, Dn2
    .byte N96, Bn2
    .byte TIE, Bn2
    .byte W21
    .byte W52
    .byte FINE

@******************************************************@
	.align 2

mus_tcg_credits_tcg1:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_credits_tcg1_pri	@ Priority
	.byte mus_tcg_credits_tcg1_rev	@ Reverb

	.word mus_tcg_credits_tcg1_grp

	.word mus_tcg_credits_tcg1_1
	.word mus_tcg_credits_tcg1_2
	.word mus_tcg_credits_tcg1_3
	.word mus_tcg_credits_tcg1_4

	.end
