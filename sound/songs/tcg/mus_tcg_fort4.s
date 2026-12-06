	.include "MPlayDef.s"

	.equ mus_tcg_fort4_grp, voicegroup_tcg_gbc
	.equ mus_tcg_fort4_pri, 0
	.equ mus_tcg_fort4_rev, reverb_set+50
	.equ mus_tcg_fort4_mvl, 80
	.equ mus_tcg_fort4_key, 0
	.equ mus_tcg_fort4_tbs, 1

	.section .rodata
	.global mus_tcg_fort4
	.align 2

mus_tcg_fort4_1:
	.byte KEYSH, mus_tcg_fort4_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
    .byte VOL, 120
    .byte VOICE, 2
    .byte N06, Gn4
    .byte N06, Gn4
    .byte N07, Gn4
    .byte N40, Gn4
    .byte W96
    .byte W08
mus_tcg_fort4_1_mainloop1:
    .byte W96
    .byte W40
    .byte W96
    .byte W40
    .byte W96
    .byte W40
    .byte W08
    .byte W08
    .byte N08, An5
    .byte W08
    .byte N08, Dn6
    .byte N08, An5
    .byte N08, An5
    .byte N08, Dn6
    .byte N08, En6
    .byte N08, An5
    .byte N08, An5
    .byte N08, En6
    .byte N08, An6
    .byte N08, An5
    .byte N08, An5
    .byte N08, An6
    .byte W08
    .byte N08, An5
    .byte N08, An5
    .byte W08
    .byte N08, Dn6
    .byte N08, An5
    .byte N08, An5
    .byte N08, Dn6
    .byte N08, En6
    .byte N08, An5
    .byte N08, An5
    .byte N08, En6
    .byte N08, An6
    .byte N08, An5
    .byte N08, An5
    .byte N08, An6
    .byte W08
    .byte N08, An5
    .byte N08, An5
    .byte W08
    .byte N08, Dn6
    .byte N08, An5
    .byte N08, An5
    .byte N08, Dn6
    .byte N08, En6
    .byte N08, An5
    .byte N08, An5
    .byte N08, En6
    .byte N08, An6
    .byte N08, An5
    .byte N08, An5
    .byte N08, An6
    .byte W08
    .byte N08, An5
    .byte N08, An5
    .byte W08
    .byte N08, Dn6
    .byte N08, An5
    .byte N08, An5
    .byte N08, Dn6
    .byte N08, En6
    .byte N08, An5
    .byte N08, An5
    .byte N08, En6
    .byte N08, An6
    .byte N08, An5
    .byte N08, An5
    .byte N08, An6
    .byte W08
    .byte N08, An5
    .byte N08, Gs5
    .byte W08
    .byte N08, Dn6
    .byte N08, Gs5
    .byte N08, Bn5
    .byte N08, Dn6
    .byte N08, Fn6
    .byte N08, Bn5
    .byte N08, Dn6
    .byte N08, Fn6
    .byte N08, Gs6
    .byte N08, Dn6
    .byte N08, Fn6
    .byte N08, Gs6
    .byte W08
    .byte N08, Fn6
    .byte N08, Gs5
    .byte W08
    .byte N08, Dn6
    .byte N08, Gs5
    .byte N08, Bn5
    .byte N08, Dn6
    .byte N08, Fn6
    .byte N08, Bn5
    .byte N08, Dn6
    .byte N08, Fn6
    .byte N08, Gs6
    .byte N08, Dn6
    .byte N08, Fn6
    .byte N08, Gs6
    .byte W08
    .byte N08, Fn6
    .byte N08, Gs5
    .byte W08
    .byte N08, Dn6
    .byte N08, Gs5
    .byte N08, Bn5
    .byte N08, Dn6
    .byte N08, Fn6
    .byte N08, Bn5
    .byte N08, Dn6
    .byte N08, Fn6
    .byte N08, Gs6
    .byte N08, Dn6
    .byte N08, Fn6
    .byte N08, Gs6
    .byte W08
    .byte N08, Fn6
    .byte N08, Gs5
    .byte W08
    .byte N08, Dn6
    .byte N08, Gs5
    .byte N08, Bn5
    .byte N08, Dn6
    .byte N08, Fn6
    .byte N08, Bn5
    .byte N08, Dn6
    .byte N08, Fn6
    .byte N08, Gs6
    .byte N08, Dn6
    .byte N08, Fn6
    .byte N08, Gs6
    .byte W08
    .byte N08, Fn6
    .byte N08, Gn5
    .byte W08
    .byte N08, Ds6
    .byte N08, Gn5
    .byte N08, As5
    .byte N08, Ds6
    .byte N08, Fn6
    .byte N08, As5
    .byte N08, Ds6
    .byte N08, Fn6
    .byte N08, As6
    .byte N08, Ds6
    .byte N08, Fn6
    .byte N08, As6
    .byte W08
    .byte N08, Fn6
    .byte N08, Gn5
    .byte W08
    .byte N08, Ds6
    .byte N08, Gn5
    .byte N08, As5
    .byte N08, Ds6
    .byte N08, Fn6
    .byte N08, As5
    .byte N08, Ds6
    .byte N08, Fn6
    .byte N08, As6
    .byte N08, Ds6
    .byte N08, Fn6
    .byte N08, As6
    .byte W08
    .byte N08, Fn6
    .byte N08, Gn5
    .byte W08
    .byte N08, Ds6
    .byte N08, Gn5
    .byte N08, As5
    .byte N08, Ds6
    .byte N08, Fn6
    .byte N08, As5
    .byte N08, Ds6
    .byte N08, Fn6
    .byte N08, As6
    .byte N08, Ds6
    .byte N08, Fn6
    .byte N08, As6
    .byte W08
    .byte N08, Fn6
    .byte N08, Gn5
    .byte W08
    .byte N08, Ds6
    .byte N08, Gn5
    .byte N08, As5
    .byte N08, Ds6
    .byte N08, Fn6
    .byte N08, As5
    .byte N08, Ds6
    .byte N08, Fn6
    .byte N08, As6
    .byte N08, Ds6
    .byte N08, Fn6
    .byte N08, As6
    .byte W08
    .byte N08, Fn6
    .byte N08, An5
    .byte W08
    .byte N08, Dn6
    .byte N08, An5
    .byte N08, An5
    .byte N08, Dn6
    .byte N08, En6
    .byte N08, An5
    .byte N08, An5
    .byte N08, En6
    .byte N08, An6
    .byte N08, An5
    .byte N08, An5
    .byte N08, An6
    .byte W08
    .byte N08, An5
    .byte N08, An5
    .byte W08
    .byte N08, Dn6
    .byte N08, An5
    .byte N08, An5
    .byte N08, Dn6
    .byte N08, En6
    .byte N08, An5
    .byte N08, An5
    .byte N08, En6
    .byte N08, An6
    .byte N08, An5
    .byte N08, An5
    .byte N08, An6
    .byte W08
    .byte N08, An5
    .byte N08, An5
    .byte W08
    .byte N08, Dn6
    .byte N08, An5
    .byte N08, An5
    .byte N08, Dn6
    .byte N08, En6
    .byte N08, An5
    .byte N08, An5
    .byte N08, En6
    .byte N08, An6
    .byte N08, An5
    .byte N08, An5
    .byte N08, An6
    .byte W08
    .byte N08, An5
    .byte N08, An5
    .byte W08
    .byte N08, Dn6
    .byte N08, An5
    .byte N08, An5
    .byte N08, Dn6
    .byte N08, En6
    .byte N08, An5
    .byte N08, An5
    .byte N08, En6
    .byte N08, An6
    .byte N08, An5
    .byte N08, An5
    .byte N08, An6
    .byte W08
    .byte N08, An5
    .byte N08, An5
    .byte W08
    .byte N08, Dn6
    .byte N08, An5
    .byte N08, An5
    .byte N08, Dn6
    .byte N08, En6
    .byte N08, An5
    .byte N08, An5
    .byte N08, En6
    .byte N08, An6
    .byte N08, An5
    .byte N08, An5
    .byte N08, An6
    .byte W08
    .byte N08, An5
    .byte N08, An5
    .byte W08
    .byte N08, Dn6
    .byte N08, An5
    .byte N08, An5
    .byte N08, Dn6
    .byte N08, En6
    .byte N08, An5
    .byte N08, An5
    .byte N08, En6
    .byte N08, An6
    .byte N08, An5
    .byte N08, An5
    .byte N08, An6
    .byte W08
    .byte N08, An5
    .byte N08, An5
    .byte W08
    .byte N08, Dn6
    .byte N08, An5
    .byte N08, An5
    .byte N08, Dn6
    .byte N08, En6
    .byte N08, An5
    .byte N08, An5
    .byte N08, En6
    .byte N08, An6
    .byte N08, An5
    .byte N08, An5
    .byte N08, An6
    .byte W08
    .byte N08, An5
    .byte N08, An5
    .byte W08
    .byte N08, Dn6
    .byte N08, An5
    .byte N08, An5
    .byte N08, Dn6
    .byte N08, En6
    .byte N08, An5
    .byte N08, An5
    .byte N08, En6
    .byte N08, An6
    .byte N08, An5
    .byte N08, An5
    .byte N08, An6
    .byte W08
    .byte N08, An5
    .byte N08, Gn5
    .byte W08
    .byte N08, Ds6
    .byte N08, Gn5
    .byte N08, As5
    .byte N08, Ds6
    .byte N08, Fn6
    .byte N08, As5
    .byte N08, Ds6
    .byte N08, Fn6
    .byte N08, As6
    .byte N08, Ds6
    .byte N08, Fn6
    .byte N08, As6
    .byte W08
    .byte N08, Fn6
    .byte N08, Gn5
    .byte W08
    .byte N08, Ds6
    .byte N08, Gn5
    .byte N08, As5
    .byte N08, Ds6
    .byte N08, Fn6
    .byte N08, As5
    .byte N08, Ds6
    .byte N08, Fn6
    .byte N08, As6
    .byte N08, Ds6
    .byte N08, Fn6
    .byte N08, As6
    .byte W08
    .byte N08, Fn6
    .byte N08, Gn5
    .byte W08
    .byte N08, Ds6
    .byte N08, Gn5
    .byte N08, As5
    .byte N08, Ds6
    .byte N08, Fn6
    .byte N08, As5
    .byte N08, Ds6
    .byte N08, Fn6
    .byte N08, As6
    .byte N08, Ds6
    .byte N08, Fn6
    .byte N08, As6
    .byte W08
    .byte N08, Fn6
    .byte N08, Gn5
    .byte W08
    .byte N08, Ds6
    .byte N08, Gn5
    .byte N08, As5
    .byte N08, Ds6
    .byte N08, Fn6
    .byte N08, As5
    .byte N08, Ds6
    .byte N08, Fn6
    .byte N08, As6
    .byte N08, Ds6
    .byte N08, Fn6
    .byte N08, As6
    .byte W08
    .byte N08, Fn6
    .byte N08, Bn5
    .byte W08
    .byte N08, Dn6
    .byte N08, Bn5
    .byte N08, Bn5
    .byte N08, Dn6
    .byte N08, Fn6
    .byte N08, Bn5
    .byte N08, Dn6
    .byte N08, Fn6
    .byte N08, An6
    .byte N08, Dn6
    .byte N08, Fn6
    .byte N08, An6
    .byte W08
    .byte N08, Fn6
    .byte N08, Bn5
    .byte W08
    .byte N08, Dn6
    .byte N08, Bn5
    .byte N08, Bn5
    .byte N08, Dn6
    .byte N08, Fn6
    .byte N08, Bn5
    .byte N08, Dn6
    .byte N08, Fn6
    .byte N08, An6
    .byte N08, Dn6
    .byte N08, Fn6
    .byte N08, An6
    .byte W08
    .byte N08, Fn6
    .byte N08, Bn5
    .byte W08
    .byte N08, Dn6
    .byte N08, Bn5
    .byte N08, Bn5
    .byte N08, Dn6
    .byte N08, Fn6
    .byte N08, Bn5
    .byte N08, Dn6
    .byte N08, Fn6
    .byte N08, An6
    .byte N08, Dn6
    .byte N08, Fn6
    .byte N08, An6
    .byte W08
    .byte N08, Fn6
    .byte N08, Bn5
    .byte W08
    .byte N08, Dn6
    .byte N08, Bn5
    .byte N08, Bn5
    .byte N08, Dn6
    .byte N08, Fn6
    .byte N08, Bn5
    .byte N08, Dn6
    .byte N08, Fn6
    .byte N08, An6
    .byte N08, Dn6
    .byte N08, Fn6
    .byte N08, An6
    .byte W08
    .byte N08, Fn6
    .byte N08, As5
    .byte W08
    .byte N08, Cs6
    .byte N08, As5
    .byte N08, As5
    .byte N08, Cs6
    .byte N08, Fn6
    .byte N08, As5
    .byte N08, Cs6
    .byte N08, Fn6
    .byte N08, An6
    .byte N08, Cs6
    .byte N08, Fn6
    .byte N08, An6
    .byte W08
    .byte N08, Fn6
    .byte N08, As5
    .byte W08
    .byte N08, Cs6
    .byte N08, As5
    .byte N08, As5
    .byte N08, Cs6
    .byte N08, Fn6
    .byte N08, As5
    .byte N08, Cs6
    .byte N08, Fn6
    .byte N08, An6
    .byte N08, Cs6
    .byte N08, Fn6
    .byte N08, An6
    .byte W08
    .byte N08, Fn6
    .byte N08, An5
    .byte W08
    .byte N08, Cs6
    .byte N08, An5
    .byte N08, An5
    .byte N08, Cs6
    .byte N08, Fn6
    .byte N08, An5
    .byte N08, Cs6
    .byte N08, Fn6
    .byte N08, An6
    .byte N08, Cs6
    .byte N08, Fn6
    .byte N08, An6
    .byte W08
    .byte N08, Fn6
    .byte N08, An5
    .byte W08
    .byte N08, Cs6
    .byte N08, An5
    .byte N08, An5
    .byte N08, Cs6
    .byte N08, Fn6
    .byte N08, An5
    .byte N08, Cs6
    .byte N08, Fn6
    .byte N08, An6
    .byte N08, Cs6
    .byte N08, Fn6
    .byte N08, An6
    .byte VOICE, 1
    .byte VOL, 8
    .byte N56, Fn4
    .byte VOL, 88
    .byte N24, Fn4
    .byte VOL, 8
    .byte N56, Dn4
    .byte VOL, 88
    .byte N24, Dn4
    .byte VOL, 8
    .byte N56, Gn4
    .byte VOL, 88
    .byte N24, Gn4
    .byte VOL, 8
    .byte N56, Dn4
    .byte VOL, 88
    .byte N24, Dn4
    .byte VOL, 96
    .byte N16, En4
    .byte N16, En4
    .byte W16
    .byte VOL, 120
    .byte VOICE, 2
    .byte N05, Gn4
    .byte N05, Gn4
    .byte N40, Gn4
    .byte W40
    .byte N40, Cn5
    .byte W32
    .byte N05, Gn4
    .byte N05, Gn4
    .byte N40, Gn4
    .byte W40
    .byte N40, Cn5
    .byte W32
    .byte N05, Gn4
    .byte N05, Gn4
    .byte N40, Gn4
    .byte W40
    .byte N40, Cn5
    .byte W32
    .byte N05, Gn4
    .byte N05, Gn4
    .byte N40, Gn4
    .byte W40
    .byte N40, Cn5
    .byte VOICE, 1
    .byte VOL, 8
    .byte N56, Ds4
    .byte VOL, 88
    .byte N24, Ds4
    .byte VOL, 8
    .byte N56, Cs4
    .byte VOL, 88
    .byte N24, Cs4
    .byte VOL, 8
    .byte N56, Gn4
    .byte VOL, 88
    .byte N24, Gn4
    .byte VOL, 8
    .byte N56, Cs4
    .byte VOL, 120
    .byte VOICE, 2
    .byte N06, Gn4
    .byte N06, Gn4
    .byte N07, Gn4
    .byte VOICE, 1
    .byte VOL, 8
    .byte N56, En4
    .byte VOL, 88
    .byte N24, En4
    .byte VOL, 8
    .byte N56, Dn4
    .byte VOL, 88
    .byte N24, Dn4
    .byte VOL, 8
    .byte N56, Gn4
    .byte VOL, 88
    .byte N24, Gn4
    .byte VOL, 8
    .byte N56, Dn4
    .byte VOL, 88
    .byte N24, Dn4
    .byte N05, En4
    .byte N05, Fn4
    .byte N48, En4
    .byte VOL, 120
    .byte VOICE, 2
    .byte N17, Gn4
    .byte N24, En4
    .byte N16, Dn4
    .byte N16, Dn4
    .byte VOL, 120
    .byte VOICE, 2
    .byte N09, Gn5
    .byte N16, En4
    .byte N24, En4
    .byte N56, Fn4
    .byte VOL, 120
    .byte VOICE, 2
    .byte N17, Gn4
    .byte N24, Fn4
    .byte N16, Gn4
    .byte N16, Gn4
    .byte VOL, 120
    .byte VOICE, 2
    .byte N09, Gn5
    .byte N16, Fn4
    .byte N24, Fn4
    .byte N05, En4
    .byte N05, Fn4
    .byte N48, En4
    .byte VOL, 120
    .byte VOICE, 2
    .byte N17, Gn4
    .byte N24, En4
    .byte N16, Bn3
    .byte N16, Bn3
    .byte VOL, 120
    .byte VOICE, 2
    .byte N09, Gn5
    .byte N16, Dn4
    .byte N24, Dn4
    .byte N05, Cs4
    .byte N05, Dn4
    .byte N64, Cs4
    .byte N16, Cs4
    .byte N09, Gn3
    .byte N06, As3
    .byte N04, As3
    .byte N06, Cs4
    .byte N04, Cs4
    .byte N06, En4
    .byte N04, En4
    .byte N06, Gn4
    .byte N04, Gn4
    .byte N06, As4
    .byte N04, As4
    .byte N06, Cs5
    .byte N04, Cs5
    .byte W96
    .byte W40
    .byte GOTO
    .word mus_tcg_fort4_1_mainloop1

