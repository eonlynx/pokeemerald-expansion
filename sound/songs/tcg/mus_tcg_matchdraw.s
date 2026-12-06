	.include "MPlayDef.s"

	.equ mus_tcg_matchdraw_grp, voicegroup_tcg_gbc
	.equ mus_tcg_matchdraw_pri, 0
	.equ mus_tcg_matchdraw_rev, reverb_set+50
	.equ mus_tcg_matchdraw_mvl, 80
	.equ mus_tcg_matchdraw_key, 0
	.equ mus_tcg_matchdraw_tbs, 1

	.section .rodata
	.global mus_tcg_matchdraw
	.align 2

mus_tcg_matchdraw_1:
	.byte KEYSH, mus_tcg_matchdraw_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
    .byte VOICE, 1
    .byte VOL, 88
    .byte W48
    .byte W03
    .byte N15, Cn4
    .byte N09, Bn3
    .byte N09, As3
    .byte N09, An3
    .byte N09, Gs3
    .byte N09, Gn3
    .byte N09, Fs3
    .byte N15, Fn3
    .byte N09, Fs3
    .byte VOL, 16
    .byte N09, Fs3
    .byte VOL, 88
    .byte N15, Cs3
    .byte N09, Dn3
    .byte VOL, 16
    .byte N09, Dn3
    .byte VOL, 88
    .byte N09, Gn2
    .byte VOL, 16
    .byte N21, Gn2
    .byte VOL, 88
    .byte N09, En4
    .byte VOL, 16
    .byte N09, En4
    .byte FINE

mus_tcg_matchdraw_2:
	.byte KEYSH, mus_tcg_matchdraw_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
    .byte VOICE, 5
    .byte VOL, 88
    .byte N15, Cn5
    .byte N09, Bn4
    .byte N09, As4
    .byte N09, An4
    .byte N09, Gs4
    .byte N09, Gn4
    .byte N09, Fs4
    .byte N15, Fn4
    .byte N09, En4
    .byte N09, Ds4
    .byte N09, Dn4
    .byte N09, Cs4
    .byte N09, Cn4
    .byte N09, Bn3
    .byte N15, As3
    .byte N09, Bn3
    .byte VOL, 16
    .byte N09, Bn3
    .byte VOL, 88
    .byte N15, Fs3
    .byte N09, Gn3
    .byte VOL, 16
    .byte N09, Gn3
    .byte VOL, 88
    .byte N09, Cn3
    .byte VOL, 16
    .byte N15, Cn3
    .byte VOL, 88
    .byte N06, En4
    .byte N06, Gn4
    .byte N09, Cn5
    .byte VOL, 16
    .byte N09, Cn5
    .byte FINE

mus_tcg_matchdraw_3:
	.byte KEYSH, mus_tcg_matchdraw_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte VOICE, 9
    .byte VOL, 16
    .byte W96
    .byte W06
    .byte N18, Gn2
    .byte N12, Fs2
    .byte W12
    .byte N18, Ds2
    .byte N12, Cs2
    .byte W12
    .byte N12, Cn2
    .byte W24
    .byte N12, Cn3
    .byte FINE

mus_tcg_matchdraw_4:
	.byte KEYSH, mus_tcg_matchdraw_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
    .byte FINE

@******************************************************@
	.align 2

mus_tcg_matchdraw:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_matchdraw_pri	@ Priority
	.byte mus_tcg_matchdraw_rev	@ Reverb

	.word mus_tcg_matchdraw_grp

	.word mus_tcg_matchdraw_1
	.word mus_tcg_matchdraw_2
	.word mus_tcg_matchdraw_3
	.word mus_tcg_matchdraw_4

	.end
