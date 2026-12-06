	.include "MPlayDef.s"

	.equ mus_tcg_club2_grp, voicegroup_tcg_gbc
	.equ mus_tcg_club2_pri, 0
	.equ mus_tcg_club2_rev, reverb_set+50
	.equ mus_tcg_club2_mvl, 80
	.equ mus_tcg_club2_key, 0
	.equ mus_tcg_club2_tbs, 1

	.section .rodata
	.global mus_tcg_club2
	.align 2

mus_tcg_club2_1:
	.byte KEYSH, mus_tcg_club2_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
    .byte VOICE, 2
mus_tcg_club2_1_mainloop1:
    .byte VOL, 56
    .byte N30, Cn3
    .byte N30, Gn3
    .byte N30, Gn4
    .byte VOL, 56
    .byte N96, Dn5
    .byte TIE, Dn5
    .byte W36
    .byte VOL, 56
    .byte N30, Cn3
    .byte N30, Gn3
    .byte N30, Cn5
    .byte VOL, 56
    .byte N96, Dn5
    .byte TIE, Dn5
    .byte W36
    .byte VOL, 56
    .byte N30, Cn3
    .byte N30, Gn3
    .byte N30, Gn4
    .byte VOL, 56
    .byte N96, Dn5
    .byte TIE, Dn5
    .byte W36
    .byte VOL, 56
    .byte N30, Cn3
    .byte N30, Gn3
    .byte N30, Cn5
    .byte VOL, 56
    .byte N96, Dn5
    .byte TIE, Dn5
    .byte W36
    .byte VOL, 56
    .byte N30, Cn3
    .byte N30, Gn3
    .byte N30, Gn4
    .byte VOL, 56
    .byte N96, Dn5
    .byte TIE, Dn5
    .byte W36
    .byte VOL, 56
    .byte N30, Cn3
    .byte N30, Gn3
    .byte N30, Cn5
    .byte VOL, 56
    .byte N96, Dn5
    .byte TIE, Dn5
    .byte W36
    .byte VOL, 56
    .byte N30, Cn3
    .byte N30, Gn3
    .byte N30, Gn4
    .byte VOL, 56
    .byte N96, Dn5
    .byte TIE, Dn5
    .byte W36
    .byte VOL, 56
    .byte N30, Cn3
    .byte N30, Gn3
    .byte N30, Cn5
    .byte VOL, 56
    .byte N96, Dn5
    .byte TIE, Dn5
    .byte W36
    .byte VOL, 56
    .byte N30, Cn3
    .byte N30, Gn3
    .byte N30, Gn4
    .byte VOL, 56
    .byte N96, Dn5
    .byte TIE, Dn5
    .byte W36
    .byte VOL, 56
    .byte N30, Cn3
    .byte N30, Gn3
    .byte N30, Cn5
    .byte VOL, 56
    .byte N96, Dn5
    .byte TIE, Dn5
    .byte W36
    .byte VOL, 56
    .byte N30, Cn3
    .byte N30, Gn3
    .byte N30, Gn4
    .byte VOL, 56
    .byte N96, Dn5
    .byte TIE, Dn5
    .byte W36
    .byte VOL, 56
    .byte N30, Cn3
    .byte N30, Gn3
    .byte N30, Cn5
    .byte VOL, 56
    .byte N96, Dn5
    .byte TIE, Dn5
    .byte W36
    .byte VOL, 56
    .byte N30, Cn3
    .byte N30, Gn3
    .byte N30, Gn4
    .byte VOL, 56
    .byte N96, Dn5
    .byte TIE, Dn5
    .byte W36
    .byte VOL, 56
    .byte N30, Cn3
    .byte N30, Gn3
    .byte N30, Cn5
    .byte VOL, 56
    .byte N96, Dn5
    .byte TIE, Dn5
    .byte W36
    .byte VOL, 56
    .byte N30, Cn3
    .byte N30, Gn3
    .byte N30, Gn4
    .byte VOL, 56
    .byte N96, Dn5
    .byte TIE, Dn5
    .byte W36
    .byte VOL, 56
    .byte N30, Cn3
    .byte N30, Gn3
    .byte N30, Cn5
    .byte VOL, 56
    .byte N96, Dn5
    .byte TIE, Dn5
    .byte W36
    .byte VOL, 56
    .byte N30, Bn2
    .byte N30, Gn3
    .byte N30, Gn4
    .byte VOL, 56
    .byte N96, Gn5
    .byte TIE, Gn5
    .byte W36
    .byte VOL, 56
    .byte N30, An2
    .byte N30, An3
    .byte N30, An4
    .byte VOL, 56
    .byte N96, Cn5
    .byte TIE, Cn5
    .byte W36
    .byte VOL, 56
    .byte N30, Dn3
    .byte N30, Fs3
    .byte N30, An3
    .byte N30, Dn4
    .byte N30, Fs4
    .byte N30, An4
    .byte N30, Dn5
    .byte N30, Fs5
    .byte N30, Gn5
    .byte N30, En3
    .byte N30, Gn3
    .byte N30, Cn4
    .byte N30, En4
    .byte N30, Gn4
    .byte N30, Cn5
    .byte N30, En5
    .byte N30, Fs5
    .byte N30, Fs3
    .byte N30, An3
    .byte N30, Dn4
    .byte N30, Fs4
    .byte N30, An4
    .byte N30, Dn5
    .byte N28, En5
    .byte VOL, 56
    .byte N09, An4
    .byte VOL, 56
    .byte N96, Fs5
    .byte TIE, Fs5
    .byte W96
    .byte W08
    .byte GOTO
    .word mus_tcg_club2_1_mainloop1

