	.include "asm/macros/asm.inc"
	.include "asm/macros/gbs.inc"

	.section .rodata
	.align 2

mus_tcg_gamecenter_1:
	gbs_switch 0
	tempo 256
	note_type 4, 12, 0
	volume_envelope 12, 0
	duty_cycle 2
	octave 1
	stereo_panning TRUE, TRUE
mus_tcg_gamecenter_1_mainloop1:
	volume_envelope 12, 2
	stereo_panning FALSE, FALSE
	note_type 1, 12, 2
	octave 4
	rest 16
	rest 11
	rest 7
	rest 7
	rest 7
	note D_, 6
	note D_, 7
	note D_, 7
	note D_, 7
	octave 3
	note G_, 6
	octave 4
	note C_, 14
	octave 3
	note D_, 13
	octave 4
	rest 16
	rest 11
	rest 7
	rest 7
	rest 7
	note D_, 6
	note D_, 7
	note D_, 7
	note D_, 7
	octave 3
	note G_, 6
	octave 4
	note C_, 14
	octave 3
	note D_, 13
	octave 4
	rest 16
	rest 11
	rest 7
	rest 7
	rest 7
	note D_, 6
	note D_, 7
	note D_, 7
	note D_, 7
	octave 3
	note G_, 6
	octave 4
	note C_, 14
	octave 3
	note D_, 13
	rest 16
	rest 11
	rest 16
	rest 11
	rest 16
	rest 11
	rest 16
	rest 11
	duty_cycle 0
	octave 2
	note A_, 6
	rest 8
	octave 3
	note Cs, 7
	note E_, 6
	octave 2
	note A_, 7
	octave 3
	note Fs, 7
	note E_, 7
	note Cs, 6
	octave 2
	note A_, 6
	rest 8
	octave 3
	note Cs, 7
	note E_, 6
	octave 2
	note A_, 7
	octave 3
	note Fs, 7
	note E_, 7
	note Cs, 6
	octave 2
	note A_, 6
	rest 8
	octave 3
	note Cs, 7
	note E_, 6
	octave 2
	note A_, 7
	octave 3
	note Fs, 7
	note E_, 7
	note Cs, 6
	octave 2
	note B_, 6
	rest 8
	octave 3
	note Fs, 7
	note D_, 6
	octave 2
	note B_, 7
	octave 3
	note Gs, 7
	note Fs, 7
	note D_, 6
	octave 2
	note E_, 6
	rest 8
	note Gs, 7
	note B_, 6
	note E_, 7
	octave 3
	note Cs, 7
	octave 2
	note B_, 7
	note Gs, 6
	note E_, 6
	rest 8
	note Gs, 7
	note B_, 6
	note E_, 7
	octave 3
	note Cs, 7
	octave 2
	note B_, 7
	note Gs, 6
	note E_, 6
	rest 8
	note Gs, 7
	note B_, 6
	note E_, 7
	octave 3
	note Cs, 7
	octave 2
	note B_, 7
	note Gs, 6
	note A_, 7
	octave 3
	note Fs, 7
	note E_, 7
	note Cs, 6
	note A_, 7
	note Fs, 7
	note E_, 7
	note Cs, 6
	octave 2
	note A_, 6
	rest 8
	octave 3
	note Cs, 7
	note E_, 6
	octave 2
	note A_, 7
	octave 3
	note Fs, 7
	note E_, 7
	note Cs, 6
	octave 2
	note A_, 6
	rest 8
	octave 3
	note Cs, 7
	note E_, 6
	octave 2
	note A_, 7
	octave 3
	note Fs, 7
	note E_, 7
	note Cs, 6
	octave 2
	note A_, 6
	rest 8
	octave 3
	note Cs, 7
	note E_, 6
	octave 2
	note A_, 7
	octave 3
	note G_, 7
	note E_, 7
	note Cs, 6
	octave 2
	note A_, 6
	rest 8
	octave 3
	note D_, 7
	note Fs, 6
	octave 2
	note A_, 7
	octave 3
	note A_, 7
	note Fs, 7
	note D_, 6
	note D_, 7
	octave 2
	note A_, 7
	octave 3
	note D_, 7
	note Fs, 6
	note Ds, 7
	octave 2
	note A_, 7
	octave 3
	note Ds, 7
	note Fs, 6
	note E_, 7
	note Cs, 7
	note E_, 7
	note A_, 6
	note Fs, 7
	note Cs, 7
	note Fs, 7
	note A_, 6
	note Ds, 7
	octave 2
	note A_, 7
	octave 3
	note Ds, 7
	note Fs, 6
	note D_, 7
	octave 2
	note B_, 7
	octave 3
	note D_, 7
	note Gs, 6
	note A_, 7
	note E_, 7
	note Cs, 7
	note E_, 6
	octave 2
	note A_, 6
	rest 8
	octave 3
	octave 4
	note E_, 7
	rest 6
	rest 14
	octave 2
	note E_, 7
	rest 6
	rest 14
	note E_, 7
	rest 6
	rest 14
	note E_, 7
	rest 6
	rest 14
	note E_, 7
	rest 6
	rest 14
	note E_, 7
	rest 6
	rest 14
	note E_, 7
	rest 6
	rest 14
	note E_, 7
	rest 6
	rest 14
	note E_, 7
	rest 6
	rest 14
	note E_, 7
	rest 6
	rest 14
	note E_, 7
	rest 6
	rest 14
	note E_, 7
	rest 6
	rest 14
	note E_, 7
	rest 6
	rest 14
	note E_, 7
	rest 6
	rest 14
	note E_, 7
	rest 6
	note E_, 7
	note E_, 7
	note E_, 7
	note E_, 6
	note Fs, 7
	note Fs, 7
	note Gs, 7
	note Gs, 6
	note A_, 6
	rest 8
	octave 3
	note Cs, 7
	note E_, 6
	octave 2
	note A_, 7
	octave 3
	note Fs, 7
	note E_, 7
	note Cs, 6
	octave 2
	note A_, 6
	rest 8
	octave 3
	note Cs, 7
	note E_, 6
	octave 2
	note A_, 7
	octave 3
	note Fs, 7
	note E_, 7
	note Cs, 6
	octave 2
	note A_, 6
	rest 8
	octave 3
	note Cs, 7
	note E_, 6
	octave 2
	note A_, 7
	octave 3
	note Fs, 7
	note E_, 7
	note Cs, 6
	octave 2
	note B_, 6
	rest 8
	octave 3
	note Fs, 7
	note D_, 6
	octave 2
	note B_, 7
	octave 3
	note Gs, 7
	note Fs, 7
	note D_, 6
	octave 2
	note E_, 6
	rest 8
	note Gs, 7
	note B_, 6
	note E_, 7
	octave 3
	note Cs, 7
	octave 2
	note B_, 7
	note Gs, 6
	note E_, 6
	rest 8
	note Gs, 7
	note B_, 6
	note E_, 7
	octave 3
	note Cs, 7
	octave 2
	note B_, 7
	note Gs, 6
	note E_, 6
	rest 8
	note Gs, 7
	note B_, 6
	note E_, 7
	octave 3
	note Cs, 7
	octave 2
	note B_, 7
	note Gs, 6
	note A_, 7
	octave 3
	note Fs, 7
	note E_, 7
	note Cs, 6
	note A_, 7
	note Fs, 7
	note E_, 7
	note Cs, 6
	octave 2
	note A_, 6
	rest 8
	octave 3
	note Cs, 7
	note E_, 6
	octave 2
	note A_, 7
	octave 3
	note Fs, 7
	note E_, 7
	note Cs, 6
	octave 2
	note A_, 6
	rest 8
	octave 3
	note Cs, 7
	note E_, 6
	octave 2
	note A_, 7
	octave 3
	note Fs, 7
	note E_, 7
	note Cs, 6
	octave 2
	note A_, 6
	rest 8
	octave 3
	note Cs, 7
	note E_, 6
	octave 2
	note A_, 7
	octave 3
	note G_, 7
	note E_, 7
	note Cs, 6
	octave 2
	note A_, 6
	rest 8
	octave 3
	note D_, 7
	note Fs, 6
	octave 2
	note A_, 7
	octave 3
	note A_, 7
	note Fs, 7
	note D_, 6
	note D_, 7
	octave 2
	note A_, 7
	octave 3
	note D_, 7
	note Fs, 6
	note Ds, 7
	octave 2
	note A_, 7
	octave 3
	note Ds, 7
	note Fs, 6
	note E_, 7
	note Cs, 7
	note E_, 7
	note A_, 6
	note Fs, 7
	note Cs, 7
	note Fs, 7
	note A_, 6
	note Ds, 7
	octave 2
	note A_, 7
	octave 3
	note Ds, 7
	note Fs, 6
	note D_, 7
	octave 2
	note B_, 7
	octave 3
	note D_, 7
	note Gs, 6
	note A_, 7
	note E_, 7
	note Cs, 7
	note E_, 6
	octave 2
	note A_, 7
	octave 4
	note Cs, 3
	note E_, 4
	note E_, 7
	rest 6
	octave 3
	octave 2
	note A_, 6
	rest 8
	octave 3
	note Cs, 7
	note Fs, 6
	octave 2
	note A_, 7
	octave 3
	note A_, 7
	note Fs, 7
	note Cs, 6
	octave 2
	note Gs, 6
	rest 8
	note B_, 7
	octave 3
	note E_, 6
	octave 2
	note Gs, 7
	octave 3
	note Gs, 7
	note E_, 7
	octave 2
	note B_, 6
	note A_, 6
	rest 8
	octave 3
	note Cs, 7
	note E_, 6
	octave 2
	note A_, 7
	octave 3
	note Fs, 7
	note E_, 7
	note Cs, 6
	octave 2
	note A_, 6
	rest 8
	octave 3
	note Cs, 7
	note E_, 6
	octave 2
	note A_, 7
	octave 3
	note Fs, 7
	note E_, 7
	note Cs, 6
	octave 2
	note A_, 6
	rest 8
	octave 3
	note Ds, 7
	note Fs, 6
	octave 2
	note A_, 7
	octave 3
	note A_, 7
	note Fs, 7
	note Ds, 6
	octave 2
	note Gs, 6
	rest 8
	note B_, 7
	octave 3
	note E_, 6
	octave 2
	note Gs, 7
	octave 3
	note Gs, 7
	note E_, 7
	octave 2
	note B_, 6
	note A_, 6
	rest 8
	octave 3
	note Cs, 7
	note E_, 6
	octave 2
	note A_, 7
	octave 3
	note Fs, 7
	note E_, 7
	note Cs, 6
	octave 2
	note A_, 7
	octave 3
	note A_, 7
	note Fs, 7
	note E_, 6
	note Cs, 7
	octave 2
	note A_, 7
	note G_, 7
	note A_, 6
	note As, 6
	rest 8
	octave 3
	note Cs, 7
	note E_, 6
	octave 2
	note As, 7
	octave 3
	note Fs, 7
	note E_, 7
	note Cs, 6
	octave 2
	note As, 7
	octave 3
	note G_, 7
	note Fs, 7
	note Cs, 6
	octave 2
	note As, 7
	octave 3
	note Cs, 7
	note Fs, 7
	note Cs, 6
	octave 2
	note B_, 6
	rest 8
	octave 3
	note D_, 7
	note Fs, 6
	octave 2
	note B_, 7
	octave 3
	note Fs, 7
	note D_, 7
	octave 2
	note B_, 6
	octave 3
	note D_, 6
	rest 8
	note F_, 7
	note A_, 6
	note D_, 7
	note B_, 7
	note A_, 7
	note F_, 6
	octave 2
	note E_, 6
	rest 8
	note E_, 7
	octave 3
	note C_, 6
	octave 2
	note E_, 7
	octave 3
	note E_, 7
	note A_, 7
	rest 6
	octave 2
	note E_, 6
	rest 8
	note E_, 7
	note G_, 6
	note E_, 7
	note B_, 7
	octave 3
	note E_, 7
	rest 6
	octave 2
	note A_, 6
	rest 8
	octave 3
	note E_, 7
	rest 6
	rest 7
	rest 7
	rest 7
	rest 6
	note E_, 6
	rest 8
	rest 3
	note Cs, 7
	note A_, 3
	octave 4
	note E_, 7
	rest 7
	rest 7
	rest 6
	sound_jump mus_tcg_gamecenter_1_mainloop1

