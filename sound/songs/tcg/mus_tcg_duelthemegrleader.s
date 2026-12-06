	.include "MPlayDef.s"

	.equ mus_tcg_duelthemegrleader_grp, voicegroup_tcg_gbc
	.equ mus_tcg_duelthemegrleader_pri, 0
	.equ mus_tcg_duelthemegrleader_rev, reverb_set+50
	.equ mus_tcg_duelthemegrleader_mvl, 80
	.equ mus_tcg_duelthemegrleader_key, 0
	.equ mus_tcg_duelthemegrleader_tbs, 1

	.section .rodata
	.global mus_tcg_duelthemegrleader
	.align 2

mus_tcg_duelthemegrleader_1:
	.byte KEYSH, mus_tcg_duelthemegrleader_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
    .byte N15, En4
    .byte W08
    .byte N14, Dn4
    .byte W08
    .byte N14, Cn4
    .byte W08
    .byte N05, Gn3
    .byte W04
    .byte N08, An3
    .byte N05, Cn4
    .byte W03
    .byte N08, An3
    .byte N08, En3
    .byte N05, Dn3
    .byte W04
    .byte N05, Ds3
    .byte W03
    .byte N08, En3
    .byte W08
    .byte W04
    .byte N08, En4
    .byte N04, Bn4
    .byte N72, Gs4
    .byte TIE, Gs4
    .byte W01
    .byte N14, Gs4
