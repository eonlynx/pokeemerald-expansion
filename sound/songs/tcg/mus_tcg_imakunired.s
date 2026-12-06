	.include "asm/macros/asm.inc"
	.include "asm/macros/gbs.inc"

	.section .rodata
	.align 2

mus_tcg_imakunired_1:
	gbs_switch 0
	tempo 256
	note_type 4, 12, 0
	volume_envelope 12, 0
	duty_cycle 2
	octave 1
	stereo_panning TRUE, TRUE
mus_tcg_imakunired_1_mainloop1:
	duty_cycle 0
	stereo_panning FALSE, FALSE
	note_type 1, 12, 0
	octave 4
	rest 9
	rest 8
	rest 8
	rest 8
	note E_, 5
	rest 12
	rest 16
	rest 9
	rest 8
	octave 3
	note Ds, 5
	rest 11
	octave 2
	rest 9
	rest 8
	note Ds, 5
	rest 11
	rest 9
	rest 8
	note Gs, 16
	note A_, 5
	rest 12
	octave 3
	note C_, 16
	note Cs, 5
	rest 12
	rest 16
	rest 9
	rest 8
	rest 8
	rest 8
	octave 4
	rest 9
	rest 8
	rest 8
	rest 8
	note E_, 5
	rest 12
	rest 16
	rest 9
	rest 8
	octave 3
	note Ds, 5
	rest 11
	octave 2
	rest 9
	rest 8
	note Ds, 5
	rest 11
	octave 3
	octave 4
	rest 9
	note C_, 5
	rest 3
	note C_, 5
	rest 11
	note C_, 5
	rest 4
	rest 16
	note C_, 5
	rest 3
	note C_, 5
	rest 12
	octave 3
	octave 2
	rest 16
	rest 9
	rest 8
	rest 16
	octave 4
	rest 9
	rest 8
	rest 8
	rest 8
	note E_, 5
	rest 12
	rest 16
	rest 9
	rest 8
	octave 3
	note Ds, 5
	rest 11
	octave 2
	rest 9
	rest 8
	note Ds, 5
	rest 11
	rest 9
	rest 8
	note Gs, 16
	note A_, 5
	rest 12
	octave 3
	note C_, 16
	note Cs, 5
	rest 12
	rest 16
	rest 9
	rest 8
	rest 8
	rest 8
	octave 4
	rest 9
	rest 8
	rest 8
	rest 8
	note E_, 5
	rest 12
	rest 16
	rest 9
	rest 8
	octave 3
	note Ds, 5
	rest 11
	octave 2
	rest 9
	rest 8
	note E_, 5
	rest 11
	octave 3
	octave 4
	rest 9
	note C_, 5
	rest 3
	note C_, 5
	rest 11
	note C_, 5
	rest 4
	rest 16
	note C_, 5
	rest 3
	note C_, 5
	rest 12
	octave 3
	octave 2
	rest 16
	note G_, 9
	note Gs, 8
	note Gs, 16
	note A_, 9
	rest 8
	rest 8
	note A_, 3
	octave 3
	note Cs, 3
	note E_, 2
	note A_, 5
	rest 12
	note Fs, 16
	note G_, 9
	rest 8
	note E_, 5
	rest 11
	note Cs, 2
	rest 15
	octave 2
	note E_, 5
	rest 11
	note A_, 9
	octave 3
	note Cs, 5
	rest 3
	rest 16
	octave 2
	note A_, 5
	rest 4
	rest 8
	octave 3
	octave 4
	note Gs, 5
	rest 3
	octave 3
	note Cs, 4
	note E_, 4
	note A_, 5
	rest 4
	rest 8
	octave 4
	note C_, 8
	note Cs, 8
	note C_, 9
	note Cs, 8
	note C_, 8
	note Cs, 8
	octave 2
	note A_, 9
	rest 8
	rest 8
	note A_, 3
	octave 3
	note Cs, 3
	note E_, 2
	note A_, 5
	rest 12
	note Fs, 16
	note G_, 9
	rest 8
	note E_, 5
	rest 11
	note Cs, 2
	rest 15
	octave 2
	note E_, 5
	rest 11
	rest 9
	rest 8
	rest 16
	rest 9
	rest 8
	rest 16
	note A_, 9
	rest 8
	rest 8
	note A_, 3
	octave 3
	note Cs, 3
	note E_, 2
	note A_, 5
	rest 12
	note Fs, 16
	note G_, 9
	rest 8
	note E_, 5
	rest 11
	note Cs, 2
	rest 15
	octave 2
	note E_, 5
	rest 11
	note A_, 9
	octave 3
	note Cs, 5
	rest 3
	rest 16
	octave 2
	note A_, 5
	rest 4
	rest 8
	octave 3
	octave 4
	note Gs, 5
	rest 3
	octave 3
	note Cs, 4
	note E_, 4
	note A_, 5
	rest 4
	rest 8
	octave 4
	note C_, 8
	note Cs, 8
	note C_, 9
	note Cs, 8
	note C_, 8
	note Cs, 8
	octave 2
	note A_, 9
	rest 8
	rest 8
	note A_, 3
	octave 3
	note Cs, 3
	note E_, 2
	note A_, 5
	rest 12
	note Fs, 16
	note G_, 9
	rest 8
	note E_, 5
	rest 11
	note Cs, 2
	rest 15
	octave 2
	note E_, 5
	rest 11
	rest 9
	octave 3
	rest 5
	rest 3
	rest 16
	octave 4
	note Cs, 5
	rest 12
	octave 3
	note C_, 5
	rest 3
	rest 8
	note E_, 5
	rest 4
	octave 2
	note A_, 8
	octave 4
	note C_, 8
	note Cs, 8
	note C_, 9
	note Cs, 8
	note C_, 8
	note Cs, 8
	octave 3
	note D_, 9
	rest 8
	rest 8
	note D_, 3
	note Fs, 3
	note A_, 2
	octave 4
	note D_, 5
	rest 12
	octave 3
	note As, 16
	note B_, 9
	rest 8
	note A_, 5
	rest 11
	note Fs, 2
	rest 15
	note Cs, 5
	rest 11
	note D_, 9
	note Fs, 5
	rest 3
	rest 16
	note D_, 5
	rest 4
	rest 8
	octave 4
	octave 5
	note Cs, 5
	rest 3
	octave 4
	octave 3
	note Fs, 4
	note A_, 4
	octave 4
	note D_, 5
	rest 4
	rest 8
	note C_, 8
	note Cs, 8
	note C_, 9
	note Cs, 8
	note C_, 8
	note Cs, 8
	octave 3
	rest 9
	rest 8
	rest 8
	note D_, 3
	note Fs, 3
	note A_, 2
	octave 4
	note D_, 5
	rest 12
	octave 3
	note As, 16
	note B_, 9
	rest 8
	note A_, 5
	rest 11
	note Fs, 2
	rest 15
	note Cs, 5
	rest 11
	rest 9
	rest 8
	rest 16
	octave 2
	note G_, 9
	note Gs, 8
	note Gs, 16
	note A_, 9
	rest 8
	rest 8
	note A_, 3
	octave 3
	note Cs, 3
	note E_, 2
	note A_, 5
	rest 12
	note Fs, 16
	note G_, 9
	rest 8
	note E_, 5
	rest 11
	note Cs, 2
	rest 15
	octave 2
	note E_, 5
	rest 11
	note A_, 9
	octave 3
	note Cs, 5
	rest 3
	rest 16
	octave 2
	note A_, 5
	rest 4
	rest 8
	octave 3
	octave 4
	note Gs, 5
	rest 3
	octave 3
	note Cs, 4
	note E_, 4
	note A_, 5
	rest 4
	rest 8
	octave 4
	note C_, 8
	note Cs, 8
	note C_, 9
	note Cs, 8
	note C_, 8
	note Cs, 8
	octave 2
	note A_, 9
	rest 8
	rest 8
	note A_, 3
	octave 3
	note Cs, 3
	note E_, 2
	note A_, 5
	rest 12
	note Fs, 16
	note G_, 9
	rest 8
	note E_, 5
	rest 11
	note Cs, 2
	rest 15
	octave 2
	note E_, 5
	rest 11
	rest 9
	octave 3
	note C_, 5
	rest 3
	rest 16
	octave 4
	note Cs, 5
	rest 12
	octave 3
	note C_, 5
	rest 3
	rest 8
	octave 4
	note E_, 5
	rest 4
	rest 8
	octave 2
	note G_, 8
	rest 8
	octave 3
	note C_, 9
	note C_, 8
	note D_, 8
	rest 8
	note E_, 9
	note Gs, 8
	note B_, 4
	rest 4
	octave 4
	note Cs, 4
	note D_, 13
	note Cs, 8
	octave 3
	note B_, 8
	note Ds, 8
	note E_, 9
	note Gs, 8
	note B_, 8
	rest 8
	octave 4
	note G_, 5
	note Gs, 4
	note G_, 4
	note Gs, 4
	note G_, 4
	note Gs, 4
	note G_, 4
	note Gs, 4
	octave 3
	note D_, 9
	note Fs, 8
	note A_, 4
	rest 4
	note B_, 4
	octave 4
	note C_, 13
	octave 3
	note B_, 8
	note A_, 8
	note Cs, 8
	note D_, 9
	note Fs, 8
	note A_, 8
	rest 8
	octave 4
	note F_, 5
	note Fs, 4
	note F_, 4
	note Fs, 4
	note F_, 4
	note Fs, 4
	note F_, 4
	note Fs, 4
	octave 3
	note E_, 9
	note Gs, 8
	note B_, 4
	rest 4
	octave 4
	note Cs, 4
	note D_, 13
	note Cs, 8
	octave 3
	note B_, 8
	note E_, 4
	rest 4
	note F_, 9
	note A_, 8
	octave 4
	note C_, 4
	rest 4
	note D_, 4
	note Ds, 13
	note D_, 8
	note C_, 8
	octave 3
	note F_, 8
	volume_envelope 3, -4
	note E_, 16
	note E_, 16
	note E_, 16
	note E_, 16
	note E_, 2
	note B_, 5
	rest 6
	note B_, 5
	rest 6
	note B_, 5
	rest 6
	note B_, 5
	rest 6
	note B_, 5
	rest 6
	note B_, 5
	rest 6
	sound_jump mus_tcg_imakunired_1_mainloop1

