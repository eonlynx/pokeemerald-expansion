	.include "MPlayDef.s"

	.equ mus_tcg_deckmachine_grp, voicegroup_tcg_gbc
	.equ mus_tcg_deckmachine_pri, 0
	.equ mus_tcg_deckmachine_rev, reverb_set+50
	.equ mus_tcg_deckmachine_mvl, 80
	.equ mus_tcg_deckmachine_key, 0
	.equ mus_tcg_deckmachine_tbs, 1

	.section .rodata
	.global mus_tcg_deckmachine
	.align 2

mus_tcg_deckmachine_1:
	.byte KEYSH, mus_tcg_deckmachine_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
    .byte VOICE, 1
mus_tcg_deckmachine_1_mainloop1:
    .byte W16
    .byte VOL, 88
    .byte W08
    .byte N09, Cn4
    .byte VOL, 16
    .byte N09, Cn4
    .byte W08
    .byte VOL, 88
    .byte N08, Cn4
    .byte VOL, 16
    .byte N09, Cn4
    .byte W08
    .byte VOL, 88
    .byte N09, An3
    .byte VOL, 16
    .byte N09, An3
    .byte W08
    .byte VOL, 88
    .byte N08, Cn4
    .byte VOL, 16
    .byte N09, Cn4
    .byte W16
    .byte W16
    .byte VOL, 88
    .byte W08
    .byte N09, Cn4
    .byte VOL, 16
    .byte N09, Cn4
    .byte W08
    .byte VOL, 88
    .byte N08, Cn4
    .byte VOL, 16
    .byte N09, Cn4
    .byte W08
    .byte VOL, 88
    .byte N09, An3
    .byte VOL, 16
    .byte N09, An3
    .byte W08
    .byte VOL, 88
    .byte N08, Cn4
    .byte VOL, 16
    .byte N09, Cn4
    .byte W16
    .byte W16
    .byte VOL, 88
    .byte W08
    .byte N09, Cn4
    .byte VOL, 16
    .byte N09, Cn4
    .byte W08
    .byte VOL, 88
    .byte N08, Cn4
    .byte VOL, 16
    .byte N09, Cn4
    .byte W08
    .byte VOL, 88
    .byte N09, An3
    .byte VOL, 16
    .byte N09, An3
    .byte W08
    .byte VOL, 88
    .byte N08, Cn4
    .byte VOL, 16
    .byte N09, Cn4
    .byte W16
    .byte W16
    .byte VOL, 88
    .byte W08
    .byte N09, Cn4
    .byte VOL, 16
    .byte N09, Cn4
    .byte W08
    .byte VOL, 88
    .byte N08, Cn4
    .byte VOL, 16
    .byte N09, Cn4
    .byte W08
    .byte VOL, 88
    .byte N09, An3
    .byte VOL, 16
    .byte N09, An3
    .byte W08
    .byte VOL, 88
    .byte N08, Cn4
    .byte VOL, 16
    .byte N09, Cn4
    .byte W16
    .byte W16
    .byte VOL, 88
    .byte W08
    .byte N09, Cn4
    .byte VOL, 16
    .byte N09, Cn4
    .byte W08
    .byte VOL, 88
    .byte N08, Cn4
    .byte VOL, 16
    .byte N09, Cn4
    .byte W08
    .byte VOL, 88
    .byte N09, An3
    .byte VOL, 16
    .byte N09, An3
    .byte W08
    .byte VOL, 88
    .byte N08, Cn4
    .byte VOL, 16
    .byte N09, Cn4
    .byte W16
    .byte W16
    .byte VOL, 88
    .byte W08
    .byte N09, Cn4
    .byte VOL, 16
    .byte N09, Cn4
    .byte W08
    .byte VOL, 88
    .byte N08, Cn4
    .byte VOL, 16
    .byte N09, Cn4
    .byte W08
    .byte VOL, 88
    .byte N09, An3
    .byte VOL, 16
    .byte N09, An3
    .byte W08
    .byte VOL, 88
    .byte N08, Cn4
    .byte VOL, 16
    .byte N09, Cn4
    .byte W16
    .byte W16
    .byte VOL, 88
    .byte W08
    .byte N09, Cn4
    .byte VOL, 16
    .byte N09, Cn4
    .byte W08
    .byte VOL, 88
    .byte N08, Cn4
    .byte VOL, 16
    .byte N09, Cn4
    .byte W08
    .byte VOL, 88
    .byte N09, An3
    .byte VOL, 16
    .byte N09, An3
    .byte W08
    .byte VOL, 88
    .byte N08, Cn4
    .byte VOL, 16
    .byte N09, Cn4
    .byte W16
    .byte W16
    .byte VOL, 88
    .byte W08
    .byte N09, Cn4
    .byte VOL, 16
    .byte N09, Cn4
    .byte W08
    .byte VOL, 88
    .byte N08, Cn4
    .byte VOL, 16
    .byte N09, Cn4
    .byte W08
    .byte VOL, 88
    .byte N09, An3
    .byte VOL, 16
    .byte N09, An3
    .byte W08
    .byte VOL, 88
    .byte N08, Cn4
    .byte VOL, 16
    .byte N09, Cn4
    .byte W16
    .byte W16
    .byte VOL, 88
    .byte W08
    .byte N09, Cn4
    .byte VOL, 16
    .byte N09, Cn4
    .byte W08
    .byte VOL, 88
    .byte N08, Cn4
    .byte VOL, 16
    .byte N09, Cn4
    .byte W08
    .byte VOL, 88
    .byte N09, An3
    .byte VOL, 16
    .byte N09, An3
    .byte W08
    .byte VOL, 88
    .byte N08, Cn4
    .byte VOL, 16
    .byte N09, Cn4
    .byte W16
    .byte VOL, 88
    .byte N08, En4
    .byte VOL, 16
    .byte N09, En4
    .byte W16
    .byte W96
    .byte W04
    .byte GOTO
    .word mus_tcg_deckmachine_1_mainloop1