mus_tcg_club2_2:
	.byte KEYSH, mus_tcg_club2_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
    .byte VOICE, 6
mus_tcg_club2_2_mainloop1:
    .byte VOL, 56
    .byte N30, Gn5
    .byte N30, En5
    .byte N30, Cn5
    .byte VOL, 56
    .byte N96, Fs5
    .byte TIE, Fs5
    .byte W36
    .byte VOL, 56
    .byte N30, Gn5
    .byte N30, An5
    .byte N30, Bn5
    .byte VOL, 56
    .byte N96, Fs5
    .byte TIE, Fs5
    .byte W36
    .byte VOL, 56
    .byte N30, Gn5
    .byte N30, En5
    .byte N30, Cn5
    .byte VOL, 56
    .byte N96, Fs5
    .byte TIE, Fs5
    .byte W36
    .byte VOL, 56
    .byte N30, Gn5
    .byte N30, An5
    .byte N30, Bn5
    .byte VOL, 56
    .byte N96, Fs5
    .byte TIE, Fs5
    .byte W36
    .byte VOL, 56
    .byte N30, Gn5
    .byte N30, En5
    .byte N30, Cn5
    .byte VOL, 56
    .byte N96, Fs5
    .byte TIE, Fs5
    .byte W36
    .byte VOL, 56
    .byte N30, Gn5
    .byte N30, An5
    .byte N30, Bn5
    .byte VOL, 56
    .byte N96, Fs5
    .byte TIE, Fs5
    .byte W36
    .byte VOL, 56
    .byte N30, Gn5
    .byte N30, En5
    .byte N30, Cn5
    .byte VOL, 56
    .byte N96, Fs5
    .byte TIE, Fs5
    .byte W36
    .byte VOL, 56
    .byte N30, Gn5
    .byte N30, An5
    .byte N30, Bn5
    .byte VOL, 56
    .byte N96, Fs5
    .byte TIE, Fs5
    .byte W36
    .byte VOL, 56
    .byte N30, Gn5
    .byte N30, En5
    .byte N30, Cn5
    .byte VOL, 56
    .byte N96, Fs5
    .byte TIE, Fs5
    .byte W36
    .byte VOL, 56
    .byte N30, Gn5
    .byte N30, An5
    .byte N30, Bn5
    .byte VOL, 56
    .byte N96, Fs5
    .byte TIE, Fs5
    .byte W36
    .byte VOL, 56
    .byte N30, Gn5
    .byte N30, En5
    .byte N30, Cn5
    .byte VOL, 56
    .byte N96, Fs5
    .byte TIE, Fs5
    .byte W36
    .byte VOL, 56
    .byte N30, Gn5
    .byte N30, An5
    .byte N30, Bn5
    .byte VOL, 56
    .byte N96, Fs5
    .byte TIE, Fs5
    .byte W36
    .byte VOL, 56
    .byte N30, Gn5
    .byte N30, En5
    .byte N30, Cn5
    .byte VOL, 56
    .byte N96, Fs5
    .byte TIE, Fs5
    .byte W36
    .byte VOL, 56
    .byte N30, Gn5
    .byte N30, An5
    .byte N30, Bn5
    .byte VOL, 56
    .byte N96, Fs5
    .byte TIE, Fs5
    .byte W36
    .byte VOL, 56
    .byte N30, Gn5
    .byte N30, En5
    .byte N30, Cn5
    .byte VOL, 56
    .byte N96, Fs5
    .byte TIE, Fs5
    .byte W36
    .byte VOL, 56
    .byte N30, Gn5
    .byte N30, An5
    .byte N30, Bn5
    .byte VOL, 56
    .byte N96, Fs5
    .byte TIE, Fs5
    .byte W36
    .byte VOL, 56
    .byte N30, Gn5
    .byte N30, Dn5
    .byte N30, Bn4
    .byte VOL, 56
    .byte N96, Bn5
    .byte TIE, Bn5
    .byte W36
    .byte VOL, 56
    .byte N30, Gn5
    .byte N30, Dn5
    .byte N30, Cn5
    .byte VOL, 56
    .byte N96, Bn5
    .byte TIE, Bn5
    .byte W36
    .byte VOL, 56
    .byte N30, Fs4
    .byte N30, Dn3
    .byte N30, Fs3
    .byte N30, An3
    .byte N30, Dn4
    .byte N30, Fs4
    .byte N30, An4
    .byte N30, Dn5
    .byte N30, Cn4
    .byte N30, Cn3
    .byte N30, En3
    .byte N30, Gn3
    .byte N30, Cn4
    .byte N30, En4
    .byte N30, Gn4
    .byte N30, Cn5
    .byte N30, Dn4
    .byte N30, Dn3
    .byte N30, Fs3
    .byte N30, An3
    .byte N30, Dn4
    .byte N30, Fs4
    .byte N30, An4
    .byte N28, An4
    .byte VOL, 56
    .byte W05
    .byte N96, Dn5
    .byte TIE, Dn5
    .byte W96
    .byte W12
    .byte GOTO
    .word mus_tcg_club2_2_mainloop1

