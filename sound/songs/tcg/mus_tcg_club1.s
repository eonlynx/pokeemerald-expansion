	.include "MPlayDef.s"

	.equ mus_tcg_club1_grp, voicegroup_tcg_gbc
	.equ mus_tcg_club1_pri, 0
	.equ mus_tcg_club1_rev, reverb_set+50
	.equ mus_tcg_club1_mvl, 80
	.equ mus_tcg_club1_key, 0
	.equ mus_tcg_club1_tbs, 1

	.section .rodata
	.global mus_tcg_club1
	.align 2

mus_tcg_club1_1:
	.byte KEYSH, mus_tcg_club1_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
    .byte VOL, 72
    .byte N15, An3
    .byte N15, En3
    .byte N15, An3
    .byte N15, Cs4
    .byte VOICE, 2
    .byte VOL, 40
    .byte N09, An4
    .byte W03
    .byte N09, Cs5
    .byte W03
    .byte VOL, 72
    .byte N15, As3
    .byte N15, En3
    .byte N15, As3
    .byte N15, Cs4
    .byte VOICE, 2
    .byte VOL, 40
    .byte N09, As4
    .byte W03
    .byte VOL, 72
    .byte N10, Gn3
    .byte N10, Gs3
    .byte N15, An3
    .byte N15, Dn3
    .byte N15, Fs3
    .byte N15, An3
    .byte N15, Fs3
    .byte N20, Gs3
    .byte W20
    .byte VOL, 72
    .byte N32, Bn3
    .byte N03, Bn3
    .byte W15