mus_tcg_fort4_2:
	.byte KEYSH, mus_tcg_fort4_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
    .byte N17, Cn3
mus_tcg_fort4_2_mainloop1:
    .byte N08, Dn3
    .byte N16, Dn3
    .byte W20
    .byte N08, En4
    .byte W08
    .byte N08, En4
    .byte W08
    .byte N08, Dn3
    .byte N16, Dn3
    .byte W20
    .byte N08, Gs3
    .byte W08
    .byte N08, Gs3
    .byte W08
    .byte W20
    .byte N08, Cn3
    .byte N16, Cn3
    .byte N08, Dn3
    .byte N16, Dn3
    .byte W20
    .byte N08, En4
    .byte W08
    .byte N08, En4
    .byte W08
    .byte N08, Dn3
    .byte N16, Dn3
    .byte W20
    .byte N08, Gs3
    .byte W08
    .byte N08, Gs3
    .byte W08
    .byte W20
    .byte N08, Cn3
    .byte N16, Cn3
    .byte N08, Dn3
    .byte N16, Dn3
    .byte W20
    .byte N08, En4
    .byte W08
    .byte N08, En4
    .byte W08
    .byte N08, Dn3
    .byte N16, Dn3
    .byte W20
    .byte N08, Gs3
    .byte W08
    .byte N08, Gs3
    .byte W08
    .byte W20
    .byte N08, Cn3
    .byte N16, Cn3
    .byte N08, Dn3
    .byte N16, Dn3
    .byte W20
    .byte N08, En4
    .byte W08
    .byte N08, En4
    .byte W08
    .byte N08, Dn3
    .byte N16, Dn3
    .byte W20
    .byte N08, Gs3
    .byte W08
    .byte N08, Gs3
    .byte W08
    .byte W20
    .byte N08, Cn3
    .byte N16, Cn3
    .byte VOICE, 5
    .byte VOL, 8
    .byte N96, En4
    .byte TIE, En4
    .byte W24
    .byte VOL, 88
    .byte N80, En4
    .byte N24, En4
    .byte N24, Dn4
    .byte N24, En4
    .byte N24, Fn4
    .byte N24, Gn4
    .byte N40, En4
    .byte N24, En4
    .byte VOL, 8
    .byte N88, Dn4
    .byte VOL, 88
    .byte N96, Dn4
    .byte TIE, Dn4
    .byte W24
    .byte N24, Dn4
    .byte VOL, 88
    .byte N40, Dn4
    .byte N24, Dn4
    .byte VOL, 8
    .byte N88, Gn4
    .byte VOL, 88
    .byte N56, Gn4
    .byte N24, Gn4
    .byte N32, Fn4
    .byte N32, Cn4
    .byte N24, Fn4
    .byte N05, En4
    .byte N05, Fn4
    .byte N96, En4
    .byte TIE, En4
    .byte W96
    .byte W48
    .byte N40, En4
    .byte VOL, 8
    .byte N96, En4
    .byte TIE, En4
    .byte W24
    .byte VOL, 88
    .byte N80, En4
    .byte N24, En4
    .byte N24, Dn4
    .byte N24, En4
    .byte N24, Fn4
    .byte N24, Gn4
    .byte N40, An4
    .byte N24, An4
    .byte VOL, 8
    .byte N88, Gn4
    .byte VOL, 88
    .byte N96, Gn4
    .byte TIE, Gn4
    .byte W24
    .byte N24, Gn4
    .byte VOL, 8
    .byte N40, An4
    .byte N24, An4
    .byte VOL, 88
    .byte N56, Gn4
    .byte N24, Dn4
    .byte N24, Dn4
    .byte VOL, 8
    .byte N56, Gn4
    .byte N24, Gn4
    .byte N40, Fn4
    .byte VOL, 88
    .byte N32, Gn4
    .byte N08, Fn4
    .byte N08, Gn4
    .byte VOL, 8
    .byte N64, Fn4
    .byte VOL, 88
    .byte N72, Fn4
    .byte N08, En4
    .byte N08, Fn4
    .byte N72, En4
    .byte VOL, 8
    .byte N40, Fn4
    .byte VOL, 88
    .byte N40, Gn4
    .byte VOL, 8
    .byte N56, An4
    .byte VOL, 88
    .byte N24, An4
    .byte VOL, 8
    .byte N56, Gn4
    .byte VOL, 88
    .byte N24, Gn4
    .byte VOL, 8
    .byte N56, Cn5
    .byte VOL, 88
    .byte N24, Cn5
    .byte VOL, 8
    .byte N56, Gn4
    .byte VOL, 88
    .byte N24, Gn4
    .byte VOL, 96
    .byte N16, An4
    .byte N16, An4
    .byte W24
    .byte N08, En4
    .byte W08
    .byte N08, En4
    .byte W08
    .byte N08, Dn3
    .byte N16, Dn3
    .byte W20
    .byte N08, Gs3
    .byte W08
    .byte N08, Gs3
    .byte W08
    .byte W20
    .byte N08, Cn3
    .byte N16, Cn3
    .byte N08, Dn3
    .byte N16, Dn3
    .byte W20
    .byte N08, En4
    .byte W08
    .byte N08, En4
    .byte W08
    .byte N08, Dn3
    .byte N16, Dn3
    .byte W20
    .byte N08, Gs3
    .byte W08
    .byte N08, Gs3
    .byte W08
    .byte W20
    .byte N08, Cn3
    .byte N16, Cn3
    .byte N08, Dn3
    .byte N16, Dn3
    .byte W20
    .byte N08, En4
    .byte W08
    .byte N08, En4
    .byte W08
    .byte N08, Dn3
    .byte N16, Dn3
    .byte W20
    .byte N08, Gs3
    .byte W08
    .byte N08, Gs3
    .byte W08
    .byte W20
    .byte N08, Cn3
    .byte N16, Cn3
    .byte N08, Dn3
    .byte N16, Dn3
    .byte W20
    .byte N08, En4
    .byte W08
    .byte N08, En4
    .byte W08
    .byte N08, Dn3
    .byte N16, Dn3
    .byte W20
    .byte N08, Gs3
    .byte W08
    .byte N08, Gs3
    .byte W08
    .byte W20
    .byte N08, Cn3
    .byte N16, Cn3
    .byte VOICE, 5
    .byte VOL, 8
    .byte N56, An4
    .byte VOL, 88
    .byte N24, An4
    .byte VOL, 8
    .byte N56, Gn4
    .byte VOL, 88
    .byte N24, Gn4
    .byte VOL, 8
    .byte N56, Cn5
    .byte VOL, 88
    .byte N24, Cn5
    .byte VOL, 8
    .byte N56, Gn4
    .byte VOL, 88
    .byte N24, Gn4
    .byte VOL, 8
    .byte N56, An4
    .byte VOL, 88
    .byte N24, An4
    .byte VOL, 8
    .byte N56, Gn4
    .byte VOL, 88
    .byte N24, Gn4
    .byte VOL, 8
    .byte N56, Cn5
    .byte VOL, 88
    .byte N24, Cn5
    .byte VOL, 8
    .byte N56, Gn4
    .byte VOL, 88
    .byte N24, Gn4
    .byte VOL, 64
    .byte N05, An4
    .byte VOL, 72
    .byte N05, As4
    .byte VOL, 64
    .byte N96, An4
    .byte TIE, An4
    .byte W32
    .byte N96, An4
    .byte TIE, An4
    .byte W96
    .byte W96
    .byte W56
    .byte N16, An4
    .byte VOL, 96
    .byte N09, As3
    .byte N06, Cs4
    .byte N04, Cs4
    .byte N06, En4
    .byte N04, En4
    .byte N06, Gn4
    .byte N04, Gn4
    .byte N06, As4
    .byte N04, As4
    .byte N06, Cs5
    .byte N04, Cs5
    .byte N06, En5
    .byte N04, En5
    .byte GOTO
    .word mus_tcg_fort4_2_mainloop1

