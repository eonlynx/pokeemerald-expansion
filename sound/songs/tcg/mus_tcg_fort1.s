	.include "MPlayDef.s"

	.equ mus_tcg_fort1_grp, voicegroup_tcg_gbc
	.equ mus_tcg_fort1_pri, 0
	.equ mus_tcg_fort1_rev, reverb_set+50
	.equ mus_tcg_fort1_mvl, 80
	.equ mus_tcg_fort1_key, 0
	.equ mus_tcg_fort1_tbs, 1

	.section .rodata
	.global mus_tcg_fort1
	.align 2

mus_tcg_fort1_1:
	.byte KEYSH, mus_tcg_fort1_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
    .byte VOL, 72
    .byte W10
    .byte N07, An3
    .byte N17, An3
    .byte W10
    .byte N07, Cs4
    .byte N11, Cs4
    .byte W09
    .byte W08
mus_tcg_fort1_1_mainloop1:
    .byte W17
    .byte W16
    .byte N07, Ds4
    .byte N11, Ds4
    .byte W16
    .byte W17
    .byte W16
    .byte N07, Ds4
    .byte N11, Ds4
    .byte W16
    .byte W17
    .byte W16
    .byte N07, Cs4
    .byte N11, Cs4
    .byte W16
    .byte W17
    .byte W16
    .byte N07, Cs4
    .byte N11, Cs4
    .byte W16
    .byte W17
    .byte W16
    .byte N07, Ds4
    .byte N11, Ds4
    .byte W16
    .byte W17
    .byte W16
    .byte N07, Ds4
    .byte N11, Ds4
    .byte W16
    .byte W17
    .byte W16
    .byte N07, Cs4
    .byte N11, Cs4
    .byte W16
    .byte VOL, 64
    .byte N04, Ds4
    .byte N30, En4
    .byte N32, Ds4
    .byte TIE, Ds4
    .byte W01
    .byte N32, Bn3
    .byte TIE, Bn3
    .byte W01
    .byte N07, Ds4
    .byte N11, Ds4
    .byte W16
    .byte W17
    .byte W16
    .byte N07, Ds4
    .byte N11, Ds4
    .byte W16
    .byte W17
    .byte W16
    .byte N07, Cs4
    .byte N11, Cs4
    .byte W16
    .byte W17
    .byte W16
    .byte N07, Cs4
    .byte N11, Cs4
    .byte W16
    .byte W17
    .byte W16
    .byte N07, Ds4
    .byte N11, Ds4
    .byte W16
    .byte W17
    .byte W16
    .byte N07, Ds4
    .byte N11, Ds4
    .byte W16
    .byte W17
    .byte W16
    .byte N07, Cs4
    .byte N11, Cs4
    .byte W09
    .byte N04, Dn5
    .byte N05, Ds5
    .byte N17, En5
    .byte N16, Bn4
    .byte N17, Cs5
    .byte N16, Ds5
    .byte N17, En5
    .byte N16, Dn5
    .byte N07, En4
    .byte N11, En4
    .byte N09, Gn5
    .byte N24, Gn5
    .byte TIE, Gn5
    .byte W01
    .byte N09, En5
    .byte N08, En5
    .byte N07, En4
    .byte N11, En4
    .byte N48, Fs5
    .byte TIE, Fs5
    .byte W01
    .byte N07, En4
    .byte N11, En4
    .byte N48, Dn5
    .byte TIE, Dn5
    .byte W01
    .byte N07, En4
    .byte N11, En4
    .byte N09, Dn5
    .byte N08, Dn5
    .byte N17, En5
    .byte N16, Dn5
    .byte N07, En4
    .byte N11, En4
    .byte N09, Bn4
    .byte N24, Bn4
    .byte TIE, Bn4
    .byte W01
    .byte N09, Gn4
    .byte N08, Gn4
    .byte N07, En4
    .byte N11, En4
    .byte N48, Cn5
    .byte TIE, Cn5
    .byte W01
    .byte N07, En4
    .byte N11, En4
    .byte W16
    .byte N32, Cn5
    .byte TIE, Cn5
    .byte W01
    .byte N32, Dn5
    .byte TIE, Dn5
    .byte W01
    .byte N17, En5
    .byte N16, Dn5
    .byte N07, En4
    .byte N11, En4
    .byte N09, Gn5
    .byte N24, Gn5
    .byte TIE, Gn5
    .byte W01
    .byte N09, En5
    .byte N08, En5
    .byte N07, En4
    .byte N11, En4
    .byte N48, Fs5
    .byte TIE, Fs5
    .byte W01
    .byte N07, En4
    .byte N11, En4
    .byte N48, Dn5
    .byte TIE, Dn5
    .byte W01
    .byte N07, En4
    .byte N11, En4
    .byte N09, Dn5
    .byte N08, Dn5
    .byte N17, En5
    .byte N16, Dn5
    .byte N17, Cn5
    .byte N09, Bn4
    .byte N24, Bn4
    .byte TIE, Bn4
    .byte W01
    .byte N07, Dn4
    .byte N10, Dn4
    .byte N32, Cn5
    .byte TIE, Cn5
    .byte W01
    .byte N17, Cn5
    .byte N09, Gn4
    .byte N08, Gn4
    .byte N32, An4
    .byte TIE, An4
    .byte W01
    .byte N17, An4
    .byte N09, Bn4
    .byte N08, Bn4
    .byte N32, Cn5
    .byte TIE, Cn5
    .byte W01
    .byte N05, Dn4
    .byte N05, En4
    .byte N05, Fn4
    .byte N05, Gn4
    .byte N05, An4
    .byte N05, Bn4
    .byte N05, Cn5
    .byte N04, Dn5
    .byte N07, An4
    .byte N17, An4
    .byte W10
    .byte N07, An4
    .byte N17, An4
    .byte W10
    .byte N17, Ds5
    .byte N09, En5
    .byte N08, En5
    .byte N07, En4
    .byte N11, En4
    .byte N09, Gs5
    .byte N24, Gs5
    .byte TIE, Gs5
    .byte W01
    .byte N09, Bn4
    .byte N08, Bn4
    .byte N07, En4
    .byte N11, En4
    .byte N09, Ds5
    .byte N24, Ds5
    .byte TIE, Ds5
    .byte W01
    .byte N09, Cs5
    .byte N08, Cs5
    .byte N07, En4
    .byte N11, En4
    .byte W09
    .byte W08
    .byte N17, Cs5
    .byte N16, Bn4
    .byte N07, En4
    .byte N11, En4
    .byte N09, Ds5
    .byte N08, Ds5
    .byte N17, Ds5
    .byte N09, En5
    .byte N08, En5
    .byte N07, En4
    .byte N11, En4
    .byte N09, Gs5
    .byte N24, Gs5
    .byte TIE, Gs5
    .byte W01
    .byte N09, Bn4
    .byte N08, Bn4
    .byte N07, En4
    .byte N11, En4
    .byte N48, Cs5
    .byte TIE, Cs5
    .byte W01
    .byte N07, En4
    .byte N11, En4
    .byte N24, An4
    .byte TIE, An4
    .byte W01
    .byte N09, An4
    .byte N16, An4
    .byte N07, En4
    .byte N11, En4
    .byte N09, Ds5
    .byte N08, Ds5
    .byte N17, Ds5
    .byte N09, En5
    .byte N08, En5
    .byte N07, En4
    .byte N11, En4
    .byte N09, Gs5
    .byte N24, Gs5
    .byte TIE, Gs5
    .byte W01
    .byte N09, Bn4
    .byte N08, Bn4
    .byte N07, En4
    .byte N11, En4
    .byte N09, Ds5
    .byte N24, Ds5
    .byte TIE, Ds5
    .byte W01
    .byte N09, Cs5
    .byte N08, Cs5
    .byte N07, En4
    .byte N11, En4
    .byte W09
    .byte W08
    .byte N17, Cs5
    .byte N16, Bn4
    .byte N07, En4
    .byte N11, En4
    .byte N09, Ds5
    .byte N08, Ds5
    .byte N17, Ds5
    .byte N09, En5
    .byte N08, En5
    .byte N07, En4
    .byte N11, En4
    .byte N09, Gs5
    .byte N24, Gs5
    .byte TIE, Gs5
    .byte W01
    .byte N09, Bn4
    .byte N08, Bn4
    .byte N07, En4
    .byte N11, En4
    .byte N48, Cs5
    .byte TIE, Cs5
    .byte W01
    .byte N07, En4
    .byte N11, En4
    .byte N24, An4
    .byte TIE, An4
    .byte W01
    .byte N09, An4
    .byte N16, An4
    .byte N07, En4
    .byte N11, En4
    .byte N16, An4
    .byte N17, Dn5
    .byte N09, En5
    .byte N08, En5
    .byte N07, En4
    .byte N11, En4
    .byte N09, Gn5
    .byte N24, Gn5
    .byte TIE, Gn5
    .byte W01
    .byte N09, En5
    .byte N08, En5
    .byte N07, En4
    .byte N11, En4
    .byte N48, Fs5
    .byte TIE, Fs5
    .byte W01
    .byte N07, En4
    .byte N11, En4
    .byte N48, Dn5
    .byte TIE, Dn5
    .byte W01
    .byte N07, En4
    .byte N11, En4
    .byte N09, Dn5
    .byte N08, Dn5
    .byte N17, En5
    .byte N09, Dn5
    .byte N08, Dn5
    .byte N07, En4
    .byte N11, En4
    .byte N09, Bn4
    .byte N24, Bn4
    .byte TIE, Bn4
    .byte W01
    .byte N09, Gn4
    .byte N08, Gn4
    .byte N07, En4
    .byte N11, En4
    .byte N48, Cn5
    .byte TIE, Cn5
    .byte W01
    .byte N17, Cn5
    .byte N09, Gn4
    .byte N08, Gn4
    .byte N32, An4
    .byte TIE, An4
    .byte W01
    .byte N17, An4
    .byte N09, Bn4
    .byte N08, Bn4
    .byte N32, Cn5
    .byte TIE, Cn5
    .byte W01
    .byte N05, Dn4
    .byte N05, En4
    .byte N05, Fn4
    .byte N05, Gn4
    .byte N05, An4
    .byte N05, Bn4
    .byte N05, Cn5
    .byte N04, Dn5
    .byte N07, An4
    .byte N17, An4
    .byte W10
    .byte N07, An4
    .byte N17, An4
    .byte W10
    .byte GOTO
    .word mus_tcg_fort1_1_mainloop1

