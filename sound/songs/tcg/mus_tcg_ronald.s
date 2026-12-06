	.include "MPlayDef.s"

	.equ mus_tcg_ronald_grp, voicegroup_tcg_gbc
	.equ mus_tcg_ronald_pri, 0
	.equ mus_tcg_ronald_rev, reverb_set+50
	.equ mus_tcg_ronald_mvl, 80
	.equ mus_tcg_ronald_key, 0
	.equ mus_tcg_ronald_tbs, 1

	.section .rodata
	.global mus_tcg_ronald
	.align 2

mus_tcg_ronald_1:
	.byte KEYSH, mus_tcg_ronald_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
mus_tcg_ronald_1_mainloop1:
    .byte VOL, 72
    .byte N04, Gn3
    .byte W04
    .byte N04, Gn3
    .byte W05
    .byte N04, As3
    .byte W11
    .byte N07, Dn4
    .byte N04, Gn3
    .byte W05
    .byte N04, As3
    .byte W04
    .byte W14
    .byte N04, Gn3
    .byte N05, Dn3
    .byte N07, As3
    .byte W08
    .byte N04, Dn3
    .byte W04
    .byte N04, Gn3
    .byte W05
    .byte N07, Gn3
    .byte W08
    .byte W14
    .byte N07, As3
    .byte W14
    .byte N04, Gn3
    .byte N05, As3
    .byte N07, Dn4
    .byte W08
    .byte W14
    .byte VOL, 72
    .byte N36, Cn4
    .byte TIE, Cn4
    .byte W03
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte N04, Dn3
    .byte W04
    .byte N04, Gn3
    .byte W05
    .byte N04, As3
    .byte W11
    .byte N07, Dn4
    .byte N04, Gn3
    .byte W05
    .byte N04, As3
    .byte W04
    .byte W14
    .byte N04, Gn3
    .byte N05, As3
    .byte N07, Dn4
    .byte W08
    .byte N04, Dn3
    .byte W04
    .byte N04, Gn3
    .byte W05
    .byte N07, Gn3
    .byte W08
    .byte W14
    .byte N07, Dn4
    .byte W14
    .byte N04, As3
    .byte N05, Dn4
    .byte N07, Fn4
    .byte W08
    .byte W14
    .byte VOL, 72
    .byte N36, En4
    .byte TIE, En4
    .byte W03
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte N04, Gn3
    .byte W04
    .byte N04, Gn3
    .byte W05
    .byte N04, As3
    .byte W11
    .byte N07, Dn4
    .byte N04, Gn3
    .byte W05
    .byte N04, As3
    .byte W04
    .byte W14
    .byte N04, Gn3
    .byte N05, Dn3
    .byte N07, As3
    .byte W08
    .byte N04, Dn3
    .byte W04
    .byte N04, Gn3
    .byte W05
    .byte N07, Gn3
    .byte W08
    .byte W14
    .byte N07, As3
    .byte W14
    .byte N04, Gn3
    .byte N05, As3
    .byte N07, Dn4
    .byte W08
    .byte W14
    .byte VOL, 72
    .byte N36, Cn4
    .byte TIE, Cn4
    .byte W03
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte N04, Dn3
    .byte W04
    .byte N04, Gn3
    .byte W05
    .byte N04, As3
    .byte W11
    .byte N07, Dn4
    .byte N04, Gn3
    .byte W05
    .byte N04, As3
    .byte W04
    .byte W14
    .byte N04, Gn3
    .byte N05, As3
    .byte N07, Dn4
    .byte W08
    .byte N04, Dn3
    .byte W04
    .byte N04, Gn3
    .byte W05
    .byte N07, Gn3
    .byte W08
    .byte W14
    .byte N07, Dn4
    .byte W14
    .byte N04, As3
    .byte N05, Dn4
    .byte N07, Fn4
    .byte W08
    .byte W14
    .byte VOL, 72
    .byte N36, En4
    .byte TIE, En4
    .byte W03
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte W36
    .byte W03
    .byte N24, As3
    .byte TIE, As3
    .byte W02
    .byte W36
    .byte W03
    .byte N24, As3
    .byte TIE, As3
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W02
    .byte W24
    .byte W02
    .byte N24, As3
    .byte TIE, As3
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 64
    .byte N36, Cn4
    .byte TIE, Cn4
    .byte W03
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte W36
    .byte W03
    .byte N24, As3
    .byte TIE, As3
    .byte W02
    .byte W36
    .byte W03
    .byte N24, As3
    .byte TIE, As3
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W02
    .byte W24
    .byte W02
    .byte N24, As3
    .byte TIE, As3
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 64
    .byte N36, En4
    .byte TIE, En4
    .byte W03
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte W36
    .byte W03
    .byte N24, As3
    .byte TIE, As3
    .byte W02
    .byte W36
    .byte W03
    .byte N24, As3
    .byte TIE, As3
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W02
    .byte W24
    .byte W02
    .byte N24, As3
    .byte TIE, As3
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 64
    .byte N36, Cn4
    .byte TIE, Cn4
    .byte W03
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte W36
    .byte W03
    .byte N24, As3
    .byte TIE, As3
    .byte W02
    .byte W36
    .byte W03
    .byte N24, As3
    .byte TIE, As3
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W02
    .byte W24
    .byte W02
    .byte N24, As3
    .byte TIE, As3
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 64
    .byte N36, En4
    .byte TIE, En4
    .byte W03
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte W36
    .byte W03
    .byte N24, As3
    .byte TIE, As3
    .byte W02
    .byte W36
    .byte W03
    .byte N24, As3
    .byte TIE, As3
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W02
    .byte W24
    .byte W02
    .byte N24, As3
    .byte TIE, As3
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 64
    .byte N36, Cn4
    .byte TIE, Cn4
    .byte W03
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte W36
    .byte W03
    .byte N24, As3
    .byte TIE, As3
    .byte W02
    .byte W36
    .byte W03
    .byte N24, As3
    .byte TIE, As3
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W02
    .byte W24
    .byte W02
    .byte N24, As3
    .byte TIE, As3
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 64
    .byte N36, En4
    .byte TIE, En4
    .byte W03
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte W36
    .byte W03
    .byte N24, As3
    .byte TIE, As3
    .byte W02
    .byte W36
    .byte W03
    .byte N24, As3
    .byte TIE, As3
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W02
    .byte W24
    .byte W02
    .byte N24, As3
    .byte TIE, As3
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 64
    .byte N36, Cn4
    .byte TIE, Cn4
    .byte W03
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte W36
    .byte W03
    .byte N24, As3
    .byte TIE, As3
    .byte W02
    .byte W36
    .byte W03
    .byte N24, As3
    .byte TIE, As3
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W02
    .byte W24
    .byte W02
    .byte N24, As3
    .byte TIE, As3
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 64
    .byte N36, En4
    .byte TIE, En4
    .byte W03
    .byte W24
    .byte W02
    .byte VOL, 64
    .byte VOICE, 1
    .byte W36
    .byte W03
    .byte N24, Fn5
    .byte TIE, Fn5
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Dn5
    .byte TIE, Dn5
    .byte W02
    .byte VOL, 72
    .byte N24, As3
    .byte TIE, As3
    .byte W02
    .byte W24
    .byte W02
    .byte VOICE, 1
    .byte VOL, 64
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Dn5
    .byte TIE, Dn5
    .byte W02
    .byte N24, En5
    .byte TIE, En5
    .byte W02
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte W24
    .byte W02
    .byte N24, An4
    .byte TIE, An4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, As4
    .byte TIE, As4
    .byte W02
    .byte W36
    .byte W03
    .byte VOL, 72
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte W36
    .byte W03
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, An4
    .byte TIE, An4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte N36, Gn4
    .byte TIE, Gn4
    .byte W03
    .byte W24
    .byte W02
    .byte VOL, 64
    .byte VOICE, 1
    .byte W36
    .byte W03
    .byte N24, Fn5
    .byte TIE, Fn5
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Dn5
    .byte TIE, Dn5
    .byte W02
    .byte VOL, 72
    .byte N24, As3
    .byte TIE, As3
    .byte W02
    .byte W24
    .byte W02
    .byte VOICE, 1
    .byte VOL, 64
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Dn5
    .byte TIE, Dn5
    .byte W02
    .byte N24, En5
    .byte TIE, En5
    .byte W02
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte W24
    .byte W02
    .byte N24, An4
    .byte TIE, An4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, As4
    .byte TIE, As4
    .byte W02
    .byte W36
    .byte W03
    .byte VOL, 72
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte W36
    .byte W03
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, An4
    .byte TIE, An4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte N36, Gn4
    .byte TIE, Gn4
    .byte W03
    .byte W24
    .byte W02
    .byte VOICE, 1
    .byte VOL, 64
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte N24, Dn5
    .byte TIE, Dn5
    .byte W02
    .byte N24, En5
    .byte TIE, En5
    .byte W02
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte W24
    .byte W02
    .byte N24, An4
    .byte TIE, An4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, As4
    .byte TIE, As4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte N24, Dn5
    .byte TIE, Dn5
    .byte W02
    .byte N24, En5
    .byte TIE, En5
    .byte W02
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte N24, An4
    .byte TIE, An4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, As4
    .byte TIE, As4
    .byte W02
    .byte W36
    .byte W03
    .byte VOL, 72
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte W36
    .byte W03
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, An4
    .byte TIE, An4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte N36, Gn4
    .byte TIE, Gn4
    .byte W03
    .byte W24
    .byte W02
    .byte VOICE, 1
    .byte VOL, 64
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte N24, Dn5
    .byte TIE, Dn5
    .byte W02
    .byte N24, En5
    .byte TIE, En5
    .byte W02
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte W24
    .byte W02
    .byte N24, An4
    .byte TIE, An4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, As4
    .byte TIE, As4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte N24, Dn5
    .byte TIE, Dn5
    .byte W02
    .byte N24, En5
    .byte TIE, En5
    .byte W02
    .byte N24, Cn5
    .byte TIE, Cn5
    .byte W02
    .byte N24, An4
    .byte TIE, An4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, As4
    .byte TIE, As4
    .byte W02
    .byte W24
    .byte W02
    .byte N04, En4
    .byte N11, Fn4
    .byte N04, En4
    .byte W11
    .byte N64, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte VOL, 72
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte N36, En4
    .byte TIE, En4
    .byte W03
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte W36
    .byte W03
    .byte N24, As3
    .byte TIE, As3
    .byte W02
    .byte W36
    .byte W03
    .byte N24, As3
    .byte TIE, As3
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, As3
    .byte TIE, As3
    .byte W02
    .byte W24
    .byte W02
    .byte N24, As3
    .byte TIE, As3
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte N36, Cn4
    .byte TIE, Cn4
    .byte W03
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte W36
    .byte W03
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte W36
    .byte W03
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, An4
    .byte TIE, An4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte N36, Fn4
    .byte TIE, Fn4
    .byte W03
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte W36
    .byte W03
    .byte N24, As3
    .byte TIE, As3
    .byte W02
    .byte W36
    .byte W03
    .byte N24, As3
    .byte TIE, As3
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte N36, Cn4
    .byte TIE, Cn4
    .byte W03
    .byte W24
    .byte W02
    .byte W36
    .byte W03
    .byte VOL, 72
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W02
    .byte W36
    .byte W03
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W02
    .byte W24
    .byte W02
    .byte VOICE, 1
    .byte VOL, 56
    .byte N96, Fs3
    .byte TIE, Fs3
    .byte W21
    .byte W24
    .byte W02
    .byte GOTO
    .word mus_tcg_ronald_1_mainloop1

