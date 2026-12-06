	.include "MPlayDef.s"

	.equ mus_tcg_duelthemegrandmaster_grp, voicegroup_tcg_gbc
	.equ mus_tcg_duelthemegrandmaster_pri, 0
	.equ mus_tcg_duelthemegrandmaster_rev, reverb_set+50
	.equ mus_tcg_duelthemegrandmaster_mvl, 80
	.equ mus_tcg_duelthemegrandmaster_key, 0
	.equ mus_tcg_duelthemegrandmaster_tbs, 1

	.section .rodata
	.global mus_tcg_duelthemegrandmaster
	.align 2

mus_tcg_duelthemegrandmaster_1:
	.byte KEYSH, mus_tcg_duelthemegrandmaster_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
mus_tcg_duelthemegrandmaster_1_mainloop1:
    .byte VOL, 64
    .byte N32, Fs3
    .byte TIE, Fs3
    .byte W01
    .byte W22
    .byte VOL, 64
    .byte N32, Fs3
    .byte TIE, Fs3
    .byte W01
    .byte W22
    .byte VOL, 64
    .byte N32, Fs3
    .byte TIE, Fs3
    .byte W01
    .byte W22
    .byte VOL, 64
    .byte N32, Fs3
    .byte TIE, Fs3
    .byte W01
    .byte W22
    .byte VOL, 64
    .byte N32, En3
    .byte TIE, En3
    .byte W01
    .byte VOL, 64
    .byte N32, Fn3
    .byte TIE, Fn3
    .byte W01
    .byte VOL, 64
    .byte N32, Fs3
    .byte TIE, Fs3
    .byte W01
    .byte W22
    .byte VOL, 64
    .byte N32, Fs3
    .byte TIE, Fs3
    .byte W01
    .byte W22
    .byte VOL, 64
    .byte N32, Fs3
    .byte TIE, Fs3
    .byte W01
    .byte W22
    .byte VOL, 64
    .byte N32, Fs3
    .byte TIE, Fs3
    .byte W01
    .byte W22
    .byte VOL, 64
    .byte N32, En3
    .byte TIE, En3
    .byte W01
    .byte VOL, 64
    .byte N32, Fn3
    .byte TIE, Fn3
    .byte W01
    .byte VOL, 64
    .byte N32, Fs3
    .byte TIE, Fs3
    .byte W01
    .byte W22
    .byte VOL, 64
    .byte N32, Fs3
    .byte TIE, Fs3
    .byte W01
    .byte W22
    .byte VOL, 64
    .byte N32, Fs3
    .byte TIE, Fs3
    .byte W01
    .byte W22
    .byte VOL, 64
    .byte N32, Fs3
    .byte TIE, Fs3
    .byte W01
    .byte W22
    .byte VOL, 64
    .byte N32, En3
    .byte TIE, En3
    .byte W01
    .byte VOL, 64
    .byte N32, Fn3
    .byte TIE, Fn3
    .byte W01
    .byte VOL, 64
    .byte N32, Fs3
    .byte TIE, Fs3
    .byte W01
    .byte W22
    .byte VOL, 64
    .byte N32, Fs3
    .byte TIE, Fs3
    .byte W01
    .byte W22
    .byte VOL, 64
    .byte N32, Fs3
    .byte TIE, Fs3
    .byte W01
    .byte W22
    .byte VOL, 64
    .byte N32, Fs3
    .byte TIE, Fs3
    .byte W01
    .byte W22
    .byte VOL, 64
    .byte N32, En3
    .byte TIE, En3
    .byte W01
    .byte VOL, 64
    .byte N32, Fn3
    .byte TIE, Fn3
    .byte W01
    .byte W76
    .byte W01
    .byte VOL, 80
    .byte N22, En4
    .byte VOL, 16
    .byte N22, En4
    .byte W96
    .byte W03
    .byte W76
    .byte W01
    .byte VOL, 80
    .byte N22, En4
    .byte VOL, 16
    .byte N22, En4
    .byte W96
    .byte W03
    .byte W76
    .byte W01
    .byte VOL, 80
    .byte N22, En4
    .byte VOL, 16
    .byte N22, En4
    .byte W96
    .byte W03
    .byte W76
    .byte W01
    .byte VOL, 80
    .byte N22, En4
    .byte VOL, 16
    .byte N22, En4
    .byte W96
    .byte W03
    .byte VOL, 80
    .byte W22
    .byte N06, Fs3
    .byte VOL, 16
    .byte N07, Fs3
    .byte VOL, 80
    .byte N06, An3
    .byte VOL, 16
    .byte N07, An3
    .byte VOL, 80
    .byte N06, Fs3
    .byte VOL, 16
    .byte N07, Fs3
    .byte VOL, 80
    .byte W22
    .byte N06, Fs3
    .byte VOL, 24
    .byte N07, Fs3
    .byte VOL, 80
    .byte N22, Cn4
    .byte N06, Bn3
    .byte VOL, 16
    .byte N07, Bn3
    .byte W22
    .byte VOL, 80
    .byte N06, An3
    .byte VOL, 16
    .byte N07, An3
    .byte W22
    .byte VOL, 80
    .byte N06, Bn3
    .byte VOL, 16
    .byte N07, Bn3
    .byte VOL, 80
    .byte N05, An3
    .byte N05, Bn3
    .byte N04, An3
    .byte N06, Fs3
    .byte VOL, 16
    .byte N07, Fs3
    .byte VOL, 72
    .byte N22, En3
    .byte VOL, 80
    .byte N22, Fn3
    .byte VOL, 80
    .byte W22
    .byte N06, Fs3
    .byte VOL, 16
    .byte N07, Fs3
    .byte VOL, 80
    .byte N06, An3
    .byte VOL, 16
    .byte N07, An3
    .byte VOL, 80
    .byte N06, Fs3
    .byte VOL, 16
    .byte N07, Fs3
    .byte VOL, 80
    .byte W22
    .byte N06, Fs3
    .byte VOL, 24
    .byte N07, Fs3
    .byte VOL, 80
    .byte N22, Cn4
    .byte N06, Bn3
    .byte VOL, 16
    .byte N07, Bn3
    .byte W22
    .byte VOL, 80
    .byte N06, An3
    .byte VOL, 16
    .byte N07, An3
    .byte W22
    .byte VOL, 80
    .byte N06, Bn3
    .byte VOL, 16
    .byte N07, Bn3
    .byte VOL, 80
    .byte N05, An3
    .byte N05, Bn3
    .byte N04, An3
    .byte N06, Fs3
    .byte VOL, 16
    .byte N07, Fs3
    .byte VOL, 72
    .byte N22, En3
    .byte VOL, 80
    .byte N22, Fn3
    .byte VOL, 80
    .byte W22
    .byte N06, Gn3
    .byte VOL, 16
    .byte N07, Gn3
    .byte VOL, 80
    .byte N06, Bn3
    .byte VOL, 16
    .byte N07, Bn3
    .byte VOL, 80
    .byte N06, Gn3
    .byte VOL, 16
    .byte N07, Gn3
    .byte W22
    .byte VOL, 80
    .byte N06, Gn3
    .byte VOL, 16
    .byte N07, Gn3
    .byte VOL, 80
    .byte N22, Cs4
    .byte N06, Cn4
    .byte VOL, 16
    .byte N07, Cn4
    .byte VOL, 80
    .byte W22
    .byte N06, Bn3
    .byte VOL, 16
    .byte N07, Bn3
    .byte W22
    .byte VOL, 80
    .byte N06, Cs4
    .byte VOL, 16
    .byte N07, Cs4
    .byte VOL, 80
    .byte N05, Bn3
    .byte N05, Cs4
    .byte N04, Bn3
    .byte N06, Gn3
    .byte VOL, 16
    .byte N07, Gn3
    .byte VOL, 72
    .byte N22, Bn3
    .byte VOL, 80
    .byte N22, Gn3
    .byte VOL, 80
    .byte W22
    .byte N06, Gn3
    .byte VOL, 16
    .byte N07, Gn3
    .byte VOL, 80
    .byte N06, Bn3
    .byte VOL, 16
    .byte N07, Bn3
    .byte VOL, 80
    .byte N06, Gn3
    .byte VOL, 16
    .byte N07, Gn3
    .byte W22
    .byte VOL, 80
    .byte N06, Gn3
    .byte VOL, 16
    .byte N07, Gn3
    .byte VOL, 80
    .byte N22, Cs4
    .byte N06, Cn4
    .byte VOL, 16
    .byte N07, Cn4
    .byte VOL, 80
    .byte W22
    .byte N06, Bn3
    .byte VOL, 16
    .byte N07, Bn3
    .byte W22
    .byte VOL, 80
    .byte N06, Cs4
    .byte VOL, 16
    .byte N07, Cs4
    .byte VOL, 80
    .byte N05, Bn3
    .byte N05, Cs4
    .byte N04, Bn3
    .byte N06, Gn3
    .byte VOL, 16
    .byte N07, Gn3
    .byte VOL, 72
    .byte N22, Bn3
    .byte VOL, 80
    .byte N22, Gn3
    .byte VOL, 80
    .byte W22
    .byte N06, Fs3
    .byte VOL, 16
    .byte N07, Fs3
    .byte VOL, 80
    .byte N06, An3
    .byte VOL, 16
    .byte N07, An3
    .byte VOL, 80
    .byte N06, Fs3
    .byte VOL, 16
    .byte N07, Fs3
    .byte VOL, 80
    .byte W22
    .byte N06, Fs3
    .byte VOL, 24
    .byte N07, Fs3
    .byte VOL, 80
    .byte N22, Cn4
    .byte N06, Bn3
    .byte VOL, 16
    .byte N07, Bn3
    .byte W22
    .byte VOL, 80
    .byte N06, An3
    .byte VOL, 16
    .byte N07, An3
    .byte W22
    .byte VOL, 80
    .byte N06, Bn3
    .byte VOL, 16
    .byte N07, Bn3
    .byte VOL, 80
    .byte N05, An3
    .byte N05, Bn3
    .byte N04, An3
    .byte N06, Fs3
    .byte VOL, 16
    .byte N07, Fs3
    .byte VOL, 72
    .byte N22, En3
    .byte VOL, 80
    .byte N22, Fn3
    .byte VOL, 80
    .byte W22
    .byte N06, Fs3
    .byte VOL, 16
    .byte N07, Fs3
    .byte VOL, 80
    .byte N06, An3
    .byte VOL, 16
    .byte N07, An3
    .byte VOL, 80
    .byte N06, Fs3
    .byte VOL, 16
    .byte N07, Fs3
    .byte VOL, 80
    .byte W22
    .byte N06, Fs3
    .byte VOL, 24
    .byte N07, Fs3
    .byte VOL, 80
    .byte N22, Cn4
    .byte N06, Bn3
    .byte VOL, 16
    .byte N07, Bn3
    .byte W22
    .byte VOL, 80
    .byte N06, An3
    .byte VOL, 16
    .byte N07, An3
    .byte W22
    .byte VOL, 80
    .byte N06, Bn3
    .byte VOL, 16
    .byte N07, Bn3
    .byte VOL, 80
    .byte N05, An3
    .byte N05, Bn3
    .byte N04, An3
    .byte N06, Fs3
    .byte VOL, 16
    .byte N07, Fs3
    .byte VOL, 72
    .byte N22, En3
    .byte VOL, 80
    .byte N22, Fn3
    .byte VOL, 80
    .byte W22
    .byte N06, Gn3
    .byte VOL, 16
    .byte N07, Gn3
    .byte VOL, 80
    .byte N06, Bn3
    .byte VOL, 16
    .byte N07, Bn3
    .byte VOL, 80
    .byte N06, Gn3
    .byte VOL, 16
    .byte N07, Gn3
    .byte W22
    .byte VOL, 80
    .byte N06, Gn3
    .byte VOL, 16
    .byte N07, Gn3
    .byte VOL, 80
    .byte N22, Cs4
    .byte N06, Cn4
    .byte VOL, 16
    .byte N07, Cn4
    .byte VOL, 80
    .byte W22
    .byte N06, Bn3
    .byte VOL, 16
    .byte N07, Bn3
    .byte W22
    .byte VOL, 80
    .byte N06, Cs4
    .byte VOL, 16
    .byte N07, Cs4
    .byte VOL, 80
    .byte N05, Bn3
    .byte N05, Cs4
    .byte N04, Bn3
    .byte N06, Gn3
    .byte VOL, 16
    .byte N07, Gn3
    .byte VOL, 72
    .byte N22, Bn3
    .byte VOL, 80
    .byte N22, Gn3
    .byte VOL, 80
    .byte W22
    .byte N06, Gn3
    .byte VOL, 16
    .byte N07, Gn3
    .byte VOL, 80
    .byte N06, Bn3
    .byte VOL, 16
    .byte N07, Bn3
    .byte VOL, 80
    .byte N06, Gn3
    .byte VOL, 16
    .byte N07, Gn3
    .byte W22
    .byte VOL, 80
    .byte N06, Gn3
    .byte VOL, 16
    .byte N07, Gn3
    .byte VOL, 80
    .byte N22, Cs4
    .byte N06, Cn4
    .byte VOL, 16
    .byte N07, Cn4
    .byte VOL, 80
    .byte W22
    .byte N06, Bn3
    .byte VOL, 16
    .byte N07, Bn3
    .byte W22
    .byte VOL, 80
    .byte N06, Cs4
    .byte VOL, 16
    .byte N07, Cs4
    .byte VOL, 80
    .byte N05, Bn3
    .byte N05, Cs4
    .byte N04, Bn3
    .byte N06, Gn3
    .byte VOL, 16
    .byte N07, Gn3
    .byte VOL, 72
    .byte N22, Bn3
    .byte VOL, 80
    .byte N22, Gn3
    .byte VOL, 80
    .byte W22
    .byte N06, Cs3
    .byte VOL, 16
    .byte N07, Cs3
    .byte VOL, 80
    .byte N06, An3
    .byte VOL, 16
    .byte N07, An3
    .byte W22
    .byte VOL, 80
    .byte N06, Cs3
    .byte VOL, 16
    .byte N07, Cs3
    .byte VOL, 80
    .byte N06, An3
    .byte VOL, 16
    .byte N07, An3
    .byte W22
    .byte VOL, 80
    .byte N06, Cs3
    .byte VOL, 16
    .byte N07, Cs3
    .byte VOL, 80
    .byte N06, An3
    .byte VOL, 16
    .byte N07, An3
    .byte W22
    .byte VOL, 80
    .byte N06, Cs3
    .byte VOL, 16
    .byte N07, Cs3
    .byte VOL, 80
    .byte N06, An3
    .byte VOL, 16
    .byte N07, An3
    .byte VOICE, 2
    .byte VOL, 56
    .byte N06, Bn3
    .byte N07, Dn4
    .byte N06, Gn4
    .byte N07, Bn4
    .byte N06, Dn4
    .byte N07, Gn4
    .byte N06, Bn4
    .byte N07, Dn5
    .byte N06, Cs5
    .byte VOL, 16
    .byte N07, Cs5
    .byte VOL, 80
    .byte N06, Cs3
    .byte VOL, 16
    .byte N07, Cs3
    .byte VOL, 80
    .byte N06, An3
    .byte VOL, 16
    .byte N07, An3
    .byte W22
    .byte VOL, 80
    .byte N06, Cs3
    .byte VOL, 16
    .byte N07, Cs3
    .byte VOL, 80
    .byte N06, An3
    .byte VOL, 16
    .byte N07, An3
    .byte W22
    .byte VOL, 80
    .byte N06, Cs3
    .byte VOL, 16
    .byte N07, Cs3
    .byte VOL, 80
    .byte N06, An3
    .byte VOL, 16
    .byte N07, An3
    .byte W22
    .byte VOL, 80
    .byte N06, Cs3
    .byte VOL, 16
    .byte N07, Cs3
    .byte VOL, 80
    .byte N06, An3
    .byte VOL, 16
    .byte N07, An3
    .byte VOICE, 2
    .byte VOL, 56
    .byte N06, Gn3
    .byte N07, Bn3
    .byte N06, En4
    .byte N07, Gn4
    .byte N06, Bn3
    .byte N07, En4
    .byte N06, Gn4
    .byte N07, Bn4
    .byte N06, Cs5
    .byte VOL, 16
    .byte N07, Cs5
    .byte VOL, 80
    .byte N06, Cs3
    .byte VOL, 16
    .byte N07, Cs3
    .byte VOL, 80
    .byte N06, An3
    .byte VOL, 16
    .byte N07, An3
    .byte W22
    .byte VOL, 80
    .byte N06, Cs3
    .byte VOL, 16
    .byte N07, Cs3
    .byte VOL, 80
    .byte N06, An3
    .byte VOL, 16
    .byte N07, An3
    .byte W22
    .byte VOL, 80
    .byte N06, Cs3
    .byte VOL, 16
    .byte N07, Cs3
    .byte VOL, 80
    .byte N06, An3
    .byte VOL, 16
    .byte N07, An3
    .byte W22
    .byte VOL, 80
    .byte N06, Cs3
    .byte VOL, 16
    .byte N07, Cs3
    .byte VOL, 80
    .byte N06, An3
    .byte VOL, 16
    .byte N07, An3
    .byte VOICE, 2
    .byte VOL, 56
    .byte N06, Bn3
    .byte N07, Dn4
    .byte N06, Gn4
    .byte N07, Bn4
    .byte N06, Dn4
    .byte N07, Gn4
    .byte N06, Bn4
    .byte N07, Dn5
    .byte N06, Cs5
    .byte VOL, 16
    .byte N07, Cs5
    .byte VOL, 80
    .byte N06, Cs3
    .byte VOL, 16
    .byte N07, Cs3
    .byte VOL, 80
    .byte N06, An3
    .byte VOL, 16
    .byte N07, An3
    .byte W22
    .byte VOL, 80
    .byte N06, Cs3
    .byte VOL, 16
    .byte N07, Cs3
    .byte VOL, 80
    .byte N06, An3
    .byte VOL, 16
    .byte N07, An3
    .byte W22
    .byte VOL, 80
    .byte N06, Cs3
    .byte VOL, 16
    .byte N07, Cs3
    .byte VOL, 80
    .byte N06, An3
    .byte VOL, 16
    .byte N07, An3
    .byte W22
    .byte VOL, 80
    .byte N06, Cs3
    .byte VOL, 16
    .byte N07, Cs3
    .byte VOL, 80
    .byte N06, An3
    .byte VOL, 16
    .byte N07, An3
    .byte VOICE, 2
    .byte VOL, 56
    .byte N06, Gn3
    .byte N07, Bn3
    .byte N06, En4
    .byte N07, Gn4
    .byte N06, Bn3
    .byte N07, En4
    .byte N06, Gn4
    .byte N07, Bn4
    .byte VOL, 72
    .byte VOL, 80
    .byte W22
    .byte N06, Fs3
    .byte VOL, 16
    .byte N07, Fs3
    .byte VOL, 80
    .byte N06, An3
    .byte VOL, 16
    .byte N07, An3
    .byte VOL, 80
    .byte N06, Fs3
    .byte VOL, 16
    .byte N07, Fs3
    .byte VOL, 80
    .byte W22
    .byte N06, Fs3
    .byte VOL, 24
    .byte N07, Fs3
    .byte VOL, 80
    .byte N22, Cn4
    .byte N06, Bn3
    .byte VOL, 16
    .byte N07, Bn3
    .byte W22
    .byte VOL, 80
    .byte N06, An3
    .byte VOL, 16
    .byte N07, An3
    .byte W22
    .byte VOL, 80
    .byte N06, Bn3
    .byte VOL, 16
    .byte N07, Bn3
    .byte VOL, 80
    .byte N05, An3
    .byte N05, Bn3
    .byte N04, An3
    .byte N06, Fs3
    .byte VOL, 16
    .byte N07, Fs3
    .byte VOL, 72
    .byte N22, En3
    .byte VOL, 80
    .byte N22, Fn3
    .byte VOL, 80
    .byte W22
    .byte N06, Fs3
    .byte VOL, 16
    .byte N07, Fs3
    .byte VOL, 80
    .byte N06, An3
    .byte VOL, 16
    .byte N07, An3
    .byte VOL, 80
    .byte N06, Fs3
    .byte VOL, 16
    .byte N07, Fs3
    .byte VOL, 80
    .byte W22
    .byte N06, Fs3
    .byte VOL, 24
    .byte N07, Fs3
    .byte VOL, 80
    .byte N22, Cn4
    .byte N06, Bn3
    .byte VOL, 16
    .byte N07, Bn3
    .byte W22
    .byte VOL, 80
    .byte N06, An3
    .byte VOL, 16
    .byte N07, An3
    .byte W22
    .byte VOL, 80
    .byte N06, Bn3
    .byte VOL, 16
    .byte N07, Bn3
    .byte VOL, 80
    .byte N05, An3
    .byte N05, Bn3
    .byte N04, An3
    .byte N06, Fs3
    .byte VOL, 16
    .byte N07, Fs3
    .byte VOL, 72
    .byte N22, En3
    .byte VOL, 80
    .byte N22, Fn3
    .byte VOL, 80
    .byte W22
    .byte N06, Gn3
    .byte VOL, 16
    .byte N07, Gn3
    .byte VOL, 80
    .byte N06, Bn3
    .byte VOL, 16
    .byte N07, Bn3
    .byte VOL, 80
    .byte N06, Gn3
    .byte VOL, 16
    .byte N07, Gn3
    .byte W22
    .byte VOL, 80
    .byte N06, Gn3
    .byte VOL, 16
    .byte N07, Gn3
    .byte VOL, 80
    .byte N22, Cs4
    .byte N06, Cn4
    .byte VOL, 16
    .byte N07, Cn4
    .byte VOL, 80
    .byte W22
    .byte N06, Bn3
    .byte VOL, 16
    .byte N07, Bn3
    .byte W22
    .byte VOL, 80
    .byte N06, Cs4
    .byte VOL, 16
    .byte N07, Cs4
    .byte VOL, 80
    .byte N05, Bn3
    .byte N05, Cs4
    .byte N04, Bn3
    .byte N06, Gn3
    .byte VOL, 16
    .byte N07, Gn3
    .byte VOL, 72
    .byte N22, Bn3
    .byte VOL, 80
    .byte N22, Gn3
    .byte VOL, 80
    .byte W22
    .byte N06, Gn3
    .byte VOL, 16
    .byte N07, Gn3
    .byte VOL, 80
    .byte N06, Bn3
    .byte VOL, 16
    .byte N07, Bn3
    .byte VOL, 80
    .byte N06, Gn3
    .byte VOL, 16
    .byte N07, Gn3
    .byte W22
    .byte VOL, 80
    .byte N06, Gn3
    .byte VOL, 16
    .byte N07, Gn3
    .byte VOL, 80
    .byte N22, Cs4
    .byte N06, Cn4
    .byte VOL, 16
    .byte N07, Cn4
    .byte VOL, 80
    .byte W22
    .byte N06, Bn3
    .byte VOL, 16
    .byte N07, Bn3
    .byte W22
    .byte VOL, 80
    .byte N06, Cs4
    .byte VOL, 16
    .byte N07, Cs4
    .byte VOL, 80
    .byte N05, Bn3
    .byte N05, Cs4
    .byte N04, Bn3
    .byte N06, Gn3
    .byte VOL, 16
    .byte N07, Gn3
    .byte VOL, 72
    .byte N22, Bn3
    .byte VOL, 80
    .byte N22, Gn3
    .byte VOL, 80
    .byte W22
    .byte N06, Fs3
    .byte VOL, 16
    .byte N07, Fs3
    .byte VOL, 80
    .byte N06, An3
    .byte VOL, 16
    .byte N07, An3
    .byte VOL, 80
    .byte N06, Fs3
    .byte VOL, 16
    .byte N07, Fs3
    .byte VOL, 80
    .byte W22
    .byte N06, Fs3
    .byte VOL, 24
    .byte N07, Fs3
    .byte VOL, 80
    .byte N22, Cn4
    .byte N06, Bn3
    .byte VOL, 16
    .byte N07, Bn3
    .byte W22
    .byte VOL, 80
    .byte N06, An3
    .byte VOL, 16
    .byte N07, An3
    .byte W22
    .byte VOL, 80
    .byte N06, Bn3
    .byte VOL, 16
    .byte N07, Bn3
    .byte VOL, 80
    .byte N05, An3
    .byte N05, Bn3
    .byte N04, An3
    .byte N06, Fs3
    .byte VOL, 16
    .byte N07, Fs3
    .byte VOL, 72
    .byte N22, En3
    .byte VOL, 80
    .byte N22, Fn3
    .byte VOL, 80
    .byte W22
    .byte N06, Fs3
    .byte VOL, 16
    .byte N07, Fs3
    .byte VOL, 80
    .byte N06, An3
    .byte VOL, 16
    .byte N07, An3
    .byte VOL, 80
    .byte N06, Fs3
    .byte VOL, 16
    .byte N07, Fs3
    .byte VOL, 80
    .byte W22
    .byte N06, Fs3
    .byte VOL, 24
    .byte N07, Fs3
    .byte VOL, 80
    .byte N22, Cn4
    .byte N06, Bn3
    .byte VOL, 16
    .byte N07, Bn3
    .byte W22
    .byte VOL, 80
    .byte N06, An3
    .byte VOL, 16
    .byte N07, An3
    .byte W22
    .byte VOL, 80
    .byte N06, Bn3
    .byte VOL, 16
    .byte N07, Bn3
    .byte VOL, 80
    .byte N05, An3
    .byte N05, Bn3
    .byte N04, An3
    .byte N06, Fs3
    .byte VOL, 16
    .byte N07, Fs3
    .byte VOL, 72
    .byte N22, En3
    .byte VOL, 80
    .byte N22, Fn3
    .byte VOL, 80
    .byte W22
    .byte N06, Gn3
    .byte VOL, 16
    .byte N07, Gn3
    .byte VOL, 80
    .byte N06, Bn3
    .byte VOL, 16
    .byte N07, Bn3
    .byte VOL, 80
    .byte N06, Gn3
    .byte VOL, 16
    .byte N07, Gn3
    .byte W22
    .byte VOL, 80
    .byte N06, Gn3
    .byte VOL, 16
    .byte N07, Gn3
    .byte VOL, 80
    .byte N22, Cs4
    .byte N06, Cn4
    .byte VOL, 16
    .byte N07, Cn4
    .byte VOL, 80
    .byte W22
    .byte N06, Bn3
    .byte VOL, 16
    .byte N07, Bn3
    .byte W22
    .byte VOL, 80
    .byte N06, Cs4
    .byte VOL, 16
    .byte N07, Cs4
    .byte VOL, 80
    .byte N05, Bn3
    .byte N05, Cs4
    .byte N04, Bn3
    .byte N06, Gn3
    .byte VOL, 16
    .byte N07, Gn3
    .byte VOL, 72
    .byte N22, Bn3
    .byte VOL, 80
    .byte N22, Gn3
    .byte VOL, 80
    .byte W22
    .byte N06, Gn3
    .byte VOL, 16
    .byte N07, Gn3
    .byte VOL, 80
    .byte N06, Bn3
    .byte VOL, 16
    .byte N07, Bn3
    .byte VOL, 80
    .byte N06, Gn3
    .byte VOL, 16
    .byte N07, Gn3
    .byte W22
    .byte VOL, 80
    .byte N06, Gn3
    .byte VOL, 16
    .byte N07, Gn3
    .byte VOL, 80
    .byte N22, Cs4
    .byte N06, Cn4
    .byte VOL, 16
    .byte N07, Cn4
    .byte VOL, 80
    .byte W22
    .byte N06, Bn3
    .byte VOL, 16
    .byte N07, Bn3
    .byte W22
    .byte VOL, 80
    .byte N06, Cs4
    .byte VOL, 16
    .byte N07, Cs4
    .byte VOL, 80
    .byte N05, Bn3
    .byte N05, Cs4
    .byte N04, Bn3
    .byte N06, Gn3
    .byte VOL, 16
    .byte N07, Gn3
    .byte VOL, 72
    .byte N22, Bn3
    .byte VOL, 80
    .byte N22, Gn3
    .byte VOL, 80
    .byte N22, Fs3
    .byte N22, Fs3
    .byte N06, Fs3
    .byte VOL, 16
    .byte N07, Fs3
    .byte VOL, 80
    .byte N22, Fs3
    .byte VOL, 72
    .byte N32, Cs4
    .byte TIE, Cs4
    .byte W01
    .byte VOL, 80
    .byte N22, Fs3
    .byte N22, Fs3
    .byte N06, Fs3
    .byte VOL, 16
    .byte N07, Fs3
    .byte VOL, 80
    .byte N22, Fs3
    .byte VOL, 72
    .byte N32, Bn3
    .byte TIE, Bn3
    .byte W01
    .byte VOL, 80
    .byte N22, Fs3
    .byte N22, Fs3
    .byte N06, Fs3
    .byte VOL, 16
    .byte N07, Fs3
    .byte VOL, 80
    .byte N22, Fs3
    .byte VOL, 72
    .byte N32, Bn3
    .byte TIE, Bn3
    .byte W01
    .byte VOL, 80
    .byte N22, Fs3
    .byte N22, Fs3
    .byte N06, Fs3
    .byte VOL, 16
    .byte N07, Fs3
    .byte VOL, 80
    .byte N22, Fs3
    .byte VOL, 72
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N32, Gs3
    .byte TIE, Gs3
    .byte W01
    .byte VOL, 80
    .byte N22, Fs3
    .byte N22, Fs3
    .byte N06, Fs3
    .byte VOL, 16
    .byte N07, Fs3
    .byte VOL, 80
    .byte N22, Fs3
    .byte VOL, 72
    .byte N32, Cs4
    .byte TIE, Cs4
    .byte W01
    .byte VOL, 80
    .byte N22, Fs3
    .byte N22, Fs3
    .byte N06, Fs3
    .byte VOL, 16
    .byte N07, Fs3
    .byte VOL, 80
    .byte N22, Fs3
    .byte VOL, 72
    .byte N32, Bn3
    .byte TIE, Bn3
    .byte W01
    .byte VOL, 80
    .byte N22, Fs3
    .byte N22, Fs3
    .byte N06, Fs3
    .byte VOL, 16
    .byte N07, Fs3
    .byte VOL, 80
    .byte N22, Fs3
    .byte VOL, 72
    .byte N32, Bn3
    .byte TIE, Bn3
    .byte W01
    .byte VOL, 80
    .byte N22, Fs3
    .byte N22, Fs3
    .byte N06, Fs3
    .byte VOL, 16
    .byte N07, Fs3
    .byte VOL, 80
    .byte N22, Fs3
    .byte VOL, 72
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N32, Gs3
    .byte TIE, Gs3
    .byte W01
    .byte VOL, 80
    .byte N22, Fs3
    .byte N22, Fs3
    .byte N06, Fs3
    .byte VOL, 16
    .byte N07, Fs3
    .byte VOL, 80
    .byte N22, Fs3
    .byte VOL, 72
    .byte N32, Cs4
    .byte TIE, Cs4
    .byte W01
    .byte VOL, 80
    .byte N22, Fs3
    .byte N22, Fs3
    .byte N06, Fs3
    .byte VOL, 16
    .byte N07, Fs3
    .byte VOL, 80
    .byte N22, Fs3
    .byte VOL, 72
    .byte N32, Bn3
    .byte TIE, Bn3
    .byte W01
    .byte VOL, 80
    .byte N22, Fs3
    .byte N22, Fs3
    .byte N06, Fs3
    .byte VOL, 16
    .byte N07, Fs3
    .byte VOL, 80
    .byte N22, Fs3
    .byte VOL, 72
    .byte N32, Bn3
    .byte TIE, Bn3
    .byte W01
    .byte VOL, 80
    .byte N22, Fs3
    .byte N22, Fs3
    .byte N06, Fs3
    .byte VOL, 16
    .byte N07, Fs3
    .byte VOL, 80
    .byte N22, Fs3
    .byte VOL, 72
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N32, Gs3
    .byte TIE, Gs3
    .byte W01
    .byte VOL, 80
    .byte N22, Fs3
    .byte N22, Fs3
    .byte N06, Fs3
    .byte VOL, 16
    .byte N07, Fs3
    .byte VOL, 80
    .byte N22, Fs3
    .byte VOL, 72
    .byte N32, Cs4
    .byte TIE, Cs4
    .byte W01
    .byte VOL, 80
    .byte N22, Fs3
    .byte N22, Fs3
    .byte N06, Fs3
    .byte VOL, 16
    .byte N07, Fs3
    .byte VOL, 80
    .byte N22, Fs3
    .byte VOL, 72
    .byte N32, Bn3
    .byte TIE, Bn3
    .byte W01
    .byte VOL, 80
    .byte N22, Fs3
    .byte N22, Fs3
    .byte N06, Fs3
    .byte VOL, 16
    .byte N07, Fs3
    .byte VOL, 80
    .byte N22, Fs3
    .byte VOL, 72
    .byte N32, Bn3
    .byte TIE, Bn3
    .byte W01
    .byte VOL, 80
    .byte N22, Fs3
    .byte N22, Fs3
    .byte N06, Fs3
    .byte VOL, 16
    .byte N07, Fs3
    .byte VOL, 80
    .byte N22, Fs3
    .byte VOL, 72
    .byte N32, An3
    .byte TIE, An3
    .byte W01
    .byte N32, Gs3
    .byte TIE, Gs3
    .byte W01
    .byte N44, Dn3
    .byte N04, As3
    .byte N03, Bn3
    .byte N04, Cn4
    .byte N04, Cs4
    .byte N54, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte N44, En3
    .byte N04, Cn4
    .byte N03, Cs4
    .byte N04, Dn4
    .byte N04, Ds4
    .byte N54, En4
    .byte TIE, En4
    .byte W01
    .byte VOL, 72
    .byte N22, Cs4
    .byte VOL, 24
    .byte N22, Cs4
    .byte W22
    .byte VOL, 72
    .byte N22, Cs4
    .byte VOL, 24
    .byte N22, Cs4
    .byte W22
    .byte VOL, 72
    .byte N22, Cs4
    .byte VOL, 24
    .byte N22, Cs4
    .byte W22
    .byte VOL, 72
    .byte N22, Cs4
    .byte VOL, 24
    .byte N22, Cs4
    .byte W22
    .byte VOL, 72
    .byte N22, Cs4
    .byte VOL, 24
    .byte N22, Cs4
    .byte VOL, 72
    .byte N22, Cs4
    .byte VOL, 24
    .byte N22, Cs4
    .byte VOL, 72
    .byte N22, Dn4
    .byte VOL, 24
    .byte N22, Dn4
    .byte W22
    .byte VOL, 72
    .byte N22, Dn4
    .byte VOL, 24
    .byte N22, Dn4
    .byte W22
    .byte VOL, 72
    .byte N22, Dn4
    .byte VOL, 24
    .byte N22, Dn4
    .byte W22
    .byte VOL, 72
    .byte N22, Dn4
    .byte VOL, 24
    .byte N22, Dn4
    .byte W22
    .byte VOL, 72
    .byte N22, En4
    .byte VOL, 24
    .byte N22, En4
    .byte VOL, 72
    .byte N22, Dn4
    .byte VOL, 24
    .byte N22, Dn4
    .byte VOL, 72
    .byte N22, Cs4
    .byte VOL, 24
    .byte N22, Cs4
    .byte W22
    .byte VOL, 72
    .byte N22, Cs4
    .byte VOL, 24
    .byte N22, Cs4
    .byte W22
    .byte VOL, 72
    .byte N22, Cs4
    .byte VOL, 24
    .byte N22, Cs4
    .byte W22
    .byte VOL, 72
    .byte N22, Cs4
    .byte VOL, 24
    .byte N22, Cs4
    .byte W22
    .byte VOL, 72
    .byte N22, Cs4
    .byte VOL, 24
    .byte N22, Cs4
    .byte VOL, 72
    .byte N22, Cs4
    .byte VOL, 24
    .byte N22, Cs4
    .byte VOL, 72
    .byte N22, Dn4
    .byte VOL, 24
    .byte N22, Dn4
    .byte W22
    .byte VOL, 72
    .byte N22, Dn4
    .byte VOL, 24
    .byte N22, Dn4
    .byte W22
    .byte VOL, 72
    .byte N22, Dn4
    .byte VOL, 24
    .byte N22, Dn4
    .byte W22
    .byte VOL, 72
    .byte N22, Dn4
    .byte VOL, 24
    .byte N22, Dn4
    .byte W22
    .byte VOL, 72
    .byte N22, En4
    .byte VOL, 24
    .byte N22, En4
    .byte VOL, 72
    .byte N22, Dn4
    .byte VOL, 24
    .byte N22, Dn4
    .byte VOL, 72
    .byte N22, Cs4
    .byte VOL, 24
    .byte N22, Cs4
    .byte W22
    .byte VOL, 72
    .byte N22, Cs4
    .byte VOL, 24
    .byte N22, Cs4
    .byte W22
    .byte VOL, 72
    .byte N22, Cs4
    .byte VOL, 24
    .byte N22, Cs4
    .byte W22
    .byte VOL, 72
    .byte N22, Cs4
    .byte VOL, 24
    .byte N22, Cs4
    .byte W22
    .byte VOL, 72
    .byte N22, Cs4
    .byte VOL, 24
    .byte N22, Cs4
    .byte VOL, 72
    .byte N22, Cs4
    .byte VOL, 24
    .byte N22, Cs4
    .byte VOL, 72
    .byte N22, Dn4
    .byte VOL, 24
    .byte N22, Dn4
    .byte W22
    .byte VOL, 72
    .byte N22, Dn4
    .byte VOL, 24
    .byte N22, Dn4
    .byte W22
    .byte VOL, 72
    .byte N22, Dn4
    .byte VOL, 24
    .byte N22, Dn4
    .byte W22
    .byte VOL, 72
    .byte N22, Dn4
    .byte VOL, 24
    .byte N22, Dn4
    .byte W22
    .byte VOL, 72
    .byte N22, En4
    .byte VOL, 24
    .byte N22, En4
    .byte VOL, 72
    .byte N22, Dn4
    .byte VOL, 24
    .byte N22, Dn4
    .byte VOL, 72
    .byte N22, Cs4
    .byte VOL, 24
    .byte N22, Cs4
    .byte W22
    .byte VOL, 72
    .byte N22, Cs4
    .byte VOL, 24
    .byte N22, Cs4
    .byte W22
    .byte VOL, 72
    .byte N22, Cs4
    .byte VOL, 24
    .byte N22, Cs4
    .byte W22
    .byte VOL, 72
    .byte N22, Cs4
    .byte VOL, 24
    .byte N22, Cs4
    .byte W22
    .byte VOL, 72
    .byte N22, Cs4
    .byte VOL, 24
    .byte N22, Cs4
    .byte VOL, 72
    .byte N22, Cs4
    .byte VOL, 24
    .byte N22, Cs4
    .byte VOL, 72
    .byte N22, Dn4
    .byte VOL, 24
    .byte N22, Dn4
    .byte W22
    .byte VOL, 72
    .byte N22, Dn4
    .byte VOL, 24
    .byte N22, Dn4
    .byte W22
    .byte VOL, 72
    .byte N22, Dn4
    .byte VOL, 24
    .byte N22, Dn4
    .byte W22
    .byte VOL, 72
    .byte N22, Dn4
    .byte VOL, 24
    .byte N22, Dn4
    .byte W22
    .byte VOL, 72
    .byte N22, En4
    .byte VOL, 24
    .byte N22, En4
    .byte VOL, 72
    .byte N22, Dn4
    .byte VOL, 24
    .byte N22, Dn4
    .byte VOL, 72
    .byte N22, Cs4
    .byte VOL, 24
    .byte N22, Cs4
    .byte W22
    .byte VOL, 72
    .byte N22, Cs4
    .byte VOL, 24
    .byte N22, Cs4
    .byte W22
    .byte VOL, 72
    .byte N22, Cs4
    .byte VOL, 24
    .byte N22, Cs4
    .byte W22
    .byte VOL, 72
    .byte N22, Cs4
    .byte VOL, 24
    .byte N22, Cs4
    .byte W22
    .byte VOL, 72
    .byte N22, Cs4
    .byte VOL, 24
    .byte N22, Cs4
    .byte VOL, 72
    .byte N22, Cs4
    .byte VOL, 24
    .byte N22, Cs4
    .byte VOL, 72
    .byte N22, Dn4
    .byte VOL, 24
    .byte N22, Dn4
    .byte W22
    .byte VOL, 72
    .byte N22, Dn4
    .byte VOL, 24
    .byte N22, Dn4
    .byte W22
    .byte VOL, 72
    .byte N22, Dn4
    .byte VOL, 24
    .byte N22, Dn4
    .byte W22
    .byte VOL, 72
    .byte N22, Dn4
    .byte VOL, 24
    .byte N22, Dn4
    .byte W22
    .byte VOL, 72
    .byte N22, En4
    .byte VOL, 24
    .byte N22, En4
    .byte VOL, 72
    .byte N22, Dn4
    .byte VOL, 24
    .byte N22, Dn4
    .byte VOL, 72
    .byte N22, Cs4
    .byte VOL, 24
    .byte N22, Cs4
    .byte W22
    .byte VOL, 72
    .byte N22, Cs4
    .byte VOL, 24
    .byte N22, Cs4
    .byte W22
    .byte VOL, 72
    .byte N22, Cs4
    .byte VOL, 24
    .byte N22, Cs4
    .byte W22
    .byte VOL, 72
    .byte N22, Cs4
    .byte VOL, 24
    .byte N22, Cs4
    .byte W22
    .byte VOL, 72
    .byte N22, Cs4
    .byte VOL, 24
    .byte N22, Cs4
    .byte VOL, 72
    .byte N22, Cs4
    .byte VOL, 24
    .byte N22, Cs4
    .byte VOL, 72
    .byte N22, Dn4
    .byte VOL, 24
    .byte N22, Dn4
    .byte W22
    .byte VOL, 72
    .byte N22, Dn4
    .byte VOL, 24
    .byte N22, Dn4
    .byte W22
    .byte VOL, 72
    .byte N22, Dn4
    .byte VOL, 24
    .byte N22, Dn4
    .byte W22
    .byte VOL, 72
    .byte N22, Dn4
    .byte VOL, 24
    .byte N22, Dn4
    .byte W22
    .byte VOL, 72
    .byte N22, En4
    .byte VOL, 24
    .byte N22, En4
    .byte VOL, 72
    .byte N22, Dn4
    .byte VOL, 24
    .byte N22, Dn4
    .byte VOICE, 1
    .byte VOL, 64
    .byte N22, En5
    .byte VOL, 24
    .byte N22, En5
    .byte W22
    .byte VOL, 64
    .byte N22, En5
    .byte VOL, 24
    .byte N22, En5
    .byte W22
    .byte VOL, 64
    .byte N22, En5
    .byte VOL, 24
    .byte N22, En5
    .byte W22
    .byte VOL, 64
    .byte N22, En5
    .byte VOL, 24
    .byte N22, En5
    .byte W22
    .byte VOL, 64
    .byte N22, En5
    .byte VOL, 24
    .byte N22, En5
    .byte VOL, 64
    .byte N22, En5
    .byte VOL, 24
    .byte N22, En5
    .byte VOL, 64
    .byte N22, Dn5
    .byte VOL, 24
    .byte N22, Dn5
    .byte W22
    .byte VOL, 64
    .byte N22, Dn5
    .byte VOL, 24
    .byte N22, Dn5
    .byte W22
    .byte VOL, 64
    .byte N22, Dn5
    .byte VOL, 24
    .byte N22, Dn5
    .byte W22
    .byte VOL, 64
    .byte N22, Dn5
    .byte VOL, 24
    .byte N22, Dn5
    .byte W22
    .byte VOL, 64
    .byte N22, Dn5
    .byte VOL, 24
    .byte N22, Dn5
    .byte VOL, 64
    .byte N22, Dn5
    .byte VOL, 24
    .byte N22, Dn5
    .byte VOL, 64
    .byte N22, En5
    .byte VOL, 24
    .byte N22, En5
    .byte W22
    .byte VOL, 64
    .byte N22, En5
    .byte VOL, 24
    .byte N22, En5
    .byte W22
    .byte VOL, 64
    .byte N22, En5
    .byte VOL, 24
    .byte N22, En5
    .byte W22
    .byte VOL, 64
    .byte N22, En5
    .byte VOL, 24
    .byte N22, En5
    .byte W22
    .byte VOL, 64
    .byte N22, En5
    .byte VOL, 24
    .byte N22, En5
    .byte VOL, 64
    .byte N22, En5
    .byte VOL, 24
    .byte N22, En5
    .byte VOL, 64
    .byte N22, Dn5
    .byte VOL, 24
    .byte N22, Dn5
    .byte W22
    .byte VOL, 64
    .byte N22, Dn5
    .byte VOL, 24
    .byte N22, Dn5
    .byte W22
    .byte VOL, 64
    .byte N22, Dn5
    .byte VOL, 24
    .byte N22, Dn5
    .byte W22
    .byte VOL, 64
    .byte N22, Dn5
    .byte VOL, 24
    .byte N22, Dn5
    .byte W22
    .byte VOL, 64
    .byte N22, Dn5
    .byte VOL, 24
    .byte N22, Dn5
    .byte VOL, 64
    .byte N22, Dn5
    .byte VOL, 24
    .byte N22, Dn5
    .byte VOL, 64
    .byte N22, En5
    .byte VOL, 24
    .byte N22, En5
    .byte W22
    .byte VOL, 64
    .byte N22, En5
    .byte VOL, 24
    .byte N22, En5
    .byte W22
    .byte VOL, 64
    .byte N22, En5
    .byte VOL, 24
    .byte N22, En5
    .byte W22
    .byte VOL, 64
    .byte N22, En5
    .byte VOL, 24
    .byte N22, En5
    .byte W22
    .byte VOL, 64
    .byte N22, En5
    .byte VOL, 24
    .byte N22, En5
    .byte VOL, 64
    .byte N22, En5
    .byte VOL, 24
    .byte N22, En5
    .byte VOL, 64
    .byte N22, Dn5
    .byte VOL, 24
    .byte N22, Dn5
    .byte W22
    .byte VOL, 64
    .byte N22, Dn5
    .byte VOL, 24
    .byte N22, Dn5
    .byte W22
    .byte VOL, 64
    .byte N22, Dn5
    .byte VOL, 24
    .byte N22, Dn5
    .byte W22
    .byte VOL, 64
    .byte N22, Dn5
    .byte VOL, 24
    .byte N22, Dn5
    .byte W22
    .byte VOL, 64
    .byte N22, Dn5
    .byte VOL, 24
    .byte N22, Dn5
    .byte VOL, 64
    .byte N22, Dn5
    .byte VOL, 24
    .byte N22, Dn5
    .byte VOL, 64
    .byte N22, En5
    .byte VOL, 24
    .byte N22, En5
    .byte W22
    .byte VOL, 64
    .byte N22, En5
    .byte VOL, 24
    .byte N22, En5
    .byte W22
    .byte VOL, 64
    .byte N22, En5
    .byte VOL, 24
    .byte N22, En5
    .byte W22
    .byte VOL, 64
    .byte N22, En5
    .byte VOL, 24
    .byte N22, En5
    .byte W22
    .byte VOL, 64
    .byte N22, En5
    .byte VOL, 24
    .byte N22, En5
    .byte VOL, 64
    .byte N22, En5
    .byte VOL, 24
    .byte N22, En5
    .byte VOL, 64
    .byte N22, Dn5
    .byte VOL, 24
    .byte N22, Dn5
    .byte W22
    .byte VOL, 64
    .byte N22, Dn5
    .byte VOL, 24
    .byte N22, Dn5
    .byte W22
    .byte VOL, 64
    .byte N22, Dn5
    .byte VOL, 24
    .byte N22, Dn5
    .byte W22
    .byte VOL, 64
    .byte N22, Dn5
    .byte VOL, 24
    .byte N22, Dn5
    .byte W22
    .byte VOL, 64
    .byte N22, Dn5
    .byte VOL, 24
    .byte N22, Dn5
    .byte VOL, 64
    .byte N22, Dn5
    .byte VOL, 24
    .byte N22, Dn5
    .byte GOTO
    .word mus_tcg_duelthemegrandmaster_1_mainloop1

