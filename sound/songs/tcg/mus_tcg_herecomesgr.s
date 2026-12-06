	.include "MPlayDef.s"

	.equ mus_tcg_herecomesgr_grp, voicegroup_tcg_gbc
	.equ mus_tcg_herecomesgr_pri, 0
	.equ mus_tcg_herecomesgr_rev, reverb_set+50
	.equ mus_tcg_herecomesgr_mvl, 80
	.equ mus_tcg_herecomesgr_key, 0
	.equ mus_tcg_herecomesgr_tbs, 1

	.section .rodata
	.global mus_tcg_herecomesgr
	.align 2

mus_tcg_herecomesgr_1:
	.byte KEYSH, mus_tcg_herecomesgr_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
mus_tcg_herecomesgr_1_mainloop1:
    .byte W11
    .byte W12
    .byte W11
    .byte W17
    .byte W17
    .byte W11
    .byte W07
    .byte W06
    .byte W11
    .byte W17
    .byte W06
    .byte W11
    .byte W12
    .byte W11
    .byte N07, Fs3
    .byte N06, Gn3
    .byte N32, Gs3
    .byte TIE, Gs3
    .byte W01
    .byte N32, Gn3
    .byte TIE, Gn3
    .byte W02
    .byte N06, Fs3
    .byte N06, Fn3
    .byte W11
    .byte W12
    .byte W11
    .byte W17
    .byte W17
    .byte W11
    .byte W07
    .byte W06
    .byte W11
    .byte W17
    .byte W06
    .byte W11
    .byte W12
    .byte W11
    .byte N12, Gn3
    .byte N06, Cn4
    .byte W06
    .byte N12, As3
    .byte N06, An3
    .byte N06, As3
    .byte N11, Gs3
    .byte N11, Fn3
    .byte N12, Cn3
    .byte N11, Cs3
    .byte N11, Cn5
    .byte N12, Cn5
    .byte W11
    .byte W12
    .byte N11, As4
    .byte N03, Dn2
    .byte W02
    .byte N03, Dn2
    .byte W03
    .byte N03, Dn2
    .byte W02
    .byte N03, Dn2
    .byte W03
    .byte N03, Dn2
    .byte W02
    .byte N03, Dn2
    .byte W03
    .byte W12
    .byte W11
    .byte W12
    .byte W11
    .byte N11, Cn5
    .byte N12, Cn5
    .byte W11
    .byte N07, Fs3
    .byte N06, Gn3
    .byte N32, Gs3
    .byte TIE, Gs3
    .byte W01
    .byte N32, Gn3
    .byte TIE, Gn3
    .byte W02
    .byte N06, Fs3
    .byte N06, Fn3
    .byte N11, Cn5
    .byte N12, Cn5
    .byte W11
    .byte W12
    .byte N11, As4
    .byte N03, Dn2
    .byte W02
    .byte N03, Dn2
    .byte W03
    .byte N03, Dn2
    .byte W02
    .byte N03, Dn2
    .byte W03
    .byte N03, Dn2
    .byte W02
    .byte N03, Dn2
    .byte W03
    .byte W12
    .byte W11
    .byte W12
    .byte W11
    .byte N11, Cn5
    .byte N12, Cn5
    .byte N11, Cn4
    .byte W12
    .byte N06, Gn3
    .byte N06, Gs3
    .byte N07, An3
    .byte N06, An3
    .byte N06, Cn4
    .byte N06, Cn4
    .byte N07, Gn3
    .byte N06, Gs3
    .byte N11, Gn3
    .byte N12, As3
    .byte N11, Gn3
    .byte W12
    .byte W11
    .byte W12
    .byte W11
    .byte W12
    .byte W11
    .byte W17
    .byte W06
    .byte W17
    .byte W06
    .byte W12
    .byte N11, Cn5
    .byte W12
    .byte N11, Fn3
    .byte W11
    .byte N23, Gn3
    .byte W17
    .byte W06
    .byte W17
    .byte W06
    .byte W17
    .byte W06
    .byte W17
    .byte W06
    .byte W17
    .byte W06
    .byte W12
    .byte N11, As4
    .byte W12
    .byte N11, Cn5
    .byte W12
    .byte N11, Gn3
    .byte N12, Fn3
    .byte N11, Gn3
    .byte N12, Gn3
    .byte N11, Dn3
    .byte N23, Gn3
    .byte W17
    .byte W06
    .byte W17
    .byte W06
    .byte W17
    .byte W06
    .byte W17
    .byte W06
    .byte W17
    .byte W06
    .byte W12
    .byte N11, Cn5
    .byte W12
    .byte N11, Fn3
    .byte N09, Gn3
    .byte N04, Gn3
    .byte N11, Gn3
    .byte N12, Fn3
    .byte N11, Gn3
    .byte N12, Gn3
    .byte W11
    .byte N23, Gn3
    .byte N44, Gs4
    .byte TIE, Gs4
    .byte W01
    .byte N03, Gs4
    .byte W05
    .byte N02, Gs4
    .byte W05
    .byte N03, Gs4
    .byte W05
    .byte N02, Gs4
    .byte W04
    .byte N44, Gn4
    .byte TIE, Gn4
    .byte W02
    .byte N07, Fn3
    .byte N06, Fs3
    .byte N11, Gn3
    .byte N04, Gn4
    .byte N04, Gn4
    .byte N04, Cn5
    .byte N03, Gn4
    .byte N04, Fn4
    .byte N03, Cn5
    .byte N04, As4
    .byte N03, Fn4
    .byte N04, Ds5
    .byte N04, As4
    .byte N04, Gs5
    .byte N03, Ds5
    .byte N04, Cs6
    .byte N03, Gs5
    .byte N04, Fs6
    .byte N03, Cs6
    .byte N09, Gn3
    .byte N04, Gn3
    .byte N11, Gn3
    .byte N12, Fn3
    .byte N11, Gn3
    .byte N12, Gn3
    .byte N11, As4
    .byte N12, As4
    .byte W11
    .byte W12
    .byte N11, As3
    .byte W12
    .byte N03, Gn3
    .byte W02
    .byte N03, Gn3
    .byte W02
    .byte N03, Gn3
    .byte W02
    .byte N02, Gn3
    .byte N23, Fn3
    .byte N23, Fs3
    .byte N11, As4
    .byte N12, As4
    .byte W11
    .byte W12
    .byte N11, As3
    .byte N12, As3
    .byte N03, Cn3
    .byte W02
    .byte N03, Cn3
    .byte W02
    .byte N03, Cn3
    .byte W02
    .byte N02, Cn3
    .byte N07, Fs3
    .byte N06, Gn3
    .byte N32, Gs3
    .byte TIE, Gs3
    .byte W02
    .byte N09, Gn3
    .byte N04, Gn3
    .byte N11, Gn3
    .byte N12, Fn3
    .byte N11, Gn3
    .byte N12, Gn3
    .byte N11, As4
    .byte N12, As4
    .byte W11
    .byte W12
    .byte N11, As3
    .byte W12
    .byte N03, Gn3
    .byte W02
    .byte N03, Gn3
    .byte W02
    .byte N03, Gn3
    .byte W02
    .byte N02, Gn3
    .byte N23, Fn3
    .byte N23, Fs3
    .byte N12, Gn3
    .byte N05, Cn5
    .byte N07, Cn5
    .byte N06, Gn3
    .byte N07, Gn3
    .byte N11, Fs3
    .byte N05, Bn4
    .byte N08, Bn4
    .byte N06, Fs3
    .byte N06, Fs3
    .byte N12, Fn3
    .byte N05, As4
    .byte N07, As4
    .byte N06, Fn3
    .byte N07, Fn3
    .byte N11, Ds3
    .byte N05, Gs4
    .byte N08, Gs4
    .byte N06, Ds3
    .byte N06, Ds3
    .byte N23, Cn3
    .byte N23, Cs3
    .byte GOTO
    .word mus_tcg_herecomesgr_1_mainloop1

