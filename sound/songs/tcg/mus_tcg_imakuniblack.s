	.include "MPlayDef.s"

	.equ mus_tcg_imakuniblack_grp, voicegroup_tcg_gbc
	.equ mus_tcg_imakuniblack_pri, 0
	.equ mus_tcg_imakuniblack_rev, reverb_set+50
	.equ mus_tcg_imakuniblack_mvl, 80
	.equ mus_tcg_imakuniblack_key, 0
	.equ mus_tcg_imakuniblack_tbs, 1

	.section .rodata
	.global mus_tcg_imakuniblack
	.align 2

mus_tcg_imakuniblack_1:
	.byte KEYSH, mus_tcg_imakuniblack_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
    .byte VOICE, 1
    .byte VOL, 80
    .byte W66
    .byte W16
    .byte N08, Cs4
    .byte W09
    .byte W16
    .byte N08, Cs4
    .byte W09
    .byte W96
    .byte W03
    .byte N32, Cs4
    .byte TIE, Cs4
    .byte W01
    .byte W66
    .byte W16
    .byte N08, Cs4
    .byte W09
    .byte W16
    .byte N08, Cs4
    .byte W09
    .byte W96
    .byte W03
    .byte N32, Cs4
    .byte TIE, Cs4
    .byte W01
    .byte W66
    .byte W16
    .byte N08, Cs4
    .byte W09
    .byte W16
    .byte N08, Cs4
    .byte W09
    .byte W96
    .byte W03
    .byte N32, Cs4
    .byte TIE, Cs4
    .byte W01
    .byte W66
    .byte W16
    .byte N08, Cs4
    .byte W09
    .byte W16
    .byte N08, Cs4
    .byte W09
    .byte W96
    .byte W03
    .byte N32, Cs4
    .byte TIE, Cs4
    .byte W01
    .byte W66
    .byte W16
    .byte N08, Cs4
    .byte W09
    .byte W16
    .byte N08, Cs4
    .byte W09
    .byte W96
    .byte W03
    .byte N32, Cs4
    .byte TIE, Cs4
    .byte W01
    .byte W66
    .byte W16
    .byte N08, Cs4
    .byte W09
    .byte W16
    .byte N08, Cs4
    .byte W09
    .byte W96
    .byte W03
    .byte N32, Cs4
    .byte TIE, Cs4
    .byte W01
    .byte W32
    .byte W01
    .byte N08, Cn4
    .byte W09
    .byte W32
    .byte W01
    .byte N08, Cn4
    .byte W09
    .byte W16
    .byte N08, Cn4
    .byte W09
    .byte W32
    .byte W01
    .byte N08, Cn4
    .byte W09
    .byte W16
    .byte W32
    .byte W01
    .byte N32, Cn4
    .byte TIE, Cn4
    .byte W01
    .byte W32
    .byte W01
    .byte N08, Cn4
    .byte W09
    .byte W32
    .byte W01
    .byte N08, Cn4
    .byte W09
    .byte W16
    .byte N08, Cn4
    .byte W09
    .byte W32
    .byte W01
    .byte N08, Cn4
    .byte W09
    .byte W16
    .byte W32
    .byte W01
    .byte N32, Cn4
    .byte TIE, Cn4
    .byte W01
    .byte W66
    .byte W16
    .byte N08, Cs4
    .byte W09
    .byte W16
    .byte N08, Cs4
    .byte W09
    .byte W96
    .byte W03
    .byte N32, Cs4
    .byte TIE, Cs4
    .byte W01
    .byte W66
    .byte W16
    .byte N08, Cs4
    .byte W09
    .byte W16
    .byte N08, Cs4
    .byte W09
    .byte W96
    .byte W03
    .byte N32, Cs4
    .byte TIE, Cs4
    .byte W01
    .byte N24, Fn3
    .byte N09, Fn4
    .byte N08, Ds4
    .byte W09
    .byte W16
    .byte N08, Gs4
    .byte N09, An4
    .byte N08, Fn4
    .byte N09, Ds4
    .byte W32
    .byte W01
    .byte N24, Ds3
    .byte N09, Ds4
    .byte N08, Cs4
    .byte W09
    .byte W16
    .byte N08, Fs4
    .byte N09, Gn4
    .byte N08, Ds4
    .byte N09, Cs4
    .byte W32
    .byte W01
    .byte N08, Dn4
    .byte W09
    .byte W16
    .byte W16
    .byte N08, Dn4
    .byte W09
    .byte W16
    .byte W16
    .byte N08, Dn4
    .byte W09
    .byte W16
    .byte W16
    .byte N08, Dn4
    .byte W09
    .byte W16
    .byte W16
    .byte N08, Dn4
    .byte W09
    .byte W16
    .byte N24, Dn4
    .byte W09
    .byte FINE