mus_tcg_duelthemegrleader_1_mainloop1:
    .byte N08, En4
    .byte N08, En4
    .byte W14
    .byte W15
    .byte W14
    .byte W15
    .byte W14
    .byte N15, An3
    .byte N14, Gn3
    .byte W15
    .byte W14
    .byte W08
    .byte N06, Gn3
    .byte N10, Gn3
    .byte W07
    .byte W08
    .byte N06, Gn3
    .byte N10, Gn3
    .byte W07
    .byte N15, Fs3
    .byte N14, Gn3
    .byte W15
    .byte W14
    .byte W15
    .byte W14
    .byte W15
    .byte W14
    .byte N15, An3
    .byte N14, Gn3
    .byte W15
    .byte W14
    .byte W08
    .byte N06, Gn3
    .byte N10, Gn3
    .byte W07
    .byte W08
    .byte N06, Gn3
    .byte N10, Gn3
    .byte W07
    .byte N15, Bn3
    .byte N14, Cn4
    .byte N08, En4
    .byte N08, En4
    .byte W14
    .byte W15
    .byte W14
    .byte W15
    .byte W14
    .byte N15, An3
    .byte N14, Gn3
    .byte W15
    .byte W14
    .byte W08
    .byte N06, Gn3
    .byte N10, Gn3
    .byte W07
    .byte W08
    .byte N06, Gn3
    .byte N10, Gn3
    .byte W07
    .byte N15, Fs3
    .byte N14, Gn3
    .byte W15
    .byte W14
    .byte W15
    .byte W14
    .byte W15
    .byte W14
    .byte N15, An3
    .byte N14, Gn3
    .byte W15
    .byte W14
    .byte W08
    .byte N06, Gn3
    .byte N10, Gn3
    .byte W07
    .byte W08
    .byte N06, Gn3
    .byte N10, Gn3
    .byte W07
    .byte N15, Bn3
    .byte N14, Cn4
    .byte N23, Cn4
    .byte N07, En4
    .byte N06, En4
    .byte N10, En4
    .byte N36, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte N07, Cn4
    .byte N15, Dn4
    .byte N14, Cn4
    .byte N28, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte N06, En4
    .byte N10, En4
    .byte N08, Cn4
    .byte N07, Dn4
    .byte N15, En4
    .byte N08, Dn4
    .byte N07, Cn4
    .byte N05, Bn3
    .byte W04
    .byte N22, Dn4
    .byte N23, Cn4
    .byte N07, An3
    .byte N06, En4
    .byte N10, En4
    .byte N42, Fs3
    .byte TIE, Fs3
    .byte W01
    .byte N15, An3
    .byte N14, Gn3
    .byte N56, Fs3
    .byte TIE, Fs3
    .byte W02
    .byte W08
    .byte N06, Gn3
    .byte N10, Cn4
    .byte W07
    .byte N15, An3
    .byte N14, Gn3
    .byte N23, Cn4
    .byte N07, En4
    .byte N06, En4
    .byte N10, En4
    .byte N36, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte N07, Cn4
    .byte N15, Dn4
    .byte N14, Cn4
    .byte N28, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte N06, En4
    .byte N10, En4
    .byte N08, Cn4
    .byte N07, Dn4
    .byte N15, En4
    .byte N08, Dn4
    .byte N07, Cn4
    .byte N05, Bn3
    .byte W04
    .byte N22, Dn4
    .byte N23, Gn4
    .byte N07, En4
    .byte N06, En4
    .byte N10, En4
    .byte N42, Fs4
    .byte TIE, Fs4
    .byte W01
    .byte N15, An3
    .byte N14, Gn3
    .byte N56, Fs4
    .byte TIE, Fs4
    .byte W02
    .byte W08
    .byte N06, Gn3
    .byte N10, Cn4
    .byte W07
    .byte N15, An3
    .byte N14, Gn3
    .byte W15
    .byte W14
    .byte N06, Dn4
    .byte N10, Dn4
    .byte W14
    .byte W08
    .byte N06, Dn4
    .byte N03, Dn4
    .byte N14, Dn4
    .byte N15, Fn4
    .byte N14, As3
    .byte W15
    .byte W14
    .byte N06, As3
    .byte N10, As3
    .byte W14
    .byte W08
    .byte N06, Dn4
    .byte N03, Dn4
    .byte N14, Dn4
    .byte N15, En4
    .byte N14, Fn4
    .byte W15
    .byte W14
    .byte N06, En4
    .byte N10, En4
    .byte W14
    .byte W08
    .byte N06, En4
    .byte N03, En4
    .byte N14, An3
    .byte N15, Cn4
    .byte N14, An3
    .byte W15
    .byte W14
    .byte N06, En4
    .byte N10, En4
    .byte W14
    .byte W08
    .byte N06, En4
    .byte N03, En4
    .byte N14, An3
    .byte N15, Cn4
    .byte N14, An3
    .byte W15
    .byte W14
    .byte N06, Dn4
    .byte N10, Dn4
    .byte W14
    .byte W08
    .byte N06, Dn4
    .byte N03, Dn4
    .byte N14, Dn4
    .byte N15, Fn4
    .byte N14, As3
    .byte W15
    .byte W14
    .byte N06, Cs4
    .byte N10, Cs4
    .byte W14
    .byte W08
    .byte N06, Gs4
    .byte N03, Gs4
    .byte N14, Fn4
    .byte N06, An3
    .byte N06, As3
    .byte N06, Cn4
    .byte N05, Dn4
    .byte N05, En4
    .byte N05, Fn4
    .byte N28, Cn4
    .byte TIE, Cn4
    .byte W01
    .byte N15, Cn4
    .byte N28, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte N14, Dn4
    .byte N28, Fn4
    .byte TIE, Fn4
    .byte W01
    .byte N15, Fn4
    .byte N28, En4
    .byte TIE, En4
    .byte W01
    .byte N14, En4
    .byte N08, Cn4
    .byte N22, Cn4
    .byte N08, Gs4
    .byte N15, Gs4
    .byte W07
    .byte N23, Cn4
    .byte N07, En4
    .byte N06, En4
    .byte N10, En4
    .byte N36, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte N07, Cn4
    .byte N15, Dn4
    .byte N14, Cn4
    .byte N28, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte N06, En4
    .byte N10, En4
    .byte N08, Cn4
    .byte N07, Dn4
    .byte N15, En4
    .byte N08, Dn4
    .byte N07, Cn4
    .byte N05, Bn3
    .byte W04
    .byte N22, Dn4
    .byte N23, Cn4
    .byte N07, An3
    .byte N06, En4
    .byte N10, En4
    .byte N42, Fs3
    .byte TIE, Fs3
    .byte W01
    .byte N15, An3
    .byte N14, Gn3
    .byte N56, Fs3
    .byte TIE, Fs3
    .byte W02
    .byte W08
    .byte N06, Gn3
    .byte N10, Cn4
    .byte W07
    .byte N15, An3
    .byte N14, Gn3
    .byte N23, Cn4
    .byte N07, En4
    .byte N06, En4
    .byte N10, En4
    .byte N36, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte N07, Cn4
    .byte N15, Dn4
    .byte N14, Cn4
    .byte N28, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte N06, En4
    .byte N10, En4
    .byte N08, Cn4
    .byte N07, Dn4
    .byte N15, En4
    .byte N08, Dn4
    .byte N07, Cn4
    .byte N05, Bn3
    .byte W04
    .byte N22, Dn4
    .byte N23, Gn4
    .byte N07, En4
    .byte N06, En4
    .byte N10, En4
    .byte N42, Fs4
    .byte TIE, Fs4
    .byte W01
    .byte N15, An3
    .byte N14, Gn3
    .byte N56, Fs4
    .byte TIE, Fs4
    .byte W02
    .byte W08
    .byte N06, Gn3
    .byte N10, Cn4
    .byte W07
    .byte N15, Dn4
    .byte N14, Cn4
    .byte N23, An3
    .byte N07, Cn4
    .byte N06, En4
    .byte N10, En4
    .byte N36, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte N07, Cn4
    .byte N15, Dn4
    .byte N14, Cn4
    .byte N28, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte N06, En4
    .byte N10, En4
    .byte N08, An3
    .byte N07, Bn3
    .byte N15, Cn4
    .byte N08, Bn3
    .byte N07, An3
    .byte N05, Gn3
    .byte N04, Gn3
    .byte N22, Bn3
    .byte N23, An3
    .byte N07, En2
    .byte N06, En4
    .byte N10, En4
    .byte N42, Fs3
    .byte TIE, Fs3
    .byte W01
    .byte N15, An3
    .byte N14, Gn3
    .byte N56, Fs3
    .byte TIE, Fs3
    .byte W02
    .byte N08, Fs3
    .byte N06, Gn3
    .byte N10, Cn4
    .byte W07
    .byte N15, An3
    .byte N14, Gn3
    .byte N23, An3
    .byte N07, Cn4
    .byte N06, En4
    .byte N10, En4
    .byte N36, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte N07, Cn4
    .byte N15, Dn4
    .byte N14, Cn4
    .byte N28, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte N06, En4
    .byte N10, En4
    .byte N08, An3
    .byte N07, Bn3
    .byte N15, Cn4
    .byte N08, Bn3
    .byte N07, An3
    .byte N05, Gn3
    .byte N04, Gn3
    .byte N22, Bn3
    .byte N23, Dn4
    .byte N07, An3
    .byte N06, En4
    .byte N10, En4
    .byte N42, Fs3
    .byte TIE, Fs3
    .byte W01
    .byte N15, An3
    .byte N14, Gn3
    .byte W08
    .byte N06, En4
    .byte N10, En4
    .byte W07
    .byte N06, Cn4
    .byte N10, Cn4
    .byte W14
    .byte N06, Cn4
    .byte N10, Cn4
    .byte N14, En4
    .byte N08, En4
    .byte N15, Fn4
    .byte N07, En4
    .byte N28, Ds4
    .byte TIE, Ds4
    .byte W01
    .byte N06, As3
    .byte N10, As3
    .byte W14
    .byte W08
    .byte N06, Ds4
    .byte N10, Ds4
    .byte N07, Gn3
    .byte N15, As3
    .byte N14, Gn3
    .byte N28, Ds4
    .byte TIE, Ds4
    .byte W01
    .byte N06, As3
    .byte N10, As3
    .byte N08, Dn4
    .byte W07
    .byte N23, As4
    .byte N22, An4
    .byte N08, Gn4
    .byte W07
    .byte N23, Fn4
    .byte N07, Gn4
    .byte N06, Dn4
    .byte N10, Dn4
    .byte N08, An4
    .byte W07
    .byte N23, Fn4
    .byte N07, As3
    .byte N15, Dn4
    .byte N14, As3
    .byte N66, Fn4
    .byte N06, Fn4
    .byte N03, Fn4
    .byte N14, Gn3
    .byte N05, As3
    .byte W04
    .byte W08
    .byte N14, Gn3
    .byte N28, Ds4
    .byte TIE, Ds4
    .byte W01
    .byte N06, As3
    .byte N10, As3
    .byte W14
    .byte W08
    .byte N06, Ds4
    .byte N10, Ds4
    .byte N07, Gn3
    .byte N15, As3
    .byte N14, Gn3
    .byte N28, Ds4
    .byte TIE, Ds4
    .byte W01
    .byte N06, As3
    .byte N10, As3
    .byte N14, Cn4
    .byte N06, Ds4
    .byte N10, Ds4
    .byte N08, Gn4
    .byte W14
    .byte N15, An4
    .byte W07
    .byte N23, Fn4
    .byte N07, Gn4
    .byte N06, Dn4
    .byte N10, Dn4
    .byte N08, Fn4
    .byte W07
    .byte N23, Dn4
    .byte N07, Fn3
    .byte N15, An3
    .byte N14, Fn3
    .byte N66, Fn4
    .byte N06, Dn4
    .byte N03, Dn4
    .byte N05, Fn3
    .byte N11, Gn3
    .byte N15, Ds3
    .byte N14, Fn3
    .byte W15
    .byte W14
    .byte N06, Cn4
    .byte N10, Cn4
    .byte W14
    .byte W08
    .byte N06, Fn4
    .byte N10, Fn4
    .byte N07, Gn3
    .byte N15, As3
    .byte N14, Gn3
    .byte W15
    .byte W14
    .byte N06, Fn4
    .byte N10, Fn4
    .byte W14
    .byte W08
    .byte N06, As4
    .byte N03, As4
    .byte N14, Cn4
    .byte N15, Ds4
    .byte N14, Fn4
    .byte W15
    .byte W14
    .byte N06, As3
    .byte N10, As3
    .byte W14
    .byte W08
    .byte N06, As3
    .byte N10, As3
    .byte N07, Fn3
    .byte N15, As3
    .byte N14, Fn3
    .byte W15
    .byte W14
    .byte N06, Fn4
    .byte N10, Fn4
    .byte W14
    .byte W08
    .byte N06, Fn4
    .byte N10, Fn4
    .byte N07, As3
    .byte N06, An3
    .byte N06, As3
    .byte N06, Cn4
    .byte N05, Dn4
    .byte N05, En4
    .byte N05, Fn4
    .byte N23, Fn4
    .byte N07, Fn4
    .byte N15, Fn4
    .byte N96, Gn4
    .byte TIE, Gn4
    .byte W56
    .byte W01
    .byte N07, Gn4
    .byte N06, Dn4
    .byte N06, En4
    .byte N06, Fn4
    .byte N05, Gn4
    .byte N05, An4
    .byte N05, Bn4
    .byte N23, Fn4
    .byte N07, Fn4
    .byte N15, Fn4
    .byte N22, Gn4
    .byte N06, Gn4
    .byte N10, Gn4
    .byte W07
    .byte N23, Gs4
    .byte N22, Gs4
    .byte N28, An4
    .byte TIE, An4
    .byte W01
    .byte N08, An4
    .byte N04, Dn4
    .byte N04, Ds4
    .byte N05, Bn3
    .byte N04, Bn3
    .byte N08, Bn4
    .byte N05, Gn4
    .byte N04, Bn4
    .byte N04, Dn4
    .byte N04, Gn4
    .byte N08, Gn4
    .byte N05, Dn4
    .byte N04, Gn4
    .byte N05, Bn3
    .byte N04, Dn4
    .byte N04, Dn4
    .byte N04, Bn3
    .byte N08, Bn2
    .byte N08, Bn2
    .byte W14
    .byte W15
    .byte W14
    .byte W15
    .byte W14
    .byte N15, An3
    .byte N14, Gn3
    .byte W15
    .byte W14
    .byte W08
    .byte N06, Gn3
    .byte N10, Gn3
    .byte W07
    .byte W08
    .byte N06, Gn3
    .byte N10, Gn3
    .byte W07
    .byte N15, Fs3
    .byte N14, Gn3
    .byte W15
    .byte W14
    .byte W15
    .byte W14
    .byte W15
    .byte W14
    .byte N15, An3
    .byte N14, Gn3
    .byte W15
    .byte W14
    .byte W08
    .byte N06, Gn3
    .byte N10, Gn3
    .byte W07
    .byte W08
    .byte N06, Gn3
    .byte N10, Gn3
    .byte W07
    .byte N15, Fs3
    .byte N14, Gn3
    .byte W15
    .byte W14
    .byte W15
    .byte W14
    .byte W15
    .byte W14
    .byte N15, An3
    .byte N14, Gn3
    .byte W15
    .byte W14
    .byte W08
    .byte N06, Gn3
    .byte N10, Gn3
    .byte W07
    .byte W08
    .byte N06, Gn3
    .byte N10, Gn3
    .byte W07
    .byte N15, Fs3
    .byte N14, Gn3
    .byte W15
    .byte W14
    .byte W15
    .byte W14
    .byte W15
    .byte W14
    .byte N15, An3
    .byte N14, Gn3
    .byte W15
    .byte W14
    .byte W08
    .byte N06, Gn3
    .byte N10, Gn3
    .byte W07
    .byte W08
    .byte N06, Gn3
    .byte N10, Gn3
    .byte W07
    .byte N15, Bn3
    .byte N14, Cn4
    .byte GOTO
    .word mus_tcg_duelthemegrleader_1_mainloop1

