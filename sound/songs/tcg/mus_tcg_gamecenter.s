	.include "MPlayDef.s"

	.equ mus_tcg_gamecenter_grp, voicegroup_tcg_gbc
	.equ mus_tcg_gamecenter_pri, 0
	.equ mus_tcg_gamecenter_rev, reverb_set+50
	.equ mus_tcg_gamecenter_mvl, 80
	.equ mus_tcg_gamecenter_key, 0
	.equ mus_tcg_gamecenter_tbs, 1

	.section .rodata
	.global mus_tcg_gamecenter
	.align 2

mus_tcg_gamecenter_1:
	.byte KEYSH, mus_tcg_gamecenter_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 0
mus_tcg_gamecenter_1_mainloop1:
    .byte VOL, 96
    .byte VOICE, 2
    .byte W17
    .byte W12
    .byte W08
    .byte W08
    .byte W08
    .byte N15, Dn5
    .byte N16, Dn5
    .byte N07, Gn4
    .byte N15, Cn5
    .byte N14, Dn4
    .byte W17
    .byte W12
    .byte W08
    .byte W08
    .byte W08
    .byte N15, Dn5
    .byte N16, Dn5
    .byte N07, Gn4
    .byte N15, Cn5
    .byte N14, Dn4
    .byte W17
    .byte W12
    .byte W08
    .byte W08
    .byte W08
    .byte N15, Dn5
    .byte N16, Dn5
    .byte N07, Gn4
    .byte N15, Cn5
    .byte N14, Dn4
    .byte W17
    .byte W12
    .byte W17
    .byte W12
    .byte W17
    .byte W12
    .byte W17
    .byte W12
    .byte N07, An3
    .byte W09
    .byte N08, Cs4
    .byte N07, En4
    .byte N08, An3
    .byte N08, Fs4
    .byte N08, En4
    .byte N07, Cs4
    .byte N07, An3
    .byte W09
    .byte N08, Cs4
    .byte N07, En4
    .byte N08, An3
    .byte N08, Fs4
    .byte N08, En4
    .byte N07, Cs4
    .byte N07, An3
    .byte W09
    .byte N08, Cs4
    .byte N07, En4
    .byte N08, An3
    .byte N08, Fs4
    .byte N08, En4
    .byte N07, Cs4
    .byte N07, Bn3
    .byte W09
    .byte N08, Fs4
    .byte N07, Dn4
    .byte N08, Bn3
    .byte N08, Gs4
    .byte N08, Fs4
    .byte N07, Dn4
    .byte N07, En3
    .byte W09
    .byte N08, Gs3
    .byte N07, Bn3
    .byte N08, En3
    .byte N08, Cs4
    .byte N08, Bn3
    .byte N07, Gs3
    .byte N07, En3
    .byte W09
    .byte N08, Gs3
    .byte N07, Bn3
    .byte N08, En3
    .byte N08, Cs4
    .byte N08, Bn3
    .byte N07, Gs3
    .byte N07, En3
    .byte W09
    .byte N08, Gs3
    .byte N07, Bn3
    .byte N08, En3
    .byte N08, Cs4
    .byte N08, Bn3
    .byte N07, Gs3
    .byte N08, An3
    .byte N08, Fs4
    .byte N08, En4
    .byte N07, Cs4
    .byte N08, An4
    .byte N08, Fs4
    .byte N08, En4
    .byte N07, Cs4
    .byte N07, An3
    .byte W09
    .byte N08, Cs4
    .byte N07, En4
    .byte N08, An3
    .byte N08, Fs4
    .byte N08, En4
    .byte N07, Cs4
    .byte N07, An3
    .byte W09
    .byte N08, Cs4
    .byte N07, En4
    .byte N08, An3
    .byte N08, Fs4
    .byte N08, En4
    .byte N07, Cs4
    .byte N07, An3
    .byte W09
    .byte N08, Cs4
    .byte N07, En4
    .byte N08, An3
    .byte N08, Gn4
    .byte N08, En4
    .byte N07, Cs4
    .byte N07, An3
    .byte W09
    .byte N08, Dn4
    .byte N07, Fs4
    .byte N08, An3
    .byte N08, An4
    .byte N08, Fs4
    .byte N07, Dn4
    .byte N08, Dn4
    .byte N08, An3
    .byte N08, Dn4
    .byte N07, Fs4
    .byte N08, Ds4
    .byte N08, An3
    .byte N08, Ds4
    .byte N07, Fs4
    .byte N08, En4
    .byte N08, Cs4
    .byte N08, En4
    .byte N07, An4
    .byte N08, Fs4
    .byte N08, Cs4
    .byte N08, Fs4
    .byte N07, An4
    .byte N08, Ds4
    .byte N08, An3
    .byte N08, Ds4
    .byte N07, Fs4
    .byte N08, Dn4
    .byte N08, Bn3
    .byte N08, Dn4
    .byte N07, Gs4
    .byte N08, An4
    .byte N08, En4
    .byte N08, Cs4
    .byte N07, En4
    .byte N07, An3
    .byte W09
    .byte N08, En5
    .byte W07
    .byte W15
    .byte N08, En3
    .byte W07
    .byte W15
    .byte N08, En3
    .byte W07
    .byte W15
    .byte N08, En3
    .byte W07
    .byte W15
    .byte N08, En3
    .byte W07
    .byte W15
    .byte N08, En3
    .byte W07
    .byte W15
    .byte N08, En3
    .byte W07
    .byte W15
    .byte N08, En3
    .byte W07
    .byte W15
    .byte N08, En3
    .byte W07
    .byte W15
    .byte N08, En3
    .byte W07
    .byte W15
    .byte N08, En3
    .byte W07
    .byte W15
    .byte N08, En3
    .byte W07
    .byte W15
    .byte N08, En3
    .byte W07
    .byte W15
    .byte N08, En3
    .byte W07
    .byte W15
    .byte N08, En3
    .byte W07
    .byte N08, En3
    .byte N23, En3
    .byte N08, Fs3
    .byte N08, Fs3
    .byte N08, Gs3
    .byte N07, Gs3
    .byte N07, An3
    .byte W09
    .byte N08, Cs4
    .byte N07, En4
    .byte N08, An3
    .byte N08, Fs4
    .byte N08, En4
    .byte N07, Cs4
    .byte N07, An3
    .byte W09
    .byte N08, Cs4
    .byte N07, En4
    .byte N08, An3
    .byte N08, Fs4
    .byte N08, En4
    .byte N07, Cs4
    .byte N07, An3
    .byte W09
    .byte N08, Cs4
    .byte N07, En4
    .byte N08, An3
    .byte N08, Fs4
    .byte N08, En4
    .byte N07, Cs4
    .byte N07, Bn3
    .byte W09
    .byte N08, Fs4
    .byte N07, Dn4
    .byte N08, Bn3
    .byte N08, Gs4
    .byte N08, Fs4
    .byte N07, Dn4
    .byte N07, En3
    .byte W09
    .byte N08, Gs3
    .byte N07, Bn3
    .byte N08, En3
    .byte N08, Cs4
    .byte N08, Bn3
    .byte N07, Gs3
    .byte N07, En3
    .byte W09
    .byte N08, Gs3
    .byte N07, Bn3
    .byte N08, En3
    .byte N08, Cs4
    .byte N08, Bn3
    .byte N07, Gs3
    .byte N07, En3
    .byte W09
    .byte N08, Gs3
    .byte N07, Bn3
    .byte N08, En3
    .byte N08, Cs4
    .byte N08, Bn3
    .byte N07, Gs3
    .byte N08, An3
    .byte N08, Fs4
    .byte N08, En4
    .byte N07, Cs4
    .byte N08, An4
    .byte N08, Fs4
    .byte N08, En4
    .byte N07, Cs4
    .byte N07, An3
    .byte W09
    .byte N08, Cs4
    .byte N07, En4
    .byte N08, An3
    .byte N08, Fs4
    .byte N08, En4
    .byte N07, Cs4
    .byte N07, An3
    .byte W09
    .byte N08, Cs4
    .byte N07, En4
    .byte N08, An3
    .byte N08, Fs4
    .byte N08, En4
    .byte N07, Cs4
    .byte N07, An3
    .byte W09
    .byte N08, Cs4
    .byte N07, En4
    .byte N08, An3
    .byte N08, Gn4
    .byte N08, En4
    .byte N07, Cs4
    .byte N07, An3
    .byte W09
    .byte N08, Dn4
    .byte N07, Fs4
    .byte N08, An3
    .byte N08, An4
    .byte N08, Fs4
    .byte N07, Dn4
    .byte N08, Dn4
    .byte N08, An3
    .byte N08, Dn4
    .byte N07, Fs4
    .byte N08, Ds4
    .byte N08, An3
    .byte N08, Ds4
    .byte N07, Fs4
    .byte N08, En4
    .byte N08, Cs4
    .byte N08, En4
    .byte N07, An4
    .byte N08, Fs4
    .byte N08, Cs4
    .byte N08, Fs4
    .byte N07, An4
    .byte N08, Ds4
    .byte N08, An3
    .byte N08, Ds4
    .byte N07, Fs4
    .byte N08, Dn4
    .byte N08, Bn3
    .byte N08, Dn4
    .byte N07, Gs4
    .byte N08, An4
    .byte N08, En4
    .byte N08, Cs4
    .byte N07, En4
    .byte N08, An3
    .byte N04, Cs5
    .byte N05, En5
    .byte N08, En5
    .byte W07
    .byte N07, An3
    .byte W09
    .byte N08, Cs4
    .byte N07, Fs4
    .byte N08, An3
    .byte N08, An4
    .byte N08, Fs4
    .byte N07, Cs4
    .byte N07, Gs3
    .byte W09
    .byte N08, Bn3
    .byte N07, En4
    .byte N08, Gs3
    .byte N08, Gs4
    .byte N08, En4
    .byte N07, Bn3
    .byte N07, An3
    .byte W09
    .byte N08, Cs4
    .byte N07, En4
    .byte N08, An3
    .byte N08, Fs4
    .byte N08, En4
    .byte N07, Cs4
    .byte N07, An3
    .byte W09
    .byte N08, Cs4
    .byte N07, En4
    .byte N08, An3
    .byte N08, Fs4
    .byte N08, En4
    .byte N07, Cs4
    .byte N07, An3
    .byte W09
    .byte N08, Ds4
    .byte N07, Fs4
    .byte N08, An3
    .byte N08, An4
    .byte N08, Fs4
    .byte N07, Ds4
    .byte N07, Gs3
    .byte W09
    .byte N08, Bn3
    .byte N07, En4
    .byte N08, Gs3
    .byte N08, Gs4
    .byte N08, En4
    .byte N07, Bn3
    .byte N07, An3
    .byte W09
    .byte N08, Cs4
    .byte N07, En4
    .byte N08, An3
    .byte N08, Fs4
    .byte N08, En4
    .byte N07, Cs4
    .byte N08, An3
    .byte N08, An4
    .byte N08, Fs4
    .byte N07, En4
    .byte N08, Cs4
    .byte N08, An3
    .byte N08, Gn3
    .byte N07, An3
    .byte N07, As3
    .byte W09
    .byte N08, Cs4
    .byte N07, En4
    .byte N08, As3
    .byte N08, Fs4
    .byte N08, En4
    .byte N07, Cs4
    .byte N08, As3
    .byte N08, Gn4
    .byte N08, Fs4
    .byte N07, Cs4
    .byte N08, As3
    .byte N08, Cs4
    .byte N08, Fs4
    .byte N07, Cs4
    .byte N07, Bn3
    .byte W09
    .byte N08, Dn4
    .byte N07, Fs4
    .byte N08, Bn3
    .byte N08, Fs4
    .byte N08, Dn4
    .byte N07, Bn3
    .byte N07, Dn4
    .byte W09
    .byte N08, Fn4
    .byte N07, An4
    .byte N08, Dn4
    .byte N08, Bn4
    .byte N08, An4
    .byte N07, Fn4
    .byte N07, En3
    .byte W09
    .byte N08, En3
    .byte N07, Cn4
    .byte N08, En3
    .byte N08, En4
    .byte N08, An4
    .byte W07
    .byte N07, En3
    .byte W09
    .byte N08, En3
    .byte N07, Gn3
    .byte N08, En3
    .byte N08, Bn3
    .byte N08, En4
    .byte W07
    .byte N07, An3
    .byte W09
    .byte N08, En4
    .byte W07
    .byte W08
    .byte W08
    .byte W08
    .byte W07
    .byte N07, En4
    .byte W09
    .byte W04
    .byte N08, Cs4
    .byte N04, An4
    .byte N08, En5
    .byte W08
    .byte W08
    .byte W07
    .byte GOTO
    .word mus_tcg_gamecenter_1_mainloop1

