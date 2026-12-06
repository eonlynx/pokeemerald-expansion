	.include "MPlayDef.s"

	.equ mus_tcg_duelthemeclubmaster_grp, voicegroup_tcg_gbc
	.equ mus_tcg_duelthemeclubmaster_pri, 0
	.equ mus_tcg_duelthemeclubmaster_rev, reverb_set+50
	.equ mus_tcg_duelthemeclubmaster_mvl, 80
	.equ mus_tcg_duelthemeclubmaster_key, 0
	.equ mus_tcg_duelthemeclubmaster_tbs, 1

	.section .rodata
	.global mus_tcg_duelthemeclubmaster
	.align 2

mus_tcg_duelthemeclubmaster_1:
	.byte KEYSH, mus_tcg_duelthemeclubmaster_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
    .byte VOICE, 1
    .byte VOL, 56
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
mus_tcg_duelthemeclubmaster_1_mainloop1:
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte VOICE, 2
    .byte VOL, 48
    .byte N18, Dn4
    .byte N18, An3
    .byte N18, Dn4
    .byte N18, An3
    .byte N18, Dn4
    .byte N18, An3
    .byte N18, Dn4
    .byte N18, An3
    .byte N18, Dn4
    .byte N18, An3
    .byte N18, Dn4
    .byte N18, An3
    .byte N18, Dn4
    .byte N18, An3
    .byte N18, Dn4
    .byte N18, An3
    .byte N18, Dn4
    .byte N18, An3
    .byte N18, Dn4
    .byte N18, An3
    .byte N18, Dn4
    .byte N18, An3
    .byte N18, Dn4
    .byte N18, An3
    .byte N18, Cn4
    .byte N18, Gn3
    .byte N18, Cn4
    .byte N18, Gn3
    .byte N18, Cn4
    .byte N18, Gn3
    .byte N18, Cn4
    .byte N18, Gn3
    .byte N18, Cn4
    .byte N18, Gn3
    .byte N18, Cn4
    .byte N18, Gn3
    .byte N18, Cn4
    .byte N18, Gn3
    .byte N18, Cn4
    .byte N18, Gn3
    .byte N18, Cn4
    .byte N18, Gn3
    .byte N18, Cn4
    .byte N18, Gn3
    .byte N18, Cn4
    .byte N18, Gn4
    .byte N18, Cn5
    .byte N18, Gn5
    .byte VOICE, 1
    .byte VOL, 56
    .byte N18, Dn4
    .byte W18
    .byte N18, An3
    .byte N90, An3
    .byte VOICE, 2
    .byte VOL, 48
    .byte N18, An3
    .byte N18, Dn3
    .byte N18, An3
    .byte N18, An3
    .byte N18, Dn3
    .byte N18, An3
    .byte N18, An3
    .byte N18, Dn3
    .byte N18, An3
    .byte N18, An3
    .byte N18, Dn3
    .byte N18, An3
    .byte VOICE, 2
    .byte VOL, 16
    .byte N44, Cn4
    .byte TIE, Cn4
    .byte W01
    .byte VOL, 48
    .byte N72, Cn4
    .byte W18
    .byte VOL, 40
    .byte N44, En4
    .byte TIE, En4
    .byte W01
    .byte VOL, 64
    .byte N13, En4
    .byte W07
    .byte VOL, 56
    .byte N36, Gn4
    .byte VOICE, 1
    .byte VOL, 56
    .byte N04, Gn3
    .byte N05, An3
    .byte N04, Bn3
    .byte N05, Cn4
    .byte N04, Dn4
    .byte N05, En4
    .byte N04, Fn4
    .byte N04, Gn4
    .byte VOICE, 2
    .byte VOL, 48
    .byte N18, An4
    .byte N18, Dn4
    .byte N18, An4
    .byte N18, Dn4
    .byte N18, An4
    .byte N18, Dn4
    .byte N18, An4
    .byte N18, Dn4
    .byte N18, An4
    .byte N18, Dn4
    .byte N18, An4
    .byte N18, Dn4
    .byte N18, An4
    .byte N18, Dn4
    .byte N18, An4
    .byte N18, Dn4
    .byte N18, An4
    .byte N18, Dn4
    .byte N18, Dn4
    .byte N18, An3
    .byte N18, Dn4
    .byte N18, An3
    .byte N18, Dn4
    .byte N18, An3
    .byte N18, Gn4
    .byte N18, Cn4
    .byte N18, Gn4
    .byte N18, Cn4
    .byte N18, Gn4
    .byte N18, Cn4
    .byte N18, Gn4
    .byte N18, Cn4
    .byte N18, Gn4
    .byte N18, Cn4
    .byte N18, Gn4
    .byte N18, Cn4
    .byte N18, Gn4
    .byte N18, Cn4
    .byte N18, Gn4
    .byte N18, Cn4
    .byte N05, Gn4
    .byte VOICE, 1
    .byte VOL, 56
    .byte N06, Cn5
    .byte N05, Dn5
    .byte N06, Ds5
    .byte N13, En5
    .byte W07
    .byte N13, Cn5
    .byte W07
    .byte N18, Gn4
    .byte W18
    .byte N18, An4
    .byte W18
    .byte N18, Dn4
    .byte N90, An4
    .byte VOICE, 2
    .byte VOL, 48
    .byte N18, An4
    .byte N18, Dn4
    .byte N18, An4
    .byte N18, Dn4
    .byte N18, An4
    .byte N18, Dn4
    .byte N18, An4
    .byte N18, Dn4
    .byte N18, An4
    .byte N18, Dn4
    .byte N18, An4
    .byte VOICE, 1
    .byte VOL, 56
    .byte N05, As4
    .byte N06, Bn4
    .byte N96, Cn5
    .byte TIE, Cn5
    .byte W12
    .byte W18
    .byte N54, En5
    .byte W18
    .byte N36, Gn5
    .byte N04, Gn4
    .byte N05, An4
    .byte N04, Bn4
    .byte N05, Cn5
    .byte N04, Dn5
    .byte N05, En5
    .byte N04, Fn5
    .byte N04, Gn5
    .byte N18, An5
    .byte W18
    .byte VOL, 56
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte VOL, 56
    .byte N44, Gn5
    .byte TIE, Gn5
    .byte W01
    .byte N18, An5
    .byte W18
    .byte VOL, 56
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte VOL, 56
    .byte N44, Gn5
    .byte TIE, Gn5
    .byte W01
    .byte N18, An5
    .byte W18
    .byte VOL, 56
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte VOL, 56
    .byte N44, Gn5
    .byte TIE, Gn5
    .byte W01
    .byte N18, An5
    .byte W18
    .byte VOICE, 1
    .byte VOL, 56
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte VOICE, 2
    .byte VOL, 48
    .byte N18, En4
    .byte W18
    .byte N18, En4
    .byte N18, Fs4
    .byte W18
    .byte N18, Fs4
    .byte N18, Gn4
    .byte W18
    .byte N18, Gn4
    .byte N18, Cs5
    .byte N18, En4
    .byte N18, Cs5
    .byte VOICE, 2
    .byte VOL, 48
    .byte N18, Cs5
    .byte N18, Fs4
    .byte N18, An4
    .byte N18, Dn4
    .byte N18, Fs4
    .byte N18, An3
    .byte N18, Cs5
    .byte N18, Fs4
    .byte N18, An4
    .byte N18, Dn4
    .byte N18, Fs4
    .byte N18, An3
    .byte N18, Cs5
    .byte N18, Fs4
    .byte N18, An4
    .byte N18, Dn4
    .byte N18, Fs4
    .byte N18, An3
    .byte N18, Cs5
    .byte N18, Fs4
    .byte N18, An4
    .byte N18, Dn4
    .byte N18, Fs4
    .byte N18, An3
    .byte N18, Dn5
    .byte N18, Gn4
    .byte N18, Bn4
    .byte N18, Dn4
    .byte N18, Gn4
    .byte N18, Bn3
    .byte N18, Dn5
    .byte N18, Gn4
    .byte N18, Bn4
    .byte N18, Dn4
    .byte N18, Gn4
    .byte N18, Bn3
    .byte N18, Dn5
    .byte N18, Gn4
    .byte N18, Bn4
    .byte N18, Dn4
    .byte N18, Gn4
    .byte N18, Bn3
    .byte N18, Dn5
    .byte N18, Gn4
    .byte N18, Bn4
    .byte N18, Dn4
    .byte N18, Gn4
    .byte N18, Bn3
    .byte N18, Dn5
    .byte N18, Gn4
    .byte N18, Bn4
    .byte N18, Dn4
    .byte N18, Gn4
    .byte N18, Bn3
    .byte N18, Dn5
    .byte N18, Gn4
    .byte N18, Bn4
    .byte N18, Dn4
    .byte N18, Gn4
    .byte N18, Bn3
    .byte N18, Dn5
    .byte N18, Gn4
    .byte N18, Bn4
    .byte N18, Dn4
    .byte N18, Gn4
    .byte N18, Bn3
    .byte N18, Dn5
    .byte N18, Gn4
    .byte N18, Bn4
    .byte N18, Dn4
    .byte N18, Gn4
    .byte N18, Bn3
    .byte N18, Cs5
    .byte N18, Fs4
    .byte N18, An4
    .byte N18, Dn4
    .byte N18, Fs4
    .byte N18, An3
    .byte N18, Cs5
    .byte N18, Fs4
    .byte N18, An4
    .byte N18, Dn4
    .byte N18, Fs4
    .byte N18, An3
    .byte VOICE, 1
    .byte VOL, 72
    .byte W18
    .byte N24, Bn3
    .byte TIE, Bn3
    .byte W03
    .byte N24, Bn3
    .byte TIE, Bn3
    .byte W03
    .byte W24
    .byte W03
    .byte N24, An3
    .byte TIE, An3
    .byte W03
    .byte N18, Cs4
    .byte N18, Dn4
    .byte N18, En4
    .byte VOICE, 2
    .byte VOL, 48
    .byte N18, Cs5
    .byte N18, Fs4
    .byte N18, An4
    .byte N18, Dn4
    .byte N18, Fs4
    .byte N18, An3
    .byte N18, Cs5
    .byte N18, Fs4
    .byte N18, An4
    .byte N18, Dn4
    .byte N18, Fs4
    .byte N18, An3
    .byte N18, Cs5
    .byte N18, Fs4
    .byte N18, An4
    .byte N18, Dn4
    .byte N18, Fs4
    .byte N18, An3
    .byte N18, Cs5
    .byte N18, Fs4
    .byte N18, An4
    .byte N18, Dn4
    .byte N18, Fs4
    .byte N18, An3
    .byte N18, Dn5
    .byte N18, Gn4
    .byte N18, Bn4
    .byte N18, Dn4
    .byte N18, Gn4
    .byte N18, Bn3
    .byte N18, Dn5
    .byte N18, Gn4
    .byte N18, Bn4
    .byte N18, Dn4
    .byte N18, Gn4
    .byte N18, Bn3
    .byte N18, Dn5
    .byte N18, Gn4
    .byte N18, Bn4
    .byte N18, Dn4
    .byte N18, Gn4
    .byte N18, Bn3
    .byte N18, Dn5
    .byte N18, Gn4
    .byte N18, Bn4
    .byte N18, Dn4
    .byte N18, Gn4
    .byte N18, Bn3
    .byte N18, Bn4
    .byte N18, Dn4
    .byte N18, Gn4
    .byte N18, Bn3
    .byte N18, Dn4
    .byte N18, Gn3
    .byte N18, Bn4
    .byte N18, Dn4
    .byte N18, Gn4
    .byte N18, Bn3
    .byte N18, Dn4
    .byte N18, Gn3
    .byte N18, Cs5
    .byte N18, En4
    .byte N18, An4
    .byte N18, Cs4
    .byte N18, En4
    .byte N18, An3
    .byte N18, Cs5
    .byte N18, En4
    .byte N18, An4
    .byte N18, Cs4
    .byte N18, En4
    .byte N18, An3
    .byte N18, Dn5
    .byte N18, Fn4
    .byte N18, An4
    .byte N18, Dn4
    .byte N18, Fn4
    .byte N18, An3
    .byte N18, Dn5
    .byte N18, Fn4
    .byte N18, An4
    .byte N18, Dn4
    .byte N18, Fn4
    .byte N18, An3
    .byte N18, En5
    .byte N18, Gn4
    .byte N18, Cn5
    .byte N18, En4
    .byte N18, Gn4
    .byte N18, Cn4
    .byte N18, En5
    .byte N18, Gn4
    .byte N18, Cn5
    .byte N18, En4
    .byte N18, Gn4
    .byte N18, Cn4
    .byte N18, Dn5
    .byte N18, Fn4
    .byte N18, An4
    .byte N18, Dn4
    .byte N18, Fn4
    .byte N18, An3
    .byte N18, Cn5
    .byte N18, Fn4
    .byte N18, An4
    .byte N18, Dn4
    .byte N18, Fn4
    .byte N18, An3
    .byte N18, En5
    .byte N18, Gn4
    .byte N18, Cn5
    .byte N18, En4
    .byte N18, Gn4
    .byte N18, Cn4
    .byte N18, En5
    .byte N18, Gn4
    .byte N18, Cn5
    .byte VOICE, 1
    .byte VOL, 56
    .byte N04, Gn4
    .byte N05, An4
    .byte N04, Bn4
    .byte N05, Cn5
    .byte N04, Dn5
    .byte N05, En5
    .byte N04, Fn5
    .byte N04, Gn5
    .byte N18, An5
    .byte W18
    .byte VOL, 56
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte VOL, 56
    .byte N44, Gn5
    .byte TIE, Gn5
    .byte W01
    .byte N18, An5
    .byte W18
    .byte VOL, 56
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte VOL, 56
    .byte N44, Gn5
    .byte TIE, Gn5
    .byte W01
    .byte N18, An5
    .byte W18
    .byte VOL, 56
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte VOL, 56
    .byte N44, Gn5
    .byte TIE, Gn5
    .byte W01
    .byte N18, An5
    .byte W18
    .byte VOICE, 1
    .byte VOL, 56
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte N18, Dn3
    .byte W96
    .byte W21
    .byte VOICE, 1
    .byte VOL, 56
    .byte N96, An4
    .byte TIE, An4
    .byte W96
    .byte W42
    .byte VOICE, 1
    .byte VOL, 56
    .byte GOTO
    .word mus_tcg_duelthemeclubmaster_1_mainloop1