mus_tcg_gamecenter_2:
	gbs_switch 1
	note_type 4, 12, 0
	volume_envelope 12, 0
	duty_cycle 2
	octave 1
	stereo_panning TRUE, TRUE
mus_tcg_gamecenter_2_mainloop1:
	duty_cycle 0
	note_type 1, 12, 0
	note A_, 1
	note Gs, 1
	note G_, 1
	note Fs, 1
	note F_, 1
	note E_, 1
	note Ds, 1
	note D_, 1
	note Ds, 1
	note D_, 1
	note Cs, 1
	note C_, 1
	rest 12
	rest 3
	note A_, 1
	note Gs, 1
	note G_, 1
	note Fs, 1
	note F_, 1
	note E_, 1
	note Ds, 1
	note D_, 1
	note Ds, 1
	note D_, 1
	note Cs, 1
	note C_, 1
	rest 12
	rest 3
	note A_, 1
	note Gs, 1
	note G_, 1
	note Fs, 1
	note F_, 1
	note E_, 1
	note Ds, 1
	note D_, 1
	note Ds, 1
	note D_, 1
	note Cs, 1
	note C_, 1
	rest 12
	rest 3
	note A_, 1
	note Gs, 1
	note G_, 1
	note Fs, 1
	note F_, 1
	note E_, 1
	note Ds, 1
	note D_, 1
	note Ds, 1
	note D_, 1
	note Cs, 1
	note C_, 1
	rest 12
	rest 3
	note A_, 1
	note Gs, 1
	note G_, 1
	note Fs, 1
	note F_, 1
	note E_, 1
	note Ds, 1
	note D_, 1
	note Ds, 1
	note D_, 1
	note Cs, 1
	note C_, 1
	rest 12
	rest 3
	note A_, 1
	note Gs, 1
	note G_, 1
	note Fs, 1
	note F_, 1
	note E_, 1
	note Ds, 1
	note D_, 1
	note Ds, 1
	note D_, 1
	note Cs, 1
	note C_, 1
	rest 12
	rest 3
	note A_, 1
	note Gs, 1
	note G_, 1
	note Fs, 1
	note F_, 1
	note E_, 1
	note Ds, 1
	note D_, 1
	note Ds, 1
	note D_, 1
	note Cs, 1
	note C_, 1
	rest 12
	rest 3
	note A_, 1
	note Gs, 1
	note G_, 1
	note Fs, 1
	note F_, 1
	note E_, 1
	note Ds, 1
	note D_, 1
	note Ds, 1
	note D_, 1
	note Cs, 1
	note C_, 1
	rest 12
	rest 3
	note A_, 1
	note Gs, 1
	note G_, 1
	note Fs, 1
	note F_, 1
	note E_, 1
	note Ds, 1
	note D_, 1
	note Ds, 1
	note D_, 1
	note Cs, 1
	note C_, 1
	rest 12
	rest 3
	note A_, 1
	note Gs, 1
	note G_, 1
	note Fs, 1
	note F_, 1
	note E_, 1
	note Ds, 1
	note D_, 1
	note Ds, 1
	note D_, 1
	note Cs, 1
	note C_, 1
	rest 12
	rest 3
	note A_, 1
	note Gs, 1
	note G_, 1
	note Fs, 1
	note F_, 1
	note E_, 1
	note Ds, 1
	note D_, 1
	note Ds, 1
	note D_, 1
	note Cs, 1
	note C_, 1
	rest 12
	rest 3
	note A_, 1
	note Gs, 1
	note G_, 1
	note Fs, 1
	note F_, 1
	note E_, 1
	note Ds, 1
	note D_, 1
	note Ds, 1
	note D_, 1
	note Cs, 1
	note C_, 1
	rest 12
	rest 3
	note A_, 1
	note Gs, 1
	note G_, 1
	note Fs, 1
	note F_, 1
	note E_, 1
	note Ds, 1
	note D_, 1
	note Ds, 1
	note D_, 1
	note Cs, 1
	note C_, 1
	rest 12
	rest 3
	note A_, 1
	note Gs, 1
	note G_, 1
	note Fs, 1
	note F_, 1
	note E_, 1
	note Ds, 1
	note D_, 1
	note Ds, 1
	note D_, 1
	note Cs, 1
	note C_, 1
	rest 12
	rest 3
	rest 16
	rest 11
	octave 4
	rest 7
	note Cs, 7
	note D_, 7
	note Ds, 6
	note E_, 7
	note E_, 7
	note E_, 7
	note E_, 6
	note Fs, 7
	note E_, 7
	note Ds, 7
	note Fs, 6
	note E_, 7
	note E_, 7
	note E_, 7
	note E_, 6
	note Fs, 7
	note E_, 7
	note Ds, 7
	note Fs, 6
	note E_, 7
	note E_, 7
	note A_, 7
	note A_, 6
	note Gs, 14
	note Gs, 7
	note Fs, 6
	note D_, 14
	note D_, 13
	note D_, 14
	octave 3
	note B_, 7
	octave 4
	note Cs, 6
	note D_, 7
	note D_, 7
	note D_, 7
	note D_, 6
	note E_, 7
	note D_, 7
	note Cs, 7
	note E_, 6
	note D_, 7
	note D_, 7
	note D_, 7
	note D_, 6
	note E_, 7
	note D_, 7
	note Cs, 7
	note E_, 6
	note D_, 7
	note D_, 7
	note Gs, 7
	note Gs, 6
	note Fs, 14
	note Fs, 7
	note E_, 6
	note Cs, 14
	note Cs, 13
	note Cs, 7
	note Cs, 7
	note D_, 7
	note Ds, 6
	note E_, 7
	note E_, 7
	note E_, 7
	note E_, 6
	note Fs, 7
	note E_, 7
	note Ds, 7
	note Fs, 6
	note E_, 7
	note E_, 7
	note E_, 7
	note E_, 6
	note Fs, 7
	note E_, 7
	note Ds, 7
	note Fs, 6
	note E_, 7
	note E_, 7
	note A_, 7
	note A_, 6
	note B_, 14
	note B_, 7
	note A_, 6
	note Fs, 14
	note Fs, 13
	note Fs, 14
	note Fs, 7
	note Gs, 6
	note A_, 7
	note A_, 7
	note A_, 7
	note A_, 6
	note Gs, 7
	note Gs, 7
	note Fs, 7
	note Fs, 6
	note E_, 7
	note E_, 7
	note Cs, 7
	note Cs, 6
	octave 3
	note A_, 7
	note A_, 7
	octave 4
	note D_, 7
	note D_, 6
	note Cs, 7
	note Cs, 7
	octave 3
	note A_, 7
	note A_, 6
	note B_, 7
	note B_, 7
	note Gs, 7
	note Gs, 6
	note A_, 14
	note A_, 13
	note A_, 14
	octave 4
	note A_, 7
	rest 6
	rest 14
	octave 2
	note A_, 7
	note A_, 6
	rest 14
	note A_, 7
	note A_, 6
	rest 14
	note A_, 7
	note A_, 6
	rest 14
	note A_, 7
	note A_, 6
	rest 14
	note A_, 7
	note A_, 6
	rest 14
	note A_, 7
	note A_, 6
	rest 14
	note A_, 7
	note A_, 6
	rest 14
	note A_, 7
	note A_, 6
	rest 14
	note A_, 7
	note A_, 6
	rest 14
	note A_, 7
	note A_, 6
	rest 14
	note A_, 7
	note A_, 6
	rest 14
	note A_, 7
	note A_, 6
	rest 14
	note A_, 7
	note A_, 6
	rest 14
	note A_, 7
	note A_, 6
	note A_, 7
	note A_, 7
	rest 13
	octave 4
	rest 7
	note Cs, 7
	note D_, 7
	note Ds, 6
	note E_, 7
	note E_, 7
	note E_, 7
	note E_, 6
	note Fs, 7
	note E_, 7
	note Ds, 7
	note Fs, 6
	note E_, 7
	note E_, 7
	note E_, 7
	note E_, 6
	note Fs, 7
	note E_, 7
	note Ds, 7
	note Fs, 6
	note E_, 7
	note E_, 7
	note A_, 7
	note A_, 6
	note Gs, 14
	note Gs, 7
	note Fs, 6
	note D_, 14
	note D_, 13
	note D_, 14
	octave 3
	note B_, 7
	octave 4
	note Cs, 6
	note D_, 7
	note D_, 7
	note D_, 7
	note D_, 6
	note E_, 7
	note D_, 7
	note Cs, 7
	note E_, 6
	note D_, 7
	note D_, 7
	note D_, 7
	note D_, 6
	note E_, 7
	note D_, 7
	note Cs, 7
	note E_, 6
	note D_, 7
	note D_, 7
	note Gs, 7
	note Gs, 6
	note Fs, 14
	note Fs, 7
	note E_, 6
	note Cs, 14
	note Cs, 13
	note Cs, 7
	note Cs, 7
	note D_, 7
	note Ds, 6
	note E_, 7
	note E_, 7
	note E_, 7
	note E_, 6
	note Fs, 7
	note E_, 7
	note Ds, 7
	note Fs, 6
	note E_, 7
	note E_, 7
	note E_, 7
	note E_, 6
	note Fs, 7
	note E_, 7
	note Ds, 7
	note Fs, 6
	note E_, 7
	note E_, 7
	note A_, 7
	note A_, 6
	note B_, 14
	note B_, 7
	note A_, 6
	note Fs, 14
	note Fs, 13
	note Fs, 14
	note Fs, 7
	note Gs, 6
	note A_, 7
	note A_, 7
	note A_, 7
	note A_, 6
	note Gs, 7
	note Gs, 7
	note Fs, 7
	note Fs, 6
	note E_, 7
	note E_, 7
	note Cs, 7
	note Cs, 6
	octave 3
	note A_, 7
	note A_, 7
	octave 4
	note D_, 7
	note D_, 6
	note Cs, 7
	note Cs, 7
	octave 3
	note A_, 7
	note A_, 6
	note B_, 7
	note B_, 7
	note Gs, 7
	note Gs, 6
	note A_, 14
	note A_, 13
	note A_, 14
	octave 4
	note A_, 7
	note C_, 6
	note Cs, 7
	note Cs, 7
	note Cs, 7
	note Cs, 6
	octave 3
	note A_, 7
	note A_, 7
	note Fs, 7
	note Fs, 6
	note F_, 7
	note F_, 7
	octave 4
	note D_, 7
	note D_, 6
	note Cs, 14
	note Cs, 7
	note C_, 6
	note Cs, 7
	note Cs, 7
	octave 3
	note A_, 7
	note A_, 6
	note Gs, 7
	note Gs, 7
	note A_, 7
	note A_, 6
	note E_, 14
	note E_, 13
	note E_, 7
	note A_, 7
	note B_, 7
	octave 4
	note C_, 6
	note Cs, 7
	note Cs, 7
	note Cs, 7
	note Cs, 6
	octave 3
	note A_, 7
	note A_, 7
	note Fs, 7
	note Fs, 6
	note F_, 7
	note F_, 7
	octave 4
	note D_, 7
	note D_, 6
	note Cs, 14
	note Cs, 7
	note C_, 6
	note Cs, 14
	note Cs, 13
	note Cs, 14
	note Cs, 13
	note Cs, 14
	note Cs, 7
	note Cs, 13
	note Cs, 7
	note D_, 7
	note Ds, 6
	note E_, 7
	note E_, 7
	note E_, 7
	note E_, 6
	note Ds, 7
	note Ds, 7
	note E_, 7
	note E_, 6
	note E_, 7
	note E_, 7
	note G_, 7
	note G_, 6
	note Fs, 14
	note Fs, 7
	note E_, 4
	note E_, 2
	note E_, 7
	note E_, 7
	note D_, 7
	note D_, 6
	note Cs, 7
	note Cs, 7
	note D_, 7
	note D_, 6
	note F_, 14
	note F_, 13
	note E_, 7
	note E_, 7
	note D_, 7
	note D_, 6
	note Cs, 7
	note Cs, 7
	octave 3
	note A_, 7
	note A_, 6
	note E_, 14
	note E_, 7
	octave 4
	note Cs, 6
	octave 3
	note B_, 7
	note B_, 7
	note Gs, 7
	note Gs, 6
	note E_, 7
	note E_, 7
	note B_, 7
	note B_, 6
	note A_, 12
	note A_, 2
	note A_, 7
	note C_, 6
	note Cs, 7
	note E_, 7
	note Fs, 7
	rest 6
	note A_, 6
	rest 8
	octave 2
	note A_, 7
	octave 3
	note E_, 6
	octave 4
	note A_, 7
	rest 7
	rest 13
	sound_jump mus_tcg_gamecenter_2_mainloop1

