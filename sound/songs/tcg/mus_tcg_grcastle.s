	.include "MPlayDef.s"

	.equ mus_tcg_grcastle_grp, voicegroup_tcg_gbc
	.equ mus_tcg_grcastle_pri, 0
	.equ mus_tcg_grcastle_rev, reverb_set+50
	.equ mus_tcg_grcastle_mvl, 80
	.equ mus_tcg_grcastle_key, 0
	.equ mus_tcg_grcastle_tbs, 1

	.section .rodata
	.global mus_tcg_grcastle
	.align 2

mus_tcg_grcastle_1:
	.byte KEYSH, mus_tcg_grcastle_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
    .byte W13
    .byte W14
    .byte W13
    .byte W14
    .byte N03, Bn2
    .byte W03
    .byte N02, Bn2
    .byte W04
    .byte N02, Bn2
    .byte W04
    .byte N24, Bn2
    .byte TIE, Bn2
    .byte W03
    .byte N14, An2
    .byte N13, Bn2
    .byte W14
    .byte N13, Bn3
    .byte N14, Bn3
    .byte W13
    .byte N08, Dn3
    .byte W07
    .byte W13
    .byte N14, Bn2
    .byte W13
    .byte N10, Bn2
    .byte W05
    .byte N10, Bn2
    .byte W04
    .byte W14
    .byte N03, Bn2
    .byte W03
    .byte N02, Bn2
    .byte W04
    .byte N02, Bn2
    .byte W04
    .byte N24, Bn2
    .byte TIE, Bn2
    .byte W03
    .byte N14, An2
    .byte N13, Bn2
    .byte N02, Bn2
    .byte W05
    .byte N02, Bn2
    .byte W04
    .byte N02, Bn2
    .byte W04
    .byte N08, En3
    .byte N07, Fn3
    .byte N14, En3
    .byte N13, Dn3
    .byte N14, En3
    .byte N13, Dn3
    .byte N14, An2
    .byte N13, As2