mus_tcg_imakuniblack_2:
	.byte KEYSH, mus_tcg_imakuniblack_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
    .byte VOICE, 6
    .byte VOL, 80
mus_tcg_imakuniblack_2_mainloop1:
    .byte W32
    .byte W01
    .byte W32
    .byte W01
    .byte W32
    .byte W01
    .byte W32
    .byte W01
    .byte W32
    .byte W01
    .byte W32
    .byte W01
    .byte W32
    .byte W01
    .byte W32
    .byte W01
    .byte W32
    .byte W01
    .byte W32
    .byte W01
    .byte W32
    .byte W01
    .byte W32
    .byte W01
    .byte W32
    .byte W01
    .byte W32
    .byte W01
    .byte W32
    .byte W01
    .byte W32
    .byte W01
    .byte N08, Cs5
    .byte W16
    .byte N04, Cs5
    .byte N03, Dn5
    .byte N04, Cs5
    .byte N16, As4
    .byte N16, Bn4
    .byte N08, Dn5
    .byte W09
    .byte W48
    .byte W02
    .byte W16
    .byte W16
    .byte N08, Dn5
    .byte W09
    .byte N08, En5
    .byte W09
    .byte N24, Fn5
    .byte N04, En5
    .byte N03, Fn5
    .byte N04, En5
    .byte N08, Dn5
    .byte W09
    .byte N08, Cs5
    .byte W09
    .byte N16, Dn5
    .byte N08, Bn4
    .byte W09
    .byte N08, Gn4
    .byte W09
    .byte N96, Fn4
    .byte TIE, Fn4
    .byte W11
    .byte W09
    .byte W96
    .byte W03
    .byte N08, Cs5
    .byte W16
    .byte N04, Cs5
    .byte N03, Dn5
    .byte N04, Cs5
    .byte N16, As4
    .byte N16, Bn4
    .byte N08, Dn5
    .byte W09
    .byte W48
    .byte W02
    .byte W16
    .byte W16
    .byte N08, Dn5
    .byte W09
    .byte N08, En5
    .byte W09
    .byte N24, Fn5
    .byte N04, En5
    .byte N03, Fn5
    .byte N04, En5
    .byte N08, Dn5
    .byte W09
    .byte N08, Cs5
    .byte W09
    .byte N08, Dn5
    .byte W09
    .byte N08, Gn4
    .byte W09
    .byte N08, Gn5
    .byte W09
    .byte N96, Fn5
    .byte TIE, Fn5
    .byte W11
    .byte W09
    .byte W96
    .byte W03
    .byte N08, En5
    .byte W16
    .byte N04, En5
    .byte N03, Cn5
    .byte N04, En5
    .byte N16, Cn5
    .byte N16, Gs4
    .byte N08, An4
    .byte W09
    .byte W48
    .byte W16
    .byte W16
    .byte N08, En5
    .byte W09
    .byte N08, Fs5
    .byte W09
    .byte N24, Gn5
    .byte N04, Fs5
    .byte N03, Gn5
    .byte N04, Fs5
    .byte N08, En5
    .byte W09
    .byte N08, Ds5
    .byte W09
    .byte N16, En5
    .byte N08, Cn5
    .byte W09
    .byte N08, Gs4
    .byte W09
    .byte N96, Fs4
    .byte TIE, Fs4
    .byte W16
    .byte W96
    .byte W03
    .byte N08, Cs5
    .byte W16
    .byte N04, Cs5
    .byte N03, Dn5
    .byte N04, Cs5
    .byte N16, As4
    .byte N16, Bn4
    .byte N08, Dn5
    .byte W09
    .byte W48
    .byte W02
    .byte W16
    .byte W16
    .byte N08, Dn5
    .byte W09
    .byte N08, En5
    .byte W09
    .byte N24, Fn5
    .byte N04, En5
    .byte N03, Fn5
    .byte N04, En5
    .byte N08, Dn5
    .byte W09
    .byte N08, Cs5
    .byte W09
    .byte N08, Dn5
    .byte W09
    .byte N08, Gn4
    .byte W09
    .byte N08, Gn5
    .byte W09
    .byte N96, Fn5
    .byte TIE, Fn5
    .byte W11
    .byte W09
    .byte W96
    .byte W03
    .byte N08, Fn4
    .byte W09
    .byte N08, Bn4
    .byte N09, Cn5
    .byte N08, Gs4
    .byte N09, An4
    .byte N08, Fn4
    .byte W09
    .byte N08, Bn4
    .byte N09, Cn5
    .byte N08, Gs4
    .byte N09, An4
    .byte N32, Fn4
    .byte TIE, Fn4
    .byte W01
    .byte N08, Ds4
    .byte W09
    .byte N08, An4
    .byte N09, As4
    .byte N08, Fs4
    .byte N09, Gn4
    .byte N08, Ds4
    .byte W09
    .byte N08, An4
    .byte N09, As4
    .byte N08, Fs4
    .byte N09, Gn4
    .byte N32, Ds4
    .byte TIE, Ds4
    .byte W01
    .byte N08, Dn4
    .byte N09, An3
    .byte N08, Dn3
    .byte N09, An3
    .byte N08, Dn3
    .byte N09, An3
    .byte N08, Dn4
    .byte N09, An3
    .byte N08, Dn3
    .byte N09, An3
    .byte N08, Dn3
    .byte N09, An3
    .byte N08, Dn4
    .byte N09, An3
    .byte N08, Dn3
    .byte N09, An3
    .byte N08, Dn3
    .byte N09, An3
    .byte N08, Dn4
    .byte N09, An3
    .byte N08, Dn3
    .byte N09, An3
    .byte N08, Dn3
    .byte N09, An3
    .byte N08, Dn4
    .byte N09, An3
    .byte N08, Dn3
    .byte N09, An3
    .byte N32, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte GOTO
    .word mus_tcg_imakuniblack_2_mainloop1