mus_tcg_duelthemegrandmaster_2:
	.byte KEYSH, mus_tcg_duelthemegrandmaster_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
mus_tcg_duelthemegrandmaster_2_mainloop1:
    .byte VOL, 72
    .byte N32, Fs3
    .byte TIE, Fs3
    .byte W01
    .byte W22
    .byte VOL, 72
    .byte N32, Fs3
    .byte TIE, Fs3
    .byte W01
    .byte W22
    .byte VOL, 72
    .byte N32, Fs3
    .byte TIE, Fs3
    .byte W01
    .byte W22
    .byte VOL, 72
    .byte N32, Fs3
    .byte TIE, Fs3
    .byte W01
    .byte W22
    .byte VOL, 72
    .byte N32, En3
    .byte TIE, En3
    .byte W01
    .byte VOL, 72
    .byte N32, Fn3
    .byte TIE, Fn3
    .byte W01
    .byte VOL, 72
    .byte N32, Fs3
    .byte TIE, Fs3
    .byte W01
    .byte W22
    .byte VOL, 72
    .byte N32, Fs3
    .byte TIE, Fs3
    .byte W01
    .byte W22
    .byte VOL, 72
    .byte N32, Fs3
    .byte TIE, Fs3
    .byte W01
    .byte W22
    .byte VOL, 72
    .byte N32, Fs3
    .byte TIE, Fs3
    .byte W01
    .byte W22
    .byte VOL, 72
    .byte N32, En3
    .byte TIE, En3
    .byte W01
    .byte VOL, 72
    .byte N32, Fn3
    .byte TIE, Fn3
    .byte W01
    .byte VOL, 72
    .byte N32, Fs3
    .byte TIE, Fs3
    .byte W01
    .byte W22
    .byte VOL, 72
    .byte N32, Fs3
    .byte TIE, Fs3
    .byte W01
    .byte W22
    .byte VOL, 72
    .byte N32, Fs3
    .byte TIE, Fs3
    .byte W01
    .byte W22
    .byte VOL, 72
    .byte N32, Fs3
    .byte TIE, Fs3
    .byte W01
    .byte W22
    .byte VOL, 72
    .byte N32, En3
    .byte TIE, En3
    .byte W01
    .byte VOL, 72
    .byte N32, Fn3
    .byte TIE, Fn3
    .byte W01
    .byte VOL, 72
    .byte N32, Fs3
    .byte TIE, Fs3
    .byte W01
    .byte W22
    .byte VOL, 72
    .byte N32, Fs3
    .byte TIE, Fs3
    .byte W01
    .byte W22
    .byte VOL, 72
    .byte N32, Fs3
    .byte TIE, Fs3
    .byte W01
    .byte W22
    .byte VOL, 72
    .byte N32, Fs3
    .byte TIE, Fs3
    .byte W01
    .byte W22
    .byte VOL, 72
    .byte N32, En3
    .byte TIE, En3
    .byte W01
    .byte VOL, 72
    .byte N32, Fn3
    .byte TIE, Fn3
    .byte W01
    .byte VOICE, 5
    .byte VOL, 80
    .byte N22, Cs4
    .byte N22, Fs4
    .byte N06, Gs4
    .byte VOL, 24
    .byte N07, Gs4
    .byte VOL, 80
    .byte N96, Cs5
    .byte TIE, Cs5
    .byte W24
    .byte W01
    .byte VOL, 24
    .byte N32, Cs5
    .byte TIE, Cs5
    .byte W01
    .byte VOL, 80
    .byte N22, Bn4
    .byte N22, Cs5
    .byte N22, Fs5
    .byte N22, Cs5
    .byte N06, Bn4
    .byte VOL, 24
    .byte N07, Bn4
    .byte VOL, 80
    .byte N96, Cs5
    .byte TIE, Cs5
    .byte W24
    .byte W01
    .byte VOL, 24
    .byte N54, Cs5
    .byte TIE, Cs5
    .byte W01
    .byte VOL, 80
    .byte N22, Dn4
    .byte N22, Fs4
    .byte N06, Bn4
    .byte VOL, 24
    .byte N07, Bn4
    .byte VOL, 80
    .byte N96, Cs5
    .byte TIE, Cs5
    .byte W24
    .byte W01
    .byte VOL, 24
    .byte N32, Cs5
    .byte TIE, Cs5
    .byte W01
    .byte VOL, 80
    .byte N22, Bn4
    .byte N22, Cs5
    .byte N22, Fs5
    .byte N22, Cs5
    .byte N06, Bn4
    .byte VOL, 24
    .byte N07, Bn4
    .byte VOL, 80
    .byte N96, Cs5
    .byte TIE, Cs5
    .byte W24
    .byte W01
    .byte VOL, 24
    .byte N54, Cs5
    .byte TIE, Cs5
    .byte W01
    .byte VOL, 80
    .byte N22, Cs4
    .byte N22, Fs4
    .byte N06, Gs4
    .byte VOL, 24
    .byte N07, Gs4
    .byte VOL, 80
    .byte N96, Cs5
    .byte TIE, Cs5
    .byte W24
    .byte W01
    .byte VOL, 24
    .byte N32, Cs5
    .byte TIE, Cs5
    .byte W01
    .byte VOL, 80
    .byte N22, Bn4
    .byte N22, Cs5
    .byte N22, Fs5
    .byte N22, Cs5
    .byte N06, Bn4
    .byte VOL, 24
    .byte N07, Bn4
    .byte VOL, 80
    .byte N96, Cs5
    .byte TIE, Cs5
    .byte W24
    .byte W01
    .byte VOL, 24
    .byte N54, Cs5
    .byte TIE, Cs5
    .byte W01
    .byte VOL, 80
    .byte N22, Dn4
    .byte N22, Fs4
    .byte N06, Bn4
    .byte VOL, 24
    .byte N07, Bn4
    .byte VOL, 80
    .byte N96, Cs5
    .byte TIE, Cs5
    .byte W24
    .byte W01
    .byte VOL, 24
    .byte N32, Cs5
    .byte TIE, Cs5
    .byte W01
    .byte VOL, 80
    .byte N22, Bn4
    .byte N22, Cs5
    .byte N22, Fs5
    .byte N22, Cs5
    .byte N06, Bn4
    .byte VOL, 24
    .byte N07, Bn4
    .byte VOL, 80
    .byte N96, Cs5
    .byte TIE, Cs5
    .byte W24
    .byte W01
    .byte VOL, 24
    .byte N54, Cs5
    .byte TIE, Cs5
    .byte W01
    .byte VOL, 80
    .byte VOL, 80
    .byte W32
    .byte W01
    .byte N06, En4
    .byte VOL, 16
    .byte N07, En4
    .byte W32
    .byte W01
    .byte VOL, 80
    .byte N06, En4
    .byte VOL, 16
    .byte N07, En4
    .byte W32
    .byte W01
    .byte VOL, 80
    .byte N06, En4
    .byte VOL, 16
    .byte N07, En4
    .byte W32
    .byte W01
    .byte VOL, 80
    .byte N06, En4
    .byte VOL, 16
    .byte N07, En4
    .byte VOICE, 6
    .byte VOL, 64
    .byte N06, Dn4
    .byte N07, Gn4
    .byte N06, Bn4
    .byte N07, Dn5
    .byte N06, Gn4
    .byte N07, Bn4
    .byte N06, Dn5
    .byte N07, Gn5
    .byte N06, Fs5
    .byte VOL, 16
    .byte N07, Fs5
    .byte VOL, 80
    .byte W22
    .byte N06, En4
    .byte VOL, 16
    .byte N07, En4
    .byte W32
    .byte W01
    .byte VOL, 80
    .byte N06, En4
    .byte VOL, 16
    .byte N07, En4
    .byte W32
    .byte W01
    .byte VOL, 80
    .byte N06, En4
    .byte VOL, 16
    .byte N07, En4
    .byte W32
    .byte W01
    .byte VOL, 80
    .byte N06, En4
    .byte VOL, 16
    .byte N07, En4
    .byte VOICE, 6
    .byte VOL, 64
    .byte N06, Bn3
    .byte N07, En4
    .byte N06, Gn4
    .byte N07, Bn4
    .byte N06, En4
    .byte N07, Gn4
    .byte N06, Bn4
    .byte N07, En5
    .byte N06, Fs5
    .byte VOL, 16
    .byte N07, Fs5
    .byte W22
    .byte VOL, 80
    .byte N06, En4
    .byte VOL, 16
    .byte N07, En4
    .byte W32
    .byte W01
    .byte VOL, 80
    .byte N06, En4
    .byte VOL, 16
    .byte N07, En4
    .byte W32
    .byte W01
    .byte VOL, 80
    .byte N06, En4
    .byte VOL, 16
    .byte N07, En4
    .byte W32
    .byte W01
    .byte VOL, 80
    .byte N06, En4
    .byte VOL, 16
    .byte N07, En4
    .byte VOICE, 6
    .byte VOL, 64
    .byte N06, Dn4
    .byte N07, Gn4
    .byte N06, Bn4
    .byte N07, Dn5
    .byte N06, Gn4
    .byte N07, Bn4
    .byte N06, Dn5
    .byte N07, Gn5
    .byte N06, Fs5
    .byte VOL, 16
    .byte N07, Fs5
    .byte VOL, 80
    .byte W22
    .byte N06, En4
    .byte VOL, 16
    .byte N07, En4
    .byte W32
    .byte W01
    .byte VOL, 80
    .byte N06, En4
    .byte VOL, 16
    .byte N07, En4
    .byte W32
    .byte W01
    .byte VOL, 80
    .byte N06, En4
    .byte VOL, 16
    .byte N07, En4
    .byte W32
    .byte W01
    .byte VOL, 80
    .byte N06, En4
    .byte VOL, 16
    .byte N07, En4
    .byte VOICE, 6
    .byte VOL, 64
    .byte N06, Bn3
    .byte N07, En4
    .byte N06, Gn4
    .byte N07, Bn4
    .byte N06, En4
    .byte N07, Gn4
    .byte N06, Bn4
    .byte N07, En5
    .byte VOICE, 5
    .byte VOL, 80
    .byte N22, Cs4
    .byte N22, Fs4
    .byte N06, Gs4
    .byte VOL, 24
    .byte N07, Gs4
    .byte VOL, 80
    .byte N96, Cs5
    .byte TIE, Cs5
    .byte W24
    .byte W01
    .byte VOL, 24
    .byte N32, Cs5
    .byte TIE, Cs5
    .byte W01
    .byte VOL, 80
    .byte N22, Bn4
    .byte N22, Cs5
    .byte N22, Fs5
    .byte N22, Cs5
    .byte N06, Bn4
    .byte VOL, 24
    .byte N07, Bn4
    .byte VOL, 80
    .byte N96, Cs5
    .byte TIE, Cs5
    .byte W24
    .byte W01
    .byte VOL, 24
    .byte N54, Cs5
    .byte TIE, Cs5
    .byte W01
    .byte VOL, 80
    .byte N22, Dn4
    .byte N22, Fs4
    .byte N06, Bn4
    .byte VOL, 24
    .byte N07, Bn4
    .byte VOL, 80
    .byte VOL, 80
    .byte N96, Cs5
    .byte TIE, Cs5
    .byte W24
    .byte W01
    .byte VOL, 24
    .byte N32, Cs5
    .byte TIE, Cs5
    .byte W01
    .byte VOL, 80
    .byte N22, Bn4
    .byte N22, Cs5
    .byte N22, Fs5
    .byte N22, Cs5
    .byte N06, Bn4
    .byte VOL, 24
    .byte N07, Bn4
    .byte VOL, 80
    .byte N96, Cs5
    .byte TIE, Cs5
    .byte W24
    .byte W01
    .byte VOL, 24
    .byte N54, Cs5
    .byte TIE, Cs5
    .byte W01
    .byte VOL, 80
    .byte N22, Cs4
    .byte N22, Fs4
    .byte N06, Gs4
    .byte VOL, 24
    .byte N07, Gs4
    .byte VOL, 80
    .byte N96, Cs5
    .byte TIE, Cs5
    .byte W24
    .byte W01
    .byte VOL, 24
    .byte N32, Cs5
    .byte TIE, Cs5
    .byte W01
    .byte VOL, 80
    .byte N22, Bn4
    .byte N22, Cs5
    .byte N22, Fs5
    .byte N22, Cs5
    .byte N06, Bn4
    .byte VOL, 24
    .byte N07, Bn4
    .byte VOL, 80
    .byte N96, Cs5
    .byte TIE, Cs5
    .byte W24
    .byte W01
    .byte VOL, 24
    .byte N54, Cs5
    .byte TIE, Cs5
    .byte W01
    .byte VOL, 80
    .byte N22, Dn4
    .byte N22, Fs4
    .byte N06, Bn4
    .byte VOL, 24
    .byte N07, Bn4
    .byte VOL, 80
    .byte VOL, 80
    .byte N96, Cs5
    .byte TIE, Cs5
    .byte W24
    .byte W01
    .byte VOL, 24
    .byte N32, Cs5
    .byte TIE, Cs5
    .byte W01
    .byte VOL, 80
    .byte N22, Bn4
    .byte N22, Cs5
    .byte N22, Fs5
    .byte N22, Cs5
    .byte N06, Bn4
    .byte VOL, 24
    .byte N07, Bn4
    .byte VOL, 80
    .byte N96, Cs5
    .byte TIE, Cs5
    .byte W24
    .byte W01
    .byte VOL, 24
    .byte N54, Cs5
    .byte TIE, Cs5
    .byte W01
    .byte VOL, 80
    .byte W54
    .byte W01
    .byte VOL, 72
    .byte N32, Fs3
    .byte TIE, Fs3
    .byte W01
    .byte VOL, 16
    .byte N32, Fs3
    .byte TIE, Fs3
    .byte W01
    .byte W32
    .byte W01
    .byte VOL, 72
    .byte N32, En3
    .byte TIE, En3
    .byte W01
    .byte VOL, 16
    .byte N54, En3
    .byte TIE, En3
    .byte W01
    .byte VOL, 72
    .byte N32, Ds3
    .byte TIE, Ds3
    .byte W01
    .byte VOL, 16
    .byte N54, Ds3
    .byte TIE, Ds3
    .byte W01
    .byte VOL, 72
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, Cs3
    .byte TIE, Cs3
    .byte W01
    .byte W54
    .byte W01
    .byte VOL, 72
    .byte N32, Fs3
    .byte TIE, Fs3
    .byte W01
    .byte VOL, 16
    .byte N32, Fs3
    .byte TIE, Fs3
    .byte W01
    .byte W32
    .byte W01
    .byte VOL, 72
    .byte N32, En3
    .byte TIE, En3
    .byte W01
    .byte VOL, 16
    .byte N54, En3
    .byte TIE, En3
    .byte W01
    .byte VOL, 72
    .byte N32, Ds3
    .byte TIE, Ds3
    .byte W01
    .byte VOL, 16
    .byte N54, Ds3
    .byte TIE, Ds3
    .byte W01
    .byte VOL, 72
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N32, Cs3
    .byte TIE, Cs3
    .byte W01
    .byte VOICE, 6
    .byte VOL, 56
    .byte N06, Cs5
    .byte VOL, 16
    .byte N07, Cs5
    .byte VOL, 56
    .byte N06, Fs5
    .byte VOL, 16
    .byte N07, Fs5
    .byte VOL, 56
    .byte N06, Cs6
    .byte VOL, 16
    .byte N07, Cs6
    .byte VOL, 56
    .byte N06, Fs5
    .byte VOL, 16
    .byte N07, Fs5
    .byte VOL, 56
    .byte N06, Cs6
    .byte VOL, 16
    .byte N07, Cs6
    .byte VOL, 56
    .byte N06, Fs5
    .byte VOL, 16
    .byte N07, Fs5
    .byte VOL, 56
    .byte N06, Cs5
    .byte VOL, 16
    .byte N07, Cs5
    .byte VOL, 56
    .byte N06, Fs5
    .byte VOL, 16
    .byte N07, Fs5
    .byte VOL, 56
    .byte N06, Cs6
    .byte VOL, 16
    .byte N07, Cs6
    .byte VOL, 56
    .byte N06, Fs5
    .byte VOL, 16
    .byte N07, Fs5
    .byte VOL, 56
    .byte N06, Cs6
    .byte VOL, 16
    .byte N07, Cs6
    .byte VOL, 56
    .byte N06, Fs5
    .byte VOL, 16
    .byte N07, Fs5
    .byte VOL, 56
    .byte N06, Cs5
    .byte VOL, 16
    .byte N07, Cs5
    .byte VOL, 56
    .byte N06, Fs5
    .byte VOL, 16
    .byte N07, Fs5
    .byte VOL, 56
    .byte N06, Cs6
    .byte VOL, 16
    .byte N07, Cs6
    .byte VOL, 56
    .byte N06, Fs5
    .byte VOL, 16
    .byte N07, Fs5
    .byte VOL, 56
    .byte N06, Cs6
    .byte VOL, 16
    .byte N07, Cs6
    .byte VOL, 56
    .byte N06, Fs5
    .byte VOL, 16
    .byte N07, Fs5
    .byte VOL, 56
    .byte N06, Cs5
    .byte VOL, 16
    .byte N07, Cs5
    .byte VOL, 56
    .byte N06, Fs5
    .byte VOL, 16
    .byte N07, Fs5
    .byte VOL, 56
    .byte N06, Cs6
    .byte VOL, 16
    .byte N07, Cs6
    .byte VOL, 56
    .byte N06, Fs5
    .byte VOL, 16
    .byte N07, Fs5
    .byte VOL, 56
    .byte N06, Cs6
    .byte VOL, 16
    .byte N07, Cs6
    .byte VOL, 56
    .byte N06, Fs5
    .byte VOL, 16
    .byte N07, Fs5
    .byte VOL, 56
    .byte N06, Cs5
    .byte VOL, 16
    .byte N07, Cs5
    .byte VOL, 56
    .byte N06, Fs5
    .byte VOL, 16
    .byte N07, Fs5
    .byte VOL, 56
    .byte N06, Cs5
    .byte VOL, 16
    .byte N07, Cs5
    .byte VOL, 56
    .byte N06, Fs5
    .byte VOL, 16
    .byte N07, Fs5
    .byte VOL, 56
    .byte N06, Cs6
    .byte VOL, 16
    .byte N07, Cs6
    .byte VOL, 56
    .byte N06, Fs5
    .byte VOL, 16
    .byte N07, Fs5
    .byte VOL, 56
    .byte N06, Cs6
    .byte VOL, 16
    .byte N07, Cs6
    .byte VOL, 56
    .byte N06, Fs5
    .byte VOL, 16
    .byte N07, Fs5
    .byte VOL, 56
    .byte N06, Cs5
    .byte VOL, 16
    .byte N07, Cs5
    .byte VOL, 56
    .byte N06, Fs5
    .byte VOL, 16
    .byte N07, Fs5
    .byte VOL, 56
    .byte N06, Cs6
    .byte VOL, 16
    .byte N07, Cs6
    .byte VOL, 56
    .byte N06, Fs5
    .byte VOL, 16
    .byte N07, Fs5
    .byte VOL, 56
    .byte N06, Cs6
    .byte VOL, 16
    .byte N07, Cs6
    .byte VOL, 56
    .byte N06, Fs5
    .byte VOL, 16
    .byte N07, Fs5
    .byte VOL, 56
    .byte N06, Cs5
    .byte VOL, 16
    .byte N07, Cs5
    .byte VOL, 56
    .byte N06, Fs5
    .byte VOL, 16
    .byte N07, Fs5
    .byte VOL, 56
    .byte N06, Cs6
    .byte VOL, 16
    .byte N07, Cs6
    .byte VOL, 56
    .byte N06, Fs5
    .byte VOL, 16
    .byte N07, Fs5
    .byte VOL, 56
    .byte N06, Cs6
    .byte VOL, 16
    .byte N07, Cs6
    .byte VOL, 56
    .byte N06, Fs5
    .byte VOL, 16
    .byte N07, Fs5
    .byte VOL, 56
    .byte N06, Cs5
    .byte VOL, 16
    .byte N07, Cs5
    .byte VOL, 56
    .byte N06, Fs5
    .byte VOL, 16
    .byte N07, Fs5
    .byte VOL, 56
    .byte N06, Cs6
    .byte VOL, 16
    .byte N07, Cs6
    .byte VOL, 56
    .byte N06, Fs5
    .byte VOL, 16
    .byte N07, Fs5
    .byte VOICE, 5
    .byte VOL, 72
    .byte N32, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte N32, Cs4
    .byte TIE, Cs4
    .byte W01
    .byte N44, Fs3
    .byte N04, Dn4
    .byte N03, Ds4
    .byte N04, En4
    .byte N04, Fn4
    .byte N54, Fs4
    .byte TIE, Fs4
    .byte W01
    .byte N44, Gs3
    .byte N04, En4
    .byte N03, Fn4
    .byte N04, Fs4
    .byte N04, Gn4
    .byte N54, Gs4
    .byte TIE, Gs4
    .byte W01
    .byte VOL, 72
    .byte N22, Fs3
    .byte VOL, 24
    .byte N22, Fs3
    .byte W22
    .byte VOL, 72
    .byte N22, Fs3
    .byte VOL, 24
    .byte N22, Fs3
    .byte W22
    .byte VOL, 72
    .byte N22, Fs3
    .byte VOL, 24
    .byte N22, Fs3
    .byte W22
    .byte VOL, 72
    .byte N22, Fs3
    .byte VOL, 24
    .byte N22, Fs3
    .byte W22
    .byte VOL, 72
    .byte N22, Fs3
    .byte VOL, 24
    .byte N22, Fs3
    .byte VOL, 72
    .byte N22, Fs3
    .byte VOL, 24
    .byte N22, Fs3
    .byte VOL, 72
    .byte N22, Gn3
    .byte VOL, 24
    .byte N22, Gn3
    .byte W22
    .byte VOL, 72
    .byte N22, Gn3
    .byte VOL, 24
    .byte N22, Gn3
    .byte W22
    .byte VOL, 72
    .byte N22, Gn3
    .byte VOL, 24
    .byte N22, Gn3
    .byte W22
    .byte VOL, 72
    .byte N22, Gn3
    .byte VOL, 24
    .byte N22, Gn3
    .byte W22
    .byte VOL, 72
    .byte N22, An3
    .byte VOL, 24
    .byte N22, An3
    .byte VOL, 72
    .byte N22, Gn3
    .byte VOL, 24
    .byte N22, Gn3
    .byte VOL, 72
    .byte N22, Fs3
    .byte VOL, 24
    .byte N22, Fs3
    .byte W22
    .byte VOL, 72
    .byte N22, Fs3
    .byte VOL, 24
    .byte N22, Fs3
    .byte W22
    .byte VOL, 72
    .byte N22, Fs3
    .byte VOL, 24
    .byte N22, Fs3
    .byte W22
    .byte VOL, 72
    .byte N22, Fs3
    .byte VOL, 24
    .byte N22, Fs3
    .byte W22
    .byte VOL, 72
    .byte N22, Fs3
    .byte VOL, 24
    .byte N22, Fs3
    .byte VOL, 72
    .byte N22, Fs3
    .byte VOL, 24
    .byte N22, Fs3
    .byte VOL, 72
    .byte N22, Gn3
    .byte VOL, 24
    .byte N22, Gn3
    .byte W22
    .byte VOL, 72
    .byte N22, Gn3
    .byte VOL, 24
    .byte N22, Gn3
    .byte W22
    .byte VOL, 72
    .byte N22, Gn3
    .byte VOL, 24
    .byte N22, Gn3
    .byte W22
    .byte VOL, 72
    .byte N22, Gn3
    .byte VOL, 24
    .byte N22, Gn3
    .byte W22
    .byte VOL, 72
    .byte N22, An3
    .byte VOL, 24
    .byte N22, An3
    .byte VOL, 72
    .byte N22, Gn3
    .byte VOL, 24
    .byte N22, Gn3
    .byte VOICE, 5
    .byte VOL, 80
    .byte N22, Cs4
    .byte N22, Fs4
    .byte N06, Gs4
    .byte VOL, 24
    .byte N07, Gs4
    .byte VOL, 80
    .byte N96, Cs5
    .byte TIE, Cs5
    .byte W24
    .byte W01
    .byte VOL, 24
    .byte N32, Cs5
    .byte TIE, Cs5
    .byte W01
    .byte VOL, 80
    .byte N22, Bn4
    .byte N22, Cs5
    .byte N22, Fs5
    .byte N22, Cs5
    .byte N06, Bn4
    .byte VOL, 24
    .byte N07, Bn4
    .byte VOL, 80
    .byte N96, Cs5
    .byte TIE, Cs5
    .byte W24
    .byte W01
    .byte VOL, 24
    .byte N54, Cs5
    .byte TIE, Cs5
    .byte W01
    .byte VOL, 80
    .byte N22, Cs4
    .byte N22, Fs4
    .byte N06, Gs4
    .byte VOL, 24
    .byte N07, Gs4
    .byte VOL, 80
    .byte N96, Cs5
    .byte TIE, Cs5
    .byte W14
    .byte VOL, 24
    .byte N32, Cs5
    .byte TIE, Cs5
    .byte W01
    .byte VOL, 80
    .byte N22, Bn4
    .byte N22, Cs5
    .byte N22, Fs5
    .byte N22, Cs5
    .byte N06, Bn4
    .byte VOL, 24
    .byte N07, Bn4
    .byte VOL, 80
    .byte N96, Fs4
    .byte TIE, Fs4
    .byte W14
    .byte VOL, 24
    .byte N54, Fs4
    .byte TIE, Fs4
    .byte W01
    .byte VOL, 80
    .byte N22, Gs4
    .byte N22, An4
    .byte N06, Gs4
    .byte VOL, 24
    .byte N07, Gs4
    .byte VOL, 80
    .byte N96, Bn4
    .byte TIE, Bn4
    .byte W03
    .byte VOL, 24
    .byte N22, Bn4
    .byte VOL, 80
    .byte N32, An4
    .byte TIE, An4
    .byte W01
    .byte N28, Bn4
    .byte VOL, 24
    .byte N07, Bn4
    .byte VOL, 80
    .byte N22, Cs5
    .byte N22, Dn5
    .byte N06, Cs5
    .byte VOL, 24
    .byte N07, Cs5
    .byte VOL, 80
    .byte N96, En5
    .byte TIE, En5
    .byte W24
    .byte W01
    .byte VOL, 24
    .byte N22, En5
    .byte VOL, 80
    .byte N22, Dn5
    .byte N09, Cs5
    .byte VOL, 24
    .byte N04, Cs5
    .byte VOL, 80
    .byte N22, Bn4
    .byte N22, Cs5
    .byte N06, Bn4
    .byte VOL, 24
    .byte N07, Bn4
    .byte VOL, 80
    .byte N96, En4
    .byte TIE, En4
    .byte W24
    .byte W01
    .byte VOL, 24
    .byte N44, En4
    .byte VOL, 8
    .byte N44, An4
    .byte VOL, 48
    .byte N66, An4
    .byte VOL, 24
    .byte N44, En5
    .byte VOL, 56
    .byte N44, En5
    .byte VOL, 80
    .byte N32, En5
    .byte TIE, En5
    .byte W01
    .byte VOICE, 5
    .byte VOL, 72
    .byte N22, Gs5
    .byte VOL, 24
    .byte N22, Gs5
    .byte W22
    .byte VOL, 72
    .byte N22, Gs5
    .byte VOL, 24
    .byte N22, Gs5
    .byte W22
    .byte VOL, 72
    .byte N22, Gs5
    .byte VOL, 24
    .byte N22, Gs5
    .byte W22
    .byte VOL, 72
    .byte N22, Gs5
    .byte VOL, 24
    .byte N22, Gs5
    .byte W22
    .byte VOL, 72
    .byte N22, Gs5
    .byte VOL, 24
    .byte N22, Gs5
    .byte VOL, 72
    .byte N22, Gs5
    .byte VOL, 24
    .byte N22, Gs5
    .byte VOL, 72
    .byte N22, An5
    .byte VOL, 24
    .byte N22, An5
    .byte W22
    .byte VOL, 72
    .byte N22, An5
    .byte VOL, 24
    .byte N22, An5
    .byte W22
    .byte VOL, 72
    .byte N22, An5
    .byte VOL, 24
    .byte N22, An5
    .byte W22
    .byte VOL, 72
    .byte N22, An5
    .byte VOL, 24
    .byte N22, An5
    .byte W22
    .byte VOL, 72
    .byte N22, An5
    .byte VOL, 24
    .byte N22, An5
    .byte VOL, 72
    .byte N22, An5
    .byte VOL, 24
    .byte N22, An5
    .byte VOL, 72
    .byte N22, Gs5
    .byte VOL, 24
    .byte N22, Gs5
    .byte W22
    .byte VOL, 72
    .byte N22, Gs5
    .byte VOL, 24
    .byte N22, Gs5
    .byte W22
    .byte VOL, 72
    .byte N22, Gs5
    .byte VOL, 24
    .byte N22, Gs5
    .byte W22
    .byte VOL, 72
    .byte N22, Gs5
    .byte VOL, 24
    .byte N22, Gs5
    .byte W22
    .byte VOL, 72
    .byte N22, Gs5
    .byte VOL, 24
    .byte N22, Gs5
    .byte VOL, 72
    .byte N22, Gs5
    .byte VOL, 24
    .byte N22, Gs5
    .byte VOL, 72
    .byte N22, An5
    .byte VOL, 24
    .byte N22, An5
    .byte W22
    .byte VOL, 72
    .byte N22, An5
    .byte VOL, 24
    .byte N22, An5
    .byte W22
    .byte VOL, 72
    .byte N22, An5
    .byte VOL, 24
    .byte N22, An5
    .byte W22
    .byte VOL, 72
    .byte N22, An5
    .byte VOL, 24
    .byte N22, An5
    .byte W22
    .byte VOL, 72
    .byte N22, An5
    .byte VOL, 24
    .byte N22, An5
    .byte VOL, 72
    .byte N22, An5
    .byte VOL, 24
    .byte N22, An5
    .byte VOL, 72
    .byte N22, Gs5
    .byte VOL, 24
    .byte N22, Gs5
    .byte W22
    .byte VOL, 72
    .byte N22, Gs5
    .byte VOL, 24
    .byte N22, Gs5
    .byte W22
    .byte VOL, 72
    .byte N22, Gs5
    .byte VOL, 24
    .byte N22, Gs5
    .byte W22
    .byte VOL, 72
    .byte N22, Gs5
    .byte VOL, 24
    .byte N22, Gs5
    .byte W22
    .byte VOL, 72
    .byte N22, Gs5
    .byte VOL, 24
    .byte N22, Gs5
    .byte VOL, 72
    .byte N22, Gs5
    .byte VOL, 24
    .byte N22, Gs5
    .byte VOL, 72
    .byte N22, An5
    .byte VOL, 24
    .byte N22, An5
    .byte W22
    .byte VOL, 72
    .byte N22, An5
    .byte VOL, 24
    .byte N22, An5
    .byte W22
    .byte VOL, 72
    .byte N22, An5
    .byte VOL, 24
    .byte N22, An5
    .byte W22
    .byte VOL, 72
    .byte N22, An5
    .byte VOL, 24
    .byte N22, An5
    .byte W22
    .byte VOL, 72
    .byte N22, An5
    .byte VOL, 24
    .byte N22, An5
    .byte VOL, 72
    .byte N22, An5
    .byte VOL, 24
    .byte N22, An5
    .byte VOL, 72
    .byte N22, Gs5
    .byte VOL, 24
    .byte N22, Gs5
    .byte W22
    .byte VOL, 72
    .byte N22, Gs5
    .byte VOL, 24
    .byte N22, Gs5
    .byte W22
    .byte VOL, 72
    .byte N22, Gs5
    .byte VOL, 24
    .byte N22, Gs5
    .byte W22
    .byte VOL, 72
    .byte N22, Gs5
    .byte VOL, 24
    .byte N22, Gs5
    .byte W22
    .byte VOL, 72
    .byte N22, Gs5
    .byte VOL, 24
    .byte N22, Gs5
    .byte VOL, 72
    .byte N22, Gs5
    .byte VOL, 24
    .byte N22, Gs5
    .byte VOL, 72
    .byte N22, An5
    .byte VOL, 24
    .byte N22, An5
    .byte W22
    .byte VOL, 72
    .byte N22, An5
    .byte VOL, 24
    .byte N22, An5
    .byte W22
    .byte VOL, 72
    .byte N22, An5
    .byte VOL, 24
    .byte N22, An5
    .byte W22
    .byte VOL, 72
    .byte N22, An5
    .byte VOL, 24
    .byte N22, An5
    .byte W22
    .byte VOL, 72
    .byte N22, An5
    .byte VOL, 24
    .byte N22, An5
    .byte VOL, 72
    .byte N22, An5
    .byte VOL, 24
    .byte N22, An5
    .byte GOTO
    .word mus_tcg_duelthemegrandmaster_2_mainloop1

