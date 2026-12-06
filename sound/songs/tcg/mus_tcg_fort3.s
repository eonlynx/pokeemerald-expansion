	.include "MPlayDef.s"

	.equ mus_tcg_fort3_grp, voicegroup_tcg_gbc
	.equ mus_tcg_fort3_pri, 0
	.equ mus_tcg_fort3_rev, reverb_set+50
	.equ mus_tcg_fort3_mvl, 80
	.equ mus_tcg_fort3_key, 0
	.equ mus_tcg_fort3_tbs, 1

	.section .rodata
	.global mus_tcg_fort3
	.align 2

mus_tcg_fort3_1:
	.byte KEYSH, mus_tcg_fort3_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
    .byte W15
mus_tcg_fort3_1_mainloop1:
    .byte W16
    .byte W15
    .byte N05, Cn4
    .byte N05, Cs4
    .byte N15, Dn4
    .byte N96, Cn4
    .byte TIE, Cn4
    .byte W66
    .byte W01
    .byte N30, Cn4
    .byte TIE, Cn4
    .byte W01
    .byte W16
    .byte W15
    .byte N05, As3
    .byte N20, Cn4
    .byte N96, As3
    .byte TIE, As3
    .byte W66
    .byte W01
    .byte N30, As3
    .byte TIE, As3
    .byte W01
    .byte W16
    .byte W15
    .byte N05, Cn4
    .byte N05, Cs4
    .byte N15, Dn4
    .byte N96, Cn4
    .byte TIE, Cn4
    .byte W66
    .byte W01
    .byte N30, Cn4
    .byte TIE, Cn4
    .byte W01
    .byte W16
    .byte W15
    .byte N05, As3
    .byte N20, Cn4
    .byte N96, As3
    .byte TIE, As3
    .byte W36
    .byte N09, As3
    .byte W08
    .byte N08, As3
    .byte W08
    .byte W09
    .byte N08, As3
    .byte W08
    .byte N08, Cn4
    .byte W16
    .byte W15
    .byte N05, Gs3
    .byte N05, An3
    .byte N08, As3
    .byte N24, An3
    .byte N05, An3
    .byte W04
    .byte N08, Cn3
    .byte W08
    .byte N16, Fn3
    .byte N08, Gn3
    .byte W08
    .byte W16
    .byte W05
    .byte N06, Fn3
    .byte N06, An3
    .byte N05, En4
    .byte N28, Fn4
    .byte W09
    .byte N08, An3
    .byte W15
    .byte N10, An3
    .byte N08, As3
    .byte N08, An3
    .byte W08
    .byte W16
    .byte W15
    .byte N05, As3
    .byte N05, Bn3
    .byte N08, Cn4
    .byte N24, As3
    .byte N05, Cn4
    .byte W04
    .byte W15
    .byte N16, Fn3
    .byte N08, Gn3
    .byte W08
    .byte W16
    .byte W05
    .byte N06, As2
    .byte N06, Dn3
    .byte N05, Cs4
    .byte N28, Dn4
    .byte W09
    .byte N08, An3
    .byte W15
    .byte N10, Bn3
    .byte N08, Cn4
    .byte N08, As3
    .byte W08
    .byte W16
    .byte W15
    .byte N05, Gs3
    .byte N05, An3
    .byte N08, As3
    .byte N24, An3
    .byte N05, An3
    .byte W04
    .byte N08, Cn3
    .byte W08
    .byte N16, Fn3
    .byte N08, Gn3
    .byte W08
    .byte W16
    .byte W05
    .byte N06, Fn3
    .byte N06, An3
    .byte N05, En4
    .byte N28, Fn4
    .byte W09
    .byte N08, An3
    .byte W15
    .byte N10, An3
    .byte N08, As3
    .byte N08, An3
    .byte W08
    .byte W16
    .byte W15
    .byte N05, As3
    .byte N05, Bn3
    .byte N08, Cn4
    .byte N24, As3
    .byte N05, Cn4
    .byte W04
    .byte W15
    .byte N16, Fn3
    .byte N08, Gn3
    .byte W08
    .byte W16
    .byte W05
    .byte N06, As2
    .byte N06, Dn3
    .byte N05, Cs4
    .byte N28, Dn4
    .byte W09
    .byte N08, An3
    .byte W15
    .byte N10, Bn3
    .byte N08, Cn4
    .byte N08, As3
    .byte W08
    .byte W16
    .byte W15
    .byte N05, As3
    .byte N05, Bn3
    .byte N08, Cn4
    .byte N24, Gs3
    .byte N05, Gn4
    .byte W04
    .byte N08, Cn3
    .byte W08
    .byte N16, Gn3
    .byte N08, Gs3
    .byte W08
    .byte W16
    .byte W05
    .byte N06, Cn4
    .byte N06, Ds4
    .byte N05, An4
    .byte N28, As4
    .byte W09
    .byte N08, Fn4
    .byte W15
    .byte N10, An3
    .byte N08, As3
    .byte N08, Fn3
    .byte W08
    .byte W16
    .byte W15
    .byte N05, As3
    .byte N05, Bn3
    .byte N08, Cn4
    .byte N24, As3
    .byte N05, Dn4
    .byte W04
    .byte N08, Cn3
    .byte W08
    .byte N16, Fn3
    .byte N08, Gn3
    .byte W08
    .byte W16
    .byte W05
    .byte N06, As2
    .byte N06, Dn3
    .byte N05, Cs4
    .byte N28, Dn4
    .byte W09
    .byte N08, An3
    .byte W15
    .byte N10, Bn3
    .byte N08, Cn4
    .byte N08, As3
    .byte W08
    .byte W16
    .byte W15
    .byte N05, As3
    .byte N05, Bn3
    .byte N08, Cn4
    .byte N24, Gs3
    .byte N05, Gn4
    .byte W04
    .byte N08, Cn3
    .byte W08
    .byte N16, Gn3
    .byte N08, Gs3
    .byte W08
    .byte W16
    .byte W05
    .byte N06, Cn4
    .byte N06, Ds4
    .byte N05, An4
    .byte N28, As4
    .byte W09
    .byte N08, Fn4
    .byte W15
    .byte N10, An3
    .byte N08, As3
    .byte N08, Fn3
    .byte W08
    .byte W16
    .byte W15
    .byte N05, Cn4
    .byte N05, Cs4
    .byte N08, Dn4
    .byte N24, Cn4
    .byte N05, Gn3
    .byte W04
    .byte W15
    .byte N16, Dn4
    .byte N04, Gn4
    .byte W12
    .byte W09
    .byte N05, Gn4
    .byte W04
    .byte W15
    .byte N05, Gn4
    .byte N13, Gn4
    .byte W08
    .byte N05, Gn4
    .byte W04
    .byte W09
    .byte N05, As4
    .byte W04
    .byte W15
    .byte N10, An4
    .byte N08, As4
    .byte N08, Fn4
    .byte W08
    .byte W16
    .byte W15
    .byte W16
    .byte W15
    .byte W09
    .byte N05, Cn4
    .byte W04
    .byte W15
    .byte N05, Cn4
    .byte W05
    .byte W08
    .byte N08, Cn4
    .byte N05, Dn4
    .byte W04
    .byte W09
    .byte N05, Gn2
    .byte W04
    .byte W15
    .byte N05, Dn4
    .byte W12
    .byte N08, Cn4
    .byte N05, Dn4
    .byte W04
    .byte W09
    .byte N05, Cn4
    .byte W04
    .byte W15
    .byte N10, Fs4
    .byte N08, Gn4
    .byte N15, Fn4
    .byte W16
    .byte W15
    .byte W16
    .byte W15
    .byte W09
    .byte N05, Cn4
    .byte W04
    .byte W15
    .byte N05, Cn4
    .byte W12
    .byte N08, Cn4
    .byte N05, Dn4
    .byte W04
    .byte W09
    .byte N05, Gn2
    .byte W04
    .byte W15
    .byte N05, Dn4
    .byte W12
    .byte N08, Cn4
    .byte N05, Dn4
    .byte W04
    .byte W09
    .byte N15, Fn4
    .byte W08
    .byte N09, Fn4
    .byte W08
    .byte N08, Cn4
    .byte W08
    .byte W16
    .byte W15
    .byte W16
    .byte W15
    .byte W09
    .byte N05, Cn4
    .byte W04
    .byte W15
    .byte N05, Cn4
    .byte W12
    .byte N08, Cn4
    .byte N05, Dn4
    .byte W04
    .byte W09
    .byte N05, Gn2
    .byte W04
    .byte W15
    .byte N05, Dn4
    .byte W12
    .byte N08, Cn4
    .byte N05, Dn4
    .byte W04
    .byte W09
    .byte N05, Cn4
    .byte W04
    .byte W15
    .byte N10, Fs4
    .byte N08, Gn4
    .byte N15, Fn4
    .byte W16
    .byte W15
    .byte W16
    .byte W15
    .byte W09
    .byte N05, Cn4
    .byte W04
    .byte W15
    .byte N05, Cn4
    .byte W12
    .byte N08, Cn4
    .byte N05, Dn4
    .byte W04
    .byte W09
    .byte N05, Gn2
    .byte W04
    .byte W15
    .byte N05, Dn4
    .byte W12
    .byte N08, Cn4
    .byte N05, Dn4
    .byte W04
    .byte W09
    .byte N15, Fn4
    .byte W08
    .byte N09, Fn4
    .byte W08
    .byte N08, Cn4
    .byte W08
    .byte GOTO
    .word mus_tcg_fort3_1_mainloop1

