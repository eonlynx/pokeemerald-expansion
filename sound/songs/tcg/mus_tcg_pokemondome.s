	.include "MPlayDef.s"

	.equ mus_tcg_pokemondome_grp, voicegroup_tcg_gbc
	.equ mus_tcg_pokemondome_pri, 0
	.equ mus_tcg_pokemondome_rev, reverb_set+50
	.equ mus_tcg_pokemondome_mvl, 80
	.equ mus_tcg_pokemondome_key, 0
	.equ mus_tcg_pokemondome_tbs, 1

	.section .rodata
	.global mus_tcg_pokemondome
	.align 2

mus_tcg_pokemondome_1:
	.byte KEYSH, mus_tcg_pokemondome_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
    .byte VOL, 64
    .byte N06, Bn2
    .byte N06, Cn3
    .byte N05, Dn3
    .byte N06, En3
    .byte N06, Fn3
    .byte N05, Gn3
    .byte N06, En3
    .byte N06, Fn3
    .byte N05, Gn3
    .byte N06, An3
    .byte N06, Bn3
    .byte N05, Cn4
    .byte N06, An3
    .byte N06, Bn3
    .byte N05, Cn4
    .byte N06, Dn4
    .byte N06, En4
    .byte N05, Fn4
    .byte N06, Dn4
    .byte N06, En4
    .byte N05, Fn4
    .byte N06, Gn4
    .byte N06, An4
    .byte N05, Bn4