mus_tcg_fort1_2:
	.byte KEYSH, mus_tcg_fort1_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
    .byte N04, As3
    .byte N04, Bn3
    .byte N04, Cn4
    .byte N07, Cs4
    .byte N20, Cs4
    .byte W08
    .byte N07, En4
    .byte N17, En4
    .byte W03
    .byte N04, Ds5
    .byte N05, En5
mus_tcg_fort1_2_mainloop1:
    .byte N17, Ds5
    .byte N16, Cs5
    .byte N17, Ds5
    .byte N09, Gs5
    .byte N24, Gs5
    .byte TIE, Gs5
    .byte W01
    .byte N09, Bn4
    .byte N24, Bn4
    .byte TIE, Bn4
    .byte W01
    .byte N03, Dn5
    .byte N07, Ds5
    .byte N24, Ds5
    .byte TIE, Ds5
    .byte W01
    .byte N09, Cs5
    .byte N08, Cs5
    .byte N24, Cs5
    .byte TIE, Cs5
    .byte W02
    .byte N08, Cs5
    .byte N17, Cs5
    .byte N16, Ds5
    .byte N17, En5
    .byte N09, Fs5
    .byte N08, Fs5
    .byte N17, Ds5
    .byte N16, Cs5
    .byte N17, Ds5
    .byte N09, Gs5
    .byte N24, Gs5
    .byte TIE, Gs5
    .byte W01
    .byte N09, Bn4
    .byte N24, Bn4
    .byte TIE, Bn4
    .byte W01
    .byte N03, Cn5
    .byte N64, Cs5
    .byte N16, Cs5
    .byte N32, Cs5
    .byte TIE, Cs5
    .byte W01
    .byte N03, En5
    .byte N24, Fs5
    .byte N08, Fs5
    .byte N17, Ds5
    .byte N16, Cs5
    .byte N17, Ds5
    .byte N09, Gs5
    .byte N24, Gs5
    .byte TIE, Gs5
    .byte W01
    .byte N09, Bn4
    .byte N24, Bn4
    .byte TIE, Bn4
    .byte W01
    .byte N03, Dn5
    .byte N07, Ds5
    .byte N24, Ds5
    .byte TIE, Ds5
    .byte W01
    .byte N09, Cs5
    .byte N08, Cs5
    .byte N24, Cs5
    .byte TIE, Cs5
    .byte W02
    .byte N08, Cs5
    .byte N17, Cs5
    .byte N16, Ds5
    .byte N17, En5
    .byte N09, Fs5
    .byte N08, Fs5
    .byte N17, Ds5
    .byte N16, Cs5
    .byte N17, Ds5
    .byte N09, Gs5
    .byte N24, Gs5
    .byte TIE, Gs5
    .byte W01
    .byte N09, Bn4
    .byte N24, Bn4
    .byte TIE, Bn4
    .byte W01
    .byte N03, Cn5
    .byte N64, Cs5
    .byte N16, Cs5
    .byte N17, Cs5
    .byte N16, Ds5
    .byte N17, En5
    .byte N16, Fs5
    .byte N17, Gn5
    .byte N16, Fs5
    .byte N17, Gn5
    .byte N09, Bn5
    .byte N24, Bn5
    .byte TIE, Bn5
    .byte W01
    .byte N09, Gn5
    .byte N24, Gn5
    .byte TIE, Gn5
    .byte W01
    .byte N04, Gs5
    .byte N44, An5
    .byte TIE, An5
    .byte W02
    .byte N17, An5
    .byte N48, Fs5
    .byte TIE, Fs5
    .byte W01
    .byte N17, Fs5
    .byte N09, Fs5
    .byte N08, Fs5
    .byte N17, Gn5
    .byte N16, Fs5
    .byte N17, En5
    .byte N09, Dn5
    .byte N24, Dn5
    .byte TIE, Dn5
    .byte W01
    .byte N09, Bn4
    .byte N24, Bn4
    .byte TIE, Bn4
    .byte W01
    .byte N04, Ds5
    .byte N60, En5
    .byte TIE, En5
    .byte W03
    .byte N16, En5
    .byte N03, Ds5
    .byte N30, En5
    .byte TIE, En5
    .byte W01
    .byte N32, Fs5
    .byte TIE, Fs5
    .byte W01
    .byte N17, Gn5
    .byte N16, Fs5
    .byte N17, Gn5
    .byte N09, Bn5
    .byte N24, Bn5
    .byte TIE, Bn5
    .byte W01
    .byte N09, Gn5
    .byte N24, Gn5
    .byte TIE, Gn5
    .byte W01
    .byte N04, Gs5
    .byte N44, An5
    .byte TIE, An5
    .byte W02
    .byte N17, An5
    .byte N48, Fs5
    .byte TIE, Fs5
    .byte W01
    .byte N17, Fs5
    .byte N09, Fs5
    .byte N08, Fs5
    .byte N17, Gn5
    .byte N16, Fs5
    .byte N17, En5
    .byte N09, Dn5
    .byte N24, Dn5
    .byte TIE, Dn5
    .byte W01
    .byte N09, Bn4
    .byte N08, Bn4
    .byte N03, Ds5
    .byte N96, En5
    .byte TIE, En5
    .byte W96
    .byte W02
    .byte N03, En5
    .byte N07, Ds5
    .byte N17, Ds5
    .byte W10
    .byte N07, Ds5
    .byte N17, Ds5
    .byte W10
    .byte N17, Fs5
    .byte N09, Gs5
    .byte N08, Gs5
    .byte N09, Bn5
    .byte N24, Bn5
    .byte TIE, Bn5
    .byte W01
    .byte N09, Ds5
    .byte N08, Ds5
    .byte N09, Fs5
    .byte N24, Fs5
    .byte TIE, Fs5
    .byte W01
    .byte N09, En5
    .byte N08, En5
    .byte N24, En5
    .byte TIE, En5
    .byte W02
    .byte N08, En5
    .byte N17, En5
    .byte N16, Ds5
    .byte N17, En5
    .byte N09, Fs5
    .byte N08, Fs5
    .byte N17, Fs5
    .byte N09, Gs5
    .byte N08, Gs5
    .byte N09, Bn5
    .byte N24, Bn5
    .byte TIE, Bn5
    .byte W01
    .byte N09, Ds5
    .byte N08, Ds5
    .byte N03, Ds5
    .byte N44, En5
    .byte TIE, En5
    .byte W03
    .byte N32, En5
    .byte TIE, En5
    .byte W01
    .byte N16, Ds5
    .byte N17, En5
    .byte N09, Fs5
    .byte N08, Fs5
    .byte N17, Fs5
    .byte N09, Gs5
    .byte N08, Gs5
    .byte N09, Bn5
    .byte N24, Bn5
    .byte TIE, Bn5
    .byte W01
    .byte N09, Ds5
    .byte N08, Ds5
    .byte N09, Fs5
    .byte N24, Fs5
    .byte TIE, Fs5
    .byte W01
    .byte N09, En5
    .byte N08, En5
    .byte N24, En5
    .byte TIE, En5
    .byte W02
    .byte N08, En5
    .byte N17, En5
    .byte N16, Ds5
    .byte N17, En5
    .byte N09, Fs5
    .byte N08, Fs5
    .byte N17, Fs5
    .byte N09, Gs5
    .byte N08, Gs5
    .byte N09, Bn5
    .byte N24, Bn5
    .byte TIE, Bn5
    .byte W01
    .byte N09, Ds5
    .byte N08, Ds5
    .byte N03, Ds5
    .byte N44, En5
    .byte TIE, En5
    .byte W03
    .byte N32, En5
    .byte TIE, En5
    .byte W01
    .byte N16, Ds5
    .byte N17, En5
    .byte N09, Fs5
    .byte N08, Fs5
    .byte N17, Fs5
    .byte N09, Gn5
    .byte N08, Gn5
    .byte N09, Bn5
    .byte N24, Bn5
    .byte TIE, Bn5
    .byte W01
    .byte N09, Gn5
    .byte N08, Gn5
    .byte N03, Gn5
    .byte N44, An5
    .byte TIE, An5
    .byte W03
    .byte N48, Fs5
    .byte TIE, Fs5
    .byte W01
    .byte N09, Fs5
    .byte N08, Fs5
    .byte N17, Gn5
    .byte N09, Fs5
    .byte N08, Fs5
    .byte N09, En5
    .byte N09, En5
    .byte N09, Dn5
    .byte N24, Dn5
    .byte TIE, Dn5
    .byte W01
    .byte N09, Bn4
    .byte N24, Bn4
    .byte TIE, Bn4
    .byte W01
    .byte N03, Ds5
    .byte N96, En5
    .byte TIE, En5
    .byte W96
    .byte W04
    .byte N16, En5
    .byte N07, Ds5
    .byte N17, Ds5
    .byte W10
    .byte N07, Ds5
    .byte N17, Ds5
    .byte W10
    .byte GOTO
    .word mus_tcg_fort1_2_mainloop1

