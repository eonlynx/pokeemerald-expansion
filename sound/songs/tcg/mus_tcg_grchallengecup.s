	.include "MPlayDef.s"

	.equ mus_tcg_grchallengecup_grp, voicegroup_tcg_gbc
	.equ mus_tcg_grchallengecup_pri, 0
	.equ mus_tcg_grchallengecup_rev, reverb_set+50
	.equ mus_tcg_grchallengecup_mvl, 80
	.equ mus_tcg_grchallengecup_key, 0
	.equ mus_tcg_grchallengecup_tbs, 1

	.section .rodata
	.global mus_tcg_grchallengecup
	.align 2

mus_tcg_grchallengecup_1:
	.byte KEYSH, mus_tcg_grchallengecup_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
mus_tcg_grchallengecup_1_mainloop1:
    .byte N05, Gn4
    .byte N05, Gs4
    .byte N05, An4
    .byte N05, As4
    .byte N40, Cs5
    .byte TIE, Cs5
    .byte W01
    .byte N08, Cs5
    .byte N06, Cs5
    .byte N04, Cs5
    .byte N06, Cs5
    .byte N03, Cs5
    .byte N16, Dn5
    .byte N06, Dn5
    .byte N16, Dn5
    .byte N06, Dn5
    .byte N16, As4
    .byte N06, As4
    .byte N40, Cs5
    .byte TIE, Cs5
    .byte W01
    .byte N08, Cs5
    .byte N06, Cs5
    .byte N04, Cs5
    .byte N06, Cs5
    .byte N03, Cs5
    .byte N16, Bn4
    .byte N06, Bn4
    .byte N16, Gn4
    .byte N06, Gn4
    .byte N16, Bn4
    .byte N06, Bn4
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W01
    .byte N08, Cn5
    .byte N06, Cn5
    .byte N06, Cn5
    .byte N06, Cn5
    .byte N06, Cn5
    .byte N06, Cn5
    .byte N06, Cn5
    .byte N16, Dn5
    .byte N06, Dn5
    .byte N16, Bn4
    .byte N06, Bn4
    .byte N16, Dn5
    .byte N06, Dn5
    .byte VOL, 8
    .byte N92, Cs5
    .byte TIE, Cs5
    .byte W01
    .byte VOL, 72
    .byte N06, Cs5
    .byte N32, Cs5
    .byte N06, An2
    .byte N11, An2
    .byte N06, An2
    .byte N04, An2
    .byte N06, An2
    .byte N03, An2
    .byte N16, Bn3
    .byte N06, An2
    .byte N04, An2
    .byte N06, An2
    .byte N03, An2
    .byte N06, An2
    .byte N11, An2
    .byte N06, An2
    .byte N04, An2
    .byte N06, An2
    .byte N03, An2
    .byte N16, Bn3
    .byte N06, An2
    .byte N04, An2
    .byte N06, An2
    .byte N03, An2
