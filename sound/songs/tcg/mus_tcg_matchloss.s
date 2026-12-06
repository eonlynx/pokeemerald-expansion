	.include "MPlayDef.s"

	.equ mus_tcg_matchloss_grp, voicegroup_tcg_gbc
	.equ mus_tcg_matchloss_pri, 0
	.equ mus_tcg_matchloss_rev, reverb_set+50
	.equ mus_tcg_matchloss_mvl, 80
	.equ mus_tcg_matchloss_key, 0
	.equ mus_tcg_matchloss_tbs, 1

	.section .rodata
	.global mus_tcg_matchloss
	.align 2

mus_tcg_matchloss_1:
	.byte KEYSH, mus_tcg_matchloss_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
    .byte VOICE, 2
    .byte VOL, 72
    .byte W90
    .byte W66
    .byte W09
    .byte W60
    .byte W03
    .byte N96, Gn4
    .byte TIE, Gn4
    .byte W21
    .byte VOL, 24
    .byte N24, Gn4
    .byte TIE, Gn4
    .byte W03
    .byte FINE

mus_tcg_matchloss_2:
	.byte KEYSH, mus_tcg_matchloss_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
    .byte VOICE, 6
    .byte VOL, 88
    .byte N04, En5
    .byte N23, Fn5
    .byte N10, Cn5
    .byte VOL, 24
    .byte N20, Cn5
    .byte VOL, 80
    .byte N10, As4
    .byte VOL, 24
    .byte N20, As4
    .byte VOL, 80
    .byte N04, Dn5
    .byte N20, Ds5
    .byte N07, As4
    .byte VOL, 24
    .byte N17, As4
    .byte VOL, 80
    .byte N07, Gs4
    .byte VOL, 24
    .byte N17, Gs4
    .byte VOL, 80
    .byte N04, Cn5
    .byte N22, Cs5
    .byte N12, Gs4
    .byte VOL, 24
    .byte N24, Gs4
    .byte VOL, 80
    .byte N12, Fs4
    .byte VOL, 24
    .byte N28, Fs4
    .byte VOL, 80
    .byte N06, Bn4
    .byte N96, Cn5
    .byte TIE, Cn5
    .byte W17
    .byte VOL, 24
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W03
    .byte FINE

mus_tcg_matchloss_3:
	.byte KEYSH, mus_tcg_matchloss_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte VOICE, 9
    .byte VOL, 16
    .byte N24, As2
    .byte TIE, As2
    .byte W01
    .byte N24, Fn3
    .byte TIE, Fn3
    .byte W01
    .byte N24, As3
    .byte TIE, As3
    .byte W01
    .byte N28, Gs2
    .byte N24, Ds3
    .byte N24, Gs3
    .byte N24, Fs2
    .byte TIE, Fs2
    .byte W01
    .byte N36, Cs3
    .byte N28, Fs3
    .byte N96, Fn2
    .byte TIE, Fn2
    .byte W21
    .byte FINE

mus_tcg_matchloss_4:
	.byte KEYSH, mus_tcg_matchloss_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
    .byte FINE

@******************************************************@
	.align 2

mus_tcg_matchloss:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_matchloss_pri	@ Priority
	.byte mus_tcg_matchloss_rev	@ Reverb

	.word mus_tcg_matchloss_grp

	.word mus_tcg_matchloss_1
	.word mus_tcg_matchloss_2
	.word mus_tcg_matchloss_3
	.word mus_tcg_matchloss_4

	.end
