	.include "MPlayDef.s"

	.equ mus_tcg_duelthemegrmember_grp, voicegroup_tcg_gbc
	.equ mus_tcg_duelthemegrmember_pri, 0
	.equ mus_tcg_duelthemegrmember_rev, reverb_set+50
	.equ mus_tcg_duelthemegrmember_mvl, 80
	.equ mus_tcg_duelthemegrmember_key, 0
	.equ mus_tcg_duelthemegrmember_tbs, 1

	.section .rodata
	.global mus_tcg_duelthemegrmember
	.align 2

mus_tcg_duelthemegrmember_1:
	.byte KEYSH, mus_tcg_duelthemegrmember_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
    .byte W16
    .byte N08, Cn4
    .byte N17, Cn4
    .byte N08, Cn4
    .byte N16, Cn4
    .byte N09, Cs4
    .byte N16, Cs4
    .byte N08, Cs4
    .byte N16, Cs4
    .byte W15
    .byte W16
    .byte N08, En4
    .byte N17, En4
    .byte N08, En4
    .byte N16, En4
    .byte N09, Cs4
    .byte N16, Cs4
    .byte N08, Cs4
    .byte N16, Cs4
    .byte W15
mus_tcg_duelthemegrmember_1_mainloop1:
    .byte W16
    .byte N08, Cn4
    .byte N17, Cn4
    .byte N08, Cn4
    .byte N16, Cn4
    .byte N09, Cs4
    .byte N16, Cs4
    .byte N08, Cs4
    .byte N16, Cs4
    .byte W15
    .byte W16
    .byte N08, En4
    .byte N17, En4
    .byte N08, En4
    .byte N16, En4
    .byte N09, Cs4
    .byte N16, Cs4
    .byte N08, Cs4
    .byte N16, Cs4
    .byte W15
    .byte W16
    .byte N08, Cn4
    .byte N17, Cn4
    .byte N08, Cn4
    .byte N16, Cn4
    .byte N09, Cs4
    .byte N16, Cs4
    .byte N08, Cs4
    .byte N16, Cs4
    .byte W15
    .byte W16
    .byte N08, En4
    .byte N17, En4
    .byte N08, En4
    .byte N16, En4
    .byte N09, Cs4
    .byte N16, Cs4
    .byte N08, Cs4
    .byte N16, Cs4
    .byte W15
    .byte W16
    .byte N08, Cn4
    .byte N17, Cn4
    .byte N08, Cn4
    .byte N16, Cn4
    .byte N09, Cs4
    .byte N16, Cs4
    .byte N08, Cs4
    .byte N16, Cs4
    .byte W15
    .byte W16
    .byte N08, En4
    .byte N17, En4
    .byte N08, En4
    .byte N16, En4
    .byte N09, Cs4
    .byte N16, Cs4
    .byte N08, Cs4
    .byte N16, Cs4
    .byte W15
    .byte W16
    .byte N08, En4
    .byte N16, En4
    .byte N08, En4
    .byte N15, En4
    .byte N09, En4
    .byte N15, En4
    .byte N08, En4
    .byte N16, En4
    .byte N08, En4
    .byte N08, En4
    .byte W16
    .byte N08, En4
    .byte N16, En4
    .byte N08, En4
    .byte N15, En4
    .byte N09, En4
    .byte N15, En4
    .byte N08, En4
    .byte N16, En4
    .byte N08, En4
    .byte N08, En4
    .byte W16
    .byte N08, Fn4
    .byte N16, Fn4
    .byte N08, Fn4
    .byte N15, Fn4
    .byte N09, Fn4
    .byte N15, Fn4
    .byte N08, Fn4
    .byte N16, Fn4
    .byte N08, Fn4
    .byte N08, Fn4
    .byte W16
    .byte N08, Fn4
    .byte N16, Fn4
    .byte N08, Fn4
    .byte N15, Fn4
    .byte N09, Fn4
    .byte N15, Fn4
    .byte N08, Fn4
    .byte N09, Fn4
    .byte N08, Cs4
    .byte N15, Cs4
    .byte W16
    .byte N08, En4
    .byte N16, En4
    .byte N08, En4
    .byte N15, En4
    .byte N09, En4
    .byte N15, En4
    .byte N08, En4
    .byte N16, En4
    .byte N08, En4
    .byte N08, En4
    .byte W16
    .byte N08, En4
    .byte N16, En4
    .byte N08, En4
    .byte N15, En4
    .byte N09, En4
    .byte N15, En4
    .byte N08, En4
    .byte N16, En4
    .byte N08, En4
    .byte N08, En4
    .byte W16
    .byte N08, Ds4
    .byte N16, Ds4
    .byte N08, Ds4
    .byte N15, Ds4
    .byte N09, Ds4
    .byte N15, Ds4
    .byte N08, Ds4
    .byte N16, Ds4
    .byte N08, Ds4
    .byte N08, Ds4
    .byte W16
    .byte N08, Gn4
    .byte N16, Gn4
    .byte N08, Gn4
    .byte N15, Gn4
    .byte N09, Gn4
    .byte N15, Gn4
    .byte N08, Gn4
    .byte N16, Gn4
    .byte N08, Gn4
    .byte N08, Gn4
    .byte W16
    .byte N08, Dn4
    .byte N16, Dn4
    .byte N08, Dn4
    .byte N15, Dn4
    .byte N09, Dn4
    .byte N15, Dn4
    .byte N08, Dn4
    .byte N16, Dn4
    .byte N08, Dn4
    .byte N08, Dn4
    .byte W16
    .byte N08, Cs4
    .byte N16, Cs4
    .byte N08, Cs4
    .byte N15, Cs4
    .byte N09, Cs4
    .byte N15, Cs4
    .byte N08, Cs4
    .byte N16, Cs4
    .byte N08, Cs4
    .byte N08, Cs4
    .byte W16
    .byte N08, Cn4
    .byte N16, Cn4
    .byte N08, Cn4
    .byte N15, Cn4
    .byte N09, Cn4
    .byte N15, Cn4
    .byte N08, Cn4
    .byte N16, Cn4
    .byte N08, Cn4
    .byte N08, Cn4
    .byte W16
    .byte N08, Bn3
    .byte N16, Bn3
    .byte N08, Bn3
    .byte N15, Bn3
    .byte N09, Bn3
    .byte N15, Bn3
    .byte N08, Bn3
    .byte N16, Bn3
    .byte N08, Bn3
    .byte N08, Bn3
    .byte W16
    .byte N08, As3
    .byte N16, As3
    .byte N08, As3
    .byte N15, As3
    .byte N09, As3
    .byte N15, As3
    .byte N08, As3
    .byte N16, As3
    .byte N08, As3
    .byte N08, As3
    .byte W16
    .byte N08, As3
    .byte N16, As3
    .byte N08, As3
    .byte N15, As3
    .byte N09, As3
    .byte N15, As3
    .byte N08, As3
    .byte N16, As3
    .byte N08, As3
    .byte N08, As3
    .byte W16
    .byte N08, En4
    .byte N17, En4
    .byte N08, En4
    .byte N16, En4
    .byte N09, Fn4
    .byte N16, Fn4
    .byte N08, Fn4
    .byte N16, Fn4
    .byte W15
    .byte W16
    .byte N08, En4
    .byte N17, En4
    .byte N08, En4
    .byte N16, En4
    .byte N09, Cs4
    .byte N16, Cs4
    .byte N08, Cs4
    .byte N16, Cs4
    .byte W15
    .byte W16
    .byte N08, Cn4
    .byte N17, Cn4
    .byte N08, Cn4
    .byte N16, Cn4
    .byte N09, Cs4
    .byte N16, Cs4
    .byte N08, Cs4
    .byte N16, Cs4
    .byte W15
    .byte W16
    .byte N08, En4
    .byte N17, En4
    .byte N08, En4
    .byte N16, En4
    .byte N09, Cs4
    .byte N16, Cs4
    .byte N08, Cs4
    .byte N16, Cs4
    .byte W08
    .byte N04, Gn3
    .byte N05, Gs3
    .byte N92, An3
    .byte TIE, An3
    .byte W01
    .byte N09, An3
    .byte N08, Cn4
    .byte N08, En4
    .byte N08, En4
    .byte N04, Fs4
    .byte N44, Gn4
    .byte N08, En4
    .byte N08, En4
    .byte N16, Bn4
    .byte N15, An4
    .byte N11, Gn4
    .byte N06, En4
    .byte N06, En4
    .byte N06, Cn4
    .byte N05, Cn4
    .byte N84, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte N16, Fn4
    .byte N23, Gn4
    .byte N92, Fn4
    .byte TIE, Fn4
    .byte W01
    .byte N09, Fn4
    .byte N08, Cs4
    .byte N15, Cs4
    .byte N92, An3
    .byte TIE, An3
    .byte W01
    .byte N09, An3
    .byte N08, Cn4
    .byte N08, En4
    .byte N08, En4
    .byte N04, Fs4
    .byte N44, Gn4
    .byte N08, En4
    .byte N08, En4
    .byte N16, Bn4
    .byte N15, An4
    .byte N11, Gn4
    .byte N06, En4
    .byte N06, En4
    .byte N06, Cn4
    .byte N05, Cn4
    .byte N92, Ds4
    .byte TIE, Ds4
    .byte W01
    .byte N09, Ds4
    .byte N23, Gn4
    .byte N44, As4
    .byte TIE, As4
    .byte W03
    .byte N08, An4
    .byte N08, Gn4
    .byte N16, Fn4
    .byte N08, Fn4
    .byte N24, An4
    .byte N08, Gn4
    .byte N08, Gn4
    .byte N44, Fn4
    .byte TIE, Fn4
    .byte W03
    .byte N08, Fn4
    .byte N08, Fn4
    .byte N16, Fn4
    .byte N08, Fn4
    .byte N16, Dn4
    .byte N08, Dn4
    .byte N08, Dn4
    .byte N08, Dn4
    .byte N54, Cs4
    .byte TIE, Cs4
    .byte W01
    .byte N08, Cs4
    .byte N54, Cs4
    .byte TIE, Cs4
    .byte W01
    .byte N08, Cs4
    .byte N44, Cn4
    .byte TIE, Cn4
    .byte W03
    .byte N08, Cn4
    .byte N08, Cn4
    .byte N16, An4
    .byte N15, Dn4
    .byte N09, Dn4
    .byte N08, Cn4
    .byte N08, Cn4
    .byte N05, Gn3
    .byte N04, Gn3
    .byte N84, Bn3
    .byte TIE, Bn3
    .byte W02
    .byte N08, Bn3
    .byte N30, Bn3
    .byte TIE, Bn3
    .byte W01
    .byte N16, As3
    .byte N08, As3
    .byte N08, As3
    .byte N09, Ds4
    .byte N08, Ds4
    .byte N06, Gn4
    .byte N10, Gn4
    .byte N24, As4
    .byte N08, An4
    .byte N16, An4
    .byte N11, Dn5
    .byte N05, Dn5
    .byte N44, Fs4
    .byte TIE, Fs4
    .byte W03
    .byte N08, Fs4
    .byte N08, Fs4
    .byte N16, Fs4
    .byte N08, Fs4
    .byte N08, Fs4
    .byte N16, Cn4
    .byte N08, Fs4
    .byte N08, Fs4
    .byte N16, En4
    .byte N08, En4
    .byte N16, En4
    .byte N08, En4
    .byte N15, En4
    .byte N09, Fn4
    .byte N15, Fn4
    .byte N08, Fn4
    .byte N16, Fn4
    .byte W15
    .byte W16
    .byte N08, En4
    .byte N17, En4
    .byte N08, En4
    .byte N16, En4
    .byte N09, Cs4
    .byte N16, Cs4
    .byte N08, Cs4
    .byte N16, Cs4
    .byte W15
    .byte W16
    .byte N08, Cn4
    .byte N17, Cn4
    .byte N08, Cn4
    .byte N16, Cn4
    .byte N09, Cs4
    .byte N16, Cs4
    .byte N08, Cs4
    .byte N16, Cs4
    .byte W15
    .byte W16
    .byte N08, En4
    .byte N17, En4
    .byte N08, En4
    .byte N16, En4
    .byte N09, Cs4
    .byte W08
    .byte N08, An3
    .byte N08, As3
    .byte N05, Cs4
    .byte W05
    .byte N08, Fn4
    .byte N08, Fs4
    .byte N08, An4
    .byte N05, As4
    .byte W05
    .byte W08
    .byte N08, Dn4
    .byte N17, Dn4
    .byte N08, Dn4
    .byte N16, Dn4
    .byte W16
    .byte N08, En4
    .byte N17, En4
    .byte N08, En4
    .byte N16, En4
    .byte W16
    .byte N08, En4
    .byte N17, En4
    .byte N08, En4
    .byte N16, En4
    .byte W16
    .byte N08, Cn4
    .byte N17, Cn4
    .byte N08, Cn4
    .byte N16, Cn4
    .byte W16
    .byte N08, An3
    .byte N17, An3
    .byte N08, An3
    .byte N16, An3
    .byte W16
    .byte N08, As3
    .byte N17, As3
    .byte N08, As3
    .byte N16, As3
    .byte W16
    .byte N08, Cn4
    .byte N17, Cn4
    .byte N08, Cn4
    .byte N16, Cn4
    .byte W16
    .byte N08, As3
    .byte N17, As3
    .byte N08, As3
    .byte N16, As3
    .byte W16
    .byte N08, Dn4
    .byte N17, Dn4
    .byte N08, Dn4
    .byte N16, Dn4
    .byte W16
    .byte N08, En4
    .byte N17, En4
    .byte N08, En4
    .byte N16, En4
    .byte W16
    .byte N08, En4
    .byte N17, En4
    .byte N08, En4
    .byte N16, En4
    .byte W16
    .byte N08, Cn4
    .byte N17, Cn4
    .byte N08, Cn4
    .byte N16, Cn4
    .byte W16
    .byte N08, Cs4
    .byte N17, Cs4
    .byte N08, Cs4
    .byte N16, Cs4
    .byte W16
    .byte N08, Cs4
    .byte N17, Cs4
    .byte N08, Cs4
    .byte N16, Cs4
    .byte W16
    .byte N08, Dn4
    .byte N17, Dn4
    .byte N08, Dn4
    .byte N16, Dn4
    .byte W16
    .byte N08, Cs4
    .byte N08, Cs4
    .byte N06, Fn3
    .byte N06, Gn3
    .byte N06, An3
    .byte N06, As3
    .byte N06, Cs4
    .byte N05, En4
    .byte N16, Cn5
    .byte N08, Cn5
    .byte N08, An4
    .byte N09, An4
    .byte N06, Fn4
    .byte N10, Fn4
    .byte N05, Cn4
    .byte N04, Cn4
    .byte N16, Cs4
    .byte N08, Cs4
    .byte N16, Gn4
    .byte N08, Gn4
    .byte N08, Gn4
    .byte N08, Gn4
    .byte N16, En4
    .byte N08, En4
    .byte N24, Cn4
    .byte N08, Cn4
    .byte N08, Cn4
    .byte N24, Cs4
    .byte N32, Cs4
    .byte N08, Cs4
    .byte N16, Cn5
    .byte N08, Cn5
    .byte N08, An4
    .byte N09, An4
    .byte N06, Fn4
    .byte N10, Fn4
    .byte N05, Cn4
    .byte N04, Cn4
    .byte N16, As3
    .byte N08, As3
    .byte N16, Gn4
    .byte N08, Gn4
    .byte N08, Gn4
    .byte N08, Gn4
    .byte N54, En4
    .byte TIE, En4
    .byte W01
    .byte N08, En4
    .byte N30, Fn4
    .byte TIE, Fn4
    .byte W01
    .byte N30, An4
    .byte TIE, An4
    .byte W01
    .byte N16, Cn5
    .byte N08, Cn5
    .byte N08, An4
    .byte N09, An4
    .byte N06, Fn4
    .byte N10, Fn4
    .byte N05, Cn4
    .byte N04, Cn4
    .byte N16, Cs4
    .byte N08, Cs4
    .byte N16, Gn4
    .byte N08, Gn4
    .byte N08, Gn4
    .byte N08, Gn4
    .byte N16, En4
    .byte N08, En4
    .byte N24, Cn4
    .byte N08, Cn4
    .byte N08, Cn4
    .byte N24, Cs4
    .byte N32, Cs4
    .byte N08, Cs4
    .byte N16, Cn5
    .byte N08, Cn5
    .byte N08, An4
    .byte N09, An4
    .byte N06, Fn4
    .byte N10, Fn4
    .byte N05, Cn4
    .byte N04, Cn4
    .byte N16, As3
    .byte N08, As3
    .byte N16, Gn4
    .byte N08, Gn4
    .byte N08, Gn4
    .byte N08, Gn4
    .byte N54, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte N08, Dn4
    .byte N30, Cs4
    .byte TIE, Cs4
    .byte W01
    .byte N06, Fn3
    .byte N06, Gn3
    .byte N06, An3
    .byte N06, As3
    .byte N06, Cs4
    .byte N05, En4
    .byte W16
    .byte N08, Fn4
    .byte N16, Fn4
    .byte N08, Fn4
    .byte N15, Fn4
    .byte N09, Fn4
    .byte N15, Fn4
    .byte N08, Fn4
    .byte N16, Fn4
    .byte N08, Fn4
    .byte N08, Fn4
    .byte W16
    .byte N08, Cn4
    .byte N16, Cn4
    .byte N08, Cn4
    .byte N15, Cn4
    .byte N09, Fn4
    .byte N15, Fn4
    .byte N08, Fn4
    .byte N24, Dn4
    .byte N08, Dn4
    .byte N24, Fn4
    .byte N08, En4
    .byte N09, En4
    .byte N06, As3
    .byte N10, As3
    .byte N08, Gn3
    .byte VOL, 56
    .byte N24, Cs4
    .byte N08, Cs4
    .byte N24, Cs4
    .byte N08, Cs4
    .byte W16
    .byte N08, En4
    .byte N16, En4
    .byte N08, En4
    .byte N15, En4
    .byte N09, Fn4
    .byte N15, Fn4
    .byte N08, Fn4
    .byte N16, Fn4
    .byte W15
    .byte W16
    .byte N08, En4
    .byte N17, En4
    .byte N08, En4
    .byte N16, En4
    .byte N09, Cs4
    .byte N16, Cs4
    .byte N08, Cs4
    .byte N16, Cs4
    .byte W15
    .byte GOTO
    .word mus_tcg_duelthemegrmember_1_mainloop1

