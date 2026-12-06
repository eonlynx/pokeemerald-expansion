	.include "MPlayDef.s"

	.equ mus_tcg_imakunired_grp, voicegroup_tcg_gbc
	.equ mus_tcg_imakunired_pri, 0
	.equ mus_tcg_imakunired_rev, reverb_set+50
	.equ mus_tcg_imakunired_mvl, 80
	.equ mus_tcg_imakunired_key, 0
	.equ mus_tcg_imakunired_tbs, 1

	.section .rodata
	.global mus_tcg_imakunired
	.align 2

mus_tcg_imakunired_1:
	.byte KEYSH, mus_tcg_imakunired_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
mus_tcg_imakunired_1_mainloop1:
    .byte W10
    .byte W09
    .byte W09
    .byte W09
    .byte N06, En5
    .byte W13
    .byte W17
    .byte W10
    .byte W09
    .byte N06, Ds4
    .byte W12
    .byte W10
    .byte W09
    .byte N06, Ds3
    .byte W12
    .byte W10
    .byte W09
    .byte N17, Gs3
    .byte N06, An3
    .byte W13
    .byte N17, Cn4
    .byte N06, Cs4
    .byte W13
    .byte W17
    .byte W10
    .byte W09
    .byte W09
    .byte W09
    .byte W10
    .byte W09
    .byte W09
    .byte W09
    .byte N06, En5
    .byte W13
    .byte W17
    .byte W10
    .byte W09
    .byte N06, Ds4
    .byte W12
    .byte W10
    .byte W09
    .byte N06, Ds3
    .byte W12
    .byte W10
    .byte N06, Cn5
    .byte W04
    .byte N06, Cn5
    .byte W12
    .byte N06, Cn5
    .byte W05
    .byte W17
    .byte N06, Cn5
    .byte W04
    .byte N06, Cn5
    .byte W13
    .byte W17
    .byte W10
    .byte W09
    .byte W17
    .byte W10
    .byte W09
    .byte W09
    .byte W09
    .byte N06, En5
    .byte W13
    .byte W17
    .byte W10
    .byte W09
    .byte N06, Ds4
    .byte W12
    .byte W10
    .byte W09
    .byte N06, Ds3
    .byte W12
    .byte W10
    .byte W09
    .byte N17, Gs3
    .byte N06, An3
    .byte W13
    .byte N17, Cn4
    .byte N06, Cs4
    .byte W13
    .byte W17
    .byte W10
    .byte W09
    .byte W09
    .byte W09
    .byte W10
    .byte W09
    .byte W09
    .byte W09
    .byte N06, En5
    .byte W13
    .byte W17
    .byte W10
    .byte W09
    .byte N06, Ds4
    .byte W12
    .byte W10
    .byte W09
    .byte N06, En3
    .byte W12
    .byte W10
    .byte N06, Cn5
    .byte W04
    .byte N06, Cn5
    .byte W12
    .byte N06, Cn5
    .byte W05
    .byte W17
    .byte N06, Cn5
    .byte W04
    .byte N06, Cn5
    .byte W13
    .byte W17
    .byte N10, Gn3
    .byte N24, Gs3
    .byte TIE, Gs3
    .byte W02
    .byte N10, An3
    .byte W09
    .byte W09
    .byte N04, An3
    .byte N04, Cs4
    .byte N03, En4
    .byte N06, An4
    .byte W13
    .byte N17, Fs4
    .byte N10, Gn4
    .byte W09
    .byte N06, En4
    .byte W12
    .byte N03, Cs4
    .byte W16
    .byte N06, En3
    .byte W12
    .byte N10, An3
    .byte N06, Cs4
    .byte W04
    .byte W17
    .byte N06, An3
    .byte W05
    .byte W09
    .byte N06, Gs5
    .byte W04
    .byte N05, Cs4
    .byte N05, En4
    .byte N06, An4
    .byte W05
    .byte W09
    .byte N09, Cn5
    .byte N09, Cs5
    .byte N10, Cn5
    .byte N09, Cs5
    .byte N09, Cn5
    .byte N09, Cs5
    .byte N10, An3
    .byte W09
    .byte W09
    .byte N04, An3
    .byte N04, Cs4
    .byte N03, En4
    .byte N06, An4
    .byte W13
    .byte N17, Fs4
    .byte N10, Gn4
    .byte W09
    .byte N06, En4
    .byte W12
    .byte N03, Cs4
    .byte W16
    .byte N06, En3
    .byte W12
    .byte W10
    .byte W09
    .byte W17
    .byte W10
    .byte W09
    .byte W17
    .byte N10, An3
    .byte W09
    .byte W09
    .byte N04, An3
    .byte N04, Cs4
    .byte N03, En4
    .byte N06, An4
    .byte W13
    .byte N17, Fs4
    .byte N10, Gn4
    .byte W09
    .byte N06, En4
    .byte W12
    .byte N03, Cs4
    .byte W16
    .byte N06, En3
    .byte W12
    .byte N10, An3
    .byte N06, Cs4
    .byte W04
    .byte W17
    .byte N06, An3
    .byte W05
    .byte W09
    .byte N06, Gs5
    .byte W04
    .byte N05, Cs4
    .byte N05, En4
    .byte N06, An4
    .byte W05
    .byte W09
    .byte N09, Cn5
    .byte N09, Cs5
    .byte N10, Cn5
    .byte N09, Cs5
    .byte N09, Cn5
    .byte N09, Cs5
    .byte N10, An3
    .byte W09
    .byte W09
    .byte N04, An3
    .byte N04, Cs4
    .byte N03, En4
    .byte N06, An4
    .byte W13
    .byte N17, Fs4
    .byte N10, Gn4
    .byte W09
    .byte N06, En4
    .byte W12
    .byte N03, Cs4
    .byte W16
    .byte N06, En3
    .byte W12
    .byte W10
    .byte W06
    .byte W04
    .byte W17
    .byte N06, Cs5
    .byte W13
    .byte N06, Cn4
    .byte W04
    .byte W09
    .byte N06, En4
    .byte W05
    .byte N09, An3
    .byte N09, Cn5
    .byte N09, Cs5
    .byte N10, Cn5
    .byte N09, Cs5
    .byte N09, Cn5
    .byte N09, Cs5
    .byte N10, Dn4
    .byte W09
    .byte W09
    .byte N04, Dn4
    .byte N04, Fs4
    .byte N03, An4
    .byte N06, Dn5
    .byte W13
    .byte N17, As4
    .byte N10, Bn4
    .byte W09
    .byte N06, An4
    .byte W12
    .byte N03, Fs4
    .byte W16
    .byte N06, Cs4
    .byte W12
    .byte N10, Dn4
    .byte N06, Fs4
    .byte W04
    .byte W17
    .byte N06, Dn4
    .byte W05
    .byte W09
    .byte N06, Cs6
    .byte W04
    .byte N05, Fs4
    .byte N05, An4
    .byte N06, Dn5
    .byte W05
    .byte W09
    .byte N09, Cn5
    .byte N09, Cs5
    .byte N10, Cn5
    .byte N09, Cs5
    .byte N09, Cn5
    .byte N09, Cs5
    .byte W10
    .byte W09
    .byte W09
    .byte N04, Dn4
    .byte N04, Fs4
    .byte N03, An4
    .byte N06, Dn5
    .byte W13
    .byte N17, As4
    .byte N10, Bn4
    .byte W09
    .byte N06, An4
    .byte W12
    .byte N03, Fs4
    .byte W16
    .byte N06, Cs4
    .byte W12
    .byte W10
    .byte W09
    .byte W17
    .byte N10, Gn3
    .byte N24, Gs3
    .byte TIE, Gs3
    .byte W02
    .byte N10, An3
    .byte W09
    .byte W09
    .byte N04, An3
    .byte N04, Cs4
    .byte N03, En4
    .byte N06, An4
    .byte W13
    .byte N17, Fs4
    .byte N10, Gn4
    .byte W09
    .byte N06, En4
    .byte W12
    .byte N03, Cs4
    .byte W16
    .byte N06, En3
    .byte W12
    .byte N10, An3
    .byte N06, Cs4
    .byte W04
    .byte W17
    .byte N06, An3
    .byte W05
    .byte W09
    .byte N06, Gs5
    .byte W04
    .byte N05, Cs4
    .byte N05, En4
    .byte N06, An4
    .byte W05
    .byte W09
    .byte N09, Cn5
    .byte N09, Cs5
    .byte N10, Cn5
    .byte N09, Cs5
    .byte N09, Cn5
    .byte N09, Cs5
    .byte N10, An3
    .byte W09
    .byte W09
    .byte N04, An3
    .byte N04, Cs4
    .byte N03, En4
    .byte N06, An4
    .byte W13
    .byte N17, Fs4
    .byte N10, Gn4
    .byte W09
    .byte N06, En4
    .byte W12
    .byte N03, Cs4
    .byte W16
    .byte N06, En3
    .byte W12
    .byte W10
    .byte N06, Cn4
    .byte W04
    .byte W17
    .byte N06, Cs5
    .byte W13
    .byte N06, Cn4
    .byte W04
    .byte W09
    .byte N06, En5
    .byte W05
    .byte W09
    .byte N09, Gn3
    .byte W09
    .byte N19, Cn4
    .byte N09, Dn4
    .byte W09
    .byte N10, En4
    .byte N09, Gs4
    .byte N05, Bn4
    .byte W05
    .byte N05, Cs5
    .byte N14, Dn5
    .byte N09, Cs5
    .byte N09, Bn4
    .byte N09, Ds4
    .byte N10, En4
    .byte N09, Gs4
    .byte N09, Bn4
    .byte W09
    .byte N06, Gn5
    .byte N05, Gs5
    .byte N05, Gn5
    .byte N05, Gs5
    .byte N05, Gn5
    .byte N05, Gs5
    .byte N05, Gn5
    .byte N05, Gs5
    .byte N10, Dn4
    .byte N09, Fs4
    .byte N05, An4
    .byte W05
    .byte N05, Bn4
    .byte N14, Cn5
    .byte N09, Bn4
    .byte N09, An4
    .byte N09, Cs4
    .byte N10, Dn4
    .byte N09, Fs4
    .byte N09, An4
    .byte W09
    .byte N06, Fn5
    .byte N05, Fs5
    .byte N05, Fn5
    .byte N05, Fs5
    .byte N05, Fn5
    .byte N05, Fs5
    .byte N05, Fn5
    .byte N05, Fs5
    .byte N10, En4
    .byte N09, Gs4
    .byte N05, Bn4
    .byte W05
    .byte N05, Cs5
    .byte N14, Dn5
    .byte N09, Cs5
    .byte N09, Bn4
    .byte N05, En4
    .byte W05
    .byte N10, Fn4
    .byte N09, An4
    .byte N05, Cn5
    .byte W05
    .byte N05, Dn5
    .byte N14, Ds5
    .byte N09, Dn5
    .byte N09, Cn5
    .byte N09, Fn4
    .byte VOL, 24
    .byte N68, En4
    .byte TIE, En4
    .byte W03
    .byte N06, Bn4
    .byte W07
    .byte N06, Bn4
    .byte W07
    .byte N06, Bn4
    .byte W07
    .byte N06, Bn4
    .byte W07
    .byte N06, Bn4
    .byte W07
    .byte N06, Bn4
    .byte W07
    .byte GOTO
    .word mus_tcg_imakunired_1_mainloop1