mus_tcg_duelthemeclubmaster_2:
	.byte KEYSH, mus_tcg_duelthemeclubmaster_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
    .byte VOICE, 5
    .byte VOL, 72
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
mus_tcg_duelthemeclubmaster_2_mainloop1:
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte VOICE, 5
    .byte VOL, 80
    .byte N04, Cn4
    .byte N05, Dn4
    .byte N04, En4
    .byte N05, Fn4
    .byte N04, Gn4
    .byte N05, An4
    .byte N04, Bn4
    .byte N04, Cn5
    .byte N96, Dn5
    .byte TIE, Dn5
    .byte W72
    .byte W02
    .byte VOL, 32
    .byte N21, Dn5
    .byte VOL, 80
    .byte N52, An4
    .byte TIE, An4
    .byte W01
    .byte VOL, 32
    .byte N21, An4
    .byte VOL, 80
    .byte N96, Cn5
    .byte TIE, Cn5
    .byte W96
    .byte W01
    .byte VOL, 24
    .byte N07, Cn5
    .byte VOL, 80
    .byte N13, Bn4
    .byte VOL, 24
    .byte N07, Bn4
    .byte VOL, 80
    .byte N13, Gn4
    .byte VOL, 24
    .byte N07, Gn4
    .byte VOL, 80
    .byte N18, An4
    .byte VOL, 24
    .byte N18, An4
    .byte VOL, 80
    .byte N18, Dn4
    .byte N96, Dn4
    .byte TIE, Dn4
    .byte W84
    .byte VOL, 32
    .byte N36, Dn4
    .byte VOICE, 6
    .byte VOL, 16
    .byte N44, En4
    .byte TIE, En4
    .byte W01
    .byte VOL, 48
    .byte N72, En4
    .byte VOL, 16
    .byte N18, En4
    .byte VOL, 40
    .byte N44, Gn4
    .byte TIE, Gn4
    .byte W01
    .byte VOL, 64
    .byte N13, Gn4
    .byte VOL, 16
    .byte N07, Gn4
    .byte VOL, 56
    .byte N36, Cn5
    .byte VOICE, 5
    .byte VOL, 80
    .byte N04, Cn4
    .byte N05, Dn4
    .byte N04, En4
    .byte N05, Fn4
    .byte N04, Gn4
    .byte N05, An4
    .byte N04, Bn4
    .byte N04, Cn5
    .byte N96, Dn5
    .byte TIE, Dn5
    .byte W72
    .byte W02
    .byte VOL, 32
    .byte N21, Dn5
    .byte VOL, 80
    .byte N52, An4
    .byte TIE, An4
    .byte W01
    .byte VOL, 32
    .byte N21, An4
    .byte VOL, 80
    .byte N96, Cn5
    .byte TIE, Cn5
    .byte W68
    .byte W03
    .byte N06, En5
    .byte N05, Fn5
    .byte N06, Fs5
    .byte N13, Gn5
    .byte VOL, 24
    .byte N07, Gn5
    .byte VOL, 80
    .byte N13, En5
    .byte VOL, 24
    .byte N07, En5
    .byte VOL, 80
    .byte N18, Cn5
    .byte VOL, 24
    .byte N18, Cn5
    .byte VOL, 80
    .byte N18, Dn5
    .byte VOL, 24
    .byte N18, Dn5
    .byte VOL, 80
    .byte N18, An4
    .byte N96, Dn5
    .byte TIE, Dn5
    .byte W92
    .byte W01
    .byte VOL, 24
    .byte N18, Dn5
    .byte VOL, 80
    .byte N05, Dn5
    .byte N06, Ds5
    .byte N96, En5
    .byte TIE, En5
    .byte W12
    .byte VOL, 24
    .byte N18, En5
    .byte VOL, 80
    .byte N54, Gn5
    .byte VOL, 24
    .byte N18, Gn5
    .byte VOL, 80
    .byte N36, Cn6
    .byte N04, Cn5
    .byte N05, Dn5
    .byte N04, En5
    .byte N05, Fn5
    .byte N04, Gn5
    .byte N05, An5
    .byte N04, Bn5
    .byte N04, Cn6
    .byte N18, Dn6
    .byte VOL, 24
    .byte N18, Dn6
    .byte VOICE, 5
    .byte VOL, 72
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte VOICE, 5
    .byte VOL, 80
    .byte N44, Cn6
    .byte TIE, Cn6
    .byte W01
    .byte N18, Dn6
    .byte VOL, 24
    .byte N18, Dn6
    .byte VOICE, 5
    .byte VOL, 72
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte VOICE, 5
    .byte VOL, 80
    .byte N44, Cn6
    .byte TIE, Cn6
    .byte W01
    .byte N18, Dn6
    .byte VOL, 24
    .byte N18, Dn6
    .byte VOICE, 5
    .byte VOL, 72
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte VOICE, 5
    .byte VOL, 80
    .byte N44, Cn6
    .byte TIE, Cn6
    .byte W01
    .byte N18, Dn6
    .byte VOL, 24
    .byte N18, Dn6
    .byte VOICE, 5
    .byte VOL, 72
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte VOICE, 6
    .byte VOL, 48
    .byte N18, Gn4
    .byte N18, Bn3
    .byte N18, Gn4
    .byte N18, An4
    .byte N18, Dn4
    .byte N18, An4
    .byte N18, Bn4
    .byte N18, Dn4
    .byte N18, Bn4
    .byte VOICE, 5
    .byte VOL, 80
    .byte N04, Cs4
    .byte N05, Dn4
    .byte N04, En4
    .byte N05, Fs4
    .byte N04, Gn4
    .byte N05, An4
    .byte N04, Bn4
    .byte N04, Cs5
    .byte N24, Dn5
    .byte TIE, Dn5
    .byte W03
    .byte N24, Cs5
    .byte TIE, Cs5
    .byte W03
    .byte N24, An4
    .byte TIE, An4
    .byte W03
    .byte N54, Fs4
    .byte VOL, 32
    .byte N18, Fs4
    .byte VOL, 80
    .byte N24, Dn5
    .byte TIE, Dn5
    .byte W03
    .byte N24, Cs5
    .byte TIE, Cs5
    .byte W03
    .byte N24, An4
    .byte TIE, An4
    .byte W03
    .byte N24, Fs4
    .byte TIE, Fs4
    .byte W03
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W03
    .byte N24, An4
    .byte TIE, An4
    .byte W03
    .byte N18, Bn4
    .byte VOL, 32
    .byte N18, Bn4
    .byte VOL, 80
    .byte N18, Fs5
    .byte N90, Fs5
    .byte VOL, 32
    .byte N96, Fs5
    .byte TIE, Fs5
    .byte W21
    .byte VOL, 80
    .byte N90, Cs5
    .byte VOL, 32
    .byte N18, Cs5
    .byte VOL, 80
    .byte N18, Cs5
    .byte N18, Dn5
    .byte N36, En5
    .byte N36, Dn5
    .byte N36, Cs5
    .byte N36, Bn4
    .byte N44, Bn4
    .byte TIE, Bn4
    .byte W01
    .byte VOL, 32
    .byte N18, Bn4
    .byte VOL, 80
    .byte N05, Cs5
    .byte N06, Bn4
    .byte N60, An4
    .byte TIE, An4
    .byte W03
    .byte VOL, 32
    .byte N18, An4
    .byte VOICE, 5
    .byte VOL, 72
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W03
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W03
    .byte W24
    .byte W03
    .byte N24, Cs4
    .byte TIE, Cs4
    .byte W03
    .byte VOICE, 5
    .byte VOL, 80
    .byte N04, Cs4
    .byte N05, Dn4
    .byte N04, En4
    .byte N05, Fs4
    .byte N04, Gn4
    .byte N05, An4
    .byte N04, Bn4
    .byte N04, Cs5
    .byte N24, Dn5
    .byte TIE, Dn5
    .byte W03
    .byte N24, Cs5
    .byte TIE, Cs5
    .byte W03
    .byte N24, An4
    .byte TIE, An4
    .byte W03
    .byte N54, Fs4
    .byte VOL, 32
    .byte N18, Fs4
    .byte VOL, 80
    .byte N24, Dn5
    .byte TIE, Dn5
    .byte W03
    .byte N24, Cs5
    .byte TIE, Cs5
    .byte W03
    .byte N24, An4
    .byte TIE, An4
    .byte W03
    .byte N24, Fs4
    .byte TIE, Fs4
    .byte W03
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W03
    .byte N24, An4
    .byte TIE, An4
    .byte W03
    .byte N18, Bn4
    .byte VOL, 32
    .byte N18, Bn4
    .byte VOL, 80
    .byte N18, Fs5
    .byte N90, Fs5
    .byte VOL, 32
    .byte N60, Fs5
    .byte TIE, Fs5
    .byte W03
    .byte VOL, 80
    .byte N24, Bn4
    .byte TIE, Bn4
    .byte W03
    .byte N24, Cs5
    .byte TIE, Cs5
    .byte W03
    .byte N18, Dn5
    .byte VOL, 32
    .byte N18, Dn5
    .byte VOL, 80
    .byte N90, Dn5
    .byte VOL, 32
    .byte N18, Dn5
    .byte VOL, 80
    .byte N18, Cs5
    .byte N18, Dn5
    .byte N36, En5
    .byte N36, Dn5
    .byte N36, Cs5
    .byte N36, An4
    .byte N96, Fn5
    .byte TIE, Fn5
    .byte W03
    .byte N18, En5
    .byte N18, Fn5
    .byte N36, Gn5
    .byte N36, Fn5
    .byte N36, En5
    .byte N20, Cn5
    .byte VOL, 32
    .byte N10, Cn5
    .byte VOL, 80
    .byte N96, An5
    .byte TIE, An5
    .byte W03
    .byte N18, Gn5
    .byte N18, Fn5
    .byte N60, Gn5
    .byte TIE, Gn5
    .byte W03
    .byte N36, Cn6
    .byte N04, Cn5
    .byte N05, Dn5
    .byte N04, En5
    .byte N05, Fn5
    .byte N04, Gn5
    .byte N05, An5
    .byte N04, Bn5
    .byte N04, Cn6
    .byte N18, Dn6
    .byte VOL, 24
    .byte N18, Dn6
    .byte VOICE, 5
    .byte VOL, 72
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte VOICE, 5
    .byte VOL, 80
    .byte N44, Cn6
    .byte TIE, Cn6
    .byte W01
    .byte N18, Dn6
    .byte VOL, 24
    .byte N18, Dn6
    .byte VOICE, 5
    .byte VOL, 72
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte VOICE, 5
    .byte VOL, 80
    .byte N44, Cn6
    .byte TIE, Cn6
    .byte W01
    .byte N18, Dn6
    .byte VOL, 24
    .byte N18, Dn6
    .byte VOICE, 5
    .byte VOL, 72
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte VOICE, 5
    .byte VOL, 80
    .byte N44, Cn6
    .byte TIE, Cn6
    .byte W01
    .byte N18, Dn6
    .byte VOL, 24
    .byte N18, Dn6
    .byte VOICE, 5
    .byte VOL, 72
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte VOICE, 5
    .byte VOL, 80
    .byte N18, Dn6
    .byte N18, Cn6
    .byte N18, An5
    .byte N18, Cn6
    .byte N18, An5
    .byte N18, Gn5
    .byte N18, An5
    .byte N18, Gn5
    .byte N18, Fn5
    .byte N18, Gn5
    .byte N18, Fn5
    .byte N18, Cn5
    .byte N96, Dn5
    .byte TIE, Dn5
    .byte W96
    .byte W42
    .byte VOICE, 5
    .byte VOL, 72
    .byte GOTO
    .word mus_tcg_duelthemeclubmaster_2_mainloop1

