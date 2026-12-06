	.include "MPlayDef.s"

	.equ mus_tcg_challengehall_grp, voicegroup_tcg_gbc
	.equ mus_tcg_challengehall_pri, 0
	.equ mus_tcg_challengehall_rev, reverb_set+50
	.equ mus_tcg_challengehall_mvl, 80
	.equ mus_tcg_challengehall_key, 0
	.equ mus_tcg_challengehall_tbs, 1

	.section .rodata
	.global mus_tcg_challengehall
	.align 2

mus_tcg_challengehall_1:
	.byte KEYSH, mus_tcg_challengehall_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
    .byte W68
    .byte W02
    .byte W68
    .byte W02
mus_tcg_challengehall_1_mainloop1:
    .byte VOICE, 1
    .byte VOL, 72
    .byte N96, En4
    .byte TIE, En4
    .byte W32
    .byte W02
    .byte N08, En4
    .byte VOL, 16
    .byte N09, En4
    .byte VOL, 64
    .byte N08, En3
    .byte N09, En3
    .byte N08, En3
    .byte VOL, 16
    .byte N09, En3
    .byte VOL, 64
    .byte N08, En3
    .byte VOL, 16
    .byte N09, En3
    .byte VOL, 64
    .byte N08, En3
    .byte VOL, 16
    .byte N09, En3
    .byte VOL, 64
    .byte N16, En3
    .byte N16, Fs3
    .byte N16, Gs3
    .byte VOL, 56
    .byte N16, An3
    .byte VOICE, 1
    .byte VOL, 64
    .byte N08, An3
    .byte VOL, 16
    .byte N09, An3
    .byte VOL, 56
    .byte N16, Cs4
    .byte VOICE, 1
    .byte VOL, 64
    .byte N08, An3
    .byte VOL, 56
    .byte N09, An3
    .byte N16, Bn3
    .byte VOICE, 1
    .byte VOL, 64
    .byte N08, Bn3
    .byte VOL, 16
    .byte N09, Bn3
    .byte VOL, 56
    .byte N16, Dn4
    .byte VOICE, 1
    .byte VOL, 64
    .byte N08, Bn3
    .byte VOL, 56
    .byte N09, Bn3
    .byte N08, Cs4
    .byte VOL, 24
    .byte N09, Cs4
    .byte VOICE, 1
    .byte VOL, 64
    .byte N08, Cs4
    .byte VOL, 16
    .byte N09, Cs4
    .byte VOL, 56
    .byte N08, En4
    .byte W09
    .byte N08, En4
    .byte W09
    .byte VOL, 56
    .byte N16, Dn4
    .byte VOICE, 1
    .byte VOL, 64
    .byte N08, Dn4
    .byte VOL, 16
    .byte N09, Dn4
    .byte VOL, 56
    .byte N16, Gs3
    .byte VOICE, 1
    .byte VOL, 64
    .byte N08, Dn4
    .byte VOL, 56
    .byte N09, Bn3
    .byte N96, An3
    .byte TIE, An3
    .byte W32
    .byte W02
    .byte W16
    .byte VOICE, 1
    .byte VOL, 64
    .byte N08, An3
    .byte VOL, 16
    .byte N09, An3
    .byte W16
    .byte VOL, 64
    .byte N08, An3
    .byte VOL, 16
    .byte N09, An3
    .byte W16
    .byte VOL, 64
    .byte N08, Bn3
    .byte VOL, 16
    .byte N09, Bn3
    .byte W16
    .byte VOL, 64
    .byte N08, Bn3
    .byte VOL, 16
    .byte N09, Bn3
    .byte VOL, 56
    .byte N16, An3
    .byte VOICE, 1
    .byte VOL, 64
    .byte N08, An3
    .byte VOL, 16
    .byte N09, An3
    .byte VOL, 56
    .byte N16, Cs4
    .byte VOICE, 1
    .byte VOL, 64
    .byte N08, An3
    .byte VOL, 56
    .byte N09, An3
    .byte N16, Bn3
    .byte VOICE, 1
    .byte VOL, 64
    .byte N08, Bn3
    .byte VOL, 16
    .byte N09, Bn3
    .byte VOL, 56
    .byte N16, Dn4
    .byte VOICE, 1
    .byte VOL, 64
    .byte N08, Bn3
    .byte VOL, 56
    .byte N09, Bn3
    .byte N08, Cs4
    .byte VOL, 24
    .byte N09, Cs4
    .byte VOICE, 1
    .byte VOL, 64
    .byte N08, Cs4
    .byte VOL, 16
    .byte N09, Cs4
    .byte VOL, 56
    .byte N08, En4
    .byte W09
    .byte N08, En4
    .byte W09
    .byte VOL, 56
    .byte N16, Dn4
    .byte VOICE, 1
    .byte VOL, 64
    .byte N08, Dn4
    .byte VOL, 16
    .byte N09, Dn4
    .byte VOL, 56
    .byte N16, Gs3
    .byte VOICE, 1
    .byte VOL, 64
    .byte N08, Dn4
    .byte VOL, 56
    .byte N09, Gs3
    .byte N96, En3
    .byte TIE, En3
    .byte W32
    .byte W02
    .byte W16
    .byte VOICE, 1
    .byte VOL, 64
    .byte N08, An3
    .byte VOL, 16
    .byte N09, An3
    .byte W16
    .byte VOL, 64
    .byte N08, An3
    .byte VOL, 16
    .byte N09, An3
    .byte W16
    .byte VOL, 64
    .byte N16, An3
    .byte N16, Bn3
    .byte N16, Cs4
    .byte VOL, 16
    .byte N16, Cs4
    .byte N08, Dn4
    .byte VOL, 16
    .byte N09, Dn4
    .byte W16
    .byte VOL, 64
    .byte N08, An3
    .byte VOL, 16
    .byte N09, An3
    .byte W16
    .byte VOL, 64
    .byte N08, Dn4
    .byte VOICE, 2
    .byte VOL, 48
    .byte N09, Dn5
    .byte N08, An5
    .byte VOL, 16
    .byte N09, An5
    .byte VOL, 48
    .byte N08, Dn6
    .byte VOL, 16
    .byte N09, Dn6
    .byte VOL, 48
    .byte N05, En6
    .byte N04, Fs6
    .byte N05, En6
    .byte N05, Fs6
    .byte N05, En6
    .byte N04, Fs6
    .byte N05, En6
    .byte N05, Fs6
    .byte N05, En6
    .byte N04, Fs6
    .byte N05, En6
    .byte N05, Fs6
    .byte N05, En6
    .byte N04, Fs6
    .byte N05, En6
    .byte N05, Fs6
    .byte VOL, 16
    .byte N06, Fs6
    .byte W11
    .byte VOICE, 1
    .byte VOL, 64
    .byte N08, Cs4
    .byte VOICE, 2
    .byte VOL, 48
    .byte N09, En5
    .byte N08, An5
    .byte VOL, 16
    .byte N09, An5
    .byte VOL, 48
    .byte N08, Cs6
    .byte VOL, 16
    .byte N09, Cs6
    .byte VOL, 40
    .byte N05, Dn6
    .byte N04, En6
    .byte N05, Dn6
    .byte N05, En6
    .byte N05, Dn6
    .byte N04, En6
    .byte N05, Dn6
    .byte N05, En6
    .byte N05, Dn6
    .byte N04, En6
    .byte N05, Dn6
    .byte N05, En6
    .byte N05, Dn6
    .byte N04, En6
    .byte N05, Dn6
    .byte N05, En6
    .byte N16, Bn5
    .byte N08, Dn6
    .byte VOL, 16
    .byte N09, Dn6
    .byte VOL, 40
    .byte N16, Cs6
    .byte VOICE, 1
    .byte VOL, 64
    .byte N08, Bn3
    .byte VOICE, 2
    .byte VOL, 40
    .byte N09, Bn5
    .byte N68, Cs6
    .byte TIE, Cs6
    .byte W02
    .byte VOL, 16
    .byte N16, Cs6
    .byte VOL, 56
    .byte N16, En3
    .byte N16, Fs3
    .byte N16, As3
    .byte W16
    .byte VOICE, 1
    .byte VOL, 64
    .byte N08, Dn4
    .byte VOL, 16
    .byte N09, Dn4
    .byte W16
    .byte VOL, 64
    .byte N08, Bn3
    .byte VOL, 16
    .byte N09, Bn3
    .byte W16
    .byte VOL, 64
    .byte N08, Dn4
    .byte VOICE, 2
    .byte VOL, 48
    .byte N09, Dn5
    .byte N08, An5
    .byte VOL, 16
    .byte N09, An5
    .byte VOL, 48
    .byte N08, Dn6
    .byte VOL, 16
    .byte N09, Dn6
    .byte VOL, 48
    .byte N05, En6
    .byte N04, Fs6
    .byte N05, En6
    .byte N05, Fs6
    .byte N05, En6
    .byte N04, Fs6
    .byte N05, En6
    .byte N05, Fs6
    .byte VOL, 56
    .byte N16, Fn4
    .byte W08
    .byte N07, Fn4
    .byte W03
    .byte N40, Fs4
    .byte W16
    .byte VOICE, 1
    .byte VOL, 64
    .byte N08, Cs4
    .byte VOL, 56
    .byte N07, En4
    .byte W03
    .byte N40, Fs4
    .byte W16
    .byte VOICE, 1
    .byte VOL, 64
    .byte N08, Bn3
    .byte VOL, 56
    .byte N07, Dn4
    .byte W03
    .byte N16, En4
    .byte VOICE, 1
    .byte VOL, 64
    .byte N08, En4
    .byte VOL, 16
    .byte N09, En4
    .byte VOL, 56
    .byte N12, Dn4
    .byte W05
    .byte VOICE, 1
    .byte VOL, 64
    .byte N08, Bn3
    .byte VOL, 56
    .byte N07, Dn4
    .byte W03
    .byte N16, Cs4
    .byte VOICE, 1
    .byte VOL, 64
    .byte N06, Cs4
    .byte N06, Cs4
    .byte N06, Cs4
    .byte N08, Cs4
    .byte VOL, 16
    .byte N09, Cs4
    .byte VOL, 64
    .byte N08, Cs4
    .byte VOL, 16
    .byte N09, Cs4
    .byte VOL, 80
    .byte N08, An4
    .byte VOL, 24
    .byte N09, An4
    .byte W16
    .byte W40
    .byte GOTO
    .word mus_tcg_challengehall_1_mainloop1

