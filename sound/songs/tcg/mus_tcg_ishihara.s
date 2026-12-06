	.include "MPlayDef.s"

	.equ mus_tcg_ishihara_grp, voicegroup_tcg_gbc
	.equ mus_tcg_ishihara_pri, 0
	.equ mus_tcg_ishihara_rev, reverb_set+50
	.equ mus_tcg_ishihara_mvl, 80
	.equ mus_tcg_ishihara_key, 0
	.equ mus_tcg_ishihara_tbs, 1

	.section .rodata
	.global mus_tcg_ishihara
	.align 2

mus_tcg_ishihara_1:
	.byte KEYSH, mus_tcg_ishihara_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
    .byte W14
    .byte W15
    .byte W14
mus_tcg_ishihara_1_mainloop1:
    .byte W15
    .byte W14
    .byte W15
    .byte W14
    .byte W15
    .byte W14
    .byte W15
    .byte W14
    .byte W15
    .byte W14
    .byte W15
    .byte W14
    .byte W15
    .byte W14
    .byte W15
    .byte W14
    .byte W15
    .byte W14
    .byte W15
    .byte W14
    .byte W15
    .byte W14
    .byte W15
    .byte W14
    .byte W15
    .byte N14, En5
    .byte N06, Fn5
    .byte W03
    .byte N08, Fn5
    .byte N14, Gs4
    .byte N06, An4
    .byte W03
    .byte N08, An4
    .byte N14, En4
    .byte N06, Fn4
    .byte W03
    .byte N08, Fn4
    .byte N14, As3
    .byte N06, An3
    .byte W03
    .byte N06, An3
    .byte W03
    .byte N06, Cn3
    .byte W09
    .byte N06, Fn3
    .byte W10
    .byte N06, Fn3
    .byte W09
    .byte N06, As2
    .byte W10
    .byte N06, As2
    .byte W09
    .byte N06, En3
    .byte W10
    .byte N06, Ds3
    .byte W09
    .byte N06, Cn3
    .byte W10
    .byte N06, Cn3
    .byte W09
    .byte N06, Fn3
    .byte W10
    .byte N06, Fn3
    .byte W09
    .byte N06, As2
    .byte W10
    .byte N06, As2
    .byte W09
    .byte N28, Ds3
    .byte TIE, Ds3
    .byte W01
    .byte N06, Cn3
    .byte W10
    .byte N06, Cn3
    .byte W09
    .byte N06, Fn3
    .byte W10
    .byte N06, Fn3
    .byte W09
    .byte N06, As2
    .byte W10
    .byte N06, As2
    .byte W09
    .byte N06, Ds3
    .byte W10
    .byte N06, Ds3
    .byte W09
    .byte N06, Cn3
    .byte W03
    .byte N06, Cn3
    .byte W03
    .byte W14
    .byte W15
    .byte W14
    .byte W15
    .byte W14
    .byte W15
    .byte W14
    .byte N06, An3
    .byte W03
    .byte N06, An3
    .byte W03
    .byte N06, An3
    .byte W03
    .byte N06, An3
    .byte W02
    .byte N06, Cn4
    .byte W03
    .byte N06, Cn4
    .byte W03
    .byte N06, Cn4
    .byte W03
    .byte N06, Cn4
    .byte W02
    .byte N06, Gn3
    .byte W03
    .byte N06, Gn3
    .byte W03
    .byte N06, Gn3
    .byte W03
    .byte N06, Gn3
    .byte W02
    .byte N06, As3
    .byte W03
    .byte N06, As3
    .byte W03
    .byte N06, As3
    .byte W03
    .byte N06, As3
    .byte W02
    .byte N06, An3
    .byte W03
    .byte N06, An3
    .byte W03
    .byte N06, An3
    .byte W03
    .byte N06, An3
    .byte W02
    .byte N06, Cn4
    .byte W03
    .byte N06, Cn4
    .byte W03
    .byte N06, Cn4
    .byte W03
    .byte N06, Cn4
    .byte W02
    .byte N06, Gn3
    .byte W03
    .byte N06, Gn3
    .byte W03
    .byte N06, Gn3
    .byte W03
    .byte N06, Gn3
    .byte W02
    .byte N21, As3
    .byte N09, As3
    .byte N06, An3
    .byte W03
    .byte N06, An3
    .byte W03
    .byte N06, An3
    .byte W03
    .byte N06, An3
    .byte W02
    .byte N06, Cn4
    .byte W03
    .byte N06, Cn4
    .byte W03
    .byte N06, Cn4
    .byte W03
    .byte N06, Cn4
    .byte W02
    .byte N06, Gn3
    .byte W03
    .byte N06, Gn3
    .byte W03
    .byte N06, Gn3
    .byte W03
    .byte N06, Gn3
    .byte W02
    .byte N06, As3
    .byte W03
    .byte N06, As3
    .byte W03
    .byte N06, As3
    .byte W03
    .byte N06, As3
    .byte W02
    .byte W15
    .byte W14
    .byte W15
    .byte N28, Gn3
    .byte TIE, Gn3
    .byte W01
    .byte N06, As3
    .byte W03
    .byte N06, As3
    .byte W02
    .byte N06, Gn3
    .byte W03
    .byte N06, Gn3
    .byte W03
    .byte N06, As3
    .byte W03
    .byte N06, As3
    .byte W02
    .byte N05, En5
    .byte N04, Fn5
    .byte W08
    .byte N06, An3
    .byte W03
    .byte N06, An3
    .byte W02
    .byte N08, An5
    .byte W17
    .byte W05
    .byte N15, Ds5
    .byte N08, Fn5
    .byte W07
    .byte N06, Gn3
    .byte W03
    .byte N06, Gn3
    .byte W03
    .byte N08, Fn5
    .byte W07
    .byte N06, An3
    .byte W03
    .byte N06, An3
    .byte W03
    .byte N08, Cn5
    .byte W07
    .byte N06, Cn4
    .byte W03
    .byte N06, Cn4
    .byte W03
    .byte N04, Dn5
    .byte N24, Ds5
    .byte TIE, Ds5
    .byte W02
    .byte N08, Dn5
    .byte W07
    .byte N06, Gn3
    .byte W03
    .byte N06, Gn3
    .byte W03
    .byte N08, Dn5
    .byte W07
    .byte N08, Cn5
    .byte W08
    .byte N06, An3
    .byte W03
    .byte N06, An3
    .byte W02
    .byte N08, Fn4
    .byte W08
    .byte W08
    .byte W07
    .byte N15, Gn4
    .byte N08, An4
    .byte W07
    .byte N06, Gn3
    .byte W03
    .byte W06
    .byte W03
    .byte N08, Cn5
    .byte W07
    .byte W15
    .byte W14
    .byte W15
    .byte N06, Fn3
    .byte W03
    .byte N22, Fn3
    .byte N06, Gn3
    .byte W03
    .byte N06, Gn3
    .byte W02
    .byte N05, Cn3
    .byte N04, Dn3
    .byte N05, En3
    .byte N04, Fn3
    .byte N05, Gn3
    .byte N04, An3
    .byte N04, As3
    .byte N04, Cn4
    .byte W15
    .byte N06, Fn3
    .byte W03
    .byte N06, Fn3
    .byte W02
    .byte N06, Dn4
    .byte W03
    .byte N06, Dn4
    .byte W03
    .byte N06, Dn4
    .byte W03
    .byte N06, Dn4
    .byte W02
    .byte W10
    .byte W06
    .byte N06, Fn3
    .byte W03
    .byte N06, Fn3
    .byte W02
    .byte N06, Dn4
    .byte W03
    .byte N06, Dn4
    .byte W03
    .byte N06, Fn3
    .byte W03
    .byte N06, Fn3
    .byte W02
    .byte W15
    .byte N06, Fn3
    .byte W03
    .byte N06, Fn3
    .byte W02
    .byte N06, Cn4
    .byte W03
    .byte N06, Cn4
    .byte W03
    .byte N06, Cn4
    .byte W03
    .byte N06, Cn4
    .byte W02
    .byte W10
    .byte W06
    .byte N06, Fn3
    .byte W03
    .byte N06, Fn3
    .byte W02
    .byte N06, En4
    .byte W03
    .byte N06, En4
    .byte W03
    .byte N06, Fn3
    .byte W03
    .byte N06, Fn3
    .byte W02
    .byte W15
    .byte N06, Fn3
    .byte W03
    .byte N06, Fn3
    .byte W02
    .byte N06, Dn4
    .byte W03
    .byte N06, Dn4
    .byte W03
    .byte N06, Dn4
    .byte W03
    .byte N06, Dn4
    .byte W02
    .byte W10
    .byte W06
    .byte N06, Gn3
    .byte W03
    .byte N06, Gn3
    .byte W02
    .byte N06, Dn4
    .byte W03
    .byte N06, Dn4
    .byte W03
    .byte N06, Gn3
    .byte W03
    .byte N06, Gn3
    .byte W02
    .byte W15
    .byte N06, Fn3
    .byte W03
    .byte N06, Fn3
    .byte W02
    .byte N06, Cn4
    .byte W03
    .byte N06, Cn4
    .byte W03
    .byte N06, Cn4
    .byte W03
    .byte N06, Cn4
    .byte W02
    .byte W10
    .byte W06
    .byte N14, An3
    .byte N15, As3
    .byte N06, Cn4
    .byte W03
    .byte N06, Cn4
    .byte W02
    .byte W15
    .byte N06, Fn3
    .byte W03
    .byte N06, Fn3
    .byte W02
    .byte N06, Dn4
    .byte W03
    .byte N06, Dn4
    .byte W03
    .byte N06, Dn4
    .byte W03
    .byte N06, Dn4
    .byte W02
    .byte W10
    .byte W06
    .byte N06, Gn3
    .byte W03
    .byte N06, Gn3
    .byte W02
    .byte N06, En4
    .byte W03
    .byte N06, En4
    .byte W03
    .byte N06, Gn3
    .byte W03
    .byte N06, Gn3
    .byte W02
    .byte W15
    .byte N14, Bn3
    .byte N06, Cs4
    .byte W03
    .byte N06, Cs4
    .byte W03
    .byte N28, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte N06, An3
    .byte W03
    .byte N06, An3
    .byte W02
    .byte N06, Cn4
    .byte W03
    .byte N06, Cn4
    .byte W03
    .byte N14, Dn4
    .byte N15, Dn4
    .byte N08, As3
    .byte N07, As3
    .byte N08, Dn4
    .byte N08, Dn4
    .byte N28, En4
    .byte TIE, En4
    .byte W01
    .byte N08, Cn4
    .byte N07, Cn4
    .byte N08, En4
    .byte N08, En4
    .byte N28, Fn4
    .byte TIE, Fn4
    .byte W01
    .byte N08, Cs4
    .byte N07, Cs4
    .byte N08, Fn4
    .byte N08, Fn4
    .byte N04, Gn4
    .byte N24, Gs4
    .byte TIE, Gs4
    .byte W02
    .byte N05, Gn4
    .byte N05, Gs4
    .byte N06, Gn4
    .byte N05, Fn3
    .byte N04, Gn3
    .byte N05, An3
    .byte N04, As3
    .byte N05, Cn4
    .byte N04, Dn4
    .byte N04, Ds4
    .byte N04, En4
    .byte N06, An3
    .byte W03
    .byte N06, An3
    .byte W03
    .byte N06, An3
    .byte W03
    .byte N06, An3
    .byte W02
    .byte N06, Cn4
    .byte W03
    .byte N06, Cn4
    .byte W03
    .byte N06, Cn4
    .byte W03
    .byte N06, Cn4
    .byte W02
    .byte N06, Gn3
    .byte W03
    .byte N06, Gn3
    .byte W03
    .byte N06, Gn3
    .byte W03
    .byte N06, Gn3
    .byte W02
    .byte N06, As3
    .byte W03
    .byte N06, As3
    .byte W03
    .byte N06, As3
    .byte W03
    .byte N06, As3
    .byte W02
    .byte N06, An3
    .byte W03
    .byte N06, An3
    .byte W03
    .byte N06, An3
    .byte W03
    .byte N06, An3
    .byte W02
    .byte N06, Cn4
    .byte W03
    .byte N06, Cn4
    .byte W03
    .byte N06, Cn4
    .byte W03
    .byte N06, Cn4
    .byte W02
    .byte N06, Gn3
    .byte W03
    .byte N06, Gn3
    .byte W03
    .byte N06, Gn3
    .byte W03
    .byte N06, Gn3
    .byte W02
    .byte N21, As3
    .byte N09, As3
    .byte N06, An3
    .byte W03
    .byte N06, An3
    .byte W03
    .byte N06, An3
    .byte W03
    .byte N06, An3
    .byte W02
    .byte N06, Cn4
    .byte W03
    .byte N06, Cn4
    .byte W03
    .byte N06, Cn4
    .byte W03
    .byte N06, Cn4
    .byte W02
    .byte N06, Gn3
    .byte W03
    .byte N06, Gn3
    .byte W03
    .byte N06, Gn3
    .byte W03
    .byte N06, Gn3
    .byte W02
    .byte N06, As3
    .byte W03
    .byte N06, As3
    .byte W03
    .byte N06, As3
    .byte W03
    .byte N06, As3
    .byte W02
    .byte W15
    .byte W14
    .byte W15
    .byte N28, Gn3
    .byte TIE, Gn3
    .byte W01
    .byte N06, As3
    .byte W03
    .byte N06, As3
    .byte W02
    .byte N06, Gn3
    .byte W03
    .byte N06, Gn3
    .byte W03
    .byte N06, As3
    .byte W03
    .byte N06, As3
    .byte W02
    .byte N05, En5
    .byte N04, Fn5
    .byte W08
    .byte N06, An3
    .byte W03
    .byte N06, An3
    .byte W02
    .byte N08, An5
    .byte W17
    .byte W05
    .byte N15, Ds5
    .byte N08, Fn5
    .byte W07
    .byte N06, Gn3
    .byte W03
    .byte N06, Gn3
    .byte W03
    .byte N08, Fn5
    .byte W07
    .byte N06, An3
    .byte W03
    .byte N06, An3
    .byte W03
    .byte N08, Cn5
    .byte W07
    .byte N06, Cn4
    .byte W03
    .byte N06, Cn4
    .byte W03
    .byte N04, Dn5
    .byte N24, Ds5
    .byte TIE, Ds5
    .byte W02
    .byte N08, Dn5
    .byte W07
    .byte N06, Gn3
    .byte W03
    .byte N06, Gn3
    .byte W03
    .byte N08, Dn5
    .byte W07
    .byte N08, Cn5
    .byte W08
    .byte N06, An3
    .byte W03
    .byte N06, An3
    .byte W02
    .byte N08, Fn4
    .byte W08
    .byte W08
    .byte W07
    .byte N15, Gn4
    .byte N08, An4
    .byte W07
    .byte N06, Gn3
    .byte W03
    .byte W06
    .byte W03
    .byte N08, Cn5
    .byte W07
    .byte W15
    .byte W14
    .byte W15
    .byte N06, Fn3
    .byte W03
    .byte N22, Fn3
    .byte N06, Gn3
    .byte W03
    .byte N06, Gn3
    .byte W02
    .byte N05, Cn3
    .byte N04, Dn3
    .byte N05, En3
    .byte N04, Fn3
    .byte N05, Gn3
    .byte N04, An3
    .byte N04, As3
    .byte N04, Cn4
    .byte W15
    .byte N06, Fn3
    .byte W03
    .byte N06, Fn3
    .byte W02
    .byte N06, Dn4
    .byte W03
    .byte N06, Dn4
    .byte W03
    .byte N06, Dn4
    .byte W03
    .byte N06, Dn4
    .byte W02
    .byte W10
    .byte W06
    .byte N06, Fn3
    .byte W03
    .byte N06, Fn3
    .byte W02
    .byte N06, Dn4
    .byte W03
    .byte N06, Dn4
    .byte W03
    .byte N06, Fn3
    .byte W03
    .byte N06, Fn3
    .byte W02
    .byte W15
    .byte N06, Fn3
    .byte W03
    .byte N06, Fn3
    .byte W02
    .byte N06, Cn4
    .byte W03
    .byte N06, Cn4
    .byte W03
    .byte N06, Cn4
    .byte W03
    .byte N06, Cn4
    .byte W02
    .byte W10
    .byte W06
    .byte N06, Fn3
    .byte W03
    .byte N06, Fn3
    .byte W02
    .byte N06, En4
    .byte W03
    .byte N06, En4
    .byte W03
    .byte N06, Fn3
    .byte W03
    .byte N06, Fn3
    .byte W02
    .byte W15
    .byte N06, Fn3
    .byte W03
    .byte N06, Fn3
    .byte W02
    .byte N06, Dn4
    .byte W03
    .byte N06, Dn4
    .byte W03
    .byte N06, Dn4
    .byte W03
    .byte N06, Dn4
    .byte W02
    .byte W10
    .byte W06
    .byte N06, Gn3
    .byte W03
    .byte N06, Gn3
    .byte W02
    .byte N06, Dn4
    .byte W03
    .byte N06, Dn4
    .byte W03
    .byte N06, Gn3
    .byte W03
    .byte N06, Gn3
    .byte W02
    .byte W15
    .byte N06, Fn3
    .byte W03
    .byte N06, Fn3
    .byte W02
    .byte N06, Cn4
    .byte W03
    .byte N06, Cn4
    .byte W03
    .byte N06, Cn4
    .byte W03
    .byte N06, Cn4
    .byte W02
    .byte W10
    .byte W06
    .byte N14, An3
    .byte N15, As3
    .byte N06, Cn4
    .byte W03
    .byte N06, Cn4
    .byte W02
    .byte W15
    .byte N06, Fn3
    .byte W03
    .byte N06, Fn3
    .byte W02
    .byte N06, Dn4
    .byte W03
    .byte N06, Dn4
    .byte W03
    .byte N06, Dn4
    .byte W03
    .byte N06, Dn4
    .byte W02
    .byte W10
    .byte W06
    .byte N06, Gn3
    .byte W03
    .byte N06, Gn3
    .byte W02
    .byte N06, En4
    .byte W03
    .byte N06, En4
    .byte W03
    .byte N06, Gn3
    .byte W03
    .byte N06, Gn3
    .byte W02
    .byte W15
    .byte N14, Bn3
    .byte N06, Cs4
    .byte W03
    .byte N06, Cs4
    .byte W03
    .byte N28, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte N06, An3
    .byte W03
    .byte N06, An3
    .byte W02
    .byte N06, Cn4
    .byte W03
    .byte N06, Cn4
    .byte W03
    .byte N14, Dn4
    .byte N15, Dn4
    .byte N08, As3
    .byte N07, As3
    .byte N08, Dn4
    .byte N08, Dn4
    .byte N28, En4
    .byte TIE, En4
    .byte W01
    .byte N08, Cn4
    .byte N07, Cn4
    .byte N08, En4
    .byte N08, En4
    .byte N28, Fn4
    .byte TIE, Fn4
    .byte W01
    .byte N08, Cs4
    .byte N07, Cs4
    .byte N08, Fn4
    .byte N08, Fn4
    .byte N04, Gn4
    .byte N24, Gs4
    .byte TIE, Gs4
    .byte W02
    .byte N05, Gn4
    .byte N05, Gs4
    .byte N06, Gn4
    .byte N15, Fn4
    .byte N05, Gs3
    .byte N04, As3
    .byte N04, Bn3
    .byte N04, Cn4
    .byte N08, Gs4
    .byte N08, Gs4
    .byte W14
    .byte N06, Cn4
    .byte N10, Cn4
    .byte N06, Cn4
    .byte N09, Cn4
    .byte W15
    .byte N14, Ds4
    .byte N08, Fn4
    .byte W08
    .byte N04, Fs4
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W02
    .byte N08, Ds4
    .byte W07
    .byte N06, Cn4
    .byte N10, Cn4
    .byte N30, Cn4
    .byte N06, Cn4
    .byte N09, Cn4
    .byte N06, Cn4
    .byte N10, Cn4
    .byte N06, Cn4
    .byte N09, Cn4
    .byte W15
    .byte N14, Cs4
    .byte N06, Cn4
    .byte N10, Cn4
    .byte N08, Fn4
    .byte W07
    .byte N15, Gn4
    .byte N08, Gs4
    .byte W07
    .byte N08, As4
    .byte W08
    .byte N28, An4
    .byte TIE, An4
    .byte W01
    .byte N08, Fn4
    .byte W07
    .byte N06, Cn4
    .byte N10, Cn4
    .byte N08, As3
    .byte W07
    .byte N15, An3
    .byte N14, Fn3
    .byte N06, Cn4
    .byte N10, Cn4
    .byte N06, Cn4
    .byte N09, Cn4
    .byte N04, Cn4
    .byte N24, Cs4
    .byte TIE, Cs4
    .byte W02
    .byte N06, Cn4
    .byte N10, Cn4
    .byte N06, Cn4
    .byte N09, Cn4
    .byte W15
    .byte N08, Fn4
    .byte W07
    .byte N08, Gs4
    .byte W08
    .byte N04, An4
    .byte N24, As4
    .byte TIE, As4
    .byte W02
    .byte N08, Gn4
    .byte W07
    .byte N06, Cn4
    .byte N10, Cn4
    .byte N28, As3
    .byte TIE, As3
    .byte W01
    .byte N06, Cn4
    .byte N09, Cn4
    .byte N06, Cn4
    .byte N10, Cn4
    .byte N06, Cn4
    .byte N09, Cn4
    .byte N15, Cs4
    .byte N08, Ds4
    .byte W07
    .byte N06, Cn4
    .byte N10, Cn4
    .byte N22, Ds4
    .byte W08
    .byte N08, As3
    .byte W07
    .byte N06, Cn4
    .byte N10, Cn4
    .byte N04, An3
    .byte N24, As3
    .byte TIE, As3
    .byte W02
    .byte N08, Fn4
    .byte W07
    .byte N06, Cn4
    .byte N10, Cn4
    .byte N08, As3
    .byte W07
    .byte N15, An3
    .byte N06, Cn4
    .byte N09, Cn4
    .byte N05, Cs3
    .byte N04, Ds3
    .byte N05, Fn3
    .byte N04, Fs3
    .byte N05, Gs3
    .byte N04, As3
    .byte N04, Bn3
    .byte N04, Cn4
    .byte N28, Cs4
    .byte TIE, Cs4
    .byte W01
    .byte N08, Gs4
    .byte W08
    .byte N06, Cn4
    .byte N09, Cn4
    .byte N15, Cs5
    .byte N06, Cn4
    .byte N09, Cn4
    .byte N08, Fn5
    .byte W08
    .byte N04, Fs5
    .byte N24, Gn5
    .byte TIE, Gn5
    .byte W02
    .byte N06, Cn4
    .byte N09, Cn4
    .byte N08, Gs4
    .byte W08
    .byte N28, Gn4
    .byte TIE, Gn4
    .byte W01
    .byte N06, Cn4
    .byte N09, Cn4
    .byte N06, Cn4
    .byte N10, Cn4
    .byte N08, An4
    .byte W07
    .byte N08, As4
    .byte W08
    .byte W14
    .byte N15, Cs5
    .byte N08, Cn5
    .byte W07
    .byte W15
    .byte N08, As4
    .byte W07
    .byte W15
    .byte N14, As4
    .byte N15, As4
    .byte N08, An4
    .byte W07
    .byte N08, Gn4
    .byte W08
    .byte N28, An4
    .byte TIE, An4
    .byte W01
    .byte N14, Fn3
    .byte N06, Cn4
    .byte N10, Cn4
    .byte N08, An4
    .byte W07
    .byte N13, Gs4
    .byte W03
    .byte N08, Gs4
    .byte W07
    .byte N06, Cn4
    .byte N10, Cn4
    .byte N04, En5
    .byte N24, Fn5
    .byte TIE, Fn5
    .byte W02
    .byte N08, Ds5
    .byte W07
    .byte N06, Cn4
    .byte N10, Cn4
    .byte N04, Dn5
    .byte N11, Ds5
    .byte N15, Ds5
    .byte N08, Gn5
    .byte W07
    .byte N06, Cn4
    .byte N10, Cn4
    .byte N28, Gn4
    .byte TIE, Gn4
    .byte W01
    .byte N06, Cn4
    .byte N09, Cn4
    .byte N06, Cn4
    .byte N10, Cn4
    .byte N06, Cn4
    .byte N09, Cn4
    .byte N15, Cs5
    .byte N05, Cs3
    .byte N05, Gs3
    .byte N06, Cs4
    .byte N06, Cs5
    .byte N10, Cs5
    .byte N14, Ds5
    .byte W15
    .byte N05, Ds3
    .byte N05, As3
    .byte N06, Ds4
    .byte N06, Ds5
    .byte N10, Ds5
    .byte N28, An4
    .byte TIE, An4
    .byte W01
    .byte N14, Cn4
    .byte N06, Fn4
    .byte N10, Fn4
    .byte N06, An4
    .byte N09, An4
    .byte N06, Cn5
    .byte N10, Cn5
    .byte W14
    .byte N06, Cn6
    .byte N10, Cn6
    .byte W14
    .byte GOTO
    .word mus_tcg_ishihara_1_mainloop1

