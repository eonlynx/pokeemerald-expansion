	.include "MPlayDef.s"

	.equ mus_tcg_fort2_grp, voicegroup_tcg_gbc
	.equ mus_tcg_fort2_pri, 0
	.equ mus_tcg_fort2_rev, reverb_set+50
	.equ mus_tcg_fort2_mvl, 80
	.equ mus_tcg_fort2_key, 0
	.equ mus_tcg_fort2_tbs, 1

	.section .rodata
	.global mus_tcg_fort2
	.align 2

mus_tcg_fort2_1:
	.byte KEYSH, mus_tcg_fort2_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
mus_tcg_fort2_1_mainloop1:
    .byte N05, En4
    .byte N05, En4
    .byte N04, En5
    .byte N05, En4
    .byte N05, En6
    .byte N05, En5
    .byte N04, En5
    .byte N05, En6
    .byte N05, En7
    .byte N05, En5
    .byte N04, En4
    .byte N05, En7
    .byte N05, En5
    .byte N05, En4
    .byte N04, En6
    .byte N05, En5
    .byte N05, En4
    .byte N05, En6
    .byte N04, En5
    .byte N05, En4
    .byte N05, En6
    .byte N05, En5
    .byte N04, En5
    .byte N05, En6
    .byte N05, En7
    .byte N05, En5
    .byte N04, En4
    .byte N05, En7
    .byte N05, En5
    .byte N05, En4
    .byte N04, En6
    .byte N05, En5
    .byte N05, En4
    .byte N05, En6
    .byte N04, En5
    .byte N05, En4
    .byte N05, En6
    .byte N05, En5
    .byte N04, En5
    .byte N05, En6
    .byte N05, En7
    .byte N05, En5
    .byte N04, En4
    .byte N05, En7
    .byte N05, En5
    .byte N05, En4
    .byte N04, En6
    .byte N05, En5
    .byte N05, En4
    .byte N05, En6
    .byte N04, En5
    .byte N05, En4
    .byte N05, En6
    .byte N05, En5
    .byte N04, En5
    .byte N05, En6
    .byte N05, En7
    .byte N05, En5
    .byte N04, En4
    .byte N05, En7
    .byte N05, En5
    .byte N05, En4
    .byte N04, En6
    .byte N05, En5
    .byte N05, En4
    .byte N05, En6
    .byte N04, En5
    .byte N05, En4
    .byte N05, En6
    .byte N05, En5
    .byte N04, En5
    .byte N05, En6
    .byte N05, En7
    .byte N05, En5
    .byte N04, En4
    .byte N05, En7
    .byte N05, En5
    .byte N05, En4
    .byte N04, En6
    .byte N05, En5
    .byte N05, En4
    .byte N05, En6
    .byte N04, En5
    .byte N05, En4
    .byte N05, En6
    .byte N05, En5
    .byte N04, En5
    .byte N05, En6
    .byte N05, En7
    .byte N05, En5
    .byte N04, En4
    .byte N05, En7
    .byte N05, En5
    .byte N05, En4
    .byte N04, En6
    .byte N05, En5
    .byte N05, En4
    .byte N05, En6
    .byte N04, En5
    .byte N05, En4
    .byte N05, En6
    .byte N05, En5
    .byte N04, En5
    .byte N05, En6
    .byte N05, En7
    .byte N05, En5
    .byte N04, En4
    .byte N05, En7
    .byte N05, En5
    .byte N05, En4
    .byte N04, En6
    .byte N05, En5
    .byte N05, En4
    .byte N05, En6
    .byte N04, En5
    .byte N05, En4
    .byte N05, En6
    .byte N05, En5
    .byte N04, En5
    .byte N05, En6
    .byte N05, En7
    .byte N05, En5
    .byte N04, En4
    .byte N05, En7
    .byte N05, En5
    .byte N05, En4
    .byte N04, En6
    .byte N05, En5
    .byte N05, En4
    .byte N05, En6
    .byte N04, En5
    .byte N05, En4
    .byte N05, En6
    .byte N05, En5
    .byte N04, En5
    .byte N05, En6
    .byte N05, En7
    .byte N05, En5
    .byte N04, En4
    .byte N05, En7
    .byte N05, En5
    .byte N05, En4
    .byte N04, En6
    .byte N05, En5
    .byte N05, En4
    .byte N05, En6
    .byte N04, En5
    .byte N05, En4
    .byte N05, En6
    .byte N05, En5
    .byte N04, En5
    .byte N05, En6
    .byte N05, En7
    .byte N05, En5
    .byte N04, En4
    .byte N05, En7
    .byte N05, En5
    .byte N05, En4
    .byte N04, En6
    .byte N05, En5
    .byte N05, En4
    .byte N05, En6
    .byte N04, En5
    .byte N05, En4
    .byte N05, En6
    .byte N05, En5
    .byte N04, En5
    .byte N05, En6
    .byte N05, En7
    .byte N05, En5
    .byte N04, En4
    .byte N05, En7
    .byte N05, En5
    .byte N05, En4
    .byte N04, En6
    .byte N05, En5
    .byte N05, En4
    .byte N05, En6
    .byte N04, En5
    .byte N05, En4
    .byte N05, En6
    .byte N05, En5
    .byte N04, En5
    .byte N05, En6
    .byte N05, En7
    .byte N05, En5
    .byte N04, En4
    .byte N05, En7
    .byte N05, En5
    .byte N05, En4
    .byte N04, En6
    .byte N05, En5
    .byte N05, En4
    .byte N05, En6
    .byte N04, En5
    .byte N05, En4
    .byte N05, En6
    .byte N05, En5
    .byte N04, En5
    .byte N05, En6
    .byte N05, En7
    .byte N05, En5
    .byte N04, En4
    .byte N05, En7
    .byte N05, En5
    .byte N05, En4
    .byte N04, En6
    .byte N05, En5
    .byte N05, En4
    .byte N05, En6
    .byte N04, En5
    .byte N05, En4
    .byte N05, En6
    .byte N05, En5
    .byte N04, En5
    .byte N05, En6
    .byte N05, En7
    .byte N05, En5
    .byte N04, En4
    .byte N05, En7
    .byte N05, En5
    .byte N05, En4
    .byte N04, En6
    .byte N05, En5
    .byte N05, En4
    .byte N05, En6
    .byte N04, En5
    .byte N05, En4
    .byte N05, En6
    .byte N05, En5
    .byte N04, En5
    .byte N05, En6
    .byte N05, En7
    .byte N05, En5
    .byte N04, En4
    .byte N05, En7
    .byte N05, En5
    .byte N05, En4
    .byte N04, En6
    .byte N05, En5
    .byte N05, En4
    .byte N05, En6
    .byte N04, En5
    .byte N05, En4
    .byte N05, En6
    .byte N05, En5
    .byte N04, En5
    .byte N05, En6
    .byte N05, En7
    .byte N05, En5
    .byte N04, En4
    .byte N05, En7
    .byte N05, En5
    .byte N05, En4
    .byte N04, En6
    .byte N05, En5
    .byte W09
    .byte W05
    .byte N04, Gn5
    .byte W05
    .byte W09
    .byte N05, Gn5
    .byte N04, Fs5
    .byte N05, Gn5
    .byte W09
    .byte W05
    .byte N04, Gn5
    .byte W05
    .byte W09
    .byte N05, Gn5
    .byte N04, Fs5
    .byte N05, Gn5
    .byte W09
    .byte W05
    .byte N04, Gn5
    .byte W05
    .byte W09
    .byte N04, An4
    .byte W05
    .byte N05, Cn5
    .byte W05
    .byte N04, An4
    .byte W05
    .byte N05, Cn5
    .byte W05
    .byte N04, An4
    .byte W05
    .byte N05, Cn5
    .byte W05
    .byte N04, En5
    .byte W13
    .byte N04, An4
    .byte W05
    .byte N05, Cn5
    .byte W05
    .byte N04, An4
    .byte W05
    .byte N05, Cn5
    .byte W05
    .byte N04, An4
    .byte W05
    .byte N05, Cn5
    .byte N05, En5
    .byte N04, Ds5
    .byte N05, En5
    .byte W09
    .byte W05
    .byte N04, Gn5
    .byte W05
    .byte W09
    .byte N04, Bn4
    .byte W05
    .byte N05, Dn5
    .byte W05
    .byte N04, Bn4
    .byte W05
    .byte N05, Dn5
    .byte W05
    .byte N04, Bn4
    .byte W05
    .byte N05, Dn5
    .byte W05
    .byte N04, Gn5
    .byte W13
    .byte N04, Bn4
    .byte W05
    .byte N05, Dn5
    .byte W05
    .byte N04, Bn4
    .byte W05
    .byte N05, Dn5
    .byte N05, Fs4
    .byte N17, Gn4
    .byte N04, Gn4
    .byte W05
    .byte W09
    .byte W05
    .byte N04, Gn3
    .byte W05
    .byte W09
    .byte N05, Gn3
    .byte N04, Fs3
    .byte N05, Gn3
    .byte W09
    .byte W05
    .byte N04, Gn3
    .byte W05
    .byte W09
    .byte N05, Gn3
    .byte N04, Fs3
    .byte N05, Gn3
    .byte W09
    .byte W05
    .byte N04, Gn3
    .byte W05
    .byte W09
    .byte N04, An3
    .byte W05
    .byte N05, Dn4
    .byte W05
    .byte N04, An3
    .byte W05
    .byte N05, Fs4
    .byte W05
    .byte N04, An3
    .byte W05
    .byte N05, Dn4
    .byte W05
    .byte N04, An4
    .byte W13
    .byte N04, An3
    .byte W05
    .byte N05, Dn4
    .byte W05
    .byte N04, An3
    .byte W05
    .byte N05, Gn4
    .byte W05
    .byte N04, An3
    .byte W05
    .byte N05, Fs4
    .byte W05
    .byte N04, An3
    .byte W05
    .byte W09
    .byte W05
    .byte N04, Gn3
    .byte W05
    .byte W09
    .byte N05, Gn3
    .byte N04, Fs3
    .byte N05, Gn3
    .byte N05, Fn3
    .byte N05, Fn3
    .byte N04, Fn3
    .byte N13, Fn3
    .byte N04, Fn3
    .byte N13, Fn3
    .byte N04, Fn3
    .byte N13, Fn3
    .byte N04, Cn3
    .byte N13, Cn3
    .byte N04, Fn3
    .byte N13, Fn3
    .byte N04, Fn3
    .byte N05, Fn3
    .byte N12, Gn3
    .byte N05, Gn3
    .byte N12, Gn3
    .byte N05, Gn3
    .byte N05, Fn3
    .byte N05, Fn3
    .byte N04, Fn3
    .byte N13, Fn3
    .byte N04, Fn3
    .byte N13, Fn3
    .byte N04, Fn3
    .byte N13, Fn3
    .byte N04, Cn3
    .byte N13, Cn3
    .byte N04, Fn3
    .byte N13, Fn3
    .byte N04, Fn3
    .byte N05, Fn3
    .byte N32, Gn3
    .byte N05, Fn3
    .byte N05, Fn3
    .byte N04, Fn3
    .byte N13, Fn3
    .byte N04, Fn3
    .byte N13, Fn3
    .byte N04, Fn3
    .byte N13, Fn3
    .byte N04, Cn3
    .byte N13, Cn3
    .byte N04, Fn3
    .byte N13, Fn3
    .byte N04, Fn3
    .byte N05, Fn3
    .byte N12, Gn3
    .byte N05, Gn3
    .byte N12, Gn3
    .byte N05, Gn3
    .byte N05, Fn3
    .byte N05, Fn3
    .byte N04, Fn3
    .byte N13, Fn3
    .byte N04, Fn3
    .byte N13, Fn3
    .byte N04, Fn3
    .byte N13, Fn3
    .byte N04, Cn3
    .byte N13, Cn3
    .byte N04, Fn3
    .byte N13, Fn3
    .byte N04, Fn3
    .byte N05, Fn3
    .byte N32, Gn3
    .byte N05, Fn3
    .byte N05, Fn3
    .byte N04, Fn3
    .byte N13, Fn3
    .byte N04, Fn3
    .byte N13, Fn3
    .byte N04, Fn3
    .byte N13, Fn3
    .byte N04, Cn3
    .byte N13, Cn3
    .byte N04, Fn3
    .byte N13, Fn3
    .byte N04, Fn3
    .byte N05, Fn3
    .byte N12, Gn3
    .byte N05, Gn3
    .byte N12, Gn3
    .byte N05, Gn3
    .byte N05, Fn3
    .byte N05, Fn3
    .byte N04, Fn3
    .byte N13, Fn3
    .byte N04, Fn3
    .byte N13, Fn3
    .byte N04, Fn3
    .byte N13, Fn3
    .byte N04, Cn3
    .byte N13, Cn3
    .byte N04, Fn3
    .byte N13, Fn3
    .byte N04, Fn3
    .byte N05, Fn3
    .byte N32, Gn3
    .byte N05, Fn3
    .byte N05, Fn3
    .byte N04, Fn3
    .byte N13, Fn3
    .byte N04, Fn3
    .byte N13, Fn3
    .byte N04, Fn3
    .byte N13, Fn3
    .byte N04, Cn3
    .byte N13, Cn3
    .byte N04, Fn3
    .byte N13, Fn3
    .byte N04, Fn3
    .byte N05, Fn3
    .byte N12, Gn3
    .byte N05, Gn3
    .byte N12, Gn3
    .byte N05, Gn3
    .byte N05, Fn3
    .byte N05, Fn3
    .byte N04, Fn3
    .byte N13, Fn3
    .byte N04, Fn3
    .byte N13, Fn3
    .byte N04, Fn3
    .byte N13, Fn3
    .byte N04, Cn3
    .byte N05, Cn3
    .byte N03, Cn3
    .byte N14, Cs3
    .byte N09, Cs3
    .byte N16, Ds3
    .byte N08, Ds3
    .byte N24, En3
    .byte TIE, En3
    .byte W01
    .byte N06, An3
    .byte N03, An3
    .byte N05, Dn3
    .byte N05, Dn3
    .byte N04, Ds3
    .byte N05, Ds3
    .byte N05, En3
    .byte N05, En3
    .byte N04, Bn2
    .byte N13, Bn2
    .byte N06, Gn3
    .byte N03, Gn3
    .byte N05, An2
    .byte N05, An2
    .byte N04, As2
    .byte N05, As2
    .byte N05, Bn2
    .byte N05, Bn2
    .byte N06, Gn4
    .byte N03, Gn4
    .byte GOTO
    .word mus_tcg_fort2_1_mainloop1