mus_tcg_grchallengecup_1_mainloop2:
    .byte N06, An2
    .byte N11, An2
    .byte N06, An2
    .byte N04, An2
    .byte N06, An2
    .byte N03, An2
    .byte N16, Bn3
    .byte N06, An2
    .byte N04, An2
    .byte N06, An2
    .byte N03, An2
    .byte N06, An2
    .byte N11, An2
    .byte N06, An2
    .byte N04, An2
    .byte N06, An2
    .byte N03, An2
    .byte N16, Bn3
    .byte N06, An2
    .byte N04, An2
    .byte N06, An2
    .byte N03, An2
    .byte N06, An2
    .byte N11, An2
    .byte N06, An2
    .byte N04, An2
    .byte N06, An2
    .byte N03, An2
    .byte N16, Bn3
    .byte N06, An2
    .byte N04, An2
    .byte N06, An2
    .byte N03, An2
    .byte N06, An2
    .byte N11, An2
    .byte N06, An2
    .byte N04, An2
    .byte N06, An2
    .byte N03, An2
    .byte N16, Bn3
    .byte N06, An2
    .byte N04, An2
    .byte N06, An2
    .byte N03, An2
    .byte N06, An2
    .byte N11, An2
    .byte N06, An2
    .byte N04, An2
    .byte N06, An2
    .byte N03, An2
    .byte N16, Bn3
    .byte N06, An2
    .byte N04, An2
    .byte N06, An2
    .byte N03, An2
    .byte N06, An2
    .byte N11, An2
    .byte N06, An2
    .byte N04, An2
    .byte N06, An2
    .byte N03, An2
    .byte N24, Bn3
    .byte TIE, Bn3
    .byte W01
    .byte VOL, 64
    .byte N06, An3
    .byte W03
    .byte N32, An4
    .byte N16, En3
    .byte W16
    .byte W16
    .byte N16, En4
    .byte N16, En3
    .byte N16, Gn4
    .byte N32, Fs4
    .byte N16, En3
    .byte N09, Fs4
    .byte W08
    .byte N32, Fs4
    .byte N16, En3
    .byte N06, Fs4
    .byte W04
    .byte N06, Fs4
    .byte W03
    .byte N32, Fn4
    .byte N16, En3
    .byte N09, Fn4
    .byte W08
    .byte N16, Dn4
    .byte N09, Cn4
    .byte W08
    .byte N16, En3
    .byte N09, Dn4
    .byte W08
    .byte N32, En4
    .byte N16, En3
    .byte W16
    .byte W09
    .byte N05, Gn3
    .byte N04, Gn3
    .byte VOL, 64
    .byte W16
    .byte N16, An3
    .byte W09
    .byte N08, An3
    .byte N32, An4
    .byte N16, En3
    .byte W16
    .byte W16
    .byte N16, En4
    .byte N16, En3
    .byte N16, Gn4
    .byte N32, Fs4
    .byte N16, En3
    .byte N09, Fs4
    .byte W08
    .byte N32, Fs4
    .byte N16, En3
    .byte N06, Fs4
    .byte W04
    .byte N06, Fs4
    .byte W03
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W01
    .byte W08
    .byte N16, En3
    .byte W09
    .byte W08
    .byte N16, Bn4
    .byte W06
    .byte N11, Bn4
    .byte N16, En3
    .byte W16
    .byte N32, Cn5
    .byte N16, En3
    .byte N09, Gn4
    .byte N08, Fn4
    .byte N32, Gn4
    .byte N16, En3
    .byte N09, An4
    .byte N08, As4
    .byte N32, Cn5
    .byte N16, En3
    .byte N09, Cn5
    .byte W08
    .byte N16, Bn4
    .byte N09, Bn4
    .byte W08
    .byte N16, En3
    .byte N09, Dn5
    .byte W08
    .byte N16, Cn5
    .byte W09
    .byte N06, Gn4
    .byte W03
    .byte N40, Gn4
    .byte TIE, Gn4
    .byte W01
    .byte N05, Gn3
    .byte N04, Gn3
    .byte VOL, 64
    .byte W09
    .byte W08
    .byte N16, En3
    .byte N09, Fn4
    .byte N08, Gn4
    .byte N32, An4
    .byte N16, En3
    .byte N09, An4
    .byte W08
    .byte N14, Gs4
    .byte W03
    .byte N09, Gs4
    .byte W08
    .byte N16, En3
    .byte N09, Gs4
    .byte W08
    .byte N32, An4
    .byte N16, En3
    .byte W16
    .byte W09
    .byte N05, Gn3
    .byte N04, Gn3
    .byte VOL, 64
    .byte W16
    .byte N16, En3
    .byte N09, En4
    .byte N08, Gn4
    .byte N32, An4
    .byte N16, En3
    .byte N09, An4
    .byte W08
    .byte N16, Bn4
    .byte N06, An4
    .byte W11
    .byte N16, En3
    .byte N09, Fn4
    .byte W08
    .byte N32, En4
    .byte VOL, 40
    .byte N32, Dn5
    .byte VOL, 48
    .byte N32, Cs5
    .byte N16, En3
    .byte W09
    .byte N06, Gn3
    .byte W03
    .byte N32, An3
    .byte N16, En3
    .byte N09, An4
    .byte N08, Fn4
    .byte N16, Dn4
    .byte W06
    .byte N11, Fn4
    .byte N16, En3
    .byte W16
    .byte N32, Gn4
    .byte N16, En3
    .byte N05, Gn4
    .byte N05, Dn4
    .byte N05, Cn4
    .byte N04, Dn4
    .byte N32, Dn4
    .byte W16
    .byte N09, Gs4
    .byte N08, Bn4
    .byte N32, An4
    .byte N16, Bn3
    .byte N06, En3
    .byte N04, En3
    .byte N06, En3
    .byte N03, En3
    .byte N06, En3
    .byte N11, En3
    .byte N06, En3
    .byte N04, En3
    .byte N06, En3
    .byte N03, En3
    .byte N16, Bn3
    .byte N06, En3
    .byte N04, En3
    .byte N06, En3
    .byte N03, En3
    .byte GOTO
    .word mus_tcg_grchallengecup_1_mainloop2

