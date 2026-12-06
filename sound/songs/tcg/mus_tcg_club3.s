	.include "MPlayDef.s"

	.equ mus_tcg_club3_grp, voicegroup_tcg_gbc
	.equ mus_tcg_club3_pri, 0
	.equ mus_tcg_club3_rev, reverb_set+50
	.equ mus_tcg_club3_mvl, 80
	.equ mus_tcg_club3_key, 0
	.equ mus_tcg_club3_tbs, 1

	.section .rodata
	.global mus_tcg_club3
	.align 2

mus_tcg_club3_1:
	.byte KEYSH, mus_tcg_club3_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
mus_tcg_club3_1_mainloop1:
    .byte VOL, 56
    .byte W44
    .byte W01
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte VOL, 24
    .byte N18, Dn3
    .byte VOL, 56
    .byte N18, Fn3
    .byte VOL, 24
    .byte N24, Fn3
    .byte TIE, Fn3
    .byte W03
    .byte VOL, 56
    .byte N96, En3
    .byte TIE, En3
    .byte W84
    .byte VOL, 24
    .byte N44, En3
    .byte TIE, En3
    .byte W01
    .byte W44
    .byte W01
    .byte VOL, 56
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte VOL, 24
    .byte N18, Dn3
    .byte VOL, 56
    .byte N06, Fn3
    .byte N05, Fs3
    .byte N18, Fn3
    .byte VOL, 24
    .byte N18, Fn3
    .byte VOL, 56
    .byte N96, En3
    .byte TIE, En3
    .byte W84
    .byte VOL, 24
    .byte N44, En3
    .byte TIE, En3
    .byte W01
    .byte VOL, 56
    .byte W44
    .byte W01
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte VOL, 24
    .byte N18, Dn3
    .byte VOL, 56
    .byte N18, Fn3
    .byte VOL, 24
    .byte N24, Fn3
    .byte TIE, Fn3
    .byte W03
    .byte VOL, 56
    .byte N96, En3
    .byte TIE, En3
    .byte W84
    .byte VOL, 24
    .byte N44, En3
    .byte TIE, En3
    .byte W01
    .byte W44
    .byte W01
    .byte VOL, 56
    .byte N24, Dn3
    .byte TIE, Dn3
    .byte W03
    .byte VOL, 24
    .byte N18, Dn3
    .byte VOL, 56
    .byte N06, Fn3
    .byte N05, Fs3
    .byte N18, Fn3
    .byte VOL, 24
    .byte N18, Fn3
    .byte VOL, 56
    .byte N96, En3
    .byte TIE, En3
    .byte W84
    .byte VOL, 24
    .byte N44, En3
    .byte TIE, En3
    .byte W01
    .byte VOICE, 1
    .byte W18
    .byte VOL, 64
    .byte N06, Dn4
    .byte VOL, 24
    .byte N05, Dn4
    .byte VOL, 72
    .byte N18, Gn4
    .byte VOL, 64
    .byte N06, Fn3
    .byte N05, Fs3
    .byte VOL, 72
    .byte N18, Gn4
    .byte N18, Gn4
    .byte VOL, 24
    .byte N18, Gn4
    .byte VOL, 72
    .byte N18, Fn4
    .byte VOL, 24
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W03
    .byte VOL, 72
    .byte N18, En4
    .byte VOL, 64
    .byte N06, Dn5
    .byte VOL, 24
    .byte N05, Dn5
    .byte VOL, 64
    .byte W18
    .byte N06, Gn4
    .byte N05, Dn4
    .byte N06, As3
    .byte VOL, 24
    .byte N05, As3
    .byte VOL, 64
    .byte N06, Dn5
    .byte VOL, 24
    .byte N05, Dn5
    .byte W18
    .byte VOL, 64
    .byte N06, Dn4
    .byte VOL, 24
    .byte N05, Dn4
    .byte VOL, 72
    .byte N18, Gn4
    .byte VOL, 64
    .byte N06, Fn3
    .byte N05, Fs3
    .byte VOL, 72
    .byte N18, As4
    .byte VOL, 24
    .byte N24, As4
    .byte TIE, As4
    .byte W03
    .byte VOL, 72
    .byte N18, Cs5
    .byte VOL, 24
    .byte N18, Cs5
    .byte VOL, 72
    .byte N18, Gn4
    .byte VOL, 24
    .byte N18, Gn4
    .byte VOL, 72
    .byte N18, As3
    .byte VOL, 24
    .byte N18, As3
    .byte VOL, 64
    .byte N18, As3
    .byte VOL, 24
    .byte N24, As3
    .byte TIE, As3
    .byte W03
    .byte W18
    .byte VOL, 64
    .byte N06, Dn4
    .byte VOL, 24
    .byte N05, Dn4
    .byte VOL, 72
    .byte N18, Gn4
    .byte VOL, 64
    .byte N06, Fn3
    .byte N05, Fs3
    .byte VOL, 72
    .byte N18, Gn4
    .byte N18, Gn4
    .byte VOL, 24
    .byte N18, Gn4
    .byte VOL, 72
    .byte N18, Fn4
    .byte VOL, 24
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W03
    .byte VOL, 72
    .byte N18, Dn3
    .byte VOL, 64
    .byte N06, Dn5
    .byte VOL, 24
    .byte N05, Dn5
    .byte VOL, 72
    .byte W18
    .byte N06, Gn4
    .byte N05, Dn4
    .byte N06, As3
    .byte VOL, 24
    .byte N05, As3
    .byte VOL, 72
    .byte N06, Dn5
    .byte VOL, 24
    .byte N05, Dn5
    .byte VOL, 64
    .byte W18
    .byte N06, Dn4
    .byte VOL, 24
    .byte N05, Dn4
    .byte VOL, 72
    .byte N18, Gn4
    .byte VOL, 64
    .byte N06, Fn3
    .byte N05, Fs3
    .byte VOL, 72
    .byte N18, As4
    .byte VOL, 24
    .byte N24, As4
    .byte TIE, As4
    .byte W03
    .byte VOL, 72
    .byte N18, Cs5
    .byte VOL, 24
    .byte N18, Cs5
    .byte VOL, 72
    .byte N18, Gn4
    .byte VOL, 24
    .byte N18, Gn4
    .byte VOL, 64
    .byte N06, As3
    .byte VOL, 24
    .byte N05, Cn3
    .byte W18
    .byte VOL, 64
    .byte N18, As2
    .byte N18, Bn2
    .byte N18, Cn3
    .byte W18
    .byte VOL, 64
    .byte N06, Dn4
    .byte VOL, 24
    .byte N05, Dn4
    .byte VOL, 72
    .byte N18, Gn4
    .byte VOL, 64
    .byte N06, Fn3
    .byte N05, Fs3
    .byte VOL, 72
    .byte N18, Gn4
    .byte N18, Gn4
    .byte VOL, 24
    .byte N18, Gn4
    .byte VOL, 72
    .byte N18, Fn4
    .byte VOL, 24
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W03
    .byte VOL, 72
    .byte N18, En4
    .byte VOL, 64
    .byte N06, Dn5
    .byte VOL, 24
    .byte N05, Dn5
    .byte VOL, 64
    .byte W18
    .byte N06, Gn4
    .byte N05, Dn4
    .byte N06, As3
    .byte VOL, 24
    .byte N05, As3
    .byte VOL, 64
    .byte N06, Dn5
    .byte VOL, 24
    .byte N05, Dn5
    .byte W18
    .byte VOL, 64
    .byte N06, Dn4
    .byte VOL, 24
    .byte N05, Dn4
    .byte VOL, 72
    .byte N18, Gn4
    .byte VOL, 64
    .byte N06, Fn3
    .byte N05, Fs3
    .byte VOL, 72
    .byte N18, As4
    .byte VOL, 24
    .byte N24, As4
    .byte TIE, As4
    .byte W03
    .byte VOL, 72
    .byte N18, Cs5
    .byte VOL, 24
    .byte N18, Cs5
    .byte VOL, 72
    .byte N18, Gn4
    .byte VOL, 24
    .byte N18, Gn4
    .byte VOL, 72
    .byte N18, As3
    .byte VOL, 24
    .byte N18, As3
    .byte VOL, 64
    .byte N18, As3
    .byte VOL, 24
    .byte N24, As3
    .byte TIE, As3
    .byte W03
    .byte W18
    .byte VOL, 64
    .byte N06, Dn4
    .byte VOL, 24
    .byte N05, Dn4
    .byte VOL, 72
    .byte N18, Gn4
    .byte VOL, 64
    .byte N06, Fn3
    .byte N05, Fs3
    .byte VOL, 72
    .byte N18, Gn4
    .byte N18, Gn4
    .byte VOL, 24
    .byte N18, Gn4
    .byte VOL, 72
    .byte N18, Fn4
    .byte VOL, 24
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W03
    .byte VOL, 72
    .byte N18, Dn4
    .byte VOL, 64
    .byte N06, Gn5
    .byte VOL, 24
    .byte N05, Gn5
    .byte W18
    .byte VOL, 64
    .byte N06, Gn3
    .byte VOL, 24
    .byte N05, Gn3
    .byte VOL, 64
    .byte N06, Dn4
    .byte VOL, 24
    .byte N05, Dn4
    .byte W18
    .byte W18
    .byte VOL, 64
    .byte N06, Dn4
    .byte VOL, 24
    .byte N05, Dn4
    .byte VOL, 72
    .byte N18, Gn4
    .byte VOL, 64
    .byte N06, Fn3
    .byte N05, Fs3
    .byte VOL, 72
    .byte N18, Cs5
    .byte VOL, 24
    .byte N24, Cs5
    .byte TIE, Cs5
    .byte W03
    .byte VOL, 72
    .byte N18, Cn5
    .byte VOL, 24
    .byte N18, Cn5
    .byte VOL, 72
    .byte N18, Gn4
    .byte VOL, 24
    .byte N18, Gn4
    .byte VOL, 64
    .byte N06, Fn4
    .byte VOL, 24
    .byte N05, Fn4
    .byte VOL, 64
    .byte W18
    .byte N18, Dn3
    .byte N18, Ds3
    .byte N18, En3
    .byte W18
    .byte VOL, 64
    .byte N06, Dn4
    .byte VOL, 24
    .byte N05, Dn4
    .byte VOL, 72
    .byte N18, Gn4
    .byte VOL, 64
    .byte N06, Fn3
    .byte N05, Fs3
    .byte VOL, 72
    .byte N18, Gn4
    .byte N18, Gn4
    .byte VOL, 24
    .byte N18, Gn4
    .byte VOL, 72
    .byte N18, Fn4
    .byte VOL, 24
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W03
    .byte VOL, 72
    .byte N18, En4
    .byte VOL, 64
    .byte N06, Dn5
    .byte VOL, 24
    .byte N05, Dn5
    .byte VOL, 64
    .byte W18
    .byte N06, Gn4
    .byte N05, Dn4
    .byte N06, As3
    .byte VOL, 24
    .byte N05, As3
    .byte VOL, 64
    .byte N06, Dn5
    .byte VOL, 24
    .byte N05, Dn5
    .byte W18
    .byte VOL, 64
    .byte N06, Dn4
    .byte VOL, 24
    .byte N05, Dn4
    .byte VOL, 72
    .byte N18, Gn4
    .byte VOL, 64
    .byte N06, Fn3
    .byte N05, Fs3
    .byte VOL, 72
    .byte N18, As4
    .byte VOL, 24
    .byte N24, As4
    .byte TIE, As4
    .byte W03
    .byte VOL, 72
    .byte N18, Cs5
    .byte VOL, 24
    .byte N18, Cs5
    .byte VOL, 72
    .byte N18, Gn4
    .byte VOL, 24
    .byte N18, Gn4
    .byte VOL, 72
    .byte N18, As3
    .byte VOL, 24
    .byte N18, As3
    .byte VOL, 64
    .byte N18, As3
    .byte VOL, 24
    .byte N24, As3
    .byte TIE, As3
    .byte W03
    .byte W18
    .byte VOL, 64
    .byte N06, Dn4
    .byte VOL, 24
    .byte N05, Dn4
    .byte VOL, 72
    .byte N18, Gn4
    .byte VOL, 64
    .byte N06, Fn3
    .byte N05, Fs3
    .byte VOL, 72
    .byte N18, Gn4
    .byte N18, Gn4
    .byte VOL, 24
    .byte N18, Gn4
    .byte VOL, 72
    .byte N18, Fn4
    .byte VOL, 24
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W03
    .byte VOL, 72
    .byte N18, Dn3
    .byte VOL, 64
    .byte N06, Dn5
    .byte VOL, 24
    .byte N05, Dn5
    .byte VOL, 72
    .byte W18
    .byte N06, Gn4
    .byte N05, Dn4
    .byte N06, As3
    .byte VOL, 24
    .byte N05, As3
    .byte VOL, 72
    .byte N06, Dn5
    .byte VOL, 24
    .byte N05, Dn5
    .byte VOL, 64
    .byte W18
    .byte N06, Dn4
    .byte VOL, 24
    .byte N05, Dn4
    .byte VOL, 72
    .byte N18, Gn4
    .byte VOL, 64
    .byte N06, Fn3
    .byte N05, Fs3
    .byte VOL, 72
    .byte N18, As4
    .byte VOL, 24
    .byte N24, As4
    .byte TIE, As4
    .byte W03
    .byte VOL, 72
    .byte N18, Cs5
    .byte VOL, 24
    .byte N18, Cs5
    .byte VOL, 72
    .byte N18, Gn4
    .byte VOL, 24
    .byte N18, Gn4
    .byte VOL, 64
    .byte N06, As3
    .byte VOL, 24
    .byte N05, Cn3
    .byte W18
    .byte VOL, 64
    .byte N18, As2
    .byte N18, Bn2
    .byte N18, Cn3
    .byte W18
    .byte VOL, 64
    .byte N06, Dn4
    .byte VOL, 24
    .byte N05, Dn4
    .byte VOL, 72
    .byte N18, Gn4
    .byte VOL, 64
    .byte N06, Fn3
    .byte N05, Fs3
    .byte VOL, 72
    .byte N18, Gn4
    .byte N18, Gn4
    .byte VOL, 24
    .byte N18, Gn4
    .byte VOL, 72
    .byte N18, Fn4
    .byte VOL, 24
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W03
    .byte VOL, 72
    .byte N18, En4
    .byte VOL, 64
    .byte N06, Dn5
    .byte VOL, 24
    .byte N05, Dn5
    .byte VOL, 64
    .byte W18
    .byte N06, Gn4
    .byte N05, Dn4
    .byte N06, As3
    .byte VOL, 24
    .byte N05, As3
    .byte VOL, 64
    .byte N06, Dn5
    .byte VOL, 24
    .byte N05, Dn5
    .byte W18
    .byte VOL, 64
    .byte N06, Dn4
    .byte VOL, 24
    .byte N05, Dn4
    .byte VOL, 72
    .byte N18, Gn4
    .byte VOL, 64
    .byte N06, Fn3
    .byte N05, Fs3
    .byte VOL, 72
    .byte N18, As4
    .byte VOL, 24
    .byte N24, As4
    .byte TIE, As4
    .byte W03
    .byte VOL, 72
    .byte N18, Cs5
    .byte VOL, 24
    .byte N18, Cs5
    .byte VOL, 72
    .byte N18, Gn4
    .byte VOL, 24
    .byte N18, Gn4
    .byte VOL, 72
    .byte N18, As3
    .byte VOL, 24
    .byte N18, As3
    .byte VOL, 64
    .byte N18, As3
    .byte VOL, 24
    .byte N24, As3
    .byte TIE, As3
    .byte W03
    .byte W18
    .byte VOL, 64
    .byte N06, Dn4
    .byte VOL, 24
    .byte N05, Dn4
    .byte VOL, 72
    .byte N18, Gn4
    .byte VOL, 64
    .byte N06, Fn3
    .byte N05, Fs3
    .byte VOL, 72
    .byte N18, Gn4
    .byte N18, Gn4
    .byte VOL, 24
    .byte N18, Gn4
    .byte VOL, 72
    .byte N18, Fn4
    .byte VOL, 24
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W03
    .byte VOL, 72
    .byte N18, Dn4
    .byte VOL, 64
    .byte N06, Gn5
    .byte VOL, 24
    .byte N05, Gn5
    .byte W18
    .byte VOL, 64
    .byte N06, Gn3
    .byte VOL, 24
    .byte N05, Gn3
    .byte VOL, 64
    .byte N06, Dn4
    .byte VOL, 24
    .byte N05, Dn4
    .byte W18
    .byte W18
    .byte VOL, 64
    .byte N06, Dn4
    .byte VOL, 24
    .byte N05, Dn4
    .byte VOL, 72
    .byte N18, Gn4
    .byte VOL, 64
    .byte N06, Fn3
    .byte N05, Fs3
    .byte VOL, 72
    .byte N18, Cs5
    .byte VOL, 24
    .byte N24, Cs5
    .byte TIE, Cs5
    .byte W03
    .byte VOL, 72
    .byte N18, Cn5
    .byte VOL, 24
    .byte N18, Cn5
    .byte VOL, 72
    .byte N18, Gn4
    .byte VOL, 24
    .byte N18, Gn4
    .byte VOL, 64
    .byte N06, Fn4
    .byte VOL, 24
    .byte N05, Fn4
    .byte VOL, 64
    .byte W18
    .byte N18, Dn3
    .byte N18, Ds3
    .byte N18, En3
    .byte GOTO
    .word mus_tcg_club3_1_mainloop1