mus_tcg_fort3_2:
	.byte KEYSH, mus_tcg_fort3_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
    .byte W15
mus_tcg_fort3_2_mainloop1:
    .byte W16
    .byte W15
    .byte N05, Cn4
    .byte N05, Cs4
    .byte N15, Dn4
    .byte N96, Cn4
    .byte TIE, Cn4
    .byte W66
    .byte W01
    .byte N30, Cn4
    .byte TIE, Cn4
    .byte W01
    .byte W16
    .byte W15
    .byte N05, As3
    .byte N20, Cn4
    .byte N96, As3
    .byte TIE, As3
    .byte W66
    .byte W01
    .byte N30, As3
    .byte TIE, As3
    .byte W01
    .byte W16
    .byte W15
    .byte N05, Cn4
    .byte N05, Cs4
    .byte N15, Dn4
    .byte N96, Cn4
    .byte TIE, Cn4
    .byte W66
    .byte W01
    .byte N30, Cn4
    .byte TIE, Cn4
    .byte W01
    .byte W16
    .byte W15
    .byte N05, As3
    .byte N20, Cn4
    .byte N96, As3
    .byte TIE, As3
    .byte W36
    .byte N09, As3
    .byte N05, Cn4
    .byte N04, Cs4
    .byte N08, Cn4
    .byte N08, As3
    .byte N09, Cn4
    .byte N08, As3
    .byte N08, Gn3
    .byte N08, Fn3
    .byte N10, Gn4
    .byte N09, Gs4
    .byte N15, An4
    .byte N16, Cn5
    .byte N96, Fn4
    .byte TIE, Fn4
    .byte W42
    .byte W01
    .byte N30, Fn4
    .byte TIE, Fn4
    .byte W01
    .byte N09, En4
    .byte N08, Fn4
    .byte N08, En4
    .byte N08, Cn4
    .byte N30, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte N16, Dn4
    .byte N18, Fn4
    .byte N19, Fs4
    .byte N96, Gn4
    .byte TIE, Gn4
    .byte W42
    .byte W01
    .byte N30, Gn4
    .byte TIE, Gn4
    .byte W01
    .byte N10, Gn4
    .byte N09, Gs4
    .byte N15, An4
    .byte N16, Cn5
    .byte N96, Fn4
    .byte TIE, Fn4
    .byte W42
    .byte W01
    .byte N30, Fn4
    .byte TIE, Fn4
    .byte W01
    .byte N09, En4
    .byte N08, Fn4
    .byte N08, En4
    .byte N08, Cn4
    .byte N30, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte N16, Dn4
    .byte N18, Fn3
    .byte N19, Fs3
    .byte N96, Gn3
    .byte TIE, Gn3
    .byte W12
    .byte N30, Gn3
    .byte TIE, Gn3
    .byte W01
    .byte N09, Gn3
    .byte N08, An3
    .byte N08, As3
    .byte N08, Cn4
    .byte N10, Cn4
    .byte N09, Cs4
    .byte N15, Dn4
    .byte N16, Cn4
    .byte N96, Fn4
    .byte TIE, Fn4
    .byte W42
    .byte W01
    .byte N16, Fn4
    .byte N15, Ds4
    .byte N16, Dn4
    .byte N08, Cn4
    .byte N08, Cn4
    .byte N10, Cn4
    .byte N09, Cs4
    .byte N15, Dn4
    .byte N16, Dn4
    .byte N96, Gn3
    .byte TIE, Gn3
    .byte W42
    .byte W01
    .byte N30, Gn3
    .byte TIE, Gn3
    .byte W01
    .byte N09, Gn3
    .byte N08, An3
    .byte N08, As3
    .byte N08, Cn4
    .byte N10, Cn4
    .byte N09, Cs4
    .byte N15, Dn4
    .byte N16, Cn4
    .byte N96, Fn4
    .byte TIE, Fn4
    .byte W42
    .byte W01
    .byte N16, Fn4
    .byte N15, Ds4
    .byte N16, Dn4
    .byte N08, Cn4
    .byte N08, Cn4
    .byte N19, Cn4
    .byte N18, Cs4
    .byte N96, Dn4
    .byte TIE, Dn4
    .byte W90
    .byte N30, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte N16, Gn2
    .byte W08
    .byte N05, Gn2
    .byte W12
    .byte N05, Gn2
    .byte W04
    .byte N08, Fn3
    .byte N05, Gn3
    .byte N04, Fn3
    .byte N03, Gn2
    .byte N07, Gn3
    .byte N05, Fn4
    .byte W04
    .byte N05, Fn4
    .byte W04
    .byte W05
    .byte W04
    .byte N05, Fn4
    .byte N12, Fn4
    .byte N08, Fn4
    .byte N05, Gn4
    .byte N04, Fn4
    .byte N05, Gn2
    .byte N05, Gn4
    .byte N05, Gn3
    .byte N11, Gn3
    .byte N05, Gn2
    .byte N04, Gn3
    .byte N05, Gn4
    .byte N05, Gn4
    .byte N05, Gn2
    .byte N04, Gn4
    .byte N08, Fn4
    .byte N05, Gn4
    .byte N04, Fn4
    .byte N05, Gn2
    .byte N05, Gn4
    .byte N05, Gn4
    .byte W04
    .byte W05
    .byte W04
    .byte N05, Gn4
    .byte W04
    .byte N10, Bn4
    .byte N08, Cn5
    .byte N15, As4
    .byte N16, Gn2
    .byte W08
    .byte N05, Gn2
    .byte W04
    .byte W09
    .byte N05, Gn2
    .byte W04
    .byte N08, Fn3
    .byte N05, Gn3
    .byte N04, Fn3
    .byte N03, Gn2
    .byte N07, Gn3
    .byte N05, Fn4
    .byte W04
    .byte N05, Fn4
    .byte W11
    .byte N05, Fn4
    .byte W05
    .byte N05, Fn4
    .byte W04
    .byte N08, Fn4
    .byte N05, Gn4
    .byte N04, Fn4
    .byte N05, Gn2
    .byte N05, Gn4
    .byte N05, Gn3
    .byte W04
    .byte N02, Gn2
    .byte W03
    .byte N05, Gn3
    .byte N05, Gn2
    .byte W04
    .byte N05, Gn4
    .byte W05
    .byte N05, Gn2
    .byte N04, Gn4
    .byte N08, Fn4
    .byte N05, Gn4
    .byte N04, Fn4
    .byte N05, Gn2
    .byte N05, Gn4
    .byte N05, Cn4
    .byte N04, Cs4
    .byte N08, Cn4
    .byte N08, As3
    .byte N09, Cn4
    .byte N08, As3
    .byte N08, Gn3
    .byte N08, Fn3
    .byte N16, Gn2
    .byte W08
    .byte N05, Gn2
    .byte W12
    .byte N05, Gn2
    .byte W04
    .byte N08, Fn3
    .byte N05, Gn3
    .byte N04, Fn3
    .byte N03, Gn2
    .byte N07, Gn3
    .byte N05, Fn4
    .byte W04
    .byte N05, Fn4
    .byte W04
    .byte W05
    .byte W04
    .byte N05, Fn4
    .byte N12, Fn4
    .byte N08, Fn4
    .byte N05, Gn4
    .byte N04, Fn4
    .byte N05, Gn2
    .byte N05, Gn4
    .byte N05, Gn3
    .byte N11, Gn3
    .byte N05, Gn2
    .byte N04, Gn3
    .byte N05, Gn4
    .byte N05, Gn4
    .byte N05, Gn2
    .byte N04, Gn4
    .byte N08, Fn4
    .byte N05, Gn4
    .byte N04, Fn4
    .byte N05, Gn2
    .byte N05, Gn4
    .byte N05, Gn4
    .byte W04
    .byte W05
    .byte W04
    .byte N05, Gn4
    .byte W04
    .byte N10, Bn4
    .byte N08, Cn5
    .byte N15, As4
    .byte N16, Gn2
    .byte W08
    .byte N05, Gn2
    .byte W04
    .byte W09
    .byte N05, Gn2
    .byte W04
    .byte N08, Fn3
    .byte N05, Gn3
    .byte N04, Fn3
    .byte N03, Gn2
    .byte N07, Gn3
    .byte N05, Fn4
    .byte W04
    .byte N05, Fn4
    .byte W11
    .byte N05, Fn4
    .byte W05
    .byte N05, Fn4
    .byte W04
    .byte N08, Fn4
    .byte N05, Gn4
    .byte N04, Fn4
    .byte N05, Gn2
    .byte N05, Gn4
    .byte N05, Gn3
    .byte W04
    .byte N02, Gn2
    .byte W03
    .byte N05, Gn3
    .byte N05, Gn2
    .byte W04
    .byte N05, Gn4
    .byte W05
    .byte N05, Gn2
    .byte N04, Gn4
    .byte N08, Fn4
    .byte N05, Gn4
    .byte N04, Fn4
    .byte N05, Gn2
    .byte N05, Gn4
    .byte N05, Cn4
    .byte N04, Cs4
    .byte N08, Cn4
    .byte N08, As3
    .byte N09, Cn4
    .byte N08, As3
    .byte N08, Gn3
    .byte N08, Fn3
    .byte GOTO
    .word mus_tcg_fort3_2_mainloop1

