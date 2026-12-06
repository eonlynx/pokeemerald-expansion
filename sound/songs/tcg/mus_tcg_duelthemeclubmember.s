	.include "MPlayDef.s"

	.equ mus_tcg_duelthemeclubmember_grp, voicegroup_tcg_gbc
	.equ mus_tcg_duelthemeclubmember_pri, 0
	.equ mus_tcg_duelthemeclubmember_rev, reverb_set+50
	.equ mus_tcg_duelthemeclubmember_mvl, 80
	.equ mus_tcg_duelthemeclubmember_key, 0
	.equ mus_tcg_duelthemeclubmember_tbs, 1

	.section .rodata
	.global mus_tcg_duelthemeclubmember
	.align 2

mus_tcg_duelthemeclubmember_1:
	.byte KEYSH, mus_tcg_duelthemeclubmember_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
mus_tcg_duelthemeclubmember_1_mainloop1:
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, Dn3
    .byte W21
    .byte N14, Dn3
    .byte W21
    .byte N14, Dn3
    .byte W21
    .byte W14
    .byte N14, An2
    .byte W14
    .byte N14, An2
    .byte N14, Bn2
    .byte W21
    .byte N14, Dn3
    .byte W21
    .byte N14, Dn3
    .byte W21
    .byte N14, Dn3
    .byte W21
    .byte W14
    .byte N14, An2
    .byte W14
    .byte N14, An2
    .byte N14, Bn2
    .byte W21
    .byte N14, Dn3
    .byte W21
    .byte N14, Dn3
    .byte W21
    .byte N14, Dn3
    .byte W21
    .byte W14
    .byte N14, An2
    .byte W14
    .byte N14, An2
    .byte N14, Bn2
    .byte W21
    .byte N14, Dn3
    .byte W21
    .byte N14, Dn3
    .byte W21
    .byte N14, Dn3
    .byte W21
    .byte W14
    .byte N14, An2
    .byte W14
    .byte N14, An2
    .byte N14, Bn2
    .byte W21
    .byte N14, Dn3
    .byte W21
    .byte N14, Dn3
    .byte VOICE, 2
    .byte VOL, 80
    .byte N21, An3
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, Dn3
    .byte W28
    .byte N14, An2
    .byte W14
    .byte VOICE, 2
    .byte VOL, 80
    .byte N14, An3
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, Bn2
    .byte W21
    .byte N14, Dn3
    .byte W21
    .byte N14, Dn3
    .byte VOICE, 2
    .byte VOL, 80
    .byte N21, An3
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, Dn3
    .byte W28
    .byte N14, An2
    .byte W14
    .byte VOICE, 2
    .byte VOL, 80
    .byte N14, An3
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, Bn2
    .byte W21
    .byte N14, Dn3
    .byte W21
    .byte N14, Dn3
    .byte VOICE, 2
    .byte VOL, 80
    .byte N21, An3
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, Dn3
    .byte W28
    .byte N14, An2
    .byte W14
    .byte VOICE, 2
    .byte VOL, 80
    .byte N14, An3
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, Bn2
    .byte W21
    .byte N14, Dn3
    .byte W21
    .byte N14, Dn3
    .byte VOICE, 2
    .byte VOL, 80
    .byte N21, An3
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, Dn3
    .byte W28
    .byte N14, An2
    .byte W14
    .byte VOICE, 2
    .byte VOL, 80
    .byte N14, An3
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, Bn2
    .byte W21
    .byte N14, Dn3
    .byte W21
    .byte N14, Dn3
    .byte VOICE, 2
    .byte VOL, 80
    .byte N21, Dn4
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, Dn3
    .byte W28
    .byte N14, An2
    .byte W14
    .byte VOICE, 2
    .byte VOL, 80
    .byte N14, An3
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, Bn2
    .byte W21
    .byte N14, Dn3
    .byte W21
    .byte N14, Dn3
    .byte VOICE, 2
    .byte VOL, 80
    .byte N21, Cn4
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, Dn3
    .byte W28
    .byte N14, An2
    .byte W14
    .byte VOICE, 2
    .byte VOL, 80
    .byte N14, Gn3
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, Bn2
    .byte W21
    .byte N14, Dn3
    .byte W21
    .byte N14, Dn3
    .byte VOICE, 2
    .byte VOL, 80
    .byte N21, Dn4
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, Dn3
    .byte W28
    .byte N14, An2
    .byte W14
    .byte VOICE, 2
    .byte VOL, 80
    .byte N14, An3
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, Bn2
    .byte W21
    .byte N14, Dn3
    .byte W21
    .byte N14, Dn3
    .byte VOICE, 2
    .byte VOL, 80
    .byte N21, Dn4
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, Dn3
    .byte W28
    .byte N14, An2
    .byte W14
    .byte VOICE, 2
    .byte VOL, 80
    .byte N14, An3
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, Bn2
    .byte W21
    .byte N14, Dn3
    .byte W21
    .byte N14, Dn3
    .byte VOICE, 2
    .byte VOL, 80
    .byte N21, Dn4
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, Dn3
    .byte W28
    .byte N14, An2
    .byte W14
    .byte VOICE, 2
    .byte VOL, 80
    .byte N14, An3
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, Bn2
    .byte W21
    .byte N14, Dn3
    .byte W21
    .byte N14, Dn3
    .byte VOICE, 2
    .byte VOL, 80
    .byte N21, Cn4
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, Dn3
    .byte W28
    .byte N14, An2
    .byte W14
    .byte VOICE, 2
    .byte VOL, 80
    .byte N14, Gn3
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, Bn2
    .byte W21
    .byte N14, Dn3
    .byte W21
    .byte N14, Dn3
    .byte VOICE, 2
    .byte VOL, 80
    .byte N21, Dn4
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, Dn3
    .byte W28
    .byte N14, An2
    .byte W14
    .byte VOICE, 2
    .byte VOL, 80
    .byte N14, An3
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, Bn2
    .byte W21
    .byte N14, Dn3
    .byte W21
    .byte N14, Dn3
    .byte VOICE, 2
    .byte VOL, 80
    .byte N21, Dn4
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, Dn3
    .byte W28
    .byte N14, Dn3
    .byte W14
    .byte VOICE, 2
    .byte VOL, 80
    .byte N21, An3
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, Fs3
    .byte W14
    .byte N14, Gn3
    .byte W21
    .byte N14, Gn3
    .byte VOICE, 2
    .byte VOL, 80
    .byte N21, Gn3
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, Gn3
    .byte W28
    .byte N14, Dn3
    .byte W14
    .byte VOICE, 2
    .byte VOL, 80
    .byte N14, Gn3
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, En3
    .byte W21
    .byte N14, Gn3
    .byte W21
    .byte N14, Gn3
    .byte VOICE, 2
    .byte VOL, 80
    .byte N21, Gn3
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, Gn3
    .byte W28
    .byte N14, Dn3
    .byte W14
    .byte VOICE, 2
    .byte VOL, 80
    .byte N14, Gn3
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, En3
    .byte W21
    .byte N14, Fs3
    .byte W21
    .byte N14, Fs3
    .byte VOICE, 2
    .byte VOL, 80
    .byte N21, Cs4
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, Fs3
    .byte W28
    .byte N14, Cs3
    .byte W14
    .byte VOICE, 2
    .byte VOL, 80
    .byte N14, An3
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, En3
    .byte W21
    .byte N14, Fs3
    .byte W21
    .byte N14, Fs3
    .byte VOICE, 2
    .byte VOL, 80
    .byte N21, En4
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, Fs3
    .byte W28
    .byte N14, Cs3
    .byte W14
    .byte VOICE, 2
    .byte VOL, 80
    .byte N14, An3
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, En3
    .byte W21
    .byte N14, En3
    .byte W21
    .byte N14, En3
    .byte VOICE, 2
    .byte VOL, 80
    .byte N21, Gn3
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, En3
    .byte W28
    .byte N14, En3
    .byte W14
    .byte VOICE, 2
    .byte VOL, 80
    .byte N14, Bn3
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, Gn3
    .byte W21
    .byte N14, An3
    .byte W21
    .byte N14, An3
    .byte VOICE, 2
    .byte VOL, 80
    .byte N21, Gn3
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, An3
    .byte W28
    .byte N14, En3
    .byte W14
    .byte VOICE, 2
    .byte VOL, 80
    .byte N14, An3
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, An3
    .byte W21
    .byte N14, Dn3
    .byte W21
    .byte N14, Dn3
    .byte VOICE, 2
    .byte VOL, 80
    .byte N21, An3
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, Dn3
    .byte W28
    .byte N14, An2
    .byte W14
    .byte VOICE, 2
    .byte VOL, 80
    .byte N14, An3
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, Bn2
    .byte W21
    .byte N14, Dn3
    .byte W21
    .byte N14, Dn3
    .byte VOICE, 2
    .byte VOL, 80
    .byte N21, An3
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, Dn3
    .byte W28
    .byte N14, An2
    .byte W14
    .byte VOICE, 2
    .byte VOL, 56
    .byte N14, En3
    .byte N14, Fs3
    .byte N14, An3
    .byte W14
    .byte VOL, 56
    .byte N05, Cs4
    .byte N72, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, An2
    .byte W14
    .byte VOICE, 2
    .byte VOL, 56
    .byte N28, An3
    .byte W14
    .byte N48, Cn4
    .byte TIE, Cn4
    .byte W01
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, Dn3
    .byte W14
    .byte VOICE, 2
    .byte VOL, 56
    .byte N05, Ds4
    .byte N24, En4
    .byte TIE, En4
    .byte W01
    .byte N14, Dn4
    .byte VOL, 80
    .byte N21, Gn3
    .byte VOL, 56
    .byte N14, Cn4
    .byte W14
    .byte VOL, 56
    .byte N05, Cs4
    .byte N18, Dn4
    .byte W14
    .byte N14, Fs3
    .byte VOL, 80
    .byte N21, Fs3
    .byte VOL, 56
    .byte N76, An3
    .byte TIE, An3
    .byte W01
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, Dn3
    .byte W21
    .byte N14, Dn3
    .byte VOICE, 2
    .byte VOL, 80
    .byte N21, Dn4
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, Dn3
    .byte W28
    .byte N14, An2
    .byte W14
    .byte VOICE, 2
    .byte VOL, 56
    .byte N14, En3
    .byte N14, Fs3
    .byte N14, An3
    .byte W14
    .byte N05, Cs4
    .byte N72, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, An2
    .byte W14
    .byte VOICE, 2
    .byte VOL, 56
    .byte N28, An3
    .byte W14
    .byte N48, Cn4
    .byte TIE, Cn4
    .byte W01
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, Dn3
    .byte W14
    .byte VOICE, 2
    .byte VOL, 56
    .byte N05, Ds4
    .byte N24, En4
    .byte TIE, En4
    .byte W01
    .byte N14, Dn4
    .byte VOL, 80
    .byte N21, Gn3
    .byte VOL, 56
    .byte N14, Cn4
    .byte W14
    .byte VOL, 56
    .byte N21, Dn4
    .byte W14
    .byte N96, Fs4
    .byte TIE, Fs4
    .byte W02
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, Dn3
    .byte W21
    .byte N14, Dn3
    .byte VOICE, 2
    .byte VOL, 80
    .byte N21, Dn4
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, Dn3
    .byte W28
    .byte VOICE, 2
    .byte VOL, 56
    .byte N14, Dn4
    .byte W14
    .byte N14, Dn4
    .byte N14, En4
    .byte N14, Fs4
    .byte W14
    .byte N05, Fs4
    .byte N96, Gn4
    .byte TIE, Gn4
    .byte W20
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, Gn3
    .byte W21
    .byte N14, Gn3
    .byte VOICE, 2
    .byte VOL, 56
    .byte N05, Fs4
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W01
    .byte W14
    .byte N28, Fs4
    .byte W14
    .byte VOL, 80
    .byte N14, Gn3
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, En3
    .byte W21
    .byte VOICE, 2
    .byte VOL, 56
    .byte N05, En4
    .byte N96, Fs4
    .byte TIE, Fs4
    .byte W20
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, Fs3
    .byte W21
    .byte N14, Fs3
    .byte VOICE, 2
    .byte VOL, 56
    .byte N05, En4
    .byte N24, Fs4
    .byte TIE, Fs4
    .byte W01
    .byte W14
    .byte N28, En4
    .byte W14
    .byte VOL, 80
    .byte N14, An3
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, En3
    .byte W21
    .byte VOICE, 2
    .byte VOL, 56
    .byte N05, Ds4
    .byte N96, En4
    .byte TIE, En4
    .byte W20
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, An3
    .byte W21
    .byte N14, An3
    .byte VOICE, 2
    .byte VOL, 56
    .byte N05, As3
    .byte N24, Bn3
    .byte TIE, Bn3
    .byte W01
    .byte W14
    .byte N28, An3
    .byte W14
    .byte N28, Gn3
    .byte W14
    .byte N05, Fs3
    .byte N18, Gn3
    .byte W14
    .byte N96, Fs3
    .byte TIE, Fs3
    .byte W02
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, Dn3
    .byte W21
    .byte N14, Dn3
    .byte VOICE, 2
    .byte VOL, 80
    .byte N21, Dn4
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, Dn3
    .byte W21
    .byte VOL, 64
    .byte N05, Gs3
    .byte N18, An3
    .byte W14
    .byte N14, An3
    .byte W14
    .byte N14, Gs3
    .byte W14
    .byte N14, Gn3
    .byte W21
    .byte N14, Cn3
    .byte W21
    .byte N14, Cn3
    .byte W21
    .byte VOICE, 2
    .byte VOL, 56
    .byte N14, En3
    .byte N05, Gn3
    .byte W04
    .byte N05, Cn4
    .byte W04
    .byte N05, En4
    .byte W04
    .byte W28
    .byte VOICE, 1
    .byte VOL, 64
    .byte N14, Cn3
    .byte W21
    .byte N14, Cn3
    .byte W21
    .byte N14, Cn3
    .byte W21
    .byte VOICE, 2
    .byte VOL, 56
    .byte N05, Fs4
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W01
    .byte N14, Fs4
    .byte W14
    .byte N14, En4
    .byte W14
    .byte VOL, 56
    .byte N05, Fn4
    .byte N18, Fs4
    .byte W14
    .byte N42, Dn4
    .byte W14
    .byte N14, Fs3
    .byte N05, An3
    .byte W04
    .byte N05, Dn4
    .byte W04
    .byte N05, Fs4
    .byte W04
    .byte W28
    .byte VOICE, 1
    .byte VOL, 72
    .byte N14, Dn3
    .byte W21
    .byte N14, Dn3
    .byte W21
    .byte N14, Dn3
    .byte W21
    .byte VOL, 64
    .byte N05, Gs3
    .byte N18, An3
    .byte W14
    .byte N14, An3
    .byte W14
    .byte N14, Gs3
    .byte W14
    .byte N14, Gn3
    .byte W21
    .byte N14, Cn3
    .byte W21
    .byte N14, Cn3
    .byte W21
    .byte VOICE, 2
    .byte VOL, 56
    .byte N14, En3
    .byte N05, Gn3
    .byte W04
    .byte N05, Cn4
    .byte W04
    .byte N05, En4
    .byte W04
    .byte W28
    .byte VOICE, 1
    .byte VOL, 64
    .byte N14, Cn3
    .byte W21
    .byte N14, Cn3
    .byte W21
    .byte N14, Cn3
    .byte W21
    .byte VOICE, 2
    .byte VOL, 56
    .byte N05, Fs4
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W01
    .byte N14, Fs4
    .byte W14
    .byte N14, En4
    .byte W14
    .byte VOL, 64
    .byte N96, Dn4
    .byte TIE, Dn4
    .byte W72
    .byte W21
    .byte N05, Gs4
    .byte N24, An4
    .byte TIE, An4
    .byte W01
    .byte N14, An4
    .byte W21
    .byte N14, An4
    .byte W14
    .byte N21, Dn4
    .byte W14
    .byte N96, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte N48, Cs4
    .byte TIE, Cs4
    .byte W01
    .byte W21
    .byte VOL, 56
    .byte N06, En3
    .byte N06, An3
    .byte N05, Cs4
    .byte N06, En4
    .byte N06, An4
    .byte N05, Cs5
    .byte N06, An3
    .byte N06, Cs4
    .byte N05, En4
    .byte N06, An4
    .byte N06, Cs5
    .byte N05, En5
    .byte VOL, 64
    .byte N76, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte W21
    .byte N14, En4
    .byte W14
    .byte N14, Fs4
    .byte W14
    .byte N21, Gn4
    .byte W21
    .byte N60, Dn5
    .byte TIE, Dn5
    .byte W03
    .byte N14, Cs5
    .byte W14
    .byte N14, Bn4
    .byte W14
    .byte N21, An4
    .byte W14
    .byte N68, Fs4
    .byte TIE, Fs4
    .byte W02
    .byte N14, Dn4
    .byte W14
    .byte N68, Gn4
    .byte TIE, Gn4
    .byte W02
    .byte W14
    .byte N32, Fs4
    .byte TIE, Fs4
    .byte W03
    .byte N32, En4
    .byte TIE, En4
    .byte W03
    .byte N76, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte N14, En4
    .byte W14
    .byte N14, Fs4
    .byte W14
    .byte N76, Bn3
    .byte TIE, Bn3
    .byte W01
    .byte N21, Cs4
    .byte N21, Dn4
    .byte W21
    .byte N96, Dn4
    .byte TIE, Dn4
    .byte W44
    .byte N48, Cs4
    .byte TIE, Cs4
    .byte W01
    .byte VOICE, 1
    .byte VOL, 56
    .byte N05, Gn3
    .byte N04, Gs3
    .byte N14, An3
    .byte W14
    .byte N14, An3
    .byte N21, Bn3
    .byte N21, Cs4
    .byte N21, En4
    .byte VOICE, 2
    .byte VOL, 64
    .byte N76, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte W21
    .byte N14, En4
    .byte W14
    .byte N14, Fs4
    .byte W14
    .byte N21, Gn4
    .byte W21
    .byte N60, Dn5
    .byte TIE, Dn5
    .byte W03
    .byte N14, Cs5
    .byte W14
    .byte N14, Bn4
    .byte W14
    .byte N21, An4
    .byte W14
    .byte N68, Fs4
    .byte TIE, Fs4
    .byte W02
    .byte N14, Dn4
    .byte W14
    .byte N68, Gn4
    .byte TIE, Gn4
    .byte W02
    .byte W14
    .byte N32, Fs4
    .byte TIE, Fs4
    .byte W03
    .byte N32, En4
    .byte TIE, En4
    .byte W03
    .byte N76, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte N14, En4
    .byte W14
    .byte N14, Fs4
    .byte W14
    .byte N76, Bn3
    .byte TIE, Bn3
    .byte W01
    .byte N21, Cs4
    .byte N21, Dn4
    .byte W21
    .byte N56, Dn4
    .byte N21, En4
    .byte N21, Dn4
    .byte W21
    .byte N21, Cs4
    .byte W21
    .byte N48, En4
    .byte TIE, En4
    .byte W01
    .byte N21, Dn4
    .byte N21, Cs4
    .byte W21
    .byte N21, An3
    .byte W21
    .byte N96, Gn3
    .byte TIE, Gn3
    .byte W23
    .byte N96, Fs3
    .byte TIE, Fs3
    .byte W23
    .byte W21
    .byte N90, Gn3
    .byte TIE, Gn3
    .byte W01
    .byte W21
    .byte N96, Gn3
    .byte TIE, Gn3
    .byte W09
    .byte W32
    .byte W03
    .byte GOTO
    .word mus_tcg_duelthemeclubmember_1_mainloop1