mus_tcg_fort4_3:
	.byte KEYSH, mus_tcg_fort4_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte VOICE, 9
    .byte VOL, 16
    .byte N17, Cn2
mus_tcg_fort4_3_mainloop1:
    .byte N09, Dn2
    .byte W09
    .byte W17
    .byte N06, Fn4
    .byte W04
    .byte VOL, 32
    .byte N06, Fn4
    .byte W04
    .byte VOL, 16
    .byte N17, Dn2
    .byte W17
    .byte N06, An3
    .byte W04
    .byte VOL, 32
    .byte N06, An3
    .byte W04
    .byte VOL, 16
    .byte W17
    .byte N17, Cn2
    .byte N09, Dn2
    .byte W09
    .byte W17
    .byte N06, Fn4
    .byte W04
    .byte VOL, 32
    .byte N06, Fn4
    .byte W04
    .byte VOL, 16
    .byte N17, Dn2
    .byte W17
    .byte N06, An3
    .byte W04
    .byte VOL, 32
    .byte N06, An3
    .byte W04
    .byte VOL, 16
    .byte W17
    .byte N17, Cn2
    .byte N09, Dn2
    .byte W09
    .byte W17
    .byte N06, Fn4
    .byte W04
    .byte VOL, 32
    .byte N06, Fn4
    .byte W04
    .byte VOL, 16
    .byte N17, Dn2
    .byte W17
    .byte N06, An3
    .byte W04
    .byte VOL, 32
    .byte N06, An3
    .byte W04
    .byte VOL, 16
    .byte W17
    .byte N17, Cn2
    .byte N17, Dn2
    .byte W17
    .byte N06, Fn4
    .byte W04
    .byte VOL, 32
    .byte N06, Fn4
    .byte W04
    .byte VOL, 16
    .byte N17, Dn2
    .byte W17
    .byte N06, An3
    .byte W04
    .byte VOL, 32
    .byte N06, An3
    .byte W04
    .byte VOL, 16
    .byte W17
    .byte N09, Cn2
    .byte N09, Cs2
    .byte N17, Dn2
    .byte VOL, 32
    .byte N05, An5
    .byte W05
    .byte N05, Dn5
    .byte W05
    .byte N05, Dn6
    .byte W05
    .byte N05, An5
    .byte W05
    .byte VOL, 16
    .byte N17, Dn2
    .byte VOL, 32
    .byte N05, An5
    .byte W05
    .byte N05, Dn5
    .byte W05
    .byte N05, Dn6
    .byte W05
    .byte N05, An5
    .byte W05
    .byte N05, Dn5
    .byte W05
    .byte N05, An5
    .byte W05
    .byte VOL, 16
    .byte N17, Cn2
    .byte N17, Dn2
    .byte VOL, 32
    .byte N05, An5
    .byte W05
    .byte N05, Dn5
    .byte W05
    .byte N05, Dn6
    .byte W05
    .byte N05, An5
    .byte W05
    .byte VOL, 16
    .byte N17, Dn2
    .byte VOL, 32
    .byte N05, An5
    .byte W05
    .byte N05, Dn5
    .byte W05
    .byte N05, Dn6
    .byte W05
    .byte N05, An5
    .byte W05
    .byte N05, Dn5
    .byte W05
    .byte N05, An5
    .byte W05
    .byte VOL, 16
    .byte N17, Cn2
    .byte N17, Dn2
    .byte VOL, 32
    .byte N05, Gs5
    .byte W05
    .byte N05, Dn5
    .byte W05
    .byte N05, Dn6
    .byte W05
    .byte N05, Gs5
    .byte W05
    .byte VOL, 16
    .byte N17, Dn2
    .byte VOL, 32
    .byte N05, Gs5
    .byte W05
    .byte N05, Dn5
    .byte W05
    .byte N05, Dn6
    .byte W05
    .byte N05, Gs5
    .byte W05
    .byte N05, Dn5
    .byte W05
    .byte N05, Gs5
    .byte W05
    .byte VOL, 16
    .byte N17, Cn2
    .byte N17, Dn2
    .byte VOL, 32
    .byte N05, Gs5
    .byte W05
    .byte N05, Dn5
    .byte W05
    .byte N05, Dn6
    .byte W05
    .byte N05, Gs5
    .byte W05
    .byte VOL, 16
    .byte N17, Dn2
    .byte VOL, 32
    .byte N05, Gs5
    .byte W05
    .byte N05, Dn5
    .byte W05
    .byte N05, Dn6
    .byte W05
    .byte N05, Gs5
    .byte W05
    .byte N05, Dn5
    .byte W05
    .byte N05, Gs5
    .byte W05
    .byte VOL, 16
    .byte N17, Cn2
    .byte N17, Dn2
    .byte VOL, 32
    .byte N05, Gn5
    .byte W05
    .byte N05, Ds5
    .byte W05
    .byte N05, Ds6
    .byte W05
    .byte N05, Gn5
    .byte W05
    .byte VOL, 16
    .byte N17, Dn2
    .byte VOL, 32
    .byte N05, Gn5
    .byte W05
    .byte N05, Ds5
    .byte W05
    .byte N05, Ds6
    .byte W05
    .byte N05, Gn5
    .byte W05
    .byte N05, Ds5
    .byte W05
    .byte N05, Gn5
    .byte W05
    .byte VOL, 16
    .byte N17, Cn2
    .byte N17, Dn2
    .byte VOL, 32
    .byte N05, Gn5
    .byte W05
    .byte N05, Ds5
    .byte W05
    .byte N05, Ds6
    .byte W05
    .byte N05, Gn5
    .byte W05
    .byte VOL, 16
    .byte N17, Dn2
    .byte VOL, 32
    .byte N05, Gn5
    .byte W05
    .byte N05, Ds5
    .byte W05
    .byte N05, Ds6
    .byte W05
    .byte N05, Gn5
    .byte W05
    .byte N05, Ds5
    .byte W05
    .byte N05, Gn5
    .byte W05
    .byte VOL, 16
    .byte N17, Cn2
    .byte N17, Dn2
    .byte VOL, 32
    .byte N05, An5
    .byte W05
    .byte N05, Dn5
    .byte W05
    .byte N05, Dn6
    .byte W05
    .byte N05, An5
    .byte W05
    .byte VOL, 16
    .byte N17, Dn2
    .byte VOL, 32
    .byte N05, An5
    .byte W05
    .byte N05, Dn5
    .byte W05
    .byte N05, Dn6
    .byte W05
    .byte N05, An5
    .byte W05
    .byte N05, Dn5
    .byte W05
    .byte N05, An5
    .byte W05
    .byte VOL, 16
    .byte N17, Cn2
    .byte N17, Dn2
    .byte VOL, 32
    .byte N05, An5
    .byte W05
    .byte N05, Dn5
    .byte W05
    .byte N05, Dn6
    .byte W05
    .byte N05, An5
    .byte W05
    .byte VOL, 16
    .byte N17, Dn2
    .byte VOL, 32
    .byte N05, An5
    .byte W05
    .byte VOL, 16
    .byte N05, Gs2
    .byte N05, An2
    .byte N09, Cn3
    .byte N09, Gn2
    .byte N09, An2
    .byte N09, Fn2
    .byte N09, Gn2
    .byte N09, Cn2
    .byte N17, Dn2
    .byte VOL, 32
    .byte N05, An5
    .byte W05
    .byte N05, Dn5
    .byte W05
    .byte N05, Dn6
    .byte W05
    .byte N05, An5
    .byte W05
    .byte VOL, 16
    .byte N17, Dn2
    .byte VOL, 32
    .byte N05, An5
    .byte W05
    .byte N05, Dn5
    .byte W05
    .byte N05, Dn6
    .byte W05
    .byte N05, An5
    .byte W05
    .byte N05, Dn5
    .byte W05
    .byte N05, An5
    .byte W05
    .byte VOL, 16
    .byte N17, Cn2
    .byte N17, Dn2
    .byte VOL, 32
    .byte N05, An5
    .byte W05
    .byte N05, Dn5
    .byte W05
    .byte N05, Dn6
    .byte W05
    .byte N05, An5
    .byte W05
    .byte VOL, 16
    .byte N17, Dn2
    .byte VOL, 32
    .byte N05, An5
    .byte W05
    .byte N05, Dn5
    .byte W05
    .byte N05, Dn6
    .byte W05
    .byte N05, An5
    .byte W05
    .byte N05, Dn5
    .byte W05
    .byte N05, An5
    .byte W05
    .byte VOL, 16
    .byte N17, Cn2
    .byte N17, Dn2
    .byte VOL, 32
    .byte N05, Gn5
    .byte W05
    .byte N05, Ds5
    .byte W05
    .byte N05, Ds6
    .byte W05
    .byte N05, Gn5
    .byte W05
    .byte VOL, 16
    .byte N17, Dn2
    .byte VOL, 32
    .byte N05, Gn5
    .byte W05
    .byte N05, Ds5
    .byte W05
    .byte N05, Ds6
    .byte W05
    .byte N05, Gn5
    .byte W05
    .byte N05, Ds5
    .byte W05
    .byte N05, Gn5
    .byte W05
    .byte VOL, 16
    .byte N17, Cn2
    .byte N17, Dn2
    .byte VOL, 32
    .byte N05, Gn5
    .byte W05
    .byte N05, Ds5
    .byte W05
    .byte N05, Ds6
    .byte W05
    .byte N05, Gn5
    .byte W05
    .byte VOL, 16
    .byte N17, Dn2
    .byte VOL, 32
    .byte N05, Gn5
    .byte W05
    .byte N05, Ds5
    .byte W05
    .byte N05, Ds6
    .byte W05
    .byte N05, Gn5
    .byte W05
    .byte N05, Ds5
    .byte W05
    .byte N05, Gn5
    .byte W05
    .byte VOL, 16
    .byte N17, Cn2
    .byte N17, Dn2
    .byte VOL, 32
    .byte N05, Gn5
    .byte W05
    .byte N05, Dn5
    .byte W05
    .byte N05, Dn6
    .byte W05
    .byte N05, Gn5
    .byte W05
    .byte VOL, 16
    .byte N17, Dn2
    .byte VOL, 32
    .byte N05, Gn5
    .byte W05
    .byte N05, Dn5
    .byte W05
    .byte N05, Dn6
    .byte W05
    .byte N05, Gn5
    .byte W05
    .byte N05, Dn5
    .byte W05
    .byte N05, Gn5
    .byte W05
    .byte VOL, 16
    .byte N17, Cn2
    .byte N17, Dn2
    .byte VOL, 32
    .byte N05, Gn5
    .byte W05
    .byte N05, Dn5
    .byte W05
    .byte N05, Dn6
    .byte W05
    .byte N05, Gn5
    .byte W05
    .byte VOL, 16
    .byte N17, Dn2
    .byte VOL, 32
    .byte N05, Gn5
    .byte W05
    .byte N05, Dn5
    .byte W05
    .byte N05, Dn6
    .byte W05
    .byte N05, Gn5
    .byte W05
    .byte N05, Dn5
    .byte W05
    .byte N05, Gn5
    .byte W05
    .byte VOL, 16
    .byte N17, Gn2
    .byte N17, An2
    .byte VOL, 32
    .byte N05, Fn5
    .byte W05
    .byte N05, Cs5
    .byte W05
    .byte N05, Cs6
    .byte W05
    .byte N05, Fn5
    .byte W05
    .byte VOL, 16
    .byte N17, An2
    .byte VOL, 32
    .byte N05, Fn5
    .byte W05
    .byte N05, Cs5
    .byte W05
    .byte N05, Cs6
    .byte W05
    .byte N05, Fn5
    .byte W05
    .byte N05, Cs5
    .byte W05
    .byte N05, Fn5
    .byte W05
    .byte VOL, 16
    .byte N17, Gn2
    .byte N17, An2
    .byte VOL, 32
    .byte N05, En5
    .byte W05
    .byte N05, Cs5
    .byte W05
    .byte N05, Cs6
    .byte W05
    .byte N05, En5
    .byte W05
    .byte VOL, 16
    .byte N17, An2
    .byte VOL, 32
    .byte N05, En5
    .byte W05
    .byte N05, Cs5
    .byte W05
    .byte N05, Cs6
    .byte W05
    .byte N05, En5
    .byte W05
    .byte N05, Cs5
    .byte W05
    .byte N05, En5
    .byte W05
    .byte VOL, 16
    .byte N09, Gn2
    .byte N09, An2
    .byte N20, An2
    .byte N96, As2
    .byte TIE, As2
    .byte W96
    .byte W60
    .byte W03
    .byte N09, Dn2
    .byte W09
    .byte W17
    .byte N06, Fn4
    .byte W04
    .byte VOL, 32
    .byte N06, Fn4
    .byte W04
    .byte VOL, 16
    .byte N17, Dn2
    .byte W17
    .byte N06, An3
    .byte W04
    .byte VOL, 32
    .byte N06, An3
    .byte W04
    .byte VOL, 16
    .byte W17
    .byte N17, Cn2
    .byte N09, Dn2
    .byte W09
    .byte W17
    .byte N06, Fn4
    .byte W04
    .byte VOL, 32
    .byte N06, Fn4
    .byte W04
    .byte VOL, 16
    .byte N17, Dn2
    .byte W17
    .byte N06, An3
    .byte W04
    .byte VOL, 32
    .byte N06, An3
    .byte W04
    .byte VOL, 16
    .byte W17
    .byte N17, Cn2
    .byte N09, Dn2
    .byte W09
    .byte W17
    .byte N06, Fn4
    .byte W04
    .byte VOL, 32
    .byte N06, Fn4
    .byte W04
    .byte VOL, 16
    .byte N17, Dn2
    .byte W17
    .byte N06, An3
    .byte W04
    .byte VOL, 32
    .byte N06, An3
    .byte W04
    .byte VOL, 16
    .byte W17
    .byte N17, Cn2
    .byte N17, Dn2
    .byte W17
    .byte N06, Fn4
    .byte W04
    .byte VOL, 32
    .byte N06, Fn4
    .byte W04
    .byte VOL, 16
    .byte N17, Dn2
    .byte W17
    .byte N06, An3
    .byte W04
    .byte VOL, 32
    .byte N06, An3
    .byte W04
    .byte VOL, 16
    .byte W17
    .byte N09, Cn2
    .byte N09, Cs2
    .byte N96, Ds2
    .byte TIE, Ds2
    .byte W96
    .byte W80
    .byte N96, En2
    .byte TIE, En2
    .byte W96
    .byte W80
    .byte N17, An2
    .byte W17
    .byte N17, An3
    .byte N17, An2
    .byte W17
    .byte W17
    .byte W17
    .byte N17, En2
    .byte N17, As2
    .byte W17
    .byte N17, Dn4
    .byte N17, As2
    .byte W17
    .byte W17
    .byte W17
    .byte N17, Gn2
    .byte N17, An2
    .byte W17
    .byte N17, An3
    .byte N17, An2
    .byte W17
    .byte W17
    .byte W17
    .byte N17, Gn2
    .byte N68, An2
    .byte W09
    .byte N09, An2
    .byte N05, En3
    .byte W05
    .byte N05, Gn3
    .byte W05
    .byte N05, An3
    .byte W05
    .byte N05, En3
    .byte W05
    .byte N05, Gn3
    .byte W05
    .byte N05, An3
    .byte W05
    .byte GOTO
    .word mus_tcg_fort4_3_mainloop1