mus_tcg_grchallengecup_2:
	.byte KEYSH, mus_tcg_grchallengecup_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
mus_tcg_grchallengecup_2_mainloop1:
    .byte N05, Cn5
    .byte N05, Cs5
    .byte N05, Dn5
    .byte N05, Ds5
    .byte N40, En5
    .byte TIE, En5
    .byte W01
    .byte N08, En5
    .byte N06, En5
    .byte N04, En5
    .byte N06, Fn5
    .byte N03, En5
    .byte N16, Gn5
    .byte N06, Gn5
    .byte N16, Fn5
    .byte N06, Fn5
    .byte N16, Dn5
    .byte N06, Dn5
    .byte N40, En5
    .byte TIE, En5
    .byte W01
    .byte N08, En5
    .byte N06, En5
    .byte N04, En5
    .byte N06, En5
    .byte N03, En5
    .byte N16, Dn5
    .byte N06, Dn5
    .byte N16, Bn4
    .byte N06, Bn4
    .byte N16, Dn5
    .byte N06, Dn5
    .byte N24, En5
    .byte TIE, En5
    .byte W01
    .byte N08, En5
    .byte N06, An5
    .byte N06, En5
    .byte N06, En5
    .byte N06, An5
    .byte N06, An5
    .byte N06, En5
    .byte N16, Bn5
    .byte N06, Bn5
    .byte N16, Gn5
    .byte N06, Gn5
    .byte N16, Bn5
    .byte N06, Bn5
    .byte VOL, 8
    .byte N92, An5
    .byte TIE, An5
    .byte W01
    .byte VOL, 80
    .byte N06, An5
    .byte N32, An5
    .byte N06, En3
    .byte N11, En3
    .byte N06, En3
    .byte N04, En3
    .byte N06, En3
    .byte N03, En3
    .byte N16, En3
    .byte N06, En3
    .byte N04, En3
    .byte N06, En3
    .byte N03, En3
    .byte N06, En3
    .byte N11, En3
    .byte N06, En3
    .byte N04, En3
    .byte N06, En3
    .byte N03, En3
    .byte N16, En3
    .byte N06, En3
    .byte N04, En3
    .byte N06, En3
    .byte N03, En3