mus_tcg_fort2_2:
	.byte KEYSH, mus_tcg_fort2_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
mus_tcg_fort2_2_mainloop1:
    .byte W09
    .byte N04, Bn3
    .byte W05
    .byte N05, Dn4
    .byte W05
    .byte N04, Bn3
    .byte W05
    .byte N05, Fs4
    .byte W05
    .byte N04, Bn3
    .byte W05
    .byte N05, Dn4
    .byte W05
    .byte N04, An4
    .byte W13
    .byte N04, Bn3
    .byte W05
    .byte N05, Dn4
    .byte W05
    .byte N04, Bn3
    .byte W05
    .byte N05, Gn4
    .byte W05
    .byte N04, Bn3
    .byte W05
    .byte N05, Fs4
    .byte W05
    .byte N04, Gn4
    .byte W05
    .byte W09
    .byte N04, Bn3
    .byte W05
    .byte N05, Dn4
    .byte W05
    .byte N04, Bn3
    .byte W05
    .byte N05, Fs4
    .byte W05
    .byte N04, Bn3
    .byte W05
    .byte N05, Dn4
    .byte W05
    .byte N04, An4
    .byte W13
    .byte N04, Bn3
    .byte W05
    .byte N05, Dn4
    .byte W05
    .byte N04, Bn3
    .byte W05
    .byte N05, Gn4
    .byte W05
    .byte N04, Bn3
    .byte W05
    .byte N05, Fs4
    .byte N05, Gn4
    .byte N04, Fs4
    .byte N05, Gn4
    .byte W09
    .byte N04, Bn3
    .byte W05
    .byte N05, Dn4
    .byte W05
    .byte N04, Bn3
    .byte W05
    .byte N05, Fs4
    .byte W05
    .byte N04, Bn3
    .byte W05
    .byte N05, Dn4
    .byte W05
    .byte N04, An4
    .byte W13
    .byte N04, Bn3
    .byte W05
    .byte N05, Dn4
    .byte W05
    .byte N04, Bn3
    .byte W05
    .byte N05, Gn4
    .byte W05
    .byte N04, Bn3
    .byte W05
    .byte N05, Fs4
    .byte W05
    .byte N04, Gn4
    .byte W05
    .byte W09
    .byte N04, Bn3
    .byte W05
    .byte N05, Dn4
    .byte W05
    .byte N04, Bn3
    .byte W05
    .byte N05, Fs4
    .byte W05
    .byte N04, Bn3
    .byte W05
    .byte N05, Dn4
    .byte W05
    .byte N04, An4
    .byte W13
    .byte N04, Bn3
    .byte W05
    .byte N05, Dn4
    .byte W05
    .byte N04, Bn3
    .byte W05
    .byte N05, Gn4
    .byte W05
    .byte N04, Bn3
    .byte W05
    .byte N05, Fs4
    .byte N05, Gn4
    .byte N04, Fs4
    .byte N05, Gn4
    .byte W09
    .byte N04, Bn3
    .byte W05
    .byte N05, Dn4
    .byte W05
    .byte N04, Bn3
    .byte W05
    .byte N05, Fs4
    .byte W05
    .byte N04, Bn3
    .byte W05
    .byte N05, Dn4
    .byte W05
    .byte N04, An4
    .byte W13
    .byte N04, Bn3
    .byte W05
    .byte N05, Dn4
    .byte W05
    .byte N04, Bn3
    .byte W05
    .byte N05, Gn4
    .byte W05
    .byte N04, Bn3
    .byte W05
    .byte N05, Fs4
    .byte W05
    .byte N04, Gn4
    .byte W05
    .byte W09
    .byte N04, Bn3
    .byte W05
    .byte N05, Dn4
    .byte W05
    .byte N04, Bn3
    .byte W05
    .byte N05, Fs4
    .byte W05
    .byte N04, Bn3
    .byte W05
    .byte N05, Dn4
    .byte W05
    .byte N04, An4
    .byte W13
    .byte N04, Bn3
    .byte W05
    .byte N05, Dn4
    .byte W05
    .byte N04, Bn3
    .byte W05
    .byte N05, Gn4
    .byte W05
    .byte N04, Bn3
    .byte W05
    .byte N05, Fs4
    .byte N05, Gn4
    .byte N04, Fs4
    .byte N05, Gn4
    .byte W09
    .byte N04, Bn3
    .byte W05
    .byte N05, Dn4
    .byte W05
    .byte N04, Bn3
    .byte W05
    .byte N05, Fs4
    .byte W05
    .byte N04, Bn3
    .byte W05
    .byte N05, Dn4
    .byte W05
    .byte N04, An4
    .byte W13
    .byte N04, Bn3
    .byte W05
    .byte N05, Dn4
    .byte W05
    .byte N04, Bn3
    .byte W05
    .byte N05, Gn4
    .byte W05
    .byte N04, Bn3
    .byte W05
    .byte N05, Fs4
    .byte W05
    .byte N04, Gn4
    .byte W05
    .byte W09
    .byte N04, Bn3
    .byte W05
    .byte N05, Dn4
    .byte W05
    .byte N04, Bn3
    .byte W05
    .byte N05, Fs4
    .byte W05
    .byte N04, Bn3
    .byte W05
    .byte N05, Dn4
    .byte W05
    .byte N04, An4
    .byte W13
    .byte N04, Bn3
    .byte W05
    .byte N05, Dn4
    .byte W05
    .byte N04, Bn3
    .byte W05
    .byte N05, Gn4
    .byte W05
    .byte N04, Bn3
    .byte W05
    .byte N05, Fs4
    .byte N05, Gn4
    .byte N04, Fs4
    .byte N05, Gn4
    .byte N16, Bn3
    .byte N09, Dn4
    .byte N08, Dn4
    .byte N16, Fs4
    .byte N09, En4
    .byte N08, En4
    .byte N03, Gs4
    .byte N23, An4
    .byte N08, Gn4
    .byte N16, Gn4
    .byte N64, Cs4
    .byte TIE, Cs4
    .byte W01
    .byte N16, Cs4
    .byte N05, Cs4
    .byte N12, Cs4
    .byte N05, Dn4
    .byte N12, Dn4
    .byte N06, Cs4
    .byte N06, Dn4
    .byte N06, Cs4
    .byte N09, An3
    .byte N08, An3
    .byte N04, As3
    .byte N96, Bn3
    .byte TIE, Bn3
    .byte W96
    .byte W28
    .byte W01
    .byte N16, Bn3
    .byte W09
    .byte N04, An3
    .byte N05, As3
    .byte N16, Bn3
    .byte N09, Dn4
    .byte N08, Dn4
    .byte N16, Fs4
    .byte N09, En4
    .byte N08, En4
    .byte N03, Gs4
    .byte N23, An4
    .byte N08, Gn4
    .byte N16, Gn4
    .byte N96, Cn4
    .byte TIE, Cn4
    .byte W05
    .byte N11, Cn4
    .byte N06, Bn3
    .byte N06, Cn4
    .byte N06, Bn3
    .byte N09, Gn3
    .byte N08, Gn3
    .byte N03, Gs3
    .byte N23, An3
    .byte N96, Dn4
    .byte TIE, Dn4
    .byte W96
    .byte W08
    .byte N09, Dn4
    .byte N16, Ds4
    .byte N04, An3
    .byte N05, As3
    .byte N16, Bn3
    .byte N09, Dn4
    .byte N08, Dn4
    .byte N16, Fs4
    .byte N09, En4
    .byte N08, En4
    .byte N03, Gs4
    .byte N23, An4
    .byte N08, Gn4
    .byte N16, Gn4
    .byte N64, Cs4
    .byte TIE, Cs4
    .byte W01
    .byte N16, Cs4
    .byte N05, Cs4
    .byte N12, Cs4
    .byte N05, Dn4
    .byte N12, Dn4
    .byte N06, Cs4
    .byte N06, Dn4
    .byte N06, Cs4
    .byte N09, An3
    .byte N08, An3
    .byte N04, As3
    .byte N96, Bn3
    .byte TIE, Bn3
    .byte W76
    .byte W01
    .byte N09, Bn3
    .byte N04, En4
    .byte N05, Fn4
    .byte N16, Fs4
    .byte N09, Gn4
    .byte N08, Gn4
    .byte N16, An4
    .byte N09, Bn4
    .byte N08, Bn4
    .byte N03, Fn4
    .byte N23, Fs4
    .byte N56, En4
    .byte N16, En4
    .byte N03, Gs4
    .byte N23, An4
    .byte N04, Gs4
    .byte N05, Gn4
    .byte N48, Fs4
    .byte N16, Fs4
    .byte N05, Fs4
    .byte N12, Fs4
    .byte N05, Gn4
    .byte N12, Gn4
    .byte N06, Fs4
    .byte N06, Gn4
    .byte N06, Fs4
    .byte N09, Dn4
    .byte N08, Dn4
    .byte N04, Fn4
    .byte N96, Fs4
    .byte TIE, Fs4
    .byte W28
    .byte W01
    .byte N96, En4
    .byte N32, En4
    .byte N09, As3
    .byte N08, Cn4
    .byte N09, Fn4
    .byte N06, As4
    .byte N11, As4
    .byte N06, An4
    .byte N11, An4
    .byte N06, Fn4
    .byte N11, Fn4
    .byte N06, Gn4
    .byte N11, Gn4
    .byte N04, Cn4
    .byte N05, Cn4
    .byte N32, Cn4
    .byte TIE, Cn4
    .byte W01
    .byte N09, As3
    .byte N08, Cn4
    .byte N09, Fn4
    .byte N06, As4
    .byte N11, As4
    .byte N06, An4
    .byte N11, An4
    .byte N06, Fn4
    .byte N11, Fn4
    .byte N06, Gn4
    .byte N11, Gn4
    .byte N04, Cn5
    .byte N05, Cn5
    .byte N32, Cn5
    .byte TIE, Cn5
    .byte W01
    .byte N09, As3
    .byte N08, Cn4
    .byte N09, Fn4
    .byte N06, As4
    .byte N11, As4
    .byte N06, An4
    .byte N11, An4
    .byte N06, Fn4
    .byte N11, Fn4
    .byte N06, Gn4
    .byte N11, Gn4
    .byte N04, Cn4
    .byte N05, Cn4
    .byte N32, Cn4
    .byte TIE, Cn4
    .byte W01
    .byte N09, As3
    .byte N08, Cn4
    .byte N09, Fn4
    .byte N06, As4
    .byte N11, As4
    .byte N06, An4
    .byte N11, An4
    .byte N06, Fn4
    .byte N11, Fn4
    .byte N06, Gn4
    .byte N11, Gn4
    .byte N04, Cn5
    .byte N05, Cn5
    .byte N32, Cn5
    .byte TIE, Cn5
    .byte W01
    .byte N09, Cs4
    .byte N08, Ds4
    .byte N09, Gs4
    .byte N06, Cs5
    .byte N11, Cs5
    .byte N06, Cn5
    .byte N11, Cn5
    .byte N06, Gs4
    .byte N11, Gs4
    .byte N06, As4
    .byte N11, As4
    .byte N04, Ds4
    .byte N05, Ds4
    .byte N32, Ds4
    .byte TIE, Ds4
    .byte W01
    .byte N09, Cs4
    .byte N08, Ds4
    .byte N09, Gs4
    .byte N06, Cs5
    .byte N11, Cs5
    .byte N06, Cn5
    .byte N11, Cn5
    .byte N06, Gs4
    .byte N11, Gs4
    .byte N06, As4
    .byte N11, As4
    .byte N04, Ds5
    .byte N05, Ds5
    .byte N32, Ds5
    .byte TIE, Ds5
    .byte W01
    .byte N09, Cs4
    .byte N08, Ds4
    .byte N09, Gs4
    .byte N06, Cs5
    .byte N11, Cs5
    .byte N06, Cn5
    .byte N11, Cn5
    .byte N06, Gs4
    .byte N11, Gs4
    .byte N06, As4
    .byte N11, As4
    .byte N04, Ds4
    .byte N05, Ds4
    .byte N32, Ds4
    .byte TIE, Ds4
    .byte W01
    .byte N09, Cs4
    .byte N08, Ds4
    .byte N09, Gs4
    .byte N06, Cs5
    .byte N11, Cs5
    .byte N06, Cn5
    .byte N11, Cn5
    .byte N04, Gs4
    .byte N05, Gs4
    .byte N03, Gn4
    .byte N14, Gs4
    .byte N09, Gs4
    .byte N16, As4
    .byte N08, As4
    .byte N48, Bn4
    .byte N16, Bn4
    .byte N03, As4
    .byte N44, Bn4
    .byte TIE, Bn4
    .byte W02
    .byte GOTO
    .word mus_tcg_fort2_2_mainloop1