mus_tcg_fort4_4:
	.byte KEYSH, mus_tcg_fort4_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
    .byte W24
mus_tcg_fort4_4_mainloop1:
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Fn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Fn2
    .byte N24, Cn2
    .byte N24, Dn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Fn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Fn2
    .byte N24, Dn2
    .byte N24, Dn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Fn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Fn2
    .byte N24, Cn2
    .byte N24, Dn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Fn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Dn2
    .byte N24, Dn2
    .byte N24, Dn2
    .byte N16, Dn2
    .byte N16, Dn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Fn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Fn2
    .byte N24, Cn2
    .byte N24, Gn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Fn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Fn2
    .byte N24, Cn2
    .byte N24, Gn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Fn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Fn2
    .byte N24, Cn2
    .byte N24, Gn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Fn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Fn2
    .byte N24, Cn2
    .byte N24, Gn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Fn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Fn2
    .byte N24, Cn2
    .byte N24, Gn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Fn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Fn2
    .byte N24, Cn2
    .byte N24, Gn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Fn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Fn2
    .byte N24, Cn2
    .byte N24, Gn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Fn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Dn2
    .byte N24, Fn2
    .byte N24, Dn2
    .byte N16, Dn2
    .byte N16, Dn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Fn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Fn2
    .byte N24, Cn2
    .byte N24, Dn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Fn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Fn2
    .byte N24, Cn2
    .byte N24, Gn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Fn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Fn2
    .byte N24, Cn2
    .byte N24, Gn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Fn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Fn2
    .byte N24, Cn2
    .byte N24, Gn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Fn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Fn2
    .byte N24, Cn2
    .byte N24, Gn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Fn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Fn2
    .byte N24, Cn2
    .byte N24, Gn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Fn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Fn2
    .byte N24, Cn2
    .byte N24, Gn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Fn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Dn2
    .byte N16, Dn2
    .byte N16, Dn2
    .byte N16, Dn2
    .byte N16, Dn2
    .byte N16, Dn2
    .byte N16, Dn2
    .byte N96, Dn2
    .byte TIE, Dn2
    .byte W40
    .byte W96
    .byte W40
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Dn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Fn2
    .byte N24, Cn2
    .byte N24, Dn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Dn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Fn2
    .byte N24, Dn2
    .byte N24, Dn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Dn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Fn2
    .byte N24, Cn2
    .byte N24, Dn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Dn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Dn2
    .byte N24, Dn2
    .byte N24, Dn2
    .byte N16, Dn2
    .byte N16, Dn2
    .byte N96, Dn2
    .byte TIE, Dn2
    .byte W40
    .byte W96
    .byte W40
    .byte N96, Dn2
    .byte TIE, Dn2
    .byte W40
    .byte W96
    .byte W40
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Dn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Fn2
    .byte N24, Cn2
    .byte N24, Dn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Dn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Fn2
    .byte N24, Dn2
    .byte N24, Dn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Dn2
    .byte N24, Cn2
    .byte N16, Fn2
    .byte N16, Cn2
    .byte N24, Fn2
    .byte N24, Cn2
    .byte N24, Dn2
    .byte N80, Dn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N16, Dn2
    .byte N16, Dn2
    .byte N16, Dn2
    .byte N16, Dn2
    .byte N16, Dn2
    .byte N16, Dn2
    .byte GOTO
    .word mus_tcg_fort4_4_mainloop1

@******************************************************@
	.align 2

mus_tcg_fort4:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_fort4_pri	@ Priority
	.byte mus_tcg_fort4_rev	@ Reverb

	.word mus_tcg_fort4_grp

	.word mus_tcg_fort4_1
	.word mus_tcg_fort4_2
	.word mus_tcg_fort4_3
	.word mus_tcg_fort4_4

	.end