mus_tcg_imakuniblack_3:
	.byte KEYSH, mus_tcg_imakuniblack_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte VOL, 16
    .byte VOICE, 9
mus_tcg_imakuniblack_3_mainloop1:
    .byte N18, Gn2
    .byte W18
    .byte N08, Gn3
    .byte W09
    .byte N18, Cs3
    .byte N18, Dn3
    .byte N08, Dn4
    .byte W09
    .byte W16
    .byte N08, Dn4
    .byte W09
    .byte W18
    .byte N18, Gn2
    .byte N08, Gn3
    .byte W09
    .byte N18, Cs3
    .byte N18, Dn3
    .byte W18
    .byte N24, Dn4
    .byte N04, Gn5
    .byte N03, Gn4
    .byte N04, Gn3
    .byte N18, Gn2
    .byte W18
    .byte N08, Gn3
    .byte W09
    .byte N18, Cs3
    .byte N18, Dn3
    .byte N08, Dn4
    .byte W09
    .byte W16
    .byte N08, Dn4
    .byte W09
    .byte W18
    .byte N18, Gn2
    .byte N08, Gn3
    .byte W09
    .byte N18, Cs3
    .byte N18, Dn3
    .byte W18
    .byte N32, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte N18, Gn2
    .byte W18
    .byte N08, Gn3
    .byte W09
    .byte N18, Cs3
    .byte N18, Dn3
    .byte N08, Dn4
    .byte W09
    .byte W16
    .byte N08, Dn4
    .byte W09
    .byte W18
    .byte N18, Gn2
    .byte N08, Gn3
    .byte W09
    .byte N18, Cs3
    .byte N18, Dn3
    .byte W18
    .byte N32, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte N18, Gn2
    .byte W18
    .byte N08, Gn3
    .byte W09
    .byte N18, Cs3
    .byte N18, Dn3
    .byte N08, Dn4
    .byte W09
    .byte W16
    .byte N08, Dn4
    .byte W09
    .byte W18
    .byte N18, Gn2
    .byte N08, Gn3
    .byte W09
    .byte N18, Cs3
    .byte N18, Dn3
    .byte W18
    .byte N32, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte N18, Gn2
    .byte W18
    .byte N08, Gn3
    .byte W09
    .byte N18, Cs3
    .byte N18, Dn3
    .byte N08, Dn4
    .byte W09
    .byte W16
    .byte N08, Dn4
    .byte W09
    .byte W18
    .byte N18, Gn2
    .byte N08, Gn3
    .byte W09
    .byte N18, Cs3
    .byte N18, Dn3
    .byte W18
    .byte N32, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte N18, Gn2
    .byte W18
    .byte N08, Gn3
    .byte W09
    .byte N18, Cs3
    .byte N18, Dn3
    .byte N08, Dn4
    .byte W09
    .byte W16
    .byte N08, Dn4
    .byte W09
    .byte W18
    .byte N18, Gn2
    .byte N08, Gn3
    .byte W09
    .byte N18, Cs3
    .byte N18, Dn3
    .byte W18
    .byte N32, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte N18, Cn3
    .byte W18
    .byte N08, En4
    .byte W09
    .byte N18, Gs3
    .byte N18, An3
    .byte N08, Ds4
    .byte W09
    .byte W16
    .byte N08, Ds4
    .byte W09
    .byte W18
    .byte N18, Cn3
    .byte N08, En4
    .byte W09
    .byte N18, Gs3
    .byte N18, An3
    .byte W18
    .byte N32, Ds4
    .byte TIE, Ds4
    .byte W01
    .byte N18, Cn3
    .byte W18
    .byte N08, En4
    .byte W09
    .byte N18, Gs3
    .byte N18, An3
    .byte N08, Ds4
    .byte W09
    .byte W16
    .byte N08, Ds4
    .byte W09
    .byte W18
    .byte N18, Cn3
    .byte N08, En4
    .byte W09
    .byte N18, Gs3
    .byte N18, An3
    .byte W18
    .byte N32, Ds4
    .byte TIE, Ds4
    .byte W01
    .byte N18, Gn2
    .byte W18
    .byte N08, Gn3
    .byte W09
    .byte N18, Cs3
    .byte N18, Dn3
    .byte N08, Dn4
    .byte W09
    .byte W16
    .byte N08, Dn4
    .byte W09
    .byte W18
    .byte N18, Gn2
    .byte N08, Gn3
    .byte W09
    .byte N18, Cs3
    .byte N18, Dn3
    .byte W18
    .byte N32, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte N18, Gn2
    .byte W18
    .byte N08, Gn3
    .byte W09
    .byte N18, Cs3
    .byte N18, Dn3
    .byte N08, Dn4
    .byte W09
    .byte W16
    .byte N08, Dn4
    .byte W09
    .byte W18
    .byte N18, Gn2
    .byte N08, Gn3
    .byte W09
    .byte N18, Cs3
    .byte N18, Dn3
    .byte W18
    .byte N32, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte N24, Fn2
    .byte N09, Fn3
    .byte N08, Ds3
    .byte W09
    .byte N08, Fn3
    .byte W09
    .byte N08, Gs3
    .byte N09, An3
    .byte N08, Fn3
    .byte N09, Ds3
    .byte N32, Fn3
    .byte TIE, Fn3
    .byte W01
    .byte N24, Ds2
    .byte N09, Ds3
    .byte N08, Cs3
    .byte W09
    .byte N08, Ds3
    .byte W09
    .byte N08, Fs3
    .byte N09, Gn3
    .byte N08, Ds3
    .byte N09, Cs3
    .byte N32, Ds3
    .byte TIE, Ds3
    .byte W01
    .byte N08, Cn4
    .byte W09
    .byte N08, Dn2
    .byte W09
    .byte N08, Dn2
    .byte W09
    .byte N08, Cn4
    .byte W09
    .byte N08, Dn2
    .byte W09
    .byte N08, Dn2
    .byte W09
    .byte N08, Cn4
    .byte W09
    .byte N08, Dn2
    .byte W09
    .byte N08, Dn2
    .byte W09
    .byte N08, Cn4
    .byte W09
    .byte N08, Dn2
    .byte W09
    .byte N08, Dn2
    .byte W09
    .byte N08, Cn4
    .byte W09
    .byte N08, Dn2
    .byte W09
    .byte N24, Cn4
    .byte N04, Gn5
    .byte N03, Gn4
    .byte N04, Gn3
    .byte GOTO
    .word mus_tcg_imakuniblack_3_mainloop1

