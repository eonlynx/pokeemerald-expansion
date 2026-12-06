	.include "MPlayDef.s"

	.equ mus_tcg_grblimp_grp, voicegroup_tcg_gbc
	.equ mus_tcg_grblimp_pri, 0
	.equ mus_tcg_grblimp_rev, reverb_set+50
	.equ mus_tcg_grblimp_mvl, 80
	.equ mus_tcg_grblimp_key, 0
	.equ mus_tcg_grblimp_tbs, 1

	.section .rodata
	.global mus_tcg_grblimp
	.align 2

mus_tcg_grblimp_1:
	.byte KEYSH, mus_tcg_grblimp_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
    .byte N05, An4
    .byte N04, An4
    .byte N05, An4
    .byte N04, An4
    .byte N76, As4
    .byte TIE, As4
    .byte W01
    .byte N21, As4
    .byte N05, As4
    .byte N04, As4
    .byte N05, As4
    .byte N04, As4
    .byte N05, Gn4
    .byte N04, As4
    .byte N05, As4
    .byte N04, Gn4
    .byte N90, An4
    .byte TIE, An4
    .byte W01
    .byte N21, An4
    .byte N05, Fn4
    .byte N04, Fn4
    .byte N05, Fn4
    .byte N04, Fn4
    .byte N23, Gn4
    .byte N08, Gn4
    .byte N23, Ds4
    .byte N08, Ds4
    .byte N15, As3
    .byte N06, As3
    .byte N15, Gn4
    .byte N06, Gn4
    .byte N15, Ds4
    .byte N05, Ds4
    .byte N08, Fn4
    .byte N15, Ds4
    .byte N05, Cn4
    .byte N04, Fn4
    .byte N60, Cn4
    .byte N15, Cn4
    .byte N05, An4
    .byte N04, An4
    .byte N05, An4
    .byte N04, An4
    .byte N76, As4
    .byte TIE, As4
    .byte W01
    .byte N21, As4
    .byte N05, As4
    .byte N04, As4
    .byte N05, As4
    .byte N04, As4
    .byte N05, Gn4
    .byte N04, As4
    .byte N05, As4
    .byte N04, Gn4
    .byte N08, An4
    .byte N15, As4
    .byte N05, Cn4
    .byte N04, Fn4
    .byte N60, Cn4
    .byte N15, Cn4
    .byte N05, Cn4
    .byte N04, Cn4
    .byte N05, Dn4
    .byte N04, Cn4
    .byte N23, Cs4
    .byte N08, Cs4
    .byte N23, Fn4
    .byte N08, Fn4
    .byte N15, Gn4
    .byte N06, Gn4
    .byte N15, Ds4
    .byte N06, Ds4
    .byte N15, As3
    .byte N05, Ds4
    .byte N44, As3
    .byte TIE, As3
    .byte W01
    .byte N05, An3
    .byte N04, As3
    .byte N05, Gn3
    .byte N04, An3
    .byte N30, An3
    .byte N15, An3
    .byte N05, An4
    .byte N04, An4
    .byte N05, An4
    .byte N04, An4
    .byte N76, As4
    .byte TIE, As4
    .byte W01
    .byte N21, As4
    .byte N05, As4
    .byte N04, As4
    .byte N05, As4
    .byte N04, As4
    .byte N05, Gn4
    .byte N04, As4
    .byte N05, As4
    .byte N04, Gn4
    .byte N90, An4
    .byte TIE, An4
    .byte W01
    .byte N21, An4
    .byte N05, Fn4
    .byte N04, Fn4
    .byte N05, Fn4
    .byte N04, Fn4
    .byte N23, Gn4
    .byte N08, Gn4
    .byte N23, Ds4
    .byte N08, Ds4
    .byte N15, As3
    .byte N06, As3
    .byte N15, Gn4
    .byte N06, Gn4
    .byte N15, Ds4
    .byte N05, Ds4
    .byte N08, Fn4
    .byte N15, Ds4
    .byte N05, Cn4
    .byte N04, Fn4
    .byte N60, Cn4
    .byte N15, Cn4
    .byte N05, An4
    .byte N04, An4
    .byte N05, An4
    .byte N04, An4
    .byte N76, As4
    .byte TIE, As4
    .byte W01
    .byte N21, As4
    .byte N05, As4
    .byte N04, As4
    .byte N05, As4
    .byte N04, As4
    .byte N05, Gn4
    .byte N04, As4
    .byte N05, As4
    .byte N04, Gn4
    .byte N08, An4
    .byte N15, As4
    .byte N05, Cn4
    .byte N04, Fn4
    .byte N60, Cn4
    .byte N15, Cn4
    .byte N05, Cn4
    .byte N04, Cn4
    .byte N05, Dn4
    .byte N04, Cn4
    .byte N23, Ds4
    .byte N08, Ds4
    .byte N23, Gs4
    .byte N08, Gs4
    .byte N15, Fn4
    .byte N06, Fn4
    .byte N15, Cs4
    .byte N06, Cs4
    .byte N15, Fn4
    .byte N05, Fn4
    .byte N44, Fn4
    .byte TIE, Fn4
    .byte W03
    .byte N05, En4
    .byte N04, Fn4
    .byte N05, En4
    .byte N04, Dn4
    .byte N30, En4
    .byte N05, Dn3
    .byte N04, En3
    .byte N05, Gn3
    .byte N04, As3
    .byte N05, Dn4
    .byte N04, Fn4
    .byte N05, Gn4
    .byte N04, Cn5
    .byte N15, Cs5
    .byte N04, Cs4
    .byte N05, Cs5
    .byte N04, Cs4
    .byte N05, Cs4
    .byte N06, Fn4
    .byte N06, Cs4
    .byte N05, Cs4
    .byte N06, Fn4
    .byte N06, Fn4
    .byte N05, Cs4
    .byte N23, Gs4
    .byte N08, Gs4
    .byte N08, Cn5
    .byte N08, Gs4
    .byte W08
    .byte N05, As4
    .byte N04, As4
    .byte N08, Gs4
    .byte N08, As4
    .byte N04, As3
    .byte N05, Gs4
    .byte N04, As3
    .byte N05, As3
    .byte N06, Cs4
    .byte N06, As3
    .byte N05, As3
    .byte N06, Cs4
    .byte N06, Cs4
    .byte N05, As3
    .byte N30, Fs4
    .byte TIE, Fs4
    .byte W01
    .byte N15, Fs4
    .byte N08, Fs4
    .byte N08, Fs4
    .byte N15, Bn4
    .byte N04, Bn3
    .byte N05, Bn4
    .byte N04, Bn3
    .byte N05, Bn3
    .byte N06, Ds4
    .byte N06, Bn3
    .byte N05, Bn3
    .byte N06, Ds4
    .byte N06, Ds4
    .byte N05, Bn3
    .byte N23, Fs4
    .byte N08, Fs4
    .byte N08, As4
    .byte N08, Fs4
    .byte W08
    .byte N05, Gs4
    .byte N04, Gs4
    .byte N08, Fs4
    .byte N08, Fs4
    .byte N04, Gs3
    .byte N05, Fs4
    .byte N04, Gs3
    .byte N05, Gs3
    .byte N06, Bn3
    .byte N06, Gs3
    .byte N05, Gs3
    .byte N06, Bn3
    .byte N06, Bn3
    .byte N05, Gs3
    .byte N30, En4
    .byte N15, En4
    .byte N08, Bn3
    .byte N08, Bn3
    .byte N15, En4
    .byte N04, Cs4
    .byte N05, En4
    .byte N04, Cs4
    .byte N05, Cs4
    .byte N06, En4
    .byte N06, Cs4
    .byte N05, Cs4
    .byte N06, En4
    .byte N06, En4
    .byte N05, Cs4
    .byte N15, An4
    .byte N08, Gs4
    .byte N08, An4
    .byte N15, Ds4
    .byte N08, Gs4
    .byte N08, Ds4
    .byte N15, An4
    .byte N04, Cs4
    .byte N05, An4
    .byte N04, Cs4
    .byte N05, Cs4
    .byte N06, En4
    .byte N06, Cs4
    .byte N05, Cs4
    .byte N06, En4
    .byte N06, En4
    .byte N05, Cs4
    .byte N23, An4
    .byte N08, An4
    .byte N06, An4
    .byte N05, An4
    .byte N05, Bn4
    .byte N06, An4
    .byte N06, Cs5
    .byte N05, An4
    .byte N36, As4
    .byte TIE, As4
    .byte W02
    .byte N08, As4
    .byte N08, As4
    .byte N08, As4
    .byte N15, Gs4
    .byte N06, Gs4
    .byte N15, Ds4
    .byte N06, Gs4
    .byte N15, Gs4
    .byte N05, Ds4
    .byte N96, As4
    .byte TIE, As4
    .byte W23
    .byte N21, As4
    .byte FINE