mus_tcg_duelthemegrandmaster_3:
	.byte KEYSH, mus_tcg_duelthemegrandmaster_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte VOL, 16
    .byte VOICE, 9
mus_tcg_duelthemegrandmaster_3_mainloop1:
    .byte N32, Fs2
    .byte TIE, Fs2
    .byte W01
    .byte W22
    .byte N32, Fs2
    .byte TIE, Fs2
    .byte W01
    .byte W22
    .byte N32, Fs2
    .byte TIE, Fs2
    .byte W01
    .byte W22
    .byte N32, Fs2
    .byte TIE, Fs2
    .byte W01
    .byte W22
    .byte N32, En2
    .byte TIE, En2
    .byte W01
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W01
    .byte N32, Fs2
    .byte TIE, Fs2
    .byte W01
    .byte W22
    .byte N32, Fs2
    .byte TIE, Fs2
    .byte W01
    .byte W22
    .byte N32, Fs2
    .byte TIE, Fs2
    .byte W01
    .byte W22
    .byte N32, Fs2
    .byte TIE, Fs2
    .byte W01
    .byte W22
    .byte N32, En2
    .byte TIE, En2
    .byte W01
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W01
    .byte N32, Fs2
    .byte TIE, Fs2
    .byte W01
    .byte W22
    .byte N32, Fs2
    .byte TIE, Fs2
    .byte W01
    .byte W22
    .byte N32, Fs2
    .byte TIE, Fs2
    .byte W01
    .byte W22
    .byte N32, Fs2
    .byte TIE, Fs2
    .byte W01
    .byte W22
    .byte N32, En2
    .byte TIE, En2
    .byte W01
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W01
    .byte N32, Fs2
    .byte TIE, Fs2
    .byte W01
    .byte W22
    .byte N32, Fs2
    .byte TIE, Fs2
    .byte W01
    .byte W22
    .byte N32, Fs2
    .byte TIE, Fs2
    .byte W01
    .byte W22
    .byte N32, Fs2
    .byte TIE, Fs2
    .byte W01
    .byte W22
    .byte N32, En2
    .byte TIE, En2
    .byte W01
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W01
    .byte N22, Fs2
    .byte W22
    .byte N22, En4
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N22, Fs2
    .byte W22
    .byte W22
    .byte N22, Fs2
    .byte W22
    .byte N22, En4
    .byte N32, En2
    .byte TIE, En2
    .byte W01
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W01
    .byte N22, Fs2
    .byte W22
    .byte N22, En4
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N22, Fs2
    .byte W22
    .byte W22
    .byte N22, Fs2
    .byte W22
    .byte N22, En4
    .byte N32, En2
    .byte TIE, En2
    .byte W01
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W01
    .byte N22, Fs2
    .byte W22
    .byte N22, En4
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N22, Fs2
    .byte W22
    .byte W22
    .byte N22, Fs2
    .byte W22
    .byte N22, En4
    .byte N32, En2
    .byte TIE, En2
    .byte W01
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W01
    .byte N22, Fs2
    .byte W22
    .byte N22, En4
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N22, Fs2
    .byte W22
    .byte W22
    .byte N22, Fs2
    .byte W22
    .byte N22, En4
    .byte N32, En2
    .byte TIE, En2
    .byte W01
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W01
    .byte N22, Fs2
    .byte W22
    .byte N22, En4
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N22, Fs2
    .byte W22
    .byte W22
    .byte N22, Fs2
    .byte W22
    .byte N22, En4
    .byte N32, En2
    .byte TIE, En2
    .byte W01
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W01
    .byte N22, Fs2
    .byte W22
    .byte N22, En4
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N22, Fs2
    .byte W22
    .byte W22
    .byte N22, Fs2
    .byte W22
    .byte N22, En4
    .byte N22, Fs2
    .byte W22
    .byte N32, Fs2
    .byte TIE, Fs2
    .byte W01
    .byte N22, Gn2
    .byte W22
    .byte N22, Fs4
    .byte N22, Gn2
    .byte W32
    .byte W01
    .byte N22, Gn2
    .byte W22
    .byte W22
    .byte N22, Gn2
    .byte W22
    .byte N22, Fs4
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W01
    .byte N32, Fs2
    .byte TIE, Fs2
    .byte W01
    .byte N22, Gn2
    .byte W22
    .byte N22, Fs4
    .byte N22, Gn2
    .byte W32
    .byte W01
    .byte N22, Gn2
    .byte W22
    .byte W22
    .byte N22, Gn2
    .byte W22
    .byte N22, Fs4
    .byte N22, Gn2
    .byte W22
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W01
    .byte N22, Fs2
    .byte W22
    .byte N22, En4
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N22, Fs2
    .byte W22
    .byte W22
    .byte N22, Fs2
    .byte W22
    .byte N22, En4
    .byte N32, En2
    .byte TIE, En2
    .byte W01
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W01
    .byte N22, Fs2
    .byte W22
    .byte N22, En4
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N22, Fs2
    .byte W22
    .byte W22
    .byte N22, Fs2
    .byte W22
    .byte N22, En4
    .byte N22, Fs2
    .byte W22
    .byte N32, Fs2
    .byte TIE, Fs2
    .byte W01
    .byte N22, Gn2
    .byte W22
    .byte N22, Fs4
    .byte N22, Gn2
    .byte W32
    .byte W01
    .byte N22, Gn2
    .byte W22
    .byte W22
    .byte N22, Gn2
    .byte W22
    .byte N22, Fs4
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W01
    .byte N32, Fs2
    .byte TIE, Fs2
    .byte W01
    .byte N22, Gn2
    .byte W22
    .byte N22, Fs4
    .byte N22, Gn2
    .byte W32
    .byte W01
    .byte N22, Gn2
    .byte W22
    .byte W22
    .byte N22, Gn2
    .byte W22
    .byte N22, Fs4
    .byte N22, Gn2
    .byte W22
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W01
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W01
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W01
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N32, En2
    .byte TIE, En2
    .byte W01
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W01
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W01
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W01
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N32, En2
    .byte TIE, En2
    .byte W01
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W01
    .byte N22, Fs2
    .byte W22
    .byte N22, En4
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N22, Fs2
    .byte W22
    .byte W22
    .byte N22, Fs2
    .byte W22
    .byte N22, En4
    .byte N32, En2
    .byte TIE, En2
    .byte W01
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W01
    .byte N22, Fs2
    .byte W22
    .byte N22, En4
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N22, Fs2
    .byte W22
    .byte W22
    .byte N22, Fs2
    .byte W22
    .byte N22, En4
    .byte N22, Fs2
    .byte W22
    .byte N32, Fs2
    .byte TIE, Fs2
    .byte W01
    .byte N22, Gn2
    .byte W22
    .byte N22, Fs4
    .byte N22, Gn2
    .byte W32
    .byte W01
    .byte N22, Gn2
    .byte W22
    .byte W22
    .byte N22, Gn2
    .byte W22
    .byte N22, Fs4
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W01
    .byte N32, Fs2
    .byte TIE, Fs2
    .byte W01
    .byte N22, Gn2
    .byte W22
    .byte N22, Fs4
    .byte N22, Gn2
    .byte W32
    .byte W01
    .byte N22, Gn2
    .byte W22
    .byte W22
    .byte N22, Gn2
    .byte W22
    .byte N22, Fs4
    .byte N22, Gn2
    .byte W22
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W01
    .byte N22, Fs2
    .byte W22
    .byte N22, En4
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N22, Fs2
    .byte W22
    .byte W22
    .byte N22, Fs2
    .byte W22
    .byte N22, En4
    .byte N32, En2
    .byte TIE, En2
    .byte W01
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W01
    .byte N22, Fs2
    .byte W22
    .byte N22, En4
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N22, Fs2
    .byte W22
    .byte W22
    .byte N22, Fs2
    .byte W22
    .byte N22, En4
    .byte N22, Fs2
    .byte W22
    .byte N32, Fs2
    .byte TIE, Fs2
    .byte W01
    .byte N22, Gn2
    .byte W22
    .byte N22, Fs4
    .byte N22, Gn2
    .byte W32
    .byte W01
    .byte N22, Gn2
    .byte W22
    .byte W22
    .byte N22, Gn2
    .byte W22
    .byte N22, Fs4
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W01
    .byte N32, Fs2
    .byte TIE, Fs2
    .byte W01
    .byte N22, Gn2
    .byte W22
    .byte N22, Fs4
    .byte N22, Gn2
    .byte W32
    .byte W01
    .byte N22, Gn2
    .byte W22
    .byte W22
    .byte N22, Gn2
    .byte W22
    .byte N22, Fs4
    .byte N22, Gn2
    .byte W22
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W01
    .byte N22, Fs2
    .byte N22, Cs3
    .byte N22, Cs4
    .byte N22, Fs2
    .byte N32, Fs4
    .byte TIE, Fs4
    .byte W01
    .byte N22, Fs2
    .byte N22, Cs3
    .byte N22, Cs4
    .byte N22, Fs2
    .byte N32, En4
    .byte TIE, En4
    .byte W01
    .byte N22, Fs2
    .byte N22, Cs3
    .byte N22, Cs4
    .byte N22, Fs2
    .byte N32, Ds4
    .byte TIE, Ds4
    .byte W01
    .byte N22, Fs2
    .byte N22, Cs3
    .byte N22, Cs4
    .byte N22, Fs2
    .byte N32, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte N32, Cs4
    .byte TIE, Cs4
    .byte W01
    .byte N22, Fs2
    .byte N22, Cs3
    .byte N22, Cs4
    .byte N22, Fs2
    .byte N32, Fs4
    .byte TIE, Fs4
    .byte W01
    .byte N22, Fs2
    .byte N22, Cs3
    .byte N22, Cs4
    .byte N22, Fs2
    .byte N32, En4
    .byte TIE, En4
    .byte W01
    .byte N22, Fs2
    .byte N22, Cs3
    .byte N22, Cs4
    .byte N22, Fs2
    .byte N32, Ds4
    .byte TIE, Ds4
    .byte W01
    .byte N22, Fs2
    .byte N22, Cs3
    .byte N22, Cs4
    .byte N22, Fs2
    .byte N32, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte N32, Cs4
    .byte TIE, Cs4
    .byte W01
    .byte N22, Fs2
    .byte N22, Cs3
    .byte N22, Cs4
    .byte N22, Fs2
    .byte N32, Fs4
    .byte TIE, Fs4
    .byte W01
    .byte N22, Fs2
    .byte N22, Cs3
    .byte N22, Cs4
    .byte N22, Fs2
    .byte N32, En4
    .byte TIE, En4
    .byte W01
    .byte N22, Fs2
    .byte N22, Cs3
    .byte N22, Cs4
    .byte N22, Fs2
    .byte N32, Ds4
    .byte TIE, Ds4
    .byte W01
    .byte N22, Fs2
    .byte N22, Cs3
    .byte N22, Cs4
    .byte N22, Fs2
    .byte N32, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte N32, Cs4
    .byte TIE, Cs4
    .byte W01
    .byte N22, Fs2
    .byte N22, Cs3
    .byte N22, Cs4
    .byte N22, Fs2
    .byte N32, Fs4
    .byte TIE, Fs4
    .byte W01
    .byte N22, Fs2
    .byte N22, Cs3
    .byte N22, Cs4
    .byte N22, Fs2
    .byte N32, En4
    .byte TIE, En4
    .byte W01
    .byte N22, Fs2
    .byte N22, Cs3
    .byte N22, Cs4
    .byte N22, Fs2
    .byte N32, Ds4
    .byte TIE, Ds4
    .byte W01
    .byte N22, Fs2
    .byte N22, Cs3
    .byte N22, Cs4
    .byte N22, Fs2
    .byte N32, Fs2
    .byte TIE, Fs2
    .byte W01
    .byte N32, En2
    .byte TIE, En2
    .byte W01
    .byte N44, Dn2
    .byte N04, As2
    .byte N03, Bn2
    .byte N04, Cn3
    .byte N04, Cs3
    .byte N54, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N44, En2
    .byte N04, Cn3
    .byte N03, Cs3
    .byte N04, Dn3
    .byte N04, Ds3
    .byte N54, En3
    .byte TIE, En3
    .byte W01
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N32, Fs2
    .byte TIE, Fs2
    .byte W01
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W01
    .byte N22, En2
    .byte W32
    .byte W01
    .byte N22, En2
    .byte W32
    .byte W01
    .byte N22, En2
    .byte W32
    .byte W01
    .byte N22, En2
    .byte W32
    .byte W01
    .byte N32, En2
    .byte TIE, En2
    .byte W01
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W01
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N32, Fs2
    .byte TIE, Fs2
    .byte W01
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W01
    .byte N22, En2
    .byte W32
    .byte W01
    .byte N22, En2
    .byte W32
    .byte W01
    .byte N22, En2
    .byte W32
    .byte W01
    .byte N22, En2
    .byte W32
    .byte W01
    .byte N32, En2
    .byte TIE, En2
    .byte W01
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W01
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N32, Fs2
    .byte TIE, Fs2
    .byte W01
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W01
    .byte N22, En2
    .byte W32
    .byte W01
    .byte N22, En2
    .byte W32
    .byte W01
    .byte N22, En2
    .byte W32
    .byte W01
    .byte N22, En2
    .byte W32
    .byte W01
    .byte N32, En2
    .byte TIE, En2
    .byte W01
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W01
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N32, Fs2
    .byte TIE, Fs2
    .byte W01
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W01
    .byte N22, En2
    .byte W32
    .byte W01
    .byte N22, En2
    .byte W32
    .byte W01
    .byte N22, En2
    .byte W32
    .byte W01
    .byte N22, En2
    .byte W32
    .byte W01
    .byte N32, En2
    .byte TIE, En2
    .byte W01
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W01
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N32, Fs2
    .byte TIE, Fs2
    .byte W01
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W01
    .byte N22, En2
    .byte W32
    .byte W01
    .byte N22, En2
    .byte W32
    .byte W01
    .byte N22, En2
    .byte W32
    .byte W01
    .byte N22, En2
    .byte W32
    .byte W01
    .byte N32, En2
    .byte TIE, En2
    .byte W01
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W01
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N22, Fs2
    .byte W32
    .byte W01
    .byte N32, Fs2
    .byte TIE, Fs2
    .byte W01
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W01
    .byte N22, En2
    .byte W32
    .byte W01
    .byte N22, En2
    .byte W32
    .byte W01
    .byte N22, En2
    .byte W32
    .byte W01
    .byte N22, En2
    .byte W32
    .byte W01
    .byte N32, En2
    .byte TIE, En2
    .byte W01
    .byte N32, Fn2
    .byte TIE, Fn2
    .byte W01
    .byte N22, Fs3
    .byte N22, Fs2
    .byte N22, Fs2
    .byte N22, Fs3
    .byte N22, Fs2
    .byte N22, Fs2
    .byte N22, Fs3
    .byte N22, Fs2
    .byte N22, Fs2
    .byte N22, Fs3
    .byte N22, Fs2
    .byte N22, Fs2
    .byte N22, Fs3
    .byte N22, Fs2
    .byte N22, Fs3
    .byte N22, Fs2
    .byte N22, En3
    .byte N22, En2
    .byte N22, En2
    .byte N22, En3
    .byte N22, En2
    .byte N22, En2
    .byte N22, En3
    .byte N22, En2
    .byte N22, En2
    .byte N22, En3
    .byte N22, En2
    .byte N22, En2
    .byte N22, En3
    .byte N22, En2
    .byte N22, En3
    .byte N22, En2
    .byte N22, Fs3
    .byte N22, Fs2
    .byte N22, Fs2
    .byte N22, Fs3
    .byte N22, Fs2
    .byte N22, Fs2
    .byte N22, Fs3
    .byte N22, Fs2
    .byte N22, Fs2
    .byte N22, Fs3
    .byte N22, Fs2
    .byte N22, Fs2
    .byte N22, Fs3
    .byte N22, Fs2
    .byte N22, Fs3
    .byte N22, Fs2
    .byte N22, En3
    .byte N22, En2
    .byte N22, En2
    .byte N22, En3
    .byte N22, En2
    .byte N22, En2
    .byte N22, En3
    .byte N22, En2
    .byte N22, En2
    .byte N22, En3
    .byte N22, En2
    .byte N22, En2
    .byte N22, En3
    .byte N22, En2
    .byte N22, En3
    .byte N22, En2
    .byte N22, Fs3
    .byte N22, Fs2
    .byte N22, Fs2
    .byte N22, Fs3
    .byte N22, Fs2
    .byte N22, Fs2
    .byte N22, Fs3
    .byte N22, Fs2
    .byte N22, Fs2
    .byte N22, Fs3
    .byte N22, Fs2
    .byte N22, Fs2
    .byte N22, Fs3
    .byte N22, Fs2
    .byte N22, Fs3
    .byte N22, Fs2
    .byte N22, En3
    .byte N22, En2
    .byte N22, En2
    .byte N22, En3
    .byte N22, En2
    .byte N22, En2
    .byte N22, En3
    .byte N22, En2
    .byte N22, En2
    .byte N22, En3
    .byte N22, En2
    .byte N22, En2
    .byte N22, En3
    .byte N22, En2
    .byte N22, En3
    .byte N22, En2
    .byte N22, Fs3
    .byte N22, Fs2
    .byte N22, Fs2
    .byte N22, Fs3
    .byte N22, Fs2
    .byte N22, Fs2
    .byte N22, Fs3
    .byte N22, Fs2
    .byte N22, Fs2
    .byte N22, Fs3
    .byte N22, Fs2
    .byte N22, Fs2
    .byte N22, Fs3
    .byte N22, Fs2
    .byte N22, Fs3
    .byte N22, Fs2
    .byte N22, En3
    .byte N22, En2
    .byte N22, En2
    .byte N22, En3
    .byte N22, En2
    .byte N22, En2
    .byte N22, En3
    .byte N22, En2
    .byte N22, En2
    .byte N22, En3
    .byte N22, En2
    .byte N22, En2
    .byte N22, En3
    .byte N22, En2
    .byte N22, En3
    .byte N22, En2
    .byte GOTO
    .word mus_tcg_duelthemegrandmaster_3_mainloop1