mus_tcg_ishihara_2:
	.byte KEYSH, mus_tcg_ishihara_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
    .byte W14
    .byte W15
    .byte W14
mus_tcg_ishihara_2_mainloop1:
    .byte N06, Fn3
    .byte W10
    .byte N06, Fn3
    .byte W09
    .byte N06, An3
    .byte W10
    .byte N06, An3
    .byte W09
    .byte N06, Ds3
    .byte W10
    .byte N06, Ds3
    .byte W09
    .byte N06, Gn3
    .byte W10
    .byte N06, Gn3
    .byte W09
    .byte N06, Fn3
    .byte W10
    .byte N06, Fn3
    .byte W09
    .byte N06, An3
    .byte W10
    .byte N06, An3
    .byte W09
    .byte N06, Ds3
    .byte W10
    .byte N06, Ds3
    .byte W09
    .byte N28, Gn3
    .byte TIE, Gn3
    .byte W01
    .byte N06, Fn3
    .byte W10
    .byte N06, Fn3
    .byte W09
    .byte N06, An3
    .byte W10
    .byte N06, An3
    .byte W09
    .byte N06, Ds3
    .byte W10
    .byte N06, Ds3
    .byte W09
    .byte N06, Gn3
    .byte W10
    .byte N06, Gn3
    .byte W09
    .byte N06, Fn3
    .byte W03
    .byte N06, Fn3
    .byte W03
    .byte N14, Gs5
    .byte N06, An5
    .byte W03
    .byte N08, An5
    .byte N14, Bn4
    .byte N06, Cn5
    .byte W03
    .byte N08, Cn5
    .byte N14, Gs4
    .byte N03, An4
    .byte W06
    .byte N08, An4
    .byte N14, En4
    .byte N06, Fn4
    .byte W03
    .byte N08, Fn4
    .byte N06, Cn3
    .byte W09
    .byte N06, An3
    .byte W10
    .byte N06, An3
    .byte W09
    .byte N06, Ds3
    .byte W10
    .byte N06, Ds3
    .byte W09
    .byte N06, Gn3
    .byte W10
    .byte N06, Gn3
    .byte W09
    .byte N06, Fn3
    .byte W10
    .byte N06, Fn3
    .byte W09
    .byte N06, An3
    .byte W10
    .byte N06, An3
    .byte W09
    .byte N06, Ds3
    .byte W10
    .byte N06, Ds3
    .byte W09
    .byte N28, Gn3
    .byte TIE, Gn3
    .byte W01
    .byte N06, Fn3
    .byte W10
    .byte N06, Fn3
    .byte W09
    .byte N06, An3
    .byte W10
    .byte N06, An3
    .byte W09
    .byte N06, Ds3
    .byte W10
    .byte N06, Ds3
    .byte W09
    .byte N06, Gn3
    .byte W10
    .byte N06, Gn3
    .byte W09
    .byte N06, Fn3
    .byte W03
    .byte N06, Fn3
    .byte W03
    .byte W14
    .byte W15
    .byte W14
    .byte W15
    .byte W14
    .byte W15
    .byte W14
    .byte N05, En5
    .byte N04, Fn5
    .byte W08
    .byte N05, En5
    .byte N04, Fn5
    .byte W07
    .byte N08, An5
    .byte W08
    .byte N08, An5
    .byte W07
    .byte N15, Ds5
    .byte N08, Fn5
    .byte N07, Ds5
    .byte N08, Gn5
    .byte N08, Fn5
    .byte N08, Fn5
    .byte N07, Gn5
    .byte N08, Fn5
    .byte W08
    .byte N08, Cn5
    .byte W07
    .byte N08, Cn5
    .byte W08
    .byte N04, Dn5
    .byte N24, Ds5
    .byte TIE, Ds5
    .byte W02
    .byte N08, Dn5
    .byte N07, Ds5
    .byte N08, As4
    .byte N08, Dn5
    .byte N08, Dn5
    .byte N07, As4
    .byte N08, Cn5
    .byte N08, Dn5
    .byte N08, Cn5
    .byte W07
    .byte N08, Fn4
    .byte W08
    .byte N08, Fn4
    .byte W07
    .byte N15, Ds4
    .byte N08, Fn4
    .byte N07, Ds4
    .byte N08, Gn4
    .byte N08, Fn4
    .byte N08, Fn4
    .byte N07, Gn4
    .byte N06, An3
    .byte W03
    .byte N06, An3
    .byte W03
    .byte N06, Cn4
    .byte W03
    .byte N06, Cn4
    .byte W02
    .byte N06, An3
    .byte W03
    .byte N06, An3
    .byte W03
    .byte N28, As3
    .byte TIE, As3
    .byte W01
    .byte N06, Dn4
    .byte W03
    .byte N06, Dn4
    .byte W02
    .byte N06, As3
    .byte W03
    .byte N06, As3
    .byte W03
    .byte N06, Dn4
    .byte W03
    .byte N06, Dn4
    .byte W02
    .byte N08, An5
    .byte W08
    .byte N08, An5
    .byte W07
    .byte N08, Cn6
    .byte W08
    .byte N08, Cn6
    .byte W07
    .byte N15, Gn5
    .byte N08, An5
    .byte N07, Gn5
    .byte N08, As5
    .byte N08, An5
    .byte N08, An5
    .byte N07, As5
    .byte N08, An5
    .byte W08
    .byte N08, Fn5
    .byte W07
    .byte N08, Fn5
    .byte W08
    .byte N04, Fs5
    .byte N24, Gn5
    .byte TIE, Gn5
    .byte W02
    .byte N08, Fn5
    .byte N07, Gn5
    .byte N08, Dn5
    .byte N08, Fn5
    .byte N08, Fn5
    .byte N07, Dn5
    .byte N08, Ds5
    .byte N08, Fn5
    .byte N08, Ds5
    .byte W07
    .byte N08, An4
    .byte W08
    .byte N08, An4
    .byte W07
    .byte N15, As4
    .byte N08, Cn5
    .byte N07, As4
    .byte N08, Dn5
    .byte N08, Cn5
    .byte N08, Fn5
    .byte N07, Dn5
    .byte N06, Fn3
    .byte W03
    .byte N06, Fn3
    .byte W03
    .byte N06, Cn4
    .byte W03
    .byte N06, Cn4
    .byte W02
    .byte N06, Fn3
    .byte W03
    .byte N06, Fn3
    .byte W03
    .byte N06, As3
    .byte W03
    .byte N22, As3
    .byte N28, Cn4
    .byte TIE, Cn4
    .byte W01
    .byte N06, Fn3
    .byte W03
    .byte N06, Fn3
    .byte W02
    .byte N15, Dn5
    .byte N08, En5
    .byte N07, Dn5
    .byte N08, Fn5
    .byte N08, En5
    .byte N05, Fs5
    .byte N24, Gn5
    .byte TIE, Gn5
    .byte W01
    .byte N08, En5
    .byte N07, Gn5
    .byte N08, Dn5
    .byte N08, En5
    .byte N08, En5
    .byte N07, Dn5
    .byte N15, Cn5
    .byte N08, An4
    .byte N07, Cn5
    .byte N04, Fs5
    .byte N12, Gn5
    .byte N42, Fn5
    .byte TIE, Fn5
    .byte W01
    .byte N15, Fn5
    .byte N08, Cn5
    .byte N07, Fn5
    .byte N15, Dn5
    .byte N08, En5
    .byte N07, Dn5
    .byte N08, Fn5
    .byte N08, En5
    .byte N05, Gs5
    .byte N24, An5
    .byte TIE, An5
    .byte W01
    .byte N08, Gn5
    .byte N07, An5
    .byte N08, En5
    .byte N08, Gn5
    .byte N08, Dn5
    .byte N07, En5
    .byte N84, Cn5
    .byte TIE, Cn5
    .byte W03
    .byte N15, Cn5
    .byte W14
    .byte N15, Dn5
    .byte N08, En5
    .byte N07, Dn5
    .byte N08, Fn5
    .byte N08, En5
    .byte N05, Fs5
    .byte N24, Gn5
    .byte TIE, Gn5
    .byte W01
    .byte N08, En5
    .byte N07, Gn5
    .byte N08, Dn5
    .byte N08, En5
    .byte N08, En5
    .byte N07, Dn5
    .byte N15, Cn5
    .byte N08, Dn5
    .byte N07, Cn5
    .byte N08, En5
    .byte N08, Dn5
    .byte N28, Fn5
    .byte TIE, Fn5
    .byte W01
    .byte N08, Cn5
    .byte N07, Fn5
    .byte N08, An4
    .byte N08, Cn5
    .byte N28, As4
    .byte TIE, As4
    .byte W01
    .byte N08, Dn5
    .byte N07, As4
    .byte N08, Fn5
    .byte N08, Dn5
    .byte N28, Cn5
    .byte TIE, Cn5
    .byte W01
    .byte N08, En5
    .byte N07, Cn5
    .byte N08, Gn5
    .byte N08, En5
    .byte N28, Cs5
    .byte TIE, Cs5
    .byte W01
    .byte N08, Fn5
    .byte N07, Cs5
    .byte N08, Gs5
    .byte N08, Fn5
    .byte N05, Bn5
    .byte N24, Cn6
    .byte TIE, Cn6
    .byte W01
    .byte N05, As5
    .byte N05, Cn6
    .byte N06, As5
    .byte N08, An5
    .byte N08, Gs5
    .byte N08, Gn5
    .byte N07, An5
    .byte N05, En5
    .byte N04, Fn5
    .byte W08
    .byte N05, En5
    .byte N04, Fn5
    .byte W07
    .byte N08, An5
    .byte W08
    .byte N08, An5
    .byte W07
    .byte N15, Ds5
    .byte N08, Fn5
    .byte N07, Ds5
    .byte N08, Gn5
    .byte N08, Fn5
    .byte N08, Fn5
    .byte N07, Gn5
    .byte N08, Fn5
    .byte W08
    .byte N08, Cn5
    .byte W07
    .byte N08, Cn5
    .byte W08
    .byte N04, Dn5
    .byte N24, Ds5
    .byte TIE, Ds5
    .byte W02
    .byte N08, Dn5
    .byte N07, Ds5
    .byte N08, As4
    .byte N08, Dn5
    .byte N08, Dn5
    .byte N07, As4
    .byte N08, Cn5
    .byte N08, Dn5
    .byte N08, Cn5
    .byte W07
    .byte N08, Fn4
    .byte W08
    .byte N08, Fn4
    .byte W07
    .byte N15, Ds4
    .byte N08, Fn4
    .byte N07, Ds4
    .byte N08, Gn4
    .byte N08, Fn4
    .byte N08, Fn4
    .byte N07, Gn4
    .byte N06, An3
    .byte W03
    .byte N06, An3
    .byte W03
    .byte N06, Cn4
    .byte W03
    .byte N06, Cn4
    .byte W02
    .byte N06, An3
    .byte W03
    .byte N06, An3
    .byte W03
    .byte N28, As3
    .byte TIE, As3
    .byte W01
    .byte N06, Dn4
    .byte W03
    .byte N06, Dn4
    .byte W02
    .byte N06, As3
    .byte W03
    .byte N06, As3
    .byte W03
    .byte N06, Dn4
    .byte W03
    .byte N06, Dn4
    .byte W02
    .byte N08, An5
    .byte W08
    .byte N08, An5
    .byte W07
    .byte N08, Cn6
    .byte W08
    .byte N08, Cn6
    .byte W07
    .byte N15, Gn5
    .byte N08, An5
    .byte N07, Gn5
    .byte N08, As5
    .byte N08, An5
    .byte N08, An5
    .byte N07, As5
    .byte N08, An5
    .byte W08
    .byte N08, Fn5
    .byte W07
    .byte N08, Fn5
    .byte W08
    .byte N04, Fs5
    .byte N24, Gn5
    .byte TIE, Gn5
    .byte W02
    .byte N08, Fn5
    .byte N07, Gn5
    .byte N08, Dn5
    .byte N08, Fn5
    .byte N08, Fn5
    .byte N07, Dn5
    .byte N08, Ds5
    .byte N08, Fn5
    .byte N08, Ds5
    .byte W07
    .byte N08, An4
    .byte W08
    .byte N08, An4
    .byte W07
    .byte N15, As4
    .byte N08, Cn5
    .byte N07, As4
    .byte N08, Dn5
    .byte N08, Cn5
    .byte N08, Fn5
    .byte N07, Dn5
    .byte N06, Fn3
    .byte W03
    .byte N06, Fn3
    .byte W03
    .byte N06, Cn4
    .byte W03
    .byte N06, Cn4
    .byte W02
    .byte N06, Fn3
    .byte W03
    .byte N06, Fn3
    .byte W03
    .byte N06, As3
    .byte W03
    .byte N22, As3
    .byte N28, Cn4
    .byte TIE, Cn4
    .byte W01
    .byte N06, Fn3
    .byte W03
    .byte N06, Fn3
    .byte W02
    .byte N15, Dn5
    .byte N08, En5
    .byte N07, Dn5
    .byte N08, Fn5
    .byte N08, En5
    .byte N05, Fs5
    .byte N24, Gn5
    .byte TIE, Gn5
    .byte W01
    .byte N08, En5
    .byte N07, Gn5
    .byte N08, Dn5
    .byte N08, En5
    .byte N08, En5
    .byte N07, Dn5
    .byte N15, Cn5
    .byte N08, An4
    .byte N07, Cn5
    .byte N04, Fs5
    .byte N12, Gn5
    .byte N42, Fn5
    .byte TIE, Fn5
    .byte W01
    .byte N15, Fn5
    .byte N08, Cn5
    .byte N07, Fn5
    .byte N15, Dn5
    .byte N08, En5
    .byte N07, Dn5
    .byte N08, Fn5
    .byte N08, En5
    .byte N05, Gs5
    .byte N24, An5
    .byte TIE, An5
    .byte W01
    .byte N08, Gn5
    .byte N07, An5
    .byte N08, En5
    .byte N08, Gn5
    .byte N08, Dn5
    .byte N07, En5
    .byte N84, Cn5
    .byte TIE, Cn5
    .byte W03
    .byte N15, Cn5
    .byte W14
    .byte N15, Dn5
    .byte N08, En5
    .byte N07, Dn5
    .byte N08, Fn5
    .byte N08, En5
    .byte N05, Fs5
    .byte N24, Gn5
    .byte TIE, Gn5
    .byte W01
    .byte N08, En5
    .byte N07, Gn5
    .byte N08, Dn5
    .byte N08, En5
    .byte N08, En5
    .byte N07, Dn5
    .byte N15, Cn5
    .byte N08, Dn5
    .byte N07, Cn5
    .byte N08, En5
    .byte N08, Dn5
    .byte N28, Fn5
    .byte TIE, Fn5
    .byte W01
    .byte N08, Cn5
    .byte N07, Fn5
    .byte N08, An4
    .byte N08, Cn5
    .byte N28, As4
    .byte TIE, As4
    .byte W01
    .byte N08, Dn5
    .byte N07, As4
    .byte N08, Fn5
    .byte N08, Dn5
    .byte N28, Cn5
    .byte TIE, Cn5
    .byte W01
    .byte N08, En5
    .byte N07, Cn5
    .byte N08, Gn5
    .byte N08, En5
    .byte N28, Cs5
    .byte TIE, Cs5
    .byte W01
    .byte N08, Fn5
    .byte N07, Cs5
    .byte N08, Gs5
    .byte N08, Fn5
    .byte N05, Bn5
    .byte N24, Cn6
    .byte TIE, Cn6
    .byte W01
    .byte N05, As5
    .byte N05, Cn6
    .byte N06, As5
    .byte N08, Gs5
    .byte N08, As5
    .byte N08, Gn5
    .byte N07, Gs5
    .byte N08, Fn5
    .byte W08
    .byte N08, Fn5
    .byte W07
    .byte N08, Cs5
    .byte W08
    .byte N08, Cs5
    .byte W07
    .byte N15, Fn5
    .byte N08, Gn5
    .byte N07, Fn5
    .byte N08, Gs5
    .byte N08, Gn5
    .byte N04, An5
    .byte N24, As5
    .byte TIE, As5
    .byte W02
    .byte N08, Gn5
    .byte N07, An5
    .byte N08, Fn5
    .byte N08, Gn5
    .byte N42, Ds5
    .byte TIE, Ds5
    .byte W01
    .byte N15, Ds5
    .byte N08, Cn5
    .byte N07, Cn5
    .byte N08, Cs5
    .byte N08, Cn5
    .byte N08, Cs5
    .byte W07
    .byte N15, Fn5
    .byte N08, Ds5
    .byte N07, Fn5
    .byte N08, Ds5
    .byte W08
    .byte N08, Cs5
    .byte W07
    .byte N08, Cs5
    .byte W08
    .byte N84, Cn5
    .byte TIE, Cn5
    .byte W03
    .byte N14, An3
    .byte N08, Cn5
    .byte N07, Cn5
    .byte N15, Cn5
    .byte N08, Cs5
    .byte N07, Cn5
    .byte N08, Fn5
    .byte N08, Cs5
    .byte N04, Gn5
    .byte N24, Gs5
    .byte TIE, Gs5
    .byte W02
    .byte N08, Gn5
    .byte N07, Gs5
    .byte N08, Fn5
    .byte N08, Gn5
    .byte N04, Fs5
    .byte N24, Gn5
    .byte TIE, Gn5
    .byte W02
    .byte N08, As5
    .byte N07, Gn5
    .byte N08, Fn5
    .byte N08, As5
    .byte N42, Ds5
    .byte TIE, Ds5
    .byte W01
    .byte N15, Ds5
    .byte N08, Ds5
    .byte N07, Ds5
    .byte N15, Fn5
    .byte N08, Gn5
    .byte N07, Fn5
    .byte N08, Gs5
    .byte N08, Gn5
    .byte N22, Gn5
    .byte N08, Gn5
    .byte N14, Ds5
    .byte N08, Gn5
    .byte N08, Ds5
    .byte N84, Fn5
    .byte TIE, Fn5
    .byte W03
    .byte N14, An3
    .byte N08, Fn5
    .byte W08
    .byte N08, Fn5
    .byte W07
    .byte N08, Cs5
    .byte W08
    .byte N08, Cs5
    .byte W07
    .byte N15, Fn5
    .byte N08, Gn5
    .byte N07, Fn5
    .byte N08, Gs5
    .byte N08, Gn5
    .byte N04, An5
    .byte N24, As5
    .byte TIE, As5
    .byte W02
    .byte N08, Gn5
    .byte N07, An5
    .byte N08, Fn5
    .byte N08, Gn5
    .byte N42, Ds5
    .byte TIE, Ds5
    .byte W01
    .byte N15, Ds5
    .byte N08, Cn5
    .byte N07, Cn5
    .byte N08, Cs5
    .byte N08, Cn5
    .byte N08, Cs5
    .byte W07
    .byte N15, Fn5
    .byte N08, Ds5
    .byte N07, Fn5
    .byte N08, Ds5
    .byte W08
    .byte N08, Cs5
    .byte W07
    .byte N08, Cs5
    .byte W08
    .byte N84, Cn5
    .byte TIE, Cn5
    .byte W03
    .byte N14, An3
    .byte N08, Cn5
    .byte N07, Cn5
    .byte N15, Cn5
    .byte N08, Cs5
    .byte N07, Cn5
    .byte N08, Fn5
    .byte N08, Cs5
    .byte N04, Gn5
    .byte N24, Gs5
    .byte TIE, Gs5
    .byte W02
    .byte N08, Gn5
    .byte N07, Gs5
    .byte N08, Fn5
    .byte N08, Gn5
    .byte N04, Fs5
    .byte N24, Gn5
    .byte TIE, Gn5
    .byte W02
    .byte N08, As5
    .byte N07, Gn5
    .byte N08, Fn5
    .byte N08, As5
    .byte N42, Ds5
    .byte TIE, Ds5
    .byte W01
    .byte N15, Ds5
    .byte N08, Ds5
    .byte N07, Ds5
    .byte N15, Fn5
    .byte N08, Gn5
    .byte N07, Fn5
    .byte N08, Gs5
    .byte N08, Gn5
    .byte N22, Gn5
    .byte N08, Gn5
    .byte N14, Ds5
    .byte N08, Gn5
    .byte N08, Ds5
    .byte N04, En5
    .byte N24, Fn5
    .byte TIE, Fn5
    .byte W02
    .byte N14, Fn4
    .byte N06, An4
    .byte N10, An4
    .byte N06, Cn5
    .byte N09, Cn5
    .byte N06, Fn5
    .byte N10, Fn5
    .byte N05, Fn5
    .byte N05, An5
    .byte N06, Cn6
    .byte N06, Fn6
    .byte N10, Fn6
    .byte W14
    .byte GOTO
    .word mus_tcg_ishihara_2_mainloop1