mus_tcg_duelthemegrmember_2:
	.byte KEYSH, mus_tcg_duelthemegrmember_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
    .byte W16
    .byte N08, En4
    .byte N17, En4
    .byte N08, En4
    .byte N16, En4
    .byte N09, Fn4
    .byte N16, Fn4
    .byte N08, Fn4
    .byte N16, Fn4
    .byte W15
    .byte W16
    .byte N08, Gn4
    .byte N17, Gn4
    .byte N08, Gn4
    .byte N16, Gn4
    .byte N09, Fn4
    .byte N16, Fn4
    .byte N08, Fn4
    .byte N16, Fn4
    .byte W15
mus_tcg_duelthemegrmember_2_mainloop1:
    .byte W16
    .byte N08, En4
    .byte N17, En4
    .byte N08, En4
    .byte N16, En4
    .byte N09, Fn4
    .byte N16, Fn4
    .byte N08, Fn4
    .byte N16, Fn4
    .byte W15
    .byte W16
    .byte N08, Gn4
    .byte N17, Gn4
    .byte N08, Gn4
    .byte N16, Gn4
    .byte N09, Fn4
    .byte N16, Fn4
    .byte N08, Fn4
    .byte N16, Fn4
    .byte W15
    .byte W16
    .byte N08, En4
    .byte N17, En4
    .byte N08, En4
    .byte N16, En4
    .byte N09, Fn4
    .byte N16, Fn4
    .byte N08, Fn4
    .byte N16, Fn4
    .byte W15
    .byte W16
    .byte N08, Gn4
    .byte N17, Gn4
    .byte N08, Gn4
    .byte N16, Gn4
    .byte N09, Fn4
    .byte N16, Fn4
    .byte N08, Fn4
    .byte N16, Fn4
    .byte W15
    .byte W16
    .byte N08, En4
    .byte N17, En4
    .byte N08, En4
    .byte N16, En4
    .byte N09, Fn4
    .byte N16, Fn4
    .byte N08, Fn4
    .byte N16, Fn4
    .byte W15
    .byte W16
    .byte N08, Gn4
    .byte N17, Gn4
    .byte N08, Gn4
    .byte N16, Gn4
    .byte N09, Fn4
    .byte N16, Fn4
    .byte N08, Fn4
    .byte N16, Fn4
    .byte W08
    .byte N04, As3
    .byte N05, Bn3
    .byte N92, Cn4
    .byte TIE, Cn4
    .byte W01
    .byte N09, Cn4
    .byte N08, En4
    .byte N08, Gn4
    .byte N08, Gn4
    .byte N04, As4
    .byte N44, Bn4
    .byte N08, An4
    .byte N08, An4
    .byte N16, Dn5
    .byte N15, Cn5
    .byte N06, Bn4
    .byte N06, Bn4
    .byte N10, Gn4
    .byte N11, An4
    .byte N92, As4
    .byte TIE, As4
    .byte W01
    .byte N09, As4
    .byte N04, Bn4
    .byte N20, Cn5
    .byte N92, An4
    .byte TIE, An4
    .byte W01
    .byte N09, An4
    .byte N08, Fn4
    .byte N15, Fn4
    .byte N92, Cn4
    .byte TIE, Cn4
    .byte W01
    .byte N09, Cn4
    .byte N08, En4
    .byte N08, Gn4
    .byte N08, Gn4
    .byte N04, As4
    .byte N44, Bn4
    .byte N08, An4
    .byte N08, An4
    .byte N16, Dn5
    .byte N15, Cn5
    .byte N06, Bn4
    .byte N06, Bn4
    .byte N10, Gn4
    .byte N11, An4
    .byte N92, As4
    .byte TIE, As4
    .byte W01
    .byte N09, As4
    .byte N23, Cn5
    .byte N04, Cs5
    .byte N44, Dn5
    .byte N08, Cn5
    .byte N08, As4
    .byte N16, An4
    .byte N08, An4
    .byte N05, Bn4
    .byte N20, Cn5
    .byte N08, As4
    .byte N08, As4
    .byte N44, An4
    .byte TIE, An4
    .byte W03
    .byte N08, As4
    .byte N08, As4
    .byte N16, An4
    .byte N08, An4
    .byte N16, Fn4
    .byte N08, Fn4
    .byte N08, Gn4
    .byte N08, Gn4
    .byte N04, Gs4
    .byte N52, An4
    .byte N08, An4
    .byte N44, Gn4
    .byte TIE, Gn4
    .byte W03
    .byte N15, Gn4
    .byte N44, Gn4
    .byte TIE, Gn4
    .byte W03
    .byte N08, Fn4
    .byte N08, Fn4
    .byte N03, Bn4
    .byte N14, Cn5
    .byte N15, Gn4
    .byte N09, Gn4
    .byte N08, Fn4
    .byte N08, Fn4
    .byte N05, Cn4
    .byte N04, Cn4
    .byte N92, Ds4
    .byte TIE, Ds4
    .byte W01
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W01
    .byte N04, En4
    .byte N04, Ds4
    .byte N16, Dn4
    .byte N08, Ds4
    .byte N08, Ds4
    .byte N09, Gn4
    .byte N08, Gn4
    .byte N06, As4
    .byte N10, As4
    .byte N24, Dn5
    .byte N08, Cn5
    .byte N16, Cn5
    .byte N04, En5
    .byte N08, Fn5
    .byte N05, Fn5
    .byte N44, Dn5
    .byte TIE, Dn5
    .byte W03
    .byte N08, Ds5
    .byte N08, Ds5
    .byte N16, Dn5
    .byte N08, Cn5
    .byte N08, Cn5
    .byte N16, Fs4
    .byte N08, Cn5
    .byte N08, Cn5
    .byte N96, An4
    .byte TIE, An4
    .byte W28
    .byte N16, An4
    .byte N08, Gn4
    .byte N17, Gn4
    .byte N08, Gn4
    .byte N16, Gn4
    .byte N09, Fn4
    .byte N16, Fn4
    .byte N08, Fn4
    .byte N16, Fn4
    .byte W15
    .byte W16
    .byte N08, En4
    .byte N17, En4
    .byte N08, En4
    .byte N16, En4
    .byte N09, Fn4
    .byte N16, Fn4
    .byte N08, Fn4
    .byte N16, Fn4
    .byte W15
    .byte W16
    .byte N08, Gn4
    .byte N17, Gn4
    .byte N08, Gn4
    .byte N16, Gn4
    .byte N09, Fn4
    .byte N16, Fn4
    .byte N08, Fn4
    .byte N16, Fn4
    .byte W08
    .byte N04, As3
    .byte N05, Bn3
    .byte N92, Cn4
    .byte TIE, Cn4
    .byte W01
    .byte N09, Cn4
    .byte N08, En4
    .byte N08, Gn4
    .byte N08, Gn4
    .byte N04, As4
    .byte N44, Bn4
    .byte N08, An4
    .byte N08, An4
    .byte N16, Dn5
    .byte N15, Cn5
    .byte N06, Bn4
    .byte N06, Bn4
    .byte N10, Gn4
    .byte N11, An4
    .byte N92, As4
    .byte TIE, As4
    .byte W01
    .byte N09, As4
    .byte N04, Bn4
    .byte N20, Cn5
    .byte N92, An4
    .byte TIE, An4
    .byte W01
    .byte N09, An4
    .byte N08, Fn4
    .byte N15, Fn4
    .byte N92, Cn4
    .byte TIE, Cn4
    .byte W01
    .byte N09, Cn4
    .byte N08, En4
    .byte N08, Gn4
    .byte N08, Gn4
    .byte N04, As4
    .byte N44, Bn4
    .byte N08, An4
    .byte N08, An4
    .byte N16, Dn5
    .byte N15, Cn5
    .byte N06, Bn4
    .byte N06, Bn4
    .byte N10, Gn4
    .byte N11, An4
    .byte N92, As4
    .byte TIE, As4
    .byte W01
    .byte N09, As4
    .byte N23, Cn5
    .byte N04, Cs5
    .byte N44, Dn5
    .byte N08, Cn5
    .byte N08, As4
    .byte N16, An4
    .byte N08, An4
    .byte N05, Bn4
    .byte N20, Cn5
    .byte N08, As4
    .byte N08, As4
    .byte N44, An4
    .byte TIE, An4
    .byte W03
    .byte N08, As4
    .byte N08, As4
    .byte N16, An4
    .byte N08, An4
    .byte N16, Fn4
    .byte N08, Fn4
    .byte N08, Gn4
    .byte N08, Gn4
    .byte N04, Gs4
    .byte N52, An4
    .byte N08, An4
    .byte N44, Gn4
    .byte TIE, Gn4
    .byte W03
    .byte N15, Gn4
    .byte N44, Gn4
    .byte TIE, Gn4
    .byte W03
    .byte N08, Fn4
    .byte N08, Fn4
    .byte N03, Bn4
    .byte N14, Cn5
    .byte N15, Gn4
    .byte N09, Gn4
    .byte N08, Fn4
    .byte N08, Fn4
    .byte N05, Cn4
    .byte N04, Cn4
    .byte N92, Ds4
    .byte TIE, Ds4
    .byte W01
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W01
    .byte N04, En4
    .byte N04, Ds4
    .byte N16, Dn4
    .byte N08, Ds4
    .byte N08, Ds4
    .byte N09, Gn4
    .byte N08, Gn4
    .byte N06, As4
    .byte N10, As4
    .byte N24, Dn5
    .byte N08, Cn5
    .byte N16, Cn5
    .byte N04, En5
    .byte N08, Fn5
    .byte N05, Fn5
    .byte N44, Dn5
    .byte TIE, Dn5
    .byte W03
    .byte N08, Ds5
    .byte N08, Ds5
    .byte N16, Dn5
    .byte N08, Cn5
    .byte N08, Cn5
    .byte N16, Fs4
    .byte N08, Cn5
    .byte N08, Cn5
    .byte N96, An4
    .byte TIE, An4
    .byte W28
    .byte N16, An4
    .byte N08, Gn4
    .byte N17, Gn4
    .byte N08, Gn4
    .byte N16, Gn4
    .byte N09, Fn4
    .byte N16, Fn4
    .byte N08, Fn4
    .byte N16, Fn4
    .byte W15
    .byte W16
    .byte N08, En4
    .byte N17, En4
    .byte N08, En4
    .byte N16, En4
    .byte N09, Fn4
    .byte N16, Fn4
    .byte N08, Fn4
    .byte N16, Fn4
    .byte W15
    .byte W16
    .byte N08, Gn4
    .byte N17, Gn4
    .byte N08, Gn4
    .byte N16, Gn4
    .byte N09, Fn4
    .byte N08, An3
    .byte N08, As3
    .byte N05, Cs4
    .byte W04
    .byte N09, Fn4
    .byte N08, Fs4
    .byte N08, An4
    .byte N04, As4
    .byte W05
    .byte N16, Cn5
    .byte N08, Cn5
    .byte N08, As4
    .byte N09, As4
    .byte N06, An4
    .byte N10, An4
    .byte N05, Fn4
    .byte N04, Fn4
    .byte N30, Cs4
    .byte TIE, Cs4
    .byte W01
    .byte N24, Gn4
    .byte N05, Fs4
    .byte N04, Fn4
    .byte N10, En4
    .byte N06, Fn4
    .byte N06, Fn4
    .byte N06, Gn4
    .byte N06, Gn4
    .byte N10, En4
    .byte N06, Cn4
    .byte N06, Cn4
    .byte N06, Gn3
    .byte N06, Gn3
    .byte N30, An3
    .byte TIE, An3
    .byte W01
    .byte N24, Dn4
    .byte N08, Dn4
    .byte N04, Gn4
    .byte N13, An4
    .byte N08, An4
    .byte N08, Gn4
    .byte N09, Gn4
    .byte N08, Dn4
    .byte N08, Dn4
    .byte N08, As3
    .byte N30, Fn4
    .byte TIE, Fn4
    .byte W01
    .byte N24, Gn4
    .byte N05, Fs4
    .byte N04, Fn4
    .byte N30, En4
    .byte TIE, En4
    .byte W01
    .byte N09, En4
    .byte N08, Fn4
    .byte N08, En4
    .byte N08, En4
    .byte N24, Dn4
    .byte N08, Dn4
    .byte N04, Cs4
    .byte N13, Dn4
    .byte N08, Fn4
    .byte N08, Fn4
    .byte N16, Cn5
    .byte N08, Cn5
    .byte N08, As4
    .byte N09, As4
    .byte N06, An4
    .byte N10, An4
    .byte N04, Fn4
    .byte N05, Fn4
    .byte N30, Cs4
    .byte TIE, Cs4
    .byte W01
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W01
    .byte N04, Fs4
    .byte N04, Fn4
    .byte N10, En4
    .byte N06, Fn4
    .byte N06, Fn4
    .byte N06, Gn4
    .byte N06, Gn4
    .byte N10, En4
    .byte N06, Cn4
    .byte N06, Cn4
    .byte N06, Gn3
    .byte N06, Gn3
    .byte N30, An3
    .byte TIE, An3
    .byte W01
    .byte N24, Dn4
    .byte N08, Dn4
    .byte N30, An4
    .byte TIE, An4
    .byte W01
    .byte N09, An4
    .byte N08, Gn4
    .byte N15, Gn4
    .byte N04, Bn4
    .byte N13, Cn5
    .byte N08, Cn5
    .byte N16, An4
    .byte N08, As4
    .byte N04, An4
    .byte N05, An4
    .byte N04, Gn4
    .byte N05, Gn4
    .byte N84, An4
    .byte TIE, An4
    .byte W02
    .byte N08, An4
    .byte N06, An3
    .byte N06, As3
    .byte N06, Cs4
    .byte N06, En4
    .byte N06, Fn4
    .byte N05, Gn4
    .byte N04, Ds5
    .byte N13, En5
    .byte N08, En5
    .byte N08, Cn5
    .byte N09, Cn5
    .byte N06, An4
    .byte N10, An4
    .byte N05, Fn4
    .byte N04, Fn4
    .byte N21, Gn4
    .byte N08, Gn4
    .byte N04, Bn4
    .byte N16, Cn5
    .byte N08, As4
    .byte N08, As4
    .byte N16, An4
    .byte N08, An4
    .byte N24, Fn4
    .byte N08, Gn4
    .byte N08, Gn4
    .byte N04, Gs4
    .byte N21, An4
    .byte N32, Gn4
    .byte N08, Gn4
    .byte N04, Ds5
    .byte N13, En5
    .byte N08, En5
    .byte N08, Cn5
    .byte N09, Cn5
    .byte N06, An4
    .byte N10, An4
    .byte N05, Fn4
    .byte N04, Fn4
    .byte N21, Gn4
    .byte N08, Gn4
    .byte N04, Bn4
    .byte N16, Cn5
    .byte N08, As4
    .byte N08, As4
    .byte N92, An4
    .byte TIE, An4
    .byte W01
    .byte N06, An3
    .byte N06, As3
    .byte N06, Cs4
    .byte N06, En4
    .byte N06, Fn4
    .byte N05, Gn4
    .byte N04, Ds5
    .byte N13, En5
    .byte N08, En5
    .byte N08, Cn5
    .byte N09, Cn5
    .byte N06, An4
    .byte N10, An4
    .byte N05, Fn4
    .byte N04, Fn4
    .byte N21, Gn4
    .byte N08, Gn4
    .byte N04, Bn4
    .byte N16, Cn5
    .byte N08, As4
    .byte N08, As4
    .byte N16, An4
    .byte N08, An4
    .byte N24, Fn4
    .byte N08, Gn4
    .byte N08, Gn4
    .byte N04, Gs4
    .byte N21, An4
    .byte N32, Gn4
    .byte N08, Gn4
    .byte N04, Ds5
    .byte N13, En5
    .byte N08, En5
    .byte N08, Cn5
    .byte N09, Cn5
    .byte N06, An4
    .byte N10, An4
    .byte N05, Fn4
    .byte N04, Fn4
    .byte N21, Gn4
    .byte N08, Gn4
    .byte N04, Bn4
    .byte N16, Cn5
    .byte N08, As4
    .byte N08, As4
    .byte N92, An4
    .byte TIE, An4
    .byte W01
    .byte N06, An3
    .byte N06, As3
    .byte N06, Cs4
    .byte N06, En4
    .byte N06, Fn4
    .byte N05, Gn4
    .byte N04, Gs4
    .byte N21, An4
    .byte N24, Gn4
    .byte N06, Dn4
    .byte N10, Dn4
    .byte N30, Cs4
    .byte TIE, Cs4
    .byte W01
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W01
    .byte N04, Fs4
    .byte N04, Fn4
    .byte N10, En4
    .byte N06, Fn4
    .byte N06, Fn4
    .byte N06, Gn4
    .byte N06, Gn4
    .byte N10, En4
    .byte N06, Cn4
    .byte N06, Cn4
    .byte N06, Gn3
    .byte N06, Gn3
    .byte N30, An3
    .byte TIE, An3
    .byte W01
    .byte N06, Gn3
    .byte N06, An3
    .byte N06, As3
    .byte N06, Cn4
    .byte N06, Dn4
    .byte N05, En4
    .byte N24, An4
    .byte N08, Gn4
    .byte N09, Gn4
    .byte N06, Dn4
    .byte N10, Dn4
    .byte N08, As3
    .byte N04, En4
    .byte N21, Fn4
    .byte N08, Fn4
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W01
    .byte N04, Fs4
    .byte N04, Fn4
    .byte N96, En4
    .byte TIE, En4
    .byte W28
    .byte N16, En4
    .byte N08, Gn4
    .byte N17, Gn4
    .byte N08, Gn4
    .byte N16, Gn4
    .byte N09, Fn4
    .byte N16, Fn4
    .byte N08, Fn4
    .byte N16, Fn4
    .byte W15
    .byte GOTO
    .word mus_tcg_duelthemegrmember_2_mainloop1