mus_tcg_ronald_2:
	.byte KEYSH, mus_tcg_ronald_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
mus_tcg_ronald_2_mainloop1:
    .byte VOL, 72
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte W36
    .byte W03
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte N36, En4
    .byte TIE, En4
    .byte W03
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W02
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte W36
    .byte W03
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, An4
    .byte TIE, An4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte N36, Gn4
    .byte TIE, Gn4
    .byte W03
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte W36
    .byte W03
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte N36, En4
    .byte TIE, En4
    .byte W03
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W02
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W02
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte W36
    .byte W03
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W02
    .byte W24
    .byte W02
    .byte N24, An4
    .byte TIE, An4
    .byte W02
    .byte W24
    .byte W02
    .byte VOL, 72
    .byte N36, Gn4
    .byte TIE, Gn4
    .byte W03
    .byte W24
    .byte W02
    .byte VOICE, 5
    .byte VOL, 80
    .byte W36
    .byte W03
    .byte N04, Gs5
    .byte N04, An5
    .byte W08
    .byte W14
    .byte N14, Fn5
    .byte N04, Dn5
    .byte W11
    .byte W14
    .byte N07, En5
    .byte W08
    .byte W24
    .byte W02
    .byte N24, Fn5
    .byte TIE, Fn5
    .byte W02
    .byte N04, Gn5
    .byte W11
    .byte N07, En5
    .byte W08
    .byte W14
    .byte N07, Cn5
    .byte W08
    .byte W14
    .byte N04, Cs5
    .byte N48, Dn5
    .byte TIE, Dn5
    .byte W02
    .byte VOL, 72
    .byte N07, Fn4
    .byte W08
    .byte W36
    .byte W03
    .byte N07, Fn4
    .byte W08
    .byte W52
    .byte N07, Fn4
    .byte W08
    .byte W14
    .byte N07, An4
    .byte W08
    .byte W14
    .byte VOL, 72
    .byte N36, Gn4
    .byte TIE, Gn4
    .byte W03
    .byte W24
    .byte W02
    .byte VOICE, 5
    .byte VOL, 80
    .byte W36
    .byte W03
    .byte N04, Gs5
    .byte N04, An5
    .byte W08
    .byte W14
    .byte N14, Fn5
    .byte N04, Dn5
    .byte W11
    .byte W14
    .byte N07, En5
    .byte W08
    .byte W24
    .byte W02
    .byte N24, Fn5
    .byte TIE, Fn5
    .byte W02
    .byte N04, Gn5
    .byte W11
    .byte N07, En5
    .byte W08
    .byte W14
    .byte N07, Cn5
    .byte W08
    .byte W14
    .byte N04, Cs5
    .byte N48, Dn5
    .byte TIE, Dn5
    .byte W02
    .byte VOL, 72
    .byte N07, Fn4
    .byte W08
    .byte W36
    .byte W03
    .byte N07, Fn4
    .byte W08
    .byte W52
    .byte N07, Fn4
    .byte W08
    .byte W14
    .byte N07, An4
    .byte W08
    .byte W14
    .byte VOL, 72
    .byte N36, Gn4
    .byte TIE, Gn4
    .byte W03
    .byte W24
    .byte W02
    .byte VOICE, 5
    .byte VOL, 80
    .byte N04, Ds5
    .byte N11, En5
    .byte N04, Fn5
    .byte W11
    .byte N04, Gn5
    .byte W11
    .byte N07, En5
    .byte W08
    .byte W14
    .byte N07, Cn5
    .byte W08
    .byte W14
    .byte N07, Dn5
    .byte W08
    .byte W14
    .byte N04, Ds5
    .byte N11, En5
    .byte N04, Fn5
    .byte W11
    .byte N04, Gn5
    .byte W11
    .byte N14, En5
    .byte N07, Cn5
    .byte W08
    .byte W14
    .byte N04, Cs5
    .byte N48, Dn5
    .byte TIE, Dn5
    .byte W02
    .byte VOL, 72
    .byte N07, Fn4
    .byte W08
    .byte W36
    .byte W03
    .byte N07, Fn4
    .byte W08
    .byte W52
    .byte N07, Fn4
    .byte W08
    .byte W14
    .byte N07, An4
    .byte W08
    .byte W14
    .byte VOL, 72
    .byte N36, Gn4
    .byte TIE, Gn4
    .byte W03
    .byte W24
    .byte W02
    .byte VOICE, 5
    .byte VOL, 80
    .byte N04, Ds5
    .byte N11, En5
    .byte N04, Fn5
    .byte W11
    .byte N04, Gn5
    .byte W11
    .byte N07, En5
    .byte W08
    .byte W14
    .byte N07, Cn5
    .byte W08
    .byte W14
    .byte N07, Dn5
    .byte W08
    .byte W14
    .byte N04, Ds5
    .byte N11, En5
    .byte N04, Fn5
    .byte W11
    .byte N04, Gn5
    .byte W11
    .byte N14, En5
    .byte N07, Cn5
    .byte W08
    .byte W14
    .byte N04, Cs5
    .byte N48, Dn5
    .byte TIE, Dn5
    .byte W02
    .byte VOL, 72
    .byte N07, Fn4
    .byte W08
    .byte W36
    .byte W03
    .byte N07, Fn4
    .byte W08
    .byte W52
    .byte N07, Fn4
    .byte W08
    .byte W14
    .byte N07, An4
    .byte W08
    .byte W14
    .byte VOL, 72
    .byte N36, Gn4
    .byte TIE, Gn4
    .byte W03
    .byte W24
    .byte W02
    .byte VOICE, 5
    .byte VOL, 80
    .byte W36
    .byte W03
    .byte N04, Gs5
    .byte N04, An5
    .byte W08
    .byte W14
    .byte N14, Fn5
    .byte N04, Dn5
    .byte W11
    .byte W14
    .byte N07, En5
    .byte W08
    .byte W24
    .byte W02
    .byte N24, Fn5
    .byte TIE, Fn5
    .byte W02
    .byte N04, Gn5
    .byte W11
    .byte N07, En5
    .byte W08
    .byte W14
    .byte N07, Cn5
    .byte W08
    .byte W14
    .byte N04, Cs5
    .byte N04, Dn5
    .byte W08
    .byte VOICE, 6
    .byte VOL, 72
    .byte W07
    .byte N08, Gn4
    .byte N07, Fn5
    .byte N08, Gn4
    .byte N07, En5
    .byte N08, Gn4
    .byte N07, Dn5
    .byte N08, Gn4
    .byte N05, Cn5
    .byte N05, Cs5
    .byte N06, Cn5
    .byte N07, As4
    .byte N08, Cn5
    .byte N07, As4
    .byte N08, Gn4
    .byte N07, Fn4
    .byte N08, Fs4
    .byte N07, Gn4
    .byte N08, Cs4
    .byte N07, Cn4
    .byte N08, As3
    .byte N05, Cn4
    .byte N05, Cs4
    .byte N06, Cn4
    .byte N07, As3
    .byte N08, Cn4
    .byte N07, As3
    .byte N08, Gn3
    .byte N07, Fn3
    .byte N08, Fs3
    .byte N07, Gn3
    .byte N08, As3
    .byte N07, Cn4
    .byte N08, Dn4
    .byte VOICE, 5
    .byte VOL, 80
    .byte W36
    .byte W03
    .byte N04, Gs5
    .byte N04, An5
    .byte W08
    .byte W14
    .byte N14, Fn5
    .byte N04, Dn5
    .byte W11
    .byte W14
    .byte N07, En5
    .byte W08
    .byte W24
    .byte W02
    .byte N24, Fn5
    .byte TIE, Fn5
    .byte W02
    .byte N04, Gn5
    .byte W11
    .byte N07, En5
    .byte W08
    .byte W14
    .byte N07, Cn5
    .byte W08
    .byte W14
    .byte N04, Cs5
    .byte N04, Dn5
    .byte W08
    .byte VOICE, 6
    .byte VOL, 72
    .byte W07
    .byte N08, Gn4
    .byte N07, Fn5
    .byte N08, Gn4
    .byte N07, En5
    .byte N08, Gn4
    .byte N07, Dn5
    .byte N08, Gn4
    .byte N05, Cn5
    .byte N05, Cs5
    .byte N06, Cn5
    .byte N07, As4
    .byte N08, Cn5
    .byte N07, As4
    .byte N08, Gn4
    .byte N07, Fn4
    .byte N08, Fs4
    .byte N07, Gn4
    .byte N08, As4
    .byte N07, Cn5
    .byte N08, As4
    .byte N05, Cs5
    .byte N05, Cn5
    .byte N06, As4
    .byte N07, Gn4
    .byte N08, Fn4
    .byte N07, Gn4
    .byte N08, Cs4
    .byte N07, Cn4
    .byte N08, As3
    .byte N05, Cn4
    .byte N05, Cs4
    .byte N06, Cn4
    .byte N07, As3
    .byte N08, Gn3
    .byte VOICE, 5
    .byte VOL, 80
    .byte N04, Ds5
    .byte N11, En5
    .byte N04, Fn5
    .byte W11
    .byte N04, Gn5
    .byte W11
    .byte N07, En5
    .byte W08
    .byte W14
    .byte N07, Cn5
    .byte W08
    .byte W14
    .byte N07, Dn5
    .byte W08
    .byte W14
    .byte N04, Ds5
    .byte N11, En5
    .byte N04, Fn5
    .byte W11
    .byte N04, Gn5
    .byte W11
    .byte N14, En5
    .byte N07, Cn5
    .byte W08
    .byte W14
    .byte N04, Cs5
    .byte N04, Dn5
    .byte W08
    .byte VOICE, 6
    .byte VOL, 72
    .byte W14
    .byte N07, Fn5
    .byte W08
    .byte N05, En5
    .byte N05, Fn5
    .byte N06, En5
    .byte N07, Dn5
    .byte W08
    .byte N07, En5
    .byte N08, Cn5
    .byte N07, Gn4
    .byte N08, Cn5
    .byte N07, Cs5
    .byte N08, Dn5
    .byte N07, As4
    .byte N08, Gn4
    .byte W07
    .byte N08, Fn4
    .byte N07, Fs4
    .byte N08, Gn4
    .byte N07, As4
    .byte N08, Gn4
    .byte N07, As4
    .byte N08, Cn5
    .byte N07, Cs5
    .byte N08, Dn5
    .byte N07, Fn5
    .byte N08, Dn5
    .byte N07, Fn5
    .byte N08, Gn4
    .byte N07, Gn3
    .byte N08, Dn4
    .byte VOICE, 5
    .byte VOL, 80
    .byte VOICE, 5
    .byte VOL, 80
    .byte N04, Ds5
    .byte N11, En5
    .byte N04, Fn5
    .byte W11
    .byte N04, Gn5
    .byte W11
    .byte N07, En5
    .byte W08
    .byte W14
    .byte N07, Cn5
    .byte W08
    .byte W14
    .byte N07, Dn5
    .byte W08
    .byte W14
    .byte N04, Ds5
    .byte N11, En5
    .byte N04, Fn5
    .byte W11
    .byte N04, Gn5
    .byte W11
    .byte N14, En5
    .byte N07, Cn5
    .byte W08
    .byte W14
    .byte N04, Cs5
    .byte N04, Dn5
    .byte W08
    .byte W14
    .byte N04, Gn4
    .byte N11, Gs4
    .byte N04, Gn4
    .byte W11
    .byte N64, Fn4
    .byte TIE, Fn4
    .byte W01
    .byte VOL, 72
    .byte N07, Cn4
    .byte W08
    .byte W14
    .byte N07, Fn4
    .byte W08
    .byte W14
    .byte N07, An4
    .byte W08
    .byte W14
    .byte VOL, 72
    .byte N36, Gn4
    .byte TIE, Gn4
    .byte W03
    .byte W24
    .byte W02
    .byte VOL, 80
    .byte N04, Fs4
    .byte N11, Gn4
    .byte N04, As4
    .byte W11
    .byte N04, Gn4
    .byte W11
    .byte N14, Dn5
    .byte W14
    .byte N07, As4
    .byte W08
    .byte W14
    .byte N04, As4
    .byte N11, Cn5
    .byte W14
    .byte N04, As4
    .byte W11
    .byte N14, Cn5
    .byte N04, As4
    .byte W11
    .byte N05, Cs5
    .byte N05, Cn5
    .byte N06, As4
    .byte N04, Gn4
    .byte W11
    .byte N04, Bn4
    .byte N11, Cn5
    .byte N04, As4
    .byte W11
    .byte W14
    .byte N04, Gn5
    .byte W11
    .byte N05, Cn5
    .byte N05, Cs5
    .byte N06, Cn5
    .byte N04, As4
    .byte W11
    .byte N14, Cn5
    .byte N04, As4
    .byte W11
    .byte N04, Gn4
    .byte W11
    .byte N04, En5
    .byte N11, Fn5
    .byte W14
    .byte N14, Ds5
    .byte W14
    .byte N07, Dn5
    .byte W08
    .byte W14
    .byte N07, Cn5
    .byte W08
    .byte W14
    .byte N04, Cs5
    .byte W11
    .byte N04, Cs5
    .byte N11, Dn5
    .byte N04, As4
    .byte W11
    .byte N04, Gn4
    .byte W11
    .byte N52, As4
    .byte W64
    .byte W01
    .byte N04, Bn4
    .byte N17, Cn5
    .byte W08
    .byte N04, En5
    .byte N11, Fn5
    .byte W07
    .byte N08, Dn5
    .byte W14
    .byte N07, Cn5
    .byte W08
    .byte N04, Cs5
    .byte N88, Dn5
    .byte TIE, Dn5
    .byte W01
    .byte W24
    .byte W02
    .byte N96, Dn4
    .byte TIE, Dn4
    .byte W21
    .byte W24
    .byte W02
    .byte GOTO
    .word mus_tcg_ronald_2_mainloop1