mus_tcg_herecomesgr_2:
	.byte KEYSH, mus_tcg_herecomesgr_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
mus_tcg_herecomesgr_2_mainloop1:
    .byte N09, Gn3
    .byte N04, Gn3
    .byte N11, Gn3
    .byte N12, Fn3
    .byte N11, Gn3
    .byte N12, Gn3
    .byte W11
    .byte W12
    .byte W11
    .byte W17
    .byte W17
    .byte W11
    .byte N07, Cn3
    .byte N06, Cs3
    .byte N11, Dn3
    .byte N23, Fn3
    .byte N09, Gn3
    .byte N04, Gn3
    .byte N11, Gn3
    .byte N12, Fn3
    .byte N11, Gn3
    .byte N12, Gn3
    .byte W11
    .byte W12
    .byte W11
    .byte N07, Bn3
    .byte N06, Cn4
    .byte N32, Cs4
    .byte TIE, Cs4
    .byte W01
    .byte N32, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte N06, Bn3
    .byte N06, As3
    .byte N09, Gn3
    .byte N04, Gn3
    .byte N11, Gn3
    .byte N12, Fn3
    .byte N11, Gn3
    .byte N12, Gn3
    .byte W11
    .byte W12
    .byte W11
    .byte W17
    .byte W17
    .byte W11
    .byte N07, Cn3
    .byte N06, Cs3
    .byte N11, Dn3
    .byte N23, Fn3
    .byte N09, Gn3
    .byte N04, Gn3
    .byte N11, Gn3
    .byte N12, Fn3
    .byte N11, Gn3
    .byte N12, Gn3
    .byte W11
    .byte W12
    .byte W11
    .byte N12, Gn3
    .byte N06, Gn4
    .byte N06, Gn4
    .byte N12, Cs4
    .byte N06, Cn4
    .byte N06, Cs4
    .byte N11, Cn4
    .byte N11, As3
    .byte N12, Fn3
    .byte N11, Gs3
    .byte N09, Gn3
    .byte N04, Gn3
    .byte N11, Gn3
    .byte N12, Fn3
    .byte N11, Gn3
    .byte N12, Gn3
    .byte N11, Dn5
    .byte N12, Dn5
    .byte W11
    .byte W12
    .byte N11, Cn5
    .byte N04, Gn2
    .byte W02
    .byte N03, Gn2
    .byte W02
    .byte N04, Gn2
    .byte W02
    .byte N03, Gn2
    .byte W02
    .byte N04, Gn2
    .byte W02
    .byte N03, Gn2
    .byte W02
    .byte N07, Cs3
    .byte N17, Dn3
    .byte N23, Fn3
    .byte N09, Gn3
    .byte N04, Gn3
    .byte N11, Gn3
    .byte N12, Fn3
    .byte N11, Gn3
    .byte N12, Gn3
    .byte N11, Dn5
    .byte N12, Dn5
    .byte W11
    .byte N07, Bn3
    .byte N06, Cn4
    .byte N32, Cs4
    .byte TIE, Cs4
    .byte W01
    .byte N32, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte N06, Bn3
    .byte N06, As3
    .byte N09, Gn3
    .byte N04, Gn3
    .byte N11, Gn3
    .byte N12, Fn3
    .byte N11, Gn3
    .byte N12, Gn3
    .byte N11, Dn5
    .byte N12, Dn5
    .byte W11
    .byte W12
    .byte N11, Cn5
    .byte N04, Gn2
    .byte W02
    .byte N03, Gn2
    .byte W02
    .byte N04, Gn2
    .byte W02
    .byte N03, Gn2
    .byte W02
    .byte N04, Gn2
    .byte W02
    .byte N03, Gn2
    .byte W02
    .byte N07, Cs3
    .byte N17, Dn3
    .byte N23, Fn3
    .byte N09, Gn3
    .byte N04, Gn3
    .byte N11, Gn3
    .byte N12, Fn3
    .byte N11, Gn3
    .byte N12, Gn3
    .byte N11, Gn5
    .byte N12, Gn5
    .byte N11, Gn4
    .byte N12, Gn4
    .byte N06, Cn4
    .byte N06, Cs4
    .byte N07, Dn4
    .byte N06, Dn4
    .byte N06, Fn4
    .byte N06, Fn4
    .byte N07, Cn4
    .byte N06, Cs4
    .byte N11, Cn4
    .byte N23, En3
    .byte N23, Fn3
    .byte N23, Fs3
    .byte N09, Gn3
    .byte N04, Gn3
    .byte N11, Gn3
    .byte N12, Fn3
    .byte N11, Gn3
    .byte N12, Gn3
    .byte N05, Dn5
    .byte N07, Dn5
    .byte N12, Dn3
    .byte N11, Cs4
    .byte N07, Dn4
    .byte N06, Dn4
    .byte N06, Fn4
    .byte N06, Fn4
    .byte N05, Cn4
    .byte N04, Cs4
    .byte N05, Cn4
    .byte N06, As3
    .byte N06, As3
    .byte N12, Cn4
    .byte N04, As3
    .byte N04, Cn4
    .byte N05, As3
    .byte N23, En3
    .byte N23, Fn3
    .byte N23, Fs3
    .byte N09, Gn3
    .byte N04, Gn3
    .byte N11, Gn3
    .byte N12, Fn3
    .byte N11, Gn3
    .byte N12, Gn3
    .byte N11, Fn5
    .byte W12
    .byte N11, Gn5
    .byte W12
    .byte N11, Cs4
    .byte N07, Dn4
    .byte N06, Dn4
    .byte N06, Fn4
    .byte N06, Fn4
    .byte N04, Cn4
    .byte N05, Cs4
    .byte N05, Cn4
    .byte N06, As3
    .byte N06, As3
    .byte N23, En3
    .byte N23, Fn3
    .byte N23, Fs3
    .byte N09, Gn3
    .byte N04, Gn3
    .byte N11, Gn3
    .byte N12, Fn3
    .byte N11, Gn3
    .byte N12, Gn3
    .byte N05, Dn5
    .byte N07, Dn5
    .byte N12, Dn3
    .byte N11, Cs4
    .byte N07, Dn4
    .byte N06, Dn4
    .byte N06, Fn4
    .byte N06, Dn4
    .byte N05, Cn4
    .byte N04, Cs4
    .byte N05, Cn4
    .byte N06, As3
    .byte N06, As3
    .byte N12, Cn4
    .byte N04, As3
    .byte N04, Cn4
    .byte N05, As3
    .byte N12, Cn3
    .byte N06, Bn2
    .byte N04, As2
    .byte N04, An2
    .byte N04, Gs2
    .byte N23, As3
    .byte N04, An2
    .byte N04, Bn2
    .byte N04, Cn3
    .byte N04, En3
    .byte N04, Gn3
    .byte N03, Cn4
    .byte N03, Fn4
    .byte N03, An4
    .byte N09, Cn4
    .byte N04, Cn4
    .byte N11, Cn4
    .byte N12, As3
    .byte N11, Cn4
    .byte N12, Cn4
    .byte N05, Cn5
    .byte N07, Cn5
    .byte N06, Gn2
    .byte W07
    .byte N06, Gn2
    .byte W06
    .byte W12
    .byte N11, Fn4
    .byte N12, Fn4
    .byte N03, Cn4
    .byte W02
    .byte N02, Cn4
    .byte W03
    .byte N03, Cn4
    .byte W02
    .byte N02, Cn4
    .byte N23, As3
    .byte N23, Bn3
    .byte N09, Cn4
    .byte N04, Cn4
    .byte N11, Cn4
    .byte N12, As3
    .byte N11, Cn4
    .byte N12, Cn4
    .byte N05, Cn5
    .byte N07, Cn5
    .byte N06, Gn2
    .byte W07
    .byte N06, Gn2
    .byte W06
    .byte W12
    .byte N11, Fn4
    .byte N12, Fn4
    .byte N03, Cn4
    .byte W02
    .byte N02, Cn4
    .byte W03
    .byte N03, Cn4
    .byte W02
    .byte N02, Cn4
    .byte N07, Bn3
    .byte N06, Cn4
    .byte N32, Cs4
    .byte TIE, Cs4
    .byte W02
    .byte N09, Cn4
    .byte N04, Cn4
    .byte N11, Cn4
    .byte N12, As3
    .byte N11, Cn4
    .byte N12, Cn4
    .byte N05, Cn5
    .byte N07, Cn5
    .byte N06, Gn2
    .byte W07
    .byte N06, Gn2
    .byte W06
    .byte W12
    .byte N11, Fn4
    .byte N12, Fn4
    .byte N03, Cn4
    .byte W02
    .byte N02, Cn4
    .byte W03
    .byte N03, Cn4
    .byte W02
    .byte N02, Cn4
    .byte N23, As3
    .byte N23, Bn3
    .byte N12, Cn4
    .byte N05, Fn5
    .byte N07, Fn5
    .byte N06, Cn4
    .byte N07, Cn4
    .byte N11, Bn3
    .byte N05, En5
    .byte N08, En5
    .byte N06, Bn3
    .byte N06, Bn3
    .byte N12, As3
    .byte N05, Ds5
    .byte N07, Ds5
    .byte N06, As3
    .byte N07, As3
    .byte N11, Gs3
    .byte N05, Cs5
    .byte N08, Cs5
    .byte N06, Gs3
    .byte N06, Gs3
    .byte N23, Fn3
    .byte N23, Fs3
    .byte GOTO
    .word mus_tcg_herecomesgr_2_mainloop1