mus_tcg_grchallengecup_2_mainloop2:
    .byte N06, Fn3
    .byte N11, Fn3
    .byte N06, Fn3
    .byte N04, Fn3
    .byte N06, Fn3
    .byte N03, Fn3
    .byte N16, Fn3
    .byte N06, Fn3
    .byte N04, Fn3
    .byte N06, Fn3
    .byte N03, Fn3
    .byte N06, Fn3
    .byte N11, Fn3
    .byte N06, Fn3
    .byte N04, Fn3
    .byte N06, Fn3
    .byte N03, Fn3
    .byte N16, Fn3
    .byte N06, Fn3
    .byte N04, Fn3
    .byte N06, Fn3
    .byte N03, Fn3
    .byte N06, Fs3
    .byte N11, Fs3
    .byte N06, Fs3
    .byte N04, Fs3
    .byte N06, Fs3
    .byte N03, Fs3
    .byte N16, Fs3
    .byte N06, Fs3
    .byte N04, Fs3
    .byte N06, Fs3
    .byte N03, Fs3
    .byte N06, Fs3
    .byte N11, Fs3
    .byte N06, Fs3
    .byte N04, Fs3
    .byte N06, Fs3
    .byte N03, Fs3
    .byte N16, Fs3
    .byte N06, Fs3
    .byte N04, Fs3
    .byte N06, Fs3
    .byte N03, Fs3
    .byte N06, Fn3
    .byte N11, Fn3
    .byte N06, Fn3
    .byte N04, Fn3
    .byte N06, Fn3
    .byte N03, Fn3
    .byte N16, Fn3
    .byte N06, Fn3
    .byte N04, Fn3
    .byte N06, Fn3
    .byte N03, Fn3
    .byte N06, Fn3
    .byte N11, Fn3
    .byte N06, Fn3
    .byte N04, Fn3
    .byte N06, Fn3
    .byte N03, Fn3
    .byte N16, En4
    .byte N09, En4
    .byte N06, En4
    .byte N03, En4
    .byte N72, En5
    .byte TIE, En5
    .byte W01
    .byte N08, En5
    .byte N16, An4
    .byte N16, Bn4
    .byte N16, Cn5
    .byte N32, Dn5
    .byte N16, Dn5
    .byte N09, Cn5
    .byte N08, Dn5
    .byte N32, Cn5
    .byte N16, Cn5
    .byte N09, An4
    .byte N08, Bn4
    .byte N32, Cn5
    .byte N16, Cn5
    .byte N09, Cn5
    .byte N08, Cn5
    .byte N16, Bn4
    .byte N09, An4
    .byte N08, Bn4
    .byte N09, Gn4
    .byte N08, An4
    .byte N09, Bn4
    .byte N08, Gn4
    .byte N80, An4
    .byte N16, An4
    .byte N16, En4
    .byte N09, En4
    .byte N06, En4
    .byte N03, En4
    .byte N72, En5
    .byte TIE, En5
    .byte W01
    .byte N08, En5
    .byte N16, An4
    .byte N16, Bn4
    .byte N16, Cn5
    .byte N32, Dn5
    .byte N16, Dn5
    .byte N09, Cn5
    .byte N08, Dn5
    .byte N32, Cn5
    .byte N16, Cn5
    .byte N09, An4
    .byte N08, Bn4
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W01
    .byte N08, Cn5
    .byte N24, En5
    .byte TIE, En5
    .byte W01
    .byte N08, En5
    .byte N16, Dn5
    .byte N06, Dn5
    .byte N16, Gn5
    .byte N06, Gn5
    .byte N16, Dn5
    .byte N06, Dn5
    .byte N48, Fn5
    .byte N09, En5
    .byte N08, Fn5
    .byte N32, En5
    .byte N16, En5
    .byte N09, Fn5
    .byte N08, Gn5
    .byte N32, An5
    .byte N16, An5
    .byte N09, An5
    .byte N08, An5
    .byte N16, An5
    .byte N09, Gn5
    .byte N08, An5
    .byte N09, Fn5
    .byte N08, Gn5
    .byte N09, An5
    .byte N08, Fn5
    .byte N16, Gn5
    .byte N09, Gn5
    .byte N06, Cn5
    .byte N03, Gn5
    .byte N64, Cn5
    .byte N16, Cn5
    .byte N09, Dn5
    .byte N08, En5
    .byte N32, Fn5
    .byte N16, Fn5
    .byte N09, Fn5
    .byte N08, Fn5
    .byte N16, Fn5
    .byte N09, En5
    .byte N08, Fn5
    .byte N09, Dn5
    .byte N08, En5
    .byte N09, Fn5
    .byte N08, Dn5
    .byte N96, En5
    .byte N16, En5
    .byte N09, An4
    .byte N08, Bn4
    .byte N32, Cn5
    .byte N16, Cn5
    .byte N09, Cn5
    .byte N08, Cn5
    .byte N16, Dn5
    .byte N09, Cn5
    .byte N08, Dn5
    .byte N09, Bn4
    .byte N08, Cn5
    .byte N09, An4
    .byte N08, Bn4
    .byte N16, Gn4
    .byte N16, Gn4
    .byte N64, Gn5
    .byte N16, Fn5
    .byte N09, Fn5
    .byte N06, En5
    .byte N03, Fn5
    .byte N32, En5
    .byte N09, En5
    .byte N08, Fn5
    .byte N06, En5
    .byte N04, Fn5
    .byte N06, Cn5
    .byte N03, En5
    .byte N16, An4
    .byte N06, An4
    .byte N16, Cn5
    .byte N06, Dn5
    .byte N16, Dn5
    .byte N06, Dn5
    .byte N48, Cn5
    .byte N05, Bn4
    .byte N05, Cn5
    .byte N05, Bn4
    .byte N04, An4
    .byte N32, Bn4
    .byte N16, Bn4
    .byte N09, Cn5
    .byte N08, Dn5
    .byte N96, En5
    .byte TIE, En5
    .byte W32
    .byte GOTO
    .word mus_tcg_grchallengecup_2_mainloop2