mus_tcg_challengehall_2:
	.byte KEYSH, mus_tcg_challengehall_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
    .byte VOICE, 6
    .byte VOL, 64
    .byte N08, An4
    .byte N05, Gs4
    .byte VOL, 8
    .byte N05, Gs4
    .byte VOL, 64
    .byte N05, An4
    .byte VOL, 8
    .byte N04, An4
    .byte VOL, 64
    .byte N05, Bn4
    .byte VOL, 8
    .byte N05, Bn4
    .byte VOL, 64
    .byte N08, Cs5
    .byte N05, Cn5
    .byte VOL, 8
    .byte N05, Cn5
    .byte VOL, 64
    .byte N05, Cs5
    .byte VOL, 8
    .byte N04, Cs5
    .byte VOL, 64
    .byte N05, Dn5
    .byte VOL, 8
    .byte N05, Dn5
    .byte VOL, 64
    .byte N08, En5
    .byte N05, Ds5
    .byte VOL, 8
    .byte N05, Ds5
    .byte VOL, 64
    .byte N05, En5
    .byte VOL, 8
    .byte N04, En5
    .byte VOL, 64
    .byte N05, Fs5
    .byte VOL, 8
    .byte N05, Fs5
    .byte VOL, 64
    .byte N05, Gs5
    .byte VOL, 8
    .byte N04, Gs5
    .byte VOL, 64
    .byte N09, An5
    .byte N08, Bn5
    .byte N05, Cs6
    .byte N05, Dn6
