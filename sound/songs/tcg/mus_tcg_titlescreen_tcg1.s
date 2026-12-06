	.include "MPlayDef.s"

	.equ mus_tcg_titlescreen_tcg1_grp, voicegroup_tcg_gbc
	.equ mus_tcg_titlescreen_tcg1_pri, 0
	.equ mus_tcg_titlescreen_tcg1_rev, reverb_set+50
	.equ mus_tcg_titlescreen_tcg1_mvl, 80
	.equ mus_tcg_titlescreen_tcg1_key, 0
	.equ mus_tcg_titlescreen_tcg1_tbs, 1

	.section .rodata
	.global mus_tcg_titlescreen_tcg1
	.align 2

mus_tcg_titlescreen_tcg1_1:
	.byte KEYSH, mus_tcg_titlescreen_tcg1_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
    .byte VOL, 80
    .byte N14, Gn4
    .byte VOL, 24
    .byte N14, Gn4
    .byte W14
    .byte VOL, 80
    .byte N14, Fn4
    .byte N28, En4
    .byte VOL, 24
    .byte N14, En4
    .byte VOL, 80
    .byte N28, Gn4
    .byte VOL, 24
    .byte N14, Gn4
    .byte VOL, 80
    .byte N42, Dn5
    .byte VOL, 24
    .byte N14, Dn5
    .byte VOL, 104
    .byte N21, Cn5
    .byte N76, Gn4
    .byte TIE, Gn4
    .byte W01
    .byte VOL, 24
    .byte N21, Gn4
    .byte VOL, 104
    .byte N14, En4
    .byte VOL, 24
    .byte N14, En4
    .byte W14
    .byte VOL, 80
    .byte N14, Gn4
    .byte N42, Gn4
    .byte VOL, 24
    .byte N14, Gn4
    .byte VOL, 80
    .byte N21, Fn4
    .byte N21, Fn4
    .byte N06, En4
    .byte N05, Fn4
    .byte N06, En4
    .byte N14, Dn4
    .byte VOL, 24
    .byte N14, Dn4
    .byte VOL, 80
    .byte N14, Cn4
    .byte VOL, 24
    .byte N14, Cn4
    .byte VOL, 80
    .byte N84, Dn4
    .byte VOL, 24
    .byte N14, Dn4
    .byte VOL, 104
    .byte N14, Gn4
    .byte VOL, 24
    .byte N14, Gn4
    .byte W14
    .byte VOL, 80
    .byte N14, Fn4
    .byte N28, En4
    .byte VOL, 24
    .byte N14, En4
    .byte VOL, 80
    .byte N28, Gn4
    .byte VOL, 24
    .byte N14, Gn4
    .byte VOL, 80
    .byte N42, Dn5
    .byte VOL, 24
    .byte N14, Dn5
    .byte VOL, 104
    .byte N21, En5
    .byte N60, Gn4
    .byte TIE, Gn4
    .byte W03
    .byte VOL, 24
    .byte N21, Gn4
    .byte VOL, 104
    .byte N21, En4
    .byte N21, Fn4
    .byte N21, Gn4
    .byte N28, Gs4
    .byte VOL, 24
    .byte N14, Gs4
    .byte VOL, 104
    .byte N28, Cn5
    .byte VOL, 24
    .byte N14, Cn5
    .byte VOL, 80
    .byte N42, Dn5
    .byte VOL, 24
    .byte N14, Dn5
    .byte VOL, 104
    .byte N21, Cn5
    .byte N68, Gn5
    .byte TIE, Gn5
    .byte W02
    .byte VOL, 24
    .byte N14, Gn5
    .byte VOL, 104
    .byte N21, Fn5
    .byte N21, Cn5
    .byte N21, Dn5
    .byte N76, En5
    .byte TIE, En5
    .byte W01
    .byte VOL, 24
    .byte N21, En5
    .byte VOL, 80
    .byte N14, En5
    .byte VOL, 24
    .byte N14, En5
    .byte W14
    .byte VOL, 80
    .byte N14, En5
    .byte N76, En5
    .byte TIE, En5
    .byte W01
    .byte VOL, 24
    .byte N21, En5
    .byte VOL, 80
    .byte N14, En5
    .byte VOL, 24
    .byte N14, En5
    .byte W14
    .byte VOL, 80
    .byte N14, En5
    .byte N90, En5
    .byte TIE, En5
    .byte W01
    .byte VOL, 24
    .byte N21, En5
    .byte VOL, 80
    .byte N14, Dn5
    .byte N14, Cn5
    .byte N14, Dn5
    .byte VOL, 24
    .byte N14, Dn5
    .byte W14
    .byte VOL, 80
    .byte N14, Gn5
    .byte N60, Gn5
    .byte TIE, Gn5
    .byte W03
    .byte VOL, 24
    .byte N21, Gn5
    .byte VOL, 80
    .byte N06, Gn5
    .byte N05, Gn5
    .byte N06, Gn5
    .byte N68, Gn5
    .byte TIE, Gn5
    .byte W02
    .byte VOL, 24
    .byte N14, Gn5
    .byte VOL, 80
    .byte N21, Fn5
    .byte N21, Cn5
    .byte N21, Dn5
    .byte N76, En5
    .byte TIE, En5
    .byte W01
    .byte VOL, 24
    .byte N21, En5
    .byte VOL, 80
    .byte N14, Cn5
    .byte VOL, 24
    .byte N14, Cn5
    .byte W14
    .byte VOL, 80
    .byte N14, En5
    .byte N48, En5
    .byte TIE, En5
    .byte W01
    .byte VOL, 24
    .byte N21, En5
    .byte VOL, 80
    .byte N28, Dn5
    .byte VOL, 24
    .byte N14, Dn5
    .byte VOL, 80
    .byte N28, Cn5
    .byte VOL, 24
    .byte N14, Cn5
    .byte VOL, 80
    .byte N48, Cn5
    .byte TIE, Cn5
    .byte W01
    .byte VOL, 24
    .byte N21, Cn5
    .byte VOL, 80
    .byte N42, Bn4
    .byte VOL, 24
    .byte N21, Bn4
    .byte VOL, 80
    .byte N14, Cn5
    .byte N96, Cn5
    .byte TIE, Cn5
    .byte W92
    .byte W01
    .byte VOL, 24
    .byte N60, Cn5
    .byte TIE, Cn5
    .byte W03
    .byte FINE