mus_tcg_ronald_3:
	.byte KEYSH, mus_tcg_ronald_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte VOL, 16
    .byte VOICE, 9
mus_tcg_ronald_3_mainloop1:
    .byte N14, Gn2
    .byte N03, Gn2
    .byte W05
    .byte N06, Gn2
    .byte W03
    .byte N07, As3
    .byte N03, Fn2
    .byte W06
    .byte N07, Fn2
    .byte N04, Fs2
    .byte W05
    .byte N03, Gn2
    .byte W05
    .byte N04, Gn2
    .byte W11
    .byte N08, Fn2
    .byte N07, Gn2
    .byte W08
    .byte N14, Cn3
    .byte W07
    .byte N03, Cn4
    .byte W12
    .byte N03, Cn3
    .byte W06
    .byte N14, En2
    .byte W07
    .byte N08, Fn2
    .byte W07
    .byte N08, Fn2
    .byte N14, Fs2
    .byte N14, Gn2
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn2
    .byte N03, Gn2
    .byte W05
    .byte N06, Gn2
    .byte W03
    .byte N07, As3
    .byte N03, Fn2
    .byte W06
    .byte N07, Fn2
    .byte N04, Fs2
    .byte W05
    .byte N03, Gn2
    .byte W05
    .byte N04, Gn2
    .byte W11
    .byte N08, Fn2
    .byte N07, Gn2
    .byte W08
    .byte N14, Cn3
    .byte W07
    .byte N03, Cn4
    .byte W12
    .byte N03, Cn3
    .byte W06
    .byte N14, En2
    .byte W07
    .byte N08, Fn2
    .byte W07
    .byte N08, Fn2
    .byte N14, Fs2
    .byte N14, Gn2
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn2
    .byte N03, Gn2
    .byte W05
    .byte N06, Gn2
    .byte W03
    .byte N07, As3
    .byte N03, Fn2
    .byte W06
    .byte N07, Fn2
    .byte N04, Fs2
    .byte W05
    .byte N03, Gn2
    .byte W05
    .byte N04, Gn2
    .byte W11
    .byte N08, Fn2
    .byte N07, Gn2
    .byte W08
    .byte N14, Cn3
    .byte W07
    .byte N03, Cn4
    .byte W12
    .byte N03, Cn3
    .byte W06
    .byte N14, En2
    .byte W07
    .byte N08, Fn2
    .byte W07
    .byte N08, Fn2
    .byte N14, Fs2
    .byte N14, Gn2
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn2
    .byte N03, Gn2
    .byte W05
    .byte N06, Gn2
    .byte W03
    .byte N07, As3
    .byte N03, Fn2
    .byte W06
    .byte N07, Fn2
    .byte N04, Fs2
    .byte W05
    .byte N03, Gn2
    .byte W05
    .byte N04, Gn2
    .byte W11
    .byte N08, Fn2
    .byte N07, Gn2
    .byte W08
    .byte N14, Cn3
    .byte W07
    .byte N03, Cn4
    .byte W12
    .byte N03, Cn3
    .byte W06
    .byte N14, En2
    .byte W07
    .byte N08, Fn2
    .byte W07
    .byte N08, Fn2
    .byte N14, Fs2
    .byte N14, Gn2
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn2
    .byte N03, Gn2
    .byte W05
    .byte N06, Gn2
    .byte W03
    .byte N07, Dn4
    .byte N03, Dn3
    .byte W06
    .byte N07, Dn3
    .byte N04, Gn3
    .byte W05
    .byte N03, Gn2
    .byte W05
    .byte N04, Gn2
    .byte W05
    .byte N07, Dn4
    .byte N08, Fn2
    .byte N07, Gn2
    .byte W08
    .byte N14, Cn3
    .byte W07
    .byte N03, Cn4
    .byte W06
    .byte N07, Dn4
    .byte N03, Cn3
    .byte W06
    .byte N14, En2
    .byte N07, As3
    .byte N08, Fn2
    .byte W07
    .byte N08, Fn2
    .byte N14, Fs2
    .byte N14, Gn2
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn2
    .byte N03, Gn2
    .byte W05
    .byte N06, Gn2
    .byte W03
    .byte N07, Dn4
    .byte N03, Dn3
    .byte W06
    .byte N07, Dn3
    .byte N04, Gn3
    .byte W05
    .byte N03, Gn2
    .byte W05
    .byte N04, Gn2
    .byte W05
    .byte N07, Dn4
    .byte N08, Fn2
    .byte N07, Gn2
    .byte W08
    .byte N14, Cn3
    .byte W07
    .byte N03, Cn4
    .byte W06
    .byte N07, Dn4
    .byte N03, Cn3
    .byte W06
    .byte N14, En2
    .byte N07, Fn4
    .byte N08, Fn2
    .byte W07
    .byte N08, Fn2
    .byte N14, Fs2
    .byte N14, Gn2
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn2
    .byte N03, Gn2
    .byte W05
    .byte N06, Gn2
    .byte W03
    .byte N07, Dn4
    .byte N03, Dn3
    .byte W06
    .byte N07, Dn3
    .byte N04, Gn3
    .byte W05
    .byte N03, Gn2
    .byte W05
    .byte N04, Gn2
    .byte W05
    .byte N07, Dn4
    .byte N08, Fn2
    .byte N07, Gn2
    .byte W08
    .byte N14, Cn3
    .byte W07
    .byte N03, Cn4
    .byte W06
    .byte N07, Dn4
    .byte N03, Cn3
    .byte W06
    .byte N14, En2
    .byte N07, As3
    .byte N08, Fn2
    .byte W07
    .byte N08, Fn2
    .byte N14, Fs2
    .byte N14, Gn2
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn2
    .byte N03, Gn2
    .byte W05
    .byte N06, Gn2
    .byte W03
    .byte N07, Dn4
    .byte N03, Dn3
    .byte W06
    .byte N07, Dn3
    .byte N04, Gn3
    .byte W05
    .byte N03, Gn2
    .byte W05
    .byte N04, Gn2
    .byte W05
    .byte N07, Dn4
    .byte N08, Fn2
    .byte N07, Gn2
    .byte W08
    .byte N14, Cn3
    .byte W07
    .byte N03, Cn4
    .byte W06
    .byte N07, Dn4
    .byte N03, Cn3
    .byte W06
    .byte N14, En2
    .byte N07, Fn4
    .byte N08, Fn2
    .byte W07
    .byte N08, Fn2
    .byte N14, Fs2
    .byte N14, Gn2
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn2
    .byte N03, Gn2
    .byte W05
    .byte N06, Gn2
    .byte W03
    .byte N07, Dn4
    .byte N03, Dn3
    .byte W06
    .byte N07, Dn3
    .byte N04, Gn3
    .byte W05
    .byte N03, Gn2
    .byte W05
    .byte N04, Gn2
    .byte W05
    .byte N07, Dn4
    .byte N08, Fn2
    .byte N07, Gn2
    .byte W08
    .byte N14, Cn3
    .byte W07
    .byte N03, Cn4
    .byte W06
    .byte N07, Dn4
    .byte N03, Cn3
    .byte W06
    .byte N14, En2
    .byte N07, As3
    .byte N08, Fn2
    .byte W07
    .byte N08, Fn2
    .byte N14, Fs2
    .byte N14, Gn2
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn2
    .byte N03, Gn2
    .byte W05
    .byte N06, Gn2
    .byte W03
    .byte N07, Dn4
    .byte N03, Dn3
    .byte W06
    .byte N07, Dn3
    .byte N04, Gn3
    .byte W05
    .byte N03, Gn2
    .byte W05
    .byte N04, Gn2
    .byte W05
    .byte N07, Dn4
    .byte N08, Fn2
    .byte N07, Gn2
    .byte W08
    .byte N14, Cn3
    .byte W07
    .byte N03, Cn4
    .byte W06
    .byte N07, Dn4
    .byte N03, Cn3
    .byte W06
    .byte N14, En2
    .byte N07, Fn4
    .byte N08, Fn2
    .byte W07
    .byte N08, Fn2
    .byte N14, Fs2
    .byte N14, Gn2
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn2
    .byte N03, Gn2
    .byte W05
    .byte N06, Gn2
    .byte W03
    .byte N07, Dn4
    .byte N03, Dn3
    .byte W06
    .byte N07, Dn3
    .byte N04, Gn3
    .byte W05
    .byte N03, Gn2
    .byte W05
    .byte N04, Gn2
    .byte W05
    .byte N07, Dn4
    .byte N08, Fn2
    .byte N07, Gn2
    .byte W08
    .byte N14, Cn3
    .byte W07
    .byte N03, Cn4
    .byte W06
    .byte N07, Dn4
    .byte N03, Cn3
    .byte W06
    .byte N14, En2
    .byte N07, As3
    .byte N08, Fn2
    .byte W07
    .byte N08, Fn2
    .byte N14, Fs2
    .byte N14, Gn2
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn2
    .byte N03, Gn2
    .byte W05
    .byte N06, Gn2
    .byte W03
    .byte N07, Dn4
    .byte N03, Dn3
    .byte W06
    .byte N07, Dn3
    .byte N04, Gn3
    .byte W05
    .byte N03, Gn2
    .byte W05
    .byte N04, Gn2
    .byte W05
    .byte N07, Dn4
    .byte N08, Fn2
    .byte N07, Gn2
    .byte W08
    .byte N14, Cn3
    .byte W07
    .byte N03, Cn4
    .byte W06
    .byte N07, Dn4
    .byte N03, Cn3
    .byte W06
    .byte N14, En2
    .byte N07, Fn4
    .byte N08, Fn2
    .byte W07
    .byte N08, Fn2
    .byte N14, Fs2
    .byte N14, Gn2
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn2
    .byte N03, Gn2
    .byte W05
    .byte N06, Gn2
    .byte W03
    .byte N07, Dn4
    .byte N03, Dn3
    .byte W06
    .byte N07, Dn3
    .byte N04, Gn3
    .byte W05
    .byte N03, Gn2
    .byte W05
    .byte N04, Gn2
    .byte W05
    .byte N07, Dn4
    .byte N08, Fn2
    .byte N07, Gn2
    .byte W08
    .byte N14, Cn3
    .byte W07
    .byte N03, Cn4
    .byte W06
    .byte N07, Dn4
    .byte N03, Cn3
    .byte W06
    .byte N14, En2
    .byte N07, As3
    .byte N08, Fn2
    .byte W07
    .byte N08, Fn2
    .byte N14, Fs2
    .byte N14, Gn2
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn2
    .byte N03, Gn2
    .byte W05
    .byte N06, Gn2
    .byte W03
    .byte N07, Dn4
    .byte N03, Dn3
    .byte W06
    .byte N07, Dn3
    .byte N04, Gn3
    .byte W05
    .byte N03, Gn2
    .byte W05
    .byte N04, Gn2
    .byte W05
    .byte N07, Dn4
    .byte N08, Fn2
    .byte N07, Gn2
    .byte W08
    .byte N14, Cn3
    .byte W07
    .byte N03, Cn4
    .byte W06
    .byte N07, Dn4
    .byte N03, Cn3
    .byte W06
    .byte N14, En2
    .byte N07, Fn4
    .byte N08, Fn2
    .byte W07
    .byte N08, Fn2
    .byte N14, Fs2
    .byte N14, Gn2
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn2
    .byte N03, Gn2
    .byte W05
    .byte N06, Gn2
    .byte W03
    .byte N07, Dn4
    .byte N03, Dn3
    .byte W06
    .byte N07, Dn3
    .byte N04, Gn3
    .byte W05
    .byte N03, Gn2
    .byte W05
    .byte N04, Gn2
    .byte W05
    .byte N07, Dn4
    .byte N08, Fn2
    .byte N07, Gn2
    .byte W08
    .byte N14, Cn3
    .byte W07
    .byte N03, Cn4
    .byte W06
    .byte N07, Dn4
    .byte N03, Cn3
    .byte W06
    .byte N14, En2
    .byte N07, As3
    .byte N08, Fn2
    .byte W07
    .byte N08, Fn2
    .byte N14, Fs2
    .byte N14, Gn2
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn2
    .byte N03, Gn2
    .byte W05
    .byte N06, Gn2
    .byte W03
    .byte N07, Dn4
    .byte N03, Dn3
    .byte W06
    .byte N07, Dn3
    .byte N04, Gn3
    .byte W05
    .byte N03, Gn2
    .byte W05
    .byte N04, Gn2
    .byte W05
    .byte N07, Dn4
    .byte N08, Fn2
    .byte N07, Gn2
    .byte W08
    .byte N14, Cn3
    .byte W07
    .byte N03, Cn4
    .byte W06
    .byte N07, Dn4
    .byte N03, Cn3
    .byte W06
    .byte N14, En2
    .byte N07, Fn4
    .byte N08, Fn2
    .byte W07
    .byte N08, Fn2
    .byte N14, Fs2
    .byte N14, Gn2
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn2
    .byte N03, Gn2
    .byte W05
    .byte N06, Gn2
    .byte W03
    .byte N07, Dn4
    .byte N03, Dn3
    .byte W06
    .byte N07, Dn3
    .byte N04, Gn3
    .byte W05
    .byte N03, Gn2
    .byte W05
    .byte N04, Gn2
    .byte W05
    .byte N07, Dn4
    .byte N08, Fn2
    .byte N07, Gn2
    .byte W08
    .byte N14, Cn3
    .byte W07
    .byte N03, Cn4
    .byte W06
    .byte N07, Dn4
    .byte N03, Cn3
    .byte W06
    .byte N14, En2
    .byte N07, As3
    .byte N08, Fn2
    .byte W07
    .byte N08, Fn2
    .byte N14, Fs2
    .byte N14, Gn2
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn2
    .byte N03, Gn2
    .byte W05
    .byte N06, Gn2
    .byte W03
    .byte N07, Dn4
    .byte N03, Dn3
    .byte W06
    .byte N07, Dn3
    .byte N04, Gn3
    .byte W05
    .byte N03, Gn2
    .byte W05
    .byte N04, Gn2
    .byte W05
    .byte N07, Dn4
    .byte N08, Fn2
    .byte N07, Gn2
    .byte W08
    .byte N14, Cn3
    .byte W07
    .byte N03, Cn4
    .byte W06
    .byte N07, Dn4
    .byte N03, Cn3
    .byte W06
    .byte N14, En2
    .byte N07, Fn4
    .byte N08, Fn2
    .byte W07
    .byte N08, Fn2
    .byte N14, Fs2
    .byte N14, Gn2
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn2
    .byte N03, Gn2
    .byte W05
    .byte N06, Gn2
    .byte W03
    .byte N07, Dn4
    .byte N03, Dn3
    .byte W06
    .byte N07, Dn3
    .byte N04, Gn3
    .byte W05
    .byte N03, Gn2
    .byte W05
    .byte N04, Gn2
    .byte W05
    .byte N07, Dn4
    .byte N08, Fn2
    .byte N07, Gn2
    .byte W08
    .byte N14, Cn3
    .byte W07
    .byte N03, Cn4
    .byte W06
    .byte N07, Dn4
    .byte N03, Cn3
    .byte W06
    .byte N14, En2
    .byte N07, As3
    .byte N08, Fn2
    .byte W07
    .byte N08, Fn2
    .byte N14, Fs2
    .byte N14, Gn2
    .byte N07, Cn3
    .byte W08
    .byte N14, Gn2
    .byte N03, Gn2
    .byte W05
    .byte N06, Gn2
    .byte W03
    .byte N07, Dn4
    .byte N03, Dn3
    .byte W06
    .byte N07, Dn3
    .byte N04, Gn3
    .byte W05
    .byte N03, Gn2
    .byte W05
    .byte N04, Gn2
    .byte W05
    .byte N07, Dn4
    .byte N08, Fn2
    .byte N07, Gn2
    .byte W08
    .byte N14, Cn3
    .byte W07
    .byte N03, Cn4
    .byte W06
    .byte N07, Dn4
    .byte N03, Cn3
    .byte W06
    .byte N14, En2
    .byte N07, Fn4
    .byte N08, Fn2
    .byte W07
    .byte N08, Fn2
    .byte N14, Fs2
    .byte N14, Gn2
    .byte N07, Cn3
    .byte W08
    .byte N14, Ds2
    .byte N03, Ds2
    .byte W05
    .byte N06, Ds2
    .byte W03
    .byte N07, Dn4
    .byte N03, As2
    .byte W06
    .byte N07, As2
    .byte N04, Ds3
    .byte W05
    .byte N03, Ds2
    .byte W05
    .byte N04, Ds2
    .byte W05
    .byte N07, Dn4
    .byte N08, As2
    .byte N07, Ds2
    .byte W08
    .byte N14, Dn2
    .byte W07
    .byte N03, Dn3
    .byte W06
    .byte N07, Dn4
    .byte N03, Dn2
    .byte W06
    .byte N14, Dn2
    .byte N07, Dn4
    .byte N08, An2
    .byte W07
    .byte N08, Cn3
    .byte N14, Cn3
    .byte N14, Cs3
    .byte N07, Dn3
    .byte W08
    .byte N14, Cn2
    .byte N03, Cn2
    .byte W05
    .byte N06, Cn2
    .byte W03
    .byte N07, Dn4
    .byte N03, Gn2
    .byte W06
    .byte N07, Gn2
    .byte N04, Cn3
    .byte W05
    .byte N03, Cn2
    .byte W05
    .byte N04, Cn2
    .byte W05
    .byte N07, Dn4
    .byte N08, Gn2
    .byte N07, Cn2
    .byte W08
    .byte N14, Dn2
    .byte W07
    .byte N03, Dn3
    .byte W06
    .byte N07, Dn4
    .byte N03, Dn2
    .byte W06
    .byte N14, Dn2
    .byte N07, Fn4
    .byte N08, An2
    .byte W07
    .byte N08, Dn3
    .byte N14, Dn3
    .byte N14, An2
    .byte N07, Dn2
    .byte W08
    .byte N14, Ds2
    .byte N03, Ds2
    .byte W05
    .byte N06, Ds2
    .byte W03
    .byte N07, Dn4
    .byte N03, As2
    .byte W06
    .byte N07, As2
    .byte N04, Ds3
    .byte W05
    .byte N03, Ds2
    .byte W05
    .byte N04, Ds2
    .byte W05
    .byte N07, Dn4
    .byte N08, As2
    .byte N07, Ds2
    .byte W08
    .byte N14, Gs2
    .byte W07
    .byte N03, Gs3
    .byte W06
    .byte N07, Dn4
    .byte N03, Gs2
    .byte W06
    .byte N14, Gs2
    .byte N07, Dn4
    .byte N08, Ds3
    .byte W07
    .byte N08, Gs3
    .byte N14, Gs3
    .byte N14, Gs2
    .byte N07, Ds3
    .byte W08
    .byte N14, An2
    .byte N03, An2
    .byte W05
    .byte N06, An2
    .byte W03
    .byte N07, Dn4
    .byte N03, En3
    .byte W06
    .byte N07, En3
    .byte N04, En3
    .byte W05
    .byte N03, An2
    .byte W05
    .byte N04, An2
    .byte W05
    .byte N07, Dn4
    .byte N08, En3
    .byte N07, An2
    .byte W08
    .byte N96, Gs2
    .byte TIE, Gs2
    .byte W21
    .byte W24
    .byte W02
    .byte GOTO
    .word mus_tcg_ronald_3_mainloop1