mus_tcg_herecomesgr_3:
	.byte KEYSH, mus_tcg_herecomesgr_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte VOICE, 9
    .byte VOL, 16
mus_tcg_herecomesgr_3_mainloop1:
    .byte N09, Gn2
    .byte W04
    .byte N11, Gn2
    .byte N12, Fn2
    .byte N11, Gn2
    .byte W17
    .byte W17
    .byte W11
    .byte W17
    .byte W17
    .byte W11
    .byte N06, Cn2
    .byte N07, Cs2
    .byte N11, Dn2
    .byte N23, Fn2
    .byte N09, Gn2
    .byte W04
    .byte N11, Gn2
    .byte N12, Fn2
    .byte N11, Gn2
    .byte W17
    .byte W17
    .byte W11
    .byte N07, Gs2
    .byte N06, An2
    .byte N32, As2
    .byte TIE, As2
    .byte W01
    .byte N44, An2
    .byte TIE, An2
    .byte W01
    .byte N09, Gn2
    .byte W04
    .byte N11, Gn2
    .byte N12, Fn2
    .byte N11, Gn2
    .byte W17
    .byte W17
    .byte W11
    .byte W17
    .byte W17
    .byte W11
    .byte N06, Cn2
    .byte N07, Cs2
    .byte N11, Dn2
    .byte N23, Fn2
    .byte N09, Gn2
    .byte W04
    .byte N11, Gn2
    .byte N12, Fn2
    .byte N11, Gn2
    .byte W17
    .byte W16
    .byte N11, Cs3
    .byte N12, Dn3
    .byte VOL, 32
    .byte N11, Cn4
    .byte VOL, 16
    .byte N12, Cs3
    .byte N11, Cn3
    .byte N12, As2
    .byte N11, Cn3
    .byte N12, Fn2
    .byte N11, Gs2
    .byte VOL, 16
    .byte N09, Gn2
    .byte W04
    .byte N11, Gn2
    .byte N12, Fn2
    .byte N11, Gn2
    .byte W12
    .byte N11, Gn5
    .byte VOL, 48
    .byte N12, Gn5
    .byte VOL, 32
    .byte N11, Fn2
    .byte N12, Gn2
    .byte N11, Fn5
    .byte VOL, 16
    .byte W11
    .byte W12
    .byte N06, Cn2
    .byte N07, Cs2
    .byte N11, Dn2
    .byte N23, Fn2
    .byte VOL, 16
    .byte N09, Gn2
    .byte W04
    .byte N11, Gn2
    .byte N12, Fn2
    .byte N11, Gn2
    .byte W12
    .byte N11, Gn5
    .byte VOL, 48
    .byte N12, Gn5
    .byte VOL, 16
    .byte W11
    .byte N07, Gs2
    .byte N06, An2
    .byte N32, As2
    .byte TIE, As2
    .byte W01
    .byte N44, An2
    .byte TIE, An2
    .byte W01
    .byte VOL, 16
    .byte N09, Gn2
    .byte W04
    .byte N11, Gn2
    .byte N12, Fn2
    .byte N11, Gn2
    .byte W12
    .byte N11, Gn5
    .byte VOL, 48
    .byte N12, Gn5
    .byte VOL, 32
    .byte N11, Fn2
    .byte N12, Gn2
    .byte N11, Fn5
    .byte VOL, 16
    .byte W11
    .byte W12
    .byte N06, Cn2
    .byte N07, Cs2
    .byte N11, Dn2
    .byte N23, Fn2
    .byte N09, Gn2
    .byte W04
    .byte N11, Gn2
    .byte N12, Fn2
    .byte N09, Gn2
    .byte W03
    .byte N06, Gn2
    .byte W07
    .byte N11, Fn3
    .byte W12
    .byte N11, Gn3
    .byte W12
    .byte N11, Cs3
    .byte N12, Dn3
    .byte N11, Fn3
    .byte N12, As2
    .byte N11, Fn2
    .byte N12, Gn2
    .byte N11, An2
    .byte N20, As2
    .byte W04
    .byte N03, As2
    .byte W10
    .byte N06, As3
    .byte W06
    .byte N06, As2
    .byte W07
    .byte N06, Gs2
    .byte W06
    .byte N07, Gs2
    .byte N17, An2
    .byte W12
    .byte N06, An3
    .byte W06
    .byte N12, An2
    .byte N11, En2
    .byte N23, Fn2
    .byte N23, Fs2
    .byte VOL, 16
    .byte N09, Gn2
    .byte W04
    .byte N11, Gn2
    .byte N12, Fn2
    .byte N11, Gn2
    .byte W12
    .byte N11, Gn5
    .byte VOL, 48
    .byte N12, Gn5
    .byte VOL, 16
    .byte W11
    .byte W17
    .byte W17
    .byte W17
    .byte W06
    .byte N11, Dn2
    .byte N12, Fn2
    .byte N11, Gn2
    .byte N20, As2
    .byte W04
    .byte N03, As2
    .byte W10
    .byte N06, As3
    .byte W06
    .byte N06, As2
    .byte W07
    .byte N06, Bn2
    .byte W06
    .byte N07, As2
    .byte N06, Bn2
    .byte N11, Cn3
    .byte W12
    .byte N06, Gn2
    .byte W06
    .byte N23, En2
    .byte N23, Fn2
    .byte N23, Fs2
    .byte N09, Gn2
    .byte W04
    .byte N11, Gn2
    .byte N12, Fn2
    .byte N09, Gn2
    .byte W14
    .byte N09, Fn3
    .byte W14
    .byte N09, Gn3
    .byte W03
    .byte W17
    .byte W17
    .byte W17
    .byte W06
    .byte N11, Dn2
    .byte N12, Fn2
    .byte N11, Gn2
    .byte N20, As2
    .byte W04
    .byte N03, As2
    .byte W10
    .byte N06, As3
    .byte W06
    .byte N06, As2
    .byte W07
    .byte N06, Gs2
    .byte W06
    .byte N07, Gs2
    .byte N17, An2
    .byte W12
    .byte N06, An3
    .byte W06
    .byte N12, An2
    .byte N11, En2
    .byte N23, Fn2
    .byte N23, Fs2
    .byte VOL, 16
    .byte N09, Gn2
    .byte W04
    .byte N11, Gn2
    .byte N12, Fn2
    .byte N11, Gn2
    .byte W12
    .byte N11, Gn5
    .byte VOL, 48
    .byte N12, Gn5
    .byte VOL, 16
    .byte W11
    .byte W17
    .byte W17
    .byte W17
    .byte W06
    .byte N11, Dn2
    .byte N12, Fn2
    .byte N11, Gn2
    .byte N20, As2
    .byte W04
    .byte N03, As2
    .byte W10
    .byte N06, As3
    .byte W06
    .byte N06, As2
    .byte W07
    .byte N06, Bn2
    .byte W06
    .byte N07, As2
    .byte N06, Bn2
    .byte N11, Cn3
    .byte W12
    .byte N06, Gs2
    .byte N06, An2
    .byte N12, Cn3
    .byte N06, Dn3
    .byte W06
    .byte N07, Fs3
    .byte N06, Gn3
    .byte N11, As3
    .byte N13, Cn4
    .byte N06, Bn3
    .byte N06, As3
    .byte N32, Dn2
    .byte TIE, Dn2
    .byte W02
    .byte N09, Dn3
    .byte W03
    .byte W12
    .byte N11, Fn5
    .byte VOL, 48
    .byte N12, Fn5
    .byte VOL, 32
    .byte N11, Cn2
    .byte N09, Dn2
    .byte W14
    .byte N04, Gn3
    .byte W09
    .byte N04, Gn2
    .byte W08
    .byte VOL, 16
    .byte N23, Cn2
    .byte N23, Cs2
    .byte N32, Dn2
    .byte TIE, Dn2
    .byte W02
    .byte N09, Dn3
    .byte W03
    .byte W12
    .byte N11, Fn5
    .byte VOL, 48
    .byte N12, Fn5
    .byte VOL, 32
    .byte N11, Cn2
    .byte N09, Dn2
    .byte W14
    .byte N04, Gn3
    .byte W09
    .byte N04, Gn2
    .byte W08
    .byte VOL, 16
    .byte N07, Cs2
    .byte N06, Dn2
    .byte N32, Ds2
    .byte TIE, Ds2
    .byte W01
    .byte N32, Dn2
    .byte TIE, Dn2
    .byte W02
    .byte N09, Dn3
    .byte W03
    .byte W12
    .byte N11, Fn5
    .byte VOL, 48
    .byte N12, Fn5
    .byte VOL, 32
    .byte N11, Cn2
    .byte N09, Dn2
    .byte W14
    .byte N04, Gn3
    .byte W09
    .byte N04, Gn2
    .byte W08
    .byte VOL, 16
    .byte N23, Cn2
    .byte N23, Cs2
    .byte N23, Dn2
    .byte N03, Dn2
    .byte W10
    .byte N23, Cs2
    .byte N03, Cs2
    .byte W09
    .byte N23, Cn2
    .byte W12
    .byte N03, Gs2
    .byte N04, An2
    .byte N28, As2
    .byte N23, Fn2
    .byte N23, Fs2
    .byte GOTO
    .word mus_tcg_herecomesgr_3_mainloop1