mus_tcg_imakunired_2:
	gbs_switch 1
	note_type 4, 12, 0
	volume_envelope 12, 0
	duty_cycle 2
	octave 1
	stereo_panning TRUE, TRUE
mus_tcg_imakunired_2_mainloop1:
	duty_cycle 0
	stereo_panning FALSE, FALSE
	note_type 1, 12, 0
	octave 2
	note A_, 9
	rest 8
	rest 8
	octave 3
	note A_, 3
	octave 4
	note Cs, 3
	note E_, 2
	note A_, 5
	rest 12
	octave 3
	note Fs, 16
	note G_, 9
	rest 8
	note E_, 5
	rest 11
	rest 5
	rest 12
	octave 2
	note E_, 5
	rest 11
	octave 3
	rest 9
	rest 8
	note C_, 16
	note Cs, 5
	rest 12
	note Ds, 16
	note E_, 5
	rest 12
	octave 2
	note Fs, 16
	note G_, 9
	rest 8
	note Gs, 8
	rest 8
	note A_, 9
	rest 8
	rest 8
	octave 3
	note A_, 3
	octave 4
	note Cs, 3
	note E_, 2
	note A_, 5
	rest 12
	octave 3
	note Fs, 16
	note G_, 9
	rest 8
	note E_, 5
	rest 11
	rest 5
	rest 12
	octave 2
	note E_, 5
	rest 11
	rest 9
	octave 4
	note Cs, 5
	rest 3
	note Cs, 5
	rest 11
	note Cs, 5
	rest 4
	rest 16
	note Cs, 5
	rest 3
	note Cs, 5
	rest 4
	rest 8
	octave 2
	note E_, 16
	note G_, 16
	note G_, 5
	note G_, 4
	note Gs, 4
	note Gs, 2
	note A_, 2
	note A_, 9
	rest 8
	rest 8
	octave 3
	note A_, 3
	octave 4
	note Cs, 3
	note E_, 2
	note A_, 5
	rest 12
	octave 3
	note Fs, 16
	note G_, 9
	rest 8
	note E_, 5
	rest 11
	rest 5
	rest 12
	octave 2
	note E_, 5
	rest 11
	octave 3
	rest 9
	rest 8
	note C_, 16
	note Cs, 5
	rest 12
	note Ds, 16
	note E_, 5
	rest 12
	octave 2
	note Fs, 16
	note G_, 9
	rest 8
	note Gs, 8
	rest 8
	note A_, 9
	rest 8
	rest 8
	octave 3
	note A_, 3
	octave 4
	note Cs, 3
	note E_, 2
	note A_, 5
	rest 12
	octave 3
	note Fs, 16
	note G_, 9
	rest 8
	note E_, 5
	rest 11
	rest 5
	rest 12
	octave 2
	note G_, 16
	note A_, 9
	octave 3
	octave 4
	note Cs, 5
	rest 3
	note Cs, 5
	rest 11
	note Cs, 5
	rest 4
	rest 16
	note Cs, 5
	rest 3
	note Cs, 5
	rest 4
	rest 8
	octave 3
	rest 16
	note Ds, 9
	note E_, 8
	note E_, 16
	octave 4
	note Ds, 5
	rest 4
	rest 16
	note D_, 3
	note E_, 3
	note Ds, 2
	note C_, 9
	note C_, 8
	note Cs, 16
	note E_, 5
	rest 4
	rest 8
	rest 16
	rest 9
	rest 8
	rest 16
	rest 9
	rest 8
	rest 16
	note E_, 5
	rest 12
	note Fs, 5
	rest 11
	note G_, 9
	note G_, 16
	note Fs, 3
	note G_, 3
	note Fs, 2
	note E_, 5
	rest 12
	note Ds, 5
	rest 11
	note E_, 9
	note E_, 8
	note Cs, 5
	rest 11
	octave 3
	note A_, 5
	rest 12
	volume_envelope 9, 0
	note G_, 16
	note G_, 9
	note G_, 8
	note G_, 16
	note G_, 4
	note G_, 5
	note G_, 4
	note G_, 4
	note G_, 4
	note Fs, 4
	note Fs, 4
	note Fs, 3
	note F_, 1
	rest 9
	octave 4
	note Cs, 5
	rest 3
	note Cs, 5
	rest 11
	note Cs, 5
	rest 4
	rest 16
	note Cs, 5
	rest 3
	note Cs, 5
	rest 4
	octave 2
	rest 8
	note E_, 16
	note G_, 9
	note G_, 8
	note G_, 5
	note G_, 4
	note Gs, 4
	note Gs, 2
	note A_, 1
	octave 4
	note Ds, 5
	rest 4
	rest 16
	note D_, 3
	note E_, 3
	note Ds, 2
	note C_, 9
	note C_, 8
	note Cs, 16
	note E_, 5
	rest 4
	rest 8
	rest 16
	rest 9
	rest 8
	rest 16
	rest 9
	rest 8
	rest 16
	note E_, 5
	rest 12
	note Fs, 5
	rest 11
	note G_, 9
	note G_, 16
	note Fs, 3
	note G_, 3
	note Fs, 2
	note E_, 5
	rest 12
	note Ds, 5
	rest 11
	note E_, 9
	note E_, 8
	octave 3
	note A_, 5
	rest 11
	octave 4
	note A_, 5
	rest 12
	volume_envelope 8, 0
	note G_, 16
	note G_, 9
	note G_, 8
	note G_, 16
	note G_, 4
	note G_, 5
	note G_, 4
	note G_, 4
	note G_, 4
	note Fs, 4
	note Fs, 4
	note Fs, 3
	note F_, 1
	octave 2
	note A_, 9
	octave 3
	note Cs, 5
	rest 3
	rest 16
	octave 4
	note E_, 5
	rest 12
	octave 3
	note Cs, 5
	rest 3
	note Cs, 4
	note E_, 4
	note A_, 5
	rest 4
	rest 8
	rest 8
	note A_, 8
	note Gs, 9
	note A_, 8
	octave 4
	note E_, 8
	note F_, 8
	note Fs, 5
	rest 4
	rest 16
	note Fs, 3
	note D_, 3
	note Fs, 2
	note D_, 9
	note D_, 8
	octave 3
	note As, 16
	note B_, 5
	rest 4
	rest 8
	rest 16
	rest 9
	rest 8
	rest 16
	rest 9
	rest 8
	rest 16
	octave 4
	note Fs, 5
	rest 12
	note Gs, 5
	rest 11
	note A_, 9
	note A_, 16
	note Gs, 3
	note A_, 3
	note Gs, 2
	note Fs, 5
	rest 12
	note F_, 5
	rest 11
	note Fs, 9
	note Fs, 8
	note D_, 5
	rest 11
	octave 3
	note As, 5
	rest 12
	volume_envelope 9, 0
	note Gs, 16
	note Gs, 9
	note Gs, 8
	note Gs, 16
	note Gs, 5
	note Gs, 4
	note Gs, 4
	note Gs, 4
	note Gs, 4
	note G_, 4
	note G_, 4
	note G_, 3
	note Fs, 1
	rest 9
	octave 4
	note Cs, 5
	rest 3
	note Cs, 5
	rest 11
	note Cs, 5
	rest 4
	rest 16
	note Cs, 5
	rest 3
	note Cs, 5
	rest 4
	rest 8
	rest 16
	octave 3
	note Ds, 9
	note E_, 8
	note E_, 16
	octave 4
	note Ds, 5
	rest 4
	rest 16
	note D_, 3
	note E_, 3
	note Ds, 2
	note C_, 9
	note C_, 8
	note Cs, 16
	note E_, 5
	rest 4
	rest 8
	rest 16
	rest 9
	rest 8
	rest 16
	rest 9
	rest 8
	rest 16
	note E_, 5
	rest 12
	note Fs, 5
	rest 11
	note G_, 9
	note G_, 16
	note Fs, 3
	note G_, 3
	note Fs, 2
	note E_, 5
	rest 12
	note Ds, 5
	rest 11
	note E_, 9
	note E_, 8
	octave 3
	note A_, 5
	rest 11
	octave 4
	note A_, 5
	rest 12
	volume_envelope 8, 0
	note G_, 16
	note G_, 9
	note G_, 8
	note G_, 16
	note G_, 4
	note G_, 5
	note G_, 4
	note G_, 4
	note G_, 4
	note Fs, 4
	note Fs, 4
	note Fs, 3
	note F_, 1
	octave 2
	note A_, 9
	octave 3
	note Cs, 5
	rest 3
	rest 16
	octave 4
	note E_, 5
	rest 12
	octave 3
	note Cs, 5
	rest 3
	octave 4
	note Cs, 4
	note E_, 4
	note A_, 5
	rest 4
	rest 8
	rest 16
	octave 3
	note B_, 5
	note A_, 4
	note E_, 4
	note C_, 4
	octave 2
	note A_, 4
	note F_, 4
	note D_, 4
	octave 1
	note B_, 4
	octave 2
	note Ds, 5
	note E_, 4
	note Gs, 8
	note B_, 8
	octave 3
	note D_, 8
	note D_, 9
	note Cs, 8
	octave 2
	note B_, 8
	note Ds, 8
	note E_, 9
	note Gs, 8
	note B_, 8
	rest 8
	octave 3
	note Cs, 5
	note D_, 4
	note Cs, 4
	note D_, 4
	note Cs, 4
	note D_, 4
	note Cs, 4
	note D_, 4
	octave 2
	note Cs, 5
	note D_, 4
	note Fs, 8
	note A_, 8
	octave 3
	note C_, 8
	note C_, 9
	octave 2
	note B_, 8
	note A_, 8
	note Cs, 8
	note D_, 9
	note Fs, 8
	note A_, 8
	rest 8
	note B_, 5
	octave 3
	note C_, 4
	octave 2
	note B_, 4
	octave 3
	note C_, 4
	octave 2
	note B_, 4
	octave 3
	note C_, 4
	octave 2
	note B_, 4
	octave 3
	note C_, 4
	octave 2
	note Ds, 5
	note E_, 4
	note Gs, 8
	note B_, 8
	octave 3
	note D_, 8
	note D_, 9
	note Cs, 8
	octave 2
	note B_, 8
	note E_, 9
	note F_, 8
	note A_, 8
	octave 3
	note C_, 8
	note Ds, 8
	note Ds, 9
	note D_, 8
	note C_, 8
	octave 2
	note F_, 8
	note B_, 5
	note E_, 4
	note Gs, 4
	note B_, 4
	octave 3
	note E_, 4
	octave 2
	note Gs, 4
	note B_, 4
	octave 3
	note E_, 4
	note Gs, 5
	octave 2
	note B_, 4
	octave 3
	note E_, 4
	note Gs, 4
	note B_, 4
	octave 4
	note E_, 4
	note Gs, 4
	note B_, 4
	octave 5
	note E_, 5
	rest 6
	note E_, 5
	rest 6
	note E_, 5
	rest 6
	octave 2
	note G_, 16
	note G_, 5
	note G_, 4
	note Gs, 4
	note Gs, 2
	note A_, 2
	sound_jump mus_tcg_imakunired_2_mainloop1