mus_tcg_fort2_3:
	.byte KEYSH, mus_tcg_fort2_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte VOICE, 13
    .byte VOL, 32
    .byte W16
    .byte W16
    .byte N05, Dn4
    .byte W05
    .byte W16
    .byte N04, Fs4
    .byte W05
    .byte W16
    .byte W16
    .byte N05, Dn4
    .byte W05
    .byte W08
    .byte N05, Dn4
    .byte W05
    .byte W08
mus_tcg_fort2_3_mainloop1:
    .byte W16
    .byte W16
    .byte N05, Dn4
    .byte W05
    .byte W16
    .byte N04, Fs4
    .byte W05
    .byte W16
    .byte W16
    .byte N05, Dn4
    .byte W05
    .byte W08
    .byte N05, Dn4
    .byte W05
    .byte W08
    .byte W16
    .byte W16
    .byte N05, Dn4
    .byte W05
    .byte W16
    .byte N04, Fs4
    .byte W05
    .byte W16
    .byte W16
    .byte N05, Dn4
    .byte W05
    .byte W08
    .byte N05, Dn4
    .byte W05
    .byte W08
    .byte W16
    .byte W16
    .byte N05, Dn4
    .byte W05
    .byte W16
    .byte N04, Fs4
    .byte W05
    .byte W16
    .byte W16
    .byte N05, Dn4
    .byte W05
    .byte W08
    .byte VOL, 16
    .byte N03, An2
    .byte N03, As2
    .byte N12, Bn2
    .byte N16, En2
    .byte W09
    .byte N08, En2
    .byte N05, Dn4
    .byte W05
    .byte N08, En2
    .byte N09, Dn3
    .byte N04, Fs4
    .byte W05
    .byte N09, En3
    .byte N08, En2
    .byte N02, En2
    .byte W08
    .byte N08, En2
    .byte N05, Dn4
    .byte W05
    .byte N08, En3
    .byte N05, Dn4
    .byte W05
    .byte N08, En3
    .byte N05, En2
    .byte W05
    .byte N08, En2
    .byte W09
    .byte N08, En2
    .byte N05, Dn4
    .byte W05
    .byte N08, En2
    .byte N09, Dn3
    .byte N04, Fs4
    .byte W05
    .byte N09, En3
    .byte N08, En2
    .byte N02, En2
    .byte W08
    .byte N08, En2
    .byte N05, Dn4
    .byte W05
    .byte N08, En3
    .byte N05, Dn4
    .byte W05
    .byte N08, En3
    .byte N16, En2
    .byte W09
    .byte N08, En2
    .byte N05, Dn4
    .byte W05
    .byte N08, En2
    .byte N09, Dn3
    .byte N04, Fs4
    .byte W05
    .byte N09, En3
    .byte N08, En2
    .byte N02, En2
    .byte W08
    .byte N08, En2
    .byte N05, Dn4
    .byte W05
    .byte N08, En3
    .byte N05, Dn4
    .byte W05
    .byte N08, En3
    .byte N05, En2
    .byte W05
    .byte N08, En2
    .byte W09
    .byte N08, En2
    .byte N05, Dn4
    .byte W05
    .byte N08, En2
    .byte N09, Dn3
    .byte N04, Fs4
    .byte W05
    .byte N09, En3
    .byte N08, En2
    .byte N02, En2
    .byte W08
    .byte N08, En2
    .byte N05, Dn4
    .byte W05
    .byte N08, En3
    .byte N05, Dn4
    .byte W05
    .byte N08, En3
    .byte N16, En2
    .byte W09
    .byte N08, En2
    .byte N05, Dn4
    .byte W05
    .byte N08, En2
    .byte N09, Dn3
    .byte N04, Fs4
    .byte W05
    .byte N09, En3
    .byte N08, En2
    .byte N02, En2
    .byte W08
    .byte N08, En2
    .byte N05, Dn4
    .byte W05
    .byte N08, En3
    .byte N05, Dn4
    .byte W05
    .byte N08, En3
    .byte N05, En2
    .byte W05
    .byte N08, En2
    .byte W09
    .byte N08, En2
    .byte N05, Dn4
    .byte W05
    .byte N08, En2
    .byte N09, Dn3
    .byte N04, Fs4
    .byte W05
    .byte N09, En3
    .byte N08, En2
    .byte N02, En2
    .byte W08
    .byte N08, En2
    .byte N05, Dn4
    .byte W05
    .byte N08, En3
    .byte N05, Dn4
    .byte W05
    .byte N08, En3
    .byte N16, En2
    .byte W09
    .byte N08, En2
    .byte N05, Dn4
    .byte W05
    .byte N08, En2
    .byte N09, Dn3
    .byte N04, Fs4
    .byte W05
    .byte N09, En3
    .byte N08, En2
    .byte N02, En2
    .byte W08
    .byte N08, En2
    .byte N05, Dn4
    .byte W05
    .byte N08, En3
    .byte N05, Dn4
    .byte W05
    .byte N08, En3
    .byte N05, En2
    .byte W05
    .byte N08, En2
    .byte W09
    .byte N08, En2
    .byte N05, Dn4
    .byte W05
    .byte N08, En2
    .byte N09, Dn3
    .byte N04, Fs4
    .byte W05
    .byte N09, En3
    .byte N08, En2
    .byte N02, En2
    .byte W08
    .byte N08, En2
    .byte N05, Dn4
    .byte W05
    .byte N08, En3
    .byte N05, Dn4
    .byte W05
    .byte N08, Dn3
    .byte N16, Cn2
    .byte W09
    .byte N08, Cn2
    .byte N05, Dn4
    .byte W05
    .byte N08, Cn2
    .byte N09, Bn2
    .byte N04, Fs4
    .byte W05
    .byte N09, Cn3
    .byte N08, Cn2
    .byte N02, Cn2
    .byte W08
    .byte N08, Cn2
    .byte N05, Dn4
    .byte W05
    .byte N08, Cn3
    .byte N05, Dn4
    .byte W05
    .byte N08, Cn3
    .byte N05, Fn2
    .byte W05
    .byte N08, Fn2
    .byte W09
    .byte N08, Fn2
    .byte N05, Cn4
    .byte W05
    .byte N08, Fn2
    .byte N09, En3
    .byte N04, Cn4
    .byte W05
    .byte N09, Fn3
    .byte N08, Fn2
    .byte N02, Fn2
    .byte W08
    .byte N08, Fn2
    .byte N05, Cn4
    .byte W05
    .byte N08, Fn3
    .byte N05, Cn4
    .byte W05
    .byte N08, Fn3
    .byte N16, Fs2
    .byte W09
    .byte N08, Fs2
    .byte N05, Dn4
    .byte W05
    .byte N08, Fs2
    .byte N09, En3
    .byte N04, Fs4
    .byte W05
    .byte N09, Fs3
    .byte N08, Fs2
    .byte N02, Fs2
    .byte W08
    .byte N08, Fs2
    .byte N05, Dn4
    .byte W05
    .byte N08, Fs3
    .byte N05, Dn4
    .byte W05
    .byte N08, As2
    .byte N05, Bn2
    .byte W05
    .byte N08, Bn2
    .byte W09
    .byte N08, Bn2
    .byte N05, Dn4
    .byte W05
    .byte N08, Bn2
    .byte N09, An3
    .byte N04, Dn4
    .byte W05
    .byte N09, Bn3
    .byte N08, Bn2
    .byte N02, Bn2
    .byte W08
    .byte N08, Bn2
    .byte W09
    .byte N03, En2
    .byte N14, Fn2
    .byte N05, Fs2
    .byte W04
    .byte N16, En2
    .byte W09
    .byte N08, En2
    .byte N05, Dn4
    .byte W05
    .byte N08, En2
    .byte N09, Dn3
    .byte N04, Fs4
    .byte W05
    .byte N09, En3
    .byte N08, En2
    .byte N02, En2
    .byte W08
    .byte N08, En2
    .byte N05, Dn4
    .byte W05
    .byte N08, En3
    .byte N05, Dn4
    .byte W05
    .byte N08, En3
    .byte N05, En2
    .byte W05
    .byte N08, En2
    .byte W09
    .byte N08, En2
    .byte N05, Dn4
    .byte W05
    .byte N08, En2
    .byte N09, Dn3
    .byte N04, Fs4
    .byte W05
    .byte N09, En3
    .byte N08, En2
    .byte N02, En2
    .byte W08
    .byte N08, En2
    .byte N05, Dn4
    .byte W05
    .byte N08, En3
    .byte N05, Dn4
    .byte W05
    .byte N08, En3
    .byte N16, En2
    .byte W09
    .byte N08, En2
    .byte N05, Dn4
    .byte W05
    .byte N08, En2
    .byte N09, Dn3
    .byte N04, Fs4
    .byte W05
    .byte N09, En3
    .byte N08, En2
    .byte N02, En2
    .byte W08
    .byte N08, En2
    .byte N05, Dn4
    .byte W05
    .byte N08, En3
    .byte N05, Dn4
    .byte W05
    .byte N08, En3
    .byte N05, En2
    .byte W05
    .byte N08, En2
    .byte W09
    .byte N08, En2
    .byte N05, Dn4
    .byte W05
    .byte N08, En2
    .byte N09, Dn3
    .byte N04, Fs4
    .byte W05
    .byte N09, En3
    .byte N08, En2
    .byte N02, En2
    .byte W08
    .byte N08, En2
    .byte N05, Dn4
    .byte W05
    .byte N08, En3
    .byte N05, Dn4
    .byte W05
    .byte N08, Dn3
    .byte N16, Cn2
    .byte W09
    .byte N08, Cn2
    .byte N05, Dn4
    .byte W05
    .byte N08, Cn2
    .byte N09, Bn2
    .byte N04, Fs4
    .byte W05
    .byte N09, Cn3
    .byte N08, Cn2
    .byte N02, Cn2
    .byte W08
    .byte N08, Cn2
    .byte N05, Dn4
    .byte W05
    .byte N08, Cn3
    .byte N05, Dn4
    .byte W05
    .byte N08, Cn3
    .byte N16, Dn2
    .byte W09
    .byte N08, Dn2
    .byte N05, Dn4
    .byte W05
    .byte N08, Dn2
    .byte N09, An2
    .byte N04, Fs4
    .byte W05
    .byte N09, Bn2
    .byte N08, Bn2
    .byte N02, Bn2
    .byte W08
    .byte N08, Bn2
    .byte N05, Dn4
    .byte W05
    .byte N08, Bn3
    .byte N05, Dn4
    .byte W05
    .byte N08, Bn3
    .byte N16, En2
    .byte W09
    .byte N08, En2
    .byte N05, Dn4
    .byte W05
    .byte N08, En2
    .byte N09, Dn3
    .byte N04, Fs4
    .byte W05
    .byte N09, En3
    .byte N08, En2
    .byte N02, En2
    .byte W08
    .byte N08, En2
    .byte N05, Dn4
    .byte W05
    .byte N08, En3
    .byte N05, Dn4
    .byte W05
    .byte N08, En3
    .byte N05, En2
    .byte W05
    .byte N08, En2
    .byte W09
    .byte N08, En2
    .byte N05, Dn4
    .byte W05
    .byte N08, En2
    .byte N09, Dn3
    .byte N04, Fs4
    .byte W05
    .byte N09, En3
    .byte N08, En2
    .byte N02, En2
    .byte W08
    .byte N08, En2
    .byte N05, Dn4
    .byte W05
    .byte N08, En3
    .byte N05, Dn4
    .byte W05
    .byte N08, En3
    .byte N16, Cn2
    .byte W09
    .byte N05, Cn2
    .byte W04
    .byte N09, Cn3
    .byte N05, Cn2
    .byte W12
    .byte N05, Cn2
    .byte W12
    .byte N05, Cn3
    .byte W04
    .byte N09, Cn2
    .byte N05, Cn2
    .byte W04
    .byte N16, Dn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte W09
    .byte N05, Cn2
    .byte W04
    .byte N09, Cn3
    .byte N05, Cn2
    .byte W12
    .byte N05, Cn2
    .byte W12
    .byte N05, Cn3
    .byte W04
    .byte N09, Cn2
    .byte N05, Cn2
    .byte W04
    .byte N32, Dn2
    .byte N16, Cn2
    .byte W09
    .byte N05, Cn2
    .byte W04
    .byte N09, Cn3
    .byte N05, Cn2
    .byte W12
    .byte N05, Cn2
    .byte W12
    .byte N05, Cn3
    .byte W04
    .byte N09, Cn2
    .byte N05, Cn2
    .byte W04
    .byte N16, Dn2
    .byte N16, Dn2
    .byte N16, Cn2
    .byte W09
    .byte N05, Cn2
    .byte W04
    .byte N09, Cn3
    .byte N05, Cn2
    .byte W12
    .byte N05, Cn2
    .byte W12
    .byte N05, Cn3
    .byte W04
    .byte N09, Cn2
    .byte N05, Cn2
    .byte W04
    .byte N32, Dn2
    .byte N16, Ds2
    .byte W09
    .byte N05, Ds2
    .byte W04
    .byte N09, Ds3
    .byte N05, Ds2
    .byte W12
    .byte N05, Ds2
    .byte W12
    .byte N05, Ds3
    .byte W04
    .byte N09, Ds2
    .byte N05, Ds2
    .byte W04
    .byte N16, Fn2
    .byte N16, Fn2
    .byte N16, Ds2
    .byte W09
    .byte N05, Ds2
    .byte W04
    .byte N09, Ds3
    .byte N05, Ds2
    .byte W12
    .byte N05, Ds2
    .byte W12
    .byte N05, Ds3
    .byte W04
    .byte N09, Ds2
    .byte N05, Ds2
    .byte W04
    .byte N32, Fn2
    .byte N16, Ds2
    .byte W09
    .byte N05, Ds2
    .byte W04
    .byte N09, Ds3
    .byte N05, Ds2
    .byte W12
    .byte N05, Ds2
    .byte W12
    .byte N05, Ds3
    .byte W04
    .byte N09, Ds2
    .byte N05, Ds2
    .byte W04
    .byte N16, Fn2
    .byte N16, Fn2
    .byte N16, Ds2
    .byte W09
    .byte N05, Ds2
    .byte W04
    .byte N09, Ds3
    .byte N05, Ds2
    .byte W12
    .byte N05, Ds2
    .byte W04
    .byte N16, Ds2
    .byte W09
    .byte N24, Fn2
    .byte N24, Fs2
    .byte TIE, Fs2
    .byte W01
    .byte VOL, 32
    .byte N08, En4
    .byte VOL, 16
    .byte N09, En3
    .byte N08, Fn3
    .byte N09, Fs3
    .byte N08, Fs2
    .byte N09, Bn2
    .byte VOL, 32
    .byte N08, Dn4
    .byte VOL, 32
    .byte N09, An3
    .byte N08, As3
    .byte N09, Bn3
    .byte VOL, 32
    .byte N08, Dn5
    .byte VOL, 16
    .byte N09, En2
    .byte W08
    .byte W16
    .byte N05, Dn4
    .byte W05
    .byte W16
    .byte N04, Fs4
    .byte W05
    .byte W16
    .byte W16
    .byte N05, Dn4
    .byte W05
    .byte W08
    .byte N05, Dn4
    .byte W05
    .byte W08
    .byte GOTO
    .word mus_tcg_fort2_3_mainloop1