mus_tcg_grchallengecup_3:
	.byte KEYSH, mus_tcg_grchallengecup_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte VOICE, 9
    .byte VOL, 16
    .byte W17
    .byte N40, An2
    .byte TIE, An2
    .byte W01
    .byte W08
    .byte N06, An2
    .byte W04
    .byte N06, An2
    .byte W03
    .byte N16, As2
    .byte W06
    .byte N16, As2
    .byte W06
    .byte N16, As2
    .byte W06
    .byte N40, An2
    .byte TIE, An2
    .byte W01
    .byte W08
    .byte N06, An2
    .byte W04
    .byte N06, An2
    .byte W03
    .byte N16, Gn2
    .byte W06
    .byte N16, Gn2
    .byte W06
    .byte N16, Gn2
    .byte W06
    .byte N40, Fn2
    .byte TIE, Fn2
    .byte W01
    .byte W08
    .byte N06, Fn2
    .byte W04
    .byte N06, Fn2
    .byte W03
    .byte N16, Gn2
    .byte W06
    .byte N16, Gn2
    .byte W06
    .byte N16, Gn2
    .byte W06
    .byte N96, An2
    .byte W17
    .byte W15
    .byte N16, An2
    .byte N09, An2
    .byte N08, An2
    .byte VOL, 32
    .byte N16, An3
    .byte VOL, 16
    .byte N09, An2
    .byte N08, An2
    .byte N16, An2
    .byte N09, An2
    .byte N08, An2
    .byte VOL, 32
    .byte N16, An3
    .byte VOL, 16
    .byte N09, An2
    .byte N08, An2