mus_tcg_titlescreen_tcg1_2:
	.byte KEYSH, mus_tcg_titlescreen_tcg1_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
    .byte VOL, 64
    .byte N14, Bn3
    .byte VOL, 16
    .byte N14, Bn3
    .byte W14
    .byte VOL, 64
    .byte N14, Dn4
    .byte N28, Cn4
    .byte VOL, 16
    .byte N14, Cn4
    .byte VOL, 64
    .byte N28, En4
    .byte W14
    .byte N42, Gn4
    .byte W14
    .byte N21, Gn4
    .byte N76, En4
    .byte TIE, En4
    .byte W01
    .byte W21
    .byte N14, Cn4
    .byte W21
    .byte N14, En4
    .byte N42, Fn4
    .byte W14
    .byte N21, Cn4
    .byte N21, Cn4
    .byte N21, Cn4
    .byte N14, Gn3
    .byte W14
    .byte N14, En3
    .byte W14
    .byte N32, Fn3
    .byte TIE, Fn3
    .byte W03
    .byte N14, An3
    .byte W21
    .byte N14, Cn4
    .byte N28, Bn3
    .byte W14
    .byte N14, Bn3
    .byte W21
    .byte N14, Dn4
    .byte N28, Cn4
    .byte VOL, 16
    .byte N14, Cn4
    .byte VOL, 64
    .byte N28, En4
    .byte W14
    .byte N42, Gn4
    .byte W14
    .byte N21, Gn4
    .byte N60, En4
    .byte TIE, En4
    .byte W03
    .byte W21
    .byte N21, Cn4
    .byte N21, Dn4
    .byte N21, En4
    .byte N28, Fn4
    .byte W14
    .byte N28, Gs4
    .byte W14
    .byte N42, Gs4
    .byte W14
    .byte N21, Fn4
    .byte N68, Gs4
    .byte TIE, Gs4
    .byte W02
    .byte W14
    .byte N21, Gs4
    .byte N21, Fn4
    .byte N21, Gs4
    .byte N76, Cn5
    .byte TIE, Cn5
    .byte W01
    .byte W21
    .byte N14, An4
    .byte VOL, 16
    .byte N14, An4
    .byte W14
    .byte VOL, 64
    .byte N14, Cn5
    .byte N76, Bn4
    .byte TIE, Bn4
    .byte W01
    .byte W21
    .byte N14, Gn4
    .byte VOL, 16
    .byte N14, Gn4
    .byte W14
    .byte VOL, 64
    .byte N14, Bn4
    .byte N90, An4
    .byte TIE, An4
    .byte W01
    .byte VOL, 16
    .byte N21, An4
    .byte VOL, 64
    .byte N14, Bn4
    .byte N14, An4
    .byte N14, Bn4
    .byte VOL, 16
    .byte N14, Bn4
    .byte W14
    .byte VOL, 64
    .byte N14, Dn5
    .byte N60, Dn5
    .byte TIE, Dn5
    .byte W03
    .byte W21
    .byte N06, Dn5
    .byte N05, Dn5
    .byte N06, Dn5
    .byte N68, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte W14
    .byte N21, Cn5
    .byte N21, Gs4
    .byte N21, Gs4
    .byte N76, Gn4
    .byte TIE, Gn4
    .byte W01
    .byte W21
    .byte N14, Gn4
    .byte W21
    .byte N14, Gn4
    .byte N48, An4
    .byte TIE, An4
    .byte W01
    .byte W21
    .byte N28, Fs4
    .byte W14
    .byte N28, An4
    .byte W14
    .byte N48, Fn4
    .byte TIE, Fn4
    .byte W01
    .byte W21
    .byte N42, Fn4
    .byte W21
    .byte N14, Fn4
    .byte N56, Fn4
    .byte W14
    .byte N15, Fn4
    .byte W06
    .byte N14, Dn4
    .byte W06
    .byte N15, Fn4
    .byte W06
    .byte N60, En4
    .byte TIE, En4
    .byte W03
    .byte VOL, 16
    .byte N60, En4
    .byte TIE, En4
    .byte W03
    .byte FINE