mus_tcg_fort1_3:
	.byte KEYSH, mus_tcg_fort1_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte VOICE, 12
    .byte VOL, 16
    .byte W10
    .byte N24, Fs2
    .byte W10
    .byte N24, Bn2
    .byte W10
mus_tcg_fort1_3_mainloop1:
    .byte N32, En2
    .byte TIE, En2
    .byte W01
    .byte N17, Gs3
    .byte N16, Bn2
    .byte N17, En3
    .byte N16, En2
    .byte N17, Gs3
    .byte N16, En2
    .byte N17, An2
    .byte N16, An2
    .byte N17, Gs3
    .byte N16, An3
    .byte W17
    .byte N16, En3
    .byte N17, Gs3
    .byte N16, An2
    .byte N32, En2
    .byte TIE, En2
    .byte W01
    .byte N17, Gs3
    .byte N16, Bn2
    .byte N17, En3
    .byte N16, En2
    .byte N17, Gs3
    .byte N16, En2
    .byte N17, An2
    .byte N16, An2
    .byte N17, Gs3
    .byte N16, An3
    .byte N32, An2
    .byte TIE, An2
    .byte W01
    .byte N32, Bn2
    .byte TIE, Bn2
    .byte W01
    .byte N32, En2
    .byte TIE, En2
    .byte W01
    .byte N17, Gs3
    .byte N16, Bn2
    .byte N17, En3
    .byte N16, En2
    .byte N17, Gs3
    .byte N16, En2
    .byte N17, An2
    .byte N16, An2
    .byte N17, Gs3
    .byte N16, An3
    .byte W17
    .byte N16, En3
    .byte N17, Gs3
    .byte N16, An2
    .byte N32, En2
    .byte TIE, En2
    .byte W01
    .byte N17, Gs3
    .byte N16, Bn2
    .byte N17, En3
    .byte N16, En2
    .byte N17, Gs3
    .byte N16, En2
    .byte N17, An2
    .byte N16, An2
    .byte N17, Gs3
    .byte N16, An3
    .byte N32, An2
    .byte TIE, An2
    .byte W01
    .byte N32, Bn2
    .byte TIE, Bn2
    .byte W01
    .byte N32, Cn3
    .byte TIE, Cn3
    .byte W01
    .byte N17, Bn3
    .byte N16, Gn2
    .byte N17, Cn3
    .byte N16, Gn2
    .byte N17, Bn3
    .byte N24, Bn2
    .byte TIE, Bn2
    .byte W01
    .byte W09
    .byte N16, Bn2
    .byte N17, An3
    .byte N16, Bn3
    .byte W17
    .byte N16, Fs3
    .byte N17, An3
    .byte N16, Bn2
    .byte N09, An2
    .byte W09
    .byte N16, An2
    .byte N17, Gn3
    .byte N16, An2
    .byte N09, Bn2
    .byte W09
    .byte N16, Bn2
    .byte N17, An3
    .byte N05, Bn2
    .byte N28, Cn3
    .byte TIE, Cn3
    .byte W01
    .byte N16, Cn3
    .byte N17, Bn3
    .byte N16, Gn2
    .byte N32, Cn3
    .byte TIE, Cn3
    .byte W01
    .byte N32, Bn2
    .byte TIE, Bn2
    .byte W01
    .byte N32, An2
    .byte TIE, An2
    .byte W01
    .byte N17, Cn4
    .byte N16, En2
    .byte N17, An2
    .byte N16, En2
    .byte N17, Cn4
    .byte N24, Bn2
    .byte TIE, Bn2
    .byte W01
    .byte W09
    .byte N16, Bn2
    .byte N17, An3
    .byte N16, Bn3
    .byte W17
    .byte N16, Fs3
    .byte N17, An3
    .byte N16, Bn2
    .byte N09, Cn3
    .byte W09
    .byte N09, Gn3
    .byte W08
    .byte N17, Gn4
    .byte N09, Bn2
    .byte W08
    .byte N09, Fs3
    .byte W09
    .byte N09, Fs3
    .byte W08
    .byte N09, Fn2
    .byte W09
    .byte N09, Fn2
    .byte W08
    .byte N17, Cn3
    .byte N09, Fn2
    .byte W08
    .byte N09, Fn2
    .byte W09
    .byte N09, Fn2
    .byte W08
    .byte N17, Cn3
    .byte N09, Fn2
    .byte W08
    .byte N09, Fn2
    .byte W09
    .byte N09, Fn2
    .byte W08
    .byte N17, Cn3
    .byte N09, Fn3
    .byte W08
    .byte N11, Bn2
    .byte W17
    .byte W06
    .byte N11, Bn2
    .byte W17
    .byte W06
    .byte N09, En2
    .byte W09
    .byte N08, En2
    .byte W09
    .byte N17, Gs3
    .byte N09, En3
    .byte W08
    .byte N09, En2
    .byte W09
    .byte N08, En2
    .byte W09
    .byte N17, Gs3
    .byte N09, En3
    .byte W08
    .byte N09, An2
    .byte W09
    .byte N08, An2
    .byte W09
    .byte N17, Gs3
    .byte N09, En3
    .byte W08
    .byte N09, An2
    .byte W09
    .byte N08, An2
    .byte W09
    .byte N17, Gs3
    .byte N09, En3
    .byte W08
    .byte N09, En2
    .byte W09
    .byte N08, En2
    .byte W09
    .byte N17, Gs3
    .byte N09, En3
    .byte W08
    .byte N09, En2
    .byte W09
    .byte N08, En2
    .byte W09
    .byte N17, Gs3
    .byte N09, En3
    .byte W08
    .byte N09, An2
    .byte W09
    .byte N08, An2
    .byte W09
    .byte N17, Gs3
    .byte N09, En3
    .byte W08
    .byte N09, Bn2
    .byte W09
    .byte N08, Bn2
    .byte W09
    .byte N17, An3
    .byte N09, Fs3
    .byte W08
    .byte N09, En2
    .byte W09
    .byte N08, En2
    .byte W09
    .byte N17, Gs3
    .byte N09, En3
    .byte W08
    .byte N09, En2
    .byte W09
    .byte N08, En2
    .byte W09
    .byte N17, Gs3
    .byte N09, En3
    .byte W08
    .byte N09, An2
    .byte W09
    .byte N08, An2
    .byte W09
    .byte N17, Gs3
    .byte N09, En3
    .byte W08
    .byte N09, An2
    .byte W09
    .byte N08, An2
    .byte W09
    .byte N17, Gs3
    .byte N09, En3
    .byte W08
    .byte N09, En2
    .byte W09
    .byte N08, En2
    .byte W09
    .byte N17, Gs3
    .byte N09, En3
    .byte W08
    .byte N09, En2
    .byte W09
    .byte N08, En2
    .byte W09
    .byte N17, Gs3
    .byte N09, En3
    .byte W08
    .byte N09, An2
    .byte W09
    .byte N08, An2
    .byte W09
    .byte N17, Gs3
    .byte N09, En3
    .byte W08
    .byte N09, Bn2
    .byte W09
    .byte N08, Bn2
    .byte W09
    .byte N17, An3
    .byte N09, Fs3
    .byte W08
    .byte N09, Cn3
    .byte W09
    .byte N08, Cn3
    .byte W09
    .byte N17, Gn3
    .byte N09, Gn3
    .byte W08
    .byte N09, Cn3
    .byte W09
    .byte N08, Cn3
    .byte W09
    .byte N17, Gn3
    .byte N09, Gn3
    .byte W08
    .byte N09, Gn2
    .byte W09
    .byte N08, Gn2
    .byte W09
    .byte N17, Bn3
    .byte N09, Dn3
    .byte W08
    .byte N09, Gn2
    .byte W09
    .byte N08, Gn2
    .byte W09
    .byte N17, Bn3
    .byte N09, Dn3
    .byte W08
    .byte N09, An2
    .byte W09
    .byte N09, En3
    .byte W08
    .byte N17, Gn3
    .byte N32, Bn2
    .byte TIE, Bn2
    .byte W01
    .byte N16, An3
    .byte N09, Fs3
    .byte W09
    .byte N09, Bn2
    .byte W08
    .byte N09, Fn2
    .byte W09
    .byte N09, Fn2
    .byte W08
    .byte N09, Fn2
    .byte W09
    .byte N09, Fn2
    .byte W08
    .byte N09, Fn2
    .byte W09
    .byte N09, Fn2
    .byte W08
    .byte N09, Fn2
    .byte W09
    .byte N09, Fn2
    .byte W08
    .byte N09, Fn2
    .byte W09
    .byte N09, Fn2
    .byte W08
    .byte N09, Fn2
    .byte W09
    .byte N09, Fn2
    .byte W08
    .byte N24, Bn2
    .byte TIE, Bn2
    .byte W01
    .byte W09
    .byte N24, Bn2
    .byte TIE, Bn2
    .byte W01
    .byte W09
    .byte GOTO
    .word mus_tcg_fort1_3_mainloop1

