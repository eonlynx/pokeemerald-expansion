	.include "MPlayDef.s"

	.equ mus_tcg_cardpop_grp, voicegroup_tcg_gbc
	.equ mus_tcg_cardpop_pri, 0
	.equ mus_tcg_cardpop_rev, reverb_set+50
	.equ mus_tcg_cardpop_mvl, 80
	.equ mus_tcg_cardpop_key, 0
	.equ mus_tcg_cardpop_tbs, 1

	.section .rodata
	.global mus_tcg_cardpop
	.align 2

mus_tcg_cardpop_1:
	.byte KEYSH, mus_tcg_cardpop_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
    .byte VOICE, 2
    .byte VOL, 48
    .byte N12, An3
    .byte N12, An4
    .byte N12, An5
    .byte N12, An4
    .byte N12, An6
    .byte N12, An5
    .byte N12, An4
    .byte N12, An6
    .byte N12, An4
    .byte N12, An3
    .byte N12, An4
    .byte N12, An5
    .byte N12, An6
    .byte N12, An5
    .byte N12, An4
    .byte N12, An6
    .byte N12, An3
    .byte N12, An4
    .byte N12, An5
    .byte N12, An4
    .byte N12, An6
    .byte N12, An5
    .byte N12, An4
    .byte N12, An6
    .byte N12, An4
    .byte N12, An3
    .byte N12, An4
    .byte N12, An5
    .byte N12, An6
    .byte N12, An5
    .byte N12, An4
    .byte N12, An6
    .byte N12, Gn3
    .byte N12, Gn4
    .byte N12, Gn5
    .byte N12, Gn4
    .byte N12, Gn6
    .byte N12, Gn5
    .byte N12, Gn4
    .byte N12, Gn6
    .byte N12, Gn4
    .byte N12, Gn3
    .byte N12, Gn4
    .byte N12, Gn5
    .byte N12, Gn6
    .byte N12, Gn5
    .byte N12, Gn4
    .byte N12, Gn6
    .byte N12, Gn3
    .byte N12, Gn4
    .byte N12, Gn5
    .byte N12, Gn4
    .byte N12, Gn6
    .byte N12, Gn5
    .byte N12, Gn4
    .byte N12, Gn6
    .byte N12, Gn4
    .byte N12, Gn3
    .byte N12, Gn4
    .byte N12, Gn5
    .byte N12, Gn6
    .byte N12, Gn5
    .byte N12, Gn4
    .byte N12, Gn6
    .byte FINE

mus_tcg_cardpop_2:
	.byte KEYSH, mus_tcg_cardpop_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
    .byte VOICE, 6
    .byte VOL, 72