mus_tcg_pokemondome_1_mainloop1:
    .byte VOICE, 1
    .byte VOL, 56
    .byte N12, En4
    .byte VOL, 24
    .byte N04, En4
    .byte VOL, 56
    .byte N12, En4
    .byte VOL, 24
    .byte N11, En4
    .byte W08
    .byte VOL, 56
    .byte N05, En4
    .byte VOL, 24
    .byte N04, En4
    .byte VOL, 56
    .byte N05, En4
    .byte VOL, 24
    .byte N04, En4
    .byte VOL, 56
    .byte N12, En4
    .byte VOL, 24
    .byte N04, En4
    .byte VOL, 56
    .byte N12, En4
    .byte VOL, 24
    .byte N11, En4
    .byte W28
    .byte VOL, 56
    .byte N12, Fn4
    .byte VOL, 24
    .byte N04, Fn4
    .byte VOL, 56
    .byte N12, Fn4
    .byte VOL, 24
    .byte N11, Fn4
    .byte W08
    .byte VOL, 56
    .byte N05, Fn4
    .byte VOL, 24
    .byte N04, Fn4
    .byte VOL, 56
    .byte N05, Fn4
    .byte VOL, 24
    .byte N04, Fn4
    .byte VOL, 56
    .byte N12, Fn4
    .byte VOL, 24
    .byte N04, Fn4
    .byte VOL, 56
    .byte N12, Fn4
    .byte VOL, 24
    .byte N04, Fn4
    .byte W32
    .byte W03
    .byte VOL, 56
    .byte N12, Gn4
    .byte VOL, 24
    .byte N04, Gn4
    .byte VOL, 56
    .byte N12, Gn4
    .byte VOL, 24
    .byte N11, Gn4
    .byte W08
    .byte VOL, 56
    .byte N05, Gn4
    .byte VOL, 24
    .byte N04, Gn4
    .byte VOL, 56
    .byte N05, Gn4
    .byte VOL, 24
    .byte N04, Gn4
    .byte VOL, 56
    .byte N12, Gn4
    .byte VOL, 24
    .byte N04, Gn4
    .byte VOL, 56
    .byte N12, Gn4
    .byte VOL, 24
    .byte N11, Gn4
    .byte W28
    .byte VOL, 56
    .byte N12, Fn4
    .byte VOL, 24
    .byte N04, Fn4
    .byte VOL, 56
    .byte N12, Fn4
    .byte VOL, 24
    .byte N11, Fn4
    .byte W08
    .byte VOL, 56
    .byte N05, Fn4
    .byte VOL, 24
    .byte N04, Fn4
    .byte VOL, 56
    .byte N05, Fn4
    .byte VOL, 24
    .byte N04, Fn4
    .byte VOL, 56
    .byte N12, Fn4
    .byte VOL, 24
    .byte N04, Fn4
    .byte VOL, 56
    .byte N12, Fn4
    .byte VOL, 24
    .byte N04, Fn4
    .byte VOL, 64
    .byte N05, Gn3
    .byte N04, An3
    .byte N05, Bn3
    .byte N04, Cn4
    .byte N05, Dn4
    .byte N04, En4
    .byte N05, Fn4
    .byte N04, Fs4
    .byte N76, Gn4
    .byte TIE, Gn4
    .byte W01
    .byte N14, Fn4
    .byte W14
    .byte N14, En4
    .byte VOL, 16
    .byte N14, En4
    .byte W14
    .byte VOL, 56
    .byte N14, Gn4
    .byte N76, Gn4
    .byte TIE, Gn4
    .byte W01
    .byte N21, An4
    .byte N21, Bn4
    .byte N21, Gn4
    .byte N76, Cn5
    .byte TIE, Cn5
    .byte W01
    .byte W21
    .byte N28, An4
    .byte W14
    .byte N76, Gs4
    .byte TIE, Gs4
    .byte W01
    .byte N14, As4
    .byte W14
    .byte N28, Gs4
    .byte W14
    .byte N60, Gn4
    .byte TIE, Gn4
    .byte W03
    .byte N32, Cn5
    .byte TIE, Cn5
    .byte W03
    .byte N32, En4
    .byte TIE, En4
    .byte W03
    .byte N60, Fs4
    .byte TIE, Fs4
    .byte W03
    .byte N32, Fs4
    .byte TIE, Fs4
    .byte W03
    .byte N28, Fs4
    .byte N06, Fs4
    .byte W03
    .byte N96, Fn4
    .byte TIE, Fn4
    .byte W09
    .byte W21
    .byte N14, Gn3
    .byte N14, An3
    .byte N14, Bn3
    .byte N14, Cn4
    .byte N14, Dn4
    .byte N14, Bn3
    .byte N14, Cn4
    .byte N14, Dn4
    .byte N14, En4
    .byte N14, Cn4
    .byte N14, Dn4
    .byte N14, En4
    .byte N14, Fn4
    .byte N14, Fn4
    .byte N14, An4
    .byte N14, Bn4
    .byte VOICE, 1
    .byte VOL, 56
    .byte N06, Fn4
    .byte N06, Cn4
    .byte N05, An3
    .byte N06, Cn4
    .byte N06, An3
    .byte N05, Fn3
    .byte N06, Fn4
    .byte N06, Cn4
    .byte N05, An3
    .byte N06, Cn4
    .byte N06, An3
    .byte N05, Fn3
    .byte N06, Fn4
    .byte N06, Cn4
    .byte N05, An3
    .byte N06, Cn4
    .byte N06, An3
    .byte N05, Fn3
    .byte N06, Fn4
    .byte N06, Cn4
    .byte N05, An3
    .byte N06, Cn4
    .byte N06, An3
    .byte N05, Fn3
    .byte N06, Gs4
    .byte N06, Fn4
    .byte N05, Cn4
    .byte N06, Fn4
    .byte N06, Cn4
    .byte N05, Gs3
    .byte N06, Gs4
    .byte N06, Fn4
    .byte N05, Cn4
    .byte N06, Fn4
    .byte N06, Cn4
    .byte N05, Gs3
    .byte N06, Gs4
    .byte N06, Fn4
    .byte N05, Cn4
    .byte N06, Fn4
    .byte N06, Cn4
    .byte N05, Gs3
    .byte N06, Gs4
    .byte N06, Fn4
    .byte N05, Cn4
    .byte N06, Fn4
    .byte N06, Cn4
    .byte N05, Gs3
    .byte N06, Dn5
    .byte N06, Bn4
    .byte N05, Gn4
    .byte N06, Bn4
    .byte N06, Gn4
    .byte N05, Dn4
    .byte N06, Dn5
    .byte N06, Bn4
    .byte N05, Gn4
    .byte N06, Bn4
    .byte N06, Gn4
    .byte N05, Dn4
    .byte N06, Dn5
    .byte N06, Bn4
    .byte N05, Gn4
    .byte N06, Bn4
    .byte N06, Gn4
    .byte N05, Dn4
    .byte N06, Dn5
    .byte N06, Bn4
    .byte N05, Gn4
    .byte N06, Bn4
    .byte N06, Gn4
    .byte N05, Dn4
    .byte N06, Cs5
    .byte N06, As4
    .byte N05, Gn4
    .byte N06, As4
    .byte N06, Gn4
    .byte N05, En4
    .byte N06, Cs5
    .byte N06, As4
    .byte N05, Gn4
    .byte N06, As4
    .byte N06, Gn4
    .byte N05, En4
    .byte N06, Cs5
    .byte N06, As4
    .byte N05, Gn4
    .byte N06, As4
    .byte N06, Gn4
    .byte N05, En4
    .byte N06, Cs5
    .byte N06, Cs4
    .byte N05, En4
    .byte N06, Gn4
    .byte N06, As4
    .byte N05, Cs5
    .byte VOL, 64
    .byte N14, Cn5
    .byte VOL, 16
    .byte N14, Cn5
    .byte W14
    .byte VOL, 56
    .byte N14, Fn4
    .byte N60, An4
    .byte TIE, An4
    .byte W03
    .byte N14, En5
    .byte VOL, 16
    .byte N14, En5
    .byte W14
    .byte VOL, 56
    .byte N14, Dn5
    .byte N14, Cn5
    .byte VOL, 16
    .byte N14, Cn5
    .byte W14
    .byte VOL, 56
    .byte N14, Fn4
    .byte N60, An4
    .byte TIE, An4
    .byte W03
    .byte N14, En5
    .byte VOL, 16
    .byte N14, En5
    .byte W14
    .byte VOL, 56
    .byte N14, Dn5
    .byte N14, Cn5
    .byte VOL, 16
    .byte N14, Cn5
    .byte W14
    .byte VOL, 56
    .byte N14, Fn4
    .byte N90, Gs4
    .byte TIE, Gs4
    .byte W01
    .byte N14, Cn4
    .byte N14, Fn3
    .byte N14, Gs3
    .byte N14, Cn4
    .byte N14, Fn4
    .byte N14, Gs3
    .byte N14, Cn4
    .byte N14, Fn4
    .byte N14, Gs4
    .byte N14, Cn4
    .byte N14, Fn4
    .byte N14, Gs4
    .byte N14, Cn5
    .byte N14, Fn4
    .byte N14, Gs4
    .byte N14, Bn4
    .byte GOTO
    .word mus_tcg_pokemondome_1_mainloop1

