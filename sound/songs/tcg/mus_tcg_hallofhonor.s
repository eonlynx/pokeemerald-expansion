	.include "MPlayDef.s"

	.equ mus_tcg_hallofhonor_grp, voicegroup_tcg_gbc
	.equ mus_tcg_hallofhonor_pri, 0
	.equ mus_tcg_hallofhonor_rev, reverb_set+50
	.equ mus_tcg_hallofhonor_mvl, 80
	.equ mus_tcg_hallofhonor_key, 0
	.equ mus_tcg_hallofhonor_tbs, 1

	.section .rodata
	.global mus_tcg_hallofhonor
	.align 2

mus_tcg_hallofhonor_1:
	.byte KEYSH, mus_tcg_hallofhonor_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
    .byte VOICE, 2
    .byte W21
    .byte W05
    .byte VOL, 8
    .byte N14, Cn5
    .byte W14
    .byte N14, Fn5
    .byte W14
    .byte N14, Gn5
    .byte W14
    .byte N14, Fn5
    .byte W14
    .byte N14, Cn6
    .byte W14
    .byte N14, Fn5
    .byte W04
mus_tcg_hallofhonor_1_mainloop1:
    .byte VOICE, 1
    .byte VOL, 48
    .byte N42, Fn2
    .byte VOL, 104
    .byte N96, Fn2
    .byte TIE, Fn2
    .byte W78
    .byte W01
    .byte VOL, 48
    .byte N42, En2
    .byte VOL, 104
    .byte N96, En2
    .byte TIE, En2
    .byte W78
    .byte W01
    .byte VOL, 48
    .byte N42, Dn2
    .byte VOL, 104
    .byte N96, Dn2
    .byte TIE, Dn2
    .byte W78
    .byte W01
    .byte VOL, 48
    .byte N42, En2
    .byte VOL, 104
    .byte N96, En2
    .byte TIE, En2
    .byte W78
    .byte W01
    .byte VOL, 48
    .byte N42, Fn2
    .byte VOL, 104
    .byte N96, Fn2
    .byte TIE, Fn2
    .byte W78
    .byte W01
    .byte VOL, 48
    .byte N42, En2
    .byte VOL, 104
    .byte N96, En2
    .byte TIE, En2
    .byte W78
    .byte W01
    .byte VOL, 48
    .byte N42, Dn2
    .byte VOL, 104
    .byte N96, Dn2
    .byte TIE, Dn2
    .byte W78
    .byte W01
    .byte VOL, 48
    .byte N42, En2
    .byte VOL, 104
    .byte N96, En2
    .byte TIE, En2
    .byte W78
    .byte W01
    .byte VOL, 48
    .byte N42, Fn2
    .byte VOL, 104
    .byte N96, Fn2
    .byte TIE, Fn2
    .byte W78
    .byte W01
    .byte VOL, 48
    .byte N42, En2
    .byte VOL, 104
    .byte N96, En2
    .byte TIE, En2
    .byte W78
    .byte W01
    .byte VOL, 48
    .byte N42, Dn2
    .byte VOL, 104
    .byte N96, Dn2
    .byte TIE, Dn2
    .byte W78
    .byte W01
    .byte VOL, 48
    .byte N42, En2
    .byte VOL, 104
    .byte N96, En2
    .byte TIE, En2
    .byte W78
    .byte W01
    .byte VOL, 48
    .byte N42, Fn2
    .byte VOL, 104
    .byte N96, Fn2
    .byte TIE, Fn2
    .byte W78
    .byte W01
    .byte VOL, 48
    .byte N42, En2
    .byte VOL, 104
    .byte N96, En2
    .byte TIE, En2
    .byte W78
    .byte W01
    .byte VOL, 48
    .byte N42, Dn2
    .byte VOL, 104
    .byte N96, Dn2
    .byte TIE, Dn2
    .byte W78
    .byte W01
    .byte VOL, 48
    .byte N42, Gn2
    .byte VOL, 104
    .byte N96, Gn2
    .byte TIE, Gn2
    .byte W78
    .byte W01
    .byte GOTO
    .word mus_tcg_hallofhonor_1_mainloop1