mus_tcg_grcastle_1_mainloop1:
    .byte N10, En3
    .byte W05
    .byte N10, En3
    .byte W04
    .byte N10, En3
    .byte W05
    .byte N03, En3
    .byte W03
    .byte N02, En3
    .byte W04
    .byte N02, En3
    .byte W04
    .byte N24, En3
    .byte TIE, En3
    .byte W03
    .byte N14, Dn3
    .byte N13, En3
    .byte N03, En3
    .byte W04
    .byte N02, En3
    .byte W04
    .byte N02, En3
    .byte W04
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W03
    .byte N03, Gn3
    .byte W05
    .byte N02, Gn3
    .byte W06
    .byte N08, Gn3
    .byte N07, An3
    .byte N13, Gn3
    .byte N14, En3
    .byte N13, Dn3
    .byte N10, Fn3
    .byte W05
    .byte N10, Fn3
    .byte W04
    .byte N10, Fn3
    .byte W05
    .byte N03, Fn3
    .byte W03
    .byte N02, Fn3
    .byte W04
    .byte N02, Fn3
    .byte W04
    .byte N24, Fn3
    .byte TIE, Fn3
    .byte W03
    .byte N14, En3
    .byte N13, Fn3
    .byte N03, Fn3
    .byte W04
    .byte N02, Fn3
    .byte W04
    .byte N02, Fn3
    .byte W04
    .byte N24, An3
    .byte TIE, An3
    .byte W03
    .byte N03, Fn3
    .byte W05
    .byte N02, Fn3
    .byte W06
    .byte N08, En3
    .byte N07, Fn3
    .byte N13, En3
    .byte N14, Cn3
    .byte N13, Fn3
    .byte N10, En3
    .byte W05
    .byte N10, En3
    .byte W04
    .byte N10, En3
    .byte W05
    .byte N03, En3
    .byte W03
    .byte N02, En3
    .byte W04
    .byte N02, En3
    .byte W04
    .byte N24, En3
    .byte TIE, En3
    .byte W03
    .byte N14, Dn3
    .byte N13, En3
    .byte N03, En3
    .byte W04
    .byte N02, En3
    .byte W04
    .byte N02, En3
    .byte W04
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W03
    .byte N03, Gn3
    .byte W05
    .byte N02, Gn3
    .byte W06
    .byte N08, Gn3
    .byte N07, An3
    .byte N13, Gn3
    .byte N14, En3
    .byte N13, Dn3
    .byte N10, Fn3
    .byte W05
    .byte N10, Fn3
    .byte W04
    .byte N10, Fn3
    .byte W05
    .byte N03, Fn3
    .byte W03
    .byte N02, Fn3
    .byte W04
    .byte N02, Fn3
    .byte W04
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W03
    .byte N14, En3
    .byte N13, Fn3
    .byte N03, Fn3
    .byte W04
    .byte N02, Fn3
    .byte W04
    .byte N02, Fn3
    .byte W04
    .byte N24, An3
    .byte TIE, An3
    .byte W03
    .byte N03, An3
    .byte W05
    .byte N02, An3
    .byte W06
    .byte N08, An3
    .byte N07, Bn3
    .byte N13, An3
    .byte N14, Fn3
    .byte N13, An3
    .byte N10, En3
    .byte W05
    .byte N10, En3
    .byte W04
    .byte N10, En3
    .byte W05
    .byte N03, En3
    .byte W03
    .byte N02, En3
    .byte W04
    .byte N02, En3
    .byte W04
    .byte N24, En3
    .byte TIE, En3
    .byte W03
    .byte N14, Dn3
    .byte N13, En3
    .byte N03, En3
    .byte W04
    .byte N02, En3
    .byte W04
    .byte N02, En3
    .byte W04
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W03
    .byte N03, Gn3
    .byte W05
    .byte N02, Gn3
    .byte W06
    .byte N08, Gn3
    .byte N07, An3
    .byte N13, Gn3
    .byte N14, En3
    .byte N13, Dn3
    .byte N10, Fn3
    .byte W05
    .byte N10, Fn3
    .byte W04
    .byte N10, Fn3
    .byte W05
    .byte N03, Fn3
    .byte W03
    .byte N02, Fn3
    .byte W04
    .byte N02, Fn3
    .byte W04
    .byte N24, Fn3
    .byte TIE, Fn3
    .byte W03
    .byte N14, En3
    .byte N13, Fn3
    .byte N03, Fn3
    .byte W04
    .byte N02, Fn3
    .byte W04
    .byte N02, Fn3
    .byte W04
    .byte N24, An3
    .byte TIE, An3
    .byte W03
    .byte N03, Fn3
    .byte W05
    .byte N02, Fn3
    .byte W06
    .byte N08, En3
    .byte N07, Fn3
    .byte N13, En3
    .byte N14, Cn3
    .byte N13, Fn3
    .byte N10, En3
    .byte W05
    .byte N10, En3
    .byte W04
    .byte N10, En3
    .byte W05
    .byte N03, En3
    .byte W03
    .byte N02, En3
    .byte W04
    .byte N02, En3
    .byte W04
    .byte N24, En3
    .byte TIE, En3
    .byte W03
    .byte N14, Dn3
    .byte N13, En3
    .byte N03, En3
    .byte W04
    .byte N02, En3
    .byte W04
    .byte N02, En3
    .byte W04
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W03
    .byte N03, Gn3
    .byte W05
    .byte N02, Gn3
    .byte W06
    .byte N08, Gn3
    .byte N07, An3
    .byte N13, Gn3
    .byte N14, En3
    .byte N13, Dn3
    .byte N10, En3
    .byte W05
    .byte N10, En3
    .byte W04
    .byte N14, En3
    .byte N03, En3
    .byte W03
    .byte N02, En3
    .byte W04
    .byte N02, En3
    .byte W04
    .byte N24, Bn3
    .byte TIE, Bn3
    .byte W03
    .byte N14, An3
    .byte N13, Bn3
    .byte N03, En3
    .byte W04
    .byte N02, En3
    .byte W04
    .byte N02, En3
    .byte W04
    .byte N13, En4
    .byte N14, An3
    .byte N13, Bn3
    .byte N08, En3
    .byte N07, Fn3
    .byte N13, En3
    .byte N14, Dn3
    .byte N13, An2
    .byte N40, En3
    .byte TIE, En3
    .byte W01
    .byte N04, As3
    .byte N10, Bn3
    .byte N24, Bn3
    .byte TIE, Bn3
    .byte W03
    .byte N17, Dn4
    .byte N16, Ds4
    .byte N54, En4
    .byte N24, Fs4
    .byte TIE, Fs4
    .byte W03
    .byte N24, En4
    .byte TIE, En4
    .byte W03
    .byte N40, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte N04, Gs4
    .byte N36, An4
    .byte TIE, An4
    .byte W01
    .byte N80, En4
    .byte TIE, En4
    .byte W01
    .byte N24, Bn3
    .byte TIE, Bn3
    .byte W03
    .byte N24, En4
    .byte TIE, En4
    .byte W03
    .byte N05, Cs4
    .byte N36, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte N40, Bn3
    .byte N80, Cn4
    .byte TIE, Cn4
    .byte W01
    .byte N14, Bn3
    .byte N13, Cn4
    .byte N14, An4
    .byte N13, Fs4
    .byte N40, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte N40, En4
    .byte N68, Dn4
    .byte N13, Dn4
    .byte N24, Bn2
    .byte TIE, Bn2
    .byte W03
    .byte N24, An2
    .byte TIE, An2
    .byte W03
    .byte N40, Gn3
    .byte TIE, Gn3
    .byte W01
    .byte N04, As3
    .byte N36, Bn3
    .byte TIE, Bn3
    .byte W01
    .byte N17, Dn4
    .byte N16, Ds4
    .byte N54, En4
    .byte N24, Fs4
    .byte TIE, Fs4
    .byte W03
    .byte N24, En4
    .byte TIE, En4
    .byte W03
    .byte N40, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte N04, Fn4
    .byte N36, Fs4
    .byte TIE, Fs4
    .byte W01
    .byte N68, An3
    .byte N13, An3
    .byte N24, An3
    .byte TIE, An3
    .byte W03
    .byte N24, Bn3
    .byte TIE, Bn3
    .byte W03
    .byte N40, Cn4
    .byte TIE, Cn4
    .byte W01
    .byte N04, Fs4
    .byte N36, Gn4
    .byte TIE, Gn4
    .byte W01
    .byte N80, An3
    .byte TIE, An3
    .byte W01
    .byte N24, An3
    .byte TIE, An3
    .byte W03
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W03
    .byte N40, An3
    .byte TIE, An3
    .byte W01
    .byte N08, Dn4
    .byte N08, Ds4
    .byte N24, En4
    .byte TIE, En4
    .byte W03
    .byte N24, Cs4
    .byte TIE, Cs4
    .byte W03
    .byte N80, Ds4
    .byte TIE, Ds4
    .byte W01
    .byte N24, Ds4
    .byte TIE, Ds4
    .byte W03
    .byte N08, En4
    .byte W07
    .byte N07, An4
    .byte N07, En4
    .byte N08, Dn5
    .byte N07, An4
    .byte N07, Gn4
    .byte N07, Dn5
    .byte N08, Cn5
    .byte N07, Gn4
    .byte N07, Fn5
    .byte N07, Cn5
    .byte N08, As4
    .byte N07, Fn5
    .byte N07, Ds5
    .byte N07, As4
    .byte N08, Gs5
    .byte N07, Ds5
    .byte N07, An4
    .byte N07, Gs5
    .byte N08, Dn5
    .byte N07, An4
    .byte N07, Gn5
    .byte N07, Dn5
    .byte N08, Gn4
    .byte N07, Gn5
    .byte N07, Cn5
    .byte N07, Gn4
    .byte N08, Fs4
    .byte N07, Cn5
    .byte N07, Bn4
    .byte N07, Fs4
    .byte N08, En4
    .byte N07, Bn4
    .byte N07, An4
    .byte N07, En4
    .byte N08, Dn5
    .byte N07, An4
    .byte N07, Gn4
    .byte N07, Dn5
    .byte N08, Cn5
    .byte N07, Gn4
    .byte N07, Fn5
    .byte N07, Cn5
    .byte N08, As4
    .byte N07, Fn5
    .byte N07, Ds5
    .byte N07, As4
    .byte N08, Gs5
    .byte N07, Ds5
    .byte N07, An4
    .byte N07, Gs5
    .byte N08, Dn5
    .byte N07, An4
    .byte N07, Gn5
    .byte N07, Dn5
    .byte N08, Gn4
    .byte N07, Gn5
    .byte N07, Cn5
    .byte N07, Gn4
    .byte N08, Fs4
    .byte N07, Cn5
    .byte N07, Bn4
    .byte N07, Fs4
    .byte N08, An4
    .byte W07
    .byte N07, Dn5
    .byte N07, An4
    .byte N08, Gn5
    .byte N07, Dn5
    .byte N07, Cn5
    .byte N07, Gn5
    .byte N08, Fn5
    .byte N07, Cn5
    .byte N07, As5
    .byte N07, Fn5
    .byte N08, Ds5
    .byte N07, As5
    .byte N07, Gs5
    .byte N07, Ds5
    .byte N08, Cs6
    .byte N07, Gs5
    .byte N07, Dn5
    .byte N07, Cs6
    .byte N08, Gn5
    .byte N07, Dn5
    .byte N07, Cn6
    .byte N07, Gn5
    .byte N08, Cn5
    .byte N07, Cn6
    .byte N07, Fn5
    .byte N07, Cn5
    .byte N08, Bn4
    .byte N07, Fn5
    .byte N07, En5
    .byte N07, Bn4
    .byte N08, An4
    .byte N07, En5
    .byte N07, Dn5
    .byte N07, An4
    .byte N08, Gn5
    .byte N07, Dn5
    .byte N07, Cn5
    .byte N07, Gn5
    .byte N08, Fn5
    .byte N07, Cn5
    .byte N07, As5
    .byte N07, Fn5
    .byte N08, Ds5
    .byte N07, As5
    .byte N07, Gs5
    .byte N07, Ds5
    .byte N08, Cs6
    .byte N07, Gs5
    .byte N07, Dn5
    .byte N07, Cs6
    .byte N08, Gn5
    .byte N07, Dn5
    .byte N07, Cn6
    .byte N07, Gn5
    .byte N08, Gn4
    .byte N07, Gn5
    .byte N07, Cn5
    .byte N07, Gn4
    .byte N08, Fs4
    .byte N07, Cn5
    .byte N07, Bn4
    .byte N07, Fs4
    .byte GOTO
    .word mus_tcg_grcastle_1_mainloop1