mus_tcg_club2_3:
	.byte KEYSH, mus_tcg_club2_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte VOL, 16
mus_tcg_club2_3_mainloop1:
    .byte VOL, 48
    .byte W18
    .byte N30, Gn5
    .byte N30, En5
    .byte N30, Cn5
    .byte N18, Fs5
    .byte W18
    .byte W96
    .byte W06
    .byte N30, Gn5
    .byte N30, An5
    .byte N30, Bn5
    .byte N18, Fs5
    .byte W18
    .byte W90
    .byte VOL, 32
    .byte N12, Cs6
    .byte N96, Dn6
    .byte TIE, Dn6
    .byte W78
    .byte N18, Cn6
    .byte N18, Bn5
    .byte N96, Gn5
    .byte TIE, Gn5
    .byte W60
    .byte W30
    .byte N30, En5
    .byte N30, Bn5
    .byte N30, Cn6
    .byte N30, Bn5
    .byte N96, An5
    .byte TIE, An5
    .byte W96
    .byte W66
    .byte W30
    .byte N54, Gn5
    .byte N12, Cs6
    .byte N96, Dn6
    .byte TIE, Dn6
    .byte W78
    .byte N18, Cn6
    .byte N18, Bn5
    .byte N96, Gn5
    .byte TIE, Gn5
    .byte W60
    .byte W30
    .byte N30, En5
    .byte N30, Bn5
    .byte N30, Cn6
    .byte N30, Bn5
    .byte N96, An5
    .byte TIE, An5
    .byte W96
    .byte W66
    .byte W30
    .byte VOL, 16
    .byte N54, Gn4
    .byte N12, Cs5
    .byte N96, Dn5
    .byte TIE, Dn5
    .byte W30
    .byte N30, En5
    .byte N30, Bn4
    .byte N30, Cn5
    .byte N96, Dn5
    .byte TIE, Dn5
    .byte W60
    .byte W30
    .byte N18, Cn5
    .byte N18, Bn4
    .byte N18, Cn5
    .byte N18, Bn4
    .byte N96, Gn4
    .byte TIE, Gn4
    .byte W84
    .byte W96
    .byte W06
    .byte W54
    .byte N54, En4
    .byte N12, Cs5
    .byte N96, Dn5
    .byte TIE, Dn5
    .byte W30
    .byte N30, En5
    .byte N30, Bn4
    .byte N30, Cn5
    .byte N96, Dn5
    .byte TIE, Dn5
    .byte W60
    .byte W30
    .byte N18, Cn5
    .byte N18, Bn4
    .byte N18, Cn5
    .byte N18, Bn4
    .byte N96, Gn4
    .byte TIE, Gn4
    .byte W96
    .byte W96
    .byte W48
    .byte W30
    .byte N18, An4
    .byte N18, Gn4
    .byte N96, Fs4
    .byte TIE, Fs4
    .byte W84
    .byte W30
    .byte N12, Fs4
    .byte N96, Gn4
    .byte TIE, Gn4
    .byte W78
    .byte W30
    .byte N12, Gs4
    .byte N96, An4
    .byte TIE, An4
    .byte W96
    .byte W06
    .byte W96
    .byte W06
    .byte W96
    .byte W06
    .byte GOTO
    .word mus_tcg_club2_3_mainloop1

mus_tcg_club2_4:
	.byte KEYSH, mus_tcg_club2_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
    .byte FINE

@******************************************************@
	.align 2

mus_tcg_club2:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_club2_pri	@ Priority
	.byte mus_tcg_club2_rev	@ Reverb

	.word mus_tcg_club2_grp

	.word mus_tcg_club2_1
	.word mus_tcg_club2_2
	.word mus_tcg_club2_3
	.word mus_tcg_club2_4

	.end