mus_tcg_ishihara_3:
	.byte KEYSH, mus_tcg_ishihara_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte VOICE, 9
    .byte VOL, 16
    .byte W14
    .byte N15, Cn2
    .byte N05, Cs2
    .byte N04, Dn2
    .byte N04, Ds2
    .byte N04, En2
mus_tcg_ishihara_3_mainloop1:
    .byte N08, Fn2
    .byte W08
    .byte N08, Fn2
    .byte W07
    .byte N08, Cn3
    .byte W08
    .byte N08, Cn3
    .byte W07
    .byte N08, Ds2
    .byte W08
    .byte N08, Ds2
    .byte W07
    .byte N08, As2
    .byte W08
    .byte N08, As2
    .byte W07
    .byte N08, Fn2
    .byte W08
    .byte N08, Fn2
    .byte W07
    .byte N08, Cn3
    .byte W08
    .byte N08, Cn3
    .byte W07
    .byte N08, Ds2
    .byte W08
    .byte N08, Cn2
    .byte W07
    .byte N08, Ds2
    .byte W08
    .byte N08, En2
    .byte W07
    .byte N08, Fn2
    .byte W08
    .byte N08, Fn2
    .byte W07
    .byte N08, Cn3
    .byte W08
    .byte N08, Cn3
    .byte W07
    .byte N08, Ds2
    .byte W08
    .byte N08, Ds2
    .byte W07
    .byte N08, As2
    .byte W08
    .byte N08, As2
    .byte W07
    .byte N15, Fn2
    .byte N14, En4
    .byte N05, Fn4
    .byte W11
    .byte N14, Bn3
    .byte N05, Cn4
    .byte W11
    .byte N14, En3
    .byte N05, Fn3
    .byte W11
    .byte N14, Cn3
    .byte N08, Fn2
    .byte W08
    .byte N08, Fn2
    .byte W07
    .byte N08, Cn3
    .byte W08
    .byte N08, Cn3
    .byte W07
    .byte N08, Ds2
    .byte W08
    .byte N08, Ds2
    .byte W07
    .byte N08, As2
    .byte W08
    .byte N08, As2
    .byte W07
    .byte N08, Fn2
    .byte W08
    .byte N08, Fn2
    .byte W07
    .byte N08, Cn3
    .byte W08
    .byte N08, Cn3
    .byte W07
    .byte N08, Ds2
    .byte W08
    .byte N08, Cn2
    .byte W07
    .byte N08, Ds2
    .byte W08
    .byte N08, En2
    .byte W07
    .byte N08, Fn2
    .byte W08
    .byte N08, Fn2
    .byte W07
    .byte N08, Cn3
    .byte W08
    .byte N08, Cn3
    .byte W07
    .byte N08, Ds2
    .byte W08
    .byte N08, Ds2
    .byte W07
    .byte N08, As2
    .byte W08
    .byte N08, As2
    .byte W07
    .byte N15, Fn2
    .byte N14, As2
    .byte N08, Bn2
    .byte W08
    .byte N08, Cn3
    .byte W07
    .byte N16, Ds3
    .byte N08, Cn3
    .byte W07
    .byte N08, Ds3
    .byte W08
    .byte N08, En3
    .byte W07
    .byte N08, Fn2
    .byte W08
    .byte N08, Fn2
    .byte W07
    .byte N08, Cn3
    .byte W08
    .byte N08, Fn2
    .byte W07
    .byte N08, Ds2
    .byte W08
    .byte N08, Ds2
    .byte W07
    .byte N08, As2
    .byte W08
    .byte N08, Ds2
    .byte W07
    .byte N08, Fn2
    .byte W08
    .byte N08, Fn2
    .byte W07
    .byte N08, Cn3
    .byte W08
    .byte N08, Fn2
    .byte W07
    .byte N08, Cn2
    .byte W08
    .byte N08, Cn2
    .byte W07
    .byte N15, Gn3
    .byte N08, Cn2
    .byte W07
    .byte N08, Fn2
    .byte W08
    .byte N08, Fn2
    .byte W07
    .byte N08, Cn3
    .byte W08
    .byte N08, Fn2
    .byte W07
    .byte N08, Ds2
    .byte W08
    .byte N08, Ds2
    .byte W07
    .byte N08, As2
    .byte W08
    .byte N08, Ds2
    .byte W07
    .byte N08, Fn2
    .byte W08
    .byte N08, Fn2
    .byte W07
    .byte N08, Cn3
    .byte W08
    .byte N22, Cn2
    .byte W08
    .byte N08, Cn2
    .byte W07
    .byte N15, Ds2
    .byte N08, En2
    .byte W07
    .byte N08, Fn2
    .byte W08
    .byte N08, Fn2
    .byte W07
    .byte N15, Fn3
    .byte N08, Fn2
    .byte W07
    .byte N08, Ds2
    .byte W08
    .byte N08, Ds2
    .byte W07
    .byte N15, As3
    .byte N08, Ds2
    .byte W07
    .byte N08, Fn2
    .byte W08
    .byte N08, Fn2
    .byte W07
    .byte N15, An3
    .byte N08, Fn2
    .byte W07
    .byte N08, Cn2
    .byte W08
    .byte N08, Cn2
    .byte W07
    .byte N15, As3
    .byte N08, Cn2
    .byte W07
    .byte N08, Fn2
    .byte W08
    .byte N08, Fn2
    .byte W07
    .byte N15, An3
    .byte N08, Fn2
    .byte W07
    .byte N08, Ds2
    .byte W08
    .byte N08, Ds2
    .byte W07
    .byte N15, As3
    .byte N08, Ds2
    .byte W07
    .byte N08, Fn2
    .byte W08
    .byte N08, Fn2
    .byte W07
    .byte N08, Cn3
    .byte W08
    .byte N14, Gn2
    .byte W15
    .byte N28, An2
    .byte TIE, An2
    .byte W01
    .byte N08, Fn2
    .byte W07
    .byte N08, As2
    .byte W08
    .byte N08, As2
    .byte W07
    .byte N15, An3
    .byte N14, An3
    .byte N08, As2
    .byte W08
    .byte N08, As2
    .byte W07
    .byte N15, An3
    .byte N08, As2
    .byte W07
    .byte N08, An2
    .byte W08
    .byte N08, An2
    .byte W07
    .byte N15, An3
    .byte N14, An3
    .byte N08, An2
    .byte W08
    .byte N08, An2
    .byte W07
    .byte N15, An3
    .byte N08, An2
    .byte W07
    .byte N08, Gn2
    .byte W08
    .byte N08, Gn2
    .byte W07
    .byte N15, As3
    .byte N14, As3
    .byte N08, Cn2
    .byte W08
    .byte N08, Cn2
    .byte W07
    .byte N15, As3
    .byte N08, Cn2
    .byte W07
    .byte N08, Fn2
    .byte W08
    .byte N08, Fn2
    .byte W07
    .byte N15, An3
    .byte N14, An3
    .byte N08, Fn2
    .byte W08
    .byte N14, Fn2
    .byte N15, Gn2
    .byte N08, An2
    .byte W07
    .byte N08, As2
    .byte W08
    .byte N08, As2
    .byte W07
    .byte N15, An3
    .byte N14, An3
    .byte N08, As2
    .byte W08
    .byte N08, As2
    .byte W07
    .byte N15, Cn4
    .byte N08, As2
    .byte W07
    .byte N08, An2
    .byte W08
    .byte N08, Bn2
    .byte W07
    .byte N08, Cs3
    .byte W08
    .byte N28, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N08, Dn2
    .byte W07
    .byte N15, Cn4
    .byte N28, Gn2
    .byte TIE, Gn2
    .byte W01
    .byte N14, Dn3
    .byte N08, Gn3
    .byte W08
    .byte N28, An2
    .byte TIE, An2
    .byte W01
    .byte N14, En3
    .byte N08, An3
    .byte W08
    .byte N28, As2
    .byte TIE, As2
    .byte W01
    .byte N14, Fn3
    .byte N08, As3
    .byte W08
    .byte N28, Ds3
    .byte TIE, Ds3
    .byte W01
    .byte N14, As2
    .byte N15, Ds2
    .byte N08, En2
    .byte W07
    .byte N08, Fn2
    .byte W08
    .byte N08, Fn2
    .byte W07
    .byte N08, Cn3
    .byte W08
    .byte N08, Fn2
    .byte W07
    .byte N08, Ds2
    .byte W08
    .byte N08, Ds2
    .byte W07
    .byte N08, As2
    .byte W08
    .byte N08, Ds2
    .byte W07
    .byte N08, Fn2
    .byte W08
    .byte N08, Fn2
    .byte W07
    .byte N08, Cn3
    .byte W08
    .byte N08, Fn2
    .byte W07
    .byte N08, Cn2
    .byte W08
    .byte N08, Cn2
    .byte W07
    .byte N15, Gn3
    .byte N08, Cn2
    .byte W07
    .byte N08, Fn2
    .byte W08
    .byte N08, Fn2
    .byte W07
    .byte N08, Cn3
    .byte W08
    .byte N08, Fn2
    .byte W07
    .byte N08, Ds2
    .byte W08
    .byte N08, Ds2
    .byte W07
    .byte N08, As2
    .byte W08
    .byte N08, Ds2
    .byte W07
    .byte N08, Fn2
    .byte W08
    .byte N08, Fn2
    .byte W07
    .byte N08, Cn3
    .byte W08
    .byte N22, Cn2
    .byte W08
    .byte N08, Cn2
    .byte W07
    .byte N15, Ds2
    .byte N08, En2
    .byte W07
    .byte N08, Fn2
    .byte W08
    .byte N08, Fn2
    .byte W07
    .byte N15, Fn3
    .byte N08, Fn2
    .byte W07
    .byte N08, Ds2
    .byte W08
    .byte N08, Ds2
    .byte W07
    .byte N15, As3
    .byte N08, Ds2
    .byte W07
    .byte N08, Fn2
    .byte W08
    .byte N08, Fn2
    .byte W07
    .byte N15, An3
    .byte N08, Fn2
    .byte W07
    .byte N08, Cn2
    .byte W08
    .byte N08, Cn2
    .byte W07
    .byte N15, As3
    .byte N08, Cn2
    .byte W07
    .byte N08, Fn2
    .byte W08
    .byte N08, Fn2
    .byte W07
    .byte N15, An3
    .byte N08, Fn2
    .byte W07
    .byte N08, Ds2
    .byte W08
    .byte N08, Ds2
    .byte W07
    .byte N15, As3
    .byte N08, Ds2
    .byte W07
    .byte N08, Fn2
    .byte W08
    .byte N08, Fn2
    .byte W07
    .byte N08, Cn3
    .byte W08
    .byte N14, Gn2
    .byte W15
    .byte N28, An2
    .byte TIE, An2
    .byte W01
    .byte N08, Fn2
    .byte W07
    .byte N08, As2
    .byte W08
    .byte N08, As2
    .byte W07
    .byte N15, An3
    .byte N14, An3
    .byte N08, As2
    .byte W08
    .byte N08, As2
    .byte W07
    .byte N15, An3
    .byte N08, As2
    .byte W07
    .byte N08, An2
    .byte W08
    .byte N08, An2
    .byte W07
    .byte N15, An3
    .byte N14, An3
    .byte N08, An2
    .byte W08
    .byte N08, An2
    .byte W07
    .byte N15, An3
    .byte N08, An2
    .byte W07
    .byte N08, Gn2
    .byte W08
    .byte N08, Gn2
    .byte W07
    .byte N15, As3
    .byte N14, As3
    .byte N08, Cn2
    .byte W08
    .byte N08, Cn2
    .byte W07
    .byte N15, As3
    .byte N08, Cn2
    .byte W07
    .byte N08, Fn2
    .byte W08
    .byte N08, Fn2
    .byte W07
    .byte N15, An3
    .byte N14, An3
    .byte N08, Fn2
    .byte W08
    .byte N14, Fn2
    .byte N15, Gn2
    .byte N08, An2
    .byte W07
    .byte N08, As2
    .byte W08
    .byte N08, As2
    .byte W07
    .byte N15, An3
    .byte N14, An3
    .byte N08, As2
    .byte W08
    .byte N08, As2
    .byte W07
    .byte N15, Cn4
    .byte N08, As2
    .byte W07
    .byte N08, An2
    .byte W08
    .byte N08, Bn2
    .byte W07
    .byte N08, Cs3
    .byte W08
    .byte N28, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N08, Dn2
    .byte W07
    .byte N15, Cn4
    .byte N28, Gn2
    .byte TIE, Gn2
    .byte W01
    .byte N14, Dn3
    .byte N08, Gn3
    .byte W08
    .byte N28, An2
    .byte TIE, An2
    .byte W01
    .byte N14, En3
    .byte N08, An3
    .byte W08
    .byte N28, As2
    .byte TIE, As2
    .byte W01
    .byte N14, Fn3
    .byte N08, As3
    .byte W08
    .byte N28, Ds3
    .byte TIE, Ds3
    .byte W01
    .byte N14, As2
    .byte N15, Ds2
    .byte N08, Dn2
    .byte W07
    .byte N08, Cs2
    .byte W08
    .byte N08, Cs2
    .byte W07
    .byte N15, Gs3
    .byte N08, Gs2
    .byte W07
    .byte N08, Cs2
    .byte W08
    .byte N08, Cs2
    .byte W07
    .byte N15, Cs4
    .byte N08, Gn2
    .byte W07
    .byte N08, Gs2
    .byte W08
    .byte N08, Gs2
    .byte W07
    .byte N15, Cn4
    .byte N08, Ds2
    .byte W07
    .byte N08, Gs2
    .byte W08
    .byte N08, Gs2
    .byte W07
    .byte N15, As3
    .byte N08, An2
    .byte W07
    .byte N08, As2
    .byte W08
    .byte N08, As2
    .byte W07
    .byte N15, As3
    .byte N08, Bn2
    .byte W07
    .byte N08, Cn3
    .byte W08
    .byte N08, Cn3
    .byte W07
    .byte N15, Ds4
    .byte N08, Cn3
    .byte W07
    .byte N08, Fn2
    .byte W08
    .byte N08, Fn2
    .byte W07
    .byte N15, As3
    .byte N08, Fn2
    .byte W07
    .byte N08, Fn2
    .byte W08
    .byte N14, Fn2
    .byte N08, Ds2
    .byte W08
    .byte N08, Ds2
    .byte W07
    .byte N08, Cs2
    .byte W08
    .byte N08, Cs2
    .byte W07
    .byte N15, Gs3
    .byte N08, Gs2
    .byte W07
    .byte N08, Cs2
    .byte W08
    .byte N08, Cs2
    .byte W07
    .byte N15, Cs4
    .byte N08, Cs2
    .byte W07
    .byte N08, Cn2
    .byte W08
    .byte N08, Cn2
    .byte W07
    .byte N15, Ds4
    .byte N08, Gn2
    .byte W07
    .byte N08, Cn2
    .byte W08
    .byte N08, Cn2
    .byte W07
    .byte N15, As3
    .byte N08, Gn2
    .byte W07
    .byte N08, As2
    .byte W08
    .byte N08, As2
    .byte W07
    .byte N15, Cs4
    .byte N08, Fn2
    .byte W07
    .byte N08, Cn2
    .byte W08
    .byte N08, Cn2
    .byte W07
    .byte N15, As3
    .byte N22, Fn2
    .byte W08
    .byte N08, Fn2
    .byte W07
    .byte N15, As3
    .byte N08, Cn2
    .byte W07
    .byte N08, Fn2
    .byte W08
    .byte N08, Fn2
    .byte W07
    .byte N08, Ds2
    .byte W08
    .byte N08, Ds2
    .byte W07
    .byte N08, Cs2
    .byte W08
    .byte N08, Cs2
    .byte W07
    .byte N15, Cs4
    .byte N08, Gs2
    .byte W07
    .byte N08, Cs2
    .byte W08
    .byte N08, Cs2
    .byte W07
    .byte N15, Cs4
    .byte N08, Gn2
    .byte W07
    .byte N08, Gs2
    .byte W08
    .byte N08, Gs2
    .byte W07
    .byte N15, Ds4
    .byte N08, Ds2
    .byte W07
    .byte N08, Gs2
    .byte W08
    .byte N08, Gs2
    .byte W07
    .byte N15, As3
    .byte N08, An2
    .byte W07
    .byte N08, As2
    .byte W08
    .byte N08, As2
    .byte W07
    .byte N15, Cs4
    .byte N08, Bn2
    .byte W07
    .byte N08, Cn3
    .byte W08
    .byte N08, Cn3
    .byte W07
    .byte N15, Ds4
    .byte N08, Cn3
    .byte W07
    .byte N08, Fn2
    .byte W08
    .byte N08, Fn2
    .byte W07
    .byte N15, As3
    .byte N08, Fn2
    .byte W07
    .byte N08, Fn2
    .byte W08
    .byte N14, Fn2
    .byte N08, Ds2
    .byte W08
    .byte N08, Ds2
    .byte W07
    .byte N08, Cs2
    .byte W08
    .byte N08, Cs2
    .byte W07
    .byte N15, Gs3
    .byte N08, Gs2
    .byte W07
    .byte N08, Cs2
    .byte W08
    .byte N08, Cs2
    .byte W07
    .byte N15, Gs3
    .byte N08, Gs2
    .byte W07
    .byte N08, Cn2
    .byte W08
    .byte N08, Cn2
    .byte W07
    .byte N15, As3
    .byte N08, Gn2
    .byte W07
    .byte N08, Cn2
    .byte W08
    .byte N08, Cn2
    .byte W07
    .byte N15, As3
    .byte N08, Gn2
    .byte W07
    .byte N08, As2
    .byte W08
    .byte N08, As2
    .byte W07
    .byte N15, Gs4
    .byte N22, Cn2
    .byte W08
    .byte N08, Cn3
    .byte W07
    .byte N15, As4
    .byte N22, Fn2
    .byte W08
    .byte N14, Fn2
    .byte N08, An2
    .byte W08
    .byte N08, Cn3
    .byte W07
    .byte N08, Fn3
    .byte W08
    .byte W08
    .byte W07
    .byte N08, Fn5
    .byte VOL, 48
    .byte N08, Fn5
    .byte W14
    .byte VOL, 16
    .byte GOTO
    .word mus_tcg_ishihara_3_mainloop1