mus_tcg_pokemondome_2:
	.byte KEYSH, mus_tcg_pokemondome_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
    .byte VOL, 80
    .byte N06, Gn3
    .byte N06, An3
    .byte N05, Bn3
    .byte N06, Cn4
    .byte N06, Dn4
    .byte N05, En4
    .byte N06, Cn4
    .byte N06, Dn4
    .byte N05, En4
    .byte N06, Fn4
    .byte N06, Gn4
    .byte N05, An4
    .byte N06, Fn4
    .byte N06, Gn4
    .byte N05, An4
    .byte N06, Bn4
    .byte N06, Cn5
    .byte N05, Dn5
    .byte N06, Bn4
    .byte N06, Cn5
    .byte N05, Dn5
    .byte N06, En5
    .byte N06, Fn5
    .byte N05, Gn5
    .byte VOICE, 5
    .byte VOL, 64
    .byte N12, Cn4
    .byte VOL, 24
    .byte N04, Cn4
    .byte VOL, 64
    .byte N12, Cn4
    .byte VOL, 24
    .byte N11, Cn4
    .byte W08
    .byte VOL, 64
    .byte N05, Cn4
    .byte VOL, 24
    .byte N04, Cn4
    .byte VOL, 64
    .byte N05, Cn4
    .byte VOL, 24
    .byte N04, Cn4
    .byte VOL, 64
    .byte N12, Cn4
    .byte VOL, 24
    .byte N04, Cn4
    .byte VOL, 64
    .byte N12, Cn4
    .byte VOL, 24
    .byte N11, Cn4
    .byte W28
    .byte VOL, 64
    .byte N12, Dn4
    .byte VOL, 24
    .byte N04, Dn4
    .byte VOL, 64
    .byte N12, Dn4
    .byte VOL, 24
    .byte N11, Dn4
    .byte W08
    .byte VOL, 64
    .byte N05, Dn4
    .byte VOL, 24
    .byte N04, Dn4
    .byte VOL, 64
    .byte N05, Dn4
    .byte VOL, 24
    .byte N04, Dn4
    .byte VOL, 64
    .byte N12, Dn4
    .byte VOL, 24
    .byte N04, Dn4
    .byte VOL, 64
    .byte N12, Dn4
    .byte VOL, 24
    .byte N04, Dn4