mus_tcg_grchallengecup_3_mainloop1:
    .byte N16, An2
    .byte N09, An2
    .byte N08, An2
    .byte VOL, 32
    .byte N16, An3
    .byte VOL, 16
    .byte N09, An2
    .byte N08, An2
    .byte N16, An2
    .byte N09, An2
    .byte N08, An2
    .byte VOL, 32
    .byte N16, An3
    .byte VOL, 16
    .byte N09, An2
    .byte N08, An2
    .byte N16, An2
    .byte N09, An2
    .byte N08, An2
    .byte VOL, 32
    .byte N16, An3
    .byte VOL, 16
    .byte N09, An2
    .byte N08, An2
    .byte N16, An2
    .byte N09, An2
    .byte N08, An2
    .byte VOL, 32
    .byte N16, An3
    .byte VOL, 16
    .byte N09, An2
    .byte N08, An2
    .byte N16, An2
    .byte N09, An2
    .byte N08, An2
    .byte VOL, 32
    .byte N16, An3
    .byte VOL, 16
    .byte N09, An2
    .byte N08, An2
    .byte N16, An2
    .byte N09, An2
    .byte N08, An2
    .byte VOL, 32
    .byte N16, An3
    .byte VOL, 16
    .byte N09, An2
    .byte N08, An2
    .byte N16, An2
    .byte N09, An2
    .byte N08, An2
    .byte VOL, 32
    .byte N16, An3
    .byte VOL, 16
    .byte N09, An2
    .byte N08, An2
    .byte N16, An2
    .byte N09, An2
    .byte N08, An2
    .byte VOL, 32
    .byte N16, An3
    .byte VOL, 16
    .byte N09, An2
    .byte N08, An2
    .byte N16, An2
    .byte N09, An2
    .byte N08, An2
    .byte VOL, 32
    .byte N16, An3
    .byte VOL, 16
    .byte N09, An2
    .byte N08, An2
    .byte N16, An2
    .byte N09, An2
    .byte N08, An2
    .byte VOL, 32
    .byte N16, An3
    .byte VOL, 16
    .byte N09, An2
    .byte N08, An2
    .byte N16, An2
    .byte N09, An2
    .byte N08, An2
    .byte VOL, 32
    .byte N16, An3
    .byte VOL, 16
    .byte N09, An2
    .byte N08, An2
    .byte N16, An2
    .byte N09, An2
    .byte N08, An2
    .byte VOL, 32
    .byte N16, An3
    .byte VOL, 16
    .byte N09, An2
    .byte N08, An2
    .byte N16, An2
    .byte N09, An2
    .byte N08, An2
    .byte VOL, 32
    .byte N16, An3
    .byte VOL, 16
    .byte N09, An2
    .byte N08, An2
    .byte N09, An2
    .byte N05, Cn4
    .byte W04
    .byte N16, Fs2
    .byte N16, Gn2
    .byte N16, Gs2
    .byte N16, An2
    .byte N09, An2
    .byte N08, An2
    .byte VOL, 32
    .byte N16, An3
    .byte VOL, 16
    .byte N09, An2
    .byte N08, An2
    .byte N16, An2
    .byte N09, An2
    .byte N08, An2
    .byte VOL, 32
    .byte N16, An3
    .byte VOL, 16
    .byte N09, An2
    .byte N08, An2
    .byte N16, An2
    .byte N09, An2
    .byte N08, An2
    .byte VOL, 32
    .byte N16, An3
    .byte VOL, 16
    .byte N09, An2
    .byte N08, An2
    .byte N16, An2
    .byte N09, An2
    .byte N08, An2
    .byte VOL, 32
    .byte N16, An3
    .byte VOL, 16
    .byte N09, An2
    .byte N08, An2
    .byte N16, An2
    .byte N09, An2
    .byte N08, An2
    .byte VOL, 32
    .byte N16, An3
    .byte VOL, 16
    .byte N09, An2
    .byte N08, An2
    .byte N16, Bn2
    .byte N09, Bn2
    .byte N08, Bn2
    .byte VOL, 32
    .byte N16, An3
    .byte VOL, 16
    .byte N09, Bn2
    .byte N08, Bn2
    .byte N16, Cn3
    .byte N09, Cn3
    .byte N08, Cn3
    .byte VOL, 32
    .byte N16, An3
    .byte VOL, 16
    .byte N09, Cn3
    .byte N08, Gn2
    .byte N09, Cn2
    .byte N05, En4
    .byte W04
    .byte N09, Cn2
    .byte N08, Cn2
    .byte N16, Dn2
    .byte N16, En2
    .byte N16, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte VOL, 32
    .byte N16, An3
    .byte VOL, 16
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N16, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte VOL, 32
    .byte N16, An3
    .byte VOL, 16
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N16, En2
    .byte N09, En2
    .byte N08, En2
    .byte VOL, 32
    .byte N16, An3
    .byte VOL, 16
    .byte N09, En2
    .byte N08, En2
    .byte N09, En2
    .byte N05, Cn4
    .byte W04
    .byte N09, En2
    .byte N08, En2
    .byte VOL, 32
    .byte N16, An3
    .byte VOL, 16
    .byte N09, En2
    .byte N08, En2
    .byte N16, Dn2
    .byte N09, Dn2
    .byte N08, Dn2
    .byte VOL, 32
    .byte N16, An3
    .byte VOL, 16
    .byte N09, Dn2
    .byte N08, Dn2
    .byte N16, En2
    .byte N09, En2
    .byte N08, En2
    .byte VOL, 32
    .byte N16, An3
    .byte VOL, 16
    .byte N09, En2
    .byte N08, En2
    .byte N16, An2
    .byte N09, An2
    .byte N08, An2
    .byte VOL, 32
    .byte N16, An3
    .byte VOL, 16
    .byte N09, An2
    .byte N08, An2
    .byte N09, Gn2
    .byte N05, Cn4
    .byte W04
    .byte N09, Gn2
    .byte N08, Gn2
    .byte VOL, 32
    .byte N16, An3
    .byte VOL, 16
    .byte N09, Gn2
    .byte N08, Gn2
    .byte N16, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte VOL, 32
    .byte N16, An3
    .byte VOL, 16
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N16, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte VOL, 32
    .byte N16, An3
    .byte VOL, 16
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N16, En2
    .byte N09, En2
    .byte N08, En2
    .byte VOL, 32
    .byte N16, An3
    .byte VOL, 16
    .byte N09, En2
    .byte N08, En2
    .byte N09, Ds2
    .byte N05, Cs4
    .byte W04
    .byte N09, Ds2
    .byte N08, Ds2
    .byte VOL, 32
    .byte N16, An3
    .byte VOL, 16
    .byte N09, Ds2
    .byte N08, Ds2
    .byte N16, Dn2
    .byte N09, Dn2
    .byte N08, Dn2
    .byte VOL, 32
    .byte N16, An3
    .byte VOL, 16
    .byte N09, Dn2
    .byte N08, Dn2
    .byte N16, Dn2
    .byte N09, Dn2
    .byte N08, Dn2
    .byte VOL, 32
    .byte N16, An3
    .byte VOL, 16
    .byte N09, Dn2
    .byte N08, Dn2
    .byte N16, Gn2
    .byte N09, Gn2
    .byte N08, Gn2
    .byte VOL, 32
    .byte N16, An3
    .byte VOL, 16
    .byte N09, Dn3
    .byte N08, Dn3
    .byte N16, Gn3
    .byte N16, Gn2
    .byte N16, Gs2
    .byte N16, Gs3
    .byte N16, An2
    .byte N09, An2
    .byte N08, An2
    .byte VOL, 32
    .byte N16, An3
    .byte VOL, 16
    .byte N09, An2
    .byte N08, An2
    .byte N16, An2
    .byte N09, An2
    .byte N08, An2
    .byte VOL, 32
    .byte N16, An3
    .byte VOL, 16
    .byte N09, An2
    .byte N08, An2
    .byte GOTO
    .word mus_tcg_grchallengecup_3_mainloop1