mus_tcg_challengehall_2_mainloop1:
    .byte VOL, 56
    .byte N05, En6
    .byte N04, Fs6
    .byte N05, En6
    .byte N05, Fs6
    .byte N05, En6
    .byte N04, Fs6
    .byte N05, En6
    .byte N05, Fs6
    .byte N05, En6
    .byte N04, Fs6
    .byte N05, En6
    .byte N05, Fs6
    .byte N05, En6
    .byte N04, Fs6
    .byte N05, En6
    .byte N05, Fs6
    .byte N05, En6
    .byte N04, Fs6
    .byte N05, En6
    .byte N05, Fs6
    .byte N05, En6
    .byte N04, Fs6
    .byte N05, En6
    .byte N05, Fs6
    .byte N05, En6
    .byte N04, Fs6
    .byte N05, En6
    .byte N05, Fs6
    .byte N05, En6
    .byte N04, Fs6
    .byte N05, En6
    .byte N05, Fs6
    .byte VOICE, 5
    .byte VOL, 64
    .byte N08, Bn3
    .byte VOL, 16
    .byte N09, Bn3
    .byte VOL, 64
    .byte N08, Bn2
    .byte N09, Bn2
    .byte N08, Bn2
    .byte VOL, 16
    .byte N09, Bn2
    .byte VOL, 64
    .byte N08, Bn2
    .byte VOL, 16
    .byte N09, Bn2
    .byte VOL, 64
    .byte N08, Bn2
    .byte VOL, 16
    .byte N09, Bn2
    .byte VOL, 64
    .byte N16, Bn2
    .byte N16, Dn3
    .byte N16, En3
    .byte VOL, 80
    .byte N16, Cs4
    .byte VOL, 24
    .byte N16, Cs4
    .byte VOL, 80
    .byte N16, En4
    .byte VOL, 24
    .byte N08, En4
    .byte VOL, 80
    .byte N09, Cs4
    .byte N16, Dn4
    .byte VOL, 24
    .byte N16, Dn4
    .byte VOL, 80
    .byte N16, Fs4
    .byte VOL, 24
    .byte N08, Fs4
    .byte VOL, 80
    .byte N09, Dn4
    .byte N08, En4
    .byte VOL, 24
    .byte N09, En4
    .byte VOL, 80
    .byte N16, An4
    .byte N08, Gs4
    .byte VOL, 24
    .byte N09, Gs4
    .byte VOL, 80
    .byte N08, Fs4
    .byte VOL, 24
    .byte N09, Fs4
    .byte VOL, 80
    .byte N16, En4
    .byte N08, Dn4
    .byte VOL, 24
    .byte N09, Dn4
    .byte VOL, 80
    .byte N16, Bn3
    .byte VOL, 24
    .byte N08, Bn3
    .byte VOL, 80
    .byte N09, Dn4
    .byte N96, Cs4
    .byte TIE, Cs4
    .byte W32
    .byte W02
    .byte VOL, 24
    .byte N16, Cs4
    .byte VOICE, 5
    .byte VOL, 64
    .byte N08, Cs4
    .byte VOL, 16
    .byte N09, Cs4
    .byte W16
    .byte VOL, 64
    .byte N08, Cs4
    .byte VOL, 16
    .byte N09, Cs4
    .byte W16
    .byte VOL, 64
    .byte N08, Dn4
    .byte VOL, 16
    .byte N09, Dn4
    .byte W16
    .byte VOL, 64
    .byte N08, Dn4
    .byte VOL, 16
    .byte N09, Dn4
    .byte VOL, 80
    .byte N16, Cs4
    .byte VOL, 24
    .byte N16, Cs4
    .byte VOL, 80
    .byte N16, En4
    .byte VOL, 24
    .byte N08, En4
    .byte VOL, 80
    .byte N09, Cs4
    .byte N16, Dn4
    .byte VOL, 24
    .byte N16, Dn4
    .byte VOL, 80
    .byte N16, Fs4
    .byte VOL, 24
    .byte N08, Fs4
    .byte VOL, 80
    .byte N09, Dn4
    .byte N08, En4
    .byte VOL, 24
    .byte N09, En4
    .byte VOL, 80
    .byte N16, An4
    .byte N08, Gs4
    .byte VOL, 24
    .byte N09, Gs4
    .byte VOL, 80
    .byte N08, Fs4
    .byte VOL, 24
    .byte N09, Fs4
    .byte VOL, 80
    .byte N16, En4
    .byte N08, Dn4
    .byte VOL, 24
    .byte N09, Dn4
    .byte VOL, 80
    .byte N16, Bn3
    .byte VOL, 24
    .byte N08, Bn3
    .byte VOL, 80
    .byte N09, Cs4
    .byte N96, An3
    .byte TIE, An3
    .byte W32
    .byte W02
    .byte VOL, 24
    .byte N16, An3
    .byte VOICE, 5
    .byte VOL, 64
    .byte N08, Cs4
    .byte VOL, 16
    .byte N09, Cs4
    .byte W16
    .byte VOL, 64
    .byte N08, Cs4
    .byte VOL, 16
    .byte N09, Cs4
    .byte W16
    .byte VOL, 64
    .byte N16, Cs4
    .byte N16, Dn4
    .byte N16, En4
    .byte VOL, 16
    .byte N16, En4
    .byte VOL, 80
    .byte N08, Fs4
    .byte N08, Fn4
    .byte VOL, 24
    .byte N02, Fn4
    .byte VOL, 80
    .byte N08, Fs4
    .byte N09, Fn4
    .byte N08, Fs4
    .byte N08, Gs4
    .byte VOL, 24
    .byte N02, Gs4
    .byte VOL, 80
    .byte N56, An4
    .byte VOICE, 5
    .byte VOL, 64
    .byte N08, An3
    .byte VOL, 16
    .byte N09, An3
    .byte VOL, 80
    .byte W16
    .byte N08, En4
    .byte N08, Ds4
    .byte VOL, 24
    .byte N02, Ds4
    .byte VOL, 80
    .byte N08, En4
    .byte N09, Ds4
    .byte N08, En4
    .byte N08, Gs4
    .byte VOL, 24
    .byte N02, Gs4
    .byte VOL, 80
    .byte N54, An4
    .byte VOICE, 5
    .byte VOL, 64
    .byte N08, An3
    .byte VOL, 16
    .byte N09, An3
    .byte VOL, 80
    .byte W16
    .byte N08, Dn4
    .byte N09, Cs4
    .byte N08, Dn4
    .byte VOL, 24
    .byte N09, Dn4
    .byte VOL, 80
    .byte N08, An4
    .byte VOL, 24
    .byte N09, An4
    .byte VOL, 80
    .byte N24, Gs4
    .byte VOL, 24
    .byte N09, Gs4
    .byte VOL, 80
    .byte N16, Fs4
    .byte VOL, 24
    .byte N08, Fs4
    .byte VOL, 80
    .byte N09, Gs4
    .byte N68, En4
    .byte TIE, En4
    .byte W02
    .byte VOL, 24
    .byte N16, En4
    .byte VOL, 80
    .byte N16, Cs4
    .byte N16, Dn4
    .byte N16, En4
    .byte VOL, 24
    .byte N16, En4
    .byte VOL, 80
    .byte N08, Fs4
    .byte N08, Fn4
    .byte VOL, 24
    .byte N02, Fn4
    .byte VOL, 80
    .byte N08, Fs4
    .byte N09, Fn4
    .byte N07, Fs4
    .byte VOL, 24
    .byte N02, Fs4
    .byte VOL, 80
    .byte N07, Gs4
    .byte VOL, 24
    .byte N03, Gs4
    .byte VOL, 80
    .byte N40, An4
    .byte N16, Gs4
    .byte VOICE, 5
    .byte VOL, 64
    .byte N08, Bn3
    .byte VOL, 80
    .byte N07, Fs4
    .byte VOL, 24
    .byte N03, Fs4
    .byte VOL, 80
    .byte N16, En4
    .byte VOL, 24
    .byte N16, En4
    .byte VOL, 80
    .byte N16, Bn4
    .byte VOICE, 5
    .byte VOL, 64
    .byte N08, Bn3
    .byte VOL, 80
    .byte N07, Gs4
    .byte VOL, 24
    .byte N03, Gs4
    .byte VOL, 80
    .byte N40, An4
    .byte VOL, 24
    .byte N16, An4
    .byte VOL, 80
    .byte N07, Bn4
    .byte VOL, 24
    .byte N02, Bn4
    .byte VOL, 80
    .byte N07, Cs5
    .byte VOL, 24
    .byte N03, Cs5
    .byte VOL, 80
    .byte N40, Dn5
    .byte VOL, 24
    .byte N16, Dn5
    .byte VOL, 80
    .byte N07, Fs4
    .byte VOL, 24
    .byte N02, Fs4
    .byte VOL, 80
    .byte N07, Bn4
    .byte VOL, 24
    .byte N03, Bn4
    .byte VOL, 80
    .byte N16, An4
    .byte VOL, 24
    .byte N16, An4
    .byte VOL, 80
    .byte N12, Gs4
    .byte VOL, 24
    .byte N05, Gs4
    .byte W08
    .byte VOL, 80
    .byte N08, An4
    .byte VOL, 24
    .byte N02, An4
    .byte VOL, 80
    .byte N68, An4
    .byte TIE, An4
    .byte W02
    .byte VOICE, 6
    .byte VOL, 56
    .byte N08, Cs5
    .byte N09, Cn5
    .byte N08, Cs5
    .byte N09, Dn5
    .byte N06, En5
    .byte N06, Fs5
    .byte N06, Gs5
    .byte N05, An5
    .byte N05, Bn5
    .byte N05, Cs6
    .byte N04, Dn6
    .byte GOTO
    .word mus_tcg_challengehall_2_mainloop1