mus_tcg_ishihara_4:
	.byte KEYSH, mus_tcg_ishihara_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
    .byte N14, Fn2
    .byte N36, Gn2
mus_tcg_ishihara_4_mainloop1:
    .byte N15, Cn2
    .byte N14, Cn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Fn2
    .byte N15, Dn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N14, Cn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Fn2
    .byte N15, Dn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N14, Cn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Fn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Dn2
    .byte N17, Dn2
    .byte W17
    .byte W17
    .byte W17
    .byte W17
    .byte W17
    .byte W13
    .byte N15, Cn2
    .byte N14, Cn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Fn2
    .byte N15, Dn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N14, Cn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Fn2
    .byte N15, Dn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N14, Cn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Fn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Dn2
    .byte N15, Dn2
    .byte W14
    .byte W15
    .byte W14
    .byte W15
    .byte W14
    .byte N08, Fn2
    .byte N08, Fn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N14, Cn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Fn2
    .byte N15, Dn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N14, Cn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Fn2
    .byte N15, Dn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N14, Cn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Fn2
    .byte N15, Dn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N14, Cn2
    .byte N15, Dn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N05, Fn2
    .byte N05, Fn2
    .byte N06, Fn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Cn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Fn2
    .byte N15, Dn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N14, Cn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Fn2
    .byte N15, Dn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N14, Cn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Fn2
    .byte N15, Dn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N14, Cn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Cn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Fn2
    .byte N15, Dn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N14, Cn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Fn2
    .byte N15, Dn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N14, Cn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Fn2
    .byte N15, Dn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N14, Cn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N06, Dn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Cn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Fn2
    .byte N15, Dn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N14, Dn2
    .byte N15, Dn2
    .byte N17, Cn2
    .byte W12
    .byte N14, Dn2
    .byte N15, Dn2
    .byte N14, Gn2
    .byte W15
    .byte N14, Dn2
    .byte N15, Dn2
    .byte N17, Cn2
    .byte W12
    .byte N14, Dn2
    .byte N15, Dn2
    .byte N14, Cn2
    .byte W15
    .byte N14, Dn2
    .byte N15, Dn2
    .byte N14, Cn2
    .byte W15
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N06, Dn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Cn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Fn2
    .byte N15, Dn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N14, Cn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Fn2
    .byte N15, Dn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N14, Cn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Fn2
    .byte N15, Dn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N14, Cn2
    .byte N15, Dn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N05, Fn2
    .byte N05, Fn2
    .byte N06, Fn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Cn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Fn2
    .byte N15, Dn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N14, Cn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Fn2
    .byte N15, Dn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N14, Cn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Fn2
    .byte N15, Dn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N14, Cn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Gn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Cn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Fn2
    .byte N15, Dn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N14, Cn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Fn2
    .byte N15, Dn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N14, Cn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Fn2
    .byte N15, Dn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N14, Cn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N06, Dn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Cn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Fn2
    .byte N15, Dn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N14, Dn2
    .byte N15, Dn2
    .byte N17, Cn2
    .byte W12
    .byte N14, Dn2
    .byte N15, Dn2
    .byte N14, Gn2
    .byte W15
    .byte N14, Dn2
    .byte N15, Dn2
    .byte N17, Cn2
    .byte W12
    .byte N14, Dn2
    .byte N15, Dn2
    .byte N14, Cn2
    .byte W15
    .byte N14, Dn2
    .byte N15, Dn2
    .byte N14, Cn2
    .byte W15
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N06, Dn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Cn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Fn2
    .byte N15, Dn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N14, Cn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Fn2
    .byte N15, Dn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N14, Cn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Fn2
    .byte N15, Dn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N14, Cn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Dn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Cn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Fn2
    .byte N15, Dn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N14, Cn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Fn2
    .byte N15, Dn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N14, Cn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Dn2
    .byte N15, Dn2
    .byte N14, Gn2
    .byte W15
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N06, Dn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Dn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Cn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Fn2
    .byte N15, Dn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N14, Cn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Fn2
    .byte N15, Dn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N14, Cn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Fn2
    .byte N15, Dn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N14, Cn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N06, Dn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Cn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Fn2
    .byte N15, Dn2
    .byte N14, Gn2
    .byte N15, Cn2
    .byte N14, Cn2
    .byte N15, Dn2
    .byte N14, Gn2
    .byte N15, Dn2
    .byte N08, Fn2
    .byte N07, Dn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N06, Dn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N15, Dn2
    .byte N14, Cn2
    .byte N15, Fn2
    .byte N14, Dn2
    .byte N15, Dn2
    .byte N14, Cn2
    .byte W15
    .byte N14, Dn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Dn2
    .byte N06, Fn2
    .byte N05, Fn2
    .byte N05, Fn2
    .byte N36, Bn2
    .byte GOTO
    .word mus_tcg_ishihara_4_mainloop1

@******************************************************@
	.align 2

mus_tcg_ishihara:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_ishihara_pri	@ Priority
	.byte mus_tcg_ishihara_rev	@ Reverb

	.word mus_tcg_ishihara_grp

	.word mus_tcg_ishihara_1
	.word mus_tcg_ishihara_2
	.word mus_tcg_ishihara_3
	.word mus_tcg_ishihara_4

	.end
