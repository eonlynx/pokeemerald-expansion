	.include "MPlayDef.s"

	.equ mus_tcg_sting_grp, voicegroup_tcg_gbc
	.equ mus_tcg_sting_pri, 0
	.equ mus_tcg_sting_rev, reverb_set+50
	.equ mus_tcg_sting_mvl, 80
	.equ mus_tcg_sting_key, 0
	.equ mus_tcg_sting_tbs, 1

	.section .rodata
	.global mus_tcg_sting
	.align 2

mus_tcg_sting_1:
	.byte KEYSH, mus_tcg_sting_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
    .byte VOICE, 2
    .byte VOL, 80
    .byte N20, Cn5
    .byte FINE

mus_tcg_sting_2:
	.byte KEYSH, mus_tcg_sting_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
    .byte VOICE, 6
    .byte VOL, 80
    .byte N20, En4
    .byte FINE

mus_tcg_sting_3:
	.byte KEYSH, mus_tcg_sting_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte VOICE, 9
    .byte VOL, 16
    .byte N20, Cn2
    .byte FINE

mus_tcg_sting_4:
	.byte KEYSH, mus_tcg_sting_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
    .byte N20, Bn2
    .byte FINE

@******************************************************@
	.align 2

mus_tcg_sting:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_sting_pri	@ Priority
	.byte mus_tcg_sting_rev	@ Reverb

	.word mus_tcg_sting_grp

	.word mus_tcg_sting_1
	.word mus_tcg_sting_2
	.word mus_tcg_sting_3
	.word mus_tcg_sting_4

	.end
