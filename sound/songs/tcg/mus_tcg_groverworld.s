	.include "MPlayDef.s"

	.equ mus_tcg_groverworld_grp, voicegroup_tcg_gbc
	.equ mus_tcg_groverworld_pri, 0
	.equ mus_tcg_groverworld_rev, reverb_set+50
	.equ mus_tcg_groverworld_mvl, 80
	.equ mus_tcg_groverworld_key, 0
	.equ mus_tcg_groverworld_tbs, 1

	.section .rodata
	.global mus_tcg_groverworld
	.align 2

mus_tcg_groverworld_1:
	.byte KEYSH, mus_tcg_groverworld_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
    .byte W17
mus_tcg_groverworld_1_mainloop1:
    .byte N10, Cn4
    .byte N17, Cn4
    .byte W09
    .byte W10
    .byte W09
    .byte N07, Cn4
    .byte N03, Cn4
    .byte N07, Cn4
    .byte N03, Cn4
    .byte N07, Cn4
    .byte N12, Cn4
    .byte N11, Cn4
    .byte N07, Cn4
    .byte W17
    .byte W02
    .byte W17
    .byte N10, Bn3
    .byte N17, Bn3
    .byte W09
    .byte W10
    .byte W09
    .byte N07, Bn3
    .byte N03, Bn3
    .byte N07, Bn3
    .byte N03, Bn3
    .byte N07, Bn3
    .byte N12, Bn3
    .byte N11, Bn3
    .byte N07, Bn3
    .byte W17
    .byte W02
    .byte W17
    .byte N10, An3
    .byte N17, An3
    .byte W09
    .byte W10
    .byte W09
    .byte N07, Fn3
    .byte N03, Fn3
    .byte N07, Fn3
    .byte N03, Fn3
    .byte N07, An3
    .byte N12, An3
    .byte N11, An3
    .byte N07, An3
    .byte W17
    .byte W02
    .byte W17
    .byte N10, Bn3
    .byte N17, Bn3
    .byte W09
    .byte W10
    .byte W09
    .byte N07, Bn3
    .byte N03, Bn3
    .byte N07, Bn3
    .byte N03, Bn3
    .byte N07, Bn3
    .byte N12, Bn3
    .byte N11, Bn3
    .byte N07, Bn3
    .byte W17
    .byte W02
    .byte W17
    .byte N10, Cn4
    .byte N17, Cn4
    .byte W09
    .byte W10
    .byte W09
    .byte N07, Cn4
    .byte N03, Cn4
    .byte N07, Cn4
    .byte N03, Cn4
    .byte N07, Cn4
    .byte N12, Cn4
    .byte N11, Cn4
    .byte N07, Cn4
    .byte W17
    .byte W02
    .byte W17
    .byte N10, Bn3
    .byte N17, Bn3
    .byte W09
    .byte W10
    .byte W09
    .byte N07, Bn3
    .byte N03, Bn3
    .byte N07, Bn3
    .byte N03, Bn3
    .byte N07, Bn3
    .byte N12, Bn3
    .byte N11, Bn3
    .byte N07, Bn3
    .byte W17
    .byte W02
    .byte W17
    .byte N10, Gn3
    .byte N17, Gn3
    .byte W09
    .byte W10
    .byte W09
    .byte N07, Gn3
    .byte N03, Gn3
    .byte N07, Gn3
    .byte N03, Gn3
    .byte N07, An3
    .byte N12, An3
    .byte N11, Fn3
    .byte N07, Fn3
    .byte W17
    .byte W02
    .byte W17
    .byte N10, Cn4
    .byte N17, Cn4
    .byte W09
    .byte W10
    .byte W09
    .byte N07, Cn4
    .byte N03, Cn4
    .byte N07, Cn4
    .byte N03, Cn4
    .byte N07, Cn4
    .byte N12, Cn4
    .byte N11, Cn4
    .byte N07, Cn4
    .byte W17
    .byte W02
    .byte W17
    .byte N10, Gn3
    .byte N17, Gn3
    .byte W09
    .byte W10
    .byte W09
    .byte N07, Gn3
    .byte N03, Gn3
    .byte N07, Gn3
    .byte N03, Gn3
    .byte N07, Gn3
    .byte N12, Gn3
    .byte N11, Gn3
    .byte N07, Gn3
    .byte W17
    .byte W02
    .byte N06, Bn3
    .byte N04, Bn3
    .byte N06, Cn4
    .byte N04, Cn4
    .byte N09, Cn4
    .byte N02, Cn4
    .byte N05, Cn6
    .byte N05, Cn6
    .byte N05, Fn6
    .byte N05, Cn6
    .byte N05, Cn6
    .byte N05, Fn6
    .byte N06, Cn7
    .byte N05, Cn6
    .byte N05, Cn6
    .byte N05, Cn7
    .byte N07, Cn4
    .byte N03, Cn4
    .byte N07, Cn4
    .byte N03, Cn4
    .byte N09, Cn4
    .byte N02, Cn4
    .byte N05, Cn6
    .byte N05, Cn6
    .byte N08, Cn4
    .byte N02, Cn4
    .byte N05, Cn6
    .byte N05, Cn6
    .byte N05, Cn7
    .byte N06, Cn6
    .byte N05, Cn6
    .byte N05, Cn7
    .byte N06, An3
    .byte N04, An3
    .byte N06, Cn4
    .byte N04, Cn4
    .byte N09, Bn3
    .byte N02, Bn3
    .byte N05, Dn6
    .byte N05, Dn6
    .byte N05, Gn6
    .byte N05, Dn6
    .byte N05, Dn6
    .byte N05, Gn6
    .byte N06, Bn6
    .byte N05, Dn6
    .byte N05, Dn6
    .byte N05, Bn6
    .byte N07, Bn3
    .byte N03, Bn3
    .byte N07, Bn3
    .byte N03, Bn3
    .byte N09, Bn3
    .byte N02, Bn3
    .byte N05, Dn6
    .byte N05, Dn6
    .byte N08, Bn3
    .byte N02, Bn3
    .byte N05, Dn6
    .byte N05, Dn6
    .byte N05, Bn6
    .byte N06, Dn6
    .byte N05, Dn6
    .byte N05, Bn6
    .byte N06, Bn3
    .byte N04, Bn3
    .byte N06, Dn4
    .byte N04, Dn4
    .byte N09, Cn4
    .byte N02, Cn4
    .byte N05, Cn6
    .byte N05, Cn6
    .byte N05, Fn6
    .byte N05, Cn6
    .byte N05, Cn6
    .byte N05, Fn6
    .byte N06, Cn7
    .byte N05, Cn6
    .byte N05, Cn6
    .byte N05, Cn7
    .byte N07, Fn3
    .byte N03, Fn3
    .byte N07, Fn3
    .byte N03, Fn3
    .byte N09, An3
    .byte N02, An3
    .byte N05, Cn6
    .byte N05, Cn6
    .byte N08, An3
    .byte N02, An3
    .byte N05, Cn6
    .byte N05, Cn6
    .byte N05, Cn7
    .byte N06, Cn6
    .byte N05, Cn6
    .byte N05, Cn7
    .byte N09, Cn4
    .byte N09, Cn4
    .byte N09, Bn3
    .byte N02, Bn3
    .byte N05, Dn6
    .byte N05, Dn6
    .byte N05, Gn6
    .byte N05, Dn6
    .byte N05, Dn6
    .byte N05, Gn6
    .byte N06, Bn6
    .byte N05, Dn6
    .byte N05, Dn6
    .byte N05, Dn6
    .byte N07, Bn3
    .byte N03, Bn3
    .byte N07, Bn3
    .byte N03, Bn3
    .byte N09, Bn3
    .byte N02, Bn3
    .byte N05, Dn6
    .byte N05, Dn6
    .byte N08, Bn3
    .byte N02, Bn3
    .byte N05, Dn6
    .byte N05, Dn6
    .byte N05, Bn6
    .byte N06, Dn6
    .byte N05, Dn6
    .byte N05, Bn6
    .byte N06, Bn3
    .byte N04, Bn3
    .byte N06, Cn4
    .byte N04, Cn4
    .byte N09, Cn4
    .byte N02, Cn4
    .byte N05, Cn6
    .byte N05, Cn6
    .byte N05, Fn6
    .byte N05, Cn6
    .byte N05, Cn6
    .byte N05, Fn6
    .byte N06, Cn7
    .byte N05, Cn6
    .byte N05, Cn6
    .byte N05, Cn7
    .byte N07, Cn4
    .byte N03, Cn4
    .byte N07, Cn4
    .byte N03, Cn4
    .byte N09, Cn4
    .byte N02, Cn4
    .byte N05, Cn6
    .byte N05, Cn6
    .byte N08, Cn4
    .byte N02, Cn4
    .byte N05, Cn6
    .byte N05, Cn6
    .byte N05, Cn7
    .byte N06, Cn6
    .byte N05, Cn6
    .byte N05, Cn7
    .byte N06, An3
    .byte N04, An3
    .byte N06, Cn4
    .byte N04, Cn4
    .byte N09, Bn3
    .byte N02, Bn3
    .byte N05, Dn6
    .byte N05, Dn6
    .byte N05, Gn6
    .byte N05, Dn6
    .byte N05, Dn6
    .byte N05, Gn6
    .byte N06, Bn6
    .byte N05, Dn6
    .byte N05, Dn6
    .byte N05, Bn6
    .byte N07, Bn3
    .byte N03, Bn3
    .byte N07, Bn3
    .byte N03, Bn3
    .byte N09, Bn3
    .byte N02, Bn3
    .byte N05, Dn6
    .byte N05, Dn6
    .byte N08, Bn3
    .byte N02, Bn3
    .byte N05, Dn6
    .byte N05, Dn6
    .byte N05, Bn6
    .byte N06, Dn6
    .byte N05, Dn6
    .byte N05, Bn6
    .byte N06, Bn3
    .byte N04, Bn3
    .byte N06, Cn4
    .byte N04, Cn4
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W03
    .byte N09, Dn4
    .byte N24, Fn4
    .byte TIE, Fn4
    .byte W03
    .byte N09, Fn4
    .byte N17, En4
    .byte N07, En4
    .byte N17, Cn4
    .byte N07, Cn4
    .byte N17, En4
    .byte N07, En4
    .byte N76, Gn4
    .byte TIE, Gn4
    .byte W01
    .byte N44, Fs4
    .byte N07, Dn3
    .byte N07, Ds3
    .byte N06, Fn3
    .byte N07, Gn3
    .byte N06, An3
    .byte N06, As3
    .byte N09, Dn4
    .byte N02, Dn4
    .byte N05, Gn3
    .byte W05
    .byte N05, Dn4
    .byte N05, Gn3
    .byte N05, Gn3
    .byte N05, Dn4
    .byte N06, Gn4
    .byte N05, Gn3
    .byte N05, Dn4
    .byte N05, Gn4
    .byte N07, Dn4
    .byte N03, Dn4
    .byte N05, Gn4
    .byte W05
    .byte N06, Dn5
    .byte N05, Gn4
    .byte N05, Gn4
    .byte N05, Dn5
    .byte N08, Dn4
    .byte N02, Dn4
    .byte N05, Dn4
    .byte W05
    .byte N06, Gn4
    .byte N05, Dn4
    .byte N05, As3
    .byte N05, Gn4
    .byte N05, Dn4
    .byte N05, As3
    .byte N05, Gn3
    .byte N05, Dn4
    .byte N09, Fn4
    .byte N02, Fn4
    .byte N05, Dn4
    .byte W05
    .byte N05, An4
    .byte N05, Dn4
    .byte N05, Dn4
    .byte N05, An4
    .byte N06, Dn5
    .byte N05, Dn4
    .byte N05, An4
    .byte N05, Dn5
    .byte N07, Dn4
    .byte N03, Dn4
    .byte N05, Dn5
    .byte W05
    .byte N06, An5
    .byte N05, Dn5
    .byte N05, Dn5
    .byte N05, An5
    .byte N08, An3
    .byte N02, An3
    .byte N05, An4
    .byte W05
    .byte N06, Dn5
    .byte N05, An4
    .byte N05, Fn4
    .byte N05, Dn5
    .byte N05, An4
    .byte N05, Fn4
    .byte N05, Dn4
    .byte N05, An4
    .byte N09, Gs3
    .byte N02, Gs3
    .byte N05, Fn3
    .byte W05
    .byte N05, Cn4
    .byte N05, Fn3
    .byte N05, Fn3
    .byte N05, Cn4
    .byte N06, Fn4
    .byte N05, Fn3
    .byte N05, Cn4
    .byte N05, Fn4
    .byte N07, Cn4
    .byte N03, Cn4
    .byte N05, Fn4
    .byte W05
    .byte N06, Cn5
    .byte N05, Fn4
    .byte N05, Fn4
    .byte N05, Cn5
    .byte N08, Fn4
    .byte N02, Fn4
    .byte N05, Cn4
    .byte W05
    .byte N06, Fn4
    .byte N05, Cn4
    .byte N05, Gs3
    .byte N05, Fn4
    .byte N05, Cn4
    .byte N05, Gs3
    .byte N05, Fn3
    .byte N05, Cn4
    .byte N09, As3
    .byte N02, As3
    .byte N05, As3
    .byte W05
    .byte N05, Dn4
    .byte N05, As3
    .byte N05, As3
    .byte N05, Dn4
    .byte N06, Fn4
    .byte N05, As3
    .byte N05, Dn4
    .byte N05, Fn4
    .byte N07, As3
    .byte N03, As3
    .byte N05, Fn4
    .byte W05
    .byte N06, Dn5
    .byte N05, Fn4
    .byte N05, Fn4
    .byte N05, Dn5
    .byte N08, As3
    .byte N02, As3
    .byte N05, Dn4
    .byte W05
    .byte N06, Fn4
    .byte N05, Dn4
    .byte N05, As3
    .byte N05, Fn4
    .byte N05, Dn4
    .byte N05, As3
    .byte N05, Fn3
    .byte N05, Dn4
    .byte N09, Cn4
    .byte N02, Cn4
    .byte N05, Cn4
    .byte W05
    .byte N05, Gn4
    .byte N05, Cn4
    .byte N05, Cn4
    .byte N05, Gn4
    .byte N06, Cn5
    .byte N05, Cn4
    .byte N05, Gn4
    .byte N05, Cn5
    .byte N07, Gn4
    .byte N03, Gn4
    .byte N05, Cn5
    .byte W05
    .byte N06, Gn5
    .byte N05, Cn5
    .byte N05, Cn5
    .byte N05, Gn5
    .byte N08, Gn4
    .byte N02, Gn4
    .byte N05, Gn4
    .byte W05
    .byte N06, Cn5
    .byte N05, Gn4
    .byte N05, Ds4
    .byte N05, Cn5
    .byte N05, Gn4
    .byte N05, Ds4
    .byte N05, Cn4
    .byte N05, Gn4
    .byte N09, Cn5
    .byte N02, Cn5
    .byte N05, Cn4
    .byte W05
    .byte N05, Fn4
    .byte N05, Cn4
    .byte N05, Cn4
    .byte N05, Fn4
    .byte N06, An4
    .byte N05, Cn4
    .byte N05, Fn4
    .byte N05, An4
    .byte N07, Fn4
    .byte N03, Fn4
    .byte N05, An4
    .byte W05
    .byte N06, Fn5
    .byte N05, An4
    .byte N05, An4
    .byte N05, Fn5
    .byte N08, Cn4
    .byte N02, Cn4
    .byte N05, Fn4
    .byte W05
    .byte N06, An4
    .byte N05, Fn4
    .byte N05, Cn4
    .byte N05, An4
    .byte N05, Fn4
    .byte N05, Cn4
    .byte N05, An3
    .byte N05, Fn4
    .byte N09, Ds4
    .byte N02, Ds4
    .byte N05, Gn3
    .byte W05
    .byte N05, Dn4
    .byte N05, Gn3
    .byte N05, Gn3
    .byte N05, Dn4
    .byte N06, Gn4
    .byte N05, Gn3
    .byte N05, Dn4
    .byte N05, Gn4
    .byte N07, As3
    .byte N03, As3
    .byte N05, Gn4
    .byte W05
    .byte N06, Dn5
    .byte N05, Gn4
    .byte N05, Gn4
    .byte N05, Dn5
    .byte N08, Ds4
    .byte N02, Ds4
    .byte N05, Dn4
    .byte W05
    .byte N06, Gn4
    .byte N05, Dn4
    .byte N05, As3
    .byte N05, Gn4
    .byte N05, Dn4
    .byte N05, As3
    .byte N05, Gn3
    .byte N05, Dn4
    .byte N96, Fn4
    .byte TIE, Fn4
    .byte W44
    .byte W03
    .byte N76, Ds4
    .byte TIE, Ds4
    .byte W01
    .byte N60, Cn4
    .byte TIE, Cn4
    .byte W03
    .byte W17
    .byte GOTO
    .word mus_tcg_groverworld_1_mainloop1