mus_tcg_deckmachine_2:
	.byte KEYSH, mus_tcg_deckmachine_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
    .byte VOICE, 7
mus_tcg_deckmachine_2_mainloop1:
    .byte VOL, 72
    .byte N08, Cn6
    .byte VOL, 24
    .byte N09, Cn6
    .byte VOL, 32
    .byte N09, Cn6
    .byte VOL, 72
    .byte N08, Gn6
    .byte VOL, 24
    .byte N09, Gn6
    .byte VOL, 32
    .byte N08, Cn6
    .byte VOL, 72
    .byte N08, En6
    .byte VOL, 24
    .byte N09, En6
    .byte VOL, 32
    .byte N09, En6
    .byte VOL, 72
    .byte N08, Cn6
    .byte VOL, 24
    .byte N09, Cn6
    .byte VOL, 32
    .byte N08, Cn6
    .byte VOL, 72
    .byte N08, Gn6
    .byte VOL, 24
    .byte N09, Gn6
    .byte VOL, 72
    .byte N08, Fn6
    .byte VOL, 32
    .byte N09, Gn6
    .byte VOL, 72
    .byte N08, Cn6
    .byte VOL, 24
    .byte N09, Cn6
    .byte VOL, 32
    .byte N09, Cn6
    .byte VOL, 72
    .byte N08, Gn6
    .byte VOL, 24
    .byte N09, Gn6
    .byte VOL, 32
    .byte N08, Cn6
    .byte VOL, 72
    .byte N08, En6
    .byte VOL, 24
    .byte N09, En6
    .byte VOL, 32
    .byte N09, En6
    .byte VOL, 72
    .byte N08, Cn6
    .byte VOL, 24
    .byte N09, Cn6
    .byte VOL, 32
    .byte N08, Cn6
    .byte VOL, 72
    .byte N08, Gn6
    .byte VOL, 24
    .byte N09, Gn6
    .byte VOL, 72
    .byte N08, Fn6
    .byte VOL, 32
    .byte N09, Gn6
    .byte VOL, 72
    .byte N08, Cn6
    .byte VOL, 24
    .byte N09, Cn6
    .byte VOL, 32
    .byte N09, Cn6
    .byte VOL, 72
    .byte N08, Gn6
    .byte VOL, 24
    .byte N09, Gn6
    .byte VOL, 32
    .byte N08, Cn6
    .byte VOL, 72
    .byte N08, En6
    .byte VOL, 24
    .byte N09, En6
    .byte VOL, 32
    .byte N09, En6
    .byte VOL, 72
    .byte N08, Cn6
    .byte VOL, 24
    .byte N09, Cn6
    .byte VOL, 32
    .byte N08, Cn6
    .byte VOL, 72
    .byte N08, Gn6
    .byte VOL, 24
    .byte N09, Gn6
    .byte VOL, 72
    .byte N08, Fn6
    .byte VOL, 32
    .byte N09, Gn6
    .byte VOL, 72
    .byte N08, Cn6
    .byte VOL, 24
    .byte N09, Cn6
    .byte VOL, 32
    .byte N09, Cn6
    .byte VOL, 72
    .byte N08, Gn6
    .byte VOL, 24
    .byte N09, Gn6
    .byte VOL, 32
    .byte N08, Cn6
    .byte VOL, 72
    .byte N08, En6
    .byte VOL, 24
    .byte N09, En6
    .byte VOL, 32
    .byte N09, En6
    .byte VOL, 72
    .byte N08, Cn6
    .byte VOL, 24
    .byte N09, Cn6
    .byte VOL, 32
    .byte N08, Cn6
    .byte VOL, 72
    .byte N08, Gn6
    .byte VOL, 24
    .byte N09, Gn6
    .byte VOL, 72
    .byte N08, Fn6
    .byte VOL, 32
    .byte N09, Gn6
    .byte VOL, 72
    .byte N08, Cn6
    .byte VOL, 24
    .byte N09, Cn6
    .byte VOL, 32
    .byte N09, Cn6
    .byte VOL, 72
    .byte N08, Gn6
    .byte VOL, 24
    .byte N09, Gn6
    .byte VOL, 32
    .byte N08, Cn6
    .byte VOL, 72
    .byte N08, En6
    .byte VOL, 24
    .byte N09, En6
    .byte VOL, 32
    .byte N09, En6
    .byte VOL, 72
    .byte N08, Cn6
    .byte VOL, 24
    .byte N09, Cn6
    .byte VOL, 32
    .byte N08, Cn6
    .byte VOL, 72
    .byte N08, Gn6
    .byte VOL, 24
    .byte N09, Gn6
    .byte VOL, 72
    .byte N08, Fn6
    .byte VOL, 32
    .byte N09, Gn6
    .byte VOL, 72
    .byte N08, Cn6
    .byte VOL, 24
    .byte N09, Cn6
    .byte VOL, 32
    .byte N09, Cn6
    .byte VOL, 72
    .byte N08, Gn6
    .byte VOL, 24
    .byte N09, Gn6
    .byte VOL, 32
    .byte N08, Cn6
    .byte VOL, 72
    .byte N08, En6
    .byte VOL, 24
    .byte N09, En6
    .byte VOL, 32
    .byte N09, En6
    .byte VOL, 72
    .byte N08, Cn6
    .byte VOL, 24
    .byte N09, Cn6
    .byte VOL, 32
    .byte N08, Cn6
    .byte VOL, 72
    .byte N08, Gn6
    .byte VOL, 24
    .byte N09, Gn6
    .byte VOL, 72
    .byte N08, Fn6
    .byte VOL, 32
    .byte N09, Gn6
    .byte VOL, 72
    .byte N08, Cn6
    .byte VOL, 24
    .byte N09, Cn6
    .byte VOL, 32
    .byte N09, Cn6
    .byte VOL, 72
    .byte N08, Gn6
    .byte VOL, 24
    .byte N09, Gn6
    .byte VOL, 32
    .byte N08, Cn6
    .byte VOL, 72
    .byte N08, En6
    .byte VOL, 24
    .byte N09, En6
    .byte VOL, 32
    .byte N09, En6
    .byte VOL, 72
    .byte N08, Cn6
    .byte VOL, 24
    .byte N09, Cn6
    .byte VOL, 32
    .byte N08, Cn6
    .byte VOL, 72
    .byte N08, Gn6
    .byte VOL, 24
    .byte N09, Gn6
    .byte VOL, 72
    .byte N08, Fn6
    .byte VOL, 32
    .byte N09, Gn6
    .byte VOL, 72
    .byte N08, Cn6
    .byte VOL, 24
    .byte N09, Cn6
    .byte VOL, 32
    .byte N09, Cn6
    .byte VOL, 72
    .byte N08, Gn6
    .byte VOL, 24
    .byte N09, Gn6
    .byte VOL, 32
    .byte N08, Cn6
    .byte VOL, 72
    .byte N08, En6
    .byte VOL, 24
    .byte N09, En6
    .byte VOL, 32
    .byte N09, En6
    .byte VOL, 72
    .byte N08, Cn6
    .byte VOL, 24
    .byte N09, Cn6
    .byte VOL, 32
    .byte N08, Cn6
    .byte VOL, 72
    .byte N08, Gn6
    .byte VOL, 24
    .byte N09, Gn6
    .byte VOL, 72
    .byte N08, Fn6
    .byte VOL, 32
    .byte N09, Gn6
    .byte VOL, 72
    .byte N08, Cn6
    .byte VOL, 24
    .byte N09, Cn6
    .byte VOL, 32
    .byte N09, Cn6
    .byte VOL, 72
    .byte N08, Gn6
    .byte VOL, 24
    .byte N09, Gn6
    .byte VOL, 32
    .byte N08, Cn6
    .byte VOL, 72
    .byte N08, En6
    .byte VOL, 24
    .byte N09, En6
    .byte VOL, 32
    .byte N09, En6
    .byte VOL, 72
    .byte N08, Cn6
    .byte VOL, 24
    .byte N09, Cn6
    .byte VOL, 32
    .byte N08, Cn6
    .byte VOL, 72
    .byte N08, Gn6
    .byte VOL, 24
    .byte N09, Gn6
    .byte VOL, 72
    .byte N08, Fn6
    .byte VOL, 32
    .byte N09, Gn6
    .byte VOL, 72
    .byte N08, Cn6
    .byte VOL, 24
    .byte N09, Cn6
    .byte VOL, 32
    .byte N16, Cn6
    .byte W96
    .byte W04
    .byte GOTO
    .word mus_tcg_deckmachine_2_mainloop1