mus_tcg_duelthemegrmember_3:
	.byte KEYSH, mus_tcg_duelthemegrmember_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte VOICE, 9
    .byte VOL, 16
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N15, Dn3
    .byte N32, Ds3
    .byte TIE, Ds3
    .byte W01
    .byte N32, As3
    .byte TIE, As3
    .byte W01
    .byte N15, Ds3
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N15, Dn3
    .byte N32, Ds3
    .byte TIE, Ds3
    .byte W01
    .byte N32, As3
    .byte TIE, As3
    .byte W01
    .byte N15, Ds3
mus_tcg_duelthemegrmember_3_mainloop1:
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N15, Dn3
    .byte N32, Ds3
    .byte TIE, Ds3
    .byte W01
    .byte N32, As3
    .byte TIE, As3
    .byte W01
    .byte N15, Ds3
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N15, Dn3
    .byte N32, Ds3
    .byte TIE, Ds3
    .byte W01
    .byte N32, As3
    .byte TIE, As3
    .byte W01
    .byte N15, Ds3
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N15, Dn3
    .byte N32, Ds3
    .byte TIE, Ds3
    .byte W01
    .byte N32, As3
    .byte TIE, As3
    .byte W01
    .byte N15, Ds3
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N15, Dn3
    .byte N32, Ds3
    .byte TIE, Ds3
    .byte W01
    .byte N32, As3
    .byte TIE, As3
    .byte W01
    .byte N15, Ds3
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N15, Dn3
    .byte N32, Ds3
    .byte TIE, Ds3
    .byte W01
    .byte N32, As3
    .byte TIE, As3
    .byte W01
    .byte N15, Ds3
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N15, Dn3
    .byte N32, Ds3
    .byte TIE, Ds3
    .byte W01
    .byte N32, As3
    .byte TIE, As3
    .byte W01
    .byte N15, Ds3
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N15, Dn4
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N15, Dn4
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N15, Dn4
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N15, Dn3
    .byte N32, Ds3
    .byte TIE, Ds3
    .byte W01
    .byte N32, As3
    .byte TIE, As3
    .byte W01
    .byte N15, Ds4
    .byte N32, Ds3
    .byte TIE, Ds3
    .byte W01
    .byte N32, As3
    .byte TIE, As3
    .byte W01
    .byte N15, Ds4
    .byte N32, Ds3
    .byte TIE, Ds3
    .byte W01
    .byte N32, As3
    .byte TIE, As3
    .byte W01
    .byte N15, Ds4
    .byte N32, Ds3
    .byte TIE, Ds3
    .byte W01
    .byte N32, Cn3
    .byte TIE, Cn3
    .byte W01
    .byte N15, Cs3
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N15, Dn4
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N15, Dn4
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N15, Dn4
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N15, Dn3
    .byte N32, Cn3
    .byte TIE, Cn3
    .byte W01
    .byte N32, Gn3
    .byte TIE, Gn3
    .byte W01
    .byte N15, Cn4
    .byte N32, Cn3
    .byte TIE, Cn3
    .byte W01
    .byte N32, Gn3
    .byte TIE, Gn3
    .byte W01
    .byte N15, Fs3
    .byte N32, Fn3
    .byte TIE, Fn3
    .byte W01
    .byte N32, Cn4
    .byte TIE, Cn4
    .byte W01
    .byte N15, Fn4
    .byte N32, Fn3
    .byte TIE, Fn3
    .byte W01
    .byte N32, Cn4
    .byte TIE, Cn4
    .byte W01
    .byte N15, An2
    .byte N32, As2
    .byte TIE, As2
    .byte W01
    .byte N32, Fn3
    .byte TIE, Fn3
    .byte W01
    .byte N15, As3
    .byte N32, As2
    .byte TIE, As2
    .byte W01
    .byte N32, Fn3
    .byte TIE, Fn3
    .byte W01
    .byte N15, En3
    .byte N32, Ds3
    .byte TIE, Ds3
    .byte W01
    .byte N32, As3
    .byte TIE, As3
    .byte W01
    .byte N15, Ds4
    .byte N32, Ds3
    .byte TIE, Ds3
    .byte W01
    .byte N32, As3
    .byte TIE, As3
    .byte W01
    .byte N15, Ds3
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N15, Dn4
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N15, Dn3
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W01
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N15, Gn3
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W01
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N15, Cs3
    .byte N32, Cn3
    .byte TIE, Cn3
    .byte W01
    .byte N32, Gn3
    .byte TIE, Gn3
    .byte W01
    .byte N15, Cn4
    .byte N32, Cn3
    .byte TIE, Cn3
    .byte W01
    .byte N32, Gn3
    .byte TIE, Gn3
    .byte W01
    .byte N15, As3
    .byte N32, Gs3
    .byte TIE, Gs3
    .byte W01
    .byte N32, Ds4
    .byte TIE, Ds4
    .byte W01
    .byte N15, Ds3
    .byte N32, Gs3
    .byte TIE, Gs3
    .byte W01
    .byte N32, Ds4
    .byte TIE, Ds4
    .byte W01
    .byte N15, Gs3
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N15, Dn3
    .byte N32, Ds3
    .byte TIE, Ds3
    .byte W01
    .byte N32, As3
    .byte TIE, As3
    .byte W01
    .byte N15, Ds3
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N15, Dn3
    .byte N32, Ds3
    .byte TIE, Ds3
    .byte W01
    .byte N32, As3
    .byte TIE, As3
    .byte W01
    .byte N15, Ds3
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N15, Dn3
    .byte N32, Ds3
    .byte TIE, Ds3
    .byte W01
    .byte N32, As3
    .byte TIE, As3
    .byte W01
    .byte N15, Ds3
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N15, Dn3
    .byte N32, Ds3
    .byte TIE, Ds3
    .byte W01
    .byte N32, As3
    .byte TIE, As3
    .byte W01
    .byte N15, Ds3
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N15, Dn4
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N15, Dn4
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N15, Dn4
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N15, Dn3
    .byte N32, Ds3
    .byte TIE, Ds3
    .byte W01
    .byte N32, As3
    .byte TIE, As3
    .byte W01
    .byte N15, Ds4
    .byte N32, Ds3
    .byte TIE, Ds3
    .byte W01
    .byte N32, As3
    .byte TIE, As3
    .byte W01
    .byte N15, Ds4
    .byte N32, Ds3
    .byte TIE, Ds3
    .byte W01
    .byte N32, As3
    .byte TIE, As3
    .byte W01
    .byte N15, Ds4
    .byte N32, Ds3
    .byte TIE, Ds3
    .byte W01
    .byte N32, Cn3
    .byte TIE, Cn3
    .byte W01
    .byte N15, Cs3
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N15, Dn4
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N15, Dn4
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N15, Dn4
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N15, Dn3
    .byte N32, Cn3
    .byte TIE, Cn3
    .byte W01
    .byte N32, Gn3
    .byte TIE, Gn3
    .byte W01
    .byte N15, Cn4
    .byte N32, Cn3
    .byte TIE, Cn3
    .byte W01
    .byte N32, Gn3
    .byte TIE, Gn3
    .byte W01
    .byte N15, Fs3
    .byte N32, Fn3
    .byte TIE, Fn3
    .byte W01
    .byte N32, Cn4
    .byte TIE, Cn4
    .byte W01
    .byte N15, Fn4
    .byte N32, Fn3
    .byte TIE, Fn3
    .byte W01
    .byte N32, Cn4
    .byte TIE, Cn4
    .byte W01
    .byte N15, An2
    .byte N32, As2
    .byte TIE, As2
    .byte W01
    .byte N32, Fn3
    .byte TIE, Fn3
    .byte W01
    .byte N15, As3
    .byte N32, As2
    .byte TIE, As2
    .byte W01
    .byte N32, Fn3
    .byte TIE, Fn3
    .byte W01
    .byte N15, En3
    .byte N32, Ds3
    .byte TIE, Ds3
    .byte W01
    .byte N32, As3
    .byte TIE, As3
    .byte W01
    .byte N15, Ds4
    .byte N32, Ds3
    .byte TIE, Ds3
    .byte W01
    .byte N32, As3
    .byte TIE, As3
    .byte W01
    .byte N15, Ds3
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N15, Dn4
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N15, Dn3
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W01
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N15, Gn3
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W01
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N15, Cs3
    .byte N32, Cn3
    .byte TIE, Cn3
    .byte W01
    .byte N32, Gn3
    .byte TIE, Gn3
    .byte W01
    .byte N15, Cn4
    .byte N32, Cn3
    .byte TIE, Cn3
    .byte W01
    .byte N32, Gn3
    .byte TIE, Gn3
    .byte W01
    .byte N15, As3
    .byte N32, Gs3
    .byte TIE, Gs3
    .byte W01
    .byte N32, Ds4
    .byte TIE, Ds4
    .byte W01
    .byte N15, Ds3
    .byte N32, Gs3
    .byte TIE, Gs3
    .byte W01
    .byte N32, Ds4
    .byte TIE, Ds4
    .byte W01
    .byte N15, Gs3
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N15, Dn3
    .byte N32, Ds3
    .byte TIE, Ds3
    .byte W01
    .byte N32, As3
    .byte TIE, As3
    .byte W01
    .byte N15, Ds3
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N15, Dn3
    .byte N32, Ds3
    .byte TIE, Ds3
    .byte W01
    .byte N32, As3
    .byte TIE, As3
    .byte W01
    .byte N15, Ds3
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N15, Dn3
    .byte N32, Ds3
    .byte TIE, Ds3
    .byte W01
    .byte N32, As3
    .byte TIE, As3
    .byte W01
    .byte N15, Ds3
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N15, Dn3
    .byte N30, Ds3
    .byte TIE, Ds3
    .byte W01
    .byte W17
    .byte W14
    .byte N16, Gn3
    .byte N15, An3
    .byte N16, As3
    .byte N15, Bn3
    .byte N16, Cn4
    .byte N15, Dn3
    .byte N16, Ds3
    .byte N15, En3
    .byte N16, Fn3
    .byte N15, Cn4
    .byte N16, Fn4
    .byte N15, Bn3
    .byte N16, As3
    .byte N15, Fn3
    .byte N16, As3
    .byte N15, An3
    .byte N16, Gn3
    .byte N15, Dn4
    .byte N16, Fn4
    .byte N15, Gn4
    .byte N16, Fs4
    .byte N15, Cs4
    .byte N16, Fs3
    .byte N15, Cs3
    .byte N16, Fn3
    .byte N15, Cn4
    .byte N16, Fn4
    .byte N15, Bn3
    .byte N16, As3
    .byte N15, Fn3
    .byte N16, As3
    .byte N15, An3
    .byte N16, Gn3
    .byte N15, An3
    .byte N16, As3
    .byte N15, Bn3
    .byte N16, Cn4
    .byte N15, Dn3
    .byte N16, Ds3
    .byte N15, En3
    .byte N16, Fn3
    .byte N15, Cn4
    .byte N16, Fn4
    .byte N15, Bn3
    .byte N16, As3
    .byte N15, Fn3
    .byte N16, As3
    .byte N15, Fn3
    .byte N16, Ds3
    .byte N15, As3
    .byte N16, Cs4
    .byte N15, As3
    .byte N16, Fn4
    .byte N15, Cs4
    .byte N16, As3
    .byte N15, Ds3
    .byte N16, En3
    .byte N15, Fs3
    .byte N16, Gn3
    .byte N15, Gs3
    .byte N16, An3
    .byte N15, Bn3
    .byte N16, Cn4
    .byte N15, Cs4
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N15, Dn3
    .byte N32, Ds3
    .byte TIE, Ds3
    .byte W01
    .byte N32, As3
    .byte TIE, As3
    .byte W01
    .byte N15, Ds3
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N15, Dn3
    .byte N32, Ds3
    .byte TIE, Ds3
    .byte W01
    .byte N32, As3
    .byte TIE, As3
    .byte W01
    .byte N15, Ds3
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N15, Dn3
    .byte N32, Ds3
    .byte TIE, Ds3
    .byte W01
    .byte N32, As3
    .byte TIE, As3
    .byte W01
    .byte N15, Ds3
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N15, Dn3
    .byte N32, Ds3
    .byte TIE, Ds3
    .byte W01
    .byte N32, As3
    .byte TIE, As3
    .byte W01
    .byte N15, Ds3
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N15, Dn3
    .byte N32, Ds3
    .byte TIE, Ds3
    .byte W01
    .byte N32, As3
    .byte TIE, As3
    .byte W01
    .byte N15, Ds3
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N15, Dn3
    .byte N32, Ds3
    .byte TIE, Ds3
    .byte W01
    .byte N32, As3
    .byte TIE, As3
    .byte W01
    .byte N15, Ds3
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N15, Dn3
    .byte N32, Cn3
    .byte TIE, Cn3
    .byte W01
    .byte N32, Gn3
    .byte TIE, Gn3
    .byte W01
    .byte N15, Cn3
    .byte N32, As3
    .byte TIE, As3
    .byte W01
    .byte N32, Fn3
    .byte TIE, Fn3
    .byte W01
    .byte N15, As3
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N32, En3
    .byte TIE, En3
    .byte W01
    .byte N15, An3
    .byte N32, Gn3
    .byte TIE, Gn3
    .byte W01
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N15, Gn3
    .byte N32, Cn3
    .byte TIE, Cn3
    .byte W01
    .byte N32, Gn3
    .byte TIE, Gn3
    .byte W01
    .byte N15, Cn3
    .byte N32, Fn3
    .byte TIE, Fn3
    .byte W01
    .byte N32, Cn3
    .byte TIE, Cn3
    .byte W01
    .byte N15, Bn2
    .byte N32, As2
    .byte TIE, As2
    .byte W01
    .byte N32, Fn3
    .byte TIE, Fn3
    .byte W01
    .byte N15, As3
    .byte N32, Gn3
    .byte TIE, Gn3
    .byte W01
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N15, Gn3
    .byte N30, Ds3
    .byte TIE, Ds3
    .byte W01
    .byte N30, Ds3
    .byte TIE, Ds3
    .byte W01
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N15, Dn3
    .byte N32, Ds3
    .byte TIE, Ds3
    .byte W01
    .byte N32, As3
    .byte TIE, As3
    .byte W01
    .byte N15, Ds3
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N15, Dn3
    .byte N32, Ds3
    .byte TIE, Ds3
    .byte W01
    .byte N32, As3
    .byte TIE, As3
    .byte W01
    .byte N15, Ds3
    .byte GOTO
    .word mus_tcg_duelthemegrmember_3_mainloop1