mus_tcg_groverworld_2:
	.byte KEYSH, mus_tcg_groverworld_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
mus_tcg_groverworld_2_mainloop1:
    .byte N06, Dn4
    .byte N04, Dn4
    .byte N06, En4
    .byte N04, En4
    .byte N88, Fn4
    .byte TIE, Fn4
    .byte W01
    .byte N17, Fn4
    .byte N06, En4
    .byte N05, En4
    .byte N06, Dn4
    .byte N04, En4
    .byte N06, Cn4
    .byte N04, Dn4
    .byte N06, En4
    .byte N04, Dn4
    .byte N08, Dn4
    .byte N09, En4
    .byte N09, Dn4
    .byte W03
    .byte N06, Gn3
    .byte N04, Gn3
    .byte N72, Gn3
    .byte N17, Gn3
    .byte N06, Gn3
    .byte N04, Gn3
    .byte N06, Gn3
    .byte N04, Gn3
    .byte N24, Fn3
    .byte TIE, Fn3
    .byte W03
    .byte N09, Fn3
    .byte N24, An3
    .byte TIE, An3
    .byte W03
    .byte N09, An3
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W03
    .byte N09, Cn4
    .byte N24, En4
    .byte TIE, En4
    .byte W03
    .byte N09, En4
    .byte N08, Dn4
    .byte N09, Dn4
    .byte W09
    .byte W03
    .byte N06, Gn3
    .byte N04, Dn4
    .byte N72, Gn3
    .byte N17, Gn3
    .byte N06, Dn4
    .byte N04, Dn4
    .byte N06, En4
    .byte N04, Dn4
    .byte N88, Fn4
    .byte TIE, Fn4
    .byte W01
    .byte N17, Fn4
    .byte N06, En4
    .byte N05, En4
    .byte N06, Dn4
    .byte N04, En4
    .byte N06, Cn4
    .byte N04, Dn4
    .byte N06, En4
    .byte N04, Dn4
    .byte N08, Dn4
    .byte N09, En4
    .byte N09, Dn4
    .byte W03
    .byte N06, Gn3
    .byte N04, Gn3
    .byte N68, Gn3
    .byte N21, Gn3
    .byte N06, Gn3
    .byte N04, Gn3
    .byte N06, An3
    .byte N04, Gn3
    .byte N24, As3
    .byte TIE, As3
    .byte W03
    .byte N09, As3
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W03
    .byte N09, Dn4
    .byte N17, Cn4
    .byte N07, Cn4
    .byte N17, An3
    .byte N07, An3
    .byte N17, Fn3
    .byte N07, Fn3
    .byte N96, Gn3
    .byte TIE, Gn3
    .byte W44
    .byte W03
    .byte N10, Bn3
    .byte N17, Bn3
    .byte W09
    .byte W10
    .byte W09
    .byte N07, Bn3
    .byte N03, Bn3
    .byte N07, Bn3
    .byte N03, Bn3
    .byte N07, Bn3
    .byte N12, Bn3
    .byte N11, Bn3
    .byte N07, Bn3
    .byte W17
    .byte W02
    .byte N06, Dn4
    .byte N04, Dn4
    .byte N06, En4
    .byte N04, En4
    .byte N88, Fn4
    .byte TIE, Fn4
    .byte W01
    .byte N17, Fn4
    .byte N06, En4
    .byte N05, En4
    .byte N06, Dn4
    .byte N04, En4
    .byte N06, Cn4
    .byte N04, Dn4
    .byte N06, En4
    .byte N04, Dn4
    .byte N08, Dn4
    .byte N09, En4
    .byte N09, Dn4
    .byte W03
    .byte N06, Gn3
    .byte N04, Gn3
    .byte N72, Gn3
    .byte N17, Gn3
    .byte N06, Gn3
    .byte N04, Gn3
    .byte N06, Gn3
    .byte N04, Gn3
    .byte N24, Fn3
    .byte TIE, Fn3
    .byte W03
    .byte N09, Fn3
    .byte N24, An3
    .byte TIE, An3
    .byte W03
    .byte N09, An3
    .byte N24, Cn4
    .byte TIE, Cn4
    .byte W03
    .byte N09, Cn4
    .byte N24, En4
    .byte TIE, En4
    .byte W03
    .byte N09, En4
    .byte N08, Dn4
    .byte N09, Dn4
    .byte W09
    .byte W03
    .byte N06, Gn3
    .byte N04, Dn4
    .byte N72, Gn3
    .byte N17, Gn3
    .byte N06, Dn4
    .byte N04, Dn4
    .byte N06, En4
    .byte N04, Dn4
    .byte N88, Fn4
    .byte TIE, Fn4
    .byte W01
    .byte N17, Fn4
    .byte N06, En4
    .byte N05, En4
    .byte N06, Dn4
    .byte N04, En4
    .byte N06, Cn4
    .byte N04, Dn4
    .byte N06, En4
    .byte N04, Dn4
    .byte N08, Dn4
    .byte N09, En4
    .byte N09, Dn4
    .byte W03
    .byte N06, Gn3
    .byte N04, Gn3
    .byte N68, Gn3
    .byte N21, Gn3
    .byte N06, Gn3
    .byte N04, Gn3
    .byte N06, An3
    .byte N04, Gn3
    .byte N24, As3
    .byte TIE, As3
    .byte W03
    .byte N09, As3
    .byte N24, Dn4
    .byte TIE, Dn4
    .byte W03
    .byte N09, Dn4
    .byte N17, Cn4
    .byte N07, Cn4
    .byte N17, Gn3
    .byte N07, Gn3
    .byte N17, Cn4
    .byte N07, Cn4
    .byte N96, Dn4
    .byte TIE, Dn4
    .byte W11
    .byte N17, Dn4
    .byte N05, Dn4
    .byte N05, Dn4
    .byte N06, Fn4
    .byte N04, Fn4
    .byte N88, Gn4
    .byte TIE, Gn4
    .byte W01
    .byte N17, Gn4
    .byte N08, An4
    .byte N09, Gn4
    .byte N09, An4
    .byte W03
    .byte N06, As4
    .byte N04, As4
    .byte N09, An4
    .byte N02, An4
    .byte N08, As4
    .byte N02, As4
    .byte N06, An4
    .byte N04, As4
    .byte N06, Fn4
    .byte N04, An4
    .byte N54, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte N17, Dn4
    .byte N08, Cn4
    .byte N09, Dn4
    .byte N09, Cn4
    .byte W03
    .byte N06, As3
    .byte N04, As3
    .byte N08, Cn4
    .byte N09, As3
    .byte N09, Cn4
    .byte W03
    .byte N06, Fn4
    .byte N04, Fn4
    .byte N48, Fn4
    .byte TIE, Fn4
    .byte W03
    .byte N09, Ds4
    .byte N09, Ds4
    .byte N10, As3
    .byte N09, As3
    .byte N09, Ds4
    .byte N09, Ds4
    .byte N09, Dn4
    .byte N02, Dn4
    .byte N08, Ds4
    .byte N02, Ds4
    .byte N06, Dn4
    .byte N04, Ds4
    .byte N06, Cn4
    .byte N04, Dn4
    .byte N54, Dn4
    .byte TIE, Dn4
    .byte W01
    .byte N17, Dn4
    .byte N17, Ds4
    .byte N02, Ds4
    .byte N16, Fn4
    .byte N02, Fn4
    .byte N08, Gn4
    .byte N09, Fn4
    .byte N09, Gn4
    .byte W03
    .byte N06, Dn5
    .byte N04, Dn5
    .byte N54, Dn5
    .byte TIE, Dn5
    .byte W01
    .byte N17, Dn5
    .byte N10, Cn5
    .byte N09, Dn5
    .byte N09, Dn5
    .byte N09, Cn5
    .byte N07, Fn5
    .byte N06, Dn5
    .byte N12, Cn5
    .byte N12, Dn5
    .byte N68, An4
    .byte TIE, An4
    .byte W03
    .byte N17, An4
    .byte N06, Gn4
    .byte N04, An4
    .byte N06, Fn4
    .byte N04, Gn4
    .byte N36, Gn4
    .byte TIE, Gn4
    .byte W01
    .byte N17, Gn4
    .byte N09, Dn4
    .byte N09, Dn4
    .byte N17, Gn4
    .byte N07, Gn4
    .byte N17, An4
    .byte N07, An4
    .byte N17, As4
    .byte N07, As4
    .byte N76, As4
    .byte TIE, As4
    .byte W01
    .byte N76, An4
    .byte TIE, An4
    .byte W01
    .byte N76, Gn4
    .byte TIE, Gn4
    .byte W01
    .byte N60, Fn4
    .byte TIE, Fn4
    .byte W03
    .byte GOTO
    .word mus_tcg_groverworld_2_mainloop1