mus_tcg_club1_1_mainloop1:
    .byte W24
    .byte W01
    .byte VOL, 72
    .byte N30, Cs4
    .byte W40
    .byte N24, Cs4
    .byte N01, Cs4
    .byte W15
    .byte N15, Cs4
    .byte W24
    .byte W01
    .byte N15, As3
    .byte VOICE, 2
    .byte VOL, 40
    .byte N10, Cs6
    .byte N20, Dn6
    .byte N15, Cs6
    .byte N24, As5
    .byte N01, As5
    .byte VOL, 72
    .byte N24, En4
    .byte N01, En4
    .byte W15
    .byte VOICE, 2
    .byte VOL, 40
    .byte N10, Cn6
    .byte N30, Cs6
    .byte VOL, 72
    .byte N15, Dn4
    .byte VOICE, 2
    .byte VOL, 40
    .byte N24, An5
    .byte N01, An5
    .byte N15, Fs5
    .byte N24, En5
    .byte N01, En5
    .byte N15, Dn5
    .byte W24
    .byte W01
    .byte N24, En5
    .byte N01, En5
    .byte W15
    .byte N15, En5
    .byte W24
    .byte W01
    .byte N15, En5
    .byte N24, Fs5
    .byte N01, Fs5
    .byte N15, An5
    .byte N24, Bn5
    .byte N01, Bn5
    .byte N15, An5
    .byte W15
    .byte VOL, 72
    .byte W15
    .byte N15, Cs4
    .byte VOL, 48
    .byte N24, Cs4
    .byte N01, Cs4
    .byte VOL, 24
    .byte N24, Cs4
    .byte N01, Cs4
    .byte W15
    .byte VOL, 72
    .byte N15, Cs4
    .byte VOL, 48
    .byte N24, Ds4
    .byte N01, Ds4
    .byte N32, En4
    .byte N03, En4
    .byte VOL, 24
    .byte N15, En4
    .byte VOICE, 2
    .byte VOL, 40
    .byte N10, Cs6
    .byte N20, Dn6
    .byte N15, Cs6
    .byte N24, As5
    .byte N01, As5
    .byte N15, Fs5
    .byte W24
    .byte W01
    .byte N10, Cn6
    .byte N30, Cs6
    .byte VOL, 72
    .byte N15, Dn4
    .byte VOICE, 2
    .byte VOL, 40
    .byte N24, An5
    .byte N01, An5
    .byte N15, Fs5
    .byte N24, En5
    .byte N01, En5
    .byte N15, Dn5
    .byte W24
    .byte W01
    .byte N10, Ds5
    .byte N20, En5
    .byte W15
    .byte N15, En5
    .byte N24, Ds5
    .byte N01, Ds5
    .byte N32, Dn5
    .byte N03, Dn5
    .byte VOL, 72
    .byte N24, Dn4
    .byte N01, Dn4
    .byte W15
    .byte N15, An3
    .byte W24
    .byte W01
    .byte N15, An3
    .byte VOICE, 2
    .byte VOL, 40
    .byte N10, Fn5
    .byte N20, Fs5
    .byte N15, Dn5
    .byte N24, Cs5
    .byte N01, Cs5
    .byte VOL, 72
    .byte N24, Dn4
    .byte N01, Dn4
    .byte W15
    .byte N15, An3
    .byte W24
    .byte W01
    .byte N15, An3
    .byte VOICE, 2
    .byte VOL, 40
    .byte N10, En5
    .byte N20, Fn5
    .byte N15, Dn5
    .byte N24, Cs5
    .byte N01, Cs5
    .byte VOL, 72
    .byte N24, Dn4
    .byte N01, Dn4
    .byte W15
    .byte N15, An3
    .byte W24
    .byte W01
    .byte N15, Bn3
    .byte VOICE, 2
    .byte VOL, 40
    .byte N24, En4
    .byte N01, En4
    .byte N15, Gs4
    .byte N24, Bn4
    .byte N01, Bn4
    .byte N15, En5
    .byte W24
    .byte W01
    .byte VOL, 48
    .byte N15, As4
    .byte VOL, 24
    .byte N15, As4
    .byte W15
    .byte VOL, 48
    .byte N10, Cn5
    .byte N30, Cs5
    .byte N32, Bn4
    .byte N03, Bn4
    .byte N24, As4
    .byte N01, As4
    .byte W15
    .byte N10, Gs4
    .byte N30, An4
    .byte VOL, 72
    .byte N15, Dn4
    .byte VOL, 48
    .byte N24, Fs4
    .byte N01, Fs4
    .byte N15, Dn4
    .byte N24, Fs4
    .byte N01, Fs4
    .byte VOL, 72
    .byte N24, An3
    .byte N01, An3
    .byte W15
    .byte VOL, 48
    .byte N10, Gs4
    .byte N30, An4
    .byte VOL, 72
    .byte N15, Dn4
    .byte VOL, 48
    .byte N24, Fs4
    .byte N01, Fs4
    .byte N15, Dn4
    .byte N24, Fs4
    .byte N01, Fs4
    .byte VOL, 72
    .byte N24, An3
    .byte N01, An3
    .byte W15
    .byte VOL, 48
    .byte N10, Gs4
    .byte N30, An4
    .byte VOL, 72
    .byte N15, Dn4
    .byte VOL, 48
    .byte N24, An4
    .byte N01, An4
    .byte W15
    .byte N24, An4
    .byte N01, An4
    .byte VOL, 72
    .byte N15, An3
    .byte VOL, 48
    .byte N24, An4
    .byte N01, An4
    .byte N64, Gs4
    .byte N01, Gs4
    .byte VOL, 72
    .byte N24, An3
    .byte N01, An3
    .byte W15
    .byte N24, Bn3
    .byte N01, Bn3
    .byte W15
    .byte N15, Dn4
    .byte GOTO
    .word mus_tcg_club1_1_mainloop1