mus_tcg_fort3_3:
	.byte KEYSH, mus_tcg_fort3_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte VOICE, 9
    .byte VOL, 16
    .byte N08, Fn3
    .byte N08, Fs3
mus_tcg_fort3_3_mainloop1:
    .byte N16, Gn3
    .byte N15, Dn4
    .byte VOL, 32
    .byte N05, Fn4
    .byte N05, Fs4
    .byte N15, Gn4
    .byte N96, Fn4
    .byte TIE, Fn4
    .byte W66
    .byte W01
    .byte VOL, 48
    .byte N16, Fn4
    .byte VOL, 16
    .byte N08, Fn3
    .byte N08, Fs3
    .byte N16, Gn3
    .byte N15, Dn4
    .byte VOL, 32
    .byte N05, Ds4
    .byte N05, En4
    .byte N15, Fn4
    .byte N96, Ds4
    .byte TIE, Ds4
    .byte W66
    .byte W01
    .byte VOL, 48
    .byte N16, Ds4
    .byte VOL, 16
    .byte N08, Fn3
    .byte N08, Fs3
    .byte N16, Gn3
    .byte N15, Dn4
    .byte VOL, 32
    .byte N05, Fn4
    .byte N05, Fs4
    .byte N15, Gn4
    .byte N96, Fn4
    .byte TIE, Fn4
    .byte W66
    .byte W01
    .byte VOL, 48
    .byte N16, Fn4
    .byte VOL, 16
    .byte N08, Fn3
    .byte N08, Fs3
    .byte N16, Gn3
    .byte N15, Dn4
    .byte VOL, 32
    .byte N05, Ds4
    .byte N05, En4
    .byte N15, Fn4
    .byte N96, Ds4
    .byte TIE, Ds4
    .byte W21
    .byte VOL, 16
    .byte N08, Fn3
    .byte N16, Gn3
    .byte N08, Cs4
    .byte N08, Cn4
    .byte N08, As3
    .byte N09, Cn4
    .byte N08, As3
    .byte N08, Fn3
    .byte N08, Fs3
    .byte N16, Gn3
    .byte N08, Dn4
    .byte W08
    .byte VOL, 16
    .byte N05, Fn4
    .byte N05, Fs4
    .byte N08, Gn4
    .byte N15, Fn4
    .byte VOL, 16
    .byte N02, Gn3
    .byte W08
    .byte VOL, 16
    .byte N05, Fn4
    .byte W04
    .byte VOL, 16
    .byte N15, Dn3
    .byte N16, Fn3
    .byte N08, Gn3
    .byte W08
    .byte N02, Dn4
    .byte W08
    .byte N02, Gn3
    .byte W07
    .byte N04, Gn3
    .byte W12
    .byte VOL, 16
    .byte N30, Cn5
    .byte TIE, Cn5
    .byte W01
    .byte VOL, 16
    .byte N05, Gn3
    .byte W05
    .byte VOL, 16
    .byte N08, Fn4
    .byte VOL, 16
    .byte N15, Dn3
    .byte N16, Fn3
    .byte N08, Fs3
    .byte W08
    .byte N16, Gn3
    .byte N08, Dn4
    .byte W08
    .byte VOL, 16
    .byte N05, Fn4
    .byte N05, Fs4
    .byte N08, Gn4
    .byte N15, Fn4
    .byte VOL, 16
    .byte N02, Gn3
    .byte W08
    .byte VOL, 16
    .byte N05, An4
    .byte W04
    .byte VOL, 16
    .byte N15, Dn3
    .byte N16, Fn3
    .byte N08, Gn3
    .byte W08
    .byte N02, Dn4
    .byte W08
    .byte N02, Gn3
    .byte W07
    .byte N04, Gn3
    .byte W12
    .byte VOL, 16
    .byte N30, An4
    .byte TIE, An4
    .byte W01
    .byte VOL, 16
    .byte N05, Gn3
    .byte W05
    .byte VOL, 16
    .byte N08, Fn4
    .byte VOL, 16
    .byte N08, Dn4
    .byte N05, Dn3
    .byte W04
    .byte N16, Fn3
    .byte N04, Gn3
    .byte W12
    .byte N16, Gn3
    .byte N08, Dn4
    .byte W08
    .byte VOL, 16
    .byte N05, Fn4
    .byte N05, Fs4
    .byte N08, Gn4
    .byte N15, Fn4
    .byte VOL, 16
    .byte N02, Gn3
    .byte W08
    .byte VOL, 16
    .byte N05, Fn4
    .byte W04
    .byte VOL, 16
    .byte N15, Dn3
    .byte N16, Fn3
    .byte N08, Gn3
    .byte W08
    .byte N02, Dn4
    .byte W08
    .byte N02, Gn3
    .byte W07
    .byte N04, Gn3
    .byte W12
    .byte VOL, 16
    .byte N30, Cn5
    .byte TIE, Cn5
    .byte W01
    .byte VOL, 16
    .byte N05, Gn3
    .byte W05
    .byte VOL, 16
    .byte N08, Fn4
    .byte VOL, 16
    .byte N15, Dn3
    .byte N16, Fn3
    .byte N08, Fs3
    .byte W08
    .byte N16, Gn3
    .byte N08, Dn4
    .byte W08
    .byte VOL, 16
    .byte N05, Fn4
    .byte N05, Fs4
    .byte N08, Gn4
    .byte N15, Fn4
    .byte VOL, 16
    .byte N02, Gn3
    .byte W08
    .byte VOL, 16
    .byte N05, An4
    .byte W04
    .byte VOL, 16
    .byte N15, Dn3
    .byte N16, Fn3
    .byte N08, Gn3
    .byte W08
    .byte N02, Dn4
    .byte W08
    .byte N02, Gn3
    .byte W07
    .byte N04, Gn3
    .byte W12
    .byte VOL, 16
    .byte N30, An4
    .byte TIE, An4
    .byte W01
    .byte VOL, 16
    .byte N05, Gn3
    .byte W05
    .byte VOL, 16
    .byte N08, Fn4
    .byte VOL, 16
    .byte N08, Dn4
    .byte N05, Dn3
    .byte W04
    .byte N16, Fn3
    .byte N04, Gn3
    .byte W12
    .byte N16, Gs3
    .byte N08, Ds4
    .byte W08
    .byte VOL, 16
    .byte N05, Fs4
    .byte N05, Gn4
    .byte N08, Gs4
    .byte VOL, 16
    .byte N15, Cn5
    .byte N02, Gs3
    .byte W08
    .byte VOL, 16
    .byte N05, Ds5
    .byte W04
    .byte VOL, 16
    .byte N15, Ds3
    .byte N16, As3
    .byte N08, Gs3
    .byte W08
    .byte N02, Gs3
    .byte W08
    .byte N02, Ds3
    .byte W07
    .byte N04, Ds4
    .byte W12
    .byte VOL, 16
    .byte N30, Gn5
    .byte TIE, Gn5
    .byte W01
    .byte VOL, 16
    .byte N05, Gs3
    .byte W05
    .byte VOL, 16
    .byte N08, Dn5
    .byte VOL, 16
    .byte N15, Ds4
    .byte N16, As3
    .byte N08, Fn3
    .byte W08
    .byte N16, Gn3
    .byte N08, Dn4
    .byte W08
    .byte VOL, 16
    .byte N05, Fn4
    .byte N05, Fs4
    .byte N08, Gn4
    .byte N15, Fn4
    .byte VOL, 16
    .byte N02, Gn3
    .byte W08
    .byte VOL, 16
    .byte N05, An4
    .byte W04
    .byte VOL, 16
    .byte N15, Dn3
    .byte N16, Fn3
    .byte N08, Gn3
    .byte W08
    .byte N02, Dn4
    .byte W08
    .byte N02, Gn3
    .byte W07
    .byte N04, Gn3
    .byte W12
    .byte VOL, 16
    .byte N30, An4
    .byte TIE, An4
    .byte W01
    .byte VOL, 16
    .byte N05, Gn3
    .byte W05
    .byte VOL, 16
    .byte N08, Fn4
    .byte VOL, 16
    .byte N08, Dn4
    .byte N05, Dn3
    .byte W04
    .byte N16, Fn3
    .byte N04, Gn3
    .byte W12
    .byte N16, Gs3
    .byte N08, Ds4
    .byte W08
    .byte VOL, 16
    .byte N05, Fs4
    .byte N05, Gn4
    .byte N08, Gs4
    .byte VOL, 16
    .byte N15, Cn5
    .byte N02, Gs3
    .byte W08
    .byte VOL, 16
    .byte N05, Ds5
    .byte W04
    .byte VOL, 16
    .byte N15, Ds3
    .byte N16, As3
    .byte N08, Gs3
    .byte W08
    .byte N02, Gs3
    .byte W08
    .byte N02, Ds3
    .byte W07
    .byte N04, Ds4
    .byte W12
    .byte VOL, 16
    .byte N30, Gn5
    .byte TIE, Gn5
    .byte W01
    .byte VOL, 16
    .byte N05, Gs3
    .byte W05
    .byte VOL, 16
    .byte N08, Dn5
    .byte VOL, 16
    .byte N15, Ds4
    .byte N16, As3
    .byte N08, Fn3
    .byte W08
    .byte N16, An3
    .byte N08, En4
    .byte W08
    .byte VOL, 16
    .byte N05, As4
    .byte N05, Bn4
    .byte N08, Cn5
    .byte N15, Gn4
    .byte VOL, 16
    .byte N02, An3
    .byte W08
    .byte VOL, 16
    .byte N05, Dn4
    .byte W04
    .byte VOL, 16
    .byte N08, En3
    .byte W08
    .byte N16, An3
    .byte N08, Gn3
    .byte N05, Cs3
    .byte W04
    .byte N09, Dn3
    .byte VOL, 16
    .byte N05, Cn5
    .byte W04
    .byte VOL, 16
    .byte N05, Dn4
    .byte W04
    .byte N05, Cn3
    .byte W04
    .byte VOL, 16
    .byte N16, Cn5
    .byte VOL, 16
    .byte N02, Dn3
    .byte W07
    .byte VOL, 16
    .byte N05, Cn5
    .byte W04
    .byte VOL, 16
    .byte N05, Dn3
    .byte W05
    .byte VOL, 16
    .byte N05, Fn5
    .byte W04
    .byte VOL, 16
    .byte N05, Cn4
    .byte W04
    .byte N05, Cs4
    .byte W04
    .byte N10, En5
    .byte N08, Fn5
    .byte VOL, 16
    .byte N15, Dn3
    .byte N16, Gn2
    .byte W08
    .byte N05, Gn2
    .byte W04
    .byte N09, Gn3
    .byte N05, Gn2
    .byte W04
    .byte N08, Fn3
    .byte N08, Gn3
    .byte N03, Gn2
    .byte W07
    .byte N08, As4
    .byte N08, Dn4
    .byte N05, Dn3
    .byte W04
    .byte N05, Fn3
    .byte W05
    .byte N05, Fs3
    .byte W04
    .byte N04, Gn3
    .byte W12
    .byte N04, Gn2
    .byte W13
    .byte N08, Gn3
    .byte N04, Gn2
    .byte W13
    .byte N05, Gn2
    .byte W04
    .byte N08, Fn3
    .byte N08, Gn3
    .byte N04, Gn2
    .byte W13
    .byte N08, Dn4
    .byte N05, Dn3
    .byte W04
    .byte N09, Fn4
    .byte N08, Fs4
    .byte N15, Gn4
    .byte N16, Gn2
    .byte W08
    .byte N05, Gn2
    .byte W04
    .byte N09, Gn3
    .byte N05, Gn2
    .byte W04
    .byte N08, Fn3
    .byte N08, Gn3
    .byte N03, Gn2
    .byte W07
    .byte N08, As4
    .byte N08, Dn4
    .byte N05, Dn3
    .byte W04
    .byte N05, Fn3
    .byte W05
    .byte N05, Fs3
    .byte W04
    .byte N04, Gn3
    .byte W12
    .byte N04, Gn2
    .byte W17
    .byte W04
    .byte N05, Gn2
    .byte W04
    .byte W09
    .byte N05, Gn2
    .byte W04
    .byte N08, Fn3
    .byte N08, Gn3
    .byte N04, Gn2
    .byte W13
    .byte N08, Dn4
    .byte N05, Dn3
    .byte W04
    .byte N09, Fn4
    .byte N08, Fs4
    .byte N15, Gn4
    .byte N16, Gn2
    .byte W08
    .byte N05, Gn2
    .byte W04
    .byte N09, Gn3
    .byte N05, Gn2
    .byte W04
    .byte N08, Fn3
    .byte N08, Gn3
    .byte N03, Gn2
    .byte W07
    .byte N08, As4
    .byte N08, Dn4
    .byte N05, Dn3
    .byte W04
    .byte N05, Fn3
    .byte W05
    .byte N05, Fs3
    .byte W04
    .byte N04, Gn3
    .byte W12
    .byte N04, Gn2
    .byte W13
    .byte N08, Gn3
    .byte N04, Gn2
    .byte W13
    .byte N05, Gn2
    .byte W04
    .byte N08, Fn3
    .byte N08, Gn3
    .byte N04, Gn2
    .byte W13
    .byte N08, Dn4
    .byte N05, Dn3
    .byte W04
    .byte N09, Fn4
    .byte N08, Fs4
    .byte N15, Gn4
    .byte N16, Gn2
    .byte W08
    .byte N05, Gn2
    .byte W04
    .byte N09, Gn3
    .byte N05, Gn2
    .byte W04
    .byte N08, Fn3
    .byte N08, Gn3
    .byte N03, Gn2
    .byte W07
    .byte N08, As4
    .byte N08, Dn4
    .byte N05, Dn3
    .byte W04
    .byte N05, Fn3
    .byte W05
    .byte N05, Fs3
    .byte W04
    .byte N04, Gn3
    .byte W12
    .byte N04, Gn2
    .byte W13
    .byte N08, Gn3
    .byte N04, Gn2
    .byte W13
    .byte N05, Gn2
    .byte W04
    .byte N08, Fn3
    .byte N08, Gn3
    .byte N05, Gn2
    .byte W05
    .byte N08, Cn3
    .byte N08, Cs3
    .byte N08, Dn3
    .byte N09, Fn3
    .byte N08, Dn3
    .byte N08, Fn3
    .byte N08, Fs3
    .byte GOTO
    .word mus_tcg_fort3_3_mainloop1