mus_tcg_gamecenter_3:
	gbs_switch 2
	note_type 4, 12, 0
	volume_envelope 12, 0
	octave 2
	stereo_panning TRUE, TRUE
	volume_envelope 12, 1
	volume_envelope 2, 1
	note_type 1, 2, 1
	stereo_panning FALSE, FALSE
mus_tcg_gamecenter_3_mainloop1:
	note A_, 11
	rest 16
	note E_, 11
	rest 16
	note A_, 11
	rest 16
	note E_, 11
	rest 16
	note A_, 11
	rest 16
	note E_, 11
	rest 16
	note A_, 11
	rest 16
	note E_, 11
	rest 16
	note A_, 11
	rest 16
	note E_, 11
	rest 16
	note A_, 11
	rest 16
	note E_, 11
	rest 16
	note A_, 11
	rest 16
	note E_, 11
	rest 16
	note A_, 4
	rest 3
	note E_, 16
	note E_, 4
	note Fs, 7
	rest 7
	note Gs, 7
	rest 6
	note A_, 11
	rest 3
	octave 3
	note A_, 7
	rest 6
	octave 2
	note E_, 11
	rest 3
	octave 3
	note A_, 7
	rest 6
	octave 2
	note A_, 11
	rest 3
	octave 3
	note A_, 7
	rest 6
	octave 2
	note E_, 11
	rest 3
	octave 3
	note A_, 7
	rest 6
	octave 2
	note A_, 11
	rest 3
	octave 3
	note A_, 7
	rest 6
	octave 2
	note E_, 11
	rest 3
	octave 3
	note A_, 7
	rest 6
	octave 2
	note B_, 11
	rest 3
	octave 3
	note B_, 7
	rest 6
	octave 2
	note Fs, 11
	rest 3
	octave 3
	note B_, 7
	rest 6
	octave 2
	note E_, 11
	rest 3
	octave 3
	note E_, 7
	rest 6
	octave 2
	note B_, 11
	rest 3
	octave 3
	note E_, 7
	rest 6
	octave 2
	note E_, 11
	rest 3
	octave 3
	note E_, 7
	rest 6
	octave 2
	note B_, 11
	rest 3
	octave 3
	note E_, 7
	rest 6
	octave 2
	note E_, 11
	rest 3
	note E_, 11
	rest 2
	note Fs, 11
	rest 3
	note Gs, 11
	rest 2
	note A_, 11
	rest 3
	note E_, 11
	rest 2
	note Fs, 11
	rest 3
	note Gs, 11
	rest 2
	note A_, 11
	rest 3
	octave 3
	note A_, 7
	rest 6
	octave 2
	note E_, 11
	rest 3
	octave 3
	note A_, 7
	rest 6
	octave 2
	note A_, 11
	rest 3
	octave 3
	note A_, 7
	rest 6
	octave 2
	note E_, 11
	rest 3
	octave 3
	note A_, 7
	rest 6
	octave 2
	note A_, 11
	rest 3
	octave 3
	note A_, 7
	rest 6
	note Cs, 11
	rest 3
	note A_, 7
	rest 6
	note D_, 11
	rest 3
	note A_, 7
	rest 6
	octave 2
	note A_, 11
	rest 3
	octave 3
	note A_, 7
	rest 6
	octave 2
	note D_, 11
	rest 3
	note D_, 11
	rest 2
	note Ds, 11
	rest 3
	note Ds, 11
	rest 2
	note E_, 11
	rest 3
	note E_, 11
	rest 2
	note Fs, 11
	rest 3
	note Fs, 11
	rest 2
	note B_, 11
	rest 3
	note B_, 11
	rest 2
	note E_, 11
	rest 3
	note E_, 11
	rest 2
	note A_, 11
	rest 3
	note E_, 11
	rest 2
	note A_, 11
	rest 3
	octave 3
	note A_, 5
	rest 8
	octave 2
	note A_, 11
	rest 16
	note E_, 11
	rest 16
	note A_, 11
	rest 16
	note E_, 11
	rest 16
	note A_, 11
	rest 16
	note E_, 11
	rest 16
	note A_, 14
	note E_, 13
	note Fs, 14
	note Gs, 13
	note A_, 11
	rest 16
	note E_, 11
	rest 16
	note A_, 11
	rest 16
	note E_, 11
	rest 16
	note A_, 11
	rest 16
	note E_, 11
	rest 16
	note A_, 4
	rest 3
	note E_, 16
	note E_, 4
	note Fs, 7
	rest 7
	note Gs, 7
	rest 6
	note A_, 11
	rest 3
	octave 3
	note A_, 7
	rest 6
	octave 2
	note E_, 11
	rest 3
	octave 3
	note A_, 7
	rest 6
	octave 2
	note A_, 11
	rest 3
	octave 3
	note A_, 7
	rest 6
	octave 2
	note E_, 11
	rest 3
	octave 3
	note A_, 7
	rest 6
	octave 2
	note A_, 11
	rest 3
	octave 3
	note A_, 7
	rest 6
	octave 2
	note E_, 11
	rest 3
	octave 3
	note A_, 7
	rest 6
	octave 2
	note B_, 11
	rest 3
	octave 3
	note B_, 7
	rest 6
	octave 2
	note Fs, 11
	rest 3
	octave 3
	note B_, 7
	rest 6
	octave 2
	note E_, 11
	rest 3
	octave 3
	note E_, 7
	rest 6
	octave 2
	note B_, 11
	rest 3
	octave 3
	note E_, 7
	rest 6
	octave 2
	note E_, 11
	rest 3
	octave 3
	note E_, 7
	rest 6
	octave 2
	note B_, 11
	rest 3
	octave 3
	note E_, 7
	rest 6
	octave 2
	note E_, 11
	rest 3
	note E_, 11
	rest 2
	note Fs, 11
	rest 3
	note Gs, 11
	rest 2
	note A_, 11
	rest 3
	note E_, 11
	rest 2
	note Fs, 11
	rest 3
	note Gs, 11
	rest 2
	note A_, 11
	rest 3
	octave 3
	note A_, 7
	rest 6
	octave 2
	note E_, 11
	rest 3
	octave 3
	note A_, 7
	rest 6
	octave 2
	note A_, 11
	rest 3
	octave 3
	note A_, 7
	rest 6
	octave 2
	note E_, 11
	rest 3
	octave 3
	note A_, 7
	rest 6
	octave 2
	note A_, 11
	rest 3
	octave 3
	note A_, 7
	rest 6
	note Cs, 11
	rest 3
	note A_, 7
	rest 6
	note D_, 11
	rest 3
	note A_, 7
	rest 6
	octave 2
	note A_, 11
	rest 3
	octave 3
	note A_, 7
	rest 6
	octave 2
	note D_, 11
	rest 3
	note D_, 11
	rest 2
	note Ds, 11
	rest 3
	note Ds, 11
	rest 2
	note E_, 11
	rest 3
	note E_, 11
	rest 2
	note Fs, 11
	rest 3
	note Fs, 11
	rest 2
	note B_, 11
	rest 3
	note B_, 11
	rest 2
	note E_, 11
	rest 3
	note E_, 11
	rest 2
	note A_, 11
	rest 3
	note E_, 11
	rest 2
	note A_, 11
	rest 3
	octave 3
	note A_, 7
	rest 6
	note D_, 11
	rest 3
	octave 2
	note A_, 11
	rest 2
	note Fs, 11
	rest 3
	note D_, 11
	rest 2
	note E_, 11
	rest 3
	note E_, 11
	rest 2
	note Fs, 11
	rest 3
	note Gs, 11
	rest 2
	note A_, 11
	rest 3
	octave 3
	note Cs, 11
	rest 2
	note E_, 11
	rest 3
	note Fs, 11
	rest 2
	note A_, 11
	rest 3
	note Fs, 11
	rest 2
	note E_, 11
	rest 3
	note Cs, 11
	rest 2
	octave 2
	note B_, 11
	rest 3
	octave 3
	note Cs, 11
	rest 2
	note D_, 11
	rest 3
	note Ds, 11
	rest 2
	note E_, 11
	rest 3
	octave 2
	note E_, 11
	rest 2
	note Fs, 11
	rest 3
	note Gs, 11
	rest 2
	note A_, 11
	rest 3
	octave 3
	note Cs, 11
	rest 2
	note E_, 11
	rest 3
	note Fs, 11
	rest 2
	note A_, 11
	rest 3
	octave 2
	note A_, 11
	rest 2
	note G_, 11
	rest 3
	note F_, 11
	rest 2
	note Fs, 11
	rest 3
	note As, 11
	rest 2
	octave 3
	note Cs, 11
	rest 3
	note E_, 11
	rest 2
	note Fs, 11
	rest 3
	octave 2
	note Fs, 11
	rest 2
	note Gs, 11
	rest 3
	note As, 11
	rest 2
	note B_, 11
	rest 3
	octave 3
	note Fs, 11
	rest 2
	note B_, 11
	rest 3
	note Fs, 11
	rest 2
	octave 2
	note B_, 11
	rest 3
	note A_, 11
	rest 2
	note Gs, 11
	rest 3
	note Fs, 11
	rest 2
	note E_, 11
	rest 3
	note E_, 11
	rest 16
	rest 14
	note E_, 11
	rest 2
	note E_, 11
	rest 16
	rest 13
	note A_, 14
	rest 7
	octave 3
	note C_, 6
	note Cs, 7
	note E_, 7
	note Fs, 7
	rest 6
	note A_, 7
	rest 7
	octave 2
	note E_, 7
	rest 6
	note A_, 7
	rest 7
	rest 7
	rest 6
	sound_jump mus_tcg_gamecenter_3_mainloop1