mus_tcg_club1_2:
	.byte KEYSH, mus_tcg_club1_key+0
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
    .byte VOL, 72
    .byte N15, Cs4
    .byte N15, An3
    .byte N15, Cs4
    .byte N15, An4
    .byte VOICE, 6
    .byte VOL, 56
    .byte N09, Cs5
    .byte VOL, 16
    .byte N03, Cs5
    .byte VOL, 40
    .byte N05, An5
    .byte VOL, 56
    .byte N05, An5
    .byte VOL, 16
    .byte N03, An5
    .byte VOL, 72
    .byte N15, Cs4
    .byte N15, As3
    .byte N15, Cs4
    .byte N15, As4
    .byte VOICE, 6
    .byte VOL, 56
    .byte N09, Cs5
    .byte VOL, 16
    .byte N03, Cs5
    .byte VOL, 64
    .byte N10, Bn4
    .byte N10, Cn5
    .byte N24, Cs5
    .byte N01, Cs5
    .byte N15, An4
    .byte N24, Cs5
    .byte N01, Cs5
    .byte N15, Bn4
    .byte VOL, 16
    .byte N15, Bn4
    .byte W15
    .byte VOL, 72
    .byte N32, En4
    .byte N03, En4
    .byte W15
mus_tcg_club1_2_mainloop1:
    .byte VOL, 80
    .byte W32
    .byte W03
    .byte N24, An4
    .byte N01, An4
    .byte N15, En4
    .byte N24, An4
    .byte N01, An4
    .byte N15, Bn4
    .byte N24, Cn5
    .byte N01, Cn5
    .byte N44, Cs5
    .byte N01, Cs5
    .byte VOL, 32
    .byte N24, Cs5
    .byte N01, Cs5
    .byte VOL, 80
    .byte N15, Cs5
    .byte N24, Dn5
    .byte N01, Dn5
    .byte N15, En5
    .byte VOL, 32
    .byte N15, En5
    .byte W15
    .byte VOL, 80
    .byte N10, Ds5
    .byte N40, En5
    .byte N32, Dn5
    .byte N03, Dn5
    .byte N24, An4
    .byte N01, An4
    .byte N15, Fs4
    .byte VOL, 32
    .byte N15, Fs4
    .byte W15
    .byte VOL, 80
    .byte N10, Cn5
    .byte N20, Cs5
    .byte VOL, 32
    .byte N15, Cs5
    .byte VOL, 80
    .byte N15, Cs5
    .byte N24, Cn5
    .byte N01, Cn5
    .byte N32, Bn4
    .byte N03, Bn4
    .byte VOL, 72
    .byte N24, Dn4
    .byte N01, Dn4
    .byte W15
    .byte N15, An3
    .byte VOICE, 6
    .byte VOL, 40
    .byte N10, Cn6
    .byte N30, Cs6
    .byte VOL, 80
    .byte N24, An4
    .byte N01, An4
    .byte N15, En4
    .byte N24, An4
    .byte N01, An4
    .byte N15, Bn4
    .byte N24, Cn5
    .byte N01, Cn5
    .byte N32, Cs5
    .byte N03, Cs5
    .byte VOL, 72
    .byte N10, As3
    .byte W30
    .byte VOL, 80
    .byte N15, Cs5
    .byte N24, Dn5
    .byte N01, Dn5
    .byte N15, En5
    .byte VOL, 32
    .byte N15, En5
    .byte W15
    .byte VOL, 80
    .byte N10, Ds5
    .byte N40, En5
    .byte N32, Dn5
    .byte N03, Dn5
    .byte N24, An4
    .byte N01, An4
    .byte N15, Fs4
    .byte VOL, 32
    .byte N15, Fs4
    .byte W15
    .byte VOL, 80
    .byte N10, Cn5
    .byte N20, Cs5
    .byte VOL, 32
    .byte N15, Cs5
    .byte VOL, 80
    .byte N15, Cs5
    .byte N24, Cn5
    .byte N01, Cn5
    .byte N44, Bn4
    .byte N01, Bn4
    .byte VOL, 32
    .byte N24, Bn4
    .byte N01, Bn4
    .byte VOL, 80
    .byte N15, En4
    .byte N10, Fn4
    .byte N30, Fs4
    .byte N32, An4
    .byte N03, An4
    .byte N24, Bn4
    .byte N01, Bn4
    .byte N15, An4
    .byte VOL, 32
    .byte N15, An4
    .byte W15
    .byte VOL, 80
    .byte N10, En4
    .byte N40, Fn4
    .byte N32, An4
    .byte N03, An4
    .byte N24, Bn4
    .byte N01, Bn4
    .byte N15, An4
    .byte VOL, 32
    .byte N15, An4
    .byte W15
    .byte VOL, 80
    .byte N10, Cn5
    .byte N30, Cs5
    .byte VOL, 32
    .byte N15, Cs5
    .byte VOL, 80
    .byte N24, Cs5
    .byte N01, Cs5
    .byte VOL, 32
    .byte N15, Cs5
    .byte VOL, 80
    .byte N24, Cs5
    .byte N01, Cs5
    .byte N15, Cn5
    .byte N24, Cs5
    .byte N01, Cs5
    .byte N15, Fs4
    .byte VOL, 32
    .byte N15, Fs4
    .byte W15
    .byte VOL, 80
    .byte N10, Ds5
    .byte N30, En5
    .byte N32, Dn5
    .byte N03, Dn5
    .byte N24, Cs5
    .byte N01, Cs5
    .byte VOL, 32
    .byte N15, Cs5
    .byte VOL, 80
    .byte N10, Cn5
    .byte N40, Cs5
    .byte N24, An4
    .byte N01, An4
    .byte N15, Fs4
    .byte N24, An4
    .byte N01, An4
    .byte N15, Fs4
    .byte VOL, 32
    .byte N15, Fs4
    .byte W15
    .byte VOL, 80
    .byte N10, Cn5
    .byte N30, Cs5
    .byte N10, Dn5
    .byte N10, Cs5
    .byte N24, An4
    .byte N01, An4
    .byte N15, Fs4
    .byte N24, An4
    .byte N01, An4
    .byte N15, Fs4
    .byte VOL, 32
    .byte N15, Fs4
    .byte W15
    .byte VOL, 80
    .byte N10, Cn5
    .byte N30, Cs5
    .byte VOL, 32
    .byte N15, Cs5
    .byte VOL, 80
    .byte N24, Cs5
    .byte N01, Cs5
    .byte VOL, 32
    .byte N15, Cs5
    .byte VOL, 80
    .byte N24, Cs5
    .byte N01, Cs5
    .byte N15, An4
    .byte N24, Cs5
    .byte N01, Cs5
    .byte N72, Bn4
    .byte N03, Bn4
    .byte VOICE, 6
    .byte VOL, 48
    .byte N15, Gs4
    .byte N10, Bn4
    .byte VOL, 24
    .byte N10, Bn4
    .byte VOL, 48
    .byte N10, En5
    .byte VOL, 24
    .byte N10, En5
    .byte VOL, 48
    .byte N10, Gs5
    .byte VOL, 24
    .byte N10, Gs5
    .byte VOL, 48
    .byte N10, Bn5
    .byte VOL, 24
    .byte N10, Bn5
    .byte VOL, 48
    .byte N10, En6
    .byte VOL, 24
    .byte N10, En6
    .byte GOTO
    .word mus_tcg_club1_2_mainloop1