mus_tcg_fort2_4:
	.byte KEYSH, mus_tcg_fort2_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
mus_tcg_fort2_4_mainloop1:
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Gn2
    .byte N04, Dn2
    .byte N05, Dn2
    .byte N09, Dn2
    .byte N08, Dn2
    .byte N09, Cn2
    .byte N08, Dn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N04, Dn2
    .byte N05, Dn2
    .byte N09, Dn2
    .byte N08, Dn2
    .byte N09, Dn2
    .byte N08, Dn2
    .byte N09, Dn2
    .byte N08, Dn2
    .byte N09, Dn2
    .byte N08, Dn2
    .byte N09, Dn2
    .byte N08, Dn2
    .byte N09, Dn2
    .byte N08, Dn2
    .byte N09, Dn2
    .byte N08, Dn2
    .byte N09, Dn2
    .byte N08, Dn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N04, Dn2
    .byte N05, Dn2
    .byte N09, Dn2
    .byte N08, Dn2
    .byte N09, Cn2
    .byte N08, Dn2
    .byte N09, Dn2
    .byte N16, Gn2
    .byte N08, Dn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N04, Dn2
    .byte N05, Dn2
    .byte N09, Dn2
    .byte N08, Dn2
    .byte N09, Dn2
    .byte N08, Dn2
    .byte N09, Dn2
    .byte N08, Dn2
    .byte N09, Dn2
    .byte N08, Dn2
    .byte N09, Dn2
    .byte N08, Dn2
    .byte N09, Dn2
    .byte N08, Dn2
    .byte N09, Dn2
    .byte N08, Dn2
    .byte N09, Dn2
    .byte N08, Dn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N16, Dn2
    .byte N16, Dn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N16, Dn2
    .byte N05, Fn2
    .byte N05, Fn2
    .byte N04, Fn2
    .byte N05, Fn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N16, Dn2
    .byte N16, Dn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N04, Fn2
    .byte N05, Dn2
    .byte N09, Dn2
    .byte N08, Dn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N16, Dn2
    .byte N16, Dn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N16, Dn2
    .byte N05, Fn2
    .byte N05, Fn2
    .byte N04, Fn2
    .byte N05, Fn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N16, Dn2
    .byte N16, Dn2
    .byte N09, Cn2
    .byte N08, Fn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Gn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N16, Gn2
    .byte N09, Dn2
    .byte N16, Gn2
    .byte N08, Dn2
    .byte N16, Gn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Cn2
    .byte N09, Dn2
    .byte N08, Dn2
    .byte N09, Fn2
    .byte N08, Dn2
    .byte N09, Gn2
    .byte N05, Dn2
    .byte N04, Dn2
    .byte N09, Dn2
    .byte N04, Dn2
    .byte W05
    .byte GOTO
    .word mus_tcg_fort2_4_mainloop1

@******************************************************@
	.align 2

mus_tcg_fort2:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_fort2_pri	@ Priority
	.byte mus_tcg_fort2_rev	@ Reverb

	.word mus_tcg_fort2_grp

	.word mus_tcg_fort2_1
	.word mus_tcg_fort2_2
	.word mus_tcg_fort2_3
	.word mus_tcg_fort2_4

	.end