mus_tcg_ronald_4:
	.byte KEYSH, mus_tcg_ronald_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
mus_tcg_ronald_4_mainloop1:
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N08, En2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N08, En2
    .byte N07, Cn2
    .byte N08, En2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, En2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N08, En2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N08, En2
    .byte N07, Cn2
    .byte N08, En2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, En2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N08, En2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N08, En2
    .byte N07, Cn2
    .byte N08, En2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, En2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N08, En2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N08, En2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N04, En2
    .byte N05, En2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N08, En2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N08, En2
    .byte N07, Cn2
    .byte N08, En2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, En2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N08, En2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N08, En2
    .byte N07, Cn2
    .byte N08, En2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, En2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N08, En2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N08, En2
    .byte N07, Cn2
    .byte N08, En2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, En2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N08, En2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N08, En2
    .byte N07, Cn2
    .byte N08, En2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, En2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N08, En2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N08, En2
    .byte N07, Cn2
    .byte N08, En2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, En2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N08, En2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N08, En2
    .byte N07, Cn2
    .byte N08, En2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, En2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N08, En2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N08, En2
    .byte N07, Cn2
    .byte N08, En2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, En2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N08, En2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N04, En2
    .byte N05, En2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N08, En2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N08, En2
    .byte N07, Cn2
    .byte N08, En2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, En2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N08, En2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N08, En2
    .byte N07, Cn2
    .byte N08, En2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, En2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N08, En2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N08, En2
    .byte N07, Cn2
    .byte N08, En2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, En2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N08, En2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N08, En2
    .byte N07, Cn2
    .byte N08, En2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, En2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N08, En2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N08, En2
    .byte N07, Cn2
    .byte N08, En2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, En2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N08, En2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N08, En2
    .byte N07, Cn2
    .byte N08, En2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, En2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N08, En2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N08, En2
    .byte N07, Cn2
    .byte N08, En2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Fn2
    .byte N08, En2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N08, En2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N04, En2
    .byte N05, En2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N08, En2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N08, En2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N08, En2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N08, En2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N08, En2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N08, En2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N07, Cn2
    .byte N08, En2
    .byte N14, Cn2
    .byte N07, Gn2
    .byte N08, Cn2
    .byte N14, Dn2
    .byte N64, Bn2
    .byte TIE, Bn2
    .byte W01
    .byte W07
    .byte N04, En2
    .byte N05, En2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N07, En2
    .byte N08, Dn2
    .byte N07, En2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, En2
    .byte GOTO
    .word mus_tcg_ronald_4_mainloop1

@******************************************************@
	.align 2

mus_tcg_ronald:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_ronald_pri	@ Priority
	.byte mus_tcg_ronald_rev	@ Reverb

	.word mus_tcg_ronald_grp

	.word mus_tcg_ronald_1
	.word mus_tcg_ronald_2
	.word mus_tcg_ronald_3
	.word mus_tcg_ronald_4

	.end
