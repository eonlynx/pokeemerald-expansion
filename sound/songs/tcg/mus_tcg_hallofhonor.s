	.include "asm/macros/asm.inc"
	.include "asm/macros/gbs.inc"

	.section .rodata
	.align 2

mus_tcg_hallofhonor_1:
	gbs_switch 0
	tempo 256
	note_type 4, 12, 0
	volume_envelope 12, 0
	duty_cycle 2
	octave 1
	stereo_panning TRUE, TRUE
	note_type 7, 12, 0
	rest 2
	note_type 1, 12, 0
	rest 4
	note_type 7, 12, 0
	volume_envelope 1, 7
	octave 4
	note C_, 1
	rest 1
	note F_, 1
	rest 1
	note G_, 1
	rest 1
	note F_, 1
	rest 1
	octave 5
	note C_, 1
	rest 1
	octave 4
	note F_, 1
	note_type 1, 1, 7
	rest 3
	note_type 7, 1, 7
mus_tcg_hallofhonor_1_mainloop1:
	octave 1
	duty_cycle 1
	volume_envelope 6, -5
	note F_, 5
	volume_envelope 13, 0
	note F_, 11
	note F_, 12
	volume_envelope 6, -5
	note E_, 5
	volume_envelope 13, 0
	note E_, 11
	note E_, 12
	volume_envelope 6, -5
	note D_, 5
	volume_envelope 13, 0
	note D_, 11
	note D_, 12
	volume_envelope 6, -5
	note E_, 5
	volume_envelope 13, 0
	note E_, 11
	note E_, 12
	volume_envelope 6, -5
	note F_, 5
	volume_envelope 13, 0
	note F_, 11
	note F_, 12
	volume_envelope 6, -5
	note E_, 5
	volume_envelope 13, 0
	note E_, 11
	note E_, 12
	volume_envelope 6, -5
	note D_, 5
	volume_envelope 13, 0
	note D_, 11
	note D_, 12
	volume_envelope 6, -5
	note E_, 5
	volume_envelope 13, 0
	note E_, 11
	note E_, 12
	volume_envelope 6, -5
	note F_, 5
	volume_envelope 13, 0
	note F_, 11
	note F_, 12
	volume_envelope 6, -5
	note E_, 5
	volume_envelope 13, 0
	note E_, 11
	note E_, 12
	volume_envelope 6, -5
	note D_, 5
	volume_envelope 13, 0
	note D_, 11
	note D_, 12
	volume_envelope 6, -5
	note E_, 5
	volume_envelope 13, 0
	note E_, 11
	note E_, 12
	volume_envelope 6, -5
	note F_, 5
	volume_envelope 13, 0
	note F_, 11
	note F_, 12
	volume_envelope 6, -5
	note E_, 5
	volume_envelope 13, 0
	note E_, 11
	note E_, 12
	volume_envelope 6, -5
	note D_, 5
	volume_envelope 13, 0
	note D_, 11
	note D_, 12
	volume_envelope 6, -5
	note G_, 5
	volume_envelope 13, 0
	note G_, 11
	note G_, 12
	sound_jump mus_tcg_hallofhonor_1_mainloop1