mus_tcg_duelthemeclubmember_2:
	.byte KEYSH, mus_tcg_duelthemeclubmember_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
    .byte VOICE, 6
mus_tcg_duelthemeclubmember_2_mainloop1:
    .byte W96
    .byte W23
    .byte W96
    .byte W23
    .byte W96
    .byte W23
    .byte W96
    .byte W23
    .byte W96
    .byte W23
    .byte W96
    .byte W23
    .byte W96
    .byte W23
    .byte W68
    .byte W02
    .byte W28
    .byte VOL, 80
    .byte N14, An3
    .byte N14, Bn3
    .byte N14, Dn4
    .byte VOL, 24
    .byte N14, Dn4
    .byte VOL, 80
    .byte N05, Fn4
    .byte N80, Fs4
    .byte TIE, Fs4
    .byte W01
    .byte VOL, 24
    .byte N14, Fs4
    .byte VOL, 80
    .byte N28, Dn4
    .byte VOL, 24
    .byte N14, Dn4
    .byte VOL, 80
    .byte N05, Ds4
    .byte N44, En4
    .byte TIE, En4
    .byte W02
    .byte VOL, 24
    .byte N21, En4
    .byte VOL, 80
    .byte N05, Fs4
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W01
    .byte N14, Fs4
    .byte VOL, 24
    .byte N21, Fs4
    .byte VOL, 80
    .byte N14, En4
    .byte VOL, 24
    .byte N14, En4
    .byte VOL, 80
    .byte N05, Fn4
    .byte N18, Fs4
    .byte VOL, 24
    .byte N14, Fs4
    .byte VOL, 80
    .byte N14, An3
    .byte W21
    .byte VOL, 80
    .byte N76, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte VOL, 24
    .byte N90, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte VOL, 80
    .byte N14, An3
    .byte N14, Bn3
    .byte N14, Dn4
    .byte VOL, 24
    .byte N14, Dn4
    .byte VOL, 80
    .byte N05, Fn4
    .byte N80, Fs4
    .byte TIE, Fs4
    .byte W01
    .byte VOL, 24
    .byte N14, Fs4
    .byte VOL, 80
    .byte N28, Dn4
    .byte VOL, 24
    .byte N14, Dn4
    .byte VOL, 80
    .byte N05, Ds4
    .byte N44, En4
    .byte TIE, En4
    .byte W02
    .byte VOL, 24
    .byte N21, En4
    .byte VOL, 80
    .byte N05, Fs4
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W01
    .byte N14, Fs4
    .byte VOL, 24
    .byte N21, Fs4
    .byte VOL, 80
    .byte N14, En4
    .byte VOL, 24
    .byte N14, En4
    .byte VOL, 80
    .byte N21, Fs4
    .byte VOL, 24
    .byte N14, Fs4
    .byte VOL, 80
    .byte N96, An4
    .byte TIE, An4
    .byte W02
    .byte VOL, 24
    .byte N76, An4
    .byte TIE, An4
    .byte W01
    .byte VOL, 80
    .byte N14, Fs4
    .byte VOL, 24
    .byte N14, Fs4
    .byte VOL, 80
    .byte N14, Fs4
    .byte N14, Gn4
    .byte N14, An4
    .byte VOL, 24
    .byte N14, An4
    .byte VOL, 80
    .byte N05, As4
    .byte N96, Bn4
    .byte TIE, Bn4
    .byte W20
    .byte VOL, 24
    .byte N32, Bn4
    .byte TIE, Bn4
    .byte W03
    .byte VOL, 80
    .byte N05, As4
    .byte N32, Bn4
    .byte N28, An4
    .byte VOL, 24
    .byte N14, An4
    .byte VOL, 80
    .byte N21, Gn4
    .byte VOL, 24
    .byte N21, Gn4
    .byte VOL, 80
    .byte N05, Gs4
    .byte N96, An4
    .byte TIE, An4
    .byte W20
    .byte VOL, 24
    .byte N32, An4
    .byte TIE, An4
    .byte W03
    .byte VOL, 80
    .byte N05, Gs4
    .byte N32, An4
    .byte N32, Gn4
    .byte TIE, Gn4
    .byte W03
    .byte N28, Fs4
    .byte VOL, 24
    .byte N14, Fs4
    .byte VOL, 80
    .byte N05, Fs4
    .byte N96, Gn4
    .byte TIE, Gn4
    .byte W20
    .byte VOL, 24
    .byte N32, Gn4
    .byte TIE, Gn4
    .byte W03
    .byte VOL, 80
    .byte N05, Fs4
    .byte N32, Gn4
    .byte N32, Fs4
    .byte TIE, Fs4
    .byte W03
    .byte N28, En4
    .byte VOL, 24
    .byte N14, En4
    .byte VOL, 80
    .byte N05, Ds4
    .byte N18, En4
    .byte VOL, 24
    .byte N14, En4
    .byte VOL, 80
    .byte N96, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte VOL, 24
    .byte N68, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte W28
    .byte VOL, 80
    .byte N14, An3
    .byte N14, Bn3
    .byte N14, Dn4
    .byte VOL, 24
    .byte N14, Dn4
    .byte VOL, 80
    .byte N05, Fn4
    .byte N80, Fs4
    .byte TIE, Fs4
    .byte W01
    .byte VOL, 24
    .byte N14, Fs4
    .byte VOL, 80
    .byte N28, Dn4
    .byte VOL, 24
    .byte N14, Dn4
    .byte VOL, 80
    .byte N05, Ds4
    .byte N44, En4
    .byte TIE, En4
    .byte W02
    .byte VOL, 24
    .byte N21, En4
    .byte VOL, 80
    .byte N05, Fs4
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W01
    .byte N14, Fs4
    .byte VOL, 24
    .byte N21, Fs4
    .byte VOL, 80
    .byte N14, En4
    .byte VOL, 24
    .byte N14, En4
    .byte VOL, 80
    .byte N05, Fn4
    .byte N18, Fs4
    .byte VOL, 24
    .byte N14, Fs4
    .byte VOL, 80
    .byte N14, An3
    .byte W21
    .byte VOL, 80
    .byte N76, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte VOL, 24
    .byte N90, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte VOL, 80
    .byte N14, An3
    .byte N14, Bn3
    .byte N14, Dn4
    .byte VOL, 24
    .byte N14, Dn4
    .byte VOL, 80
    .byte N05, Fn4
    .byte N80, Fs4
    .byte TIE, Fs4
    .byte W01
    .byte VOL, 24
    .byte N14, Fs4
    .byte VOL, 80
    .byte N28, Dn4
    .byte VOL, 24
    .byte N14, Dn4
    .byte VOL, 80
    .byte N05, Ds4
    .byte N44, En4
    .byte TIE, En4
    .byte W02
    .byte VOL, 24
    .byte N21, En4
    .byte VOL, 80
    .byte N05, Fs4
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W01
    .byte N14, Fs4
    .byte VOL, 24
    .byte N21, Fs4
    .byte VOL, 80
    .byte N14, En4
    .byte VOL, 24
    .byte N14, En4
    .byte VOL, 80
    .byte N21, Fs4
    .byte VOL, 24
    .byte N14, Fs4
    .byte VOL, 80
    .byte N96, An4
    .byte TIE, An4
    .byte W02
    .byte VOL, 24
    .byte N76, An4
    .byte TIE, An4
    .byte W01
    .byte VOL, 80
    .byte N14, Fs4
    .byte VOL, 24
    .byte N14, Fs4
    .byte VOL, 80
    .byte N14, Fs4
    .byte N14, Gn4
    .byte N14, An4
    .byte VOL, 24
    .byte N14, An4
    .byte VOL, 80
    .byte N05, As4
    .byte N96, Bn4
    .byte TIE, Bn4
    .byte W20
    .byte VOL, 24
    .byte N32, Bn4
    .byte TIE, Bn4
    .byte W03
    .byte VOL, 80
    .byte N05, As4
    .byte N32, Bn4
    .byte N28, An4
    .byte VOL, 24
    .byte N14, An4
    .byte VOL, 80
    .byte N21, Gn4
    .byte VOL, 24
    .byte N21, Gn4
    .byte VOL, 80
    .byte N05, Gs4
    .byte N96, An4
    .byte TIE, An4
    .byte W20
    .byte VOL, 24
    .byte N32, An4
    .byte TIE, An4
    .byte W03
    .byte VOL, 80
    .byte N05, Gs4
    .byte N32, An4
    .byte N32, Gn4
    .byte TIE, Gn4
    .byte W03
    .byte N28, Fs4
    .byte VOL, 24
    .byte N14, Fs4
    .byte VOL, 80
    .byte N05, Fs4
    .byte N96, Gn4
    .byte TIE, Gn4
    .byte W20
    .byte VOL, 24
    .byte N32, Gn4
    .byte TIE, Gn4
    .byte W03
    .byte VOL, 80
    .byte N05, Fs4
    .byte N32, Gn4
    .byte N32, Fs4
    .byte TIE, Fs4
    .byte W03
    .byte N28, En4
    .byte VOL, 24
    .byte N14, En4
    .byte VOL, 80
    .byte N05, Ds4
    .byte N18, En4
    .byte VOL, 24
    .byte N14, En4
    .byte VOL, 80
    .byte N96, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte VOL, 24
    .byte N68, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte VOICE, 5
    .byte VOL, 80
    .byte N05, Cs4
    .byte N18, Dn4
    .byte W14
    .byte N14, Dn4
    .byte W14
    .byte N14, Cs4
    .byte W14
    .byte N14, Cn4
    .byte W21
    .byte N14, Gn3
    .byte W21
    .byte N14, Gn3
    .byte W21
    .byte VOICE, 6
    .byte VOL, 80
    .byte N14, Gn3
    .byte N05, Cn4
    .byte VOL, 24
    .byte N04, Cn4
    .byte VOL, 80
    .byte N05, En4
    .byte VOL, 24
    .byte N04, En4
    .byte VOL, 80
    .byte N05, Gn4
    .byte VOL, 24
    .byte N04, Gn4
    .byte W28
    .byte VOICE, 5
    .byte VOL, 80
    .byte N14, Gn3
    .byte W21
    .byte N14, Gn3
    .byte W21
    .byte N14, Gn3
    .byte W21
    .byte VOICE, 6
    .byte VOL, 80
    .byte N05, As4
    .byte N24, Bn4
    .byte TIE, Bn4
    .byte W01
    .byte N14, An4
    .byte VOL, 24
    .byte N14, An4
    .byte VOL, 80
    .byte N14, Gn4
    .byte VOL, 24
    .byte N14, Gn4
    .byte VOL, 80
    .byte N05, Gs4
    .byte N18, An4
    .byte VOL, 24
    .byte N14, An4
    .byte VOL, 80
    .byte N42, Fs4
    .byte VOL, 24
    .byte N14, Fs4
    .byte VOL, 80
    .byte N14, An3
    .byte N05, Dn4
    .byte VOL, 24
    .byte N04, Dn4
    .byte VOL, 80
    .byte N05, Fs4
    .byte VOL, 24
    .byte N04, Fs4
    .byte VOL, 80
    .byte N05, An4
    .byte VOL, 24
    .byte N04, An4
    .byte W28
    .byte VOICE, 5
    .byte VOL, 80
    .byte N14, An3
    .byte W21
    .byte N14, An3
    .byte W21
    .byte N14, An3
    .byte W21
    .byte N05, Cs4
    .byte N18, Dn4
    .byte W14
    .byte N14, Dn4
    .byte W14
    .byte N14, Cs4
    .byte W14
    .byte N14, Cn4
    .byte W21
    .byte N14, Gn3
    .byte W21
    .byte N14, Gn3
    .byte W21
    .byte VOICE, 6
    .byte VOL, 80
    .byte N14, Gn3
    .byte N05, Cn4
    .byte VOL, 24
    .byte N04, Cn4
    .byte VOL, 80
    .byte N05, En4
    .byte VOL, 24
    .byte N04, En4
    .byte VOL, 80
    .byte N05, Gn4
    .byte VOL, 24
    .byte N04, Gn4
    .byte W28
    .byte VOICE, 5
    .byte VOL, 80
    .byte N14, Gn3
    .byte W21
    .byte N14, Gn3
    .byte W21
    .byte N14, Gn3
    .byte W21
    .byte VOICE, 6
    .byte VOL, 80
    .byte N05, As4
    .byte N24, Bn4
    .byte TIE, Bn4
    .byte W01
    .byte N14, An4
    .byte VOL, 24
    .byte N14, An4
    .byte VOL, 80
    .byte N14, Gn4
    .byte VOL, 24
    .byte N14, Gn4
    .byte VOL, 80
    .byte N05, Gs4
    .byte N96, An4
    .byte TIE, An4
    .byte W68
    .byte W01
    .byte VOL, 24
    .byte N21, An4
    .byte VOL, 80
    .byte N05, Cs5
    .byte N24, Dn5
    .byte TIE, Dn5
    .byte W01
    .byte N14, Cs5
    .byte VOL, 24
    .byte N21, Cs5
    .byte VOL, 80
    .byte N14, Bn4
    .byte VOL, 24
    .byte N14, Bn4
    .byte VOL, 80
    .byte N05, As4
    .byte N18, Bn4
    .byte VOL, 24
    .byte N14, Bn4
    .byte VOL, 80
    .byte N96, An4
    .byte TIE, An4
    .byte W48
    .byte W03
    .byte VOL, 24
    .byte N21, An4
    .byte VOL, 56
    .byte N06, An3
    .byte N06, Cs4
    .byte N05, En4
    .byte N06, An4
    .byte N06, Cs5
    .byte N05, En5
    .byte N06, Cs4
    .byte N06, En4
    .byte N05, An4
    .byte N06, Cs5
    .byte N06, En5
    .byte N05, An5
    .byte VOL, 80
    .byte N05, Fn4
    .byte N72, Fs4
    .byte TIE, Fs4
    .byte W02
    .byte VOL, 24
    .byte N21, Fs4
    .byte VOL, 80
    .byte N14, Gn4
    .byte VOL, 24
    .byte N14, Gn4
    .byte VOL, 80
    .byte N14, An4
    .byte VOL, 24
    .byte N14, An4
    .byte VOL, 80
    .byte N21, Bn4
    .byte VOL, 24
    .byte N21, Bn4
    .byte VOL, 80
    .byte N05, Fn5
    .byte N60, Fs5
    .byte N14, En5
    .byte VOL, 24
    .byte N14, En5
    .byte VOL, 80
    .byte N14, Dn5
    .byte VOL, 24
    .byte N14, Dn5
    .byte VOL, 80
    .byte N21, Cs5
    .byte VOL, 24
    .byte N14, Cs5
    .byte VOL, 80
    .byte N68, An4
    .byte TIE, An4
    .byte W02
    .byte N14, Fs4
    .byte VOL, 24
    .byte N14, Fs4
    .byte VOL, 80
    .byte N05, As4
    .byte N66, Bn4
    .byte TIE, Bn4
    .byte W01
    .byte VOL, 24
    .byte N14, Bn4
    .byte VOL, 80
    .byte N32, An4
    .byte TIE, An4
    .byte W03
    .byte N32, Gn4
    .byte TIE, Gn4
    .byte W03
    .byte N76, Fs4
    .byte TIE, Fs4
    .byte W01
    .byte N14, Gn4
    .byte VOL, 24
    .byte N14, Gn4
    .byte VOL, 80
    .byte N14, An4
    .byte VOL, 24
    .byte N14, An4
    .byte VOL, 80
    .byte N76, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte N21, En4
    .byte N21, Fs4
    .byte VOL, 24
    .byte N21, Fs4
    .byte VOL, 80
    .byte N96, An4
    .byte TIE, An4
    .byte W92
    .byte W01
    .byte VOICE, 5
    .byte VOL, 80
    .byte N05, Bn3
    .byte N04, Cn4
    .byte N14, Cs4
    .byte W14
    .byte N14, Cs4
    .byte N21, Dn4
    .byte N21, En4
    .byte N21, Gn4
    .byte VOICE, 6
    .byte VOL, 80
    .byte N05, Fn4
    .byte N72, Fs4
    .byte TIE, Fs4
    .byte W02
    .byte VOL, 24
    .byte N21, Fs4
    .byte VOL, 80
    .byte N14, Gn4
    .byte VOL, 24
    .byte N14, Gn4
    .byte VOL, 80
    .byte N14, An4
    .byte VOL, 24
    .byte N14, An4
    .byte VOL, 80
    .byte N21, Bn4
    .byte VOL, 24
    .byte N21, Bn4
    .byte VOL, 80
    .byte N05, Fn5
    .byte N60, Fs5
    .byte N14, En5
    .byte VOL, 24
    .byte N14, En5
    .byte VOL, 80
    .byte N14, Dn5
    .byte VOL, 24
    .byte N14, Dn5
    .byte VOL, 80
    .byte N21, Cs5
    .byte VOL, 24
    .byte N14, Cs5
    .byte VOL, 80
    .byte N68, An4
    .byte TIE, An4
    .byte W02
    .byte N14, Fs4
    .byte VOL, 24
    .byte N14, Fs4
    .byte VOL, 80
    .byte N05, As4
    .byte N66, Bn4
    .byte TIE, Bn4
    .byte W01
    .byte VOL, 24
    .byte N14, Bn4
    .byte VOL, 80
    .byte N32, An4
    .byte TIE, An4
    .byte W03
    .byte N32, Gn4
    .byte TIE, Gn4
    .byte W03
    .byte N76, Fs4
    .byte TIE, Fs4
    .byte W01
    .byte N14, Gn4
    .byte VOL, 24
    .byte N14, Gn4
    .byte VOL, 80
    .byte N14, An4
    .byte VOL, 24
    .byte N14, An4
    .byte VOL, 80
    .byte N76, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte N21, En4
    .byte N21, Fs4
    .byte VOL, 24
    .byte N21, Fs4
    .byte VOL, 80
    .byte N05, Gs4
    .byte N44, An4
    .byte TIE, An4
    .byte W02
    .byte N21, Gn4
    .byte N21, Fs4
    .byte VOL, 24
    .byte N21, Fs4
    .byte VOL, 80
    .byte N21, En4
    .byte VOL, 24
    .byte N21, En4
    .byte VOL, 80
    .byte N05, Fs4
    .byte N44, Gn4
    .byte TIE, Gn4
    .byte W02
    .byte N21, Fs4
    .byte N21, En4
    .byte VOL, 24
    .byte N21, En4
    .byte VOL, 80
    .byte N21, Dn4
    .byte VOL, 24
    .byte N21, Dn4
    .byte VOL, 80
    .byte N96, Dn4
    .byte TIE, Dn4
    .byte W23
    .byte N96, Dn4
    .byte TIE, Dn4
    .byte W23
    .byte VOL, 24
    .byte N21, Dn4
    .byte VOL, 80
    .byte N90, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte VOL, 24
    .byte N21, Dn4
    .byte VOL, 80
    .byte N96, Dn4
    .byte TIE, Dn4
    .byte W09
    .byte W32
    .byte W03
    .byte GOTO
    .word mus_tcg_duelthemeclubmember_2_mainloop1