mus_tcg_titlescreen_tcg1_3:
	.byte KEYSH, mus_tcg_titlescreen_tcg1_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte VOICE, 12
    .byte VOL, 16
    .byte W32
    .byte W03
    .byte N32, Cn3
    .byte TIE, Cn3
    .byte W03
    .byte N32, Cn3
    .byte TIE, Cn3
    .byte W03
    .byte N32, Bn2
    .byte TIE, Bn2
    .byte W03
    .byte N32, Bn2
    .byte TIE, Bn2
    .byte W03
    .byte N32, An2
    .byte TIE, An2
    .byte W03
    .byte N32, An2
    .byte TIE, An2
    .byte W03
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W03
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W03
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W03
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W03
    .byte N32, En2
    .byte TIE, En2
    .byte W03
    .byte N32, En2
    .byte TIE, En2
    .byte W03
    .byte N32, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N32, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W03
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W03
    .byte N32, Cn3
    .byte TIE, Cn3
    .byte W03
    .byte N32, Cn3
    .byte TIE, Cn3
    .byte W03
    .byte N32, Bn2
    .byte TIE, Bn2
    .byte W03
    .byte N32, Bn2
    .byte TIE, Bn2
    .byte W03
    .byte N32, An2
    .byte TIE, An2
    .byte W03
    .byte N32, An2
    .byte TIE, An2
    .byte W03
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W03
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W03
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W03
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W03
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W03
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W03
    .byte N32, As2
    .byte TIE, As2
    .byte W03
    .byte N32, As2
    .byte TIE, As2
    .byte W03
    .byte N32, As2
    .byte TIE, As2
    .byte W03
    .byte N32, As2
    .byte TIE, As2
    .byte W03
    .byte N21, An2
    .byte N21, An2
    .byte W21
    .byte N14, An2
    .byte N14, An2
    .byte N21, An2
    .byte N21, An2
    .byte W21
    .byte N14, An2
    .byte N14, An2
    .byte N21, Gn2
    .byte N21, Gn2
    .byte W21
    .byte N14, Gn2
    .byte N14, Gn2
    .byte N21, Gn2
    .byte N21, Gn2
    .byte W21
    .byte N14, Gn2
    .byte N14, Gn2
    .byte N21, Fn2
    .byte N21, Fn2
    .byte W21
    .byte N14, Fn2
    .byte N14, Fn2
    .byte N21, Fn2
    .byte N21, Fn2
    .byte W21
    .byte N14, Fn2
    .byte N14, Fn2
    .byte N21, En2
    .byte N21, En2
    .byte W21
    .byte N14, En2
    .byte N14, En2
    .byte N21, En2
    .byte N21, En2
    .byte W21
    .byte N14, En2
    .byte N14, En2
    .byte N32, Gs2
    .byte TIE, Gs2
    .byte W03
    .byte N32, Gs2
    .byte TIE, Gs2
    .byte W03
    .byte N32, Gs2
    .byte TIE, Gs2
    .byte W03
    .byte N32, Gs2
    .byte TIE, Gs2
    .byte W03
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W03
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W03
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W03
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W03
    .byte N32, Fs2
    .byte TIE, Fs2
    .byte W03
    .byte N32, Fs2
    .byte TIE, Fs2
    .byte W03
    .byte N32, Fs2
    .byte TIE, Fs2
    .byte W03
    .byte N32, Fs2
    .byte TIE, Fs2
    .byte W03
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W03
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W03
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W03
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W03
    .byte N32, Cn3
    .byte TIE, Cn3
    .byte W03
    .byte N32, Cn3
    .byte TIE, Cn3
    .byte W03
    .byte N21, Cn3
    .byte N20, Gn2
    .byte N21, Gn2
    .byte N60, Cn2
    .byte TIE, Cn2
    .byte W03
    .byte FINE