mus_tcg_hallofhonor_2:
	gbs_switch 1
	note_type 4, 12, 0
	volume_envelope 12, 0
	duty_cycle 2
	octave 1
	stereo_panning TRUE, TRUE
	note_type 7, 12, 0
	octave 4
	volume_envelope 6, 5
	note C_, 1
	volume_envelope 2, 7
	note C_, 1
	volume_envelope 6, 5
	note F_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 6, 5
	note G_, 1
	volume_envelope 2, 7
	note G_, 1
	volume_envelope 6, 5
	note F_, 1
	volume_envelope 2, 7
	note F_, 1
	octave 5
	volume_envelope 6, 5
	note C_, 1
	volume_envelope 2, 7
	note C_, 1
	octave 4
	volume_envelope 6, 5
	note F_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 6, 5
	note G_, 1
	volume_envelope 2, 7
	note G_, 1
	volume_envelope 6, 5
	note C_, 1
	volume_envelope 2, 7
	note C_, 1
	volume_envelope 6, 5
	note F_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 6, 5
	note G_, 1
	volume_envelope 2, 7
	note G_, 1
	volume_envelope 6, 5
	note F_, 1
	volume_envelope 2, 7
	note F_, 1
	octave 5
	volume_envelope 6, 5
	note C_, 1
	volume_envelope 2, 7
	note C_, 1
	octave 4
	volume_envelope 6, 5
	note F_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 6, 5
	note G_, 1
	volume_envelope 2, 7
	note G_, 1
	volume_envelope 6, 5
	note C_, 1
	volume_envelope 2, 7
	note C_, 1
	volume_envelope 6, 5
	note F_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 6, 5
	note G_, 1
	volume_envelope 2, 7
	note G_, 1
	volume_envelope 6, 5
	note F_, 1
	volume_envelope 2, 7
	note F_, 1
	octave 5
	volume_envelope 6, 5
	note C_, 1
	volume_envelope 2, 7
	note C_, 1
	octave 4
	volume_envelope 6, 5
	note F_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 6, 5
	note G_, 1
	volume_envelope 2, 7
	note G_, 1
	volume_envelope 6, 5
	note C_, 1
	volume_envelope 2, 7
	note C_, 1
	volume_envelope 6, 5
	note F_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 6, 5
	note G_, 1
	volume_envelope 2, 7
	note G_, 1
	volume_envelope 6, 5
	note F_, 1
	volume_envelope 2, 7
	note F_, 1
	octave 5
	volume_envelope 6, 5
	note C_, 1
	volume_envelope 2, 7
	note C_, 1
	octave 4
	volume_envelope 6, 5
	note F_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 6, 5
	note G_, 1
	volume_envelope 2, 7
	note G_, 1