mus_tcg_club1_3:
	.byte KEYSH, mus_tcg_club1_key+0
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte VOL, 16
    .byte VOICE, 9
    .byte N15, An2
    .byte W15
    .byte N15, En2
    .byte N15, An2
    .byte W24
    .byte W01
    .byte N15, As2
    .byte W15
    .byte N15, En2
    .byte N15, As2
    .byte W24
    .byte W01
    .byte N15, Bn2
    .byte N15, Bn2
    .byte N15, Fs2
    .byte N15, Fn2
    .byte N15, Dn3
    .byte N15, En2
    .byte W24
    .byte W01
    .byte N32, En3
    .byte N03, En3
    .byte N15, En2
mus_tcg_club1_3_mainloop1:
    .byte N24, An2
    .byte N01, An2
    .byte N15, An3
    .byte N32, Cs2
    .byte N03, Cs2
    .byte N24, En2
    .byte N01, En2
    .byte N15, An3
    .byte N24, Fn2
    .byte N01, Fn2
    .byte N15, As3
    .byte N24, Fs2
    .byte N01, Fs2
    .byte N15, Fs3
    .byte N32, Cs3
    .byte N03, Cs3
    .byte N24, As2
    .byte N01, As2
    .byte N15, Cs4
    .byte N32, Fs2
    .byte N03, Fs2
    .byte N24, Bn2
    .byte N01, Bn2
    .byte N15, An3
    .byte N32, Cs2
    .byte N03, Cs2
    .byte N24, Dn2
    .byte N01, Dn2
    .byte N15, Fs3
    .byte N32, Ds2
    .byte N03, Ds2
    .byte N24, En2
    .byte N01, En2
    .byte N15, Bn3
    .byte N32, Bn2
    .byte N03, Bn2
    .byte N24, Gs2
    .byte N01, Gs2
    .byte N15, Bn3
    .byte N24, En2
    .byte N01, En2
    .byte N15, En3
    .byte N24, An2
    .byte N01, An2
    .byte N15, An3
    .byte N32, Cs2
    .byte N03, Cs2
    .byte N24, En2
    .byte N01, En2
    .byte N15, An3
    .byte N24, Fn2
    .byte N01, Fn2
    .byte N15, Cs4
    .byte N24, Fs2
    .byte N01, Fs2
    .byte N15, Fs3
    .byte N32, Cs3
    .byte N03, Cs3
    .byte N24, As2
    .byte N01, As2
    .byte N15, En4
    .byte N32, Fs2
    .byte N03, Fs2
    .byte N24, Bn2
    .byte N01, Bn2
    .byte N15, An3
    .byte N32, Cs2
    .byte N03, Cs2
    .byte N24, Dn2
    .byte N01, Dn2
    .byte N15, Fs3
    .byte N32, Ds2
    .byte N03, Ds2
    .byte N24, En2
    .byte N01, En2
    .byte N15, Bn3
    .byte N32, Bn2
    .byte N03, Bn2
    .byte N24, Gs2
    .byte N01, Gs2
    .byte N15, Bn3
    .byte N24, En2
    .byte N01, En2
    .byte N15, En3
    .byte N24, Dn2
    .byte N01, Dn2
    .byte N15, Fs3
    .byte N24, Dn2
    .byte N01, Dn2
    .byte W15
    .byte N24, Dn2
    .byte N01, Dn2
    .byte N15, An3
    .byte N24, Dn2
    .byte N01, Dn2
    .byte N15, Fs3
    .byte N24, Dn2
    .byte N01, Dn2
    .byte N15, Fn3
    .byte N24, Dn2
    .byte N01, Dn2
    .byte W15
    .byte N24, Dn2
    .byte N01, Dn2
    .byte N15, An3
    .byte N24, Dn2
    .byte N01, Dn2
    .byte N15, Fn3
    .byte N24, Cs2
    .byte N01, Cs2
    .byte N15, En3
    .byte N32, Cs2
    .byte N03, Cs2
    .byte N24, En2
    .byte N01, En2
    .byte N15, En4
    .byte N32, Fn2
    .byte N03, Fn2
    .byte N24, Fs2
    .byte N01, Fs2
    .byte N15, As3
    .byte N32, Cs3
    .byte N03, Cs3
    .byte N24, As2
    .byte N01, As2
    .byte N15, Fs3
    .byte N32, Fs2
    .byte N03, Fs2
    .byte N24, Bn2
    .byte N01, Bn2
    .byte N15, An3
    .byte N32, Fs2
    .byte N03, Fs2
    .byte N24, An2
    .byte N01, An2
    .byte N15, Fs3
    .byte N24, As2
    .byte N01, As2
    .byte N15, Dn4
    .byte N24, Bn2
    .byte N01, Bn2
    .byte N15, An3
    .byte N32, Fs2
    .byte N03, Fs2
    .byte N24, Dn2
    .byte N01, Dn2
    .byte N15, Fs3
    .byte N32, Fs2
    .byte N03, Fs2
    .byte N24, En2
    .byte N01, En2
    .byte N15, An3
    .byte N32, En2
    .byte N03, En2
    .byte N24, En2
    .byte N01, En2
    .byte N15, Fs3
    .byte N24, En2
    .byte N01, En2
    .byte N15, Fs3
    .byte N24, En3
    .byte N01, En3
    .byte N15, Gs3
    .byte N24, En2
    .byte N01, En2
    .byte N15, Fs3
    .byte N24, Fs2
    .byte N01, Fs2
    .byte N15, Gs3
    .byte N24, Gs2
    .byte N01, Gs2
    .byte N15, Bn3
    .byte GOTO
    .word mus_tcg_club1_3_mainloop1

