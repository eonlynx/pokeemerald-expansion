	.include "MPlayDef.s"

	.equ mus_tcg_grandmastercupchampion_grp, voicegroup_tcg_gbc
	.equ mus_tcg_grandmastercupchampion_pri, 0
	.equ mus_tcg_grandmastercupchampion_rev, reverb_set+50
	.equ mus_tcg_grandmastercupchampion_mvl, 80
	.equ mus_tcg_grandmastercupchampion_key, 0
	.equ mus_tcg_grandmastercupchampion_tbs, 1

	.section .rodata
	.global mus_tcg_grandmastercupchampion
	.align 2

mus_tcg_grandmastercupchampion_1:
	.byte KEYSH, mus_tcg_grandmastercupchampion_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
    .byte N03, Cn4
    .byte N04, Dn4
    .byte N03, En4
    .byte N04, Fn4
    .byte N03, Gn4
    .byte N04, An4
    .byte N03, Bn4
    .byte N04, Cn5
    .byte N07, Gn4
    .byte N06, Ds5
    .byte N06, As4
    .byte N06, Gn5
    .byte N06, Gn4
    .byte N06, Ds5
    .byte N06, As4
    .byte N06, Gn5
    .byte N07, Gn4
    .byte N06, Ds5
    .byte N06, As4
    .byte N06, Gn5
    .byte N06, Gn4
    .byte N06, Ds5
    .byte N06, As4
    .byte N06, Gn5
    .byte N07, An4
    .byte N06, Fn5
    .byte N06, Cn5
    .byte N06, An5
    .byte N06, An4
    .byte N06, Fn5
    .byte N06, Cn5
    .byte N06, An5
    .byte N07, An4
    .byte N06, Fn5
    .byte N06, Cn5
    .byte N06, An5
    .byte N06, An4
    .byte N06, Fn5
    .byte N06, Cn5
    .byte N06, An5
    .byte N07, Dn5
    .byte N06, Gn5
    .byte N06, Dn5
    .byte N06, Bn5
    .byte N06, Gn4
    .byte N06, Dn5
    .byte N06, Dn4
    .byte N06, Bn4
    .byte N07, Bn3
    .byte N06, Gn4
    .byte N06, Gn3
    .byte N06, Dn4
    .byte N06, Dn3
    .byte N06, Bn3
    .byte N06, Gn3
    .byte N06, Dn4
    .byte N07, Bn3
    .byte N06, Gn4
    .byte N06, Dn4
    .byte N06, Bn4
    .byte N06, Gn4
    .byte N06, Dn5
    .byte N06, Bn4
    .byte N06, Gn5
    .byte N07, Dn5
    .byte N06, Bn5
    .byte N06, Gn5
    .byte N06, Dn6
    .byte N06, Bn5
    .byte N06, Gn5
    .byte N06, Bn5
    .byte N06, Dn6
    .byte N88, Gn6
    .byte N22, Gn6
    .byte FINE

mus_tcg_grandmastercupchampion_2:
	.byte KEYSH, mus_tcg_grandmastercupchampion_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
    .byte N03, Fn4
    .byte N04, Gn4
    .byte N03, An4
    .byte N04, Bn4
    .byte N03, Cn5
    .byte N04, Dn5
    .byte N03, En5
    .byte N04, Fn5
    .byte N32, Gn5
    .byte N12, Gn5
    .byte N23, As5
    .byte N11, As5
    .byte N07, Gn5
    .byte N05, As5
    .byte N32, An5
    .byte N12, An5
    .byte N32, Cn6
    .byte N12, Cn6
    .byte N96, Bn5
    .byte TIE, Bn5
    .byte W96
    .byte W68
    .byte W03
    .byte N22, Bn5
    .byte FINE

mus_tcg_grandmastercupchampion_3:
	.byte KEYSH, mus_tcg_grandmastercupchampion_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte VOICE, 13
    .byte VOL, 16
    .byte W11
    .byte W11
    .byte N88, Ds2
    .byte N88, Dn2
    .byte N28, Gn2
    .byte N30, Dn2
    .byte N28, Gn2
    .byte N30, Dn2
    .byte N28, Gn2
    .byte N30, Dn2
    .byte N28, Gn2
    .byte N30, Dn2
    .byte N88, Gn2
    .byte N22, Gn2
    .byte FINE

mus_tcg_grandmastercupchampion_4:
	.byte KEYSH, mus_tcg_grandmastercupchampion_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
    .byte W11
    .byte W11
    .byte N07, Dn2
    .byte N06, En2
    .byte N06, En2
    .byte N06, En2
    .byte N06, En2
    .byte N06, En2
    .byte N06, En2
    .byte N06, En2
    .byte N07, En2
    .byte N06, En2
    .byte N06, En2
    .byte N06, En2
    .byte N06, En2
    .byte N06, En2
    .byte N06, En2
    .byte N06, En2
    .byte N07, En2
    .byte N06, En2
    .byte N06, En2
    .byte N06, En2
    .byte N06, En2
    .byte N06, En2
    .byte N06, En2
    .byte N06, En2
    .byte N07, En2
    .byte N06, En2
    .byte N06, En2
    .byte N06, En2
    .byte N06, En2
    .byte N06, En2
    .byte N06, En2
    .byte N06, En2
    .byte N28, Dn2
    .byte N30, Dn2
    .byte N28, Dn2
    .byte N30, Dn2
    .byte N28, Dn2
    .byte N30, Dn2
    .byte N28, Dn2
    .byte N30, Dn2
    .byte N90, Bn2
    .byte TIE, Bn2
    .byte W01
    .byte FINE

@******************************************************@
	.align 2

mus_tcg_grandmastercupchampion:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_grandmastercupchampion_pri	@ Priority
	.byte mus_tcg_grandmastercupchampion_rev	@ Reverb

	.word mus_tcg_grandmastercupchampion_grp

	.word mus_tcg_grandmastercupchampion_1
	.word mus_tcg_grandmastercupchampion_2
	.word mus_tcg_grandmastercupchampion_3
	.word mus_tcg_grandmastercupchampion_4

	.end