mus_tcg_club3_2:
	.byte KEYSH, mus_tcg_club3_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
mus_tcg_club3_2_mainloop1:
    .byte VOL, 72
    .byte W44
    .byte W01
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W03
    .byte VOL, 24
    .byte N18, Gn3
    .byte VOL, 72
    .byte N18, Cn4
    .byte VOL, 24
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W03
    .byte VOL, 72
    .byte N96, As3
    .byte TIE, As3
    .byte W84
    .byte VOL, 24
    .byte N44, As3
    .byte TIE, As3
    .byte W01
    .byte W44
    .byte W01
    .byte VOL, 72
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W03
    .byte VOL, 24
    .byte N18, Gn3
    .byte VOL, 72
    .byte N06, Cn4
    .byte N05, Cs4
    .byte N18, Cn4
    .byte VOL, 24
    .byte N18, Cn4
    .byte VOL, 72
    .byte N96, As3
    .byte TIE, As3
    .byte W84
    .byte VOL, 24
    .byte N44, As3
    .byte TIE, As3
    .byte W01
    .byte VOL, 72
    .byte W44
    .byte W01
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W03
    .byte VOL, 24
    .byte N18, Gn3
    .byte VOL, 72
    .byte N18, Cn4
    .byte VOL, 24
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W03
    .byte VOL, 72
    .byte N96, As3
    .byte TIE, As3
    .byte W84
    .byte VOL, 24
    .byte N44, As3
    .byte TIE, As3
    .byte W01
    .byte W44
    .byte W01
    .byte VOL, 72
    .byte N24, Gn3
    .byte TIE, Gn3
    .byte W03
    .byte VOL, 24
    .byte N18, Gn3
    .byte VOL, 72
    .byte N06, Cn4
    .byte N05, Cs4
    .byte N18, Cn4
    .byte VOL, 24
    .byte N18, Cn4
    .byte VOL, 72
    .byte N96, As3
    .byte TIE, As3
    .byte W84
    .byte VOL, 24
    .byte N44, As3
    .byte TIE, As3
    .byte W01
    .byte VOICE, 5
    .byte VOL, 72
    .byte N18, Gn3
    .byte N18, Dn4
    .byte N18, Dn5
    .byte N18, Dn4
    .byte N18, Cs5
    .byte N18, Cn5
    .byte N18, Dn4
    .byte N18, As4
    .byte N18, Dn4
    .byte N18, Gn3
    .byte N18, As4
    .byte N06, Fn3
    .byte N05, Fs3
    .byte N18, Gn3
    .byte N18, En4
    .byte N18, Fn3
    .byte N18, Fs3
    .byte N18, Gn3
    .byte N18, Dn4
    .byte N18, Dn5
    .byte N18, Dn4
    .byte N18, Fn5
    .byte N18, En5
    .byte N18, Dn4
    .byte N18, Gn5
    .byte N18, Gn3
    .byte N18, Cs5
    .byte N18, Cn5
    .byte N18, Gn3
    .byte N18, As3
    .byte N18, Cn4
    .byte N18, Fn3
    .byte N18, Fs3
    .byte N18, Gn3
    .byte N18, Dn4
    .byte N18, Dn5
    .byte N18, Dn4
    .byte N18, Cs5
    .byte N18, Cn5
    .byte N18, Dn4
    .byte N18, As4
    .byte N18, Dn4
    .byte N18, Gn3
    .byte N18, As4
    .byte N06, Fn3
    .byte N05, Fs3
    .byte N18, Gn3
    .byte N18, As3
    .byte N18, Fn3
    .byte N18, Fs3
    .byte N18, Gn3
    .byte N18, Dn4
    .byte N18, Dn5
    .byte N18, Dn4
    .byte N18, Fn5
    .byte N18, Dn4
    .byte N18, Ds4
    .byte N18, Gn5
    .byte N18, Gn3
    .byte N18, Cs5
    .byte N18, Cn5
    .byte N18, Gn3
    .byte N06, Gn4
    .byte VOL, 24
    .byte N05, Gn4
    .byte VOL, 64
    .byte N18, Cs4
    .byte N18, Cn4
    .byte N18, As3
    .byte VOL, 72
    .byte N18, Gn3
    .byte N18, Dn4
    .byte N18, Dn5
    .byte N18, Dn4
    .byte N18, Cs5
    .byte N18, Cn5
    .byte N18, Dn4
    .byte N18, As4
    .byte N18, Dn4
    .byte N18, Gn3
    .byte N18, As4
    .byte N06, Fn3
    .byte N05, Fs3
    .byte N18, Gn3
    .byte N18, En4
    .byte N18, Fn3
    .byte N18, Fs3
    .byte N18, Gn3
    .byte N18, Dn4
    .byte N18, Dn5
    .byte N18, Dn4
    .byte N18, Fn5
    .byte N18, En5
    .byte N18, Dn4
    .byte N18, Gn5
    .byte N18, Gn3
    .byte N18, Cs5
    .byte N18, Cn5
    .byte N18, Gn3
    .byte N18, As3
    .byte N18, Cn4
    .byte N18, Fn3
    .byte N18, Fs3
    .byte N18, Gn3
    .byte N18, Dn4
    .byte N18, Dn5
    .byte N18, Dn4
    .byte N18, Cs5
    .byte N18, Cn5
    .byte N18, Dn4
    .byte N18, As4
    .byte N18, Dn4
    .byte N18, Gn3
    .byte N18, As4
    .byte N06, Fn3
    .byte N05, Fs3
    .byte N18, Gn3
    .byte N18, Dn4
    .byte N18, Fn3
    .byte N18, Fs3
    .byte N18, Gn3
    .byte N18, Dn4
    .byte N18, Dn5
    .byte N18, Dn4
    .byte N18, Fn5
    .byte N18, Cs4
    .byte N18, Dn4
    .byte N18, Fs5
    .byte N18, Gn3
    .byte N18, Cs5
    .byte N18, Cn5
    .byte N18, Gn3
    .byte VOICE, 6
    .byte VOL, 56
    .byte N06, Gn5
    .byte N05, Cs5
    .byte N06, Cn5
    .byte N05, As4
    .byte N06, Gn4
    .byte N05, Cs4
    .byte N06, Cn4
    .byte N05, As3
    .byte VOICE, 5
    .byte VOL, 72
    .byte N18, Gn3
    .byte N18, Dn4
    .byte N18, Dn5
    .byte N18, Dn4
    .byte N18, Cs5
    .byte N18, Cn5
    .byte N18, Dn4
    .byte N18, As4
    .byte N18, Dn4
    .byte N18, Gn3
    .byte N18, As4
    .byte N06, Fn3
    .byte N05, Fs3
    .byte VOICE, 6
    .byte VOL, 56
    .byte N04, Gn5
    .byte VOL, 8
    .byte N03, Gn5
    .byte VOL, 56
    .byte N03, Dn6
    .byte VOL, 8
    .byte N03, Gn5
    .byte VOL, 56
    .byte N04, Gn6
    .byte VOL, 8
    .byte N03, Dn6
    .byte VOL, 56
    .byte N03, Dn6
    .byte VOL, 8
    .byte N03, Gn6
    .byte VOL, 56
    .byte N04, Gn5
    .byte VOL, 8
    .byte N03, Dn6
    .byte VOL, 56
    .byte N03, Dn6
    .byte VOL, 8
    .byte N03, Gn5
    .byte VOL, 56
    .byte N04, Gn6
    .byte VOL, 8
    .byte N03, Dn6
    .byte VOL, 56
    .byte N03, Dn6
    .byte VOL, 8
    .byte N03, Gn6
    .byte VOICE, 5
    .byte VOL, 72
    .byte N18, Gn3
    .byte N18, Dn4
    .byte N18, Dn5
    .byte N18, Dn4
    .byte N18, Fn5
    .byte N18, En5
    .byte N18, Dn4
    .byte N18, Gn5
    .byte N18, Gn3
    .byte N18, Cs5
    .byte N18, Cn5
    .byte N18, Gn3
    .byte VOICE, 6
    .byte VOL, 56
    .byte N06, Gn6
    .byte N05, Cs6
    .byte N06, Cn6
    .byte N05, As5
    .byte N06, Gn5
    .byte N05, Cs5
    .byte N06, Cn5
    .byte N05, As4
    .byte VOICE, 5
    .byte VOL, 72
    .byte N18, Gn3
    .byte N18, Dn4
    .byte N18, Dn5
    .byte N18, Dn4
    .byte N18, Cs5
    .byte N18, Cn5
    .byte N18, Dn4
    .byte N18, As4
    .byte N18, Dn4
    .byte N18, Gn3
    .byte N18, As4
    .byte N06, Fn3
    .byte N05, Fs3
    .byte N18, Gn3
    .byte N18, As3
    .byte N18, Fn3
    .byte N18, Fs3
    .byte N18, Gn3
    .byte N18, Dn4
    .byte N18, Dn5
    .byte N18, Dn4
    .byte N18, Fn5
    .byte N18, Dn4
    .byte N18, Ds4
    .byte N18, Gn5
    .byte N18, Gn3
    .byte N18, Cs5
    .byte N18, Cn5
    .byte N18, Gn3
    .byte N06, Gn4
    .byte VOL, 24
    .byte N05, Gn4
    .byte VOL, 64
    .byte N18, Cs4
    .byte N18, Cn4
    .byte N18, As3
    .byte VOL, 72
    .byte N18, Gn3
    .byte N18, Dn4
    .byte N18, Dn5
    .byte N18, Dn4
    .byte N18, Cs5
    .byte N18, Cn5
    .byte N18, Dn4
    .byte N18, As4
    .byte N18, Dn4
    .byte N18, Gn3
    .byte N18, As4
    .byte N06, Fn3
    .byte N05, Fs3
    .byte VOICE, 6
    .byte VOL, 56
    .byte N04, Gn5
    .byte VOL, 8
    .byte N03, Gn5
    .byte VOL, 56
    .byte N03, Dn6
    .byte VOL, 8
    .byte N03, Gn5
    .byte VOL, 56
    .byte N04, Gn6
    .byte VOL, 8
    .byte N03, Dn6
    .byte VOL, 56
    .byte N03, Dn6
    .byte VOL, 8
    .byte N03, Gn6
    .byte VOL, 56
    .byte N04, Gn5
    .byte VOL, 8
    .byte N03, Dn6
    .byte VOL, 56
    .byte N03, Dn6
    .byte VOL, 8
    .byte N03, Gn5
    .byte VOL, 56
    .byte N04, Gn6
    .byte VOL, 8
    .byte N03, Dn6
    .byte VOL, 56
    .byte N03, Dn6
    .byte VOL, 8
    .byte N03, Gn6
    .byte VOICE, 5
    .byte VOL, 72
    .byte N18, Gn3
    .byte N18, Dn4
    .byte N18, Dn5
    .byte N18, Dn4
    .byte N18, Fn5
    .byte N18, En5
    .byte N18, Dn4
    .byte N18, Gn5
    .byte N18, Gn3
    .byte N18, Cs5
    .byte N18, Cn5
    .byte N18, Gn3
    .byte VOICE, 6
    .byte VOL, 56
    .byte N06, Gn6
    .byte N05, Cs6
    .byte N06, Cn6
    .byte N05, As5
    .byte N06, Gn5
    .byte N05, Cs5
    .byte N06, Cn5
    .byte N05, As4
    .byte VOICE, 5
    .byte VOL, 72
    .byte N18, Gn3
    .byte N18, Dn4
    .byte N18, Dn5
    .byte N18, Dn4
    .byte N18, Cs5
    .byte N18, Cn5
    .byte N18, Dn4
    .byte N18, As4
    .byte N18, Dn4
    .byte N18, Gn3
    .byte N18, As4
    .byte N06, Fn3
    .byte N05, Fs3
    .byte N18, Gn3
    .byte N18, Dn4
    .byte N18, Fn3
    .byte N18, Fs3
    .byte N18, Gn3
    .byte N18, Dn4
    .byte N18, Dn5
    .byte N18, Dn4
    .byte N18, Fn5
    .byte N18, Cn4
    .byte N18, Cs4
    .byte N18, Fs5
    .byte N18, Gn3
    .byte N18, Cs5
    .byte N18, Cn5
    .byte N18, As4
    .byte VOICE, 6
    .byte VOL, 56
    .byte N06, Gn5
    .byte N05, Cs5
    .byte N06, Cn5
    .byte N05, As4
    .byte N06, Gn4
    .byte N05, Cs4
    .byte N06, Cn4
    .byte N05, As3
    .byte GOTO
    .word mus_tcg_club3_2_mainloop1