mus_tcg_imakunired_3:
	gbs_switch 2
	note_type 4, 12, 0
	volume_envelope 12, 0
	octave 2
	stereo_panning TRUE, TRUE
	note_type 1, 12, 0
	volume_envelope 12, 1
	stereo_panning FALSE, FALSE
	volume_envelope 2, 1
mus_tcg_imakunired_3_mainloop1:
	note A_, 9
	rest 16
	rest 8
	octave 3
	note A_, 9
	rest 8
	note Fs, 16
	note G_, 9
	rest 16
	rest 16
	rest 9
	octave 2
	volume_envelope 4, 1
	note G_, 16
	note A_, 9
	volume_envelope 2, 1
	rest 16
	rest 8
	rest 9
	rest 16
	rest 8
	rest 9
	rest 8
	note Fs, 16
	note G_, 9
	rest 8
	note Gs, 8
	rest 8
	note A_, 9
	rest 16
	rest 8
	octave 3
	note A_, 9
	rest 8
	note Fs, 16
	note G_, 9
	rest 16
	rest 8
	rest 9
	rest 8
	octave 2
	volume_envelope 4, 1
	note G_, 16
	note A_, 9
	volume_envelope 2, 1
	octave 7
	note Cs, 1
	volume_envelope 6, 1
	octave 6
	note Cs, 7
	volume_envelope 2, 1
	octave 7
	note Cs, 1
	volume_envelope 6, 1
	octave 6
	note Cs, 7
	rest 8
	octave 7
	volume_envelope 2, 1
	note Cs, 1
	volume_envelope 6, 1
	octave 6
	note Cs, 7
	rest 1
	rest 16
	volume_envelope 2, 1
	octave 7
	note Cs, 1
	volume_envelope 6, 1
	octave 6
	note Cs, 7
	volume_envelope 2, 1
	octave 7
	note Cs, 1
	volume_envelope 6, 1
	octave 6
	note Cs, 7
	rest 1
	octave 2
	volume_envelope 2, 1
	rest 8
	note E_, 8
	rest 8
	note G_, 16
	note G_, 5
	note G_, 4
	note Gs, 4
	note Gs, 2
	note A_, 2
	note A_, 9
	rest 16
	rest 8
	octave 3
	note A_, 9
	rest 8
	note Fs, 16
	note G_, 9
	rest 16
	rest 8
	rest 9
	rest 8
	octave 2
	volume_envelope 4, 1
	note G_, 16
	note A_, 9
	volume_envelope 2, 1
	rest 16
	rest 8
	rest 9
	rest 16
	rest 8
	rest 9
	rest 8
	note Fs, 16
	note G_, 9
	rest 8
	note Gs, 8
	rest 8
	note A_, 9
	rest 16
	rest 8
	octave 3
	note A_, 9
	rest 8
	note Fs, 16
	note G_, 9
	rest 16
	rest 8
	rest 9
	rest 8
	octave 2
	note G_, 16
	note A_, 9
	octave 7
	note Cs, 1
	volume_envelope 6, 1
	octave 6
	note Cs, 7
	volume_envelope 2, 1
	octave 7
	note Cs, 1
	volume_envelope 6, 1
	octave 6
	note Cs, 7
	rest 8
	octave 7
	volume_envelope 2, 1
	note Cs, 1
	volume_envelope 6, 1
	octave 6
	note Cs, 7
	rest 1
	rest 16
	volume_envelope 2, 1
	octave 7
	note Cs, 1
	volume_envelope 6, 1
	octave 6
	note Cs, 7
	volume_envelope 2, 1
	octave 7
	note Cs, 1
	volume_envelope 6, 1
	octave 6
	note Cs, 7
	rest 1
	rest 8
	rest 16
	octave 2
	volume_envelope 2, 1
	note A_, 9
	note As, 16
	note As, 8
	note A_, 9
	rest 16
	rest 8
	octave 3
	octave 4
	note E_, 5
	rest 4
	octave 3
	rest 8
	note Fs, 16
	note G_, 9
	rest 8
	octave 4
	note Ds, 5
	rest 3
	rest 8
	volume_envelope 4, 1
	note Cs, 2
	volume_envelope 2, 1
	rest 15
	octave 3
	octave 2
	note E_, 16
	note A_, 5
	rest 4
	octave 3
	octave 4
	note C_, 5
	rest 3
	octave 3
	note E_, 2
	rest 6
	octave 4
	note Ds, 2
	rest 6
	note A_, 5
	rest 12
	rest 16
	rest 9
	rest 8
	octave 3
	octave 2
	note E_, 5
	rest 11
	note G_, 9
	note G_, 8
	note Gs, 16
	note A_, 9
	rest 16
	rest 8
	octave 3
	octave 4
	note E_, 5
	rest 4
	octave 3
	octave 2
	rest 8
	octave 3
	note Fs, 16
	note G_, 9
	rest 8
	octave 4
	note Ds, 5
	rest 3
	rest 8
	volume_envelope 4, 1
	note Cs, 2
	volume_envelope 2, 1
	rest 15
	octave 3
	octave 2
	note E_, 16
	note A_, 9
	octave 7
	note Cs, 1
	volume_envelope 6, 1
	octave 6
	note Cs, 7
	volume_envelope 2, 1
	octave 7
	note Cs, 1
	volume_envelope 6, 1
	octave 6
	note Cs, 7
	rest 8
	octave 7
	volume_envelope 2, 1
	note Cs, 1
	volume_envelope 6, 1
	octave 6
	note Cs, 7
	rest 1
	rest 16
	volume_envelope 2, 1
	octave 7
	note Cs, 1
	volume_envelope 6, 1
	octave 6
	note Cs, 7
	volume_envelope 2, 1
	octave 7
	note Cs, 1
	volume_envelope 6, 1
	octave 6
	note Cs, 7
	rest 1
	octave 2
	volume_envelope 2, 1
	rest 8
	note E_, 8
	rest 8
	note G_, 9
	note G_, 8
	note G_, 4
	note G_, 4
	note Gs, 4
	note Gs, 3
	note A_, 1
	note A_, 9
	rest 16
	rest 8
	octave 3
	octave 4
	note E_, 5
	rest 4
	octave 3
	rest 8
	note Fs, 16
	note G_, 9
	rest 8
	octave 4
	note Ds, 5
	rest 3
	rest 8
	volume_envelope 4, 1
	note Cs, 2
	volume_envelope 2, 1
	rest 15
	octave 3
	octave 2
	note E_, 16
	note A_, 5
	rest 4
	octave 3
	octave 4
	note C_, 5
	rest 3
	octave 3
	note E_, 2
	rest 6
	octave 4
	note Ds, 2
	rest 6
	note A_, 5
	rest 12
	rest 16
	rest 9
	rest 8
	octave 3
	octave 2
	note E_, 5
	rest 11
	note G_, 9
	note G_, 8
	note Gs, 16
	note A_, 9
	rest 16
	rest 8
	octave 3
	octave 4
	note E_, 5
	rest 4
	octave 3
	rest 8
	note Fs, 16
	note G_, 9
	rest 8
	octave 4
	note Ds, 5
	rest 3
	rest 8
	volume_envelope 4, 1
	note Cs, 2
	volume_envelope 2, 1
	rest 15
	octave 3
	octave 2
	note E_, 16
	note A_, 5
	rest 4
	octave 3
	octave 4
	note C_, 5
	rest 3
	octave 3
	note E_, 2
	rest 6
	octave 4
	note Ds, 2
	rest 6
	note A_, 5
	rest 12
	rest 16
	rest 9
	rest 8
	octave 3
	octave 2
	note A_, 5
	rest 11
	octave 3
	note C_, 9
	note C_, 8
	note C_, 4
	note C_, 4
	note Cs, 4
	note Cs, 3
	note D_, 1
	note D_, 9
	rest 16
	rest 8
	octave 4
	note A_, 5
	rest 4
	octave 3
	rest 8
	note As, 16
	note B_, 9
	rest 8
	octave 4
	note Gs, 5
	rest 3
	rest 8
	volume_envelope 4, 1
	note Fs, 2
	volume_envelope 2, 1
	rest 15
	octave 3
	note Cs, 16
	note D_, 5
	rest 4
	octave 4
	note F_, 5
	rest 3
	octave 3
	note A_, 2
	rest 6
	octave 4
	note D_, 2
	rest 6
	octave 5
	note D_, 5
	rest 12
	rest 16
	rest 9
	rest 8
	octave 4
	octave 3
	octave 2
	note A_, 5
	rest 11
	octave 3
	note C_, 9
	note C_, 8
	note Cs, 16
	note D_, 9
	rest 16
	rest 8
	octave 4
	note A_, 5
	rest 4
	octave 3
	rest 8
	note As, 16
	note B_, 9
	rest 8
	octave 4
	note Gs, 5
	rest 3
	rest 8
	volume_envelope 4, 1
	note Fs, 2
	volume_envelope 2, 1
	rest 15
	octave 3
	note Cs, 16
	note D_, 9
	octave 7
	note Cs, 1
	volume_envelope 6, 1
	octave 6
	note Cs, 7
	volume_envelope 2, 1
	octave 7
	note Cs, 1
	volume_envelope 6, 1
	octave 6
	note Cs, 7
	rest 8
	octave 7
	volume_envelope 2, 1
	note Cs, 1
	volume_envelope 6, 1
	octave 6
	note Cs, 7
	rest 1
	rest 16
	volume_envelope 2, 1
	octave 7
	note Cs, 1
	volume_envelope 6, 1
	octave 6
	note Cs, 7
	volume_envelope 2, 1
	octave 7
	note Cs, 1
	volume_envelope 6, 1
	octave 6
	note Cs, 7
	rest 1
	octave 2
	volume_envelope 2, 1
	rest 16
	rest 8
	note A_, 9
	note As, 16
	note As, 8
	note A_, 9
	rest 16
	rest 8
	octave 3
	octave 4
	note E_, 5
	rest 4
	octave 3
	rest 8
	note Fs, 16
	note G_, 9
	rest 8
	octave 4
	note Ds, 5
	rest 3
	rest 8
	volume_envelope 4, 1
	note Cs, 2
	volume_envelope 2, 1
	rest 15
	octave 3
	octave 2
	note E_, 16
	note A_, 5
	rest 4
	octave 3
	octave 4
	note C_, 5
	rest 3
	octave 3
	note E_, 2
	rest 6
	octave 4
	note Ds, 2
	rest 6
	note A_, 5
	rest 12
	rest 16
	rest 9
	rest 8
	octave 3
	octave 2
	note E_, 5
	rest 11
	note G_, 9
	note G_, 8
	note Gs, 16
	note A_, 9
	rest 16
	rest 8
	octave 3
	octave 4
	note E_, 5
	rest 4
	octave 3
	octave 2
	rest 8
	octave 3
	note Fs, 16
	note G_, 9
	rest 8
	octave 4
	note Ds, 5
	rest 3
	rest 8
	volume_envelope 4, 1
	note Cs, 2
	volume_envelope 2, 1
	rest 15
	octave 3
	octave 2
	note E_, 16
	note A_, 5
	rest 12
	octave 3
	note E_, 2
	rest 6
	note Ds, 2
	rest 6
	note A_, 5
	rest 12
	octave 2
	note G_, 5
	rest 11
	note A_, 5
	rest 12
	note G_, 8
	rest 8
	octave 3
	note C_, 9
	note C_, 8
	note D_, 8
	rest 8
	octave 2
	note E_, 9
	note E_, 8
	rest 8
	octave 3
	note E_, 8
	rest 9
	note E_, 8
	note D_, 8
	note E_, 8
	rest 9
	octave 2
	note E_, 8
	octave 3
	note E_, 8
	rest 8
	octave 2
	note E_, 9
	note E_, 8
	note Ds, 16
	note D_, 9
	note D_, 8
	rest 8
	octave 3
	note D_, 8
	rest 9
	note D_, 8
	note C_, 8
	note D_, 8
	rest 9
	octave 2
	note D_, 8
	octave 3
	note D_, 8
	rest 8
	octave 2
	note D_, 9
	note D_, 8
	note Ds, 16
	note E_, 9
	rest 8
	note E_, 8
	octave 3
	note E_, 8
	rest 9
	note E_, 8
	octave 2
	note E_, 8
	rest 8
	note F_, 9
	rest 8
	note F_, 8
	octave 3
	note F_, 8
	rest 9
	note F_, 8
	octave 2
	note F_, 8
	note Ds, 8
	note E_, 3
	rest 2
	note E_, 4
	note D_, 4
	note Ds, 4
	note E_, 3
	rest 1
	note E_, 4
	note D_, 4
	note Ds, 4
	note E_, 3
	rest 2
	note E_, 4
	note D_, 4
	note Ds, 4
	note E_, 3
	rest 1
	note Gs, 4
	note B_, 4
	octave 3
	note D_, 4
	note E_, 9
	rest 2
	volume_envelope 4, 1
	note E_, 4
	rest 6
	volume_envelope 6, 1
	note E_, 4
	rest 6
	rest 2
	volume_envelope 2, 1
	octave 2
	note G_, 16
	note G_, 5
	note G_, 4
	note Gs, 4
	note Gs, 2
	note A_, 2
	sound_jump mus_tcg_imakunired_3_mainloop1