mus_tcg_gamecenter_2:
	.byte KEYSH, mus_tcg_gamecenter_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 4
mus_tcg_gamecenter_2_mainloop1:
    .byte N02, An2
    .byte N02, Gs2
    .byte N02, Gn2
    .byte N02, Fs2
    .byte N02, Fn2
    .byte N02, En2
    .byte N02, Ds2
    .byte N02, Dn2
    .byte N02, Ds2
    .byte N02, Dn2
    .byte N02, Cs2
    .byte N02, Cn2
    .byte W13
    .byte W04
    .byte N02, An2
    .byte N02, Gs2
    .byte N02, Gn2
    .byte N02, Fs2
    .byte N02, Fn2
    .byte N02, En2
    .byte N02, Ds2
    .byte N02, Dn2
    .byte N02, Ds2
    .byte N02, Dn2
    .byte N02, Cs2
    .byte N02, Cn2
    .byte W13
    .byte W04
    .byte N02, An2
    .byte N02, Gs2
    .byte N02, Gn2
    .byte N02, Fs2
    .byte N02, Fn2
    .byte N02, En2
    .byte N02, Ds2
    .byte N02, Dn2
    .byte N02, Ds2
    .byte N02, Dn2
    .byte N02, Cs2
    .byte N02, Cn2
    .byte W13
    .byte W04
    .byte N02, An2
    .byte N02, Gs2
    .byte N02, Gn2
    .byte N02, Fs2
    .byte N02, Fn2
    .byte N02, En2
    .byte N02, Ds2
    .byte N02, Dn2
    .byte N02, Ds2
    .byte N02, Dn2
    .byte N02, Cs2
    .byte N02, Cn2
    .byte W13
    .byte W04
    .byte N02, An2
    .byte N02, Gs2
    .byte N02, Gn2
    .byte N02, Fs2
    .byte N02, Fn2
    .byte N02, En2
    .byte N02, Ds2
    .byte N02, Dn2
    .byte N02, Ds2
    .byte N02, Dn2
    .byte N02, Cs2
    .byte N02, Cn2
    .byte W13
    .byte W04
    .byte N02, An2
    .byte N02, Gs2
    .byte N02, Gn2
    .byte N02, Fs2
    .byte N02, Fn2
    .byte N02, En2
    .byte N02, Ds2
    .byte N02, Dn2
    .byte N02, Ds2
    .byte N02, Dn2
    .byte N02, Cs2
    .byte N02, Cn2
    .byte W13
    .byte W04
    .byte N02, An2
    .byte N02, Gs2
    .byte N02, Gn2
    .byte N02, Fs2
    .byte N02, Fn2
    .byte N02, En2
    .byte N02, Ds2
    .byte N02, Dn2
    .byte N02, Ds2
    .byte N02, Dn2
    .byte N02, Cs2
    .byte N02, Cn2
    .byte W13
    .byte W04
    .byte N02, An2
    .byte N02, Gs2
    .byte N02, Gn2
    .byte N02, Fs2
    .byte N02, Fn2
    .byte N02, En2
    .byte N02, Ds2
    .byte N02, Dn2
    .byte N02, Ds2
    .byte N02, Dn2
    .byte N02, Cs2
    .byte N02, Cn2
    .byte W13
    .byte W04
    .byte N02, An2
    .byte N02, Gs2
    .byte N02, Gn2
    .byte N02, Fs2
    .byte N02, Fn2
    .byte N02, En2
    .byte N02, Ds2
    .byte N02, Dn2
    .byte N02, Ds2
    .byte N02, Dn2
    .byte N02, Cs2
    .byte N02, Cn2
    .byte W13
    .byte W04
    .byte N02, An2
    .byte N02, Gs2
    .byte N02, Gn2
    .byte N02, Fs2
    .byte N02, Fn2
    .byte N02, En2
    .byte N02, Ds2
    .byte N02, Dn2
    .byte N02, Ds2
    .byte N02, Dn2
    .byte N02, Cs2
    .byte N02, Cn2
    .byte W13
    .byte W04
    .byte N02, An2
    .byte N02, Gs2
    .byte N02, Gn2
    .byte N02, Fs2
    .byte N02, Fn2
    .byte N02, En2
    .byte N02, Ds2
    .byte N02, Dn2
    .byte N02, Ds2
    .byte N02, Dn2
    .byte N02, Cs2
    .byte N02, Cn2
    .byte W13
    .byte W04
    .byte N02, An2
    .byte N02, Gs2
    .byte N02, Gn2
    .byte N02, Fs2
    .byte N02, Fn2
    .byte N02, En2
    .byte N02, Ds2
    .byte N02, Dn2
    .byte N02, Ds2
    .byte N02, Dn2
    .byte N02, Cs2
    .byte N02, Cn2
    .byte W13
    .byte W04
    .byte N02, An2
    .byte N02, Gs2
    .byte N02, Gn2
    .byte N02, Fs2
    .byte N02, Fn2
    .byte N02, En2
    .byte N02, Ds2
    .byte N02, Dn2
    .byte N02, Ds2
    .byte N02, Dn2
    .byte N02, Cs2
    .byte N02, Cn2
    .byte W13
    .byte W04
    .byte N02, An2
    .byte N02, Gs2
    .byte N02, Gn2
    .byte N02, Fs2
    .byte N02, Fn2
    .byte N02, En2
    .byte N02, Ds2
    .byte N02, Dn2
    .byte N02, Ds2
    .byte N02, Dn2
    .byte N02, Cs2
    .byte N02, Cn2
    .byte W13
    .byte W04
    .byte W17
    .byte W12
    .byte W08
    .byte N08, Cs5
    .byte N08, Dn5
    .byte N07, Ds5
    .byte N08, En5
    .byte N08, En5
    .byte N08, En5
    .byte N07, En5
    .byte N08, Fs5
    .byte N08, En5
    .byte N08, Ds5
    .byte N07, Fs5
    .byte N08, En5
    .byte N08, En5
    .byte N08, En5
    .byte N07, En5
    .byte N08, Fs5
    .byte N08, En5
    .byte N08, Ds5
    .byte N07, Fs5
    .byte N08, En5
    .byte N08, En5
    .byte N08, An5
    .byte N07, An5
    .byte N15, Gs5
    .byte N08, Gs5
    .byte N07, Fs5
    .byte N28, Dn5
    .byte TIE, Dn5
    .byte W01
    .byte N15, Dn5
    .byte N08, Bn4
    .byte N07, Cs5
    .byte N08, Dn5
    .byte N08, Dn5
    .byte N08, Dn5
    .byte N07, Dn5
    .byte N08, En5
    .byte N08, Dn5
    .byte N08, Cs5
    .byte N07, En5
    .byte N08, Dn5
    .byte N08, Dn5
    .byte N08, Dn5
    .byte N07, Dn5
    .byte N08, En5
    .byte N08, Dn5
    .byte N08, Cs5
    .byte N07, En5
    .byte N08, Dn5
    .byte N08, Dn5
    .byte N08, Gs5
    .byte N07, Gs5
    .byte N15, Fs5
    .byte N08, Fs5
    .byte N07, En5
    .byte N28, Cs5
    .byte TIE, Cs5
    .byte W01
    .byte N08, Cs5
    .byte N08, Cs5
    .byte N08, Dn5
    .byte N07, Ds5
    .byte N08, En5
    .byte N08, En5
    .byte N08, En5
    .byte N07, En5
    .byte N08, Fs5
    .byte N08, En5
    .byte N08, Ds5
    .byte N07, Fs5
    .byte N08, En5
    .byte N08, En5
    .byte N08, En5
    .byte N07, En5
    .byte N08, Fs5
    .byte N08, En5
    .byte N08, Ds5
    .byte N07, Fs5
    .byte N08, En5
    .byte N08, En5
    .byte N08, An5
    .byte N07, An5
    .byte N15, Bn5
    .byte N08, Bn5
    .byte N07, An5
    .byte N28, Fs5
    .byte TIE, Fs5
    .byte W01
    .byte N15, Fs5
    .byte N08, Fs5
    .byte N07, Gs5
    .byte N08, An5
    .byte N08, An5
    .byte N08, An5
    .byte N07, An5
    .byte N08, Gs5
    .byte N08, Gs5
    .byte N08, Fs5
    .byte N07, Fs5
    .byte N08, En5
    .byte N08, En5
    .byte N08, Cs5
    .byte N07, Cs5
    .byte N08, An4
    .byte N08, An4
    .byte N08, Dn5
    .byte N07, Dn5
    .byte N08, Cs5
    .byte N08, Cs5
    .byte N08, An4
    .byte N07, An4
    .byte N08, Bn4
    .byte N08, Bn4
    .byte N08, Gs4
    .byte N07, Gs4
    .byte N28, An4
    .byte TIE, An4
    .byte W01
    .byte N15, An4
    .byte N08, An5
    .byte W07
    .byte W15
    .byte N08, An3
    .byte N07, An3
    .byte W15
    .byte N08, An3
    .byte N07, An3
    .byte W15
    .byte N08, An3
    .byte N07, An3
    .byte W15
    .byte N08, An3
    .byte N07, An3
    .byte W15
    .byte N08, An3
    .byte N07, An3
    .byte W15
    .byte N08, An3
    .byte N07, An3
    .byte W15
    .byte N08, An3
    .byte N07, An3
    .byte W15
    .byte N08, An3
    .byte N07, An3
    .byte W15
    .byte N08, An3
    .byte N07, An3
    .byte W15
    .byte N08, An3
    .byte N07, An3
    .byte W15
    .byte N08, An3
    .byte N07, An3
    .byte W15
    .byte N08, An3
    .byte N07, An3
    .byte W15
    .byte N08, An3
    .byte N07, An3
    .byte W15
    .byte N08, An3
    .byte N07, An3
    .byte N08, An3
    .byte N08, An3
    .byte W14
    .byte W08
    .byte N08, Cs5
    .byte N08, Dn5
    .byte N07, Ds5
    .byte N08, En5
    .byte N08, En5
    .byte N08, En5
    .byte N07, En5
    .byte N08, Fs5
    .byte N08, En5
    .byte N08, Ds5
    .byte N07, Fs5
    .byte N08, En5
    .byte N08, En5
    .byte N08, En5
    .byte N07, En5
    .byte N08, Fs5
    .byte N08, En5
    .byte N08, Ds5
    .byte N07, Fs5
    .byte N08, En5
    .byte N08, En5
    .byte N08, An5
    .byte N07, An5
    .byte N15, Gs5
    .byte N08, Gs5
    .byte N07, Fs5
    .byte N28, Dn5
    .byte TIE, Dn5
    .byte W01
    .byte N15, Dn5
    .byte N08, Bn4
    .byte N07, Cs5
    .byte N08, Dn5
    .byte N08, Dn5
    .byte N08, Dn5
    .byte N07, Dn5
    .byte N08, En5
    .byte N08, Dn5
    .byte N08, Cs5
    .byte N07, En5
    .byte N08, Dn5
    .byte N08, Dn5
    .byte N08, Dn5
    .byte N07, Dn5
    .byte N08, En5
    .byte N08, Dn5
    .byte N08, Cs5
    .byte N07, En5
    .byte N08, Dn5
    .byte N08, Dn5
    .byte N08, Gs5
    .byte N07, Gs5
    .byte N15, Fs5
    .byte N08, Fs5
    .byte N07, En5
    .byte N28, Cs5
    .byte TIE, Cs5
    .byte W01
    .byte N08, Cs5
    .byte N08, Cs5
    .byte N08, Dn5
    .byte N07, Ds5
    .byte N08, En5
    .byte N08, En5
    .byte N08, En5
    .byte N07, En5
    .byte N08, Fs5
    .byte N08, En5
    .byte N08, Ds5
    .byte N07, Fs5
    .byte N08, En5
    .byte N08, En5
    .byte N08, En5
    .byte N07, En5
    .byte N08, Fs5
    .byte N08, En5
    .byte N08, Ds5
    .byte N07, Fs5
    .byte N08, En5
    .byte N08, En5
    .byte N08, An5
    .byte N07, An5
    .byte N15, Bn5
    .byte N08, Bn5
    .byte N07, An5
    .byte N28, Fs5
    .byte TIE, Fs5
    .byte W01
    .byte N15, Fs5
    .byte N08, Fs5
    .byte N07, Gs5
    .byte N08, An5
    .byte N08, An5
    .byte N08, An5
    .byte N07, An5
    .byte N08, Gs5
    .byte N08, Gs5
    .byte N08, Fs5
    .byte N07, Fs5
    .byte N08, En5
    .byte N08, En5
    .byte N08, Cs5
    .byte N07, Cs5
    .byte N08, An4
    .byte N08, An4
    .byte N08, Dn5
    .byte N07, Dn5
    .byte N08, Cs5
    .byte N08, Cs5
    .byte N08, An4
    .byte N07, An4
    .byte N08, Bn4
    .byte N08, Bn4
    .byte N08, Gs4
    .byte N07, Gs4
    .byte N28, An4
    .byte TIE, An4
    .byte W01
    .byte N15, An4
    .byte N08, An5
    .byte N07, Cn5
    .byte N08, Cs5
    .byte N08, Cs5
    .byte N08, Cs5
    .byte N07, Cs5
    .byte N08, An4
    .byte N08, An4
    .byte N08, Fs4
    .byte N07, Fs4
    .byte N08, Fn4
    .byte N08, Fn4
    .byte N08, Dn5
    .byte N07, Dn5
    .byte N15, Cs5
    .byte N08, Cs5
    .byte N07, Cn5
    .byte N08, Cs5
    .byte N08, Cs5
    .byte N08, An4
    .byte N07, An4
    .byte N08, Gs4
    .byte N08, Gs4
    .byte N08, An4
    .byte N07, An4
    .byte N28, En4
    .byte TIE, En4
    .byte W01
    .byte N08, En4
    .byte N08, An4
    .byte N08, Bn4
    .byte N07, Cn5
    .byte N08, Cs5
    .byte N08, Cs5
    .byte N08, Cs5
    .byte N07, Cs5
    .byte N08, An4
    .byte N08, An4
    .byte N08, Fs4
    .byte N07, Fs4
    .byte N08, Fn4
    .byte N08, Fn4
    .byte N08, Dn5
    .byte N07, Dn5
    .byte N15, Cs5
    .byte N08, Cs5
    .byte N07, Cn5
    .byte N80, Cs5
    .byte TIE, Cs5
    .byte W01
    .byte N14, Cs5
    .byte N08, Cs5
    .byte N08, Dn5
    .byte N07, Ds5
    .byte N08, En5
    .byte N08, En5
    .byte N08, En5
    .byte N07, En5
    .byte N08, Ds5
    .byte N08, Ds5
    .byte N08, En5
    .byte N07, En5
    .byte N08, En5
    .byte N08, En5
    .byte N08, Gn5
    .byte N07, Gn5
    .byte N15, Fs5
    .byte N08, Fs5
    .byte N05, En5
    .byte N03, En5
    .byte N08, En5
    .byte N08, En5
    .byte N08, Dn5
    .byte N07, Dn5
    .byte N08, Cs5
    .byte N08, Cs5
    .byte N08, Dn5
    .byte N07, Dn5
    .byte N28, Fn5
    .byte TIE, Fn5
    .byte W01
    .byte N08, En5
    .byte N08, En5
    .byte N08, Dn5
    .byte N07, Dn5
    .byte N08, Cs5
    .byte N08, Cs5
    .byte N08, An4
    .byte N07, An4
    .byte N15, En4
    .byte N08, En4
    .byte N07, Cs5
    .byte N08, Bn4
    .byte N08, Bn4
    .byte N08, Gs4
    .byte N07, Gs4
    .byte N08, En4
    .byte N08, En4
    .byte N08, Bn4
    .byte N07, Bn4
    .byte N13, An4
    .byte N03, An4
    .byte N08, An4
    .byte N07, Cn4
    .byte N08, Cs4
    .byte N08, En4
    .byte N08, Fs4
    .byte W07
    .byte N07, An4
    .byte W09
    .byte N08, An3
    .byte N07, En4
    .byte N08, An5
    .byte W08
    .byte W14
    .byte GOTO
    .word mus_tcg_gamecenter_2_mainloop1