mus_tcg_groverworld_3:
	.byte KEYSH, mus_tcg_groverworld_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte VOICE, 9
    .byte VOL, 16
    .byte W17
mus_tcg_groverworld_3_mainloop1:
    .byte N24, Gn2
    .byte TIE, Gn2
    .byte W03
    .byte W09
    .byte W10
    .byte W09
    .byte N09, Gn2
    .byte N09, Gn2
    .byte N19, Gn2
    .byte N17, Gn2
    .byte W17
    .byte W02
    .byte W17
    .byte N24, Gn2
    .byte TIE, Gn2
    .byte W03
    .byte W09
    .byte W10
    .byte W09
    .byte N09, Gn2
    .byte N09, Gn2
    .byte N19, Gn2
    .byte N17, Gn2
    .byte W17
    .byte W02
    .byte W17
    .byte N24, Gn2
    .byte TIE, Gn2
    .byte W03
    .byte W09
    .byte W10
    .byte W09
    .byte N09, Gn2
    .byte N09, Gn2
    .byte N19, Gn2
    .byte N17, Gn2
    .byte W17
    .byte W02
    .byte W17
    .byte N24, Gn2
    .byte TIE, Gn2
    .byte W03
    .byte W09
    .byte W10
    .byte W09
    .byte N09, Gn2
    .byte N09, Gn2
    .byte N19, Gn2
    .byte N17, Gn2
    .byte W17
    .byte W02
    .byte N18, Dn2
    .byte N24, Gn2
    .byte TIE, Gn2
    .byte W03
    .byte W09
    .byte W10
    .byte W09
    .byte N09, Gn2
    .byte N09, Gn2
    .byte N19, Gn2
    .byte N17, Gn2
    .byte W17
    .byte W02
    .byte W17
    .byte N24, Gn2
    .byte TIE, Gn2
    .byte W03
    .byte W09
    .byte W10
    .byte W09
    .byte N09, Gn2
    .byte N09, Gn2
    .byte N19, Gn2
    .byte N17, Gn2
    .byte W17
    .byte W02
    .byte W17
    .byte N24, Ds2
    .byte TIE, Ds2
    .byte W03
    .byte W09
    .byte W10
    .byte W09
    .byte N09, Ds2
    .byte N09, Ds2
    .byte N19, Fn2
    .byte N17, Fn2
    .byte W17
    .byte W02
    .byte N18, Fn2
    .byte N24, Gn2
    .byte TIE, Gn2
    .byte W03
    .byte W09
    .byte W10
    .byte W09
    .byte N09, Gn2
    .byte N09, Gn2
    .byte N19, Gn2
    .byte N18, Gn2
    .byte W17
    .byte W02
    .byte W17
    .byte N24, Gn2
    .byte TIE, Gn2
    .byte W03
    .byte W09
    .byte W10
    .byte W09
    .byte N09, Gn2
    .byte N09, Gn2
    .byte N19, Gn2
    .byte N18, Gn2
    .byte W17
    .byte W02
    .byte N18, Dn2
    .byte N24, Gn2
    .byte TIE, Gn2
    .byte W03
    .byte W09
    .byte W10
    .byte W09
    .byte N09, Gn2
    .byte N09, Gn2
    .byte N19, Gn2
    .byte N17, Gn2
    .byte W17
    .byte W02
    .byte W17
    .byte N24, Gn2
    .byte TIE, Gn2
    .byte W03
    .byte W09
    .byte W10
    .byte W09
    .byte N09, Gn2
    .byte N09, Gn2
    .byte N19, Gn2
    .byte N17, Gn2
    .byte W17
    .byte W02
    .byte W17
    .byte N24, Gn2
    .byte TIE, Gn2
    .byte W03
    .byte W09
    .byte W10
    .byte W09
    .byte N09, Gn2
    .byte N09, Gn2
    .byte N19, Gn2
    .byte N17, Gn2
    .byte W17
    .byte W02
    .byte W17
    .byte N24, Gn2
    .byte TIE, Gn2
    .byte W03
    .byte W09
    .byte W10
    .byte W09
    .byte N09, Gn2
    .byte N09, Gn2
    .byte N19, Gn2
    .byte N17, Gn2
    .byte W17
    .byte W02
    .byte N18, Dn2
    .byte N24, Gn2
    .byte TIE, Gn2
    .byte W03
    .byte W09
    .byte W10
    .byte W09
    .byte N09, Gn2
    .byte N09, Gn2
    .byte N19, Gn2
    .byte N17, Gn2
    .byte W17
    .byte W02
    .byte W17
    .byte N24, Gn2
    .byte TIE, Gn2
    .byte W03
    .byte W09
    .byte W10
    .byte W09
    .byte N09, Gn2
    .byte N09, Gn2
    .byte N19, Gn2
    .byte N17, Gn2
    .byte W17
    .byte W02
    .byte W17
    .byte N24, As2
    .byte TIE, As2
    .byte W03
    .byte W09
    .byte W10
    .byte W09
    .byte N09, As2
    .byte N09, As2
    .byte N19, Cn3
    .byte N17, Cn3
    .byte W17
    .byte W02
    .byte N18, Cn3
    .byte N52, Dn3
    .byte TIE, Dn3
    .byte W01
    .byte N10, Dn3
    .byte N09, An2
    .byte N68, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte N24, Ds2
    .byte TIE, Ds2
    .byte W03
    .byte W09
    .byte W10
    .byte W09
    .byte N18, Ds2
    .byte W17
    .byte W02
    .byte N36, Ds2
    .byte TIE, Ds2
    .byte W01
    .byte N18, An2
    .byte N24, As2
    .byte TIE, As2
    .byte W03
    .byte W09
    .byte W10
    .byte W09
    .byte N18, As2
    .byte W17
    .byte W02
    .byte N36, As2
    .byte TIE, As2
    .byte W01
    .byte N18, As2
    .byte N24, Cs2
    .byte TIE, Cs2
    .byte W03
    .byte W09
    .byte W10
    .byte W09
    .byte N18, Cs2
    .byte W17
    .byte W02
    .byte N36, Cs2
    .byte TIE, Cs2
    .byte W01
    .byte N18, Cs2
    .byte N24, Cn2
    .byte TIE, Cn2
    .byte W03
    .byte W09
    .byte W10
    .byte W09
    .byte N18, Cn2
    .byte W10
    .byte N09, Gn3
    .byte N09, Cn4
    .byte N09, Gn3
    .byte N10, As2
    .byte N09, Fn3
    .byte N09, As3
    .byte N09, Fn3
    .byte N24, Gs2
    .byte TIE, Gs2
    .byte W03
    .byte W09
    .byte W10
    .byte W09
    .byte N18, Gs2
    .byte W17
    .byte W02
    .byte N36, Gs2
    .byte TIE, Gs2
    .byte W01
    .byte N18, Gs2
    .byte N24, Dn2
    .byte TIE, Dn2
    .byte W03
    .byte W09
    .byte W10
    .byte W09
    .byte N18, Dn2
    .byte W17
    .byte W02
    .byte N36, Dn2
    .byte TIE, Dn2
    .byte W01
    .byte N18, Dn2
    .byte N24, Ds2
    .byte TIE, Ds2
    .byte W03
    .byte W09
    .byte W10
    .byte W09
    .byte N18, Ds2
    .byte W17
    .byte W02
    .byte N36, Ds2
    .byte TIE, Ds2
    .byte W01
    .byte N18, Ds2
    .byte N96, Fn2
    .byte TIE, Fn2
    .byte W52
    .byte W01
    .byte N05, As2
    .byte N05, Bn2
    .byte N10, Cn3
    .byte N96, Fn3
    .byte TIE, Fn3
    .byte W52
    .byte W01
    .byte W17
    .byte W02
    .byte GOTO
    .word mus_tcg_groverworld_3_mainloop1