mus_tcg_grcastle_2:
	.byte KEYSH, mus_tcg_grcastle_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
    .byte W13
    .byte N10, Bn2
    .byte W05
    .byte N10, Bn2
    .byte W04
    .byte W14
    .byte N03, En3
    .byte W03
    .byte N02, En3
    .byte W04
    .byte N02, En3
    .byte W04
    .byte N24, En3
    .byte TIE, En3
    .byte W03
    .byte N14, Dn3
    .byte N13, En3
    .byte N02, En3
    .byte W05
    .byte N02, En3
    .byte W04
    .byte N02, En3
    .byte W04
    .byte N13, En4
    .byte N14, En4
    .byte N03, En3
    .byte W05
    .byte W02
    .byte W06
    .byte N08, Gn3
    .byte N07, An3
    .byte N13, Gn3
    .byte N14, En3
    .byte N13, Dn3
    .byte N10, En3
    .byte W05
    .byte N10, En3
    .byte W04
    .byte W14
    .byte N03, En3
    .byte W03
    .byte N02, En3
    .byte W04
    .byte N02, En3
    .byte W04
    .byte N24, En3
    .byte TIE, En3
    .byte W03
    .byte N14, Dn3
    .byte N13, En3
    .byte N02, En3
    .byte W05
    .byte N02, En3
    .byte W04
    .byte N02, En3
    .byte W04
    .byte N08, An3
    .byte N07, As3
    .byte N14, An3
    .byte N13, Gn3