mus_tcg_imakunired_2:
	.byte KEYSH, mus_tcg_imakunired_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
mus_tcg_imakunired_2_mainloop1:
    .byte N10, An3
    .byte W09
    .byte W09
    .byte N04, An4
    .byte N04, Cs5
    .byte N03, En5
    .byte N06, An5
    .byte W13
    .byte N17, Fs4
    .byte N10, Gn4
    .byte W09
    .byte N06, En4
    .byte W12
    .byte W06
    .byte W13
    .byte N06, En3
    .byte W12
    .byte W10
    .byte W09
    .byte N17, Cn4
    .byte N06, Cs4
    .byte W13
    .byte N17, Ds4
    .byte N06, En4
    .byte W13
    .byte N17, Fs3
    .byte N10, Gn3
    .byte W09
    .byte N09, Gs3
    .byte W09
    .byte N10, An3
    .byte W09
    .byte W09
    .byte N04, An4
    .byte N04, Cs5
    .byte N03, En5
    .byte N06, An5
    .byte W13
    .byte N17, Fs4
    .byte N10, Gn4
    .byte W09
    .byte N06, En4
    .byte W12
    .byte W06
    .byte W13
    .byte N06, En3
    .byte W12
    .byte W10
    .byte N06, Cs5
    .byte W04
    .byte N06, Cs5
    .byte W12
    .byte N06, Cs5
    .byte W05
    .byte W17
    .byte N06, Cs5
    .byte W04
    .byte N06, Cs5
    .byte W05
    .byte W09
    .byte N17, En3
    .byte N28, Gn3
    .byte N08, Gs3
    .byte N03, An3
    .byte N10, An3
    .byte W09
    .byte W09
    .byte N04, An4
    .byte N04, Cs5
    .byte N03, En5
    .byte N06, An5
    .byte W13
    .byte N17, Fs4
    .byte N10, Gn4
    .byte W09
    .byte N06, En4
    .byte W12
    .byte W06
    .byte W13
    .byte N06, En3
    .byte W12
    .byte W10
    .byte W09
    .byte N17, Cn4
    .byte N06, Cs4
    .byte W13
    .byte N17, Ds4
    .byte N06, En4
    .byte W13
    .byte N17, Fs3
    .byte N10, Gn3
    .byte W09
    .byte N09, Gs3
    .byte W09
    .byte N10, An3
    .byte W09
    .byte W09
    .byte N04, An4
    .byte N04, Cs5
    .byte N03, En5
    .byte N06, An5
    .byte W13
    .byte N17, Fs4
    .byte N10, Gn4
    .byte W09
    .byte N06, En4
    .byte W12
    .byte W06
    .byte W13
    .byte N17, Gn3
    .byte N10, An3
    .byte N06, Cs5
    .byte W04
    .byte N06, Cs5
    .byte W12
    .byte N06, Cs5
    .byte W05
    .byte W17
    .byte N06, Cs5
    .byte W04
    .byte N06, Cs5
    .byte W05
    .byte W09
    .byte W17
    .byte N10, Ds4
    .byte N24, En4
    .byte TIE, En4
    .byte W02
    .byte N06, Ds5
    .byte W05
    .byte W17
    .byte N04, Dn5
    .byte N04, En5
    .byte N03, Ds5
    .byte N19, Cn5
    .byte N17, Cs5
    .byte N06, En5
    .byte W05
    .byte W09
    .byte W17
    .byte W10
    .byte W09
    .byte W17
    .byte W10
    .byte W09
    .byte W17
    .byte N06, En5
    .byte W13
    .byte N06, Fs5
    .byte W12
    .byte N24, Gn5
    .byte TIE, Gn5
    .byte W03
    .byte N04, Fs5
    .byte N04, Gn5
    .byte N03, Fs5
    .byte N06, En5
    .byte W13
    .byte N06, Ds5
    .byte W12
    .byte N19, En5
    .byte N06, Cs5
    .byte W12
    .byte N06, An4
    .byte W13
    .byte VOL, 72
    .byte N78, Gn4
    .byte TIE, Gn4
    .byte W01
    .byte N14, Fs4
    .byte N02, Fn4
    .byte W10
    .byte N06, Cs5
    .byte W04
    .byte N06, Cs5
    .byte W12
    .byte N06, Cs5
    .byte W05
    .byte W17
    .byte N06, Cs5
    .byte W04
    .byte N06, Cs5
    .byte W05
    .byte W09
    .byte N17, En3
    .byte N30, Gn3
    .byte N08, Gs3
    .byte N02, An3
    .byte N06, Ds5
    .byte W05
    .byte W17
    .byte N04, Dn5
    .byte N04, En5
    .byte N03, Ds5
    .byte N19, Cn5
    .byte N17, Cs5
    .byte N06, En5
    .byte W05
    .byte W09
    .byte W17
    .byte W10
    .byte W09
    .byte W17
    .byte W10
    .byte W09
    .byte W17
    .byte N06, En5
    .byte W13
    .byte N06, Fs5
    .byte W12
    .byte N24, Gn5
    .byte TIE, Gn5
    .byte W03
    .byte N04, Fs5
    .byte N04, Gn5
    .byte N03, Fs5
    .byte N06, En5
    .byte W13
    .byte N06, Ds5
    .byte W12
    .byte N19, En5
    .byte N06, An4
    .byte W12
    .byte N06, An5
    .byte W13
    .byte VOL, 64
    .byte N78, Gn5
    .byte TIE, Gn5
    .byte W01
    .byte N14, Fs5
    .byte N02, Fn5
    .byte N10, An3
    .byte N06, Cs4
    .byte W04
    .byte W17
    .byte N06, En5
    .byte W13
    .byte N06, Cs4
    .byte W04
    .byte N05, Cs4
    .byte N05, En4
    .byte N06, An4
    .byte W05
    .byte W09
    .byte W09
    .byte N09, An4
    .byte N10, Gs4
    .byte N09, An4
    .byte N09, En5
    .byte N09, Fn5
    .byte N06, Fs5
    .byte W05
    .byte W17
    .byte N04, Fs5
    .byte N04, Dn5
    .byte N03, Fs5
    .byte N19, Dn5
    .byte N17, As4
    .byte N06, Bn4
    .byte W05
    .byte W09
    .byte W17
    .byte W10
    .byte W09
    .byte W17
    .byte W10
    .byte W09
    .byte W17
    .byte N06, Fs5
    .byte W13
    .byte N06, Gs5
    .byte W12
    .byte N24, An5
    .byte TIE, An5
    .byte W03
    .byte N04, Gs5
    .byte N04, An5
    .byte N03, Gs5
    .byte N06, Fs5
    .byte W13
    .byte N06, Fn5
    .byte W12
    .byte N19, Fs5
    .byte N06, Dn5
    .byte W12
    .byte N06, As4
    .byte W13
    .byte VOL, 72
    .byte N78, Gs4
    .byte TIE, Gs4
    .byte W01
    .byte N14, Gn4
    .byte N02, Fs4
    .byte W10
    .byte N06, Cs5
    .byte W04
    .byte N06, Cs5
    .byte W12
    .byte N06, Cs5
    .byte W05
    .byte W17
    .byte N06, Cs5
    .byte W04
    .byte N06, Cs5
    .byte W05
    .byte W09
    .byte W17
    .byte N10, Ds4
    .byte N24, En4
    .byte TIE, En4
    .byte W02
    .byte N06, Ds5
    .byte W05
    .byte W17
    .byte N04, Dn5
    .byte N04, En5
    .byte N03, Ds5
    .byte N19, Cn5
    .byte N17, Cs5
    .byte N06, En5
    .byte W05
    .byte W09
    .byte W17
    .byte W10
    .byte W09
    .byte W17
    .byte W10
    .byte W09
    .byte W17
    .byte N06, En5
    .byte W13
    .byte N06, Fs5
    .byte W12
    .byte N24, Gn5
    .byte TIE, Gn5
    .byte W03
    .byte N04, Fs5
    .byte N04, Gn5
    .byte N03, Fs5
    .byte N06, En5
    .byte W13
    .byte N06, Ds5
    .byte W12
    .byte N19, En5
    .byte N06, An4
    .byte W12
    .byte N06, An5
    .byte W13
    .byte VOL, 64
    .byte N78, Gn5
    .byte TIE, Gn5
    .byte W01
    .byte N14, Fs5
    .byte N02, Fn5
    .byte N10, An3
    .byte N06, Cs4
    .byte W04
    .byte W17
    .byte N06, En5
    .byte W13
    .byte N06, Cs4
    .byte W04
    .byte N05, Cs5
    .byte N05, En5
    .byte N06, An5
    .byte W05
    .byte W09
    .byte W17
    .byte N06, Bn4
    .byte N05, An4
    .byte N05, En4
    .byte N05, Cn4
    .byte N05, An3
    .byte N05, Fn3
    .byte N05, Dn3
    .byte N05, Bn2
    .byte N06, Ds3
    .byte N05, En3
    .byte N09, Gs3
    .byte N09, Bn3
    .byte N19, Dn4
    .byte N09, Cs4
    .byte N09, Bn3
    .byte N09, Ds3
    .byte N10, En3
    .byte N09, Gs3
    .byte N09, Bn3
    .byte W09
    .byte N06, Cs4
    .byte N05, Dn4
    .byte N05, Cs4
    .byte N05, Dn4
    .byte N05, Cs4
    .byte N05, Dn4
    .byte N05, Cs4
    .byte N05, Dn4
    .byte N06, Cs3
    .byte N05, Dn3
    .byte N09, Fs3
    .byte N09, An3
    .byte N19, Cn4
    .byte N09, Bn3
    .byte N09, An3
    .byte N09, Cs3
    .byte N10, Dn3
    .byte N09, Fs3
    .byte N09, An3
    .byte W09
    .byte N06, Bn3
    .byte N05, Cn4
    .byte N05, Bn3
    .byte N05, Cn4
    .byte N05, Bn3
    .byte N05, Cn4
    .byte N05, Bn3
    .byte N05, Cn4
    .byte N06, Ds3
    .byte N05, En3
    .byte N09, Gs3
    .byte N09, Bn3
    .byte N19, Dn4
    .byte N09, Cs4
    .byte N09, Bn3
    .byte N10, En3
    .byte N09, Fn3
    .byte N09, An3
    .byte N09, Cn4
    .byte N19, Ds4
    .byte N09, Dn4
    .byte N09, Cn4
    .byte N09, Fn3
    .byte N06, Bn3
    .byte N05, En3
    .byte N05, Gs3
    .byte N05, Bn3
    .byte N05, En4
    .byte N05, Gs3
    .byte N05, Bn3
    .byte N05, En4
    .byte N06, Gs4
    .byte N05, Bn3
    .byte N05, En4
    .byte N05, Gs4
    .byte N05, Bn4
    .byte N05, En5
    .byte N05, Gs5
    .byte N05, Bn5
    .byte N06, En6
    .byte W07
    .byte N06, En6
    .byte W07
    .byte N06, En6
    .byte W07
    .byte N28, Gn3
    .byte N08, Gs3
    .byte N03, An3
    .byte GOTO
    .word mus_tcg_imakunired_2_mainloop1

