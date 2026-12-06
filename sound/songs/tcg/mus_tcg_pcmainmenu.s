	.include "MPlayDef.s"

	.equ mus_tcg_pcmainmenu_grp, voicegroup_tcg_gbc
	.equ mus_tcg_pcmainmenu_pri, 0
	.equ mus_tcg_pcmainmenu_rev, reverb_set+50
	.equ mus_tcg_pcmainmenu_mvl, 80
	.equ mus_tcg_pcmainmenu_key, 0
	.equ mus_tcg_pcmainmenu_tbs, 1

	.section .rodata
	.global mus_tcg_pcmainmenu
	.align 2

mus_tcg_pcmainmenu_1:
	.byte KEYSH, mus_tcg_pcmainmenu_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
    .byte VOICE, 2
mus_tcg_pcmainmenu_1_mainloop1:
    .byte W32
    .byte W03
    .byte VOICE, 1
    .byte VOL, 48
    .byte N14, Dn5
    .byte W28
    .byte VOICE, 2
    .byte VOL, 64
    .byte N21, Gn4
    .byte N14, Bn4
    .byte VOL, 16
    .byte N14, Bn4
    .byte VOICE, 1
    .byte VOL, 48
    .byte N14, Dn5
    .byte W14
    .byte VOICE, 2
    .byte VOL, 64
    .byte N14, An4
    .byte VOL, 16
    .byte N14, An4
    .byte W32
    .byte W03
    .byte VOICE, 1
    .byte VOL, 48
    .byte N14, Cn5
    .byte W14
    .byte VOICE, 2
    .byte VOL, 64
    .byte N14, Fn4
    .byte VOL, 16
    .byte N14, Fn4
    .byte W21
    .byte VOL, 64
    .byte N14, An4
    .byte VOL, 16
    .byte N14, An4
    .byte VOICE, 1
    .byte VOL, 48
    .byte N14, Cn5
    .byte W14
    .byte VOICE, 2
    .byte VOL, 64
    .byte N14, Gn4
    .byte VOL, 16
    .byte N14, Gn4
    .byte W32
    .byte W03
    .byte VOICE, 1
    .byte VOL, 48
    .byte N14, Dn5
    .byte W28
    .byte VOICE, 2
    .byte VOL, 64
    .byte N21, Gn4
    .byte N14, Bn4
    .byte VOL, 16
    .byte N14, Bn4
    .byte VOICE, 1
    .byte VOL, 48
    .byte N14, Dn5
    .byte W14
    .byte VOICE, 2
    .byte VOL, 64
    .byte N14, An4
    .byte VOL, 16
    .byte N14, An4
    .byte W32
    .byte W03
    .byte VOICE, 1
    .byte VOL, 48
    .byte N14, Cn5
    .byte W14
    .byte VOICE, 2
    .byte VOL, 64
    .byte N14, Cn5
    .byte VOL, 16
    .byte N14, Cn5
    .byte W21
    .byte VOL, 64
    .byte N14, An4
    .byte VOL, 16
    .byte N14, An4
    .byte VOICE, 1
    .byte VOL, 48
    .byte N14, Cn5
    .byte W14
    .byte VOICE, 2
    .byte VOL, 64
    .byte N14, Bn4
    .byte VOL, 16
    .byte N14, Bn4
    .byte GOTO
    .word mus_tcg_pcmainmenu_1_mainloop1

mus_tcg_pcmainmenu_2:
	.byte KEYSH, mus_tcg_pcmainmenu_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
    .byte VOICE, 6
mus_tcg_pcmainmenu_2_mainloop1:
    .byte W32
    .byte W03
    .byte VOICE, 5
    .byte VOL, 48
    .byte N14, Gn4
    .byte W28
    .byte VOICE, 6
    .byte VOL, 88
    .byte N21, Bn4
    .byte N14, Dn5
    .byte VOL, 16
    .byte N14, Dn5
    .byte VOICE, 5
    .byte VOL, 48
    .byte N14, Gn4
    .byte W14
    .byte VOICE, 6
    .byte VOL, 88
    .byte N14, Cn5
    .byte VOL, 24
    .byte N14, Cn5
    .byte W32
    .byte W03
    .byte VOICE, 5
    .byte VOL, 48
    .byte N14, Fn4
    .byte W14
    .byte VOICE, 6
    .byte VOL, 88
    .byte N14, An4
    .byte VOL, 24
    .byte N14, An4
    .byte W21
    .byte VOL, 88
    .byte N14, Cn5
    .byte VOL, 24
    .byte N14, Cn5
    .byte VOICE, 5
    .byte VOL, 48
    .byte N14, Fn4
    .byte W14
    .byte VOICE, 6
    .byte VOL, 88
    .byte N14, Bn4
    .byte VOL, 24
    .byte N14, Bn4
    .byte W32
    .byte W03
    .byte VOICE, 5
    .byte VOL, 48
    .byte N14, Gn4
    .byte W28
    .byte VOICE, 6
    .byte VOL, 88
    .byte N21, Bn4
    .byte N14, Dn5
    .byte VOL, 16
    .byte N14, Dn5
    .byte VOICE, 5
    .byte VOL, 48
    .byte N14, Gn4
    .byte W14
    .byte VOICE, 6
    .byte VOL, 88
    .byte N14, Cn5
    .byte VOL, 24
    .byte N14, Cn5
    .byte W32
    .byte W03
    .byte VOICE, 5
    .byte VOL, 48
    .byte N14, Fn4
    .byte W14
    .byte VOICE, 6
    .byte VOL, 88
    .byte N14, En5
    .byte VOL, 24
    .byte N14, En5
    .byte W21
    .byte VOL, 88
    .byte N14, Cn5
    .byte VOL, 24
    .byte N14, Cn5
    .byte VOICE, 5
    .byte VOL, 48
    .byte N14, Fn4
    .byte W14
    .byte VOICE, 6
    .byte VOL, 88
    .byte N14, Dn5
    .byte VOL, 24
    .byte N14, Dn5
    .byte GOTO
    .word mus_tcg_pcmainmenu_2_mainloop1