mus_tcg_cardpop_2_mainloop1:
    .byte W68
    .byte W68
    .byte W68
    .byte W68
    .byte W68
    .byte W68
    .byte W68
    .byte W60
    .byte N08, Fs6
    .byte N08, Gn6
    .byte N08, Fs6
    .byte VOL, 24
    .byte N08, Fs6
    .byte VOL, 72
    .byte N08, Dn6
    .byte VOL, 24
    .byte N08, Fs6
    .byte VOL, 72
    .byte N08, An5
    .byte VOL, 24
    .byte N08, Dn6
    .byte VOL, 72
    .byte N08, Gn5
    .byte VOL, 24
    .byte N08, An5
    .byte VOL, 72
    .byte N08, Fs5
    .byte VOL, 24
    .byte N08, Gn5
    .byte VOL, 72
    .byte N08, Dn5
    .byte VOL, 24
    .byte N08, Gn5
    .byte VOL, 72
    .byte N08, An4
    .byte VOL, 24
    .byte N08, Dn5
    .byte VOL, 72
    .byte N08, Gn4
    .byte VOL, 24
    .byte N08, An4
    .byte VOL, 72
    .byte N08, Fs4
    .byte VOL, 24
    .byte N08, Gn4
    .byte W08
    .byte N08, Fs4
    .byte W52
    .byte W68
    .byte W60
    .byte VOL, 72
    .byte N08, En6
    .byte N08, Fn6
    .byte N08, En6
    .byte VOL, 24
    .byte N08, En6
    .byte VOL, 72
    .byte N08, Cn6
    .byte VOL, 24
    .byte N08, En6
    .byte VOL, 72
    .byte N08, Gn5
    .byte VOL, 24
    .byte N08, Cn6
    .byte VOL, 72
    .byte N08, Fn5
    .byte VOL, 24
    .byte N08, Gn5
    .byte VOL, 72
    .byte N08, En5
    .byte VOL, 24
    .byte N08, Fn5
    .byte VOL, 72
    .byte N08, Cn5
    .byte VOL, 24
    .byte N08, En5
    .byte VOL, 72
    .byte N08, Gn4
    .byte VOL, 24
    .byte N08, Cn5
    .byte VOL, 72
    .byte N08, Fn4
    .byte VOL, 24
    .byte N08, Gn4
    .byte VOL, 72
    .byte N08, En4
    .byte VOL, 24
    .byte N08, Fn4
    .byte W08
    .byte N08, En4
    .byte W52
    .byte W68
    .byte VOL, 72
    .byte W60
    .byte N08, Fs6
    .byte N08, Gn6
    .byte N08, Fs6
    .byte VOL, 24
    .byte N08, Fs6
    .byte VOL, 72
    .byte N08, Dn6
    .byte VOL, 24
    .byte N08, Fs6
    .byte VOL, 72
    .byte N08, An5
    .byte VOL, 24
    .byte N08, Dn6
    .byte VOL, 72
    .byte N08, Gn5
    .byte VOL, 24
    .byte N08, An5
    .byte VOL, 72
    .byte N08, Fs5
    .byte VOL, 24
    .byte N08, Gn5
    .byte VOL, 72
    .byte N08, Dn5
    .byte VOL, 24
    .byte N08, Gn5
    .byte VOL, 72
    .byte N08, An4
    .byte VOL, 24
    .byte N08, Dn5
    .byte VOL, 72
    .byte N08, Gn4
    .byte VOL, 24
    .byte N08, An4
    .byte VOL, 72
    .byte N08, Fs4
    .byte VOL, 24
    .byte N08, Gn4
    .byte W08
    .byte N08, Fs4
    .byte W52
    .byte W68
    .byte W60
    .byte VOL, 72
    .byte N08, En6
    .byte N08, Fn6
    .byte N08, En6
    .byte VOL, 24
    .byte N08, En6
    .byte VOL, 72
    .byte N08, Cn6
    .byte VOL, 24
    .byte N08, En6
    .byte VOL, 72
    .byte N08, Gn5
    .byte VOL, 24
    .byte N08, Cn6
    .byte VOL, 72
    .byte N08, Fn5
    .byte VOL, 24
    .byte N08, Gn5
    .byte VOL, 72
    .byte N08, En5
    .byte VOL, 24
    .byte N08, Fn5
    .byte VOL, 72
    .byte N08, Cn5
    .byte VOL, 24
    .byte N08, En5
    .byte VOL, 72
    .byte N08, Gn4
    .byte VOL, 24
    .byte N08, Cn5
    .byte VOL, 72
    .byte N08, Fn4
    .byte VOL, 24
    .byte N08, Gn4
    .byte VOL, 72
    .byte N08, En4
    .byte VOL, 24
    .byte N08, Fn4
    .byte W08
    .byte N08, En4
    .byte W52
    .byte W68
    .byte VOL, 72
    .byte W60
    .byte W12
    .byte GOTO
    .word mus_tcg_cardpop_2_mainloop1

mus_tcg_cardpop_3:
	.byte KEYSH, mus_tcg_cardpop_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte VOICE, 9
    .byte VOL, 16
    .byte N12, Dn2
    .byte W12
    .byte N20, Dn2
    .byte N12, Dn3
    .byte N12, Dn2
    .byte W12
    .byte N12, Fs2
    .byte W12
    .byte N12, Gn2
    .byte W12
    .byte N12, Gs2
    .byte W12
    .byte N12, An2
    .byte N12, Cn2
    .byte N12, Cs2
    .byte N12, Dn2
    .byte W12
    .byte N20, Dn2
    .byte N12, Dn3
    .byte N12, Dn2
    .byte W12
    .byte N12, Fs2
    .byte W12
    .byte N12, Gn2
    .byte W12
    .byte N12, Gs2
    .byte W12
    .byte N12, An2
    .byte N12, Dn2
    .byte N12, Cs2
    .byte N12, Cn2
    .byte W12
    .byte N20, Cn2
    .byte N12, Cn3
    .byte N12, Cn2
    .byte W12
    .byte N12, En2
    .byte W12
    .byte N12, Fn2
    .byte W12
    .byte N12, Fs2
    .byte W12
    .byte N12, Gn2
    .byte N12, Dn2
    .byte N12, Cs2
    .byte N12, Cn2
    .byte W12
    .byte N20, Cn2
    .byte N12, Cn3
    .byte N12, Cn2
    .byte W12
    .byte N12, En2
    .byte W12
    .byte N12, Fn2
    .byte W12
    .byte N12, Fs2
    .byte W12
    .byte N12, Gn2
    .byte N12, Cn2
    .byte N12, Cs2
    .byte FINE