mus_tcg_titlescreen_tcg1_4:
	.byte KEYSH, mus_tcg_titlescreen_tcg1_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
    .byte W32
    .byte W03
    .byte N21, Dn2
    .byte N21, En2
    .byte N21, Dn2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N21, Dn2
    .byte N21, En2
    .byte N21, Dn2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N21, Dn2
    .byte N21, En2
    .byte N21, Dn2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N21, Dn2
    .byte N21, En2
    .byte N21, Dn2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N21, Dn2
    .byte N21, En2
    .byte N21, Dn2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N21, Dn2
    .byte N21, En2
    .byte N21, Dn2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N21, Dn2
    .byte N21, En2
    .byte N21, Dn2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N21, Dn2
    .byte N21, En2
    .byte N21, Dn2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N21, Dn2
    .byte N21, En2
    .byte N21, Dn2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N21, Dn2
    .byte N21, En2
    .byte N21, Dn2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N21, Dn2
    .byte N21, En2
    .byte N21, Dn2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N21, Dn2
    .byte N21, En2
    .byte N21, Dn2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N21, Dn2
    .byte N21, En2
    .byte N21, Dn2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N21, Dn2
    .byte N21, En2
    .byte N21, Dn2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N21, Dn2
    .byte N21, En2
    .byte N21, Dn2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N21, Dn2
    .byte N21, En2
    .byte N21, Dn2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N21, Dn2
    .byte N21, Dn2
    .byte W21
    .byte N05, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N21, Dn2
    .byte N21, Dn2
    .byte W21
    .byte N05, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N21, Dn2
    .byte N21, Dn2
    .byte W21
    .byte N05, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N21, Dn2
    .byte N21, Dn2
    .byte W21
    .byte N05, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N21, Dn2
    .byte N21, Dn2
    .byte W21
    .byte N05, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N21, Dn2
    .byte N21, Dn2
    .byte W21
    .byte N05, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N21, Dn2
    .byte N21, Dn2
    .byte W21
    .byte N05, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N21, Dn2
    .byte N21, Dn2
    .byte W21
    .byte N05, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N21, Dn2
    .byte N21, En2
    .byte N21, Dn2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N21, Dn2
    .byte N21, En2
    .byte N21, Dn2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N21, Dn2
    .byte N21, En2
    .byte N21, Dn2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N21, Dn2
    .byte N21, En2
    .byte N21, Dn2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N21, Dn2
    .byte N21, En2
    .byte N21, Dn2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N21, Dn2
    .byte N21, En2
    .byte N21, Dn2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N21, Dn2
    .byte N21, En2
    .byte N21, Dn2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N21, Dn2
    .byte N21, En2
    .byte N21, Dn2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N21, Dn2
    .byte N21, En2
    .byte N21, Dn2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N21, Dn2
    .byte N21, En2
    .byte N21, Dn2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N04, En2
    .byte N09, Dn2
    .byte FINE

@******************************************************@
	.align 2

mus_tcg_titlescreen_tcg1:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_titlescreen_tcg1_pri	@ Priority
	.byte mus_tcg_titlescreen_tcg1_rev	@ Reverb

	.word mus_tcg_titlescreen_tcg1_grp

	.word mus_tcg_titlescreen_tcg1_1
	.word mus_tcg_titlescreen_tcg1_2
	.word mus_tcg_titlescreen_tcg1_3
	.word mus_tcg_titlescreen_tcg1_4

	.end