mus_tcg_pcmainmenu_3:
	.byte KEYSH, mus_tcg_pcmainmenu_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte VOL, 16
    .byte VOICE, 9
mus_tcg_pcmainmenu_3_mainloop1:
    .byte N14, Gn2
    .byte W14
    .byte N14, Gn2
    .byte W14
    .byte N05, As2
    .byte N18, Bn2
    .byte W14
    .byte N14, Cn3
    .byte W14
    .byte N14, Cn3
    .byte N21, Cs3
    .byte N21, Dn3
    .byte N14, Gn2
    .byte N14, Fs2
    .byte N14, Fn2
    .byte W14
    .byte N14, Fn2
    .byte W14
    .byte N05, Gs2
    .byte N18, An2
    .byte W14
    .byte N14, As2
    .byte W14
    .byte N14, As2
    .byte N21, Bn2
    .byte N21, Cn3
    .byte N14, Fn2
    .byte N14, Fs2
    .byte N14, Gn2
    .byte W14
    .byte N14, Gn2
    .byte W14
    .byte N05, As2
    .byte N18, Bn2
    .byte W14
    .byte N14, Cn3
    .byte W14
    .byte N14, Cn3
    .byte N21, Cs3
    .byte N21, Dn3
    .byte N14, Gn2
    .byte N14, Fs2
    .byte N14, Fn2
    .byte W14
    .byte N14, Fn2
    .byte W14
    .byte N05, Bn2
    .byte N18, Cn3
    .byte W14
    .byte N05, Fs3
    .byte N18, Gn3
    .byte N14, Fn3
    .byte N21, Cn3
    .byte N21, Fn3
    .byte N04, Cn3
    .byte N04, Bn2
    .byte N04, As2
    .byte N04, An2
    .byte N03, Gs2
    .byte GOTO
    .word mus_tcg_pcmainmenu_3_mainloop1

mus_tcg_pcmainmenu_4:
	.byte KEYSH, mus_tcg_pcmainmenu_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
mus_tcg_pcmainmenu_4_mainloop1:
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Fn2
    .byte N21, Dn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, En2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N21, Dn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Fn2
    .byte N21, Dn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, En2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N21, Dn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Fn2
    .byte N21, Dn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, En2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N21, Dn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Fn2
    .byte N21, Dn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, En2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N21, Dn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Fn2
    .byte N21, Dn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, En2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N21, Dn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Fn2
    .byte N21, Dn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, En2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N21, Dn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Fn2
    .byte N21, Dn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, En2
    .byte N14, Fn2
    .byte N14, Cn2
    .byte N21, Dn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N21, Cn2
    .byte N14, Fn2
    .byte N14, Fn2
    .byte N21, Dn2
    .byte N14, Fn2
    .byte N14, Gn2
    .byte N14, Cn2
    .byte N14, En2
    .byte N14, Gn2
    .byte N05, En2
    .byte N04, En2
    .byte N21, Dn2
    .byte N14, Dn2
    .byte N14, Dn2
    .byte GOTO
    .word mus_tcg_pcmainmenu_4_mainloop1

@******************************************************@
	.align 2

mus_tcg_pcmainmenu:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_pcmainmenu_pri	@ Priority
	.byte mus_tcg_pcmainmenu_rev	@ Reverb

	.word mus_tcg_pcmainmenu_grp

	.word mus_tcg_pcmainmenu_1
	.word mus_tcg_pcmainmenu_2
	.word mus_tcg_pcmainmenu_3
	.word mus_tcg_pcmainmenu_4

	.end