mus_tcg_duelthemegrandmaster_4:
	.byte KEYSH, mus_tcg_duelthemegrandmaster_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
mus_tcg_duelthemegrandmaster_4_mainloop1:
    .byte N22, Gn2
    .byte N22, Fn2
    .byte N22, Fn2
    .byte N22, Gn2
    .byte N22, Fn2
    .byte N22, Fn2
    .byte N22, Gn2
    .byte N22, Fn2
    .byte N22, Fn2
    .byte N22, Gn2
    .byte N22, Fn2
    .byte N22, Fn2
    .byte N22, Gn2
    .byte N22, Fn2
    .byte N22, Gn2
    .byte N22, Fn2
    .byte N22, Gn2
    .byte N22, Fn2
    .byte N22, Fn2
    .byte N22, Gn2
    .byte N22, Fn2
    .byte N22, Fn2
    .byte N22, Gn2
    .byte N22, Fn2
    .byte N22, Fn2
    .byte N22, Gn2
    .byte N22, Fn2
    .byte N22, Fn2
    .byte N22, Gn2
    .byte N22, Fn2
    .byte N22, Gn2
    .byte N22, Fn2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N22, Dn2
    .byte N22, Dn2
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N32, Dn2
    .byte TIE, Dn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W01
    .byte N32, Dn2
    .byte TIE, Dn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Dn2
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N32, Dn2
    .byte TIE, Dn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W01
    .byte N32, Dn2
    .byte TIE, Dn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Dn2
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N32, Dn2
    .byte TIE, Dn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W01
    .byte N32, Dn2
    .byte TIE, Dn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Dn2
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N32, Dn2
    .byte TIE, Dn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W01
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N22, Dn2
    .byte N22, Dn2
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N32, Dn2
    .byte TIE, Dn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W01
    .byte N32, Dn2
    .byte TIE, Dn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Dn2
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N32, Dn2
    .byte TIE, Dn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W01
    .byte N32, Dn2
    .byte TIE, Dn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Dn2
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N32, Dn2
    .byte TIE, Dn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W01
    .byte N32, Dn2
    .byte TIE, Dn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Dn2
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N32, Dn2
    .byte TIE, Dn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W01
    .byte N32, Dn2
    .byte TIE, Dn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Dn2
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N32, Dn2
    .byte TIE, Dn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W01
    .byte N32, Dn2
    .byte TIE, Dn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Dn2
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N32, Dn2
    .byte TIE, Dn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W01
    .byte N32, Dn2
    .byte TIE, Dn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Dn2
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N32, Dn2
    .byte TIE, Dn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W01
    .byte N32, Dn2
    .byte TIE, Dn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Dn2
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N32, Dn2
    .byte TIE, Dn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W01
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N22, Dn2
    .byte N22, Dn2
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Dn2
    .byte N22, Fn2
    .byte N22, Gn2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Gn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Dn2
    .byte N22, Fn2
    .byte N22, Gn2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Gn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Dn2
    .byte N22, Fn2
    .byte N22, Gn2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Gn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Dn2
    .byte N22, Fn2
    .byte N22, Gn2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Gn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N32, Dn2
    .byte TIE, Dn2
    .byte W01
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N32, Dn2
    .byte TIE, Dn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W01
    .byte N32, Dn2
    .byte TIE, Dn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Dn2
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N32, Dn2
    .byte TIE, Dn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W01
    .byte N32, Dn2
    .byte TIE, Dn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Dn2
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N32, Dn2
    .byte TIE, Dn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W01
    .byte N32, Dn2
    .byte TIE, Dn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Dn2
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N32, Dn2
    .byte TIE, Dn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W01
    .byte N32, Dn2
    .byte TIE, Dn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Dn2
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N32, Dn2
    .byte TIE, Dn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W01
    .byte N32, Dn2
    .byte TIE, Dn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Dn2
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N32, Dn2
    .byte TIE, Dn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W01
    .byte N32, Dn2
    .byte TIE, Dn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Dn2
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N32, Dn2
    .byte TIE, Dn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W01
    .byte N32, Dn2
    .byte TIE, Dn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Dn2
    .byte N32, Cn2
    .byte TIE, Cn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N32, Dn2
    .byte TIE, Dn2
    .byte W01
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N32, Gn2
    .byte TIE, Gn2
    .byte W01
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N06, Dn2
    .byte N07, Dn2
    .byte N06, Dn2
    .byte N07, Dn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Gn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Gn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Gn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Fn2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Gn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Gn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Gn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Gn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Gn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Gn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Fn2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Gn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Gn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Gn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N22, Fn2
    .byte N22, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N32, Dn2
    .byte TIE, Dn2
    .byte W01
    .byte N96, Bn2
    .byte TIE, Bn2
    .byte W03
    .byte W54
    .byte W01
    .byte N04, En2
    .byte N03, En2
    .byte N07, Dn2
    .byte N06, Dn2
    .byte N07, Dn2
    .byte N06, Dn2
    .byte N07, Dn2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Gn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Gn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Gn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Gn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Gn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Gn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Gn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Gn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Dn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Gn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Gn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Gn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Gn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Gn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Gn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Gn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Gn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Gn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Gn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Gn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Gn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Gn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Gn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Gn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N22, Dn2
    .byte N06, Fn2
    .byte N07, Gn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N06, Fn2
    .byte N07, Cn2
    .byte N06, Dn2
    .byte N07, Dn2
    .byte N06, Dn2
    .byte N07, Dn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N06, Dn2
    .byte N07, Dn2
    .byte N06, Dn2
    .byte N07, Dn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N22, Dn2
    .byte N22, Cn2
    .byte N06, Fn2
    .byte N07, En2
    .byte N22, Dn2
    .byte N06, Cn2
    .byte N07, En2
    .byte N06, Dn2
    .byte N07, Dn2
    .byte N06, Dn2
    .byte N07, Dn2
    .byte N06, Dn2
    .byte N07, Dn2
    .byte GOTO
    .word mus_tcg_duelthemegrandmaster_4_mainloop1

@******************************************************@
	.align 2

mus_tcg_duelthemegrandmaster:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_duelthemegrandmaster_pri	@ Priority
	.byte mus_tcg_duelthemegrandmaster_rev	@ Reverb

	.word mus_tcg_duelthemegrandmaster_grp

	.word mus_tcg_duelthemegrandmaster_1
	.word mus_tcg_duelthemegrandmaster_2
	.word mus_tcg_duelthemegrandmaster_3
	.word mus_tcg_duelthemegrandmaster_4

	.end