mus_tcg_hallofhonor_2_mainloop1:
	volume_envelope 6, 5
	note C_, 1
	volume_envelope 2, 7
	note C_, 1
	volume_envelope 6, 5
	note F_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 6, 5
	note G_, 1
	volume_envelope 2, 7
	note G_, 1
	volume_envelope 6, 5
	note F_, 1
	volume_envelope 2, 7
	note F_, 1
	octave 5
	volume_envelope 6, 5
	note C_, 1
	volume_envelope 2, 7
	note C_, 1
	octave 4
	volume_envelope 6, 5
	note F_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 6, 5
	note G_, 1
	volume_envelope 2, 7
	note G_, 1
	volume_envelope 6, 5
	note C_, 1
	volume_envelope 2, 7
	note C_, 1
	volume_envelope 6, 5
	note F_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 6, 5
	note G_, 1
	volume_envelope 2, 7
	note G_, 1
	volume_envelope 6, 5
	note F_, 1
	volume_envelope 2, 7
	note F_, 1
	octave 5
	volume_envelope 6, 5
	note C_, 1
	volume_envelope 2, 7
	note C_, 1
	octave 4
	volume_envelope 6, 5
	note F_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 6, 5
	note G_, 1
	volume_envelope 2, 7
	note G_, 1
	volume_envelope 6, 5
	note C_, 1
	volume_envelope 2, 7
	note C_, 1
	volume_envelope 6, 5
	note F_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 6, 5
	note G_, 1
	volume_envelope 2, 7
	note G_, 1
	volume_envelope 6, 5
	note F_, 1
	volume_envelope 2, 7
	note F_, 1
	octave 5
	volume_envelope 6, 5
	note C_, 1
	volume_envelope 2, 7
	note C_, 1
	octave 4
	volume_envelope 6, 5
	note F_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 6, 5
	note G_, 1
	volume_envelope 2, 7
	note G_, 1
	volume_envelope 6, 5
	note C_, 1
	volume_envelope 2, 7
	note C_, 1
	volume_envelope 6, 5
	note F_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 6, 5
	note G_, 1
	volume_envelope 2, 7
	note G_, 1
	volume_envelope 6, 5
	note F_, 1
	volume_envelope 2, 7
	note F_, 1
	octave 5
	volume_envelope 6, 5
	note C_, 1
	volume_envelope 2, 7
	note C_, 1
	octave 4
	volume_envelope 6, 5
	note F_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 6, 5
	note G_, 1
	volume_envelope 2, 7
	note G_, 1
	volume_envelope 6, 5
	note C_, 1
	volume_envelope 2, 7
	note C_, 1
	volume_envelope 6, 5
	note F_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 6, 5
	note G_, 1
	volume_envelope 2, 7
	note G_, 1
	volume_envelope 6, 5
	note F_, 1
	volume_envelope 2, 7
	note F_, 1
	octave 5
	volume_envelope 6, 5
	note C_, 1
	volume_envelope 2, 7
	note C_, 1
	octave 4
	volume_envelope 6, 5
	note F_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 6, 5
	note G_, 1
	volume_envelope 2, 7
	note G_, 1
	volume_envelope 6, 5
	note C_, 1
	volume_envelope 2, 7
	note C_, 1
	volume_envelope 6, 5
	note F_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 6, 5
	note G_, 1
	volume_envelope 2, 7
	note G_, 1
	volume_envelope 6, 5
	note F_, 1
	volume_envelope 2, 7
	note F_, 1
	octave 5
	volume_envelope 6, 5
	note C_, 1
	volume_envelope 2, 7
	note C_, 1
	octave 4
	volume_envelope 6, 5
	note F_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 6, 5
	note G_, 1
	volume_envelope 2, 7
	note G_, 1
	volume_envelope 6, 5
	note C_, 1
	volume_envelope 2, 7
	note C_, 1
	volume_envelope 6, 5
	note F_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 6, 5
	note G_, 1
	volume_envelope 2, 7
	note G_, 1
	volume_envelope 6, 5
	note F_, 1
	volume_envelope 2, 7
	note F_, 1
	octave 5
	volume_envelope 6, 5
	note C_, 1
	volume_envelope 2, 7
	note C_, 1
	octave 4
	volume_envelope 6, 5
	note F_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 6, 5
	note G_, 1
	volume_envelope 2, 7
	note G_, 1
	volume_envelope 6, 5
	note C_, 1
	volume_envelope 2, 7
	note C_, 1
	volume_envelope 6, 5
	note F_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 6, 5
	note G_, 1
	volume_envelope 2, 7
	note G_, 1
	volume_envelope 6, 5
	note F_, 1
	volume_envelope 2, 7
	note F_, 1
	octave 5
	volume_envelope 6, 5
	note C_, 1
	volume_envelope 2, 7
	note C_, 1
	octave 4
	volume_envelope 6, 5
	note F_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 6, 5
	note G_, 1
	volume_envelope 2, 7
	note G_, 1
	volume_envelope 5, 5
	note C_, 1
	volume_envelope 2, 7
	note C_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note C_, 1
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note G_, 1
	octave 5
	volume_envelope 5, 5
	note C_, 1
	octave 4
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	octave 5
	volume_envelope 2, 7
	note C_, 1
	octave 4
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note C_, 1
	volume_envelope 2, 7
	note G_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note C_, 1
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note G_, 1
	octave 5
	volume_envelope 5, 5
	note C_, 1
	octave 4
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	octave 5
	volume_envelope 2, 7
	note C_, 1
	octave 4
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note C_, 1
	volume_envelope 2, 7
	note G_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note C_, 1
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note G_, 1
	octave 5
	volume_envelope 5, 5
	note C_, 1
	octave 4
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	octave 5
	volume_envelope 2, 7
	note C_, 1
	octave 4
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note C_, 1
	volume_envelope 2, 7
	note G_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note C_, 1
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note G_, 1
	octave 5
	volume_envelope 5, 5
	note C_, 1
	octave 4
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	octave 5
	volume_envelope 2, 7
	note C_, 1
	octave 4
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note C_, 1
	volume_envelope 2, 7
	note G_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note C_, 1
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note G_, 1
	octave 5
	volume_envelope 5, 5
	note C_, 1
	octave 4
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	octave 5
	volume_envelope 2, 7
	note C_, 1
	octave 4
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note C_, 1
	volume_envelope 2, 7
	note G_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note C_, 1
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note G_, 1
	octave 5
	volume_envelope 5, 5
	note C_, 1
	octave 4
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	octave 5
	volume_envelope 2, 7
	note C_, 1
	octave 4
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note C_, 1
	volume_envelope 2, 7
	note G_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note C_, 1
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note G_, 1
	octave 5
	volume_envelope 5, 5
	note C_, 1
	octave 4
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	octave 5
	volume_envelope 2, 7
	note C_, 1
	octave 4
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note C_, 1
	volume_envelope 2, 7
	note G_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note C_, 1
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note G_, 1
	octave 5
	volume_envelope 5, 5
	note C_, 1
	octave 4
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	octave 5
	volume_envelope 2, 7
	note C_, 1
	octave 4
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note C_, 1
	volume_envelope 2, 7
	note G_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note C_, 1
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note G_, 1
	octave 5
	volume_envelope 5, 5
	note C_, 1
	octave 4
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	octave 5
	volume_envelope 2, 7
	note C_, 1
	octave 4
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note C_, 1
	volume_envelope 2, 7
	note G_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note C_, 1
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note G_, 1
	octave 5
	volume_envelope 5, 5
	note C_, 1
	octave 4
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	octave 5
	volume_envelope 2, 7
	note C_, 1
	octave 4
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note C_, 1
	volume_envelope 2, 7
	note G_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note C_, 1
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note G_, 1
	octave 5
	volume_envelope 5, 5
	note C_, 1
	octave 4
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	octave 5
	volume_envelope 2, 7
	note C_, 1
	octave 4
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note C_, 1
	volume_envelope 2, 7
	note G_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note C_, 1
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note G_, 1
	octave 5
	volume_envelope 5, 5
	note C_, 1
	octave 4
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	octave 5
	volume_envelope 2, 7
	note C_, 1
	octave 4
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note C_, 1
	volume_envelope 2, 7
	note G_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note C_, 1
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note G_, 1
	octave 5
	volume_envelope 5, 5
	note C_, 1
	octave 4
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	octave 5
	volume_envelope 2, 7
	note C_, 1
	octave 4
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note C_, 1
	volume_envelope 2, 7
	note G_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note C_, 1
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note G_, 1
	octave 5
	volume_envelope 5, 5
	note C_, 1
	octave 4
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	octave 5
	volume_envelope 2, 7
	note C_, 1
	octave 4
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note C_, 1
	volume_envelope 2, 7
	note G_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note C_, 1
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note G_, 1
	octave 5
	volume_envelope 5, 5
	note C_, 1
	octave 4
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	octave 5
	volume_envelope 2, 7
	note C_, 1
	octave 4
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note C_, 1
	volume_envelope 2, 7
	note G_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note C_, 1
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note G_, 1
	octave 5
	volume_envelope 5, 5
	note C_, 1
	octave 4
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	octave 5
	volume_envelope 2, 7
	note C_, 1
	octave 4
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note C_, 1
	volume_envelope 2, 7
	note G_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note C_, 1
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note G_, 1
	octave 5
	volume_envelope 5, 5
	note C_, 1
	octave 4
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	octave 5
	volume_envelope 2, 7
	note C_, 1
	octave 4
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note C_, 1
	volume_envelope 2, 7
	note G_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note C_, 1
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note G_, 1
	octave 5
	volume_envelope 5, 5
	note C_, 1
	octave 4
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	octave 5
	volume_envelope 2, 7
	note C_, 1
	octave 4
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note C_, 1
	volume_envelope 2, 7
	note G_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note C_, 1
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note G_, 1
	octave 5
	volume_envelope 5, 5
	note C_, 1
	octave 4
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	octave 5
	volume_envelope 2, 7
	note C_, 1
	octave 4
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note C_, 1
	volume_envelope 2, 7
	note G_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note C_, 1
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note G_, 1
	octave 5
	volume_envelope 5, 5
	note C_, 1
	octave 4
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	octave 5
	volume_envelope 2, 7
	note C_, 1
	octave 4
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note C_, 1
	volume_envelope 2, 7
	note G_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note C_, 1
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note G_, 1
	octave 5
	volume_envelope 5, 5
	note C_, 1
	octave 4
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	octave 5
	volume_envelope 2, 7
	note C_, 1
	octave 4
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note C_, 1
	volume_envelope 2, 7
	note G_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note C_, 1
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note G_, 1
	octave 5
	volume_envelope 5, 5
	note C_, 1
	octave 4
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	octave 5
	volume_envelope 2, 7
	note C_, 1
	octave 4
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note C_, 1
	volume_envelope 2, 7
	note G_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note C_, 1
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note G_, 1
	octave 5
	volume_envelope 5, 5
	note C_, 1
	octave 4
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	octave 5
	volume_envelope 2, 7
	note C_, 1
	octave 4
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note C_, 1
	volume_envelope 2, 7
	note G_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note C_, 1
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	volume_envelope 2, 7
	note G_, 1
	octave 5
	volume_envelope 5, 5
	note C_, 1
	octave 4
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 5, 5
	note F_, 1
	octave 5
	volume_envelope 2, 7
	note C_, 1
	octave 4
	volume_envelope 5, 5
	note G_, 1
	volume_envelope 2, 7
	note F_, 1
	sound_jump mus_tcg_hallofhonor_2_mainloop1