mus_tcg_imakunired_4:
	gbs_switch 3
	toggle_noise 0
	note_type 4
	volume_envelope 12, 0
	octave 1
	stereo_panning TRUE, TRUE
mus_tcg_imakunired_4_mainloop1:
	note_type 1
	drum_note 1, 16
	rest 1
	drum_note 7, 8
	drum_note 1, 8
	drum_note 3, 16
	rest 1
	drum_note 11, 16
	drum_note 7, 9
	drum_note 7, 8
	drum_note 9, 16
	drum_note 7, 16
	rest 1
	drum_note 9, 16
	drum_note 7, 16
	rest 1
	drum_note 1, 16
	drum_note 3, 16
	rest 1
	drum_note 3, 16
	drum_note 7, 9
	drum_note 7, 8
	drum_note 9, 16
	drum_note 3, 16
	rest 1
	drum_note 3, 16
	drum_note 1, 16
	rest 1
	drum_note 7, 8
	drum_note 1, 8
	drum_note 3, 16
	rest 1
	drum_note 9, 16
	drum_note 7, 9
	drum_note 7, 8
	drum_note 9, 16
	drum_note 7, 16
	rest 1
	drum_note 9, 8
	drum_note 3, 4
	drum_note 3, 4
	drum_note 3, 9
	drum_note 8, 8
	drum_note 8, 16
	drum_note 8, 16
	rest 1
	drum_note 7, 8
	drum_note 8, 8
	drum_note 8, 16
	rest 1
	drum_note 3, 16
	drum_note 3, 16
	rest 1
	drum_note 3, 6
	drum_note 3, 5
	drum_note 3, 5
	drum_note 1, 16
	rest 1
	drum_note 7, 8
	drum_note 1, 8
	drum_note 3, 16
	rest 1
	drum_note 9, 16
	drum_note 7, 9
	drum_note 7, 8
	drum_note 9, 16
	drum_note 7, 16
	rest 1
	drum_note 9, 16
	drum_note 7, 16
	rest 1
	drum_note 1, 16
	drum_note 3, 16
	rest 1
	drum_note 3, 16
	drum_note 7, 9
	drum_note 7, 8
	drum_note 9, 16
	drum_note 3, 16
	rest 1
	drum_note 3, 16
	drum_note 1, 16
	rest 1
	drum_note 7, 8
	drum_note 1, 8
	drum_note 3, 16
	rest 1
	drum_note 9, 16
	drum_note 7, 9
	drum_note 7, 8
	drum_note 9, 16
	drum_note 3, 16
	rest 1
	drum_note 3, 4
	drum_note 3, 4
	drum_note 3, 4
	drum_note 3, 4
	drum_note 3, 9
	drum_note 8, 8
	drum_note 8, 16
	drum_note 8, 16
	rest 1
	drum_note 7, 8
	drum_note 8, 8
	drum_note 8, 16
	rest 1
	rest 16
	note_type 2
	drum_note 9, 16
	note_type 1
	rest 1
	drum_note 1, 16
	rest 1
	drum_note 7, 8
	drum_note 1, 8
	drum_note 3, 16
	rest 1
	drum_note 9, 16
	drum_note 7, 9
	drum_note 7, 8
	drum_note 9, 16
	drum_note 7, 16
	rest 1
	drum_note 9, 16
	drum_note 1, 16
	rest 1
	drum_note 7, 16
	drum_note 3, 16
	rest 1
	drum_note 9, 16
	drum_note 1, 16
	rest 1
	drum_note 7, 8
	drum_note 3, 8
	drum_note 3, 16
	rest 1
	drum_note 3, 16
	drum_note 1, 16
	rest 1
	drum_note 7, 8
	drum_note 1, 8
	drum_note 3, 16
	rest 1
	drum_note 9, 16
	drum_note 7, 9
	drum_note 7, 8
	drum_note 9, 16
	drum_note 7, 16
	rest 1
	drum_note 3, 4
	drum_note 3, 4
	drum_note 3, 4
	drum_note 3, 4
	drum_note 3, 9
	drum_note 8, 8
	drum_note 8, 16
	drum_note 8, 16
	rest 1
	drum_note 7, 8
	drum_note 8, 8
	drum_note 8, 16
	rest 1
	drum_note 3, 16
	drum_note 3, 16
	rest 1
	drum_note 3, 6
	drum_note 3, 5
	drum_note 3, 5
	drum_note 1, 16
	rest 1
	drum_note 7, 8
	drum_note 1, 8
	drum_note 3, 16
	rest 1
	drum_note 9, 16
	drum_note 7, 9
	drum_note 7, 8
	drum_note 9, 16
	drum_note 7, 16
	rest 1
	drum_note 9, 16
	drum_note 1, 16
	rest 1
	drum_note 7, 16
	drum_note 3, 16
	rest 1
	drum_note 9, 16
	drum_note 1, 16
	rest 1
	drum_note 7, 8
	drum_note 3, 8
	drum_note 3, 16
	rest 1
	drum_note 3, 16
	drum_note 1, 16
	rest 1
	drum_note 7, 8
	drum_note 1, 8
	drum_note 3, 16
	rest 1
	drum_note 9, 16
	drum_note 7, 9
	drum_note 7, 8
	drum_note 9, 16
	drum_note 7, 16
	rest 1
	drum_note 3, 4
	drum_note 3, 4
	drum_note 3, 4
	drum_note 3, 4
	drum_note 1, 16
	rest 1
	drum_note 7, 16
	drum_note 3, 16
	rest 1
	drum_note 7, 8
	drum_note 3, 8
	drum_note 3, 16
	rest 1
	drum_note 3, 16
	drum_note 3, 16
	rest 1
	drum_note 3, 16
	drum_note 1, 16
	rest 1
	drum_note 7, 8
	drum_note 1, 8
	drum_note 3, 16
	rest 1
	drum_note 9, 16
	drum_note 7, 9
	drum_note 7, 8
	drum_note 9, 16
	drum_note 7, 16
	rest 1
	drum_note 9, 16
	drum_note 1, 16
	rest 1
	drum_note 7, 16
	drum_note 3, 16
	rest 1
	drum_note 9, 16
	drum_note 1, 16
	rest 1
	drum_note 7, 8
	drum_note 3, 8
	drum_note 3, 16
	rest 1
	drum_note 3, 16
	drum_note 1, 16
	rest 1
	drum_note 7, 8
	drum_note 1, 8
	drum_note 3, 16
	rest 1
	drum_note 9, 16
	drum_note 7, 9
	drum_note 7, 8
	drum_note 9, 16
	drum_note 7, 16
	rest 1
	drum_note 3, 4
	drum_note 3, 4
	drum_note 3, 4
	drum_note 3, 4
	drum_note 3, 9
	drum_note 8, 8
	drum_note 8, 16
	drum_note 8, 16
	rest 1
	drum_note 7, 8
	drum_note 8, 8
	drum_note 8, 16
	rest 1
	rest 16
	note_type 2
	drum_note 9, 16
	note_type 1
	rest 1
	drum_note 1, 16
	rest 1
	drum_note 7, 8
	drum_note 1, 8
	drum_note 3, 16
	rest 1
	drum_note 9, 16
	drum_note 7, 9
	drum_note 7, 8
	drum_note 9, 16
	drum_note 7, 16
	rest 1
	drum_note 9, 16
	drum_note 1, 16
	rest 1
	drum_note 7, 16
	drum_note 3, 16
	rest 1
	drum_note 9, 16
	drum_note 1, 16
	rest 1
	drum_note 7, 8
	drum_note 3, 8
	drum_note 3, 16
	rest 1
	drum_note 3, 16
	drum_note 1, 16
	rest 1
	drum_note 7, 8
	drum_note 1, 8
	drum_note 3, 16
	rest 1
	drum_note 9, 16
	drum_note 7, 9
	drum_note 7, 8
	drum_note 9, 16
	drum_note 7, 16
	rest 1
	drum_note 3, 4
	drum_note 3, 4
	drum_note 3, 4
	drum_note 3, 4
	drum_note 1, 16
	rest 1
	drum_note 7, 16
	drum_note 3, 16
	rest 1
	drum_note 7, 8
	drum_note 3, 8
	drum_note 3, 16
	rest 1
	drum_note 9, 16
	drum_note 3, 9
	drum_note 3, 4
	drum_note 3, 4
	drum_note 3, 8
	drum_note 3, 4
	drum_note 3, 4
	drum_note 1, 16
	rest 1
	drum_note 3, 8
	drum_note 9, 16
	rest 1
	drum_note 3, 8
	drum_note 7, 8
	drum_note 7, 8
	drum_note 1, 9
	drum_note 3, 8
	drum_note 9, 8
	drum_note 3, 4
	drum_note 3, 4
	drum_note 3, 9
	drum_note 3, 8
	drum_note 7, 8
	drum_note 3, 8
	drum_note 1, 9
	drum_note 3, 4
	drum_note 3, 4
	drum_note 3, 8
	drum_note 1, 16
	rest 1
	drum_note 1, 8
	drum_note 3, 8
	drum_note 3, 4
	drum_note 3, 4
	drum_note 1, 9
	drum_note 3, 8
	drum_note 9, 8
	drum_note 3, 4
	drum_note 3, 4
	drum_note 3, 9
	drum_note 7, 4
	drum_note 3, 4
	drum_note 3, 8
	drum_note 3, 8
	drum_note 1, 9
	drum_note 3, 8
	drum_note 3, 8
	drum_note 3, 8
	drum_note 7, 9
	drum_note 3, 4
	drum_note 3, 4
	drum_note 3, 8
	drum_note 3, 8
	drum_note 1, 9
	drum_note 7, 4
	drum_note 3, 4
	drum_note 3, 8
	drum_note 9, 8
	drum_note 7, 9
	drum_note 3, 4
	drum_note 3, 4
	drum_note 3, 8
	drum_note 3, 8
	drum_note 3, 9
	drum_note 3, 4
	drum_note 3, 4
	drum_note 3, 8
	drum_note 3, 4
	drum_note 3, 4
	drum_note 3, 9
	drum_note 3, 4
	drum_note 3, 4
	drum_note 3, 4
	drum_note 3, 4
	drum_note 3, 4
	drum_note 3, 4
	drum_note 3, 16
	rest 1
	rest 16
	note_type 2
	drum_note 9, 16
	note_type 1
	rest 1
	sound_jump mus_tcg_imakunired_4_mainloop1

	.align 4
	.global mus_tcg_imakunired_Header
mus_tcg_imakunired_Header:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte 0	@ Priority
	.byte 0	@ Reverb

	.int voicegroup000

	.int mus_tcg_imakunired_1
	.int mus_tcg_imakunired_2
	.int mus_tcg_imakunired_3
	.int mus_tcg_imakunired_4