mus_tcg_grcastle_2_mainloop1:
    .byte VOL, 48
    .byte N24, En3
    .byte TIE, En3
    .byte W03
    .byte VOL, 88
    .byte N24, En3
    .byte TIE, En3
    .byte W03
    .byte N17, An3
    .byte N16, As3
    .byte N96, Bn3
    .byte TIE, Bn3
    .byte W48
    .byte W01
    .byte N17, Bn3
    .byte N14, An3
    .byte N13, Bn3
    .byte N92, Cn4
    .byte TIE, Cn4
    .byte W03
    .byte N13, Cn4
    .byte N17, Cn4
    .byte N16, Cs4
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W03
    .byte N40, Cn4
    .byte TIE, Cn4
    .byte W01
    .byte N13, Cn4
    .byte N17, An3
    .byte N16, As3
    .byte N14, Bn3
    .byte N13, Cn4
    .byte N96, Bn3
    .byte TIE, Bn3
    .byte W36
    .byte W03
    .byte N24, Bn3
    .byte TIE, Bn3
    .byte W03
    .byte N92, An3
    .byte TIE, An3
    .byte W03
    .byte N13, An3
    .byte N17, Cn4
    .byte N16, Cs4
    .byte N14, Dn4
    .byte N40, An3
    .byte N14, Dn4
    .byte N13, Dn4
    .byte N17, An3
    .byte N16, As3
    .byte N96, Bn3
    .byte TIE, Bn3
    .byte W48
    .byte W01
    .byte N17, Bn3
    .byte N14, An3
    .byte N13, Bn3
    .byte N92, Cn4
    .byte TIE, Cn4
    .byte W03
    .byte N13, Cn4
    .byte N17, Cn4
    .byte N16, Cs4
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W03
    .byte N40, En4
    .byte TIE, En4
    .byte W01
    .byte N13, En4
    .byte N17, En4
    .byte N16, Fn4
    .byte N14, Fs4
    .byte N13, Gn4
    .byte N92, Fs4
    .byte TIE, Fs4
    .byte W03
    .byte N05, Fn4
    .byte N05, En4
    .byte N05, Ds4
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W03
    .byte N14, Fs4
    .byte N13, Fs4
    .byte N05, Fn4
    .byte N23, Fs4
    .byte N14, Fs4
    .byte N96, En4
    .byte TIE, En4
    .byte W15
    .byte N15, Ds4
    .byte N02, Dn4
    .byte VOL, 56
    .byte N24, Bn3
    .byte TIE, Bn3
    .byte W03
    .byte N04, Bn3
    .byte N24, Dn4
    .byte N05, Ds4
    .byte N36, En4
    .byte TIE, En4
    .byte W01
    .byte N04, As4
    .byte N96, Bn4
    .byte TIE, Bn4
    .byte W09
    .byte N13, Bn4
    .byte N24, An4
    .byte TIE, An4
    .byte W03
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W03
    .byte N14, Fs4
    .byte N13, Gn4
    .byte N14, Fs4
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W03
    .byte N05, Cn4
    .byte N05, Bn3
    .byte N05, As3
    .byte N92, An3
    .byte TIE, An3
    .byte W03
    .byte N13, An3
    .byte N24, Fs3
    .byte TIE, Fs3
    .byte W03
    .byte N40, Gn3
    .byte TIE, Gn3
    .byte W01
    .byte N04, Ds4
    .byte N96, En4
    .byte TIE, En4
    .byte W09
    .byte N13, En4
    .byte N05, Ds4
    .byte N16, En4
    .byte N21, Fs4
    .byte N13, Gn4
    .byte N05, Fs4
    .byte N04, Gn4
    .byte N20, Fs4
    .byte N14, Dn4
    .byte N07, As3
    .byte N96, Bn3
    .byte TIE, Bn3
    .byte W06
    .byte N13, Bn3
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W03
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W03
    .byte N05, Ds4
    .byte N36, En4
    .byte TIE, En4
    .byte W01
    .byte N04, As4
    .byte N96, Bn4
    .byte TIE, Bn4
    .byte W09
    .byte N13, Bn4
    .byte N24, An4
    .byte TIE, An4
    .byte W03
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W03
    .byte N14, Fs4
    .byte N13, Gn4
    .byte N14, Fs4
    .byte N04, Gs4
    .byte N24, An4
    .byte N05, Gn4
    .byte N05, Fs4
    .byte N05, En4
    .byte N68, Dn4
    .byte N13, Dn4
    .byte N05, As3
    .byte N23, Bn3
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W03
    .byte N05, Ds4
    .byte N23, En4
    .byte N14, Dn4
    .byte N96, En4
    .byte TIE, En4
    .byte W12
    .byte N13, En4
    .byte N21, En4
    .byte N21, An4
    .byte N13, Gn4
    .byte N05, Fs4
    .byte N04, Gn4
    .byte N96, Fs4
    .byte TIE, Fs4
    .byte W96
    .byte W04
    .byte N13, Fs4
    .byte N96, En2
    .byte TIE, En2
    .byte W96
    .byte W96
    .byte W96
    .byte W40
    .byte W01
    .byte N08, En4
    .byte N07, Bn4
    .byte N07, An4
    .byte N07, En4
    .byte N08, Dn5
    .byte N07, An4
    .byte N07, Gn4
    .byte N07, Dn5
    .byte N08, Cn5
    .byte N07, Gn4
    .byte N07, Fn5
    .byte N07, Cn5
    .byte N08, As4
    .byte N07, Fn5
    .byte N07, Ds5
    .byte N07, As4
    .byte N08, Gs5
    .byte N07, Ds5
    .byte N07, An4
    .byte N07, Gs5
    .byte N08, Dn5
    .byte N07, An4
    .byte N07, Gn5
    .byte N07, Dn5
    .byte N08, Gn4
    .byte N07, Gn5
    .byte N07, Cn5
    .byte N07, Gn4
    .byte N08, Fs4
    .byte N07, Cn5
    .byte N07, Bn4
    .byte N07, Fs4
    .byte N08, En4
    .byte N07, Bn4
    .byte N07, An4
    .byte N07, En4
    .byte N08, Dn5
    .byte N07, An4
    .byte N07, Gn4
    .byte N07, Dn5
    .byte N08, Cn5
    .byte N07, Gn4
    .byte N07, Fn5
    .byte N07, Cn5
    .byte N08, As4
    .byte N07, Fn5
    .byte N07, Ds5
    .byte N07, As4
    .byte N08, Gs5
    .byte N07, Ds5
    .byte N07, An4
    .byte N07, Gs5
    .byte N08, Dn5
    .byte N07, An4
    .byte N07, Gn5
    .byte N07, Dn5
    .byte GOTO
    .word mus_tcg_grcastle_2_mainloop1