mus_tcg_cardpop_4:
	.byte KEYSH, mus_tcg_cardpop_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
    .byte N12, Cn2
    .byte N12, Fn2
    .byte N20, Gn2
    .byte N12, Dn2
    .byte N12, Fn2
    .byte N12, Gn2
    .byte N12, Dn2
    .byte N12, Cn2
    .byte N12, Dn2
    .byte N20, Gn2
    .byte N12, Dn2
    .byte N12, Fn2
    .byte N12, Gn2
    .byte N12, Dn2
    .byte N12, Cn2
    .byte N12, Fn2
    .byte N20, Gn2
    .byte N12, Dn2
    .byte N12, Fn2
    .byte N12, Gn2
    .byte N12, Dn2
    .byte N12, Cn2
    .byte N12, Dn2
    .byte N20, Gn2
    .byte N12, Dn2
    .byte N12, Fn2
    .byte N12, Gn2
    .byte N12, Dn2
    .byte N12, Cn2
    .byte N12, Fn2
    .byte N20, Gn2
    .byte N12, Dn2
    .byte N12, Fn2
    .byte N12, Gn2
    .byte N12, Dn2
    .byte N12, Cn2
    .byte N12, Dn2
    .byte N20, Gn2
    .byte N12, Dn2
    .byte N12, Fn2
    .byte N12, Gn2
    .byte N12, Dn2
    .byte N12, Cn2
    .byte N12, Fn2
    .byte N20, Gn2
    .byte N12, Dn2
    .byte N12, Fn2
    .byte N12, Gn2
    .byte N12, Dn2
    .byte N12, Cn2
    .byte N12, Dn2
    .byte N20, Gn2
    .byte N12, Dn2
    .byte N12, Fn2
    .byte N12, Gn2
    .byte N12, Dn2
    .byte N12, Cn2
    .byte N12, Fn2
    .byte N20, Gn2
    .byte N12, Dn2
    .byte N12, Fn2
    .byte N12, Gn2
    .byte N12, Dn2
    .byte N12, Cn2
    .byte N12, Dn2
    .byte N20, Gn2
    .byte N12, Dn2
    .byte N12, Fn2
    .byte N12, Gn2
    .byte N12, Dn2
    .byte N12, Cn2
    .byte N12, Fn2
    .byte N20, Gn2
    .byte N12, Dn2
    .byte N12, Fn2
    .byte N12, Gn2
    .byte N12, Dn2
    .byte N12, Cn2
    .byte N12, Dn2
    .byte N20, Gn2
    .byte N12, Dn2
    .byte N12, Fn2
    .byte N12, Gn2
    .byte N12, Dn2
    .byte N12, Cn2
    .byte N12, Fn2
    .byte N20, Gn2
    .byte N12, Dn2
    .byte N12, Fn2
    .byte N12, Gn2
    .byte N12, Dn2
    .byte N12, Cn2
    .byte N12, Dn2
    .byte N20, Gn2
    .byte N12, Dn2
    .byte N12, Fn2
    .byte N12, Gn2
    .byte N12, Dn2
    .byte N12, Cn2
    .byte N12, Fn2
    .byte N20, Gn2
    .byte N12, Dn2
    .byte N12, Fn2
    .byte N12, Gn2
    .byte N12, Dn2
    .byte N12, Cn2
    .byte N12, Dn2
    .byte N20, Gn2
    .byte N12, Dn2
    .byte N12, Fn2
    .byte N12, Gn2
    .byte N12, Dn2
    .byte N12, Cn2
    .byte N12, Fn2
    .byte N20, Gn2
    .byte N12, Dn2
    .byte N12, Fn2
    .byte N12, Gn2
    .byte N12, Dn2
    .byte N12, Cn2
    .byte N12, Dn2
    .byte N20, Gn2
    .byte N12, Dn2
    .byte N12, Fn2
    .byte N12, Gn2
    .byte N12, Dn2
    .byte N12, Cn2
    .byte N12, Fn2
    .byte N20, Gn2
    .byte N12, Dn2
    .byte N12, Fn2
    .byte N12, Gn2
    .byte N12, Dn2
    .byte N12, Cn2
    .byte N12, Dn2
    .byte N20, Gn2
    .byte N12, Dn2
    .byte N12, Fn2
    .byte N12, Gn2
    .byte N12, Dn2
    .byte N12, Cn2
    .byte N12, Fn2
    .byte N20, Gn2
    .byte N12, Dn2
    .byte N12, Fn2
    .byte N12, Gn2
    .byte N12, Dn2
    .byte N12, Cn2
    .byte N12, Dn2
    .byte N20, Gn2
    .byte N12, Dn2
    .byte N12, Fn2
    .byte N12, Gn2
    .byte N12, Dn2
    .byte N12, Cn2
    .byte N12, Fn2
    .byte N20, Gn2
    .byte N12, Dn2
    .byte N12, Fn2
    .byte N12, Gn2
    .byte N12, Dn2
    .byte N12, Cn2
    .byte N12, Dn2
    .byte N12, Gn2
    .byte N08, En2
    .byte N08, En2
    .byte N12, Dn2
    .byte N12, Dn2
    .byte N12, Dn2
    .byte N12, Dn2
    .byte FINE

@******************************************************@
	.align 2

mus_tcg_cardpop:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_cardpop_pri	@ Priority
	.byte mus_tcg_cardpop_rev	@ Reverb

	.word mus_tcg_cardpop_grp

	.word mus_tcg_cardpop_1
	.word mus_tcg_cardpop_2
	.word mus_tcg_cardpop_3
	.word mus_tcg_cardpop_4

	.end