mus_tcg_duelthemegrleader_2:
	.byte KEYSH, mus_tcg_duelthemegrleader_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
    .byte N04, Gs4
    .byte N12, An4
    .byte N08, An4
    .byte N14, Gn4
    .byte N08, Gn4
    .byte N14, En4
    .byte N08, En4
    .byte N05, Dn4
    .byte N04, En4
    .byte N08, Ds4
    .byte N07, En4
    .byte N08, Cn4
    .byte N08, An3
    .byte N05, Gn3
    .byte N04, An3
    .byte N04, Gs3
    .byte N04, Gn3
    .byte N08, An3
    .byte N08, An3
    .byte N08, Cn4
    .byte N07, Gn4
    .byte N05, Ds5
    .byte N68, En5
    .byte TIE, En5
    .byte W02
    .byte N14, En5
mus_tcg_duelthemegrleader_2_mainloop1:
    .byte N08, An4
    .byte N08, An4
    .byte N06, Cn4
    .byte N09, Cn4
    .byte W08
    .byte N06, Cn4
    .byte N10, Cn4
    .byte W07
    .byte W08
    .byte N06, Cn4
    .byte N10, Cn4
    .byte W07
    .byte N15, Dn4
    .byte N14, Cn4
    .byte W15
    .byte N06, Cn4
    .byte N09, Cn4
    .byte W08
    .byte N06, Cn4
    .byte N10, Cn4
    .byte W07
    .byte W08
    .byte N06, Cn4
    .byte N10, Cn4
    .byte W07
    .byte N15, Bn3
    .byte N14, Cn4
    .byte W15
    .byte N06, Cn4
    .byte N09, Cn4
    .byte W08
    .byte N06, Cn4
    .byte N10, Cn4
    .byte W07
    .byte W08
    .byte N06, Cn4
    .byte N10, Cn4
    .byte W07
    .byte N15, Dn4
    .byte N14, Cn4
    .byte W15
    .byte N06, Cn4
    .byte N09, Cn4
    .byte W08
    .byte N06, Cn4
    .byte N10, Cn4
    .byte W07
    .byte W08
    .byte N06, Cn4
    .byte N10, Cn4
    .byte W07
    .byte N06, Cn4
    .byte N06, Dn4
    .byte N06, Ds4
    .byte N05, En4
    .byte N05, Gn4
    .byte N05, Gs4
    .byte N08, An4
    .byte N08, An4
    .byte N06, Cn4
    .byte N09, Cn4
    .byte W08
    .byte N06, Cn4
    .byte N10, Cn4
    .byte W07
    .byte W08
    .byte N06, Cn4
    .byte N10, Cn4
    .byte W07
    .byte N15, Dn4
    .byte N14, Cn4
    .byte W15
    .byte N06, Cn4
    .byte N09, Cn4
    .byte W08
    .byte N06, Cn4
    .byte N10, Cn4
    .byte W07
    .byte W08
    .byte N06, Cn4
    .byte N10, Cn4
    .byte W07
    .byte N15, Bn3
    .byte N14, Cn4
    .byte W15
    .byte N06, Cn4
    .byte N09, Cn4
    .byte W08
    .byte N06, Cn4
    .byte N10, Cn4
    .byte W07
    .byte W08
    .byte N06, Cn4
    .byte N10, Cn4
    .byte W07
    .byte N15, Dn4
    .byte N14, Cn4
    .byte W15
    .byte N06, Cn4
    .byte N09, Cn4
    .byte W08
    .byte N06, Cn4
    .byte N10, Cn4
    .byte W07
    .byte W08
    .byte N06, Cn4
    .byte N10, Cn4
    .byte W07
    .byte N06, Gn3
    .byte N06, Gs3
    .byte N06, An3
    .byte N05, Cn4
    .byte N05, Dn4
    .byte N05, Ds4
    .byte N23, En4
    .byte N07, Gn4
    .byte N06, Cn4
    .byte N10, Cn4
    .byte N96, Fs4
    .byte TIE, Fs4
    .byte W05
    .byte N06, Cn4
    .byte N10, Cn4
    .byte N08, En4
    .byte N07, Fs4
    .byte N15, Gn4
    .byte N08, Fs4
    .byte N07, En4
    .byte N05, Dn4
    .byte W04
    .byte N22, Fs4
    .byte N23, En4
    .byte N07, Cn4
    .byte N06, Cn4
    .byte N10, Cn4
    .byte N96, Dn4
    .byte TIE, Dn4
    .byte W32
    .byte W02
    .byte W08
    .byte N08, En4
    .byte N05, Gn3
    .byte N05, An3
    .byte N06, Gn3
    .byte N15, Dn4
    .byte N14, Cn4
    .byte N23, En4
    .byte N07, Gn4
    .byte N06, Cn4
    .byte N10, Cn4
    .byte N96, Fs4
    .byte TIE, Fs4
    .byte W05
    .byte N06, Cn4
    .byte N10, Cn4
    .byte N08, En4
    .byte N07, Fs4
    .byte N15, Gn4
    .byte N08, Fs4
    .byte N07, En4
    .byte N05, Dn4
    .byte W04
    .byte N22, Fs4
    .byte N23, Bn4
    .byte N07, Gn4
    .byte N06, Cn4
    .byte N10, Cn4
    .byte N96, An4
    .byte TIE, An4
    .byte W32
    .byte W02
    .byte W08
    .byte N08, En4
    .byte N05, Gn3
    .byte N05, An3
    .byte N06, Gn3
    .byte N15, Dn4
    .byte N08, Cn4
    .byte N04, Gn4
    .byte N04, Gs4
    .byte N23, An4
    .byte N07, Gn4
    .byte N06, Cn4
    .byte N10, Cn4
    .byte N14, Dn4
    .byte N23, Fn4
    .byte N22, Gn4
    .byte N72, En4
    .byte N15, En4
    .byte N14, Fn4
    .byte N15, Gn4
    .byte N14, An4
    .byte N23, En4
    .byte N07, Cn4
    .byte N06, Cn4
    .byte N10, Cn4
    .byte N14, Dn4
    .byte N23, An3
    .byte N04, Ds4
    .byte N19, En4
    .byte N84, Cn4
    .byte TIE, Cn4
    .byte W03
    .byte N14, Cn4
    .byte N06, Dn4
    .byte N06, En4
    .byte N06, Fn4
    .byte N05, Fs4
    .byte N05, Gn4
    .byte N05, Gs4
    .byte N23, An4
    .byte N07, Gn4
    .byte N06, Cn4
    .byte N10, Cn4
    .byte N14, Dn4
    .byte N23, Fn4
    .byte N22, Gn4
    .byte N08, Fn4
    .byte N07, Fn4
    .byte N04, As4
    .byte N20, Cn5
    .byte N07, As4
    .byte N06, Cn4
    .byte N10, Cn4
    .byte N14, Fn4
    .byte N28, Gs4
    .byte TIE, Gs4
    .byte W01
    .byte N23, As4
    .byte N04, An4
    .byte N04, Gs4
    .byte N28, Gn4
    .byte TIE, Gn4
    .byte W01
    .byte N15, Gn4
    .byte N28, An4
    .byte TIE, An4
    .byte W01
    .byte N14, An4
    .byte N28, Cn5
    .byte TIE, Cn5
    .byte W01
    .byte N15, Cn5
    .byte N28, Bn4
    .byte TIE, Bn4
    .byte W01
    .byte N14, Bn4
    .byte N08, Gn4
    .byte N08, Gn4
    .byte W14
    .byte N06, Gn3
    .byte N06, Gs3
    .byte N06, An3
    .byte N05, Cn4
    .byte N05, Dn4
    .byte N05, Ds4
    .byte N23, En4
    .byte N07, Gn4
    .byte N06, Cn4
    .byte N10, Cn4
    .byte N96, Fs4
    .byte TIE, Fs4
    .byte W05
    .byte N06, Cn4
    .byte N10, Cn4
    .byte N08, En4
    .byte N07, Fs4
    .byte N15, Gn4
    .byte N08, Fs4
    .byte N07, En4
    .byte N05, Dn4
    .byte W04
    .byte N22, Fs4
    .byte N23, En4
    .byte N07, Cn4
    .byte N06, Cn4
    .byte N10, Cn4
    .byte N96, Dn4
    .byte TIE, Dn4
    .byte W32
    .byte W02
    .byte W08
    .byte N08, En4
    .byte N05, Gn3
    .byte N05, An3
    .byte N06, Gn3
    .byte N15, Dn4
    .byte N14, Cn4
    .byte N23, En4
    .byte N07, Gn4
    .byte N06, Cn4
    .byte N10, Cn4
    .byte N96, Fs4
    .byte TIE, Fs4
    .byte W05
    .byte N06, Cn4
    .byte N10, Cn4
    .byte N08, En4
    .byte N07, Fs4
    .byte N15, Gn4
    .byte N08, Fs4
    .byte N07, En4
    .byte N05, Dn4
    .byte W04
    .byte N22, Fs4
    .byte N23, Bn4
    .byte N07, Gn4
    .byte N06, Cn4
    .byte N10, Cn4
    .byte N96, An4
    .byte TIE, An4
    .byte W32
    .byte W02
    .byte N08, An4
    .byte N08, En4
    .byte N05, Gn3
    .byte N05, An3
    .byte N06, Gn3
    .byte N06, Gn3
    .byte N06, Gs3
    .byte N06, An3
    .byte N05, Cn4
    .byte N05, Dn4
    .byte N05, Ds4
    .byte N23, En4
    .byte N07, Gn4
    .byte N06, Cn4
    .byte N10, Cn4
    .byte N96, Fs4
    .byte TIE, Fs4
    .byte W05
    .byte N06, Cn4
    .byte N10, Cn4
    .byte N08, En4
    .byte N07, Fs4
    .byte N15, Gn4
    .byte N08, Fs4
    .byte N07, En4
    .byte N05, Dn4
    .byte W04
    .byte N22, Fs4
    .byte N23, En4
    .byte N07, Cn4
    .byte N06, Cn4
    .byte N10, Cn4
    .byte N96, Dn4
    .byte TIE, Dn4
    .byte W32
    .byte W02
    .byte W08
    .byte N08, En4
    .byte N05, Gn3
    .byte N05, An3
    .byte N06, Gn3
    .byte N15, Dn4
    .byte N14, Cn4
    .byte N23, En4
    .byte N07, Gn4
    .byte N06, Cn4
    .byte N10, Cn4
    .byte N96, Fs4
    .byte TIE, Fs4
    .byte W05
    .byte N06, Cn4
    .byte N10, Cn4
    .byte N08, En4
    .byte N07, Fs4
    .byte N15, Gn4
    .byte N08, Fs4
    .byte N07, En4
    .byte N05, Dn4
    .byte W04
    .byte N22, Fs4
    .byte N23, Bn4
    .byte N07, Gn4
    .byte N06, Cn4
    .byte N10, Cn4
    .byte N96, An4
    .byte TIE, An4
    .byte W32
    .byte W02
    .byte N05, Gn3
    .byte N06, Cn4
    .byte N06, Fn4
    .byte N14, Gn4
    .byte N08, Gn4
    .byte N15, An4
    .byte N07, An4
    .byte N05, An4
    .byte N96, As4
    .byte TIE, As4
    .byte W44
    .byte W01
    .byte N15, As4
    .byte N08, Gn4
    .byte N07, As4
    .byte N04, Cs5
    .byte N20, Dn5
    .byte N22, Cn5
    .byte N08, As4
    .byte N07, Cn5
    .byte N23, An4
    .byte N07, As4
    .byte N08, An4
    .byte N08, As4
    .byte N08, Cn5
    .byte N07, Cn5
    .byte N23, An4
    .byte N22, Fn4
    .byte N08, Dn4
    .byte N07, Fn4
    .byte N04, Gs4
    .byte N68, An4
    .byte TIE, An4
    .byte W02
    .byte N14, As3
    .byte N05, Cs4
    .byte N11, Dn4
    .byte N14, As3
    .byte N96, Gn4
    .byte TIE, Gn4
    .byte W48
    .byte W01
    .byte N15, Gn4
    .byte N14, Ds4
    .byte N08, Ds4
    .byte N06, As3
    .byte N03, As3
    .byte N08, As4
    .byte N14, As4
    .byte N15, Cn5
    .byte N07, Cn5
    .byte N23, An4
    .byte N07, As4
    .byte N08, An4
    .byte N08, As4
    .byte N08, An4
    .byte N07, An4
    .byte N23, Fn4
    .byte N07, Dn4
    .byte N08, Fn4
    .byte N08, Dn4
    .byte N04, Gs4
    .byte N96, An4
    .byte TIE, An4
    .byte W02
    .byte N15, Gn3
    .byte N14, An3
    .byte N23, Gn4
    .byte N07, An4
    .byte N08, Gn4
    .byte N08, An4
    .byte N08, As4
    .byte N07, Gn4
    .byte N05, Bn4
    .byte N54, Cn5
    .byte N23, Cn5
    .byte N07, As4
    .byte N08, Cn5
    .byte N08, As4
    .byte N08, Fs4
    .byte N07, As4
    .byte N23, Dn4
    .byte N04, An4
    .byte N19, As4
    .byte N08, Fs4
    .byte N07, Fs4
    .byte N05, Gs4
    .byte N40, An4
    .byte N22, Gn4
    .byte N08, Gn4
    .byte N14, Dn4
    .byte N08, Dn4
    .byte N15, En4
    .byte N07, En4
    .byte N24, Fn4
    .byte N06, Fn4
    .byte N06, Cs4
    .byte N10, Cs4
    .byte N28, Gn4
    .byte TIE, Gn4
    .byte W01
    .byte N14, An4
    .byte N08, An4
    .byte N15, As4
    .byte N07, As4
    .byte N28, Cn5
    .byte TIE, Cn5
    .byte W01
    .byte N15, Cn5
    .byte N96, Dn5
    .byte TIE, Dn5
    .byte W60
    .byte W03
    .byte N28, Dn5
    .byte TIE, Dn5
    .byte W01
    .byte N28, Cn5
    .byte TIE, Cn5
    .byte W01
    .byte N15, Cn5
    .byte N28, Dn5
    .byte TIE, Dn5
    .byte W01
    .byte N14, Dn5
    .byte N28, Dn5
    .byte TIE, Dn5
    .byte W01
    .byte N15, Dn5
    .byte N04, Ds5
    .byte N32, En5
    .byte TIE, En5
    .byte W03
    .byte N06, En5
    .byte N05, En4
    .byte N04, En4
    .byte N08, Dn5
    .byte N05, Bn4
    .byte N04, Dn5
    .byte N04, Gn4
    .byte N04, Bn4
    .byte N08, Bn4
    .byte N05, Gn4
    .byte N04, Bn4
    .byte N05, Dn4
    .byte N04, Gn4
    .byte N04, Gn4
    .byte N04, Dn4
    .byte N08, En4
    .byte N08, En4
    .byte N06, Cn4
    .byte N09, Cn4
    .byte W08
    .byte N06, Cn4
    .byte N10, Cn4
    .byte W07
    .byte W08
    .byte N06, Cn4
    .byte N10, Cn4
    .byte W07
    .byte N15, Dn4
    .byte N14, Cn4
    .byte W15
    .byte N06, Cn4
    .byte N09, Cn4
    .byte W08
    .byte N06, Cn4
    .byte N10, Cn4
    .byte W07
    .byte W08
    .byte N06, Cn4
    .byte N10, Cn4
    .byte W07
    .byte N15, Bn3
    .byte N14, Cn4
    .byte W15
    .byte N06, Cn4
    .byte N09, Cn4
    .byte W08
    .byte N06, Cn4
    .byte N10, Cn4
    .byte W07
    .byte W08
    .byte N06, Cn4
    .byte N10, Cn4
    .byte W07
    .byte N15, Dn4
    .byte N14, Cn4
    .byte W15
    .byte N06, Cn4
    .byte N09, Cn4
    .byte W08
    .byte N06, Cn4
    .byte N10, Cn4
    .byte W07
    .byte W08
    .byte N06, Cn4
    .byte N10, Cn4
    .byte W07
    .byte N15, Bn3
    .byte N14, Cn4
    .byte W15
    .byte N06, Cn4
    .byte N09, Cn4
    .byte W08
    .byte N06, Cn4
    .byte N10, Cn4
    .byte W07
    .byte W08
    .byte N06, Cn4
    .byte N10, Cn4
    .byte W07
    .byte N15, Dn4
    .byte N14, Cn4
    .byte W15
    .byte N06, Cn4
    .byte N09, Cn4
    .byte W08
    .byte N06, Cn4
    .byte N10, Cn4
    .byte W07
    .byte W08
    .byte N06, Cn4
    .byte N10, Cn4
    .byte W07
    .byte N15, Bn3
    .byte N14, Cn4
    .byte W15
    .byte N06, Cn4
    .byte N09, Cn4
    .byte W08
    .byte N06, Cn4
    .byte N10, Cn4
    .byte W07
    .byte W08
    .byte N06, Cn4
    .byte N10, Cn4
    .byte W07
    .byte N15, Dn4
    .byte N14, Cn4
    .byte W15
    .byte N06, Cn4
    .byte N09, Cn4
    .byte W08
    .byte N06, Cn4
    .byte N10, Cn4
    .byte W07
    .byte W08
    .byte N06, Cn4
    .byte N10, Cn4
    .byte W07
    .byte N06, Cn4
    .byte N06, Dn4
    .byte N06, Ds4
    .byte N05, En4
    .byte N05, Gn4
    .byte N05, Gs4
    .byte GOTO
    .word mus_tcg_duelthemegrleader_2_mainloop1