mus_tcg_hallofhonor_2:
	.byte KEYSH, mus_tcg_hallofhonor_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
    .byte VOICE, 6
    .byte VOL, 48
    .byte N14, Cn5
    .byte VOL, 16
    .byte N14, Cn5
    .byte VOL, 48
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 48
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 48
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 48
    .byte N14, Cn6
    .byte VOL, 16
    .byte N14, Cn6
    .byte VOL, 48
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 48
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 48
    .byte N14, Cn5
    .byte VOL, 16
    .byte N14, Cn5
    .byte VOL, 48
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 48
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 48
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 48
    .byte N14, Cn6
    .byte VOL, 16
    .byte N14, Cn6
    .byte VOL, 48
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 48
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 48
    .byte N14, Cn5
    .byte VOL, 16
    .byte N14, Cn5
    .byte VOL, 48
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 48
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 48
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 48
    .byte N14, Cn6
    .byte VOL, 16
    .byte N14, Cn6
    .byte VOL, 48
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 48
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 48
    .byte N14, Cn5
    .byte VOL, 16
    .byte N14, Cn5
    .byte VOL, 48
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 48
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 48
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 48
    .byte N14, Cn6
    .byte VOL, 16
    .byte N14, Cn6
    .byte VOL, 48
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 48
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Gn5
mus_tcg_hallofhonor_2_mainloop1:
    .byte VOL, 48
    .byte N14, Cn5
    .byte VOL, 16
    .byte N14, Cn5
    .byte VOL, 48
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 48
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 48
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 48
    .byte N14, Cn6
    .byte VOL, 16
    .byte N14, Cn6
    .byte VOL, 48
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 48
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 48
    .byte N14, Cn5
    .byte VOL, 16
    .byte N14, Cn5
    .byte VOL, 48
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 48
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 48
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 48
    .byte N14, Cn6
    .byte VOL, 16
    .byte N14, Cn6
    .byte VOL, 48
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 48
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 48
    .byte N14, Cn5
    .byte VOL, 16
    .byte N14, Cn5
    .byte VOL, 48
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 48
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 48
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 48
    .byte N14, Cn6
    .byte VOL, 16
    .byte N14, Cn6
    .byte VOL, 48
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 48
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 48
    .byte N14, Cn5
    .byte VOL, 16
    .byte N14, Cn5
    .byte VOL, 48
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 48
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 48
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 48
    .byte N14, Cn6
    .byte VOL, 16
    .byte N14, Cn6
    .byte VOL, 48
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 48
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 48
    .byte N14, Cn5
    .byte VOL, 16
    .byte N14, Cn5
    .byte VOL, 48
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 48
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 48
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 48
    .byte N14, Cn6
    .byte VOL, 16
    .byte N14, Cn6
    .byte VOL, 48
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 48
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 48
    .byte N14, Cn5
    .byte VOL, 16
    .byte N14, Cn5
    .byte VOL, 48
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 48
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 48
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 48
    .byte N14, Cn6
    .byte VOL, 16
    .byte N14, Cn6
    .byte VOL, 48
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 48
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 48
    .byte N14, Cn5
    .byte VOL, 16
    .byte N14, Cn5
    .byte VOL, 48
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 48
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 48
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 48
    .byte N14, Cn6
    .byte VOL, 16
    .byte N14, Cn6
    .byte VOL, 48
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 48
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 48
    .byte N14, Cn5
    .byte VOL, 16
    .byte N14, Cn5
    .byte VOL, 48
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 48
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 48
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 48
    .byte N14, Cn6
    .byte VOL, 16
    .byte N14, Cn6
    .byte VOL, 48
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 48
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Cn5
    .byte VOL, 16
    .byte N14, Cn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn5
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Cn6
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn6
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Cn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn5
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Cn6
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn6
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Cn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn5
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Cn6
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn6
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Cn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn5
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Cn6
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn6
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Cn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn5
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Cn6
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn6
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Cn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn5
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Cn6
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn6
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Cn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn5
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Cn6
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn6
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Cn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn5
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Cn6
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn6
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Cn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn5
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Cn6
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn6
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Cn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn5
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Cn6
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn6
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Cn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn5
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Cn6
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn6
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Cn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn5
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Cn6
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn6
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Cn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn5
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Cn6
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn6
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Cn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn5
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Cn6
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn6
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Cn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn5
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Cn6
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn6
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Cn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn5
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Cn6
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn6
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Cn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn5
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Cn6
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn6
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Cn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn5
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Cn6
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn6
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Cn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn5
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Cn6
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn6
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Cn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn5
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Cn6
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn6
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Cn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn5
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Cn6
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn6
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Cn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn5
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Cn6
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn6
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Cn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn5
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Cn6
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn6
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Cn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn5
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Gn5
    .byte VOL, 40
    .byte N14, Cn6
    .byte VOL, 16
    .byte N14, Fn5
    .byte VOL, 40
    .byte N14, Fn5
    .byte VOL, 16
    .byte N14, Cn6
    .byte VOL, 40
    .byte N14, Gn5
    .byte VOL, 16
    .byte N14, Fn5
    .byte GOTO
    .word mus_tcg_hallofhonor_2_mainloop1

mus_tcg_hallofhonor_3:
	.byte KEYSH, mus_tcg_hallofhonor_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte VOL, 32
    .byte VOICE, 10
    .byte W28
    .byte VOL, 48
    .byte W96
    .byte W09
    .byte W96
    .byte W09
    .byte W96
    .byte W09
    .byte W96
    .byte W09