mus_tcg_imakunired_3:
	.byte KEYSH, mus_tcg_imakunired_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte VOICE, 9
    .byte VOL, 16
mus_tcg_imakunired_3_mainloop1:
    .byte N10, An2
    .byte W17
    .byte W09
    .byte N10, An3
    .byte W09
    .byte N17, Fs3
    .byte N10, Gn3
    .byte W17
    .byte W17
    .byte W10
    .byte VOL, 32
    .byte N17, Gn2
    .byte N10, An2
    .byte VOL, 16
    .byte W17
    .byte W09
    .byte W10
    .byte W17
    .byte W09
    .byte W10
    .byte W09
    .byte N17, Fs2
    .byte N10, Gn2
    .byte W09
    .byte N09, Gs2
    .byte W09
    .byte N10, An2
    .byte W17
    .byte W09
    .byte N10, An3
    .byte W09
    .byte N17, Fs3
    .byte N10, Gn3
    .byte W17
    .byte W09
    .byte W10
    .byte W09
    .byte VOL, 32
    .byte N17, Gn2
    .byte N10, An2
    .byte VOL, 16
    .byte VOL, 16
    .byte VOL, 16
    .byte N02, Cs7
    .byte VOL, 48
    .byte N08, Cs6
    .byte VOL, 16
    .byte N02, Cs7
    .byte VOL, 48
    .byte N08, Cs6
    .byte W09
    .byte VOL, 16
    .byte N02, Cs7
    .byte VOL, 48
    .byte N08, Cs6
    .byte W02
    .byte W17
    .byte VOL, 16
    .byte N02, Cs7
    .byte VOL, 48
    .byte N08, Cs6
    .byte VOL, 16
    .byte N02, Cs7
    .byte VOL, 48
    .byte N08, Cs6
    .byte W02
    .byte VOL, 16
    .byte W09
    .byte N09, En2
    .byte W09
    .byte N28, Gn2
    .byte N08, Gs2
    .byte N03, An2
    .byte N10, An2
    .byte W17
    .byte W09
    .byte N10, An3
    .byte W09
    .byte N17, Fs3
    .byte N10, Gn3
    .byte W17
    .byte W09
    .byte W10
    .byte W09
    .byte VOL, 32
    .byte N17, Gn2
    .byte N10, An2
    .byte VOL, 16
    .byte W17
    .byte W09
    .byte W10
    .byte W17
    .byte W09
    .byte W10
    .byte W09
    .byte N17, Fs2
    .byte N10, Gn2
    .byte W09
    .byte N09, Gs2
    .byte W09
    .byte N10, An2
    .byte W17
    .byte W09
    .byte N10, An3
    .byte W09
    .byte N17, Fs3
    .byte N10, Gn3
    .byte W17
    .byte W09
    .byte W10
    .byte W09
    .byte N17, Gn2
    .byte N10, An2
    .byte VOL, 16
    .byte VOL, 16
    .byte N02, Cs7
    .byte VOL, 48
    .byte N08, Cs6
    .byte VOL, 16
    .byte N02, Cs7
    .byte VOL, 48
    .byte N08, Cs6
    .byte W09
    .byte VOL, 16
    .byte N02, Cs7
    .byte VOL, 48
    .byte N08, Cs6
    .byte W02
    .byte W17
    .byte VOL, 16
    .byte N02, Cs7
    .byte VOL, 48
    .byte N08, Cs6
    .byte VOL, 16
    .byte N02, Cs7
    .byte VOL, 48
    .byte N08, Cs6
    .byte W02
    .byte W09
    .byte W17
    .byte VOL, 16
    .byte N10, An2
    .byte N24, As2
    .byte TIE, As2
    .byte W02
    .byte N10, An2
    .byte W17
    .byte W09
    .byte N06, En4
    .byte W05
    .byte W09
    .byte N17, Fs3
    .byte N10, Gn3
    .byte W09
    .byte N06, Ds4
    .byte W04
    .byte W09
    .byte VOL, 32
    .byte N03, Cs4
    .byte VOL, 16
    .byte W16
    .byte N17, En2
    .byte N06, An2
    .byte W05
    .byte N06, Cn4
    .byte W04
    .byte N03, En3
    .byte W07
    .byte N03, Ds4
    .byte W07
    .byte N06, An4
    .byte W13
    .byte W17
    .byte W10
    .byte W09
    .byte N06, En2
    .byte W12
    .byte N19, Gn2
    .byte N17, Gs2
    .byte N10, An2
    .byte W17
    .byte W09
    .byte N06, En4
    .byte W05
    .byte W09
    .byte N17, Fs3
    .byte N10, Gn3
    .byte W09
    .byte N06, Ds4
    .byte W04
    .byte W09
    .byte VOL, 32
    .byte N03, Cs4
    .byte VOL, 16
    .byte W16
    .byte N17, En2
    .byte N10, An2
    .byte VOL, 16
    .byte VOL, 16
    .byte N02, Cs7
    .byte VOL, 48
    .byte N08, Cs6
    .byte VOL, 16
    .byte N02, Cs7
    .byte VOL, 48
    .byte N08, Cs6
    .byte W09
    .byte VOL, 16
    .byte N02, Cs7
    .byte VOL, 48
    .byte N08, Cs6
    .byte W02
    .byte W17
    .byte VOL, 16
    .byte N02, Cs7
    .byte VOL, 48
    .byte N08, Cs6
    .byte VOL, 16
    .byte N02, Cs7
    .byte VOL, 48
    .byte N08, Cs6
    .byte W02
    .byte VOL, 16
    .byte W09
    .byte N09, En2
    .byte W09
    .byte N28, Gn2
    .byte TIE, Gn2
    .byte W01
    .byte N09, Gs2
    .byte N02, An2
    .byte N10, An2
    .byte W17
    .byte W09
    .byte N06, En4
    .byte W05
    .byte W09
    .byte N17, Fs3
    .byte N10, Gn3
    .byte W09
    .byte N06, Ds4
    .byte W04
    .byte W09
    .byte VOL, 32
    .byte N03, Cs4
    .byte VOL, 16
    .byte W16
    .byte N17, En2
    .byte N06, An2
    .byte W05
    .byte N06, Cn4
    .byte W04
    .byte N03, En3
    .byte W07
    .byte N03, Ds4
    .byte W07
    .byte N06, An4
    .byte W13
    .byte W17
    .byte W10
    .byte W09
    .byte N06, En2
    .byte W12
    .byte N19, Gn2
    .byte N17, Gs2
    .byte N10, An2
    .byte W17
    .byte W09
    .byte N06, En4
    .byte W05
    .byte W09
    .byte N17, Fs3
    .byte N10, Gn3
    .byte W09
    .byte N06, Ds4
    .byte W04
    .byte W09
    .byte VOL, 32
    .byte N03, Cs4
    .byte VOL, 16
    .byte W16
    .byte N17, En2
    .byte N06, An2
    .byte W05
    .byte N06, Cn4
    .byte W04
    .byte N03, En3
    .byte W07
    .byte N03, Ds4
    .byte W07
    .byte N06, An4
    .byte W13
    .byte W17
    .byte W10
    .byte W09
    .byte N06, An2
    .byte W12
    .byte N28, Cn3
    .byte TIE, Cn3
    .byte W01
    .byte N09, Cs3
    .byte N02, Dn3
    .byte N10, Dn3
    .byte W17
    .byte W09
    .byte N06, An4
    .byte W05
    .byte W09
    .byte N17, As3
    .byte N10, Bn3
    .byte W09
    .byte N06, Gs4
    .byte W04
    .byte W09
    .byte VOL, 32
    .byte N03, Fs4
    .byte VOL, 16
    .byte W16
    .byte N17, Cs3
    .byte N06, Dn3
    .byte W05
    .byte N06, Fn4
    .byte W04
    .byte N03, An3
    .byte W07
    .byte N03, Dn4
    .byte W07
    .byte N06, Dn5
    .byte W13
    .byte W17
    .byte W10
    .byte W09
    .byte N06, An2
    .byte W12
    .byte N19, Cn3
    .byte N17, Cs3
    .byte N10, Dn3
    .byte W17
    .byte W09
    .byte N06, An4
    .byte W05
    .byte W09
    .byte N17, As3
    .byte N10, Bn3
    .byte W09
    .byte N06, Gs4
    .byte W04
    .byte W09
    .byte VOL, 32
    .byte N03, Fs4
    .byte VOL, 16
    .byte W16
    .byte N17, Cs3
    .byte N10, Dn3
    .byte VOL, 16
    .byte VOL, 16
    .byte N02, Cs7
    .byte VOL, 48
    .byte N08, Cs6
    .byte VOL, 16
    .byte N02, Cs7
    .byte VOL, 48
    .byte N08, Cs6
    .byte W09
    .byte VOL, 16
    .byte N02, Cs7
    .byte VOL, 48
    .byte N08, Cs6
    .byte W02
    .byte W17
    .byte VOL, 16
    .byte N02, Cs7
    .byte VOL, 48
    .byte N08, Cs6
    .byte VOL, 16
    .byte N02, Cs7
    .byte VOL, 48
    .byte N08, Cs6
    .byte W02
    .byte VOL, 16
    .byte W17
    .byte W09
    .byte N10, An2
    .byte N24, As2
    .byte TIE, As2
    .byte W02
    .byte N10, An2
    .byte W17
    .byte W09
    .byte N06, En4
    .byte W05
    .byte W09
    .byte N17, Fs3
    .byte N10, Gn3
    .byte W09
    .byte N06, Ds4
    .byte W04
    .byte W09
    .byte VOL, 32
    .byte N03, Cs4
    .byte VOL, 16
    .byte W16
    .byte N17, En2
    .byte N06, An2
    .byte W05
    .byte N06, Cn4
    .byte W04
    .byte N03, En3
    .byte W07
    .byte N03, Ds4
    .byte W07
    .byte N06, An4
    .byte W13
    .byte W17
    .byte W10
    .byte W09
    .byte N06, En2
    .byte W12
    .byte N19, Gn2
    .byte N17, Gs2
    .byte N10, An2
    .byte W17
    .byte W09
    .byte N06, En4
    .byte W05
    .byte W09
    .byte N17, Fs3
    .byte N10, Gn3
    .byte W09
    .byte N06, Ds4
    .byte W04
    .byte W09
    .byte VOL, 32
    .byte N03, Cs4
    .byte VOL, 16
    .byte W16
    .byte N17, En2
    .byte N06, An2
    .byte W13
    .byte N03, En3
    .byte W07
    .byte N03, Ds3
    .byte W07
    .byte N06, An3
    .byte W13
    .byte N06, Gn2
    .byte W12
    .byte N06, An2
    .byte W13
    .byte N09, Gn2
    .byte W09
    .byte N19, Cn3
    .byte N09, Dn3
    .byte W09
    .byte N19, En2
    .byte W09
    .byte N09, En3
    .byte W10
    .byte N09, En3
    .byte N09, Dn3
    .byte N09, En3
    .byte W10
    .byte N09, En2
    .byte N09, En3
    .byte W09
    .byte N19, En2
    .byte N17, Ds2
    .byte N19, Dn2
    .byte W09
    .byte N09, Dn3
    .byte W10
    .byte N09, Dn3
    .byte N09, Cn3
    .byte N09, Dn3
    .byte W10
    .byte N09, Dn2
    .byte N09, Dn3
    .byte W09
    .byte N19, Dn2
    .byte N17, Ds2
    .byte N10, En2
    .byte W09
    .byte N09, En2
    .byte N09, En3
    .byte W10
    .byte N09, En3
    .byte N09, En2
    .byte W09
    .byte N10, Fn2
    .byte W09
    .byte N09, Fn2
    .byte N09, Fn3
    .byte W10
    .byte N09, Fn3
    .byte N09, Fn2
    .byte N09, Ds2
    .byte N04, En2
    .byte W03
    .byte N05, En2
    .byte N05, Dn2
    .byte N05, Ds2
    .byte N04, En2
    .byte W02
    .byte N05, En2
    .byte N05, Dn2
    .byte N05, Ds2
    .byte N04, En2
    .byte W03
    .byte N05, En2
    .byte N05, Dn2
    .byte N05, Ds2
    .byte N04, En2
    .byte W02
    .byte N05, Gs2
    .byte N05, Bn2
    .byte N05, Dn3
    .byte N10, En3
    .byte W03
    .byte VOL, 32
    .byte N05, En3
    .byte W07
    .byte VOL, 48
    .byte N05, En3
    .byte W07
    .byte W03
    .byte VOL, 16
    .byte N28, Gn2
    .byte N08, Gs2
    .byte N03, An2
    .byte GOTO
    .word mus_tcg_imakunired_3_mainloop1