mus_tcg_duelthemeclubmaster_3:
	.byte KEYSH, mus_tcg_duelthemeclubmaster_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte VOL, 16
    .byte VOICE, 9
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
mus_tcg_duelthemeclubmaster_3_mainloop1:
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N36, Cn2
    .byte N18, En2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N36, Cn2
    .byte N18, En2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N36, Cn2
    .byte N18, En2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, En2
    .byte N18, En3
    .byte N18, En2
    .byte N18, Fs2
    .byte N18, Fs3
    .byte N18, Fs2
    .byte N18, Gn2
    .byte N18, Gn3
    .byte N18, Gn2
    .byte N18, An2
    .byte N18, An3
    .byte N18, An2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, En2
    .byte TIE, En2
    .byte W03
    .byte N18, En2
    .byte N18, En3
    .byte N18, En2
    .byte N18, En3
    .byte N24, En2
    .byte TIE, En2
    .byte W03
    .byte N18, En2
    .byte N18, En3
    .byte N18, En2
    .byte N18, En3
    .byte N24, En2
    .byte TIE, En2
    .byte W03
    .byte N18, En2
    .byte N18, En3
    .byte N18, En2
    .byte N18, En3
    .byte N24, En2
    .byte TIE, En2
    .byte W03
    .byte N18, En2
    .byte N18, En3
    .byte N18, En2
    .byte N18, En3
    .byte N24, An2
    .byte TIE, An2
    .byte W03
    .byte N18, An2
    .byte N18, An3
    .byte N18, An2
    .byte N18, An3
    .byte N24, An2
    .byte TIE, An2
    .byte W03
    .byte N18, An2
    .byte N18, An3
    .byte N18, An2
    .byte N18, An3
    .byte N24, An2
    .byte TIE, An2
    .byte W03
    .byte N18, An2
    .byte N18, An3
    .byte N18, An2
    .byte N18, An3
    .byte N24, An2
    .byte TIE, An2
    .byte W03
    .byte N18, An2
    .byte N18, An3
    .byte N18, An2
    .byte N18, An3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, En2
    .byte N18, En3
    .byte N18, En2
    .byte N18, En3
    .byte N18, En2
    .byte N18, En3
    .byte N18, An2
    .byte N18, En3
    .byte N18, An2
    .byte N18, An3
    .byte N18, An2
    .byte N18, An3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, En2
    .byte TIE, En2
    .byte W03
    .byte N18, En2
    .byte N18, En3
    .byte N18, En2
    .byte N18, En3
    .byte N24, En2
    .byte TIE, En2
    .byte W03
    .byte N18, En2
    .byte N18, En3
    .byte N18, En2
    .byte N18, En3
    .byte N24, En2
    .byte TIE, En2
    .byte W03
    .byte N18, En2
    .byte N18, En3
    .byte N18, En2
    .byte N18, En3
    .byte N24, En2
    .byte TIE, En2
    .byte W03
    .byte N18, En2
    .byte N18, En3
    .byte N18, En2
    .byte N18, En3
    .byte N24, Gn2
    .byte TIE, Gn2
    .byte W03
    .byte N18, Gn2
    .byte N18, Gn3
    .byte N18, Gn2
    .byte N18, Gn3
    .byte N24, Gn2
    .byte TIE, Gn2
    .byte W03
    .byte N18, Gn2
    .byte N18, Gn3
    .byte N18, Gn2
    .byte N18, Gn3
    .byte N24, An2
    .byte TIE, An2
    .byte W03
    .byte N18, An2
    .byte N18, An3
    .byte N18, An2
    .byte N18, An3
    .byte N24, An2
    .byte TIE, An2
    .byte W03
    .byte N18, An2
    .byte N18, An3
    .byte N18, An2
    .byte N18, An3
    .byte N24, As2
    .byte TIE, As2
    .byte W03
    .byte N18, As2
    .byte N18, As3
    .byte N18, As2
    .byte N18, As3
    .byte N24, As2
    .byte TIE, As2
    .byte W03
    .byte N18, As2
    .byte N18, As3
    .byte N18, As2
    .byte N18, As3
    .byte N24, Cn3
    .byte TIE, Cn3
    .byte W03
    .byte N18, Cn3
    .byte N18, Cn4
    .byte N18, Cn3
    .byte N18, Cn4
    .byte N24, Cn3
    .byte TIE, Cn3
    .byte W03
    .byte N18, Cn3
    .byte N18, Cn4
    .byte N18, Cn3
    .byte N18, Cn4
    .byte N24, As2
    .byte TIE, As2
    .byte W03
    .byte N18, As2
    .byte N18, As3
    .byte N18, As2
    .byte N18, As3
    .byte N24, As2
    .byte TIE, As2
    .byte W03
    .byte N18, As2
    .byte N18, As3
    .byte N18, As2
    .byte N18, As3
    .byte N24, Cn3
    .byte TIE, Cn3
    .byte W03
    .byte N18, Cn3
    .byte N18, Cn4
    .byte N18, Cn3
    .byte N18, Cn4
    .byte N24, Cn3
    .byte TIE, Cn3
    .byte W03
    .byte N18, Cn3
    .byte N18, Cn4
    .byte N18, Cn3
    .byte N18, Cn4
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N36, Cn2
    .byte N18, En2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N36, Cn2
    .byte N18, En2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N36, Cn2
    .byte N18, En2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn3
    .byte N18, Cn3
    .byte N18, An2
    .byte N18, Cn3
    .byte N18, An2
    .byte N18, Gn2
    .byte N18, An2
    .byte N18, Gn2
    .byte N18, Fn2
    .byte N18, Gn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn3
    .byte N18, Dn2
    .byte N18, Dn3
    .byte GOTO
    .word mus_tcg_duelthemeclubmaster_3_mainloop1