mus_tcg_herecomesgr_4:
	.byte KEYSH, mus_tcg_herecomesgr_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
mus_tcg_herecomesgr_4_mainloop1:
    .byte N17, Cn2
    .byte W06
    .byte N12, Fn2
    .byte N11, Cn2
    .byte N17, Dn2
    .byte W06
    .byte N12, Fn2
    .byte N11, Cn2
    .byte N12, Fn2
    .byte N11, Cn2
    .byte N12, Gn2
    .byte N06, Cn2
    .byte N06, Cn2
    .byte N17, Dn2
    .byte W06
    .byte N12, Fn2
    .byte N11, Dn2
    .byte N17, Cn2
    .byte W06
    .byte N12, Fn2
    .byte N11, Cn2
    .byte N17, Dn2
    .byte W06
    .byte N12, Fn2
    .byte N11, Cn2
    .byte N12, Fn2
    .byte N11, Dn2
    .byte N12, Gn2
    .byte N11, Cn2
    .byte N12, Dn2
    .byte N11, Dn2
    .byte N12, Fn2
    .byte N04, Dn2
    .byte N04, Dn2
    .byte N05, Dn2
    .byte N17, Cn2
    .byte W06
    .byte N12, Fn2
    .byte N11, Cn2
    .byte N17, Dn2
    .byte W06
    .byte N12, Fn2
    .byte N11, Cn2
    .byte N12, Fn2
    .byte N11, Cn2
    .byte N08, Gn2
    .byte N08, Cn2
    .byte N08, Cn2
    .byte N17, Dn2
    .byte W06
    .byte N12, Fn2
    .byte N11, Dn2
    .byte N17, Cn2
    .byte W06
    .byte N12, Fn2
    .byte N11, Cn2
    .byte N17, Dn2
    .byte W06
    .byte N12, Fn2
    .byte N11, Cn2
    .byte N12, Cn2
    .byte N11, Dn2
    .byte N12, Gn2
    .byte N06, Dn2
    .byte N06, Dn2
    .byte N12, Dn2
    .byte N11, Dn2
    .byte N12, Cn2
    .byte N11, Dn2
    .byte N17, Cn2
    .byte W06
    .byte N12, Fn2
    .byte N11, Cn2
    .byte N17, Dn2
    .byte W06
    .byte N12, Fn2
    .byte N11, Cn2
    .byte N12, Fn2
    .byte N11, Cn2
    .byte N08, Gn2
    .byte N05, Cn2
    .byte N05, Cn2
    .byte N04, Cn2
    .byte N04, Cn2
    .byte N12, Dn2
    .byte N11, Cn2
    .byte N12, Fn2
    .byte N05, Cn2
    .byte N04, Dn2
    .byte N04, Dn2
    .byte N17, Cn2
    .byte W06
    .byte N12, Fn2
    .byte N11, Cn2
    .byte N17, Dn2
    .byte W06
    .byte N12, Fn2
    .byte N06, Cn2
    .byte N06, Cn2
    .byte N12, Fn2
    .byte N11, Dn2
    .byte N12, Gn2
    .byte N05, Dn2
    .byte N04, Dn2
    .byte N04, Dn2
    .byte N12, Dn2
    .byte N11, Dn2
    .byte N12, Fn2
    .byte N06, Dn2
    .byte N06, Dn2
    .byte N17, Cn2
    .byte W06
    .byte N12, Fn2
    .byte N11, Cn2
    .byte N17, Dn2
    .byte W06
    .byte N12, Fn2
    .byte N11, Cn2
    .byte N12, Fn2
    .byte N11, Cn2
    .byte N08, Gn2
    .byte N05, Cn2
    .byte N05, Cn2
    .byte N04, Cn2
    .byte N04, Cn2
    .byte N12, Dn2
    .byte N11, Cn2
    .byte N12, Fn2
    .byte N05, Cn2
    .byte N04, Dn2
    .byte N04, Dn2
    .byte N12, Cn2
    .byte N11, Cn2
    .byte N12, Fn2
    .byte N06, Cn2
    .byte N06, Cn2
    .byte N12, Dn2
    .byte N11, Cn2
    .byte N12, Fn2
    .byte N11, Cn2
    .byte N12, Fn2
    .byte N11, Dn2
    .byte N12, Gn2
    .byte N06, Dn2
    .byte N06, Dn2
    .byte N12, Dn2
    .byte N06, Fn2
    .byte N06, Dn2
    .byte N12, Dn2
    .byte N11, Dn2
    .byte N12, Cn2
    .byte N06, Fn2
    .byte N06, Dn2
    .byte N12, Dn2
    .byte N11, Dn2
    .byte N12, Dn2
    .byte N11, Cn2
    .byte N17, Gn2
    .byte W06
    .byte N12, Fn2
    .byte N11, Dn2
    .byte N12, Gn2
    .byte N11, Dn2
    .byte N12, Dn2
    .byte N06, Fn2
    .byte N06, Dn2
    .byte N12, Dn2
    .byte N11, Dn2
    .byte N12, Cn2
    .byte N11, Cn2
    .byte N12, Fn2
    .byte N11, Cn2
    .byte N12, Dn2
    .byte N11, Gn2
    .byte N12, Cn2
    .byte N05, Dn2
    .byte N04, Dn2
    .byte N04, Dn2
    .byte N12, Cn2
    .byte N11, Dn2
    .byte N12, Gn2
    .byte N06, Dn2
    .byte N06, Dn2
    .byte N12, Dn2
    .byte N11, Dn2
    .byte N12, Cn2
    .byte N05, Dn2
    .byte N04, Dn2
    .byte N04, Dn2
    .byte N12, Cn2
    .byte N11, Fn2
    .byte N12, Gn2
    .byte N06, Cn2
    .byte N06, Dn2
    .byte N12, Dn2
    .byte N11, Cn2
    .byte N17, Dn2
    .byte W06
    .byte N12, Fn2
    .byte N11, Dn2
    .byte N12, Gn2
    .byte N11, Cn2
    .byte N12, Dn2
    .byte N06, Fn2
    .byte N06, Dn2
    .byte N12, Dn2
    .byte N11, Dn2
    .byte N17, Cn2
    .byte W06
    .byte N12, Fn2
    .byte N11, Cn2
    .byte N12, Dn2
    .byte N11, Cn2
    .byte W12
    .byte N11, Cn2
    .byte W12
    .byte N11, Dn2
    .byte N12, Gn2
    .byte N11, Cn2
    .byte N12, Dn2
    .byte N06, Fn2
    .byte N06, Dn2
    .byte N12, Dn2
    .byte N11, Dn2
    .byte N12, Cn2
    .byte N06, Fn2
    .byte N06, Dn2
    .byte N12, Dn2
    .byte N11, Dn2
    .byte N12, Dn2
    .byte N11, Cn2
    .byte N17, Gn2
    .byte W06
    .byte N12, Fn2
    .byte N11, Dn2
    .byte N12, Gn2
    .byte N11, Dn2
    .byte N12, Dn2
    .byte N06, Fn2
    .byte N06, Dn2
    .byte N12, Dn2
    .byte N11, Dn2
    .byte N12, Cn2
    .byte N11, Cn2
    .byte N12, Fn2
    .byte N11, Cn2
    .byte N12, Dn2
    .byte N11, Gn2
    .byte N12, Cn2
    .byte N05, Dn2
    .byte N04, Dn2
    .byte N04, Dn2
    .byte N12, Cn2
    .byte N11, Dn2
    .byte N12, Gn2
    .byte N06, Dn2
    .byte N06, Dn2
    .byte N12, Dn2
    .byte N11, Dn2
    .byte N12, Cn2
    .byte N05, Dn2
    .byte N04, Dn2
    .byte N04, Dn2
    .byte N12, Cn2
    .byte N11, Fn2
    .byte N12, Gn2
    .byte N06, Cn2
    .byte N06, Dn2
    .byte N12, Dn2
    .byte N11, Cn2
    .byte N17, Dn2
    .byte W06
    .byte N12, Fn2
    .byte N11, Dn2
    .byte N12, Dn2
    .byte N06, Dn2
    .byte N06, Dn2
    .byte N12, Dn2
    .byte N06, Dn2
    .byte N06, Dn2
    .byte N12, Dn2
    .byte N06, Dn2
    .byte N06, Dn2
    .byte N17, Cn2
    .byte W06
    .byte N12, Fn2
    .byte N05, Cn2
    .byte N04, Fn2
    .byte N04, Fn2
    .byte N12, Gn2
    .byte N11, Dn2
    .byte N12, Fn2
    .byte N11, Cn2
    .byte N12, Fn2
    .byte N11, Cn2
    .byte N12, Gn2
    .byte N05, Dn2
    .byte N04, Dn2
    .byte N04, Dn2
    .byte N12, Dn2
    .byte N11, Dn2
    .byte N12, Fn2
    .byte N06, Dn2
    .byte N06, Dn2
    .byte N17, Cn2
    .byte W06
    .byte N12, Fn2
    .byte N05, Cn2
    .byte N04, Fn2
    .byte N04, Fn2
    .byte N12, Gn2
    .byte N11, Dn2
    .byte N12, Fn2
    .byte N11, Cn2
    .byte N12, Fn2
    .byte N11, Dn2
    .byte N12, Gn2
    .byte N06, Cn2
    .byte N06, Cn2
    .byte N32, Dn2
    .byte W02
    .byte N05, Dn2
    .byte N04, Dn2
    .byte N04, Dn2
    .byte N17, Cn2
    .byte W06
    .byte N12, Fn2
    .byte N05, Cn2
    .byte N04, Fn2
    .byte N04, Fn2
    .byte N12, Gn2
    .byte N11, Dn2
    .byte N12, Fn2
    .byte N11, Cn2
    .byte N12, Fn2
    .byte N11, Cn2
    .byte N12, Gn2
    .byte N05, Dn2
    .byte N04, Dn2
    .byte N04, Dn2
    .byte N12, Dn2
    .byte N06, Fn2
    .byte N06, Dn2
    .byte N12, Dn2
    .byte N11, Dn2
    .byte N12, Cn2
    .byte N11, Fn2
    .byte N12, Dn2
    .byte N11, Cn2
    .byte N12, Fn2
    .byte N11, Dn2
    .byte N12, Cn2
    .byte N11, Fn2
    .byte N12, Dn2
    .byte N11, Cn2
    .byte N12, Fn2
    .byte N11, Dn2
    .byte N12, Dn2
    .byte N06, Fn2
    .byte N06, Dn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N04, Dn2
    .byte N05, Dn2
    .byte N04, Dn2
    .byte N04, Dn2
    .byte GOTO
    .word mus_tcg_herecomesgr_4_mainloop1

@******************************************************@
	.align 2

mus_tcg_herecomesgr:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_herecomesgr_pri	@ Priority
	.byte mus_tcg_herecomesgr_rev	@ Reverb

	.word mus_tcg_herecomesgr_grp

	.word mus_tcg_herecomesgr_1
	.word mus_tcg_herecomesgr_2
	.word mus_tcg_herecomesgr_3
	.word mus_tcg_herecomesgr_4

	.end
