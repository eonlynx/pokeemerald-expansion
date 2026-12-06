	.include "MPlayDef.s"

	.equ mus_tcg_overworld_grp, voicegroup_tcg_gbc
	.equ mus_tcg_overworld_pri, 0
	.equ mus_tcg_overworld_rev, reverb_set+50
	.equ mus_tcg_overworld_mvl, 80
	.equ mus_tcg_overworld_key, 0
	.equ mus_tcg_overworld_tbs, 1

	.section .rodata
	.global mus_tcg_overworld
	.align 2

mus_tcg_overworld_1:
	.byte KEYSH, mus_tcg_overworld_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
    .byte VOL, 72
    .byte W28
    .byte N28, Cn4
    .byte N21, Cn4
    .byte N14, Fn4
    .byte VOL, 72
    .byte N14, Fn5
    .byte W14
    .byte VOL, 72
    .byte N28, Gn4
    .byte N14, Gn4
    .byte VOL, 72
    .byte N14, Fn5
    .byte W14
    .byte N05, Fn5
    .byte N04, Cn5
    .byte VOL, 72
    .byte N28, En4
    .byte N21, Gn4
    .byte VOL, 72
    .byte N14, Fn5
    .byte W28
    .byte VOL, 72
    .byte N28, Fn4
    .byte N21, Fn4
    .byte N14, An4
    .byte VOL, 72
    .byte N14, Fn5
    .byte W14
    .byte VOL, 72
    .byte N28, Gn4
    .byte N14, Gn4
    .byte VOL, 72
    .byte N14, Fn5
    .byte W14
    .byte N05, Fn5
    .byte N04, Cn5
    .byte VOL, 72
    .byte N28, An4
    .byte N21, Gn4
    .byte VOL, 72
    .byte N14, Fn5