mus_tcg_grblimp_2:
	.byte KEYSH, mus_tcg_grblimp_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
    .byte VOICE, 6
    .byte VOL, 56
    .byte N05, Cn5
    .byte N04, Cn5
    .byte N05, Dn5
    .byte N04, Cn5
    .byte N76, Ds5
    .byte TIE, Ds5
    .byte W01
    .byte N21, Ds5
    .byte N05, Dn5
    .byte N04, Dn5
    .byte N05, Cn5
    .byte N04, Dn5
    .byte N05, As4
    .byte N04, Cn5
    .byte N05, Dn5
    .byte N04, As4
    .byte N90, Cn5
    .byte TIE, Cn5
    .byte W01
    .byte N21, Cn5
    .byte N05, An4
    .byte N04, An4
    .byte N05, An4
    .byte N04, An4
    .byte N23, As4
    .byte N08, As4
    .byte N23, Gn4
    .byte N08, Gn4
    .byte N15, Ds4
    .byte N06, Ds4
    .byte N15, Dn5
    .byte N06, Ds5
    .byte N15, As4
    .byte N05, As4
    .byte N08, Cn5
    .byte N15, As4
    .byte N05, Fn4
    .byte N04, Cn5
    .byte N60, Fn4
    .byte N15, Fn4
    .byte N05, Cn5
    .byte N04, Cn5
    .byte N05, Dn5
    .byte N04, Cn5
    .byte N76, Ds5
    .byte TIE, Ds5
    .byte W01
    .byte N21, Ds5
    .byte N05, Dn5
    .byte N04, Dn5
    .byte N05, Cn5
    .byte N04, Dn5
    .byte N05, As4
    .byte N04, Cn5
    .byte N05, Dn5
    .byte N04, As4
    .byte N08, Cn5
    .byte N08, Dn5
    .byte W08
    .byte N05, Fn4
    .byte N04, Cn5
    .byte N60, Fn4
    .byte N15, Fn4
    .byte N05, Fn4
    .byte N04, Fn4
    .byte N05, Gn4
    .byte N04, Fn4
    .byte N23, Gs4
    .byte N08, Gs4
    .byte N23, Cn5
    .byte N05, As4
    .byte N04, Cn5
    .byte N15, As4
    .byte N06, As4
    .byte N15, Gn4
    .byte N06, As4
    .byte N15, Ds4
    .byte N05, Gn4
    .byte N90, Fn4
    .byte N15, Fn4
    .byte N05, Cn5
    .byte N04, Cn5
    .byte N05, Dn5
    .byte N04, Cn5
    .byte N76, Ds5
    .byte TIE, Ds5
    .byte W01
    .byte N21, Ds5
    .byte N05, Dn5
    .byte N04, Dn5
    .byte N05, Cn5
    .byte N04, Dn5
    .byte N05, As4
    .byte N04, Cn5
    .byte N05, Dn5
    .byte N04, As4
    .byte N90, Cn5
    .byte TIE, Cn5
    .byte W01
    .byte N21, Cn5
    .byte N05, An4
    .byte N04, An4
    .byte N05, An4
    .byte N04, An4
    .byte N23, As4
    .byte N08, As4
    .byte N23, Gn4
    .byte N08, Gn4
    .byte N15, Ds4
    .byte N06, Ds4
    .byte N15, Dn5
    .byte N06, Ds5
    .byte N15, As4
    .byte N05, As4
    .byte N08, Cn5
    .byte N15, As4
    .byte N05, Fn4
    .byte N04, Cn5
    .byte N60, Fn4
    .byte N15, Fn4
    .byte N05, Cn5
    .byte N04, Cn5
    .byte N05, Dn5
    .byte N04, Cn5
    .byte N76, Ds5
    .byte TIE, Ds5
    .byte W01
    .byte N21, Ds5
    .byte N05, Dn5
    .byte N04, Dn5
    .byte N05, Cn5
    .byte N04, Dn5
    .byte N05, As4
    .byte N04, Cn5
    .byte N05, Dn5
    .byte N04, As4
    .byte N08, Cn5
    .byte N08, Dn5
    .byte W08
    .byte N05, Fn4
    .byte N04, Cn5
    .byte N60, Fn4
    .byte N15, Fn4
    .byte N05, Fn4
    .byte N04, Fn4
    .byte N05, Gn4
    .byte N04, Fn4
    .byte N23, Gs4
    .byte N08, Gs4
    .byte N23, Cn5
    .byte N05, As4
    .byte N04, Cn5
    .byte N15, As4
    .byte N06, As4
    .byte N15, Fn4
    .byte N06, Fn4
    .byte N15, As4
    .byte N05, As4
    .byte N90, Cn5
    .byte N15, Cn5
    .byte N06, Cn5
    .byte N06, Cs5
    .byte N05, Ds5
    .byte N60, Fn5
    .byte N15, Fn5
    .byte N15, Fn5
    .byte N15, Ds5
    .byte N08, Ds5
    .byte N08, Cs5
    .byte N08, Cn5
    .byte N08, Cs5
    .byte W08
    .byte N06, Gs4
    .byte N03, Cs5
    .byte N60, As4
    .byte N15, As4
    .byte N06, As4
    .byte N06, Cn5
    .byte N05, Cs5
    .byte N60, Ds5
    .byte N15, Ds5
    .byte N15, Ds5
    .byte N15, Cs5
    .byte N08, Ds5
    .byte N08, Bn4
    .byte N08, As4
    .byte N08, Bn4
    .byte W08
    .byte N05, Fs4
    .byte N04, Bn4
    .byte N60, Gs4
    .byte N15, Gs4
    .byte N06, Gs4
    .byte N06, As4
    .byte N05, Bn4
    .byte N72, Cs5
    .byte TIE, Cs5
    .byte W03
    .byte N08, Bn4
    .byte N08, Cs5
    .byte N15, Fs4
    .byte N08, Bn4
    .byte N08, Fs4
    .byte N72, Cs5
    .byte TIE, Cs5
    .byte W03
    .byte N15, Cs5
    .byte N06, Cs5
    .byte N06, Cs5
    .byte N05, Ds5
    .byte N06, Cs5
    .byte N06, En5
    .byte N05, Ds5
    .byte N44, Ds5
    .byte TIE, Ds5
    .byte W01
    .byte N06, Cs5
    .byte N06, Ds5
    .byte N05, Cs5
    .byte N15, Cn5
    .byte N06, Cn5
    .byte N15, Gs4
    .byte N06, Cn5
    .byte N15, Cn5
    .byte N05, Gs4
    .byte N96, Dn5
    .byte TIE, Dn5
    .byte W23
    .byte N21, Dn5
    .byte FINE