mus_tcg_duelthemegrleader_3:
	.byte KEYSH, mus_tcg_duelthemegrleader_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte VOICE, 13
    .byte VOL, 16
    .byte N15, An2
    .byte N05, An2
    .byte W04
    .byte N14, Cn3
    .byte N05, Cn3
    .byte W04
    .byte N14, Dn3
    .byte N05, Dn4
    .byte W04
    .byte N08, Dn3
    .byte N08, Ds3
    .byte N07, En3
    .byte N08, Gn2
    .byte N08, En2
    .byte N08, Gn2
    .byte N07, Gs2
    .byte N08, An2
    .byte W17
    .byte W05
    .byte N23, As2
    .byte N04, As2
    .byte W04
    .byte N08, As2
    .byte N05, Fn3
    .byte W04
    .byte N14, As3
    .byte N15, Fn3
    .byte N14, As2
mus_tcg_duelthemegrleader_3_mainloop1:
    .byte N15, An2
    .byte N06, Gn3
    .byte W03
    .byte N07, An2
    .byte N05, An2
    .byte W04
    .byte N06, Gn3
    .byte W03
    .byte N08, Gn3
    .byte N07, Gs3
    .byte N05, An3
    .byte W04
    .byte N06, Gn3
    .byte W03
    .byte N14, Cn3
    .byte N15, Dn3
    .byte N14, En3
    .byte N15, An2
    .byte N06, Gn3
    .byte W03
    .byte N07, An2
    .byte N05, An2
    .byte W04
    .byte N02, An2
    .byte W07
    .byte N08, Gn3
    .byte N07, Gs3
    .byte N05, An3
    .byte W04
    .byte N03, An2
    .byte W06
    .byte N14, Fs2
    .byte N15, Gn2
    .byte N14, Gs2
    .byte N15, An2
    .byte N06, Gn3
    .byte W03
    .byte N07, An2
    .byte N05, An2
    .byte W04
    .byte N06, Gn3
    .byte W03
    .byte N08, Gn3
    .byte N07, Gs3
    .byte N05, An3
    .byte W04
    .byte N06, Gn3
    .byte W03
    .byte N14, Cn3
    .byte N15, Dn3
    .byte N14, En3
    .byte N15, An2
    .byte N06, Gn3
    .byte W03
    .byte N07, An2
    .byte N05, An2
    .byte W04
    .byte N02, An2
    .byte W07
    .byte N08, Gn3
    .byte N07, Gs3
    .byte N05, An3
    .byte W04
    .byte N03, An2
    .byte W06
    .byte N14, Fs2
    .byte N15, Gn2
    .byte N14, Gs2
    .byte N15, An2
    .byte N06, Gn3
    .byte W03
    .byte N07, An2
    .byte N05, An2
    .byte W04
    .byte N06, Gn3
    .byte W03
    .byte N08, Gn3
    .byte N07, Gs3
    .byte N05, An3
    .byte W04
    .byte N06, Gn3
    .byte W03
    .byte N14, Cn3
    .byte N15, Dn3
    .byte N14, En3
    .byte N15, An2
    .byte N06, Gn3
    .byte W03
    .byte N07, An2
    .byte N05, An2
    .byte W04
    .byte N02, An2
    .byte W07
    .byte N08, Gn3
    .byte N07, Gs3
    .byte N05, An3
    .byte W04
    .byte N03, An2
    .byte W06
    .byte N14, Fs2
    .byte N15, Gn2
    .byte N14, Gs2
    .byte N15, An2
    .byte N06, Gn3
    .byte W03
    .byte N07, An2
    .byte N05, An2
    .byte W04
    .byte N06, Gn3
    .byte W03
    .byte N08, Gn3
    .byte N07, Gs3
    .byte N05, An3
    .byte W04
    .byte N06, Gn3
    .byte W03
    .byte N14, Cn3
    .byte N15, Dn3
    .byte N14, En3
    .byte N15, An2
    .byte N06, Gn3
    .byte W03
    .byte N07, An2
    .byte N05, An2
    .byte W04
    .byte N02, An2
    .byte W07
    .byte N08, Gn3
    .byte N07, Gs3
    .byte N05, An3
    .byte W04
    .byte N03, An2
    .byte W06
    .byte N14, Fs2
    .byte N15, Gn2
    .byte N14, Gs2
    .byte N15, An2
    .byte N05, An2
    .byte W04
    .byte N07, An2
    .byte N06, Gn3
    .byte W03
    .byte N05, En2
    .byte W04
    .byte N08, Gn2
    .byte N07, Gs2
    .byte N05, An2
    .byte W04
    .byte N06, Cn4
    .byte W03
    .byte N14, Cn3
    .byte N15, Dn3
    .byte N14, Cn3
    .byte N15, An2
    .byte N05, An2
    .byte W04
    .byte N07, An2
    .byte N06, Gn3
    .byte W03
    .byte N05, En2
    .byte W04
    .byte N08, Gn2
    .byte N07, Gs2
    .byte N05, An2
    .byte W04
    .byte N06, Cn4
    .byte W03
    .byte N14, Fs2
    .byte N15, Gn2
    .byte N14, Gs2
    .byte N15, An2
    .byte N05, An2
    .byte W04
    .byte N07, An2
    .byte N06, Gn3
    .byte W03
    .byte N05, En2
    .byte W04
    .byte N08, Gn2
    .byte N07, Gs2
    .byte N05, An2
    .byte W04
    .byte N06, Cn4
    .byte W03
    .byte N14, Cn3
    .byte N15, Dn3
    .byte N14, Cn3
    .byte N15, An2
    .byte N05, An2
    .byte W04
    .byte N07, An2
    .byte N06, Cn4
    .byte W03
    .byte N05, En2
    .byte W04
    .byte N08, Gn2
    .byte N07, Gs2
    .byte N05, An2
    .byte W04
    .byte N06, Cn4
    .byte W03
    .byte N14, Fs2
    .byte N15, Gn2
    .byte N14, Gs2
    .byte N15, An2
    .byte N05, An2
    .byte W04
    .byte N07, An2
    .byte N06, Gn3
    .byte W03
    .byte N05, En2
    .byte W04
    .byte N08, Gn2
    .byte N07, Gs2
    .byte N05, An2
    .byte W04
    .byte N06, Cn4
    .byte W03
    .byte N14, Cn3
    .byte N15, Dn3
    .byte N14, Cn3
    .byte N15, An2
    .byte N05, An2
    .byte W04
    .byte N07, An2
    .byte N06, Gn3
    .byte W03
    .byte N05, En2
    .byte W04
    .byte N08, Gn2
    .byte N07, Gs2
    .byte N05, An2
    .byte W04
    .byte N06, Cn4
    .byte W03
    .byte N14, Fs2
    .byte N15, Gn2
    .byte N14, Gs2
    .byte N15, An2
    .byte N05, An2
    .byte W04
    .byte N07, An2
    .byte N06, Gn3
    .byte W03
    .byte N05, En2
    .byte W04
    .byte N08, Gn2
    .byte N07, Gs2
    .byte N05, An2
    .byte W04
    .byte N06, Cn4
    .byte W03
    .byte N14, Cn3
    .byte N15, Dn3
    .byte N14, Cn3
    .byte N15, An2
    .byte N05, An2
    .byte W04
    .byte N07, An2
    .byte N06, Cn4
    .byte W03
    .byte N05, En2
    .byte W04
    .byte N08, Gn2
    .byte N07, Gs2
    .byte N05, An2
    .byte W04
    .byte N06, Cn4
    .byte W03
    .byte N14, Fs2
    .byte N15, Gn2
    .byte N14, Gs2
    .byte N15, Gn2
    .byte N05, Gn2
    .byte W04
    .byte N07, Gn2
    .byte N06, Fn3
    .byte W03
    .byte N05, Dn2
    .byte W04
    .byte N08, Fn2
    .byte N07, Fs2
    .byte N05, Gn2
    .byte W04
    .byte N06, As3
    .byte W03
    .byte N14, As2
    .byte N15, Cn3
    .byte N14, As2
    .byte N15, Gn2
    .byte N05, Gn2
    .byte W04
    .byte N07, Gn2
    .byte N06, Fn3
    .byte W03
    .byte N05, Dn2
    .byte W04
    .byte N08, Fn2
    .byte N07, Fs2
    .byte N05, Gn2
    .byte W04
    .byte N06, As3
    .byte W03
    .byte N14, En2
    .byte N15, Fn2
    .byte N14, Fs2
    .byte N15, Fn2
    .byte N05, Fn2
    .byte W04
    .byte N07, Fn2
    .byte N06, An3
    .byte W03
    .byte N05, Cn3
    .byte W04
    .byte N08, En3
    .byte N07, Fn3
    .byte N05, Fn2
    .byte W04
    .byte N06, Cn4
    .byte W03
    .byte N14, Fn3
    .byte N15, As2
    .byte N14, Cn3
    .byte N15, Fn2
    .byte N05, Fn2
    .byte W04
    .byte N07, Fn2
    .byte N06, An3
    .byte W03
    .byte N05, Cn3
    .byte W04
    .byte N08, En3
    .byte N07, Fn3
    .byte N05, Fn2
    .byte W04
    .byte N06, Cn4
    .byte W03
    .byte N14, Fn3
    .byte N15, As2
    .byte N14, Cn3
    .byte N15, Gn2
    .byte N05, Gn2
    .byte W04
    .byte N07, Gn2
    .byte N06, Fn3
    .byte W03
    .byte N05, Dn2
    .byte W04
    .byte N08, Fn2
    .byte N07, Fs2
    .byte N05, Gn2
    .byte W04
    .byte N06, As3
    .byte W03
    .byte N14, Fn2
    .byte N15, Gn2
    .byte N14, Fn2
    .byte N15, Ds2
    .byte N05, Ds2
    .byte W04
    .byte N07, Ds2
    .byte N06, As3
    .byte W03
    .byte N05, As2
    .byte W04
    .byte N08, Cs3
    .byte N07, Dn3
    .byte N05, Ds3
    .byte W04
    .byte N06, Cs4
    .byte W03
    .byte N14, Ds2
    .byte N15, Ds3
    .byte N14, Ds2
    .byte N08, Dn3
    .byte N05, An2
    .byte W04
    .byte N05, Dn2
    .byte W04
    .byte N05, An2
    .byte W03
    .byte N05, Dn2
    .byte W04
    .byte N05, An2
    .byte W04
    .byte N08, En3
    .byte N05, Bn2
    .byte W03
    .byte N05, En2
    .byte W04
    .byte N05, Bn2
    .byte W04
    .byte N05, En2
    .byte W04
    .byte N05, Bn2
    .byte W03
    .byte N08, Gn3
    .byte N05, Dn3
    .byte W04
    .byte N05, Gn2
    .byte W04
    .byte N05, Dn3
    .byte W03
    .byte N05, Gn2
    .byte W04
    .byte N05, Dn3
    .byte W04
    .byte N08, An3
    .byte N05, En3
    .byte W03
    .byte N05, An2
    .byte W04
    .byte N05, En3
    .byte W04
    .byte N05, An2
    .byte W04
    .byte N05, En3
    .byte W03
    .byte N08, Dn3
    .byte N05, An2
    .byte W04
    .byte N05, Dn2
    .byte W04
    .byte N05, An2
    .byte W03
    .byte N08, As2
    .byte N05, Fn3
    .byte W04
    .byte N08, As3
    .byte N05, Gs3
    .byte W03
    .byte N15, An2
    .byte N05, An2
    .byte W04
    .byte N07, An2
    .byte N06, Gn3
    .byte W03
    .byte N05, En2
    .byte W04
    .byte N08, Gn2
    .byte N07, Gs2
    .byte N05, An2
    .byte W04
    .byte N06, Cn4
    .byte W03
    .byte N14, Cn3
    .byte N15, Dn3
    .byte N14, Cn3
    .byte N15, An2
    .byte N05, An2
    .byte W04
    .byte N07, An2
    .byte N06, Gn3
    .byte W03
    .byte N05, En2
    .byte W04
    .byte N08, Gn2
    .byte N07, Gs2
    .byte N05, An2
    .byte W04
    .byte N06, Cn4
    .byte W03
    .byte N14, Fs2
    .byte N15, Gn2
    .byte N14, Gs2
    .byte N15, An2
    .byte N05, An2
    .byte W04
    .byte N07, An2
    .byte N06, Gn3
    .byte W03
    .byte N05, En2
    .byte W04
    .byte N08, Gn2
    .byte N07, Gs2
    .byte N05, An2
    .byte W04
    .byte N06, Cn4
    .byte W03
    .byte N14, Cn3
    .byte N15, Dn3
    .byte N14, Cn3
    .byte N15, An2
    .byte N05, An2
    .byte W04
    .byte N07, An2
    .byte N06, Cn4
    .byte W03
    .byte N05, En2
    .byte W04
    .byte N08, Gn2
    .byte N07, Gs2
    .byte N05, An2
    .byte W04
    .byte N06, Cn4
    .byte W03
    .byte N14, Fs2
    .byte N15, Gn2
    .byte N14, Gs2
    .byte N15, An2
    .byte N05, An2
    .byte W04
    .byte N07, An2
    .byte N06, Gn3
    .byte W03
    .byte N05, En2
    .byte W04
    .byte N08, Gn2
    .byte N07, Gs2
    .byte N05, An2
    .byte W04
    .byte N06, Cn4
    .byte W03
    .byte N14, Cn3
    .byte N15, Dn3
    .byte N14, Cn3
    .byte N15, An2
    .byte N05, An2
    .byte W04
    .byte N07, An2
    .byte N06, Gn3
    .byte W03
    .byte N05, En2
    .byte W04
    .byte N08, Gn2
    .byte N07, Gs2
    .byte N05, An2
    .byte W04
    .byte N06, Cn4
    .byte W03
    .byte N14, Fs2
    .byte N15, Gn2
    .byte N14, Gs2
    .byte N15, An2
    .byte N05, An2
    .byte W04
    .byte N07, An2
    .byte N06, Gn3
    .byte W03
    .byte N05, En2
    .byte W04
    .byte N08, Gn2
    .byte N07, Gs2
    .byte N05, An2
    .byte W04
    .byte N06, Cn4
    .byte W03
    .byte N14, Cn3
    .byte N15, Dn3
    .byte N14, Cn3
    .byte N15, An2
    .byte N05, An2
    .byte W04
    .byte N07, An2
    .byte N06, Cn4
    .byte W03
    .byte N05, En2
    .byte W04
    .byte N08, Gn2
    .byte N07, Gs2
    .byte N05, An2
    .byte W04
    .byte N06, Cn4
    .byte W03
    .byte N14, Fs2
    .byte N15, Gn2
    .byte N14, Gs2
    .byte N15, An2
    .byte N05, An2
    .byte W04
    .byte N07, An2
    .byte N06, Gn3
    .byte W03
    .byte N05, En2
    .byte W04
    .byte N08, Gn2
    .byte N07, Gs2
    .byte N05, An2
    .byte W04
    .byte N06, Cn4
    .byte W03
    .byte N14, Cn3
    .byte N15, Dn3
    .byte N14, Cn3
    .byte N15, An2
    .byte N05, An2
    .byte W04
    .byte N07, An2
    .byte N06, Gn3
    .byte W03
    .byte N05, En2
    .byte W04
    .byte N08, Gn2
    .byte N07, Gs2
    .byte N05, An2
    .byte W04
    .byte N06, Cn4
    .byte W03
    .byte N14, Fs2
    .byte N15, Gn2
    .byte N14, Gs2
    .byte N15, An2
    .byte N05, An2
    .byte W04
    .byte N07, An2
    .byte N06, Gn3
    .byte W03
    .byte N05, En2
    .byte W04
    .byte N08, Gn2
    .byte N07, Gs2
    .byte N05, An2
    .byte W04
    .byte N06, Cn4
    .byte W03
    .byte N14, Cn3
    .byte N15, Dn3
    .byte N14, Cn3
    .byte N15, An2
    .byte N05, An2
    .byte W04
    .byte N07, An2
    .byte N06, Cn4
    .byte W03
    .byte N05, En2
    .byte W04
    .byte N08, Gn2
    .byte N07, Gs2
    .byte N05, An2
    .byte W04
    .byte N06, Cn4
    .byte W03
    .byte N14, Fs2
    .byte N15, Gn2
    .byte N14, Gs2
    .byte N15, An2
    .byte N05, An2
    .byte W04
    .byte N07, An2
    .byte N06, Gn3
    .byte W03
    .byte N05, En2
    .byte W04
    .byte N08, Gn2
    .byte N07, Gs2
    .byte N05, An2
    .byte W04
    .byte N06, Cn4
    .byte W03
    .byte N14, Cn3
    .byte N15, Dn3
    .byte N14, Cn3
    .byte N15, An2
    .byte N05, An2
    .byte W04
    .byte N07, An2
    .byte N06, Gn3
    .byte W03
    .byte N05, En2
    .byte W04
    .byte N08, Gn2
    .byte N07, Gs2
    .byte N05, An2
    .byte W04
    .byte N06, Cn4
    .byte W03
    .byte N14, Fs2
    .byte N15, Gn2
    .byte N14, Gs2
    .byte N15, An2
    .byte N05, An2
    .byte W04
    .byte N07, An2
    .byte N06, Gn3
    .byte W03
    .byte N05, En2
    .byte W04
    .byte N08, Gn2
    .byte N07, Gs2
    .byte N05, An2
    .byte W04
    .byte N06, Cn4
    .byte W03
    .byte N14, Cn3
    .byte N15, Dn3
    .byte N14, Cn3
    .byte N05, An2
    .byte W04
    .byte N06, An3
    .byte W03
    .byte N08, Gn3
    .byte N05, An3
    .byte W03
    .byte N06, Gn3
    .byte W03
    .byte N05, En2
    .byte W04
    .byte N08, Gn2
    .byte N07, Gs2
    .byte N08, An2
    .byte W08
    .byte N14, An2
    .byte N05, An2
    .byte W04
    .byte N15, Gn2
    .byte N04, Gn2
    .byte W04
    .byte N15, Fn2
    .byte N05, Fn2
    .byte W04
    .byte N07, Fn2
    .byte N06, Gn3
    .byte W03
    .byte N05, Cn3
    .byte W04
    .byte N08, Ds3
    .byte N07, Fn3
    .byte N05, Fn2
    .byte W04
    .byte N06, As3
    .byte W03
    .byte N14, Fn3
    .byte N15, Cn3
    .byte N14, Ds3
    .byte N15, Fn2
    .byte N05, Fn2
    .byte W04
    .byte N07, Fn2
    .byte N06, Gn3
    .byte W03
    .byte N05, Cn3
    .byte W04
    .byte N08, Ds3
    .byte N07, Fn3
    .byte N05, Fn2
    .byte W04
    .byte N06, As3
    .byte W03
    .byte N14, Fn3
    .byte N15, Cn3
    .byte N14, Ds3
    .byte N15, Fn2
    .byte N05, Fn2
    .byte W04
    .byte N07, Fn2
    .byte N06, As3
    .byte W03
    .byte N05, Cn3
    .byte W04
    .byte N08, Ds3
    .byte N07, Fn3
    .byte N05, Fn2
    .byte W04
    .byte N06, Fn4
    .byte W03
    .byte N14, Fn3
    .byte N15, Cn3
    .byte N14, Ds3
    .byte N15, Fn2
    .byte N05, Fn2
    .byte W04
    .byte N07, Fn2
    .byte N06, Dn4
    .byte W03
    .byte N05, Cn3
    .byte W04
    .byte N08, Ds3
    .byte N07, Fn3
    .byte N05, Fn2
    .byte W04
    .byte N06, Dn4
    .byte W03
    .byte N14, Fn3
    .byte N15, Cn3
    .byte N14, Ds3
    .byte N15, Fn2
    .byte N05, Fn2
    .byte W04
    .byte N07, Fn2
    .byte N06, Gn3
    .byte W03
    .byte N05, Cn3
    .byte W04
    .byte N08, Ds3
    .byte N07, Fn3
    .byte N05, Fn2
    .byte W04
    .byte N06, As3
    .byte W03
    .byte N14, Fn3
    .byte N15, Cn3
    .byte N14, Ds3
    .byte N15, Fn2
    .byte N05, Fn2
    .byte W04
    .byte N07, Fn2
    .byte N06, Gn3
    .byte W03
    .byte N05, Cn3
    .byte W04
    .byte N08, Ds3
    .byte N07, Fn3
    .byte N05, Fn2
    .byte W04
    .byte N06, Gn3
    .byte W03
    .byte N14, Fn3
    .byte N15, Cn3
    .byte N14, Ds3
    .byte N15, As2
    .byte N05, As2
    .byte W04
    .byte N07, As2
    .byte N06, An3
    .byte W03
    .byte N05, Fn2
    .byte W04
    .byte N08, An2
    .byte N07, As2
    .byte N05, As2
    .byte W04
    .byte N06, Dn4
    .byte W03
    .byte N14, Fn3
    .byte N15, An3
    .byte N14, Fn3
    .byte N15, As2
    .byte N05, As2
    .byte W04
    .byte N07, As2
    .byte N06, Dn4
    .byte W03
    .byte N05, Fn2
    .byte W04
    .byte N08, An2
    .byte N07, As2
    .byte N05, As2
    .byte W04
    .byte N06, An3
    .byte W03
    .byte N14, Fn2
    .byte N15, An2
    .byte N14, Fn2
    .byte N15, Gs2
    .byte N05, Gs2
    .byte W04
    .byte N07, Gs2
    .byte N06, Gn3
    .byte W03
    .byte N05, Ds3
    .byte W04
    .byte N08, Gn3
    .byte N07, Gs3
    .byte N05, Gs2
    .byte W04
    .byte N06, Cn4
    .byte W03
    .byte N14, Ds3
    .byte N15, Gn3
    .byte N14, Ds3
    .byte N15, Dn2
    .byte N05, Dn2
    .byte W04
    .byte N07, Dn2
    .byte N06, Cn4
    .byte W03
    .byte N05, An2
    .byte W04
    .byte N08, Cn3
    .byte N07, Dn3
    .byte N05, Dn2
    .byte W04
    .byte N06, Fn4
    .byte W03
    .byte N14, An2
    .byte N15, Cn3
    .byte N14, An2
    .byte N15, Gn2
    .byte N05, Gn2
    .byte W04
    .byte N07, Gn2
    .byte N06, Fn3
    .byte W03
    .byte N05, Dn3
    .byte W04
    .byte N08, Fn3
    .byte N07, Gn3
    .byte N05, Gn2
    .byte W04
    .byte N06, Fn3
    .byte W03
    .byte N14, Gn2
    .byte N15, Dn3
    .byte N14, Cs3
    .byte N15, Ds2
    .byte N05, Ds2
    .byte W04
    .byte N07, Ds2
    .byte N06, As3
    .byte W03
    .byte N05, As2
    .byte W04
    .byte N08, Cs3
    .byte N07, Ds3
    .byte N05, Ds2
    .byte W04
    .byte N06, Cs4
    .byte W03
    .byte N14, Ds3
    .byte N15, As2
    .byte N14, Cs3
    .byte N08, Dn3
    .byte N05, An2
    .byte W04
    .byte N05, Dn2
    .byte W04
    .byte N06, Cn4
    .byte W02
    .byte N05, Dn2
    .byte W04
    .byte N03, Dn2
    .byte W06
    .byte N14, En2
    .byte N05, En2
    .byte W04
    .byte N06, Gn4
    .byte W03
    .byte N14, En3
    .byte N15, Bn2
    .byte N14, Dn3
    .byte N08, En3
    .byte N05, En2
    .byte W04
    .byte N03, En2
    .byte W06
    .byte N06, Dn4
    .byte W02
    .byte N05, En2
    .byte W04
    .byte N08, En3
    .byte N08, Dn3
    .byte N07, En3
    .byte N05, En2
    .byte W04
    .byte N06, Dn4
    .byte W03
    .byte N14, Bn2
    .byte N15, Dn3
    .byte N14, Bn2
    .byte N08, Dn3
    .byte N05, An2
    .byte W04
    .byte N05, Dn2
    .byte W04
    .byte N06, Cn4
    .byte W02
    .byte N05, Dn2
    .byte W04
    .byte N03, Dn2
    .byte W06
    .byte N14, En2
    .byte N05, En2
    .byte W04
    .byte N06, Dn4
    .byte W03
    .byte N14, En3
    .byte N15, As2
    .byte N06, Dn4
    .byte W03
    .byte N04, As2
    .byte W04
    .byte N08, As2
    .byte N05, As3
    .byte W04
    .byte N14, En2
    .byte N15, En2
    .byte N05, En2
    .byte W04
    .byte N07, Dn3
    .byte N08, En3
    .byte N05, Dn2
    .byte W04
    .byte N05, Ds2
    .byte W04
    .byte N05, En2
    .byte W03
    .byte N08, Gn2
    .byte N05, En2
    .byte W04
    .byte N05, Gn2
    .byte W04
    .byte N05, Gs2
    .byte W03
    .byte N15, An2
    .byte N06, Gn3
    .byte W03
    .byte N07, An2
    .byte N05, An2
    .byte W04
    .byte N06, Gn3
    .byte W03
    .byte N08, Gn3
    .byte N07, Gs3
    .byte N05, An3
    .byte W04
    .byte N06, Gn3
    .byte W03
    .byte N14, Cn3
    .byte N15, Dn3
    .byte N14, En3
    .byte N15, An2
    .byte N06, Gn3
    .byte W03
    .byte N07, An2
    .byte N05, An2
    .byte W04
    .byte N02, An2
    .byte W07
    .byte N08, Gn3
    .byte N07, Gs3
    .byte N05, An3
    .byte W04
    .byte N03, An2
    .byte W06
    .byte N14, Fs2
    .byte N15, Gn2
    .byte N14, Gs2
    .byte N15, An2
    .byte N06, Gn3
    .byte W03
    .byte N07, An2
    .byte N05, An2
    .byte W04
    .byte N06, Gn3
    .byte W03
    .byte N08, Gn3
    .byte N07, Gs3
    .byte N05, An3
    .byte W04
    .byte N06, Gn3
    .byte W03
    .byte N14, Cn3
    .byte N15, Dn3
    .byte N14, En3
    .byte N15, An2
    .byte N06, Gn3
    .byte W03
    .byte N07, An2
    .byte N05, An2
    .byte W04
    .byte N02, An2
    .byte W07
    .byte N08, Gn3
    .byte N07, Gs3
    .byte N05, An3
    .byte W04
    .byte N03, An2
    .byte W06
    .byte N14, Fs2
    .byte N15, Gn2
    .byte N14, Gs2
    .byte N15, An2
    .byte N06, Gn3
    .byte W03
    .byte N07, An2
    .byte N05, An2
    .byte W04
    .byte N06, Gn3
    .byte W03
    .byte N08, Gn3
    .byte N07, Gs3
    .byte N05, An3
    .byte W04
    .byte N06, Gn3
    .byte W03
    .byte N14, Cn3
    .byte N15, Dn3
    .byte N14, En3
    .byte N15, An2
    .byte N06, Gn3
    .byte W03
    .byte N07, An2
    .byte N05, An2
    .byte W04
    .byte N02, An2
    .byte W07
    .byte N08, Gn3
    .byte N07, Gs3
    .byte N05, An3
    .byte W04
    .byte N03, An2
    .byte W06
    .byte N14, Fs2
    .byte N15, Gn2
    .byte N14, Gs2
    .byte N15, An2
    .byte N06, Gn3
    .byte W03
    .byte N07, An2
    .byte N05, An2
    .byte W04
    .byte N06, Gn3
    .byte W03
    .byte N08, Gn3
    .byte N07, Gs3
    .byte N05, An3
    .byte W04
    .byte N06, Gn3
    .byte W03
    .byte N14, Cn3
    .byte N15, Dn3
    .byte N14, En3
    .byte N15, An2
    .byte N06, Gn3
    .byte W03
    .byte N07, An2
    .byte N05, An2
    .byte W04
    .byte N02, An2
    .byte W07
    .byte N08, Gn3
    .byte N07, Gs3
    .byte N05, An3
    .byte W04
    .byte N03, An2
    .byte W06
    .byte N14, Fs2
    .byte N15, Gn2
    .byte N14, Gs2
    .byte GOTO
    .word mus_tcg_duelthemegrleader_3_mainloop1