mus_tcg_hallofhonor_3:
	gbs_switch 2
	note_type 4, 12, 0
	volume_envelope 12, 0
	octave 2
	stereo_panning TRUE, TRUE
	note_type 7, 12, 0
	volume_envelope 4, 0
	volume_envelope 4, 2
	rest 3
	volume_envelope 6, 2
	rest 14
	rest 14
	rest 14
	rest 14
mus_tcg_hallofhonor_3_mainloop1:
	octave 6
	octave 5
	note C_, 1
	rest 1
	note F_, 1
	rest 1
	note G_, 1
	rest 1
	note F_, 1
	rest 1
	octave 6
	note C_, 1
	rest 1
	octave 5
	note F_, 1
	rest 1
	note G_, 1
	rest 1
	note C_, 1
	rest 1
	note F_, 1
	rest 1
	note G_, 1
	rest 1
	note F_, 1
	rest 1
	octave 6
	note C_, 1
	rest 1
	octave 5
	note F_, 1
	rest 1
	note G_, 1
	rest 1
	note C_, 1
	rest 1
	note F_, 1
	rest 1
	note G_, 1
	rest 1
	note F_, 1
	rest 1
	octave 6
	note C_, 1
	rest 1
	octave 5
	note F_, 1
	rest 1
	note G_, 1
	rest 1
	note C_, 1
	rest 1
	note F_, 1
	rest 1
	note G_, 1
	rest 1
	note F_, 1
	rest 1
	octave 6
	note C_, 1
	rest 1
	octave 5
	note F_, 1
	rest 1
	note G_, 1
	rest 1
	note C_, 1
	rest 1
	note F_, 1
	rest 1
	note G_, 1
	rest 1
	note F_, 1
	rest 1
	octave 6
	note C_, 1
	rest 1
	octave 5
	note F_, 1
	rest 1
	note G_, 1
	rest 1
	note C_, 1
	rest 1
	note F_, 1
	rest 1
	note G_, 1
	rest 1
	note F_, 1
	rest 1
	octave 6
	note C_, 1
	rest 1
	octave 5
	note F_, 1
	rest 1
	note G_, 1
	rest 1
	note C_, 1
	rest 1
	note F_, 1
	rest 1
	note G_, 1
	rest 1
	note F_, 1
	rest 1
	octave 6
	note C_, 1
	rest 1
	octave 5
	note F_, 1
	rest 1
	note G_, 1
	rest 1
	note C_, 1
	rest 1
	note F_, 1
	rest 1
	note G_, 1
	rest 1
	note F_, 1
	rest 1
	octave 6
	note C_, 1
	rest 1
	octave 5
	note F_, 1
	volume_envelope 2, 2
	note_type 1, 2, 2
	note B_, 3
	octave 6
	note C_, 4
	note_type 7, 2, 2
	note C_, 15
	note C_, 8
	octave 5
	note B_, 2
	note A_, 2
	note G_, 6
	note C_, 10
	note C_, 12
	note_type 1, 2, 2
	note B_, 3
	octave 6
	note C_, 4
	note_type 7, 2, 2
	note C_, 15
	note C_, 6
	octave 5
	note B_, 2
	octave 6
	note C_, 2
	note D_, 2
	octave 5
	note_type 1, 2, 2
	note Fs, 3
	note G_, 4
	note_type 7, 2, 2
	note G_, 15
	note G_, 6
	note G_, 2
	note A_, 2
	note B_, 2
	note_type 1, 2, 2
	note B_, 3
	octave 6
	note C_, 4
	note_type 7, 2, 2
	note C_, 15
	note C_, 8
	octave 5
	note B_, 2
	note A_, 2
	note G_, 6
	note_type 1, 2, 2
	note B_, 3
	octave 6
	note C_, 4
	note_type 7, 2, 2
	note C_, 9
	note C_, 6
	octave 5
	note G_, 2
	octave 6
	note C_, 2
	note E_, 2
	note_type 1, 2, 2
	note E_, 3
	note F_, 4
	note_type 7, 2, 2
	note F_, 1
	note E_, 2
	note C_, 2
	note C_, 10
	note C_, 10
	note E_, 2
	note_type 1, 2, 2
	note E_, 3
	note F_, 4
	note_type 7, 2, 2
	note F_, 1
	note E_, 2
	note C_, 2
	note C_, 10
	note C_, 12
	note_type 1, 2, 2
	note Fs, 3
	note G_, 4
	note_type 7, 2, 2
	note G_, 15
	note G_, 8
	note F_, 2
	note E_, 2
	note F_, 2
	note E_, 2
	note C_, 2
	octave 5
	note G_, 10
	note G_, 10
	note E_, 2
	note F_, 2
	octave 6
	note C_, 2
	note C_, 12
	note C_, 10
	octave 5
	note E_, 2
	note F_, 2
	octave 6
	note C_, 2
	note C_, 12
	note C_, 12
	rest 3
	volume_envelope 6, 2
	sound_jump mus_tcg_hallofhonor_3_mainloop1

mus_tcg_hallofhonor_4:
	gbs_switch 3
	toggle_noise 0
	note_type 4
	volume_envelope 12, 0
	octave 1
	stereo_panning TRUE, TRUE
	sound_ret

	.align 4
	.global mus_tcg_hallofhonor_Header
mus_tcg_hallofhonor_Header:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte 0	@ Priority
	.byte 0	@ Reverb

	.int voicegroup000

	.int mus_tcg_hallofhonor_1
	.int mus_tcg_hallofhonor_2
	.int mus_tcg_hallofhonor_3
	.int mus_tcg_hallofhonor_4