mus_tcg_gamecenter_4:
	gbs_switch 3
	toggle_noise 0
	note_type 4
	volume_envelope 12, 0
	octave 1
	stereo_panning TRUE, TRUE
mus_tcg_gamecenter_4_mainloop1:
	note_type 1
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 6
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 6
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 6
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 6
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 6
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 6
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 6
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 6
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 6
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 6
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 6
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 6
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 6
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 6
	drum_note 3, 14
	rest 13
	rest 14
	rest 13
	drum_note 1, 14
	drum_note 3, 13
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 13
	drum_note 1, 14
	drum_note 3, 13
	drum_note 1, 14
	drum_note 3, 7
	drum_note 3, 6
	drum_note 1, 14
	drum_note 3, 13
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 13
	drum_note 1, 14
	drum_note 3, 13
	drum_note 1, 14
	drum_note 3, 7
	drum_note 3, 6
	drum_note 1, 14
	drum_note 3, 13
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 13
	drum_note 1, 14
	drum_note 3, 13
	drum_note 1, 14
	drum_note 3, 7
	drum_note 3, 6
	drum_note 1, 14
	drum_note 3, 13
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 13
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 13
	drum_note 3, 14
	drum_note 3, 7
	drum_note 3, 6
	drum_note 1, 14
	drum_note 3, 13
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 13
	drum_note 1, 14
	drum_note 3, 13
	drum_note 1, 14
	drum_note 3, 7
	drum_note 3, 6
	drum_note 1, 14
	drum_note 3, 13
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 13
	drum_note 1, 14
	drum_note 3, 13
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 13
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 6
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 6
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 6
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 6
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 6
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 3
	drum_note 3, 3
	drum_note 3, 14
	drum_note 3, 13
	drum_note 3, 14
	drum_note 12, 13
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 6
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 6
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 6
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 6
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 6
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 6
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 6
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 6
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 6
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 6
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 6
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 6
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 6
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 6
	drum_note 1, 7
	drum_note 3, 3
	drum_note 3, 4
	drum_note 3, 7
	drum_note 3, 6
	drum_note 3, 14
	drum_note 3, 7
	drum_note 3, 6
	drum_note 1, 14
	drum_note 3, 13
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 13
	drum_note 1, 14
	drum_note 3, 13
	drum_note 1, 14
	drum_note 3, 7
	drum_note 3, 6
	drum_note 1, 14
	drum_note 3, 13
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 13
	drum_note 1, 14
	drum_note 3, 13
	drum_note 1, 14
	drum_note 3, 7
	drum_note 3, 6
	drum_note 1, 14
	drum_note 3, 13
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 13
	drum_note 1, 14
	drum_note 3, 13
	drum_note 1, 14
	drum_note 3, 7
	drum_note 3, 6
	drum_note 1, 14
	drum_note 3, 13
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 13
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 13
	drum_note 3, 14
	drum_note 3, 7
	drum_note 3, 6
	drum_note 1, 14
	drum_note 3, 13
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 13
	drum_note 1, 14
	drum_note 3, 13
	drum_note 1, 14
	drum_note 3, 7
	drum_note 3, 6
	drum_note 1, 14
	drum_note 3, 13
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 13
	drum_note 1, 14
	drum_note 3, 13
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 13
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 6
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 6
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 6
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 6
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 6
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 3
	drum_note 3, 3
	drum_note 3, 14
	drum_note 3, 13
	drum_note 3, 14
	drum_note 10, 13
	drum_note 1, 14
	drum_note 3, 13
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 13
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 13
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 6
	drum_note 1, 14
	drum_note 3, 13
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 13
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 13
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 6
	drum_note 1, 14
	drum_note 3, 13
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 13
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 13
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 6
	drum_note 1, 14
	drum_note 3, 13
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 13
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 6
	drum_note 3, 4
	drum_note 3, 5
	drum_note 3, 5
	drum_note 3, 4
	drum_note 3, 4
	drum_note 3, 5
	drum_note 1, 14
	drum_note 3, 13
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 13
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 13
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 6
	drum_note 1, 14
	drum_note 3, 13
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 13
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 13
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 6
	drum_note 3, 14
	drum_note 3, 7
	drum_note 3, 3
	drum_note 3, 3
	drum_note 3, 7
	drum_note 3, 7
	drum_note 11, 7
	drum_note 1, 6
	drum_note 3, 14
	drum_note 3, 7
	drum_note 3, 3
	drum_note 3, 3
	drum_note 3, 7
	drum_note 3, 7
	drum_note 9, 13
	drum_note 3, 14
	drum_note 3, 7
	drum_note 3, 6
	drum_note 1, 7
	drum_note 3, 7
	drum_note 3, 7
	drum_note 3, 6
	drum_note 3, 7
	drum_note 3, 3
	drum_note 3, 4
	drum_note 3, 13
	drum_note 3, 14
	drum_note 10, 13
	sound_jump mus_tcg_gamecenter_4_mainloop1

	.align 4
	.global mus_tcg_gamecenter_Header
mus_tcg_gamecenter_Header:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte 0	@ Priority
	.byte 0	@ Reverb

	.int voicegroup000

	.int mus_tcg_gamecenter_1
	.int mus_tcg_gamecenter_2
	.int mus_tcg_gamecenter_3
	.int mus_tcg_gamecenter_4