mus_tcg_duelthemegrleader_4:
	.byte KEYSH, mus_tcg_duelthemegrleader_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
    .byte N15, Gn2
    .byte N08, Dn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N14, Gn2
    .byte N08, Fn2
    .byte N04, Dn2
    .byte N05, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N08, Cn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N05, Cn2
    .byte N05, Cn2
    .byte N06, Cn2
    .byte N15, Dn2
    .byte N08, Cn2
    .byte N07, Dn2
    .byte N05, Dn2
    .byte N06, Dn2
    .byte N06, Dn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N06, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N14, Cn2
mus_tcg_duelthemegrleader_4_mainloop1:
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Cn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N07, Dn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Cn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N07, Dn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Cn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N07, Dn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Cn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N04, Dn2
    .byte N04, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Cn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N07, Dn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Cn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N07, Dn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Cn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N07, Dn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Cn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N08, Gn2
    .byte N04, Dn2
    .byte N04, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N08, Cn2
    .byte N07, Dn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Cn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N07, Dn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Cn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N07, Dn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Cn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Gn2
    .byte N15, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N15, Dn2
    .byte N08, Gn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N08, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N15, Dn2
    .byte N08, Gn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N08, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N04, Dn2
    .byte N05, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Cn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N07, Dn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Cn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N07, Dn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Cn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N07, Dn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Cn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N04, Dn2
    .byte N04, Dn2
    .byte N05, Dn2
    .byte N06, Dn2
    .byte N06, Dn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N06, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Fn2
    .byte N07, Dn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Cn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N07, Dn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Cn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N07, Dn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Cn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N07, Dn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Cn2
    .byte N14, Gn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N08, Gn2
    .byte N04, Dn2
    .byte N04, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N14, Cn2
    .byte N08, Dn2
    .byte N15, Cn2
    .byte N07, Dn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Cn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N07, Dn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Cn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N07, Dn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Cn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N07, Dn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Cn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N08, Gn2
    .byte N04, Dn2
    .byte N04, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N08, Fn2
    .byte N07, Dn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Cn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N07, Dn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Cn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N16, Dn2
    .byte N08, Fn2
    .byte N04, Dn2
    .byte N04, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N15, Dn2
    .byte N08, Gn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N08, Fn2
    .byte N08, Cn2
    .byte N14, Gn2
    .byte N15, Dn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N08, Fn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Fn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N15, Dn2
    .byte N08, Gn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N08, Fn2
    .byte N08, Dn2
    .byte N14, Gn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Dn2
    .byte N15, Cn2
    .byte N14, Dn2
    .byte N08, Fn2
    .byte N08, Gn2
    .byte N08, Dn2
    .byte N07, Cn2
    .byte N05, Dn2
    .byte N06, Dn2
    .byte N06, Dn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N06, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N08, Fn2
    .byte N07, Dn2
    .byte N96, Bn2
    .byte TIE, Bn2
    .byte W06
    .byte W13
    .byte W17
    .byte W17
    .byte W17
    .byte W17
    .byte W17
    .byte W17
    .byte W13
    .byte W17
    .byte W17
    .byte W17
    .byte W17
    .byte W17
    .byte W17
    .byte W13
    .byte W17
    .byte W17
    .byte W17
    .byte W17
    .byte W17
    .byte W02
    .byte N05, Fn2
    .byte N06, Fn2
    .byte N06, Fn2
    .byte N14, Gn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N14, Gn2
    .byte N08, Fn2
    .byte N08, Gn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N14, Gn2
    .byte N08, Fn2
    .byte N08, Gn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N14, Gn2
    .byte N08, Fn2
    .byte N08, Gn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N14, Gn2
    .byte N08, Fn2
    .byte N08, Gn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N14, Gn2
    .byte N08, Fn2
    .byte N08, Gn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N14, Gn2
    .byte N08, Fn2
    .byte N08, Gn2
    .byte N08, Fn2
    .byte N07, Fn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N14, Gn2
    .byte N08, Fn2
    .byte N08, Gn2
    .byte N08, Fn2
    .byte N04, Dn2
    .byte N04, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte GOTO
    .word mus_tcg_duelthemegrleader_4_mainloop1

@******************************************************@
	.align 2

mus_tcg_duelthemegrleader:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_duelthemegrleader_pri	@ Priority
	.byte mus_tcg_duelthemegrleader_rev	@ Reverb

	.word mus_tcg_duelthemegrleader_grp

	.word mus_tcg_duelthemegrleader_1
	.word mus_tcg_duelthemegrleader_2
	.word mus_tcg_duelthemegrleader_3
	.word mus_tcg_duelthemegrleader_4

	.end