mus_tcg_club1_4:
	.byte KEYSH, mus_tcg_club1_key+0
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
    .byte N15, Cn2
    .byte W15
    .byte N15, Cn2
    .byte N15, Dn2
    .byte N15, Fn2
    .byte N15, Gn2
    .byte N15, Cn2
    .byte W15
    .byte N15, Cn2
    .byte N15, Dn2
    .byte N15, Fn2
    .byte N15, Gn2
    .byte N24, Dn2
    .byte N01, Dn2
    .byte N10, En2
    .byte N10, En2
    .byte N24, Dn2
    .byte N01, Dn2
    .byte N15, Dn2
    .byte W24
    .byte W01
    .byte N10, En2
    .byte N10, En2
    .byte N24, Dn2
    .byte N01, Dn2
    .byte N15, Dn2
mus_tcg_club1_4_mainloop1:
    .byte N24, Cn2
    .byte N01, Cn2
    .byte N15, Fn2
    .byte N24, Dn2
    .byte N01, Dn2
    .byte N15, Fn2
    .byte N24, Cn2
    .byte N01, Cn2
    .byte N15, Fn2
    .byte N24, Dn2
    .byte N01, Dn2
    .byte N15, Fn2
    .byte N24, Cn2
    .byte N01, Cn2
    .byte N15, Fn2
    .byte N24, Dn2
    .byte N01, Dn2
    .byte N15, Fn2
    .byte N24, Cn2
    .byte N01, Cn2
    .byte N15, Fn2
    .byte N24, Dn2
    .byte N01, Dn2
    .byte N15, Fn2
    .byte N24, Cn2
    .byte N01, Cn2
    .byte N15, Fn2
    .byte N24, Dn2
    .byte N01, Dn2
    .byte N15, Fn2
    .byte N24, Cn2
    .byte N01, Cn2
    .byte N15, Fn2
    .byte N24, Dn2
    .byte N01, Dn2
    .byte N15, Fn2
    .byte N24, Cn2
    .byte N01, Cn2
    .byte N15, Fn2
    .byte N24, Dn2
    .byte N01, Dn2
    .byte N15, Fn2
    .byte N24, Cn2
    .byte N01, Cn2
    .byte N15, Fn2
    .byte N24, Dn2
    .byte N01, Dn2
    .byte N15, Fn2
    .byte N24, Cn2
    .byte N01, Cn2
    .byte N15, Fn2
    .byte N24, Dn2
    .byte N01, Dn2
    .byte N15, Fn2
    .byte N24, Cn2
    .byte N01, Cn2
    .byte N15, Fn2
    .byte N24, Dn2
    .byte N01, Dn2
    .byte N15, Fn2
    .byte N24, Cn2
    .byte N01, Cn2
    .byte N15, Fn2
    .byte N24, Dn2
    .byte N01, Dn2
    .byte N15, Fn2
    .byte N24, Cn2
    .byte N01, Cn2
    .byte N15, Fn2
    .byte N24, Dn2
    .byte N01, Dn2
    .byte N15, Fn2
    .byte N24, Cn2
    .byte N01, Cn2
    .byte N15, Fn2
    .byte N24, Dn2
    .byte N01, Dn2
    .byte N15, Fn2
    .byte N24, Cn2
    .byte N01, Cn2
    .byte N15, Fn2
    .byte N24, Dn2
    .byte N01, Dn2
    .byte N15, Fn2
    .byte N24, Cn2
    .byte N01, Cn2
    .byte N15, Fn2
    .byte N24, Dn2
    .byte N01, Dn2
    .byte N15, Fn2
    .byte N24, Cn2
    .byte N01, Cn2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N15, Dn2
    .byte N24, Cn2
    .byte N01, Cn2
    .byte N15, Fn2
    .byte N24, Dn2
    .byte N01, Dn2
    .byte N15, Fn2
    .byte N24, Cn2
    .byte N01, Cn2
    .byte N15, Fn2
    .byte N24, Dn2
    .byte N01, Dn2
    .byte N15, Fn2
    .byte N24, Cn2
    .byte N01, Cn2
    .byte N15, Fn2
    .byte N24, Dn2
    .byte N01, Dn2
    .byte N15, Fn2
    .byte N24, Cn2
    .byte N01, Cn2
    .byte N15, Fn2
    .byte N24, Dn2
    .byte N01, Dn2
    .byte N15, Fn2
    .byte N24, Cn2
    .byte N01, Cn2
    .byte N15, Fn2
    .byte N24, Dn2
    .byte N01, Dn2
    .byte N15, Fn2
    .byte N24, Cn2
    .byte N01, Cn2
    .byte N15, Fn2
    .byte N24, Dn2
    .byte N01, Dn2
    .byte N15, Fn2
    .byte N24, Cn2
    .byte N01, Cn2
    .byte N15, Fn2
    .byte N24, Dn2
    .byte N01, Dn2
    .byte N15, Fn2
    .byte N24, Cn2
    .byte N01, Cn2
    .byte N15, Fn2
    .byte N24, Dn2
    .byte N01, Dn2
    .byte N15, Fn2
    .byte N24, Cn2
    .byte N01, Cn2
    .byte N15, Fn2
    .byte N24, Dn2
    .byte N01, Dn2
    .byte N15, Fn2
    .byte N24, Cn2
    .byte N01, Cn2
    .byte N15, Fn2
    .byte N24, Dn2
    .byte N01, Dn2
    .byte N15, Fn2
    .byte N24, Cn2
    .byte N01, Cn2
    .byte N15, Fn2
    .byte N24, Dn2
    .byte N01, Dn2
    .byte N15, Fn2
    .byte N24, Cn2
    .byte N01, Cn2
    .byte N15, Fn2
    .byte N24, Dn2
    .byte N01, Dn2
    .byte N15, Fn2
    .byte N24, Cn2
    .byte N01, Cn2
    .byte N15, Fn2
    .byte N24, Dn2
    .byte N01, Dn2
    .byte N15, Fn2
    .byte N24, Cn2
    .byte N01, Cn2
    .byte N15, Fn2
    .byte N24, Dn2
    .byte N01, Dn2
    .byte N15, Fn2
    .byte N24, Cn2
    .byte N01, Cn2
    .byte N15, Fn2
    .byte N24, Dn2
    .byte N01, Dn2
    .byte N15, Fn2
    .byte N24, Cn2
    .byte N01, Cn2
    .byte N10, En2
    .byte N10, En2
    .byte N24, Dn2
    .byte N01, Dn2
    .byte N15, Dn2
    .byte GOTO
    .word mus_tcg_club1_4_mainloop1

@******************************************************@
	.align 2

mus_tcg_club1:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_club1_pri	@ Priority
	.byte mus_tcg_club1_rev	@ Reverb

	.word mus_tcg_club1_grp

	.word mus_tcg_club1_1
	.word mus_tcg_club1_2
	.word mus_tcg_club1_3
	.word mus_tcg_club1_4

	.end