mus_tcg_overworld_1_mainloop1:
    .byte VOL, 72
    .byte W28
    .byte N28, Cn4
    .byte N21, Cn4
    .byte N14, Fn4
    .byte VOL, 72
    .byte N14, Fn5
    .byte W14
    .byte VOL, 72
    .byte N28, Gn4
    .byte N14, Gn4
    .byte VOL, 72
    .byte N14, Fn5
    .byte W14
    .byte N05, Fn5
    .byte N04, Cn5
    .byte VOL, 72
    .byte N28, En4
    .byte N21, Gn4
    .byte VOL, 72
    .byte N14, Fn5
    .byte W28
    .byte VOL, 72
    .byte N28, Fn4
    .byte N21, Fn4
    .byte N14, An4
    .byte VOL, 72
    .byte N14, Fn5
    .byte W14
    .byte VOL, 72
    .byte N28, Gn4
    .byte N14, Gn4
    .byte VOL, 72
    .byte N14, Fn5
    .byte W14
    .byte N05, Fn5
    .byte N04, Cn5
    .byte VOL, 72
    .byte N28, An4
    .byte N21, Gn4
    .byte VOL, 72
    .byte N14, Fn5
    .byte VOL, 72
    .byte W28
    .byte N42, Cn4
    .byte N28, Cn4
    .byte VOL, 72
    .byte N14, Fn5
    .byte W21
    .byte VOL, 72
    .byte N32, Cn4
    .byte TIE, Cn4
    .byte W03
    .byte N28, Cn4
    .byte N28, Cn4
    .byte W28
    .byte N42, Cn4
    .byte N28, Cn4
    .byte VOL, 72
    .byte N14, Gn5
    .byte W21
    .byte VOL, 72
    .byte N32, Dn4
    .byte TIE, Dn4
    .byte W03
    .byte N28, Dn4
    .byte N28, Cn4
    .byte W28
    .byte N42, As3
    .byte N28, Dn4
    .byte VOL, 72
    .byte N14, Fn5
    .byte W21
    .byte VOL, 72
    .byte N32, Cn4
    .byte TIE, Cn4
    .byte W03
    .byte N28, Cn4
    .byte N28, As3
    .byte W28
    .byte N42, As3
    .byte N28, Cs4
    .byte VOL, 72
    .byte N14, Fn5
    .byte W21
    .byte VOL, 72
    .byte N32, Cs4
    .byte TIE, Cs4
    .byte W03
    .byte N28, Fn3
    .byte N28, As3
    .byte W28
    .byte N28, Cn4
    .byte N21, En4
    .byte N28, Cn4
    .byte VOL, 72
    .byte N14, Gn5
    .byte VOL, 48
    .byte N28, En4
    .byte N28, Fn4
    .byte N28, Gn4
    .byte N48, As4
    .byte TIE, As4
    .byte W01
    .byte VOL, 72
    .byte N28, Dn4
    .byte VOL, 48
    .byte N28, An4
    .byte VOL, 72
    .byte N21, An3
    .byte VOL, 72
    .byte N14, Fn5
    .byte W21
    .byte VOL, 72
    .byte N32, Dn4
    .byte TIE, Dn4
    .byte W03
    .byte N28, Dn4
    .byte N28, An3
    .byte W28
    .byte N28, As3
    .byte N21, Dn4
    .byte N28, As3
    .byte VOL, 72
    .byte N14, Fn5
    .byte W21
    .byte VOL, 72
    .byte N32, As3
    .byte TIE, As3
    .byte W03
    .byte N28, As3
    .byte N28, As3
    .byte W28
    .byte N28, As3
    .byte N21, Dn4
    .byte N28, As3
    .byte VOL, 72
    .byte N14, An4
    .byte W21
    .byte VOL, 72
    .byte N48, As3
    .byte TIE, As3
    .byte W01
    .byte N14, Dn4
    .byte N28, As3
    .byte W28
    .byte N42, Cn4
    .byte N28, Cn4
    .byte VOL, 72
    .byte N14, Fn5
    .byte W21
    .byte VOL, 72
    .byte N32, Cn4
    .byte TIE, Cn4
    .byte W03
    .byte N28, Cn4
    .byte N28, Cn4
    .byte W28
    .byte N42, Cn4
    .byte N28, Cn4
    .byte VOL, 72
    .byte N14, Gn5
    .byte W21
    .byte VOL, 72
    .byte N32, Dn4
    .byte TIE, Dn4
    .byte W03
    .byte VOICE, 2
    .byte VOL, 40
    .byte N14, Cn5
    .byte N14, Gn4
    .byte N14, En4
    .byte N14, Cn4
    .byte N14, Gn3
    .byte N14, En3
    .byte VOL, 72
    .byte W28
    .byte N42, As3
    .byte N28, Dn4
    .byte VOL, 72
    .byte N14, Fn5
    .byte W21
    .byte VOL, 72
    .byte N32, Cn4
    .byte TIE, Cn4
    .byte W03
    .byte N28, Cn4
    .byte N28, As3
    .byte W28
    .byte N42, As3
    .byte N28, Cs4
    .byte VOL, 72
    .byte N14, Fn5
    .byte W21
    .byte VOL, 72
    .byte N32, Cs4
    .byte TIE, Cs4
    .byte W03
    .byte N28, Cs4
    .byte N28, Cs4
    .byte W28
    .byte N28, Cn4
    .byte N21, An3
    .byte N28, Cn4
    .byte VOL, 72
    .byte N14, Gn5
    .byte W21
    .byte VOL, 72
    .byte N32, Cn4
    .byte TIE, Cn4
    .byte W03
    .byte N28, En4
    .byte N28, Cn4
    .byte W28
    .byte N48, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte N21, Bn3
    .byte VOL, 72
    .byte N14, Fn5
    .byte W21
    .byte VOL, 72
    .byte N32, Dn4
    .byte TIE, Dn4
    .byte W03
    .byte VOL, 48
    .byte N21, Dn5
    .byte N14, En5
    .byte N14, Fn5
    .byte VOL, 16
    .byte N21, Fn5
    .byte VOL, 48
    .byte N84, Fn5
    .byte VOL, 72
    .byte VOL, 72
    .byte N14, Fn5
    .byte W21
    .byte VOL, 72
    .byte N14, As3
    .byte VOL, 48
    .byte N28, As4
    .byte N28, Fn5
    .byte N68, Gn5
    .byte TIE, Gn5
    .byte W02
    .byte VOL, 72
    .byte N21, Dn4
    .byte N28, As3
    .byte VOL, 72
    .byte N14, Fn5
    .byte VOL, 48
    .byte N42, Cn5
    .byte VOL, 16
    .byte N14, Cn5
    .byte VOL, 72
    .byte N42, As4
    .byte VOL, 16
    .byte N14, As4
    .byte VOL, 72
    .byte W28
    .byte N28, Fn4
    .byte N21, Cn4
    .byte N14, Fn4
    .byte VOL, 72
    .byte N14, Fn5
    .byte W14
    .byte VOL, 72
    .byte N28, Gn4
    .byte N28, Gn4
    .byte VOL, 72
    .byte N05, Fn5
    .byte N04, Cn5
    .byte VOL, 72
    .byte N28, En4
    .byte N21, Gn4
    .byte VOL, 72
    .byte N14, Fn5
    .byte VOL, 72
    .byte W28
    .byte N28, An4
    .byte N21, Fn4
    .byte N14, An4
    .byte VOL, 72
    .byte N14, Fn5
    .byte W14
    .byte VOL, 72
    .byte N28, Gn4
    .byte N28, Gn4
    .byte VOL, 72
    .byte N05, Fn5
    .byte N04, Cn5
    .byte VOL, 72
    .byte N28, An4
    .byte N21, Gn4
    .byte VOL, 72
    .byte N14, Fn5
    .byte GOTO
    .word mus_tcg_overworld_1_mainloop1