mus_tcg_grcastle_3:
	.byte KEYSH, mus_tcg_grcastle_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte VOICE, 9
    .byte VOL, 16
    .byte W13
    .byte N10, En2
    .byte W05
    .byte N10, En2
    .byte W04
    .byte W14
    .byte W13
    .byte W14
    .byte W13
    .byte N14, Dn2
    .byte N10, En2
    .byte W04
    .byte W14
    .byte N13, An2
    .byte N14, As2
    .byte N10, Bn2
    .byte W04
    .byte N14, Dn3
    .byte N13, Bn2
    .byte N14, An2
    .byte N13, Gn2
    .byte N10, En2
    .byte W05
    .byte N10, En2
    .byte W04
    .byte W14
    .byte W13
    .byte N24, En2
    .byte TIE, En2
    .byte W03
    .byte N14, Dn2
    .byte N10, En2
    .byte W04
    .byte W14
    .byte N13, As2
    .byte N14, An2
    .byte N13, Gn2
    .byte N14, An2
    .byte N13, Gn2
    .byte N14, Dn2
    .byte N13, Ds2
mus_tcg_grcastle_3_mainloop1:
    .byte N10, En2
    .byte W05
    .byte N10, En2
    .byte W04
    .byte W14
    .byte VOL, 32
    .byte N03, Bn2
    .byte W03
    .byte N02, Bn2
    .byte W04
    .byte N02, Bn2
    .byte W04
    .byte N24, Bn2
    .byte TIE, Bn2
    .byte W03
    .byte VOL, 16
    .byte N14, Dn2
    .byte N10, En2
    .byte W04
    .byte W14
    .byte VOL, 32
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte VOL, 16
    .byte N10, Bn2
    .byte W04
    .byte N14, An2
    .byte N13, Bn2
    .byte N14, Dn2
    .byte N13, Ds2
    .byte N10, En2
    .byte W05
    .byte N10, En2
    .byte W04
    .byte W14
    .byte VOL, 32
    .byte N03, Bn2
    .byte W03
    .byte N02, Bn2
    .byte W04
    .byte N02, Bn2
    .byte W04
    .byte N24, Bn2
    .byte TIE, Bn2
    .byte W03
    .byte VOL, 16
    .byte N14, Dn2
    .byte N10, En2
    .byte W04
    .byte W14
    .byte VOL, 32
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte VOL, 16
    .byte N10, Bn2
    .byte W04
    .byte N14, An2
    .byte N13, Bn2
    .byte N14, Dn2
    .byte N13, Ds2
    .byte N10, En2
    .byte W05
    .byte N10, En2
    .byte W04
    .byte W14
    .byte VOL, 32
    .byte N03, Bn2
    .byte W03
    .byte N02, Bn2
    .byte W04
    .byte N02, Bn2
    .byte W04
    .byte N24, Bn2
    .byte TIE, Bn2
    .byte W03
    .byte VOL, 16
    .byte N14, Dn2
    .byte N10, En2
    .byte W04
    .byte W14
    .byte VOL, 32
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte VOL, 16
    .byte N10, Bn2
    .byte W04
    .byte N14, An2
    .byte N13, Bn2
    .byte N14, Dn2
    .byte N13, Ds2
    .byte N10, En2
    .byte W05
    .byte N10, En2
    .byte W04
    .byte W14
    .byte VOL, 32
    .byte N03, Cn3
    .byte W02
    .byte N02, Cn3
    .byte W04
    .byte N02, Cn3
    .byte W04
    .byte N24, Fn3
    .byte TIE, Fn3
    .byte W03
    .byte VOL, 16
    .byte N14, Dn2
    .byte N10, En2
    .byte W04
    .byte W14
    .byte N07, Dn3
    .byte N07, En3
    .byte N14, Dn3
    .byte N13, Bn2
    .byte N14, An2
    .byte N13, Gn2
    .byte N14, Dn2
    .byte N13, Ds2
    .byte N10, En2
    .byte W05
    .byte N10, En2
    .byte W04
    .byte W14
    .byte VOL, 32
    .byte N03, Bn2
    .byte W03
    .byte N02, Bn2
    .byte W04
    .byte N02, Bn2
    .byte W04
    .byte N24, Bn2
    .byte TIE, Bn2
    .byte W03
    .byte VOL, 16
    .byte N14, Dn2
    .byte N10, En2
    .byte W04
    .byte W14
    .byte VOL, 32
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte VOL, 16
    .byte N10, Bn2
    .byte W04
    .byte N14, An2
    .byte N13, Bn2
    .byte N14, Dn2
    .byte N13, Ds2
    .byte N10, En2
    .byte W05
    .byte N10, En2
    .byte W04
    .byte W14
    .byte VOL, 32
    .byte N03, Bn2
    .byte W03
    .byte N02, Bn2
    .byte W04
    .byte N02, Bn2
    .byte W04
    .byte N24, Bn2
    .byte TIE, Bn2
    .byte W03
    .byte VOL, 16
    .byte N14, Dn2
    .byte N10, En2
    .byte W04
    .byte W14
    .byte VOL, 32
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte VOL, 16
    .byte N10, Bn2
    .byte W04
    .byte N14, An2
    .byte N13, Bn2
    .byte N14, Dn2
    .byte N13, Ds2
    .byte N10, En2
    .byte W05
    .byte N10, En2
    .byte W04
    .byte W14
    .byte W02
    .byte VOL, 32
    .byte N03, Bn2
    .byte W03
    .byte N02, Bn2
    .byte W04
    .byte N02, Bn2
    .byte W04
    .byte N24, Bn2
    .byte TIE, Bn2
    .byte W03
    .byte VOL, 16
    .byte N14, Dn2
    .byte N10, En2
    .byte W04
    .byte W14
    .byte VOL, 32
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte VOL, 16
    .byte N10, Bn2
    .byte W04
    .byte N14, An2
    .byte N13, Bn2
    .byte N14, Dn2
    .byte N13, Ds2
    .byte N10, En2
    .byte W05
    .byte N10, En2
    .byte W04
    .byte VOL, 32
    .byte N14, Bn2
    .byte N03, Bn2
    .byte W03
    .byte N02, Bn2
    .byte W04
    .byte N02, Bn2
    .byte W04
    .byte N24, Bn2
    .byte TIE, Bn2
    .byte W03
    .byte VOL, 16
    .byte N14, Dn2
    .byte N10, En2
    .byte W04
    .byte VOL, 32
    .byte N03, Bn2
    .byte W04
    .byte N02, Bn2
    .byte W04
    .byte N02, Bn2
    .byte W04
    .byte VOL, 16
    .byte N13, Bn2
    .byte N14, Dn3
    .byte N13, En3
    .byte N14, As2
    .byte N13, An2
    .byte N14, Gn2
    .byte N13, Dn2
    .byte N40, Cn2
    .byte TIE, Cn2
    .byte W01
    .byte N40, Gn2
    .byte N08, Bn2
    .byte N72, Cn3
    .byte TIE, Cn3
    .byte W02
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N24, Cn3
    .byte TIE, Cn3
    .byte W03
    .byte N40, Bn2
    .byte TIE, Bn2
    .byte W01
    .byte N40, Fs2
    .byte N04, An2
    .byte N08, As2
    .byte N72, Bn2
    .byte N24, Fs2
    .byte TIE, Fs2
    .byte W03
    .byte N24, Bn2
    .byte TIE, Bn2
    .byte W03
    .byte N40, An2
    .byte TIE, An2
    .byte W01
    .byte N40, En2
    .byte N05, Gn2
    .byte N04, Gs2
    .byte N20, An2
    .byte N14, An2
    .byte N40, Gn2
    .byte N24, Fs2
    .byte TIE, Fs2
    .byte W03
    .byte N24, Gn2
    .byte TIE, Gn2
    .byte W03
    .byte N40, En2
    .byte TIE, En2
    .byte W01
    .byte N04, An2
    .byte N04, As2
    .byte N32, Bn2
    .byte TIE, Bn2
    .byte W01
    .byte N05, Dn3
    .byte N04, Ds3
    .byte N32, En3
    .byte TIE, En3
    .byte W02
    .byte N04, As2
    .byte N10, Bn2
    .byte N14, En3
    .byte N13, Bn2
    .byte N24, En2
    .byte TIE, En2
    .byte W03
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N40, Cn2
    .byte TIE, Cn2
    .byte W01
    .byte N40, Gn2
    .byte N08, Bn2
    .byte N72, Cn3
    .byte TIE, Cn3
    .byte W02
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N24, Cn3
    .byte TIE, Cn3
    .byte W03
    .byte N40, Bn2
    .byte TIE, Bn2
    .byte W01
    .byte N40, Fs2
    .byte N04, An2
    .byte N08, As2
    .byte N72, Bn2
    .byte N24, Fs2
    .byte TIE, Fs2
    .byte W03
    .byte N24, Bn2
    .byte TIE, Bn2
    .byte W03
    .byte N40, Fn2
    .byte TIE, Fn2
    .byte W01
    .byte N40, Cn3
    .byte N09, Ds3
    .byte N08, En3
    .byte N24, Fn3
    .byte TIE, Fn3
    .byte W03
    .byte N40, Cn3
    .byte N24, Fn2
    .byte TIE, Fn2
    .byte W03
    .byte N24, Cn3
    .byte TIE, Cn3
    .byte W03
    .byte N40, Bn2
    .byte TIE, Bn2
    .byte W01
    .byte N40, Fs3
    .byte N09, An3
    .byte N08, As3
    .byte N96, Bn3
    .byte TIE, Bn3
    .byte W18
    .byte N12, As3
    .byte N02, An3
    .byte N96, En2
    .byte TIE, En2
    .byte W96
    .byte W96
    .byte W96
    .byte W96
    .byte W96
    .byte W84
    .byte VOL, 48
    .byte N80, En2
    .byte VOL, 16
    .byte N14, Dn2
    .byte N13, En2
    .byte W14
    .byte N04, Dn3
    .byte N04, Ds3
    .byte N07, En3
    .byte N14, Dn3
    .byte N13, Bn2
    .byte N14, As2
    .byte N13, An2
    .byte N14, Dn2
    .byte N13, Ds2
    .byte GOTO
    .word mus_tcg_grcastle_3_mainloop1