mus_tcg_groverworld_4:
	.byte KEYSH, mus_tcg_groverworld_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
    .byte W17
mus_tcg_groverworld_4_mainloop1:
    .byte N10, Dn2
    .byte N09, Dn2
    .byte N07, En2
    .byte N06, En2
    .byte N06, En2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N07, En2
    .byte N07, En2
    .byte N06, En2
    .byte N17, Dn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N10, Dn2
    .byte N09, Dn2
    .byte N07, En2
    .byte N06, En2
    .byte N06, En2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N07, En2
    .byte N07, En2
    .byte N06, En2
    .byte N17, Dn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N10, Dn2
    .byte N09, Dn2
    .byte N07, En2
    .byte N06, En2
    .byte N06, En2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N07, En2
    .byte N07, En2
    .byte N06, En2
    .byte N17, Dn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N10, Dn2
    .byte N09, Dn2
    .byte N07, En2
    .byte N06, En2
    .byte N06, En2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N07, En2
    .byte N07, En2
    .byte N06, En2
    .byte N17, Dn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N10, Dn2
    .byte N09, Dn2
    .byte N07, En2
    .byte N06, En2
    .byte N06, En2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N07, En2
    .byte N07, En2
    .byte N06, En2
    .byte N17, Dn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N10, Dn2
    .byte N09, Dn2
    .byte N07, En2
    .byte N06, En2
    .byte N06, En2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N07, En2
    .byte N07, En2
    .byte N06, En2
    .byte N17, Dn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N10, Dn2
    .byte N09, Dn2
    .byte N07, En2
    .byte N06, En2
    .byte N06, En2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N07, En2
    .byte N07, En2
    .byte N06, En2
    .byte N17, Dn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N10, Dn2
    .byte N09, Dn2
    .byte N07, En2
    .byte N06, En2
    .byte N06, En2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N07, En2
    .byte N07, En2
    .byte N06, En2
    .byte N17, Dn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N10, Dn2
    .byte N09, Dn2
    .byte N07, En2
    .byte N06, En2
    .byte N06, En2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N07, En2
    .byte N07, En2
    .byte N06, En2
    .byte N17, Dn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N10, Dn2
    .byte N09, Dn2
    .byte N07, En2
    .byte N06, En2
    .byte N06, En2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N07, En2
    .byte N07, En2
    .byte N06, En2
    .byte N17, Dn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N10, Dn2
    .byte N09, Dn2
    .byte N07, En2
    .byte N06, En2
    .byte N06, En2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N07, En2
    .byte N07, En2
    .byte N06, En2
    .byte N17, Dn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N10, Dn2
    .byte N09, Dn2
    .byte N07, En2
    .byte N06, En2
    .byte N06, En2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N07, En2
    .byte N07, En2
    .byte N06, En2
    .byte N17, Dn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N10, Dn2
    .byte N09, Dn2
    .byte N07, En2
    .byte N06, En2
    .byte N06, En2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N07, En2
    .byte N07, En2
    .byte N06, En2
    .byte N17, Dn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N10, Dn2
    .byte N09, Dn2
    .byte N07, En2
    .byte N06, En2
    .byte N06, En2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N07, En2
    .byte N07, En2
    .byte N06, En2
    .byte N17, Dn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N10, Dn2
    .byte N09, Dn2
    .byte N07, En2
    .byte N06, En2
    .byte N06, En2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N07, En2
    .byte N07, En2
    .byte N06, En2
    .byte N17, Dn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N10, Dn2
    .byte N09, Dn2
    .byte N07, En2
    .byte N06, En2
    .byte N06, En2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N07, En2
    .byte N07, En2
    .byte N06, En2
    .byte N17, Dn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N10, Dn2
    .byte N09, Dn2
    .byte N07, En2
    .byte N06, En2
    .byte N06, En2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N10, Dn2
    .byte N09, Dn2
    .byte N17, Dn2
    .byte N07, En2
    .byte N07, En2
    .byte N06, En2
    .byte N07, En2
    .byte N06, En2
    .byte N06, En2
    .byte N10, Dn2
    .byte N09, Dn2
    .byte N07, En2
    .byte N06, En2
    .byte N06, En2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N17, Dn2
    .byte W02
    .byte N07, En2
    .byte N06, En2
    .byte N06, En2
    .byte N10, Dn2
    .byte N09, Dn2
    .byte N07, En2
    .byte N06, En2
    .byte N06, En2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N17, Dn2
    .byte W02
    .byte N07, En2
    .byte N06, En2
    .byte N06, En2
    .byte N10, Dn2
    .byte N09, Dn2
    .byte N07, En2
    .byte N06, En2
    .byte N06, En2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N17, Dn2
    .byte W02
    .byte N07, En2
    .byte N06, En2
    .byte N06, En2
    .byte N10, Dn2
    .byte N09, Dn2
    .byte N07, En2
    .byte N06, En2
    .byte N06, En2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N17, Dn2
    .byte W02
    .byte N07, En2
    .byte N06, En2
    .byte N06, En2
    .byte N10, Dn2
    .byte N09, Dn2
    .byte N07, En2
    .byte N06, En2
    .byte N06, En2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N17, Dn2
    .byte W02
    .byte N07, En2
    .byte N06, En2
    .byte N06, En2
    .byte N10, Dn2
    .byte N09, Dn2
    .byte N07, En2
    .byte N06, En2
    .byte N06, En2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N17, Dn2
    .byte W02
    .byte N07, En2
    .byte N06, En2
    .byte N06, En2
    .byte N10, Dn2
    .byte N09, Dn2
    .byte N07, En2
    .byte N06, En2
    .byte N06, En2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N17, Dn2
    .byte W02
    .byte N17, Dn2
    .byte N17, Dn2
    .byte W02
    .byte N07, En2
    .byte N06, En2
    .byte N06, En2
    .byte N96, Bn2
    .byte TIE, Bn2
    .byte W44
    .byte W03
    .byte W96
    .byte W44
    .byte W03
    .byte GOTO
    .word mus_tcg_groverworld_4_mainloop1

@******************************************************@
	.align 2

mus_tcg_groverworld:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_groverworld_pri	@ Priority
	.byte mus_tcg_groverworld_rev	@ Reverb

	.word mus_tcg_groverworld_grp

	.word mus_tcg_groverworld_1
	.word mus_tcg_groverworld_2
	.word mus_tcg_groverworld_3
	.word mus_tcg_groverworld_4

	.end