mus_tcg_club3_3:
	.byte KEYSH, mus_tcg_club3_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte VOL, 16
    .byte VOICE, 9
    .byte N18, Gn2
    .byte W18
    .byte N96, Gn2
    .byte TIE, Gn2
    .byte W36
    .byte W03
    .byte W18
    .byte N18, Fn3
    .byte W24
    .byte W03
    .byte N18, Gn3
    .byte W24
    .byte W03
    .byte N18, Gn2
    .byte W18
    .byte N36, En2
    .byte N18, Fn2
    .byte W18
    .byte N18, Fs2
    .byte W18
    .byte N18, Gn2
    .byte W18
    .byte N96, Gn2
    .byte TIE, Gn2
    .byte W36
    .byte W03
    .byte W18
    .byte N18, Fn3
    .byte W24
    .byte W03
    .byte N18, Gn3
    .byte W24
    .byte W03
    .byte N18, Gn2
    .byte W18
    .byte N36, En2
    .byte N18, Fn2
    .byte W18
    .byte N18, Fs2
    .byte W18
    .byte N18, Gn2
    .byte W18
    .byte N96, Gn2
    .byte TIE, Gn2
    .byte W36
    .byte W03
    .byte W18
    .byte N18, Fn3
    .byte W24
    .byte W03
    .byte N18, Gn3
    .byte W24
    .byte W03
    .byte N18, Gn2
    .byte W18
    .byte N36, En2
    .byte N18, Fn2
    .byte W18
    .byte N18, Fs2
    .byte W18
    .byte N18, Gn2
    .byte W18
    .byte N96, Gn2
    .byte TIE, Gn2
    .byte W36
    .byte W03
    .byte W18
    .byte N18, Fn3
    .byte W24
    .byte W03
    .byte N18, Gn3
    .byte W24
    .byte W03
    .byte N18, Gn2
    .byte W18
    .byte N36, En2
    .byte N18, Fn2
    .byte W18
    .byte N18, Fs2
    .byte W18
    .byte N18, Gn2
    .byte N18, Gn4
    .byte W18
    .byte N18, Gn2
    .byte N18, Fn3
    .byte N18, Gn3
    .byte W18
    .byte N18, Gn2
    .byte W18
    .byte N18, Gn3
    .byte W18
    .byte N18, Gn5
    .byte W18
    .byte N18, En2
    .byte N18, Fn2
    .byte N18, Gn5
    .byte N18, Gn2
    .byte N18, Gn4
    .byte W18
    .byte N18, Gn2
    .byte N18, Fn3
    .byte N18, Gn3
    .byte W18
    .byte N18, Gn2
    .byte W18
    .byte N18, Gn3
    .byte W18
    .byte N18, Fn4
    .byte W18
    .byte N18, En4
    .byte N18, Fn2
    .byte N18, Fs2
    .byte N18, Ds2
    .byte N18, Gn4
    .byte W18
    .byte N18, Ds2
    .byte N18, Dn3
    .byte N18, Ds3
    .byte W18
    .byte N18, Ds2
    .byte W18
    .byte N18, Ds3
    .byte W18
    .byte N18, Gn5
    .byte W18
    .byte N18, Cn2
    .byte N18, Cs2
    .byte N18, Gn5
    .byte N18, Ds2
    .byte N18, Gn4
    .byte W18
    .byte N18, Ds2
    .byte N18, Dn3
    .byte N18, Ds3
    .byte W18
    .byte N18, Ds2
    .byte W18
    .byte N18, Ds3
    .byte W18
    .byte N18, Fn4
    .byte W18
    .byte N18, Dn3
    .byte N18, Ds3
    .byte N18, En3
    .byte N18, Cn2
    .byte N18, Gn4
    .byte W18
    .byte N18, Cn2
    .byte N18, As2
    .byte N18, Cn3
    .byte W18
    .byte N18, Cn2
    .byte W18
    .byte N18, Cn3
    .byte W18
    .byte N18, Gn5
    .byte W18
    .byte N18, An2
    .byte N18, As2
    .byte N18, Gn5
    .byte N18, Cn2
    .byte N18, Gn4
    .byte W18
    .byte N18, Cn2
    .byte N18, As2
    .byte N18, Cn3
    .byte W18
    .byte N18, Cn2
    .byte W18
    .byte N18, Cn3
    .byte W18
    .byte N18, Fn4
    .byte W18
    .byte N18, En4
    .byte N18, As2
    .byte N18, Bn2
    .byte N18, Dn2
    .byte N18, Gn4
    .byte W18
    .byte N18, Dn2
    .byte N18, Cn3
    .byte N18, Dn3
    .byte W18
    .byte N18, Dn2
    .byte W18
    .byte N18, Dn3
    .byte W18
    .byte N18, Cn5
    .byte W18
    .byte N18, As3
    .byte N18, Cn2
    .byte N18, Cs2
    .byte N18, Dn2
    .byte N18, Gn4
    .byte W18
    .byte N18, Dn2
    .byte N18, Cn3
    .byte N18, Dn3
    .byte W18
    .byte N18, Dn2
    .byte W18
    .byte N18, Fn2
    .byte W18
    .byte N18, As3
    .byte W18
    .byte N18, As2
    .byte N18, Bn2
    .byte N18, Cn3
    .byte N18, Gn2
    .byte N18, Gn4
    .byte W18
    .byte N18, Gn2
    .byte N18, Fn3
    .byte N18, Gn3
    .byte W18
    .byte N18, Gn2
    .byte W18
    .byte N18, Gn3
    .byte W18
    .byte N18, Gn5
    .byte W18
    .byte N18, En2
    .byte N18, Fn2
    .byte N18, Gn5
    .byte N18, Gn2
    .byte N18, Gn4
    .byte W18
    .byte N18, Gn2
    .byte N18, Fn3
    .byte N18, Gn3
    .byte W18
    .byte N18, Gn2
    .byte W18
    .byte N18, Gn3
    .byte W18
    .byte N18, Fn4
    .byte W18
    .byte N18, En4
    .byte N18, Fn2
    .byte N18, Fs2
    .byte N18, Ds2
    .byte N18, Gn4
    .byte W18
    .byte N18, Ds2
    .byte N18, Dn3
    .byte N18, Ds3
    .byte W18
    .byte N18, Ds2
    .byte W18
    .byte N18, Ds3
    .byte W18
    .byte N18, Gn5
    .byte W18
    .byte N18, Cn2
    .byte N18, Cs2
    .byte N18, Gn5
    .byte N18, Ds2
    .byte N18, Gn4
    .byte W18
    .byte N18, Ds2
    .byte N18, Dn3
    .byte N18, Ds3
    .byte W18
    .byte N18, Ds2
    .byte W18
    .byte N18, Ds3
    .byte W18
    .byte N18, Fn4
    .byte W18
    .byte N18, Dn3
    .byte N18, Ds3
    .byte N18, En3
    .byte N18, Cn2
    .byte N18, Gn4
    .byte W18
    .byte N18, Cn2
    .byte N18, As2
    .byte N18, Cn3
    .byte W18
    .byte N18, Cn2
    .byte W18
    .byte N18, Cn3
    .byte W18
    .byte N18, Gn5
    .byte W18
    .byte N18, An2
    .byte N18, As2
    .byte N18, Gn5
    .byte N18, Cn2
    .byte N18, Gn4
    .byte W18
    .byte N18, Cn2
    .byte N18, As2
    .byte N18, Cn3
    .byte W18
    .byte N18, Cn2
    .byte W18
    .byte N18, Cn3
    .byte W18
    .byte N18, Fn4
    .byte W18
    .byte N18, En4
    .byte N18, As2
    .byte N18, Bn2
    .byte N18, Dn2
    .byte N18, Gn4
    .byte W18
    .byte N18, Dn2
    .byte N18, Cn3
    .byte N18, Dn3
    .byte W18
    .byte N18, Dn2
    .byte W18
    .byte N18, Dn3
    .byte W18
    .byte N18, Cn5
    .byte W18
    .byte N18, As3
    .byte N18, Cn2
    .byte N18, Cs2
    .byte N18, Dn2
    .byte N18, Gn4
    .byte W18
    .byte N18, Dn2
    .byte N18, Cn3
    .byte N18, Dn3
    .byte W18
    .byte N18, Dn2
    .byte W18
    .byte N18, Fn2
    .byte W18
    .byte N18, As3
    .byte W18
    .byte N18, As2
    .byte N18, Bn2
    .byte N18, Cn3
    .byte FINE