mus_tcg_overworld_2:
	.byte KEYSH, mus_tcg_overworld_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
    .byte VOL, 80
    .byte W28
    .byte N28, Fn4
    .byte N21, Fn4
    .byte N14, An4
    .byte VOL, 80
    .byte N14, Cn5
    .byte W14
    .byte VOL, 72
    .byte N28, As4
    .byte N14, As4
    .byte VOL, 80
    .byte N14, Dn5
    .byte W21
    .byte VOL, 72
    .byte N28, Gn4
    .byte N28, As4
    .byte W28
    .byte N28, An4
    .byte N21, An4
    .byte N14, Cn5
    .byte VOL, 80
    .byte N14, Cn5
    .byte W14
    .byte VOL, 72
    .byte N28, As4
    .byte N14, As4
    .byte VOL, 80
    .byte N14, Dn5
    .byte W21
    .byte VOL, 72
    .byte N28, Cn5
    .byte N28, As4
    .byte W28
mus_tcg_overworld_2_mainloop1:
    .byte N28, Fn4
    .byte N21, Fn4
    .byte N14, An4
    .byte VOL, 80
    .byte N14, Cn5
    .byte W14
    .byte VOL, 72
    .byte N28, As4
    .byte N14, As4
    .byte VOL, 80
    .byte N14, Dn5
    .byte W21
    .byte VOL, 72
    .byte N28, Gn4
    .byte N28, As4
    .byte W28
    .byte N28, An4
    .byte N21, An4
    .byte N14, Cn5
    .byte VOL, 80
    .byte N14, Cn5
    .byte W14
    .byte VOL, 72
    .byte N28, As4
    .byte N14, As4
    .byte VOL, 80
    .byte N14, Dn5
    .byte W21
    .byte VOL, 72
    .byte N28, Cn5
    .byte N28, As4
    .byte VOICE, 5
    .byte VOL, 80
    .byte N42, An4
    .byte VOL, 24
    .byte N14, An4
    .byte VOL, 80
    .byte N42, Cn5
    .byte VOL, 24
    .byte N14, Cn5
    .byte VOL, 80
    .byte N28, Fn5
    .byte N12, En5
    .byte VOL, 24
    .byte N11, En5
    .byte VOL, 80
    .byte N28, Gn5
    .byte N12, Fn5
    .byte VOL, 24
    .byte N11, Fn5
    .byte VOL, 80
    .byte N90, Cn5
    .byte TIE, Cn5
    .byte W01
    .byte VOL, 24
    .byte N21, Cn5
    .byte VOL, 72
    .byte N32, En4
    .byte TIE, En4
    .byte W03
    .byte N28, En4
    .byte N28, En4
    .byte VOICE, 5
    .byte VOL, 80
    .byte VOL, 80
    .byte N42, Dn5
    .byte VOL, 24
    .byte N14, Dn5
    .byte VOL, 80
    .byte N42, Fn5
    .byte VOL, 24
    .byte N14, Fn5
    .byte VOL, 80
    .byte N28, An5
    .byte N12, Gn5
    .byte VOL, 24
    .byte N11, Gn5
    .byte VOL, 80
    .byte N28, Cn6
    .byte N12, As5
    .byte VOL, 24
    .byte N11, As5
    .byte VOL, 80
    .byte N90, Cs5
    .byte TIE, Cs5
    .byte W01
    .byte VOL, 24
    .byte N48, Cs5
    .byte TIE, Cs5
    .byte W01
    .byte VOL, 80
    .byte N28, Ds5
    .byte N12, Cs5
    .byte VOL, 24
    .byte N11, Cs5
    .byte VOL, 80
    .byte N48, Cn5
    .byte TIE, Cn5
    .byte W01
    .byte VOL, 24
    .byte N48, Cn5
    .byte TIE, Cn5
    .byte W01
    .byte VOL, 80
    .byte N28, Cn5
    .byte N28, Dn5
    .byte N28, En5
    .byte N48, Gn5
    .byte TIE, Gn5
    .byte W01
    .byte VOL, 24
    .byte N28, Gn5
    .byte VOL, 80
    .byte N32, Fn5
    .byte TIE, Fn5
    .byte W03
    .byte VOL, 24
    .byte N21, Fn5
    .byte VOL, 80
    .byte N28, Cn5
    .byte N48, An4
    .byte TIE, An4
    .byte W01
    .byte N68, As4
    .byte TIE, As4
    .byte W02
    .byte VOL, 24
    .byte N48, As4
    .byte TIE, As4
    .byte W01
    .byte VOL, 80
    .byte N28, As4
    .byte N28, Dn5
    .byte N28, Fn5
    .byte N28, An5
    .byte VOL, 24
    .byte N48, An5
    .byte TIE, An5
    .byte W01
    .byte VOL, 80
    .byte N28, Gn5
    .byte VOL, 24
    .byte N28, Gn5
    .byte VOL, 80
    .byte N28, En5
    .byte N28, Dn5
    .byte VOL, 24
    .byte N28, Dn5
    .byte VOL, 80
    .byte N21, En5
    .byte VOL, 24
    .byte N14, En5
    .byte VOL, 80
    .byte N68, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte VOL, 24
    .byte N28, Cn5
    .byte VOL, 80
    .byte N28, An4
    .byte N12, Cn5
    .byte VOL, 32
    .byte N11, Cn5
    .byte VOL, 80
    .byte N28, Gn5
    .byte N12, Fn5
    .byte VOL, 32
    .byte N11, Fn5
    .byte VOL, 80
    .byte N90, Cn5
    .byte TIE, Cn5
    .byte W01
    .byte VOL, 24
    .byte N48, Cn5
    .byte TIE, Cn5
    .byte W01
    .byte VOICE, 6
    .byte VOL, 40
    .byte N14, Gn5
    .byte N14, En5
    .byte N14, Cn5
    .byte N14, Gn4
    .byte N14, En4
    .byte N14, Cn4
    .byte VOICE, 5
    .byte VOL, 80
    .byte VOL, 80
    .byte N42, Dn5
    .byte VOL, 24
    .byte N14, Dn5
    .byte VOL, 80
    .byte N42, Fn5
    .byte VOL, 24
    .byte N14, Fn5
    .byte VOL, 80
    .byte N28, An5
    .byte N12, Gn5
    .byte VOL, 24
    .byte N11, Gn5
    .byte VOL, 80
    .byte N28, Cn6
    .byte N12, As5
    .byte VOL, 24
    .byte N11, As5
    .byte VOL, 80
    .byte N90, Cs5
    .byte TIE, Cs5
    .byte W01
    .byte VOL, 24
    .byte N48, Cs5
    .byte TIE, Cs5
    .byte W01
    .byte VOL, 80
    .byte N28, Ds5
    .byte N12, Cs5
    .byte VOL, 24
    .byte N11, Cs5
    .byte VOL, 80
    .byte N48, Cn5
    .byte TIE, Cn5
    .byte W01
    .byte VOL, 24
    .byte N48, Cn5
    .byte TIE, Cn5
    .byte W01
    .byte VOL, 80
    .byte N28, Cn5
    .byte N28, Dn5
    .byte N28, En5
    .byte N68, Fn5
    .byte TIE, Fn5
    .byte W02
    .byte VOL, 24
    .byte N90, Fn5
    .byte TIE, Fn5
    .byte W01
    .byte VOL, 80
    .byte N21, Fn5
    .byte N14, Gn5
    .byte N14, An5
    .byte VOL, 24
    .byte N21, An5
    .byte VOL, 80
    .byte N90, An5
    .byte TIE, An5
    .byte W01
    .byte VOL, 24
    .byte N28, An5
    .byte VOL, 80
    .byte N28, Dn5
    .byte N28, An5
    .byte N68, As5
    .byte TIE, As5
    .byte W02
    .byte VOL, 24
    .byte N48, As5
    .byte TIE, As5
    .byte W01
    .byte VOL, 80
    .byte N42, An5
    .byte VOL, 24
    .byte N14, An5
    .byte VOL, 80
    .byte N42, Gn5
    .byte VOL, 24
    .byte N14, Gn5
    .byte VOL, 72
    .byte N96, Fn5
    .byte TIE, Fn5
    .byte W96
    .byte W96
    .byte W68
    .byte W01
    .byte VOL, 24
    .byte N28, Fn5
    .byte VOL, 80
    .byte GOTO
    .word mus_tcg_overworld_2_mainloop1