mus_tcg_duelthemegrmember_4:
	.byte KEYSH, mus_tcg_duelthemegrmember_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N08, Gn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N09, Gn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N08, Gn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N08, Gn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N08, Gn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N09, Gn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N08, Gn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N08, Gn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N08, Gn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N09, Gn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N08, Gn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N08, Gn2
    .byte N08, Fn2
mus_tcg_duelthemegrmember_4_mainloop1:
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N08, Gn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N09, Gn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N08, Gn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N15, Dn2
    .byte N16, Cn2
    .byte N15, Fn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Fn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N08, Gn2
    .byte N08, Dn2
    .byte N16, Cn2
    .byte N15, Fn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Fn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Gn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N15, Dn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N08, Gn2
    .byte N16, Cn2
    .byte N15, Fn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Fn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N08, Gn2
    .byte N08, Dn2
    .byte N16, Cn2
    .byte N15, Fn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Fn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Gn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N15, Dn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N08, Gn2
    .byte N16, Cn2
    .byte N15, Fn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Fn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N08, Gn2
    .byte N08, Dn2
    .byte N16, Cn2
    .byte N15, Fn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Dn2
    .byte N09, Dn2
    .byte N08, Dn2
    .byte N08, Cn2
    .byte N08, Gn2
    .byte N16, Dn2
    .byte W15
    .byte W16
    .byte W15
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N08, Gn2
    .byte N08, Dn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N08, Gn2
    .byte N08, Dn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N08, Gn2
    .byte N08, Dn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Cn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N15, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N08, Cn2
    .byte N05, Dn2
    .byte N06, Dn2
    .byte N06, Dn2
    .byte N06, Dn2
    .byte N06, Dn2
    .byte N06, Dn2
    .byte N16, Cn2
    .byte N15, Dn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N16, Gn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Dn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N16, Gn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Dn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N16, Gn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Dn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N16, Gn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N08, Gn2
    .byte N08, Dn2
    .byte N16, Cn2
    .byte N15, Dn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N16, Gn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Dn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N16, Gn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Dn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N16, Gn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N15, Dn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N16, Gn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N05, Dn2
    .byte N06, Dn2
    .byte N06, Dn2
    .byte N16, Cn2
    .byte N15, Dn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N08, Dn2
    .byte W08
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N08, Gn2
    .byte N08, Dn2
    .byte N16, Cn2
    .byte N08, Dn2
    .byte W08
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N08, Dn2
    .byte W08
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N08, Gn2
    .byte N08, Dn2
    .byte N16, Cn2
    .byte N08, Dn2
    .byte W08
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N15, Gn2
    .byte N17, Dn2
    .byte W14
    .byte N17, Dn2
    .byte W14
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N08, Gn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N09, Gn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N08, Gn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N08, Gn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N08, Gn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N09, Gn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N08, Gn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N08, Gn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N08, Gn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N09, Gn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N08, Gn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N08, Gn2
    .byte N08, Fn2
    .byte GOTO
    .word mus_tcg_duelthemegrmember_4_mainloop1

@******************************************************@
	.align 2

mus_tcg_duelthemegrmember:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_duelthemegrmember_pri	@ Priority
	.byte mus_tcg_duelthemegrmember_rev	@ Reverb

	.word mus_tcg_duelthemegrmember_grp

	.word mus_tcg_duelthemegrmember_1
	.word mus_tcg_duelthemegrmember_2
	.word mus_tcg_duelthemegrmember_3
	.word mus_tcg_duelthemegrmember_4

	.end