mus_tcg_imakuniblack_4:
	.byte KEYSH, mus_tcg_imakuniblack_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N09, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Gn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N16, Dn2
    .byte N16, Dn2
    .byte N08, Fn2
    .byte N09, Dn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N09, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Gn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N16, Dn2
    .byte N16, Dn2
    .byte N08, Fn2
    .byte N09, Dn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N09, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Gn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N16, Dn2
    .byte N16, Dn2
    .byte N08, Fn2
    .byte N09, Dn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N09, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Gn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N16, Dn2
    .byte N16, Dn2
    .byte N08, Fn2
    .byte N09, Dn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N09, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Gn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N16, Dn2
    .byte N16, Dn2
    .byte N08, Fn2
    .byte N09, Dn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N09, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Gn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N16, Dn2
    .byte N16, Dn2
    .byte N08, Fn2
    .byte N09, Dn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N09, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Gn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N16, Dn2
    .byte N16, Dn2
    .byte N08, Fn2
    .byte N09, Dn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N09, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Gn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N16, Dn2
    .byte N16, Dn2
    .byte N08, Fn2
    .byte N09, Dn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N09, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Gn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N16, Dn2
    .byte N16, Dn2
    .byte N08, Fn2
    .byte N09, Dn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N09, Cn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N16, Gn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N16, Dn2
    .byte N16, Gn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N16, Dn2
    .byte N16, Dn2
    .byte N08, Fn2
    .byte N09, Dn2
    .byte N32, Bn2
    .byte TIE, Bn2
    .byte W01
    .byte N09, Dn2
    .byte N16, Dn2
    .byte N16, Dn2
    .byte N08, Dn2
    .byte N09, Dn2
    .byte N08, Dn2
    .byte N09, Dn2
    .byte N32, Bn2
    .byte TIE, Bn2
    .byte W01
    .byte N32, Bn2
    .byte TIE, Bn2
    .byte W01
    .byte N09, Dn2
    .byte N16, Dn2
    .byte N16, Dn2
    .byte N08, Dn2
    .byte N09, Dn2
    .byte N08, Dn2
    .byte N09, Dn2
    .byte N32, Bn2
    .byte TIE, Bn2
    .byte W01
    .byte N16, Dn2
    .byte N08, Fn2
    .byte N09, Dn2
    .byte N16, Gn2
    .byte N16, Dn2
    .byte N08, Fn2
    .byte N09, Dn2
    .byte N16, Gn2
    .byte N16, Dn2
    .byte N08, Fn2
    .byte N09, Dn2
    .byte N16, Gn2
    .byte N16, Dn2
    .byte N08, Fn2
    .byte N09, Dn2
    .byte N16, Gn2
    .byte N16, Dn2
    .byte N05, Fn2
    .byte N05, Fn2
    .byte N08, Dn2
    .byte N16, Dn2
    .byte N16, Dn2
    .byte FINE

@******************************************************@
	.align 2

mus_tcg_imakuniblack:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_imakuniblack_pri	@ Priority
	.byte mus_tcg_imakuniblack_rev	@ Reverb

	.word mus_tcg_imakuniblack_grp

	.word mus_tcg_imakuniblack_1
	.word mus_tcg_imakuniblack_2
	.word mus_tcg_imakuniblack_3
	.word mus_tcg_imakuniblack_4

	.end