mus_tcg_club3_4:
	.byte KEYSH, mus_tcg_club3_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
mus_tcg_club3_4_mainloop1:
    .byte N24, Cn2
    .byte TIE, Cn2
    .byte W03
    .byte N24, Fn2
    .byte TIE, Fn2
    .byte W03
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Gn2
    .byte N18, Cn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N24, Gn2
    .byte TIE, Gn2
    .byte W03
    .byte N24, Cn2
    .byte TIE, Cn2
    .byte W03
    .byte N24, Fn2
    .byte TIE, Fn2
    .byte W03
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Gn2
    .byte N18, Cn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N24, Cn2
    .byte TIE, Cn2
    .byte W03
    .byte N24, Fn2
    .byte TIE, Fn2
    .byte W03
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Gn2
    .byte N18, Cn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N24, Gn2
    .byte TIE, Gn2
    .byte W03
    .byte N24, Cn2
    .byte TIE, Cn2
    .byte W03
    .byte N24, Fn2
    .byte TIE, Fn2
    .byte W03
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Gn2
    .byte N18, Cn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N24, Cn2
    .byte TIE, Cn2
    .byte W03
    .byte N24, Fn2
    .byte TIE, Fn2
    .byte W03
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Gn2
    .byte N18, Cn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N24, Gn2
    .byte TIE, Gn2
    .byte W03
    .byte N24, Cn2
    .byte TIE, Cn2
    .byte W03
    .byte N24, Fn2
    .byte TIE, Fn2
    .byte W03
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Gn2
    .byte N18, Cn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N24, Cn2
    .byte TIE, Cn2
    .byte W03
    .byte N24, Fn2
    .byte TIE, Fn2
    .byte W03
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Gn2
    .byte N18, Cn2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N24, Gn2
    .byte TIE, Gn2
    .byte W03
    .byte N24, Cn2
    .byte TIE, Cn2
    .byte W03
    .byte N24, Fn2
    .byte TIE, Fn2
    .byte W03
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N18, Fn2
    .byte N18, Dn2
    .byte N18, Fn2
    .byte N18, Cn2
    .byte N18, Gn2
    .byte N18, Cn2
    .byte N18, Dn2
    .byte N06, Fn2
    .byte N05, Dn2
    .byte N18, Dn2
    .byte N18, Dn2
    .byte GOTO
    .word mus_tcg_club3_4_mainloop1

@******************************************************@
	.align 2

mus_tcg_club3:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_club3_pri	@ Priority
	.byte mus_tcg_club3_rev	@ Reverb

	.word mus_tcg_club3_grp

	.word mus_tcg_club3_1
	.word mus_tcg_club3_2
	.word mus_tcg_club3_3
	.word mus_tcg_club3_4

	.end