mus_tcg_grblimp_3:
	.byte KEYSH, mus_tcg_grblimp_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte VOICE, 9
    .byte VOL, 16
    .byte W15
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W03
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W03
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W03
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W03
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W03
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W03
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W03
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W03
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W03
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W03
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W03
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W03
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W03
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W03
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W03
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W03
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W03
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W03
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W03
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W03
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W03
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W03
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W03
    .byte N32, Ds2
    .byte TIE, Ds2
    .byte W03
    .byte N32, Cs2
    .byte TIE, Cs2
    .byte W03
    .byte N32, Cs2
    .byte TIE, Cs2
    .byte W03
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W03
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W03
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W03
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W03
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W03
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W03
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W03
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W03
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W03
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W03
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W03
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W03
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W03
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W03
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W03
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W03
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W03
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W03
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W03
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W03
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W03
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W03
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W03
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W03
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W03
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W03
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W03
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W03
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W03
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W03
    .byte N32, Gs2
    .byte TIE, Gs2
    .byte W03
    .byte N32, Gs2
    .byte TIE, Gs2
    .byte W03
    .byte N32, Cs2
    .byte TIE, Cs2
    .byte W03
    .byte N32, Cs2
    .byte TIE, Cs2
    .byte W03
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W03
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W03
    .byte N32, Cn3
    .byte TIE, Cn3
    .byte W03
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W03
    .byte N32, Cs2
    .byte TIE, Cs2
    .byte W03
    .byte N32, Gs2
    .byte TIE, Gs2
    .byte W03
    .byte N32, Cs3
    .byte TIE, Cs3
    .byte W03
    .byte N32, Gs2
    .byte TIE, Gs2
    .byte W03
    .byte N32, Fs2
    .byte TIE, Fs2
    .byte W03
    .byte N32, Cs2
    .byte TIE, Cs2
    .byte W03
    .byte N32, Fs2
    .byte TIE, Fs2
    .byte W03
    .byte N32, Cs2
    .byte TIE, Cs2
    .byte W03
    .byte N32, Bn2
    .byte TIE, Bn2
    .byte W03
    .byte N32, Fs2
    .byte TIE, Fs2
    .byte W03
    .byte N32, Bn2
    .byte TIE, Bn2
    .byte W03
    .byte N32, Fs2
    .byte TIE, Fs2
    .byte W03
    .byte N32, En2
    .byte TIE, En2
    .byte W03
    .byte N32, Bn2
    .byte TIE, Bn2
    .byte W03
    .byte N32, En2
    .byte TIE, En2
    .byte W03
    .byte N32, Bn2
    .byte TIE, Bn2
    .byte W03
    .byte N32, An2
    .byte TIE, An2
    .byte W03
    .byte N32, En2
    .byte TIE, En2
    .byte W03
    .byte N32, An2
    .byte TIE, An2
    .byte W03
    .byte N32, Gs2
    .byte TIE, Gs2
    .byte W03
    .byte N32, Fs2
    .byte TIE, Fs2
    .byte W03
    .byte N32, Cs2
    .byte TIE, Cs2
    .byte W03
    .byte N32, Fs2
    .byte TIE, Fs2
    .byte W03
    .byte N32, En2
    .byte TIE, En2
    .byte W03
    .byte N32, Ds2
    .byte TIE, Ds2
    .byte W03
    .byte N32, As2
    .byte TIE, As2
    .byte W03
    .byte N21, Gs2
    .byte N21, Ds2
    .byte N20, Gs2
    .byte N05, Gs2
    .byte N05, An2
    .byte N96, As2
    .byte TIE, As2
    .byte W36
    .byte W01
    .byte FINE