mus_tcg_challengehall_3:
	.byte KEYSH, mus_tcg_challengehall_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte VOL, 16
    .byte VOICE, 9
    .byte W68
    .byte W02
    .byte W68
    .byte W02
mus_tcg_challengehall_3_mainloop1:
    .byte N96, En2
    .byte TIE, En2
    .byte W44
    .byte N08, En3
    .byte W09
    .byte N08, En2
    .byte N09, En2
    .byte N08, En2
    .byte W09
    .byte N08, En2
    .byte W09
    .byte N08, En2
    .byte W09
    .byte N16, En2
    .byte N16, Fs2
    .byte N16, Gs2
    .byte N16, An2
    .byte N08, En3
    .byte W09
    .byte N16, En2
    .byte N08, En3
    .byte W09
    .byte N16, An2
    .byte N08, Fs3
    .byte W09
    .byte N16, En2
    .byte N08, Fs3
    .byte W09
    .byte N16, An2
    .byte N08, An3
    .byte W09
    .byte N16, En2
    .byte N08, Cs4
    .byte W09
    .byte N16, An2
    .byte N08, Bn3
    .byte W09
    .byte N16, En2
    .byte N08, Bn3
    .byte W09
    .byte N16, An2
    .byte N08, En3
    .byte W09
    .byte N16, En2
    .byte N08, En3
    .byte W09
    .byte N16, An2
    .byte N08, Fs3
    .byte W09
    .byte N16, En2
    .byte N08, Fs3
    .byte W09
    .byte N16, An2
    .byte N08, En3
    .byte W09
    .byte N16, En2
    .byte N08, En3
    .byte W09
    .byte N16, An2
    .byte N08, Fs3
    .byte W09
    .byte N16, En2
    .byte N08, Fs3
    .byte W09
    .byte N16, An2
    .byte N08, En3
    .byte W09
    .byte N16, En2
    .byte N08, En3
    .byte W09
    .byte N16, An2
    .byte N08, Fs3
    .byte W09
    .byte N16, En2
    .byte N08, Fs3
    .byte W09
    .byte N16, An2
    .byte N08, An3
    .byte W09
    .byte N16, En2
    .byte N08, Cs4
    .byte W09
    .byte N16, An2
    .byte N08, Bn3
    .byte W09
    .byte N16, En2
    .byte N08, Bn3
    .byte W09
    .byte N16, An2
    .byte N08, En3
    .byte W09
    .byte N16, En2
    .byte N08, En3
    .byte W09
    .byte N16, An2
    .byte N08, Fs3
    .byte W09
    .byte N16, En2
    .byte N08, Fs3
    .byte W09
    .byte N16, An2
    .byte N08, En3
    .byte W09
    .byte N16, En2
    .byte N08, En3
    .byte W09
    .byte N08, An2
    .byte W09
    .byte N16, An2
    .byte N16, Bn2
    .byte N16, Cs3
    .byte N16, Dn2
    .byte N08, An3
    .byte W09
    .byte N16, An2
    .byte N08, Fs3
    .byte W09
    .byte N16, Dn2
    .byte N08, An3
    .byte W09
    .byte N16, An2
    .byte N08, Fs3
    .byte W09
    .byte N16, Cs2
    .byte N08, An3
    .byte W09
    .byte N16, An2
    .byte N08, An3
    .byte W09
    .byte N16, Cs2
    .byte N08, An3
    .byte W09
    .byte N16, An2
    .byte N08, En3
    .byte W09
    .byte N16, Bn2
    .byte N08, Bn3
    .byte W09
    .byte N16, Fs2
    .byte N08, Bn3
    .byte W09
    .byte N16, En2
    .byte N08, Bn3
    .byte W09
    .byte N16, Gs2
    .byte N08, Gs3
    .byte W09
    .byte N16, An2
    .byte N08, Cs4
    .byte W09
    .byte N16, Gn2
    .byte N08, Cs4
    .byte W09
    .byte N08, Fs2
    .byte W09
    .byte N16, Fs2
    .byte N16, Gs2
    .byte N16, As2
    .byte N16, Bn2
    .byte N08, Bn3
    .byte W09
    .byte N16, Cs2
    .byte N08, Fs3
    .byte W09
    .byte N16, Dn2
    .byte N08, Bn3
    .byte W09
    .byte N16, Ds2
    .byte N08, Fs3
    .byte W09
    .byte N16, En2
    .byte N08, En3
    .byte W09
    .byte N16, Fn2
    .byte N08, Gs3
    .byte W09
    .byte N16, Fs2
    .byte N08, Cs4
    .byte W09
    .byte N16, Cs2
    .byte N08, An3
    .byte W09
    .byte N16, Bn2
    .byte N08, Bn3
    .byte W09
    .byte N16, Fs2
    .byte N08, Fs3
    .byte W09
    .byte N16, En2
    .byte N08, Bn3
    .byte W09
    .byte N16, Gs2
    .byte N08, Gs3
    .byte W09
    .byte N08, An2
    .byte W09
    .byte N06, An2
    .byte N06, An2
    .byte N06, An2
    .byte N08, An2
    .byte W09
    .byte N08, An2
    .byte W09
    .byte N08, An2
    .byte W09
    .byte W16
    .byte W40
    .byte GOTO
    .word mus_tcg_challengehall_3_mainloop1