mus_tcg_deckmachine_3:
	.byte KEYSH, mus_tcg_deckmachine_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte VOL, 16
    .byte VOICE, 9
mus_tcg_deckmachine_3_mainloop1:
    .byte N08, Cn3
    .byte W09
    .byte N08, Gn3
    .byte N09, Gn4
    .byte W08
    .byte N09, Cn3
    .byte N08, En4
    .byte N09, Cn3
    .byte N08, Dn3
    .byte N09, Cn4
    .byte W08
    .byte N09, An3
    .byte N08, Gn4
    .byte N09, An2
    .byte N08, Dn3
    .byte W09
    .byte N08, En3
    .byte W09
    .byte N08, Gn3
    .byte N09, Gn4
    .byte W08
    .byte N09, En3
    .byte N08, En4
    .byte N09, Cn3
    .byte N08, Fn3
    .byte N09, Cn4
    .byte W08
    .byte N09, Fn3
    .byte N08, Gn4
    .byte N09, En3
    .byte N08, Dn3
    .byte W09
    .byte N08, Cn3
    .byte W09
    .byte N08, Gn3
    .byte N09, Gn4
    .byte W08
    .byte N09, Cn3
    .byte N08, En4
    .byte N09, Cn3
    .byte N08, Dn3
    .byte N09, Cn4
    .byte W08
    .byte N09, An3
    .byte N08, Gn4
    .byte N09, An2
    .byte N08, Dn3
    .byte W09
    .byte N08, En3
    .byte W09
    .byte N08, Gn3
    .byte N09, Gn4
    .byte W08
    .byte N09, En3
    .byte N08, En4
    .byte N09, Cn3
    .byte N08, Fn3
    .byte N09, Cn4
    .byte W08
    .byte N09, Fn3
    .byte N08, Gn4
    .byte N09, En3
    .byte N08, Dn3
    .byte W09
    .byte N08, Cn3
    .byte W09
    .byte N08, Gn3
    .byte N09, Gn4
    .byte W08
    .byte N09, Cn3
    .byte N08, En4
    .byte N09, Cn3
    .byte N08, Dn3
    .byte N09, Cn4
    .byte W08
    .byte N09, An3
    .byte N08, Gn4
    .byte N09, An2
    .byte N08, Dn3
    .byte W09
    .byte N08, En3
    .byte W09
    .byte N08, Gn3
    .byte N09, Gn4
    .byte W08
    .byte N09, En3
    .byte N08, En4
    .byte N09, Cn3
    .byte N08, Fn3
    .byte N09, Cn4
    .byte W08
    .byte N09, Fn3
    .byte N08, Gn4
    .byte N09, En3
    .byte N08, Dn3
    .byte W09
    .byte N08, Cn3
    .byte W09
    .byte N08, Gn3
    .byte N09, Gn4
    .byte W08
    .byte N09, Cn3
    .byte N08, En4
    .byte N09, Cn3
    .byte N08, Dn3
    .byte N09, Cn4
    .byte W08
    .byte N09, An3
    .byte N08, Gn4
    .byte N09, An2
    .byte N08, Dn3
    .byte W09
    .byte N08, En3
    .byte W09
    .byte N08, Gn3
    .byte N09, Gn4
    .byte W08
    .byte N09, En3
    .byte N08, En4
    .byte N09, Cn3
    .byte N08, Fn3
    .byte N09, Cn4
    .byte W08
    .byte N09, Fn3
    .byte N08, Gn4
    .byte N09, En3
    .byte N08, Dn3
    .byte W09
    .byte N08, Cn3
    .byte W09
    .byte N08, Gn3
    .byte N09, Gn4
    .byte W08
    .byte N09, Cn3
    .byte N08, En4
    .byte N09, Gn2
    .byte N08, Cn3
    .byte N09, Cn4
    .byte W08
    .byte N09, Fn3
    .byte N08, Gn4
    .byte N09, En3
    .byte N08, Dn3
    .byte W09
    .byte N16, Cn3
    .byte W16
    .byte W40
    .byte W08
    .byte N16, Gn2
    .byte W09
    .byte N08, An2
    .byte W09
    .byte N08, Bn2
    .byte W09
    .byte GOTO
    .word mus_tcg_deckmachine_3_mainloop1

mus_tcg_deckmachine_4:
	.byte KEYSH, mus_tcg_deckmachine_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
mus_tcg_deckmachine_4_mainloop1:
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte N05, En2
    .byte N05, En2
    .byte N08, Dn2
    .byte N09, Dn2
    .byte N08, Dn2
    .byte N09, Dn2
    .byte GOTO
    .word mus_tcg_deckmachine_4_mainloop1

@******************************************************@
	.align 2

mus_tcg_deckmachine:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_deckmachine_pri	@ Priority
	.byte mus_tcg_deckmachine_rev	@ Reverb

	.word mus_tcg_deckmachine_grp

	.word mus_tcg_deckmachine_1
	.word mus_tcg_deckmachine_2
	.word mus_tcg_deckmachine_3
	.word mus_tcg_deckmachine_4

	.end