mus_tcg_grblimp_4:
	.byte KEYSH, mus_tcg_grblimp_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
    .byte W15
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N08, Dn2
    .byte N15, Dn2
    .byte N08, Dn2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N08, Dn2
    .byte N15, Dn2
    .byte N08, Dn2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N08, Dn2
    .byte N15, Dn2
    .byte N08, Dn2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N08, Dn2
    .byte N15, Dn2
    .byte N08, Dn2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N08, Dn2
    .byte N15, Dn2
    .byte N08, Dn2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N08, Dn2
    .byte N15, Dn2
    .byte N08, Dn2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N08, Dn2
    .byte N15, Dn2
    .byte N08, Dn2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N08, Dn2
    .byte N15, Dn2
    .byte N08, Dn2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N08, Dn2
    .byte N15, Dn2
    .byte N08, Dn2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N08, Dn2
    .byte N15, Dn2
    .byte N08, Dn2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N08, Dn2
    .byte N15, Dn2
    .byte N08, Dn2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N06, Dn2
    .byte N17, Dn2
    .byte W04
    .byte N17, Dn2
    .byte W03
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N15, En2
    .byte FINE

@******************************************************@
	.align 2

mus_tcg_grblimp:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_grblimp_pri	@ Priority
	.byte mus_tcg_grblimp_rev	@ Reverb

	.word mus_tcg_grblimp_grp

	.word mus_tcg_grblimp_1
	.word mus_tcg_grblimp_2
	.word mus_tcg_grblimp_3
	.word mus_tcg_grblimp_4

	.end