mus_tcg_duelthemeclubmember_3:
	.byte KEYSH, mus_tcg_duelthemeclubmember_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte VOL, 16
    .byte VOICE, 12
mus_tcg_duelthemeclubmember_3_mainloop1:
    .byte N14, Dn2
    .byte W21
    .byte N14, Dn2
    .byte W21
    .byte N14, Dn2
    .byte W21
    .byte W14
    .byte N14, An2
    .byte W14
    .byte N14, An2
    .byte N14, Bn2
    .byte W21
    .byte N14, Dn2
    .byte W21
    .byte N14, Dn2
    .byte W21
    .byte N14, Dn2
    .byte W21
    .byte W14
    .byte N14, An2
    .byte W14
    .byte N14, An2
    .byte N14, Bn2
    .byte W21
    .byte N14, Dn2
    .byte W21
    .byte N14, Dn2
    .byte W21
    .byte N14, Dn2
    .byte W21
    .byte W14
    .byte N14, An2
    .byte W14
    .byte N14, An2
    .byte N14, Bn2
    .byte W21
    .byte N14, Dn2
    .byte W21
    .byte N14, Dn2
    .byte W21
    .byte N14, Dn2
    .byte W21
    .byte W14
    .byte N14, An2
    .byte W14
    .byte N14, An2
    .byte N14, Bn2
    .byte W21
    .byte N14, Dn2
    .byte W21
    .byte N14, Dn2
    .byte N21, Dn4
    .byte N14, Dn2
    .byte W28
    .byte N14, An2
    .byte W14
    .byte N14, An2
    .byte N14, Bn2
    .byte W21
    .byte N14, Dn2
    .byte W21
    .byte N14, Dn2
    .byte N21, Dn4
    .byte N14, Dn2
    .byte W28
    .byte N14, An2
    .byte W14
    .byte N14, An2
    .byte N14, Bn2
    .byte W21
    .byte N14, Dn2
    .byte W21
    .byte N14, Dn2
    .byte N21, Dn4
    .byte N14, Dn2
    .byte W28
    .byte N14, An2
    .byte W14
    .byte N14, An2
    .byte N14, Bn2
    .byte W21
    .byte N14, Dn2
    .byte W21
    .byte N14, Dn2
    .byte N21, Dn4
    .byte N14, Dn2
    .byte W28
    .byte N14, An2
    .byte W14
    .byte N14, An2
    .byte N14, Bn2
    .byte W21
    .byte N14, Dn2
    .byte W21
    .byte N14, Dn2
    .byte N21, An3
    .byte N14, Dn2
    .byte W28
    .byte N14, An2
    .byte W14
    .byte N14, An2
    .byte N14, Bn2
    .byte W21
    .byte N14, Dn2
    .byte W21
    .byte N14, Dn2
    .byte N21, Gn3
    .byte N14, Dn2
    .byte W28
    .byte N14, An2
    .byte W14
    .byte N14, An2
    .byte N14, Bn2
    .byte W21
    .byte N14, Dn2
    .byte W21
    .byte N14, Dn2
    .byte N21, An3
    .byte N14, Dn2
    .byte W28
    .byte N14, An2
    .byte W14
    .byte N14, An2
    .byte N14, Bn2
    .byte W21
    .byte N14, Dn2
    .byte W21
    .byte N14, Dn2
    .byte N21, An3
    .byte N14, Dn2
    .byte W28
    .byte N14, An2
    .byte W14
    .byte N14, An2
    .byte N14, Bn2
    .byte W21
    .byte N14, Dn2
    .byte W21
    .byte N14, Dn2
    .byte N21, An3
    .byte N14, Dn2
    .byte W28
    .byte N14, An2
    .byte W14
    .byte N14, An2
    .byte N14, Bn2
    .byte W21
    .byte N14, Dn2
    .byte W21
    .byte N14, Dn2
    .byte N21, Gn3
    .byte N14, Dn2
    .byte W28
    .byte N14, An2
    .byte W14
    .byte N14, An2
    .byte N14, Bn2
    .byte W21
    .byte N14, Dn2
    .byte W21
    .byte N14, Dn2
    .byte N21, An3
    .byte N14, Dn2
    .byte W28
    .byte N14, An2
    .byte W14
    .byte N14, An2
    .byte N14, Bn2
    .byte W21
    .byte N14, Dn2
    .byte W21
    .byte N14, Dn2
    .byte N21, An3
    .byte N14, Dn2
    .byte W28
    .byte N14, Dn2
    .byte W14
    .byte N21, En2
    .byte N14, Fs2
    .byte W14
    .byte N14, Gn2
    .byte W21
    .byte N14, Gn2
    .byte N21, Bn3
    .byte N14, Gn2
    .byte W28
    .byte N14, Dn2
    .byte W14
    .byte N14, Dn2
    .byte N14, En2
    .byte W21
    .byte N14, Gn2
    .byte W21
    .byte N14, Gn2
    .byte N21, Bn3
    .byte N14, Gn2
    .byte W28
    .byte N14, Dn2
    .byte W14
    .byte N14, Dn2
    .byte N14, En2
    .byte W21
    .byte N14, Fs2
    .byte W21
    .byte N14, Fs2
    .byte N21, An3
    .byte N14, Fs2
    .byte W28
    .byte N14, Cs2
    .byte W14
    .byte N14, Cs2
    .byte N14, En2
    .byte W21
    .byte N14, Fs2
    .byte W21
    .byte N14, Fs2
    .byte N21, Cs4
    .byte N14, Fs2
    .byte W28
    .byte N14, Cs2
    .byte W14
    .byte N14, Cs2
    .byte N14, En2
    .byte W21
    .byte N14, En2
    .byte W21
    .byte N14, En2
    .byte N21, Bn3
    .byte N14, En2
    .byte W28
    .byte N14, En2
    .byte W14
    .byte N14, Fs2
    .byte N14, Gn2
    .byte W21
    .byte N14, An2
    .byte W21
    .byte N14, An2
    .byte N21, Bn3
    .byte N14, An2
    .byte W28
    .byte N14, En2
    .byte W14
    .byte N14, Fs2
    .byte N14, An2
    .byte W21
    .byte N14, Dn2
    .byte W21
    .byte N14, Dn2
    .byte N21, Fs3
    .byte N14, Dn2
    .byte W28
    .byte N14, An2
    .byte W14
    .byte N14, An2
    .byte N14, Bn2
    .byte W21
    .byte N14, Dn2
    .byte W21
    .byte N14, Dn2
    .byte N21, Dn4
    .byte N14, Dn2
    .byte W28
    .byte N14, An2
    .byte W14
    .byte N14, An2
    .byte N14, Bn2
    .byte W21
    .byte N14, Dn2
    .byte W21
    .byte N14, Dn2
    .byte N21, An3
    .byte N14, Dn2
    .byte W28
    .byte N14, An2
    .byte W14
    .byte N14, An2
    .byte N14, Bn2
    .byte W21
    .byte N14, Dn2
    .byte W21
    .byte N14, Dn2
    .byte N21, Gn3
    .byte N14, Dn2
    .byte W28
    .byte N14, An2
    .byte W14
    .byte N14, An2
    .byte N14, Bn2
    .byte W21
    .byte N14, Dn2
    .byte W21
    .byte N14, Dn2
    .byte N21, An3
    .byte N14, Dn2
    .byte W28
    .byte N14, An2
    .byte W14
    .byte N14, An2
    .byte N14, Bn2
    .byte W21
    .byte N14, Dn2
    .byte W21
    .byte N14, Dn2
    .byte N21, An3
    .byte N14, Dn2
    .byte W28
    .byte N14, An2
    .byte W14
    .byte N14, An2
    .byte N14, Bn2
    .byte W21
    .byte N14, Dn2
    .byte W21
    .byte N14, Dn2
    .byte N21, An3
    .byte N14, Dn2
    .byte W28
    .byte N14, An2
    .byte W14
    .byte N14, An2
    .byte N14, Bn2
    .byte W21
    .byte N14, Dn2
    .byte W21
    .byte N14, Dn2
    .byte N21, Gn3
    .byte N14, Dn2
    .byte W28
    .byte N14, An2
    .byte W14
    .byte N14, An2
    .byte N14, Bn2
    .byte W21
    .byte N14, Dn2
    .byte W21
    .byte N14, Dn2
    .byte N21, An3
    .byte N14, Dn2
    .byte W28
    .byte N14, An2
    .byte W14
    .byte N14, An2
    .byte N14, Bn2
    .byte W21
    .byte N14, Dn2
    .byte W21
    .byte N14, Dn2
    .byte N21, An3
    .byte N14, Dn2
    .byte W28
    .byte N14, Dn2
    .byte W14
    .byte N21, En2
    .byte N14, Fs2
    .byte W14
    .byte N14, Gn2
    .byte W21
    .byte N14, Gn2
    .byte N21, Bn3
    .byte N14, Gn2
    .byte W28
    .byte N14, Dn2
    .byte W14
    .byte N14, Dn2
    .byte N14, En2
    .byte W21
    .byte N14, Gn2
    .byte W21
    .byte N14, Gn2
    .byte N21, Bn3
    .byte N14, Gn2
    .byte W28
    .byte N14, Dn2
    .byte W14
    .byte N14, Dn2
    .byte N14, En2
    .byte W21
    .byte N14, Fs2
    .byte W21
    .byte N14, Fs2
    .byte N21, An3
    .byte N14, Fs2
    .byte W28
    .byte N14, Cs2
    .byte W14
    .byte N14, Cs2
    .byte N14, En2
    .byte W21
    .byte N14, Fs2
    .byte W21
    .byte N14, Fs2
    .byte N21, Cs4
    .byte N14, Fs2
    .byte W28
    .byte N14, Cs2
    .byte W14
    .byte N14, Cs2
    .byte N14, En2
    .byte W21
    .byte N14, En2
    .byte W21
    .byte N14, En2
    .byte N21, Bn3
    .byte N14, En2
    .byte W28
    .byte N14, En2
    .byte W14
    .byte N14, Fs2
    .byte N14, Gn2
    .byte W21
    .byte N14, An2
    .byte W21
    .byte N14, An2
    .byte N21, Bn3
    .byte N14, An2
    .byte W28
    .byte N14, En2
    .byte W14
    .byte N14, Fs2
    .byte N14, An2
    .byte W21
    .byte N14, Dn2
    .byte W21
    .byte N14, Dn2
    .byte N21, An3
    .byte N14, Dn2
    .byte W28
    .byte N14, An2
    .byte W14
    .byte N14, An2
    .byte N14, Bn2
    .byte W21
    .byte N14, Dn2
    .byte W21
    .byte N14, Dn2
    .byte N21, An3
    .byte N14, Dn2
    .byte W21
    .byte N21, Dn2
    .byte W14
    .byte N14, Dn2
    .byte W14
    .byte N14, Cs2
    .byte W14
    .byte N14, Cn2
    .byte W21
    .byte N14, Cn2
    .byte W21
    .byte N14, Cn2
    .byte W21
    .byte N14, Cn3
    .byte N05, En3
    .byte W04
    .byte N05, Gn3
    .byte W04
    .byte N05, Cn4
    .byte W04
    .byte W28
    .byte N14, Cn2
    .byte W21
    .byte N14, Cn2
    .byte W21
    .byte N14, Cn2
    .byte W21
    .byte N28, Cn3
    .byte N14, Gn2
    .byte W14
    .byte N14, Cn3
    .byte W14
    .byte N14, Dn2
    .byte W21
    .byte N14, Dn2
    .byte W21
    .byte N14, Dn2
    .byte W21
    .byte N14, Dn3
    .byte N05, Fs3
    .byte W04
    .byte N05, An3
    .byte W04
    .byte N05, Dn4
    .byte W04
    .byte W28
    .byte N14, Dn2
    .byte W21
    .byte N14, Dn2
    .byte W21
    .byte N14, Dn2
    .byte W21
    .byte N21, Dn2
    .byte W14
    .byte N14, Dn2
    .byte W14
    .byte N14, Cs2
    .byte W14
    .byte N14, Cn2
    .byte W21
    .byte N14, Cn2
    .byte W21
    .byte N14, Cn2
    .byte W21
    .byte N14, Cn3
    .byte N05, En3
    .byte W04
    .byte N05, Gn3
    .byte W04
    .byte N05, Cn4
    .byte W04
    .byte W28
    .byte N14, Cn2
    .byte W21
    .byte N14, Cn2
    .byte W21
    .byte N14, Cn2
    .byte W21
    .byte N28, Cn2
    .byte N14, Dn2
    .byte W14
    .byte N14, Ds2
    .byte W14
    .byte N14, En2
    .byte W14
    .byte N14, En2
    .byte W14
    .byte N21, En2
    .byte W14
    .byte N14, En2
    .byte W14
    .byte N14, En2
    .byte N14, En2
    .byte W14
    .byte N21, En2
    .byte N21, Bn2
    .byte N14, En2
    .byte W14
    .byte N14, En2
    .byte W14
    .byte N21, En2
    .byte W14
    .byte N14, En2
    .byte W14
    .byte N14, En2
    .byte N21, Fs2
    .byte N21, Gn2
    .byte N21, Gs2
    .byte N14, An2
    .byte W14
    .byte N14, An2
    .byte W14
    .byte N21, An2
    .byte W14
    .byte N14, An2
    .byte W14
    .byte N14, An2
    .byte N14, An2
    .byte W14
    .byte N21, An2
    .byte N21, En2
    .byte N14, An2
    .byte W14
    .byte N14, An2
    .byte W14
    .byte N21, An2
    .byte W14
    .byte N14, An2
    .byte W14
    .byte N14, An2
    .byte N21, Bn2
    .byte N21, Cn3
    .byte N21, Cs3
    .byte N14, Dn2
    .byte W14
    .byte N14, Dn2
    .byte W14
    .byte N21, Dn2
    .byte W14
    .byte N14, Dn2
    .byte W14
    .byte N14, Dn2
    .byte W14
    .byte N14, Dn2
    .byte N14, Dn2
    .byte W14
    .byte N21, Dn2
    .byte N14, En2
    .byte W14
    .byte N14, En2
    .byte W14
    .byte N21, En2
    .byte W14
    .byte N14, En2
    .byte W14
    .byte N14, En2
    .byte W14
    .byte N14, En2
    .byte N14, En2
    .byte W14
    .byte N21, En2
    .byte N14, Fs2
    .byte W14
    .byte N14, Fs2
    .byte W14
    .byte N21, Fs2
    .byte W14
    .byte N14, Fs2
    .byte W14
    .byte N14, Fs2
    .byte W14
    .byte N14, Fs2
    .byte N14, Fs2
    .byte W14
    .byte N21, Fs2
    .byte N14, Gn2
    .byte W14
    .byte N14, Gn2
    .byte W14
    .byte N21, Gn2
    .byte W14
    .byte N14, Gn2
    .byte W14
    .byte N14, Gn2
    .byte W14
    .byte N14, Gn2
    .byte N14, Fs2
    .byte W14
    .byte N21, En2
    .byte N14, Dn2
    .byte W14
    .byte N14, Dn2
    .byte W14
    .byte N21, Dn2
    .byte W14
    .byte N14, Dn2
    .byte W14
    .byte N14, Dn2
    .byte W14
    .byte N14, Dn2
    .byte N14, Dn2
    .byte W14
    .byte N21, Dn2
    .byte N14, Bn2
    .byte W14
    .byte N14, Bn2
    .byte W14
    .byte N21, Bn2
    .byte W14
    .byte N14, Bn2
    .byte W14
    .byte N14, Bn2
    .byte W14
    .byte N14, Bn2
    .byte N14, Fs2
    .byte W14
    .byte N21, Fn2
    .byte N14, En2
    .byte W14
    .byte N14, En2
    .byte W14
    .byte N21, En2
    .byte W14
    .byte N14, En2
    .byte W14
    .byte N14, En2
    .byte N21, Fs2
    .byte N21, Gn2
    .byte N21, Gs2
    .byte N14, An2
    .byte W14
    .byte N14, An2
    .byte W14
    .byte N21, An2
    .byte W14
    .byte N14, Bn2
    .byte W14
    .byte N14, Bn2
    .byte N21, An2
    .byte N21, En2
    .byte N21, Cs2
    .byte N14, Dn2
    .byte W14
    .byte N14, Dn2
    .byte W14
    .byte N21, Dn2
    .byte W14
    .byte N14, Dn2
    .byte W14
    .byte N14, Dn2
    .byte W14
    .byte N14, Dn2
    .byte N14, Dn2
    .byte W14
    .byte N21, Dn2
    .byte N14, En2
    .byte W14
    .byte N14, En2
    .byte W14
    .byte N21, En2
    .byte W14
    .byte N14, En2
    .byte W14
    .byte N14, En2
    .byte W14
    .byte N14, En2
    .byte N14, En2
    .byte W14
    .byte N21, En2
    .byte N14, Fs2
    .byte W14
    .byte N14, Fs2
    .byte W14
    .byte N21, Fs2
    .byte W14
    .byte N14, Fs2
    .byte W14
    .byte N14, Fs2
    .byte W14
    .byte N14, Fs2
    .byte N14, Fs2
    .byte W14
    .byte N21, Fs2
    .byte N14, Gn2
    .byte W14
    .byte N14, Gn2
    .byte W14
    .byte N21, Gn2
    .byte W14
    .byte N14, Gn2
    .byte W14
    .byte N14, Gn2
    .byte W14
    .byte N14, Gn2
    .byte N14, Fs2
    .byte W14
    .byte N21, En2
    .byte N14, Dn2
    .byte W14
    .byte N14, Dn2
    .byte W14
    .byte N21, Dn2
    .byte W14
    .byte N14, Dn2
    .byte W14
    .byte N14, Dn2
    .byte W14
    .byte N14, Dn2
    .byte N14, Dn2
    .byte W14
    .byte N21, Dn2
    .byte N14, Bn2
    .byte W14
    .byte N14, Bn2
    .byte W14
    .byte N21, Bn2
    .byte W14
    .byte N14, Bn2
    .byte W14
    .byte N14, Bn2
    .byte W14
    .byte N14, Bn2
    .byte N14, Fs2
    .byte W14
    .byte N21, Fn2
    .byte N14, En2
    .byte W14
    .byte N14, En2
    .byte W14
    .byte N21, En2
    .byte W14
    .byte N14, En2
    .byte W14
    .byte N14, En2
    .byte N21, Fs2
    .byte N21, Gn2
    .byte N21, Gs2
    .byte N14, An2
    .byte W14
    .byte N14, An2
    .byte W14
    .byte N21, An2
    .byte W14
    .byte N14, Bn2
    .byte W14
    .byte N14, Bn2
    .byte N21, An2
    .byte N21, En2
    .byte N21, Cs2
    .byte N14, Dn2
    .byte W14
    .byte N14, Dn2
    .byte W14
    .byte N21, Dn2
    .byte W14
    .byte N14, Dn2
    .byte W14
    .byte N14, Dn2
    .byte W14
    .byte N14, Dn2
    .byte N14, Dn2
    .byte W14
    .byte N21, Dn2
    .byte N14, Dn2
    .byte W14
    .byte N14, Dn2
    .byte W14
    .byte N21, Dn2
    .byte W14
    .byte N14, Dn2
    .byte W14
    .byte N14, Dn2
    .byte W14
    .byte N14, Dn2
    .byte N14, Dn2
    .byte W14
    .byte N21, Dn2
    .byte N14, Dn2
    .byte W14
    .byte N14, Dn2
    .byte W14
    .byte N21, Dn2
    .byte W14
    .byte N14, Dn2
    .byte W14
    .byte N14, Dn2
    .byte W14
    .byte N14, Dn2
    .byte N14, Dn2
    .byte W14
    .byte N96, An2
    .byte TIE, An2
    .byte W09
    .byte W32
    .byte W03
    .byte GOTO
    .word mus_tcg_duelthemeclubmember_3_mainloop1