mus_tcg_grcastle_4:
	.byte KEYSH, mus_tcg_grcastle_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N17, Cn2
    .byte W10
    .byte N14, Fn2
    .byte N13, Cn2
    .byte N17, Dn2
    .byte W10
    .byte N14, Fn2
    .byte N13, Dn2
    .byte N14, Fn2
    .byte N13, Cn2
    .byte N14, Fn2
    .byte N13, Cn2
    .byte N17, Dn2
    .byte W10
    .byte N14, Cn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N14, Cn2
    .byte N13, Cn2
    .byte N14, Dn2
    .byte N13, Cn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N07, Dn2
    .byte N14, Dn2
    .byte N13, Dn2
    .byte N14, Fn2
    .byte N13, Dn2
    .byte N14, Dn2
    .byte N13, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N07, Dn2
    .byte N14, Dn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N05, Dn2
mus_tcg_grcastle_4_mainloop1:
    .byte N14, Cn2
    .byte N13, Cn2
    .byte N14, Fn2
    .byte N13, Cn2
    .byte N17, Dn2
    .byte W10
    .byte N14, Cn2
    .byte N13, Fn2
    .byte N14, Fn2
    .byte N13, Dn2
    .byte N14, Fn2
    .byte N13, Cn2
    .byte N17, Dn2
    .byte W10
    .byte N14, Cn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N14, Cn2
    .byte N13, Cn2
    .byte N14, Fn2
    .byte N13, Cn2
    .byte N17, Dn2
    .byte W10
    .byte N14, Cn2
    .byte N13, Fn2
    .byte N14, Fn2
    .byte N13, Dn2
    .byte N14, Fn2
    .byte N13, Cn2
    .byte N17, Dn2
    .byte W10
    .byte N14, Cn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N14, Cn2
    .byte N13, Cn2
    .byte N14, Fn2
    .byte N13, Cn2
    .byte N17, Dn2
    .byte W10
    .byte N14, Cn2
    .byte N13, Fn2
    .byte N14, Fn2
    .byte N13, Dn2
    .byte N14, Fn2
    .byte N13, Cn2
    .byte N17, Dn2
    .byte W10
    .byte N14, Cn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N14, Cn2
    .byte N13, Cn2
    .byte N14, Fn2
    .byte N13, Cn2
    .byte N17, Dn2
    .byte W10
    .byte N14, Cn2
    .byte N13, Fn2
    .byte N14, Fn2
    .byte N13, Dn2
    .byte N14, Dn2
    .byte N13, Cn2
    .byte N14, Dn2
    .byte N13, Dn2
    .byte N14, Cn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N14, Cn2
    .byte N13, Cn2
    .byte N14, Fn2
    .byte N13, Cn2
    .byte N17, Dn2
    .byte W10
    .byte N14, Cn2
    .byte N13, Fn2
    .byte N14, Fn2
    .byte N13, Dn2
    .byte N14, Fn2
    .byte N13, Cn2
    .byte N17, Dn2
    .byte W10
    .byte N14, Cn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N14, Cn2
    .byte N13, Cn2
    .byte N14, Fn2
    .byte N13, Cn2
    .byte N17, Dn2
    .byte W10
    .byte N14, Cn2
    .byte N13, Fn2
    .byte N14, Fn2
    .byte N13, Dn2
    .byte N14, Fn2
    .byte N13, Cn2
    .byte N17, Dn2
    .byte W10
    .byte N14, Cn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N14, Cn2
    .byte N13, Cn2
    .byte N14, Fn2
    .byte N13, Cn2
    .byte N17, Dn2
    .byte W10
    .byte N14, Cn2
    .byte N13, Fn2
    .byte N14, Fn2
    .byte N13, Dn2
    .byte N14, Fn2
    .byte N13, Cn2
    .byte N17, Dn2
    .byte W10
    .byte N14, Cn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N14, Cn2
    .byte N13, Cn2
    .byte N14, Fn2
    .byte N13, Cn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N07, Dn2
    .byte N14, Dn2
    .byte N13, Gn2
    .byte N14, Fn2
    .byte N13, Dn2
    .byte N14, Dn2
    .byte N05, Fn2
    .byte N05, Fn2
    .byte N05, Fn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N07, Dn2
    .byte N14, Dn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N14, Cn2
    .byte N13, Fn2
    .byte N14, Gn2
    .byte N07, Cn2
    .byte N07, Fn2
    .byte N14, Fn2
    .byte N13, Fn2
    .byte N14, Gn2
    .byte N05, Fn2
    .byte N05, Fn2
    .byte N05, Fn2
    .byte N14, Fn2
    .byte N13, Cn2
    .byte N14, Gn2
    .byte N07, Fn2
    .byte N07, Fn2
    .byte N14, Fn2
    .byte N13, Fn2
    .byte N14, Gn2
    .byte N05, Fn2
    .byte N05, Fn2
    .byte N05, Fn2
    .byte N14, Cn2
    .byte N13, Fn2
    .byte N14, Gn2
    .byte N07, Cn2
    .byte N07, Fn2
    .byte N14, Fn2
    .byte N13, Fn2
    .byte N14, Gn2
    .byte N05, Fn2
    .byte N05, Fn2
    .byte N05, Fn2
    .byte N14, Fn2
    .byte N13, Cn2
    .byte N14, Gn2
    .byte N07, Fn2
    .byte N07, Fn2
    .byte N14, Fn2
    .byte N13, Fn2
    .byte N14, Dn2
    .byte N05, Fn2
    .byte N05, Fn2
    .byte N05, Fn2
    .byte N14, Cn2
    .byte N13, Fn2
    .byte N14, Gn2
    .byte N07, Cn2
    .byte N07, Fn2
    .byte N14, Fn2
    .byte N13, Fn2
    .byte N14, Gn2
    .byte N05, Fn2
    .byte N05, Fn2
    .byte N05, Fn2
    .byte N14, Fn2
    .byte N13, Cn2
    .byte N14, Gn2
    .byte N07, Fn2
    .byte N07, Fn2
    .byte N14, Fn2
    .byte N13, Fn2
    .byte N14, Gn2
    .byte N05, Fn2
    .byte N05, Fn2
    .byte N05, Fn2
    .byte N14, Cn2
    .byte N13, Fn2
    .byte N14, Gn2
    .byte N07, Cn2
    .byte N07, Fn2
    .byte N14, Fn2
    .byte N13, Fn2
    .byte N14, Gn2
    .byte N05, Fn2
    .byte N05, Fn2
    .byte N05, Fn2
    .byte N14, Fn2
    .byte N13, Cn2
    .byte N14, Gn2
    .byte N07, Fn2
    .byte N07, Fn2
    .byte N14, Dn2
    .byte N05, Fn2
    .byte N05, Fn2
    .byte N05, Fn2
    .byte N14, Dn2
    .byte N13, Dn2
    .byte N14, Cn2
    .byte N13, Fn2
    .byte N14, Gn2
    .byte N07, Cn2
    .byte N07, Fn2
    .byte N14, Fn2
    .byte N13, Fn2
    .byte N14, Gn2
    .byte N05, Fn2
    .byte N05, Fn2
    .byte N05, Fn2
    .byte N14, Fn2
    .byte N13, Cn2
    .byte N14, Gn2
    .byte N07, Fn2
    .byte N07, Fn2
    .byte N14, Fn2
    .byte N13, Fn2
    .byte N14, Gn2
    .byte N05, Fn2
    .byte N05, Fn2
    .byte N05, Fn2
    .byte N14, Cn2
    .byte N13, Fn2
    .byte N14, Gn2
    .byte N07, Cn2
    .byte N07, Fn2
    .byte N14, Fn2
    .byte N13, Fn2
    .byte N14, Gn2
    .byte N05, Fn2
    .byte N05, Fn2
    .byte N05, Fn2
    .byte N14, Fn2
    .byte N13, Cn2
    .byte N14, Gn2
    .byte N07, Fn2
    .byte N07, Fn2
    .byte N14, Fn2
    .byte N13, Fn2
    .byte N14, Dn2
    .byte N05, Fn2
    .byte N05, Fn2
    .byte N05, Fn2
    .byte N14, Cn2
    .byte N13, Fn2
    .byte N14, Gn2
    .byte N07, Cn2
    .byte N07, Fn2
    .byte N14, Fn2
    .byte N13, Fn2
    .byte N14, Gn2
    .byte N05, Fn2
    .byte N05, Fn2
    .byte N05, Fn2
    .byte N14, Fn2
    .byte N13, Cn2
    .byte N14, Gn2
    .byte N07, Fn2
    .byte N07, Fn2
    .byte N14, Fn2
    .byte N13, Fn2
    .byte N14, Gn2
    .byte N05, Fn2
    .byte N05, Fn2
    .byte N05, Fn2
    .byte N14, Cn2
    .byte N13, Fn2
    .byte N14, Gn2
    .byte N07, Cn2
    .byte N07, Fn2
    .byte N14, Fn2
    .byte N13, Fn2
    .byte N14, Gn2
    .byte N05, Fn2
    .byte N05, Fn2
    .byte N05, Fn2
    .byte N14, Fn2
    .byte N13, Cn2
    .byte N14, Gn2
    .byte N07, Fn2
    .byte N07, Fn2
    .byte N14, Dn2
    .byte N13, Cn2
    .byte N14, Gn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N96, Dn2
    .byte TIE, Dn2
    .byte W06
    .byte W05
    .byte W17
    .byte W17
    .byte W17
    .byte W17
    .byte W17
    .byte W17
    .byte W05
    .byte W17
    .byte W17
    .byte W17
    .byte W17
    .byte W17
    .byte W17
    .byte W05
    .byte W17
    .byte W17
    .byte W17
    .byte W17
    .byte W17
    .byte W09
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N17, Cn2
    .byte W10
    .byte N14, Fn2
    .byte N13, Cn2
    .byte N17, Dn2
    .byte W10
    .byte N14, Cn2
    .byte N13, Fn2
    .byte N14, Fn2
    .byte N13, Dn2
    .byte N14, Fn2
    .byte N13, Cn2
    .byte N17, Dn2
    .byte W10
    .byte N14, Cn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N17, Cn2
    .byte W10
    .byte N14, Fn2
    .byte N13, Cn2
    .byte N17, Dn2
    .byte W10
    .byte N14, Cn2
    .byte N13, Dn2
    .byte N14, Cn2
    .byte N13, Dn2
    .byte N14, Dn2
    .byte N13, Dn2
    .byte N14, Dn2
    .byte N13, Dn2
    .byte N14, Dn2
    .byte N13, Cn2
    .byte GOTO
    .word mus_tcg_grcastle_4_mainloop1

@******************************************************@
	.align 2

mus_tcg_grcastle:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_grcastle_pri	@ Priority
	.byte mus_tcg_grcastle_rev	@ Reverb

	.word mus_tcg_grcastle_grp

	.word mus_tcg_grcastle_1
	.word mus_tcg_grcastle_2
	.word mus_tcg_grcastle_3
	.word mus_tcg_grcastle_4

	.end