mus_tcg_pokemondome_2_mainloop1:
    .byte VOICE, 5
    .byte VOL, 80
    .byte N32, Gn3
    .byte TIE, Gn3
    .byte W03
    .byte VOICE, 5
    .byte VOL, 64
    .byte N12, En4
    .byte VOL, 24
    .byte N04, En4
    .byte VOL, 64
    .byte N12, En4
    .byte VOL, 24
    .byte N11, En4
    .byte W08
    .byte VOL, 64
    .byte N05, En4
    .byte VOL, 24
    .byte N04, En4
    .byte VOL, 64
    .byte N05, En4
    .byte VOL, 24
    .byte N04, En4
    .byte VOL, 64
    .byte N12, En4
    .byte VOL, 24
    .byte N04, En4
    .byte VOL, 64
    .byte N12, En4
    .byte VOL, 24
    .byte N11, En4
    .byte W28
    .byte VOL, 64
    .byte N12, Dn4
    .byte VOL, 24
    .byte N04, Dn4
    .byte VOL, 64
    .byte N12, Dn4
    .byte VOL, 24
    .byte N11, Dn4
    .byte W08
    .byte VOL, 64
    .byte N05, Dn4
    .byte VOL, 24
    .byte N04, Dn4
    .byte VOL, 64
    .byte N05, Dn4
    .byte VOL, 24
    .byte N04, Dn4
    .byte VOL, 64
    .byte N12, Dn4
    .byte VOL, 24
    .byte N04, Dn4
    .byte VOL, 64
    .byte N12, Dn4
    .byte VOL, 24
    .byte N04, Dn4
    .byte VOL, 80
    .byte N05, Bn3
    .byte N04, Cn4
    .byte N05, Dn4
    .byte N04, En4
    .byte N05, Fn4
    .byte N04, Gn4
    .byte N05, An4
    .byte N04, Bn4
    .byte N90, Cn5
    .byte TIE, Cn5
    .byte W01
    .byte N14, Gn4
    .byte VOL, 24
    .byte N14, Gn4
    .byte W14
    .byte VOL, 80
    .byte N14, Cn5
    .byte N76, Dn5
    .byte TIE, Dn5
    .byte W01
    .byte VOL, 24
    .byte N21, Dn5
    .byte VOL, 80
    .byte N28, Gn5
    .byte VOL, 24
    .byte N14, Gn5
    .byte VOL, 80
    .byte N76, Fn5
    .byte TIE, Fn5
    .byte W01
    .byte VOL, 24
    .byte N21, Fn5
    .byte VOL, 80
    .byte N28, Cn5
    .byte VOL, 24
    .byte N14, Cn5
    .byte VOL, 80
    .byte N76, Fn5
    .byte TIE, Fn5
    .byte W01
    .byte N14, En5
    .byte VOL, 24
    .byte N14, En5
    .byte VOL, 80
    .byte N28, Dn5
    .byte VOL, 24
    .byte N14, Dn5
    .byte VOL, 80
    .byte N90, En5
    .byte TIE, En5
    .byte W01
    .byte N14, Gn4
    .byte VOL, 24
    .byte N14, Gn4
    .byte W14
    .byte VOL, 80
    .byte N14, Cn5
    .byte N60, Dn5
    .byte TIE, Dn5
    .byte W03
    .byte N32, An4
    .byte TIE, An4
    .byte W03
    .byte N28, Dn5
    .byte VOL, 24
    .byte N14, Dn5
    .byte VOL, 80
    .byte N96, Cn5
    .byte TIE, Cn5
    .byte W09
    .byte VOL, 24
    .byte N21, Cn5
    .byte VOL, 80
    .byte N76, Bn4
    .byte TIE, Bn4
    .byte W01
    .byte VOL, 24
    .byte N21, Bn4
    .byte VOL, 80
    .byte N32, Gn4
    .byte TIE, Gn4
    .byte W03
    .byte N90, An4
    .byte TIE, An4
    .byte W01
    .byte N14, Bn4
    .byte VOL, 24
    .byte N21, Bn4
    .byte VOL, 80
    .byte N14, Cn5
    .byte N60, Dn5
    .byte TIE, Dn5
    .byte W03
    .byte N32, En5
    .byte TIE, En5
    .byte W03
    .byte N32, Fn5
    .byte TIE, Fn5
    .byte W03
    .byte N96, Gn5
    .byte TIE, Gn5
    .byte W84
    .byte W02
    .byte VOL, 24
    .byte N21, Gn5
    .byte VOL, 80
    .byte N21, Fn5
    .byte N21, En5
    .byte VOL, 24
    .byte N14, En5
    .byte VOL, 80
    .byte N06, En5
    .byte VOL, 24
    .byte N03, En5
    .byte VOL, 80
    .byte N14, En5
    .byte VOL, 24
    .byte N14, En5
    .byte W14
    .byte VOL, 80
    .byte N14, An4
    .byte N60, Cn5
    .byte TIE, Cn5
    .byte W03
    .byte N14, Gn5
    .byte VOL, 24
    .byte N21, Gn5
    .byte VOL, 80
    .byte N14, Fn5
    .byte N14, En5
    .byte VOL, 24
    .byte N14, En5
    .byte W14
    .byte VOL, 80
    .byte N14, An4
    .byte N60, Cn5
    .byte TIE, Cn5
    .byte W03
    .byte N14, Gn5
    .byte VOL, 24
    .byte N21, Gn5
    .byte VOL, 80
    .byte N14, Fn5
    .byte N14, En5
    .byte VOL, 24
    .byte N14, En5
    .byte W14
    .byte VOL, 80
    .byte N14, Gs4
    .byte N96, Cn5
    .byte TIE, Cn5
    .byte W56
    .byte W02
    .byte N60, Dn5
    .byte TIE, Dn5
    .byte W03
    .byte N96, Cn5
    .byte TIE, Cn5
    .byte W96
    .byte W18
    .byte GOTO
    .word mus_tcg_pokemondome_2_mainloop1