mus_tcg_gamecenter_3:
	.byte KEYSH, mus_tcg_gamecenter_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 8
    .byte VOICE, 9
    .byte VOL, 16
mus_tcg_gamecenter_3_mainloop1:
    .byte N12, An2
    .byte W17
    .byte N12, En2
    .byte W17
    .byte N12, An2
    .byte W17
    .byte N12, En2
    .byte W17
    .byte N12, An2
    .byte W17
    .byte N12, En2
    .byte W17
    .byte N12, An2
    .byte W17
    .byte N12, En2
    .byte W17
    .byte N12, An2
    .byte W17
    .byte N12, En2
    .byte W17
    .byte N12, An2
    .byte W17
    .byte N12, En2
    .byte W17
    .byte N12, An2
    .byte W17
    .byte N12, En2
    .byte W17
    .byte N05, An2
    .byte W04
    .byte N22, En2
    .byte N08, Fs2
    .byte W08
    .byte N08, Gs2
    .byte W07
    .byte N12, An2
    .byte W04
    .byte N08, An3
    .byte W07
    .byte N12, En2
    .byte W04
    .byte N08, An3
    .byte W07
    .byte N12, An2
    .byte W04
    .byte N08, An3
    .byte W07
    .byte N12, En2
    .byte W04
    .byte N08, An3
    .byte W07
    .byte N12, An2
    .byte W04
    .byte N08, An3
    .byte W07
    .byte N12, En2
    .byte W04
    .byte N08, An3
    .byte W07
    .byte N12, Bn2
    .byte W04
    .byte N08, Bn3
    .byte W07
    .byte N12, Fs2
    .byte W04
    .byte N08, Bn3
    .byte W07
    .byte N12, En2
    .byte W04
    .byte N08, En3
    .byte W07
    .byte N12, Bn2
    .byte W04
    .byte N08, En3
    .byte W07
    .byte N12, En2
    .byte W04
    .byte N08, En3
    .byte W07
    .byte N12, Bn2
    .byte W04
    .byte N08, En3
    .byte W07
    .byte N12, En2
    .byte W04
    .byte N12, En2
    .byte W03
    .byte N12, Fs2
    .byte W04
    .byte N12, Gs2
    .byte W03
    .byte N12, An2
    .byte W04
    .byte N12, En2
    .byte W03
    .byte N12, Fs2
    .byte W04
    .byte N12, Gs2
    .byte W03
    .byte N12, An2
    .byte W04
    .byte N08, An3
    .byte W07
    .byte N12, En2
    .byte W04
    .byte N08, An3
    .byte W07
    .byte N12, An2
    .byte W04
    .byte N08, An3
    .byte W07
    .byte N12, En2
    .byte W04
    .byte N08, An3
    .byte W07
    .byte N12, An2
    .byte W04
    .byte N08, An3
    .byte W07
    .byte N12, Cs3
    .byte W04
    .byte N08, An3
    .byte W07
    .byte N12, Dn3
    .byte W04
    .byte N08, An3
    .byte W07
    .byte N12, An2
    .byte W04
    .byte N08, An3
    .byte W07
    .byte N12, Dn2
    .byte W04
    .byte N12, Dn2
    .byte W03
    .byte N12, Ds2
    .byte W04
    .byte N12, Ds2
    .byte W03
    .byte N12, En2
    .byte W04
    .byte N12, En2
    .byte W03
    .byte N12, Fs2
    .byte W04
    .byte N12, Fs2
    .byte W03
    .byte N12, Bn2
    .byte W04
    .byte N12, Bn2
    .byte W03
    .byte N12, En2
    .byte W04
    .byte N12, En2
    .byte W03
    .byte N12, An2
    .byte W04
    .byte N12, En2
    .byte W03
    .byte N12, An2
    .byte W04
    .byte N06, An3
    .byte W09
    .byte N12, An2
    .byte W17
    .byte N12, En2
    .byte W17
    .byte N12, An2
    .byte W17
    .byte N12, En2
    .byte W17
    .byte N12, An2
    .byte W17
    .byte N12, En2
    .byte W17
    .byte N15, An2
    .byte N14, En2
    .byte N15, Fs2
    .byte N14, Gs2
    .byte N12, An2
    .byte W17
    .byte N12, En2
    .byte W17
    .byte N12, An2
    .byte W17
    .byte N12, En2
    .byte W17
    .byte N12, An2
    .byte W17
    .byte N12, En2
    .byte W17
    .byte N05, An2
    .byte W04
    .byte N22, En2
    .byte N08, Fs2
    .byte W08
    .byte N08, Gs2
    .byte W07
    .byte N12, An2
    .byte W04
    .byte N08, An3
    .byte W07
    .byte N12, En2
    .byte W04
    .byte N08, An3
    .byte W07
    .byte N12, An2
    .byte W04
    .byte N08, An3
    .byte W07
    .byte N12, En2
    .byte W04
    .byte N08, An3
    .byte W07
    .byte N12, An2
    .byte W04
    .byte N08, An3
    .byte W07
    .byte N12, En2
    .byte W04
    .byte N08, An3
    .byte W07
    .byte N12, Bn2
    .byte W04
    .byte N08, Bn3
    .byte W07
    .byte N12, Fs2
    .byte W04
    .byte N08, Bn3
    .byte W07
    .byte N12, En2
    .byte W04
    .byte N08, En3
    .byte W07
    .byte N12, Bn2
    .byte W04
    .byte N08, En3
    .byte W07
    .byte N12, En2
    .byte W04
    .byte N08, En3
    .byte W07
    .byte N12, Bn2
    .byte W04
    .byte N08, En3
    .byte W07
    .byte N12, En2
    .byte W04
    .byte N12, En2
    .byte W03
    .byte N12, Fs2
    .byte W04
    .byte N12, Gs2
    .byte W03
    .byte N12, An2
    .byte W04
    .byte N12, En2
    .byte W03
    .byte N12, Fs2
    .byte W04
    .byte N12, Gs2
    .byte W03
    .byte N12, An2
    .byte W04
    .byte N08, An3
    .byte W07
    .byte N12, En2
    .byte W04
    .byte N08, An3
    .byte W07
    .byte N12, An2
    .byte W04
    .byte N08, An3
    .byte W07
    .byte N12, En2
    .byte W04
    .byte N08, An3
    .byte W07
    .byte N12, An2
    .byte W04
    .byte N08, An3
    .byte W07
    .byte N12, Cs3
    .byte W04
    .byte N08, An3
    .byte W07
    .byte N12, Dn3
    .byte W04
    .byte N08, An3
    .byte W07
    .byte N12, An2
    .byte W04
    .byte N08, An3
    .byte W07
    .byte N12, Dn2
    .byte W04
    .byte N12, Dn2
    .byte W03
    .byte N12, Ds2
    .byte W04
    .byte N12, Ds2
    .byte W03
    .byte N12, En2
    .byte W04
    .byte N12, En2
    .byte W03
    .byte N12, Fs2
    .byte W04
    .byte N12, Fs2
    .byte W03
    .byte N12, Bn2
    .byte W04
    .byte N12, Bn2
    .byte W03
    .byte N12, En2
    .byte W04
    .byte N12, En2
    .byte W03
    .byte N12, An2
    .byte W04
    .byte N12, En2
    .byte W03
    .byte N12, An2
    .byte W04
    .byte N08, An3
    .byte W07
    .byte N12, Dn3
    .byte W04
    .byte N12, An2
    .byte W03
    .byte N12, Fs2
    .byte W04
    .byte N12, Dn2
    .byte W03
    .byte N12, En2
    .byte W04
    .byte N12, En2
    .byte W03
    .byte N12, Fs2
    .byte W04
    .byte N12, Gs2
    .byte W03
    .byte N12, An2
    .byte W04
    .byte N12, Cs3
    .byte W03
    .byte N12, En3
    .byte W04
    .byte N12, Fs3
    .byte W03
    .byte N12, An3
    .byte W04
    .byte N12, Fs3
    .byte W03
    .byte N12, En3
    .byte W04
    .byte N12, Cs3
    .byte W03
    .byte N12, Bn2
    .byte W04
    .byte N12, Cs3
    .byte W03
    .byte N12, Dn3
    .byte W04
    .byte N12, Ds3
    .byte W03
    .byte N12, En3
    .byte W04
    .byte N12, En2
    .byte W03
    .byte N12, Fs2
    .byte W04
    .byte N12, Gs2
    .byte W03
    .byte N12, An2
    .byte W04
    .byte N12, Cs3
    .byte W03
    .byte N12, En3
    .byte W04
    .byte N12, Fs3
    .byte W03
    .byte N12, An3
    .byte W04
    .byte N12, An2
    .byte W03
    .byte N12, Gn2
    .byte W04
    .byte N12, Fn2
    .byte W03
    .byte N12, Fs2
    .byte W04
    .byte N12, As2
    .byte W03
    .byte N12, Cs3
    .byte W04
    .byte N12, En3
    .byte W03
    .byte N12, Fs3
    .byte W04
    .byte N12, Fs2
    .byte W03
    .byte N12, Gs2
    .byte W04
    .byte N12, As2
    .byte W03
    .byte N12, Bn2
    .byte W04
    .byte N12, Fs3
    .byte W03
    .byte N12, Bn3
    .byte W04
    .byte N12, Fs3
    .byte W03
    .byte N12, Bn2
    .byte W04
    .byte N12, An2
    .byte W03
    .byte N12, Gs2
    .byte W04
    .byte N12, Fs2
    .byte W03
    .byte N12, En2
    .byte W04
    .byte N12, En2
    .byte W17
    .byte W15
    .byte N12, En2
    .byte W03
    .byte N12, En2
    .byte W17
    .byte W14
    .byte N15, An2
    .byte W08
    .byte N07, Cn3
    .byte N08, Cs3
    .byte N08, En3
    .byte N08, Fs3
    .byte W07
    .byte N08, An3
    .byte W08
    .byte N08, En2
    .byte W07
    .byte N08, An2
    .byte W08
    .byte W08
    .byte W07
    .byte GOTO
    .word mus_tcg_gamecenter_3_mainloop1