mus_tcg_challengehall_4:
	.byte KEYSH, mus_tcg_challengehall_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
    .byte W68
    .byte W02
    .byte W68
    .byte W02
mus_tcg_challengehall_4_mainloop1:
    .byte N05, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N05, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N05, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N05, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N05, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N05, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N05, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N05, En2
    .byte N05, En2
    .byte N04, En2
    .byte N05, En2
    .byte N05, En2
    .byte N16, Dn2
    .byte N08, Dn2
    .byte N09, Dn2
    .byte N16, Dn2
    .byte N16, Dn2
    .byte N16, Dn2
    .byte N05, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N05, En2
    .byte N16, Dn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N05, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N05, En2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N05, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N05, En2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N05, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N05, En2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N05, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N05, En2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N05, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N05, En2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N05, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N05, En2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N05, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N05, En2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N05, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N05, En2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N05, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N05, En2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N05, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N05, En2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N05, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N05, En2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N05, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N05, En2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N05, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N05, En2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N05, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N05, En2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N05, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N05, En2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N05, Dn2
    .byte N04, En2
    .byte N05, En2
    .byte N05, En2
    .byte N16, Dn2
    .byte N16, Dn2
    .byte N40, Dn2
    .byte W40
    .byte GOTO
    .word mus_tcg_challengehall_4_mainloop1

@******************************************************@
	.align 2

mus_tcg_challengehall:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_challengehall_pri	@ Priority
	.byte mus_tcg_challengehall_rev	@ Reverb

	.word mus_tcg_challengehall_grp

	.word mus_tcg_challengehall_1
	.word mus_tcg_challengehall_2
	.word mus_tcg_challengehall_3
	.word mus_tcg_challengehall_4

	.end