mus_tcg_overworld_3:
	.byte KEYSH, mus_tcg_overworld_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte VOL, 16
    .byte VOICE, 9
    .byte N28, Fn2
    .byte N21, An4
    .byte N14, Cn3
    .byte N21, Fn3
    .byte N14, Cn3
    .byte W21
    .byte N14, Fn3
    .byte W21
    .byte N14, Fn3
    .byte W21
    .byte N14, Cn3
    .byte N21, Fn3
    .byte N14, Cn3
    .byte N21, Fn2
    .byte N14, Cn3
    .byte N28, Fn2
    .byte N21, Cn5
    .byte N14, Cn3
    .byte N21, Fn3
    .byte N14, Cn3
    .byte W21
    .byte N14, Fn3
    .byte W21
    .byte N14, Fn3
    .byte W21
    .byte N14, Cn3
    .byte N21, Fn3
    .byte N14, Cn3
    .byte N21, Fn2
    .byte N14, Cn3
mus_tcg_overworld_3_mainloop1:
    .byte N28, Fn2
    .byte N21, An4
    .byte N14, Cn3
    .byte N21, Fn3
    .byte N14, Cn3
    .byte W21
    .byte N14, Fn3
    .byte W21
    .byte N14, Fn3
    .byte W21
    .byte N14, Cn3
    .byte N21, Fn3
    .byte N14, Cn3
    .byte N21, Fn2
    .byte N14, Cn3
    .byte N28, Fn2
    .byte N21, Cn5
    .byte N14, Cn3
    .byte N21, Fn3
    .byte N14, Cn3
    .byte W21
    .byte N14, Fn3
    .byte W21
    .byte N14, Fn3
    .byte W21
    .byte N14, Cn3
    .byte N21, Fn3
    .byte N14, Cn3
    .byte N28, Fn2
    .byte N21, Fn2
    .byte W14
    .byte N21, Fn4
    .byte N14, Cn3
    .byte N14, Fn3
    .byte W14
    .byte N21, Fn4
    .byte W14
    .byte N14, Cn5
    .byte N14, Fn2
    .byte W14
    .byte N14, Gn4
    .byte N14, Fn2
    .byte W14
    .byte N14, Cn2
    .byte N21, Gn4
    .byte N14, Fn2
    .byte N21, Fn4
    .byte N14, Gn2
    .byte N21, An2
    .byte W14
    .byte N21, En4
    .byte N14, En3
    .byte N14, An3
    .byte W14
    .byte N21, En4
    .byte W14
    .byte N14, Cn5
    .byte N14, An2
    .byte W14
    .byte N14, En4
    .byte N14, An2
    .byte W14
    .byte N14, En2
    .byte N14, An2
    .byte W14
    .byte N14, En2
    .byte N21, An2
    .byte W14
    .byte N21, As2
    .byte W14
    .byte N21, Dn4
    .byte N14, Fn3
    .byte N14, As3
    .byte W14
    .byte N21, Fn4
    .byte W14
    .byte N14, Dn5
    .byte N14, As2
    .byte W14
    .byte N14, Dn4
    .byte N14, As2
    .byte W14
    .byte N14, Fn2
    .byte N21, Dn4
    .byte N14, As2
    .byte N21, Dn4
    .byte N14, Fn2
    .byte N21, As2
    .byte W14
    .byte N21, Cs4
    .byte N14, Fn3
    .byte N14, As3
    .byte W14
    .byte N21, Fn4
    .byte W14
    .byte N14, Cs5
    .byte N14, As2
    .byte W14
    .byte N14, Gn4
    .byte N14, As2
    .byte W14
    .byte N14, Fn2
    .byte N21, As3
    .byte N14, As2
    .byte N21, Cs4
    .byte N14, Fn2
    .byte N21, An2
    .byte W14
    .byte N21, En4
    .byte N14, An2
    .byte N21, Gn4
    .byte N14, En4
    .byte N14, En3
    .byte W14
    .byte N14, En5
    .byte N14, An2
    .byte W14
    .byte N14, An3
    .byte W21
    .byte N14, An2
    .byte N14, An3
    .byte N14, En3
    .byte N14, Cn3
    .byte N14, An2
    .byte W14
    .byte N14, An3
    .byte N21, Dn2
    .byte W14
    .byte N21, Fn4
    .byte N14, An2
    .byte N21, Dn3
    .byte N14, An2
    .byte N21, Dn4
    .byte N14, Cn5
    .byte N21, Dn2
    .byte N21, Fn4
    .byte W14
    .byte N14, An2
    .byte N21, Fn4
    .byte N14, Dn2
    .byte N21, Dn4
    .byte N14, An2
    .byte N21, Gn2
    .byte W14
    .byte N21, Dn4
    .byte N14, Gn2
    .byte N21, Fn4
    .byte N14, Dn4
    .byte N14, Dn3
    .byte W14
    .byte N14, As4
    .byte N14, Gn2
    .byte W14
    .byte N21, Dn4
    .byte W14
    .byte N14, Dn3
    .byte N21, Fn4
    .byte N14, Gn2
    .byte N21, Dn4
    .byte N14, Dn3
    .byte N21, Cn3
    .byte W14
    .byte N21, Dn4
    .byte N14, Gn2
    .byte N21, Fn4
    .byte N14, Dn4
    .byte N14, Cn2
    .byte W14
    .byte N14, Fn4
    .byte N14, Cn3
    .byte W14
    .byte N21, Dn4
    .byte W14
    .byte N14, En2
    .byte N14, Cn3
    .byte W14
    .byte N14, Fn4
    .byte N21, En4
    .byte N14, En2
    .byte N21, Fn2
    .byte W14
    .byte N21, Fn4
    .byte N14, Cn3
    .byte N14, Fn3
    .byte W14
    .byte N21, Fn4
    .byte W14
    .byte N14, Cn5
    .byte N14, Fn2
    .byte W14
    .byte N14, Gn4
    .byte N14, Fn2
    .byte W14
    .byte N14, Cn2
    .byte N21, Gn4
    .byte N14, Fn2
    .byte N21, Fn4
    .byte N14, Gn2
    .byte N21, An2
    .byte W14
    .byte N21, En4
    .byte N14, En3
    .byte N14, An3
    .byte W14
    .byte N21, En4
    .byte W14
    .byte N14, Cn5
    .byte N14, An2
    .byte W14
    .byte N14, En4
    .byte N14, An2
    .byte W14
    .byte N14, En2
    .byte N14, An2
    .byte W14
    .byte N14, En2
    .byte N21, An2
    .byte W14
    .byte N21, As2
    .byte W14
    .byte N21, Dn4
    .byte N14, Fn3
    .byte N14, As3
    .byte W14
    .byte N21, Fn4
    .byte W14
    .byte N14, Dn5
    .byte N14, As2
    .byte W14
    .byte N14, Dn4
    .byte N14, As2
    .byte W14
    .byte N14, Fn2
    .byte N21, Dn4
    .byte N14, As2
    .byte N21, Dn4
    .byte N14, Cn3
    .byte N21, Cs3
    .byte W14
    .byte N21, Cs4
    .byte N14, Gs2
    .byte N14, Cs3
    .byte W14
    .byte N21, Fn4
    .byte W14
    .byte N14, Cs5
    .byte N14, Cs3
    .byte W14
    .byte N14, Gn4
    .byte N14, Cs3
    .byte W14
    .byte N14, Gs2
    .byte N21, Gn4
    .byte N14, Cs3
    .byte N21, Fn4
    .byte N14, Gs2
    .byte N21, Cn3
    .byte W14
    .byte N21, En4
    .byte N14, Gn3
    .byte N21, Cn4
    .byte N14, En4
    .byte N14, En3
    .byte W14
    .byte N14, En5
    .byte N14, Cn3
    .byte W14
    .byte N21, En4
    .byte W14
    .byte N14, Gn2
    .byte N21, Gn4
    .byte N14, Cn3
    .byte N21, En4
    .byte N14, Gn2
    .byte N21, Bn2
    .byte W14
    .byte N21, Fn4
    .byte N14, Fn3
    .byte N21, Bn3
    .byte N14, Fn3
    .byte N21, Dn4
    .byte N14, Dn5
    .byte N21, Bn2
    .byte N21, Fn4
    .byte W14
    .byte N14, Fn3
    .byte N21, Bn3
    .byte N14, Fn3
    .byte N21, Bn2
    .byte W14
    .byte N21, As2
    .byte W14
    .byte N21, Dn4
    .byte N14, Fn3
    .byte N21, As3
    .byte N14, Fn3
    .byte N21, Fn4
    .byte N14, Dn5
    .byte N14, As2
    .byte W14
    .byte N14, Dn4
    .byte N14, As2
    .byte W21
    .byte N21, As2
    .byte N14, Fn3
    .byte N14, As3
    .byte W21
    .byte N21, Cn3
    .byte W14
    .byte N21, Dn4
    .byte N14, Gn2
    .byte N21, Fn4
    .byte N14, Dn4
    .byte N14, Cn2
    .byte W14
    .byte N14, Dn5
    .byte N14, Cn3
    .byte W14
    .byte N21, Dn4
    .byte W14
    .byte N14, En2
    .byte N14, Cn3
    .byte N14, Gn2
    .byte N14, En2
    .byte N14, Cn2
    .byte W14
    .byte N14, En2
    .byte N28, Fn2
    .byte N21, An4
    .byte N14, Cn3
    .byte N21, Fn4
    .byte N14, An4
    .byte N14, Cn5
    .byte W14
    .byte N21, As4
    .byte W14
    .byte N14, As4
    .byte N14, Dn5
    .byte W21
    .byte N21, Gn4
    .byte N14, Cn3
    .byte N21, As4
    .byte N14, Cn5
    .byte N28, Fn2
    .byte N21, Cn5
    .byte N14, Cn3
    .byte N21, An4
    .byte N14, Cn5
    .byte N14, Cn5
    .byte W14
    .byte N21, As4
    .byte W14
    .byte N14, As4
    .byte N14, Dn5
    .byte W21
    .byte N21, Cn5
    .byte N14, Cn3
    .byte N21, As4
    .byte N14, Cn3
    .byte GOTO
    .word mus_tcg_overworld_3_mainloop1