mus_tcg_gamecenter_4:
	.byte KEYSH, mus_tcg_gamecenter_key+0
	.byte TEMPO, 150
	.byte VOL, 96
	.byte PAN, c_v+0
	.byte VOICE, 15
mus_tcg_gamecenter_4_mainloop1:
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N15, Dn2
    .byte W14
    .byte W15
    .byte W14
    .byte N15, Cn2
    .byte N14, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N15, Cn2
    .byte N14, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N15, Cn2
    .byte N14, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N15, Cn2
    .byte N14, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Dn2
    .byte N15, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N15, Cn2
    .byte N14, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N15, Cn2
    .byte N14, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N04, Dn2
    .byte N04, Dn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Dn2
    .byte N14, Bn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Cn2
    .byte N04, Dn2
    .byte N05, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N15, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N15, Cn2
    .byte N14, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N15, Cn2
    .byte N14, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N15, Cn2
    .byte N14, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N15, Cn2
    .byte N14, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Dn2
    .byte N15, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N15, Cn2
    .byte N14, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N15, Cn2
    .byte N14, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Dn2
    .byte N15, Cn2
    .byte N14, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N04, Dn2
    .byte N04, Dn2
    .byte N15, Dn2
    .byte N14, Dn2
    .byte N15, Dn2
    .byte N14, Fn2
    .byte N15, Cn2
    .byte N14, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N15, Cn2
    .byte N14, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N15, Cn2
    .byte N14, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N15, Cn2
    .byte N14, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N05, Dn2
    .byte N06, Dn2
    .byte N06, Dn2
    .byte N05, Dn2
    .byte N05, Dn2
    .byte N06, Dn2
    .byte N15, Cn2
    .byte N14, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N15, Cn2
    .byte N14, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N14, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N15, Dn2
    .byte N08, Dn2
    .byte N04, Dn2
    .byte N04, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N08, Gn2
    .byte N07, Cn2
    .byte N15, Dn2
    .byte N08, Dn2
    .byte N04, Dn2
    .byte N04, Dn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N14, Gn2
    .byte N15, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Cn2
    .byte N08, Dn2
    .byte N08, Dn2
    .byte N07, Dn2
    .byte N08, Dn2
    .byte N04, Dn2
    .byte N05, Dn2
    .byte N14, Dn2
    .byte N15, Dn2
    .byte N14, Fn2
    .byte GOTO
    .word mus_tcg_gamecenter_4_mainloop1

@******************************************************@
	.align 2

mus_tcg_gamecenter:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte mus_tcg_gamecenter_pri	@ Priority
	.byte mus_tcg_gamecenter_rev	@ Reverb

	.word mus_tcg_gamecenter_grp

	.word mus_tcg_gamecenter_1
	.word mus_tcg_gamecenter_2
	.word mus_tcg_gamecenter_3
	.word mus_tcg_gamecenter_4

	.end