mus_tcg_hallofhonor_3_mainloop1:
    .byte N14, Cn5
    .byte W14
    .byte N14, Fn5
    .byte W14
    .byte N14, Gn5
    .byte W14
    .byte N14, Fn5
    .byte W14
    .byte N14, Cn6
    .byte W14
    .byte N14, Fn5
    .byte W14
    .byte N14, Gn5
    .byte W14
    .byte N14, Cn5
    .byte W14
    .byte N14, Fn5
    .byte W14
    .byte N14, Gn5
    .byte W14
    .byte N14, Fn5
    .byte W14
    .byte N14, Cn6
    .byte W14
    .byte N14, Fn5
    .byte W14
    .byte N14, Gn5
    .byte W14
    .byte N14, Cn5
    .byte W14
    .byte N14, Fn5
    .byte W14
    .byte N14, Gn5
    .byte W14
    .byte N14, Fn5
    .byte W14
    .byte N14, Cn6
    .byte W14
    .byte N14, Fn5
    .byte W14
    .byte N14, Gn5
    .byte W14
    .byte N14, Cn5
    .byte W14
    .byte N14, Fn5
    .byte W14
    .byte N14, Gn5
    .byte W14
    .byte N14, Fn5
    .byte W14
    .byte N14, Cn6
    .byte W14
    .byte N14, Fn5
    .byte W14
    .byte N14, Gn5
    .byte W14
    .byte N14, Cn5
    .byte W14
    .byte N14, Fn5
    .byte W14
    .byte N14, Gn5
    .byte W14
    .byte N14, Fn5
    .byte W14
    .byte N14, Cn6
    .byte W14
    .byte N14, Fn5
    .byte W14
    .byte N14, Gn5
    .byte W14
    .byte N14, Cn5
    .byte W14
    .byte N14, Fn5
    .byte W14
    .byte N14, Gn5
    .byte W14
    .byte N14, Fn5
    .byte W14
    .byte N14, Cn6
    .byte W14
    .byte N14, Fn5
    .byte W14
    .byte N14, Gn5
    .byte W14
    .byte N14, Cn5
    .byte W14
    .byte N14, Fn5
    .byte W14
    .byte N14, Gn5
    .byte W14
    .byte N14, Fn5
    .byte W14
    .byte N14, Cn6
    .byte W14
    .byte N14, Fn5
    .byte W14
    .byte N14, Gn5
    .byte W14
    .byte N14, Cn5
    .byte W14
    .byte N14, Fn5
    .byte W14
    .byte N14, Gn5
    .byte W14
    .byte N14, Fn5
    .byte W14
    .byte N14, Cn6
    .byte W14
    .byte N14, Fn5
    .byte VOL, 16
    .byte N04, Bn5
    .byte N96, Cn6
    .byte TIE, Cn6
    .byte W84
    .byte N21, Bn5
    .byte N21, An5
    .byte N48, Gn5
    .byte TIE, Gn5
    .byte W01
    .byte N96, Cn5
    .byte TIE, Cn5
    .byte W72
    .byte N04, Bn5
    .byte N96, Cn6
    .byte TIE, Cn6
    .byte W68
    .byte W02
    .byte N21, Bn5
    .byte N21, Cn6
    .byte N21, Dn6
    .byte N04, Fs5
    .byte N96, Gn5
    .byte TIE, Gn5
    .byte W68
    .byte W02
    .byte N21, Gn5
    .byte N21, An5
    .byte N21, Bn5
    .byte N04, Bn5
    .byte N96, Cn6
    .byte TIE, Cn6
    .byte W84
    .byte N21, Bn5
    .byte N21, An5
    .byte N48, Gn5
    .byte TIE, Gn5
    .byte W01
    .byte N04, Bn5
    .byte N96, Cn6
    .byte TIE, Cn6
    .byte W28
    .byte N21, Gn5
    .byte N21, Cn6
    .byte N21, En6
    .byte N04, En6
    .byte N19, Fn6
    .byte N21, En6
    .byte N21, Cn6
    .byte N96, Cn6
    .byte TIE, Cn6
    .byte W56
    .byte W02
    .byte N21, En6
    .byte N04, En6
    .byte N19, Fn6
    .byte N21, En6
    .byte N21, Cn6
    .byte N96, Cn6
    .byte TIE, Cn6
    .byte W72
    .byte N04, Fs6
    .byte N96, Gn6
    .byte TIE, Gn6
    .byte W84
    .byte N21, Fn6
    .byte N21, En6
    .byte N21, Fn6
    .byte N21, En6
    .byte N21, Cn6
    .byte N96, Gn5
    .byte TIE, Gn5
    .byte W56
    .byte W02
    .byte N21, En5
    .byte N21, Fn5
    .byte N21, Cn6
    .byte N96, Cn6
    .byte TIE, Cn6
    .byte W72
    .byte N21, En5
    .byte N21, Fn5
    .byte N21, Cn6
    .byte N96, Cn6
    .byte TIE, Cn6
    .byte W84
    .byte W02
    .byte W28
    .byte VOL, 48
    .byte GOTO
    .word mus_tcg_hallofhonor_3_mainloop1

mus_tcg_hallofhonor_4:
	.byte KEYSH, mus_tcg_hallofhonor_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
    .byte FINE

@******************************************************@
	.align 2

mus_tcg_hallofhonor:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_hallofhonor_pri	@ Priority
	.byte mus_tcg_hallofhonor_rev	@ Reverb

	.word mus_tcg_hallofhonor_grp

	.word mus_tcg_hallofhonor_1
	.word mus_tcg_hallofhonor_2
	.word mus_tcg_hallofhonor_3
	.word mus_tcg_hallofhonor_4

	.end