mus_tcg_fort3_4:
	.byte KEYSH, mus_tcg_fort3_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
    .byte W15
mus_tcg_fort3_4_mainloop1:
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N16, Fn2
    .byte N15, Gn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N16, Gn2
    .byte N08, Fn2
    .byte N05, Fn2
    .byte N04, Fn2
    .byte N09, Cn2
    .byte N08, Dn2
    .byte N15, Gn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N05, Fn2
    .byte N06, Fn2
    .byte N06, Fn2
    .byte N16, En2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N16, Fn2
    .byte N15, Gn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N16, Gn2
    .byte N08, Fn2
    .byte N05, Fn2
    .byte N04, Fn2
    .byte N09, Cn2
    .byte N08, Dn2
    .byte N15, Gn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N05, Fn2
    .byte N06, Fn2
    .byte N06, Fn2
    .byte N16, En2
    .byte N15, Fn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N16, Fn2
    .byte N15, Gn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N16, Gn2
    .byte N08, Fn2
    .byte N05, Fn2
    .byte N04, Fn2
    .byte N09, Cn2
    .byte N08, Dn2
    .byte N15, Gn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N05, Fn2
    .byte N06, Fn2
    .byte N06, Fn2
    .byte N16, En2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N16, Fn2
    .byte N15, Gn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N16, Gn2
    .byte N08, Fn2
    .byte N05, Fn2
    .byte N04, Fn2
    .byte N09, Cn2
    .byte N08, Dn2
    .byte N15, Gn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N05, En2
    .byte N04, En2
    .byte N09, En2
    .byte N15, En2
    .byte N08, En2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N16, Fn2
    .byte N15, Gn2
    .byte N16, Fn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N16, Fn2
    .byte N15, Fn2
    .byte N09, Cn2
    .byte N08, Dn2
    .byte N15, Gn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N05, Fn2
    .byte N06, Fn2
    .byte N06, Fn2
    .byte N16, En2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N16, Fn2
    .byte N15, Gn2
    .byte N16, Fn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N16, Fn2
    .byte N15, Fn2
    .byte N09, Cn2
    .byte N08, Dn2
    .byte N15, Gn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N05, Fn2
    .byte N06, Fn2
    .byte N06, Fn2
    .byte N16, En2
    .byte N05, Fn2
    .byte N06, Fn2
    .byte N06, Fn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N16, Fn2
    .byte N15, Gn2
    .byte N16, Fn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N16, Fn2
    .byte N15, Fn2
    .byte N09, Cn2
    .byte N08, Dn2
    .byte N15, Gn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N05, Fn2
    .byte N06, Fn2
    .byte N06, Fn2
    .byte N16, En2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N16, Fn2
    .byte N15, Gn2
    .byte N16, Fn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N16, Fn2
    .byte N15, Fn2
    .byte N09, Cn2
    .byte N08, Dn2
    .byte N15, Gn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N05, Fn2
    .byte N06, Fn2
    .byte N06, Fn2
    .byte N16, Fn2
    .byte N15, En2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N16, Fn2
    .byte N15, Gn2
    .byte N16, Fn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N16, Fn2
    .byte N15, Fn2
    .byte N09, Cn2
    .byte N08, Dn2
    .byte N15, Gn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N05, Fn2
    .byte N06, Fn2
    .byte N06, Fn2
    .byte N16, En2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N16, Fn2
    .byte N15, Gn2
    .byte N16, Fn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N16, Fn2
    .byte N15, Fn2
    .byte N09, Cn2
    .byte N08, Dn2
    .byte N15, Gn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N05, Fn2
    .byte N06, Fn2
    .byte N06, Fn2
    .byte N16, En2
    .byte N05, Fn2
    .byte N06, Fn2
    .byte N06, Fn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N16, Fn2
    .byte N15, Gn2
    .byte N16, Fn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N16, Fn2
    .byte N15, Fn2
    .byte N09, Cn2
    .byte N08, Dn2
    .byte N15, Gn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N05, Fn2
    .byte N06, Fn2
    .byte N06, Fn2
    .byte N16, En2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N16, Fn2
    .byte N15, Gn2
    .byte N16, Fn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N16, Fn2
    .byte N15, Fn2
    .byte N09, Cn2
    .byte N08, Dn2
    .byte N15, Gn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N05, Fn2
    .byte N06, Fn2
    .byte N06, Fn2
    .byte N09, En2
    .byte N15, En2
    .byte N08, En2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N16, Fn2
    .byte N15, Dn2
    .byte N16, Fn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N16, Fn2
    .byte N15, Fn2
    .byte N09, Cn2
    .byte N08, Dn2
    .byte N15, Gn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N05, Fn2
    .byte N06, Fn2
    .byte N06, Fn2
    .byte N16, En2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N16, Fn2
    .byte N15, Dn2
    .byte N16, Fn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N16, Fn2
    .byte N15, Fn2
    .byte N09, Cn2
    .byte N08, Dn2
    .byte N15, Gn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N08, Dn2
    .byte N08, Fn2
    .byte N09, Cn2
    .byte N05, Fn2
    .byte N06, Fn2
    .byte N06, Fn2
    .byte N16, En2
    .byte N15, En2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N16, Fn2
    .byte N15, Dn2
    .byte N16, Fn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N16, Fn2
    .byte N15, Fn2
    .byte N09, Cn2
    .byte N08, Dn2
    .byte N15, Gn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N05, Fn2
    .byte N06, Fn2
    .byte N06, Fn2
    .byte N16, En2
    .byte N15, Gn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N16, Fn2
    .byte N15, Dn2
    .byte N16, Fn2
    .byte N08, Cn2
    .byte N08, Fn2
    .byte N16, Fn2
    .byte N15, Fn2
    .byte N09, Cn2
    .byte N08, Dn2
    .byte N15, Gn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N08, En2
    .byte N09, Fn2
    .byte N05, Dn2
    .byte N04, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N09, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte GOTO
    .word mus_tcg_fort3_4_mainloop1

@******************************************************@
	.align 2

mus_tcg_fort3:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_fort3_pri	@ Priority
	.byte mus_tcg_fort3_rev	@ Reverb

	.word mus_tcg_fort3_grp

	.word mus_tcg_fort3_1
	.word mus_tcg_fort3_2
	.word mus_tcg_fort3_3
	.word mus_tcg_fort3_4

	.end