mus_tcg_duelthemeclubmaster_4:
	.byte KEYSH, mus_tcg_duelthemeclubmaster_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
    .byte W96
    .byte W21
    .byte W96
    .byte W21
mus_tcg_duelthemeclubmaster_4_mainloop1:
    .byte W96
    .byte W21
    .byte W60
    .byte W03
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Gn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Gn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Gn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Gn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Gn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Gn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Gn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Gn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Gn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Gn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Gn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Gn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Gn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Gn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Gn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Gn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Gn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Gn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Gn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Gn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N36, Bn2
    .byte N18, Dn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Gn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N36, Bn2
    .byte N18, Dn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Gn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N36, Bn2
    .byte N18, Dn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N05, Fn2
    .byte N06, En2
    .byte N36, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Gn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Gn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Gn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Gn2
    .byte N18, Cn2
    .byte N18, Dn2
    .byte N18, Cn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Cn2
    .byte N18, Cn2
    .byte N18, Dn2
    .byte N05, En2
    .byte N06, En2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Gn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Gn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Gn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Gn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Gn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Gn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N36, Bn2
    .byte N18, Dn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Gn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N36, Bn2
    .byte N18, Dn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Gn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N36, Bn2
    .byte N18, Dn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Fn2
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Gn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte N96, Bn2
    .byte TIE, Bn2
    .byte W21
    .byte W96
    .byte W21
    .byte GOTO
    .word mus_tcg_duelthemeclubmaster_4_mainloop1

@******************************************************@
	.align 2

mus_tcg_duelthemeclubmaster:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_duelthemeclubmaster_pri	@ Priority
	.byte mus_tcg_duelthemeclubmaster_rev	@ Reverb

	.word mus_tcg_duelthemeclubmaster_grp

	.word mus_tcg_duelthemeclubmaster_1
	.word mus_tcg_duelthemeclubmaster_2
	.word mus_tcg_duelthemeclubmaster_3
	.word mus_tcg_duelthemeclubmaster_4

	.end