mus_tcg_pokemondome_3:
	.byte KEYSH, mus_tcg_pokemondome_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte VOL, 16
    .byte VOICE, 9
    .byte N06, Gn2
    .byte N06, Gn2
    .byte N05, Gn2
    .byte N06, Gn2
    .byte N06, Gn2
    .byte N05, Gn2
    .byte N06, Gn2
    .byte N06, Gn2
    .byte N05, Gn2
    .byte N06, Gn2
    .byte N06, Gn2
    .byte N05, Gn2
    .byte N06, Gn2
    .byte N06, Gn2
    .byte N05, Gn2
    .byte N06, Gn2
    .byte N06, Gn2
    .byte N05, Gn2
    .byte N06, Gn2
    .byte N06, Gn2
    .byte N05, Gn2
    .byte N06, Gn2
    .byte N06, Gn2
    .byte N05, Gn2
mus_tcg_pokemondome_3_mainloop1:
    .byte N21, Cn3
    .byte N21, Cn3
    .byte W21
    .byte N14, Cn3
    .byte N14, Cn3
    .byte N21, Cn3
    .byte N21, Cn3
    .byte W21
    .byte N21, Gn2
    .byte N21, Cn3
    .byte N21, Cn3
    .byte W21
    .byte N14, Cn3
    .byte N14, Cn3
    .byte N21, Cn3
    .byte N21, Cn3
    .byte N21, Gn2
    .byte N21, Gn2
    .byte N21, Cn2
    .byte N21, Cn3
    .byte W21
    .byte N14, Cn3
    .byte N14, Cn3
    .byte N21, Cn3
    .byte N21, Cn3
    .byte W21
    .byte N21, Gn2
    .byte N21, Cn3
    .byte N21, Cn3
    .byte W21
    .byte N14, Cn3
    .byte N14, Cn3
    .byte N21, Cn3
    .byte N21, Cn3
    .byte N21, Gn2
    .byte N21, Gn2
    .byte N21, Cn3
    .byte N21, Cn3
    .byte W21
    .byte N14, Cn3
    .byte N14, Cn3
    .byte N21, Cn3
    .byte N21, Cn3
    .byte W21
    .byte N21, Gn2
    .byte N21, Bn2
    .byte N21, Bn2
    .byte W21
    .byte N14, Bn2
    .byte N14, Bn2
    .byte N21, Bn2
    .byte N21, Bn2
    .byte W21
    .byte N21, Gn2
    .byte N21, An2
    .byte N21, An2
    .byte W21
    .byte N14, An2
    .byte N14, An2
    .byte N21, An2
    .byte N21, An2
    .byte W21
    .byte N21, Fn2
    .byte N21, Gs2
    .byte N21, Gs2
    .byte W21
    .byte N14, Gs2
    .byte N14, Gs2
    .byte N21, Gs2
    .byte N21, Gs2
    .byte W21
    .byte N21, Fn2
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
    .byte N21, Fs2
    .byte N21, Fs2
    .byte W21
    .byte N14, Fs2
    .byte N14, Fs2
    .byte N21, Fs2
    .byte N21, Fs2
    .byte W21
    .byte N14, Fs2
    .byte N14, Fs2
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
    .byte N21, Dn2
    .byte N21, Dn2
    .byte W21
    .byte N14, Dn2
    .byte N14, Dn2
    .byte N21, Dn2
    .byte N21, Dn2
    .byte W21
    .byte N14, Dn2
    .byte N14, Dn2
    .byte N21, Dn2
    .byte N21, Dn2
    .byte W21
    .byte N14, Dn2
    .byte N14, Dn2
    .byte N21, Dn2
    .byte N21, Dn2
    .byte W21
    .byte N14, Dn2
    .byte N14, Dn2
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
    .byte GOTO
    .word mus_tcg_pokemondome_3_mainloop1

mus_tcg_pokemondome_4:
	.byte KEYSH, mus_tcg_pokemondome_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
    .byte N60, Bn2
    .byte TIE, Bn2
    .byte W03
    .byte N05, Dn2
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
mus_tcg_pokemondome_4_mainloop1:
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
    .byte GOTO
    .word mus_tcg_pokemondome_4_mainloop1

@******************************************************@
	.align 2

mus_tcg_pokemondome:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_pokemondome_pri	@ Priority
	.byte mus_tcg_pokemondome_rev	@ Reverb

	.word mus_tcg_pokemondome_grp

	.word mus_tcg_pokemondome_1
	.word mus_tcg_pokemondome_2
	.word mus_tcg_pokemondome_3
	.word mus_tcg_pokemondome_4

	.end