mus_tcg_grchallengecup_4:
	.byte KEYSH, mus_tcg_grchallengecup_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
    .byte W17
    .byte N17, Dn2
    .byte W17
    .byte W14
    .byte N06, Dn2
    .byte N06, Dn2
    .byte N06, Dn2
    .byte N17, Dn2
    .byte W05
    .byte N17, Dn2
    .byte W05
    .byte N17, Dn2
    .byte W05
    .byte N17, Dn2
    .byte W17
    .byte W14
    .byte N06, Dn2
    .byte N06, Dn2
    .byte N06, Dn2
    .byte N17, Dn2
    .byte W05
    .byte N17, Dn2
    .byte W05
    .byte N17, Dn2
    .byte W05
    .byte N17, Dn2
    .byte W17
    .byte W14
    .byte N06, Dn2
    .byte N06, Dn2
    .byte N06, Dn2
    .byte N17, Dn2
    .byte W05
    .byte N17, Dn2
    .byte W05
    .byte N17, Dn2
    .byte W05
    .byte N84, Bn2
    .byte TIE, Bn2
    .byte W01
    .byte W11
    .byte N09, Dn2
    .byte N16, Cn2
    .byte N08, Dn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Gn2
mus_tcg_grchallengecup_4_mainloop1:
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Cn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Gn2
    .byte N08, Dn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte N09, Cn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N05, Dn2
    .byte N04, Dn2
    .byte N09, Dn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N05, Dn2
    .byte N04, Dn2
    .byte N09, Dn2
    .byte N08, Dn2
    .byte N09, Dn2
    .byte N08, Gn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Cn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Gn2
    .byte N08, Dn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Cn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Dn2
    .byte N08, Cn2
    .byte N09, Gn2
    .byte N08, Dn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Cn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Gn2
    .byte N08, Dn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Cn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N05, Dn2
    .byte N04, Dn2
    .byte N09, Dn2
    .byte N08, Dn2
    .byte N09, Dn2
    .byte N08, Dn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Cn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Gn2
    .byte N08, Dn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Cn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Gn2
    .byte N08, Dn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Cn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Gn2
    .byte N08, Dn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N05, Dn2
    .byte N04, Dn2
    .byte N09, Dn2
    .byte N08, Dn2
    .byte N09, Dn2
    .byte N08, Dn2
    .byte N09, Dn2
    .byte N08, Dn2
    .byte N09, Dn2
    .byte N08, Dn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte GOTO
    .word mus_tcg_grchallengecup_4_mainloop1

@******************************************************@
	.align 2

mus_tcg_grchallengecup:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_grchallengecup_pri	@ Priority
	.byte mus_tcg_grchallengecup_rev	@ Reverb

	.word mus_tcg_grchallengecup_grp

	.word mus_tcg_grchallengecup_1
	.word mus_tcg_grchallengecup_2
	.word mus_tcg_grchallengecup_3
	.word mus_tcg_grchallengecup_4

	.end