mus_tcg_imakunired_4:
	.byte KEYSH, mus_tcg_imakunired_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
mus_tcg_imakunired_4_mainloop1:
    .byte N17, Cn2
    .byte W02
    .byte N09, Fn2
    .byte N09, Cn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Gn2
    .byte N10, Fn2
    .byte N09, Fn2
    .byte N17, Gn2
    .byte N17, Fn2
    .byte W02
    .byte N17, Gn2
    .byte N17, Fn2
    .byte W02
    .byte N17, Cn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N10, Fn2
    .byte N09, Fn2
    .byte N17, Gn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N17, Cn2
    .byte W02
    .byte N09, Fn2
    .byte N09, Cn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Gn2
    .byte N10, Fn2
    .byte N09, Fn2
    .byte N17, Gn2
    .byte N17, Fn2
    .byte W02
    .byte N09, Gn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N10, Dn2
    .byte N09, En2
    .byte N17, En2
    .byte N17, En2
    .byte W02
    .byte N09, Fn2
    .byte N09, En2
    .byte N17, En2
    .byte W02
    .byte N17, Dn2
    .byte N17, Dn2
    .byte W02
    .byte N07, Dn2
    .byte N06, Dn2
    .byte N06, Dn2
    .byte N17, Cn2
    .byte W02
    .byte N09, Fn2
    .byte N09, Cn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Gn2
    .byte N10, Fn2
    .byte N09, Fn2
    .byte N17, Gn2
    .byte N17, Fn2
    .byte W02
    .byte N17, Gn2
    .byte N17, Fn2
    .byte W02
    .byte N17, Cn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N10, Fn2
    .byte N09, Fn2
    .byte N17, Gn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N17, Cn2
    .byte W02
    .byte N09, Fn2
    .byte N09, Cn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Gn2
    .byte N10, Fn2
    .byte N09, Fn2
    .byte N17, Gn2
    .byte N17, Dn2
    .byte W02
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N10, Dn2
    .byte N09, En2
    .byte N17, En2
    .byte N17, En2
    .byte W02
    .byte N09, Fn2
    .byte N09, En2
    .byte N17, En2
    .byte W02
    .byte W17
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W02
    .byte W02
    .byte N17, Cn2
    .byte W02
    .byte N09, Fn2
    .byte N09, Cn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Gn2
    .byte N10, Fn2
    .byte N09, Fn2
    .byte N17, Gn2
    .byte N17, Fn2
    .byte W02
    .byte N17, Gn2
    .byte N17, Cn2
    .byte W02
    .byte N17, Fn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Gn2
    .byte N17, Cn2
    .byte W02
    .byte N09, Fn2
    .byte N09, Dn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N17, Cn2
    .byte W02
    .byte N09, Fn2
    .byte N09, Cn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Gn2
    .byte N10, Fn2
    .byte N09, Fn2
    .byte N17, Gn2
    .byte N17, Fn2
    .byte W02
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N10, Dn2
    .byte N09, En2
    .byte N17, En2
    .byte N17, En2
    .byte W02
    .byte N09, Fn2
    .byte N09, En2
    .byte N17, En2
    .byte W02
    .byte N17, Dn2
    .byte N17, Dn2
    .byte W02
    .byte N07, Dn2
    .byte N06, Dn2
    .byte N06, Dn2
    .byte N17, Cn2
    .byte W02
    .byte N09, Fn2
    .byte N09, Cn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Gn2
    .byte N10, Fn2
    .byte N09, Fn2
    .byte N17, Gn2
    .byte N17, Fn2
    .byte W02
    .byte N17, Gn2
    .byte N17, Cn2
    .byte W02
    .byte N17, Fn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Gn2
    .byte N17, Cn2
    .byte W02
    .byte N09, Fn2
    .byte N09, Dn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N17, Cn2
    .byte W02
    .byte N09, Fn2
    .byte N09, Cn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Gn2
    .byte N10, Fn2
    .byte N09, Fn2
    .byte N17, Gn2
    .byte N17, Fn2
    .byte W02
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N17, Cn2
    .byte W02
    .byte N17, Fn2
    .byte N17, Dn2
    .byte W02
    .byte N09, Fn2
    .byte N09, Dn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N17, Cn2
    .byte W02
    .byte N09, Fn2
    .byte N09, Cn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Gn2
    .byte N10, Fn2
    .byte N09, Fn2
    .byte N17, Gn2
    .byte N17, Fn2
    .byte W02
    .byte N17, Gn2
    .byte N17, Cn2
    .byte W02
    .byte N17, Fn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Gn2
    .byte N17, Cn2
    .byte W02
    .byte N09, Fn2
    .byte N09, Dn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N17, Cn2
    .byte W02
    .byte N09, Fn2
    .byte N09, Cn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Gn2
    .byte N10, Fn2
    .byte N09, Fn2
    .byte N17, Gn2
    .byte N17, Fn2
    .byte W02
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N10, Dn2
    .byte N09, En2
    .byte N17, En2
    .byte N17, En2
    .byte W02
    .byte N09, Fn2
    .byte N09, En2
    .byte N17, En2
    .byte W02
    .byte W17
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W02
    .byte W02
    .byte N17, Cn2
    .byte W02
    .byte N09, Fn2
    .byte N09, Cn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Gn2
    .byte N10, Fn2
    .byte N09, Fn2
    .byte N17, Gn2
    .byte N17, Fn2
    .byte W02
    .byte N17, Gn2
    .byte N17, Cn2
    .byte W02
    .byte N17, Fn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Gn2
    .byte N17, Cn2
    .byte W02
    .byte N09, Fn2
    .byte N09, Dn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N17, Cn2
    .byte W02
    .byte N09, Fn2
    .byte N09, Cn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Gn2
    .byte N10, Fn2
    .byte N09, Fn2
    .byte N17, Gn2
    .byte N17, Fn2
    .byte W02
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N17, Cn2
    .byte W02
    .byte N17, Fn2
    .byte N17, Dn2
    .byte W02
    .byte N09, Fn2
    .byte N09, Dn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Gn2
    .byte N10, Dn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N09, Dn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N17, Cn2
    .byte W02
    .byte N09, Dn2
    .byte N17, Gn2
    .byte W02
    .byte N09, Dn2
    .byte N09, Fn2
    .byte N09, Fn2
    .byte N10, Cn2
    .byte N09, Dn2
    .byte N09, Gn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N10, Dn2
    .byte N09, Dn2
    .byte N09, Fn2
    .byte N09, Dn2
    .byte N10, Cn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N09, Dn2
    .byte N17, Cn2
    .byte W02
    .byte N09, Cn2
    .byte N09, Dn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N10, Cn2
    .byte N09, Dn2
    .byte N09, Gn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N10, Dn2
    .byte N05, Fn2
    .byte N05, Dn2
    .byte N09, Dn2
    .byte N09, Dn2
    .byte N10, Cn2
    .byte N09, Dn2
    .byte N09, Dn2
    .byte N09, Dn2
    .byte N10, Fn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N09, Dn2
    .byte N09, Dn2
    .byte N10, Cn2
    .byte N05, Fn2
    .byte N05, Dn2
    .byte N09, Dn2
    .byte N09, Gn2
    .byte N10, Fn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N09, Dn2
    .byte N09, Dn2
    .byte N10, Dn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N09, Dn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N10, Dn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N17, Dn2
    .byte W02
    .byte W17
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W02
    .byte W02
    .byte GOTO
    .word mus_tcg_imakunired_4_mainloop1

@******************************************************@
	.align 2

mus_tcg_imakunired:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_imakunired_pri	@ Priority
	.byte mus_tcg_imakunired_rev	@ Reverb

	.word mus_tcg_imakunired_grp

	.word mus_tcg_imakunired_1
	.word mus_tcg_imakunired_2
	.word mus_tcg_imakunired_3
	.word mus_tcg_imakunired_4

	.end