mus_tcg_overworld_4:
	.byte KEYSH, mus_tcg_overworld_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
    .byte N28, Cn2
    .byte N21, Fn2
    .byte N14, Cn2
    .byte N28, Dn2
    .byte N21, Fn2
    .byte N14, Gn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N28, Fn2
    .byte N28, Dn2
    .byte N21, Fn2
    .byte N14, Gn2
    .byte N28, Cn2
    .byte N21, Fn2
    .byte N14, Cn2
    .byte N28, Dn2
    .byte N21, Fn2
    .byte N14, Gn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N28, Fn2
    .byte N14, Dn2
    .byte N14, Fn2
    .byte N14, Fn2
    .byte N21, Fn2
    .byte N14, Gn2
mus_tcg_overworld_4_mainloop1:
    .byte N28, Cn2
    .byte N21, Fn2
    .byte N14, Cn2
    .byte N28, Dn2
    .byte N21, Fn2
    .byte N14, Gn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N28, Fn2
    .byte N28, Dn2
    .byte N21, Fn2
    .byte N14, Gn2
    .byte N28, Cn2
    .byte N21, Fn2
    .byte N14, Cn2
    .byte N28, Dn2
    .byte N21, Fn2
    .byte N14, Gn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N28, Fn2
    .byte N14, Dn2
    .byte N14, Fn2
    .byte N14, Fn2
    .byte N28, Dn2
    .byte N28, Cn2
    .byte N21, Fn2
    .byte N14, Cn2
    .byte N28, Dn2
    .byte N21, Fn2
    .byte N14, Gn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N28, Fn2
    .byte N28, Dn2
    .byte N21, Fn2
    .byte N14, Gn2
    .byte N28, Cn2
    .byte N21, Fn2
    .byte N14, Cn2
    .byte N28, Dn2
    .byte N21, Fn2
    .byte N14, Gn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N28, Fn2
    .byte N14, Dn2
    .byte N14, Fn2
    .byte N14, Fn2
    .byte N21, Fn2
    .byte N14, Gn2
    .byte N28, Cn2
    .byte N21, Fn2
    .byte N14, Cn2
    .byte N28, Dn2
    .byte N21, Fn2
    .byte N14, Gn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N28, Fn2
    .byte N28, Dn2
    .byte N21, Fn2
    .byte N14, Gn2
    .byte N28, Cn2
    .byte N21, Fn2
    .byte N14, Cn2
    .byte N28, Dn2
    .byte N21, Fn2
    .byte N14, Gn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N28, Fn2
    .byte N14, Dn2
    .byte N14, Fn2
    .byte N14, Fn2
    .byte N21, Fn2
    .byte N14, Gn2
    .byte N28, Cn2
    .byte N21, Fn2
    .byte N14, Cn2
    .byte N28, Dn2
    .byte N21, Fn2
    .byte N14, Gn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N28, Fn2
    .byte N28, Dn2
    .byte N21, Fn2
    .byte N14, Gn2
    .byte N28, Cn2
    .byte N21, Fn2
    .byte N14, Cn2
    .byte N28, Dn2
    .byte N21, Fn2
    .byte N14, Gn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N28, Fn2
    .byte N14, Dn2
    .byte N14, Fn2
    .byte N14, Fn2
    .byte N21, Fn2
    .byte N14, Gn2
    .byte N28, Cn2
    .byte N21, Fn2
    .byte N14, Cn2
    .byte N28, Dn2
    .byte N21, Fn2
    .byte N14, Gn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N28, Fn2
    .byte N28, Dn2
    .byte N21, Fn2
    .byte N14, Gn2
    .byte N28, Cn2
    .byte N21, Fn2
    .byte N14, Cn2
    .byte N28, Dn2
    .byte N21, Fn2
    .byte N14, Gn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N28, Fn2
    .byte N14, Dn2
    .byte N14, Fn2
    .byte N14, Fn2
    .byte N21, Dn2
    .byte N14, Dn2
    .byte N28, Cn2
    .byte N21, Fn2
    .byte N14, Cn2
    .byte N28, Dn2
    .byte N21, Fn2
    .byte N14, Gn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N28, Fn2
    .byte N28, Dn2
    .byte N21, Fn2
    .byte N14, Gn2
    .byte N28, Cn2
    .byte N21, Fn2
    .byte N14, Cn2
    .byte N28, Dn2
    .byte N21, Fn2
    .byte N14, Gn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N28, Fn2
    .byte N14, Dn2
    .byte N14, Fn2
    .byte N14, Fn2
    .byte N21, Fn2
    .byte N14, Gn2
    .byte N28, Cn2
    .byte N21, Fn2
    .byte N14, Cn2
    .byte N28, Dn2
    .byte N21, Fn2
    .byte N14, Gn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N28, Fn2
    .byte N28, Dn2
    .byte N21, Fn2
    .byte N14, Gn2
    .byte N28, Cn2
    .byte N21, Fn2
    .byte N14, Cn2
    .byte N28, Dn2
    .byte N21, Fn2
    .byte N14, Gn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N28, Fn2
    .byte N14, Dn2
    .byte N14, Fn2
    .byte N14, Fn2
    .byte N21, Fn2
    .byte N14, Gn2
    .byte N28, Cn2
    .byte N21, Fn2
    .byte N14, Cn2
    .byte N28, Dn2
    .byte N21, Fn2
    .byte N14, Gn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N28, Fn2
    .byte N28, Dn2
    .byte N21, Fn2
    .byte N14, Gn2
    .byte N28, Cn2
    .byte N21, Fn2
    .byte N14, Cn2
    .byte N28, Dn2
    .byte N21, Fn2
    .byte N14, Gn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N28, Fn2
    .byte N14, Dn2
    .byte N14, Fn2
    .byte N14, Fn2
    .byte N21, Fn2
    .byte N14, Gn2
    .byte N28, Cn2
    .byte N21, Fn2
    .byte N14, Cn2
    .byte N28, Dn2
    .byte N21, Fn2
    .byte N14, Gn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N28, Fn2
    .byte N28, Dn2
    .byte N21, Fn2
    .byte N14, Gn2
    .byte N28, Cn2
    .byte N21, Fn2
    .byte N14, Cn2
    .byte N28, Dn2
    .byte N21, Fn2
    .byte N14, Gn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N28, Fn2
    .byte N14, Dn2
    .byte N14, Fn2
    .byte N14, Fn2
    .byte N21, Dn2
    .byte N14, Dn2
    .byte N28, Cn2
    .byte N21, Fn2
    .byte N14, Cn2
    .byte N28, Dn2
    .byte N21, Fn2
    .byte N14, Gn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N28, Fn2
    .byte N28, Dn2
    .byte N21, Fn2
    .byte N14, Gn2
    .byte N28, Cn2
    .byte N21, Fn2
    .byte N14, Cn2
    .byte N28, Dn2
    .byte N21, Fn2
    .byte N14, Gn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N28, Fn2
    .byte N14, Dn2
    .byte N14, Fn2
    .byte N14, Fn2
    .byte N21, Fn2
    .byte N14, Gn2
    .byte GOTO
    .word mus_tcg_overworld_4_mainloop1

@******************************************************@
	.align 2

mus_tcg_overworld:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_overworld_pri	@ Priority
	.byte mus_tcg_overworld_rev	@ Reverb

	.word mus_tcg_overworld_grp

	.word mus_tcg_overworld_1
	.word mus_tcg_overworld_2
	.word mus_tcg_overworld_3
	.word mus_tcg_overworld_4

	.end