mus_tcg_fort1_4:
	.byte KEYSH, mus_tcg_fort1_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
    .byte W02
    .byte W10
    .byte N17, Cn2
    .byte W16
    .byte N17, Cn2
    .byte W16
mus_tcg_fort1_4_mainloop1:
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, Cn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, Cn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, Cn2
    .byte N16, Gn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, Cn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, Cn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, Cn2
    .byte N16, Gn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, Cn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, Cn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, Cn2
    .byte N16, Gn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, Cn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, Cn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N17, Cn2
    .byte N16, Cn2
    .byte N17, Cn2
    .byte N16, Cn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, Cn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, Cn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, Cn2
    .byte N16, Gn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, Cn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, Cn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N17, Cn2
    .byte N16, Cn2
    .byte N17, Cn2
    .byte N16, Cn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, Cn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, Cn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, Cn2
    .byte N16, Gn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, Cn2
    .byte N16, Cn2
    .byte N17, Fn2
    .byte N16, Cn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, Cn2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, Cn2
    .byte N06, En2
    .byte N06, En2
    .byte N06, En2
    .byte N17, En2
    .byte N06, Fn2
    .byte N06, Fn2
    .byte N06, Fn2
    .byte N17, En2
    .byte W16
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, En2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, En2
    .byte N16, Fn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, En2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, En2
    .byte N16, Gn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, En2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, En2
    .byte N16, Fn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, En2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, En2
    .byte N16, Gn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, En2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, En2
    .byte N16, Fn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, En2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, En2
    .byte N16, Gn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, En2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, En2
    .byte N16, Fn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, En2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N17, Cn2
    .byte N09, Fn2
    .byte N08, En2
    .byte N09, En2
    .byte N09, En2
    .byte N16, En2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, En2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, En2
    .byte N16, Fn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, En2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N17, Cn2
    .byte N16, Fn2
    .byte N17, En2
    .byte N16, Fn2
    .byte N17, Cn2
    .byte N16, Gn2
    .byte N17, En2
    .byte N16, En2
    .byte N17, Cn2
    .byte N06, En2
    .byte N06, En2
    .byte N06, En2
    .byte N17, En2
    .byte N16, Fn2
    .byte N17, En2
    .byte N16, Fn2
    .byte N17, En2
    .byte N09, Fn2
    .byte N08, Fn2
    .byte N17, En2
    .byte N16, Fn2
    .byte N17, En2
    .byte N16, Fn2
    .byte N17, En2
    .byte N16, Fn2
    .byte N17, En2
    .byte N06, En2
    .byte N06, En2
    .byte N06, En2
    .byte N17, En2
    .byte N06, Fn2
    .byte N06, Fn2
    .byte N06, Fn2
    .byte N17, En2
    .byte W16
    .byte GOTO
    .word mus_tcg_fort1_4_mainloop1

@******************************************************@
	.align 2

mus_tcg_fort1:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_fort1_pri	@ Priority
	.byte mus_tcg_fort1_rev	@ Reverb

	.word mus_tcg_fort1_grp

	.word mus_tcg_fort1_1
	.word mus_tcg_fort1_2
	.word mus_tcg_fort1_3
	.word mus_tcg_fort1_4

	.end