mus_tcg_duelthemeclubmember_4:
	.byte KEYSH, mus_tcg_duelthemeclubmember_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
mus_tcg_duelthemeclubmember_4_mainloop1:
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N21, En2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N21, En2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N21, En2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N21, En2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N05, En2
    .byte N04, En2
    .byte N14, Dn2
    .byte N14, Dn2
    .byte N21, Dn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N05, En2
    .byte N04, En2
    .byte N14, Dn2
    .byte N14, Dn2
    .byte N21, Dn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N05, En2
    .byte N04, En2
    .byte N14, Dn2
    .byte N14, Dn2
    .byte N21, Dn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N05, En2
    .byte N04, En2
    .byte N14, Dn2
    .byte N14, Dn2
    .byte N14, Dn2
    .byte N14, Dn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N14, Dn2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N21, Gn2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N21, Fn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N14, Dn2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N21, Gn2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N21, Fn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N14, Dn2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N21, Gn2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N21, Fn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N14, Dn2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N21, Gn2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N21, Fn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N14, Dn2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N21, Gn2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N21, Fn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N21, Gn2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N14, Gn2
    .byte N05, En2
    .byte N04, En2
    .byte N14, Dn2
    .byte N14, Dn2
    .byte N14, Dn2
    .byte N14, Dn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N14, Gn2
    .byte N05, En2
    .byte N04, En2
    .byte N14, Dn2
    .byte N14, Dn2
    .byte N14, Dn2
    .byte N14, Dn2
    .byte N14, Dn2
    .byte N14, Dn2
    .byte N14, Dn2
    .byte N14, Dn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Fn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte N05, En2
    .byte N04, En2
    .byte N14, Dn2
    .byte N14, Dn2
    .byte N21, Dn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N14, Gn2
    .byte N05, En2
    .byte N04, En2
    .byte N14, Dn2
    .byte N14, Dn2
    .byte N14, Dn2
    .byte N14, Dn2
    .byte N14, Dn2
    .byte N14, Dn2
    .byte N14, Dn2
    .byte N14, Dn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N14, Dn2
    .byte N14, Gn2
    .byte W14
    .byte N14, Fn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Dn2
    .byte N21, Gn2
    .byte N14, Cn2
    .byte N14, Fn2
    .byte N21, Gn2
    .byte N21, Dn2
    .byte N96, Bn2
    .byte TIE, Bn2
    .byte W09
    .byte N32, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte GOTO
    .word mus_tcg_duelthemeclubmember_4_mainloop1

@******************************************************@
	.align 2

mus_tcg_duelthemeclubmember:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_duelthemeclubmember_pri	@ Priority
	.byte mus_tcg_duelthemeclubmember_rev	@ Reverb

	.word mus_tcg_duelthemeclubmember_grp

	.word mus_tcg_duelthemeclubmember_1
	.word mus_tcg_duelthemeclubmember_2
	.word mus_tcg_duelthemeclubmember_3
	.word mus_tcg_duelthemeclubmember_4

	.end
