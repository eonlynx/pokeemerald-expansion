	.include "asm/macros/asm.inc"
	.include "asm/macros/gbs.inc"

	.section .rodata
	.align 2

mus_tcg_imakuniblack_1:
	gbs_switch 0
	tempo 256
	note_type 4, 12, 0
	volume_envelope 12, 0
	duty_cycle 2
	octave 1
	stereo_panning TRUE, TRUE
	duty_cycle 1
	volume_envelope 10, 0
	octave 3
	note_type 6, 10, 0
	rest 10
	note_type 1, 10, 0
	rest 15
	note Cs, 7
	rest 8
	rest 15
	note Cs, 7
	rest 8
	note_type 9, 10, 0
	rest 10
	note_type 3, 10, 0
	note Cs, 10
	note_type 6, 10, 0
	rest 10
	note_type 1, 10, 0
	rest 15
	note Cs, 7
	rest 8
	rest 15
	note Cs, 7
	rest 8
	note_type 9, 10, 0
	rest 10
	note_type 3, 10, 0
	note Cs, 10
	note_type 6, 10, 0
	rest 10
	note_type 1, 10, 0
	rest 15
	note Cs, 7
	rest 8
	rest 15
	note Cs, 7
	rest 8
	note_type 9, 10, 0
	rest 10
	note_type 3, 10, 0
	note Cs, 10
	note_type 6, 10, 0
	rest 10
	note_type 1, 10, 0
	rest 15
	note Cs, 7
	rest 8
	rest 15
	note Cs, 7
	rest 8
	note_type 9, 10, 0
	rest 10
	note_type 3, 10, 0
	note Cs, 10
	note_type 6, 10, 0
	rest 10
	note_type 1, 10, 0
	rest 15
	note Cs, 7
	rest 8
	rest 15
	note Cs, 7
	rest 8
	note_type 9, 10, 0
	rest 10
	note_type 3, 10, 0
	note Cs, 10
	note_type 6, 10, 0
	rest 10
	note_type 1, 10, 0
	rest 15
	note Cs, 7
	rest 8
	rest 15
	note Cs, 7
	rest 8
	note_type 9, 10, 0
	rest 10
	note_type 3, 10, 0
	note Cs, 10
	rest 10
	note_type 1, 10, 0
	note C_, 7
	rest 8
	note_type 3, 10, 0
	rest 10
	note_type 1, 10, 0
	note C_, 7
	rest 8
	rest 15
	note C_, 7
	rest 8
	note_type 3, 10, 0
	rest 10
	note_type 1, 10, 0
	note C_, 7
	rest 8
	rest 15
	note_type 3, 10, 0
	rest 10
	note C_, 10
	rest 10
	note_type 1, 10, 0
	note C_, 7
	rest 8
	note_type 3, 10, 0
	rest 10
	note_type 1, 10, 0
	note C_, 7
	rest 8
	rest 15
	note C_, 7
	rest 8
	note_type 3, 10, 0
	rest 10
	note_type 1, 10, 0
	note C_, 7
	rest 8
	rest 15
	note_type 3, 10, 0
	rest 10
	note C_, 10
	note_type 6, 10, 0
	rest 10
	note_type 1, 10, 0
	rest 15
	note Cs, 7
	rest 8
	rest 15
	note Cs, 7
	rest 8
	note_type 9, 10, 0
	rest 10
	note_type 3, 10, 0
	note Cs, 10
	note_type 6, 10, 0
	rest 10
	note_type 1, 10, 0
	rest 15
	note Cs, 7
	rest 8
	rest 15
	note Cs, 7
	rest 8
	note_type 9, 10, 0
	rest 10
	note_type 3, 10, 0
	note Cs, 10
	note_type 1, 10, 0
	octave 2
	note F_, 15
	note F_, 7
	octave 3
	note F_, 8
	note Ds, 7
	rest 8
	rest 15
	note Gs, 7
	note A_, 8
	note F_, 7
	note Ds, 8
	note_type 3, 10, 0
	rest 10
	note_type 1, 10, 0
	octave 2
	note Ds, 15
	note Ds, 7
	octave 3
	note Ds, 8
	note Cs, 7
	rest 8
	rest 15
	note Fs, 7
	note G_, 8
	note Ds, 7
	note Cs, 8
	note_type 3, 10, 0
	rest 10
	note_type 1, 10, 0
	note D_, 7
	rest 8
	rest 15
	rest 15
	note D_, 7
	rest 8
	rest 15
	rest 15
	note D_, 7
	rest 8
	rest 15
	rest 15
	note D_, 7
	rest 8
	rest 15
	rest 15
	note D_, 7
	rest 8
	rest 15
	note D_, 15
	note D_, 7
	rest 8
	sound_ret

mus_tcg_imakuniblack_2:
	gbs_switch 1
	note_type 4, 12, 0
	volume_envelope 12, 0
	duty_cycle 2
	octave 1
	stereo_panning TRUE, TRUE
	note_type 3, 12, 0
	volume_envelope 10, 0
mus_tcg_imakuniblack_2_mainloop1:
	rest 10
	rest 10
	rest 10
	rest 10
	rest 10
	rest 10
	rest 10
	rest 10
	rest 10
	rest 10
	rest 10
	rest 10
	rest 10
	rest 10
	rest 10
	rest 10
	note_type 1, 10, 0
	octave 4
	note Cs, 7
	rest 15
	note Cs, 3
	note D_, 2
	note Cs, 3
	octave 3
	note As, 15
	note B_, 15
	octave 4
	note D_, 7
	rest 8
	note_type 5, 10, 0
	rest 9
	note_type 1, 10, 0
	rest 15
	rest 15
	note D_, 7
	rest 8
	note E_, 7
	rest 8
	note F_, 15
	note F_, 7
	note E_, 3
	note F_, 2
	note E_, 3
	note D_, 7
	rest 8
	note Cs, 7
	rest 8
	note D_, 15
	octave 3
	note B_, 7
	rest 8
	note G_, 7
	rest 8
	note_type 9, 10, 0
	note F_, 10
	note_type 1, 10, 0
	note F_, 7
	rest 8
	note_type 9, 10, 0
	rest 10
	note_type 1, 10, 0
	octave 4
	note Cs, 7
	rest 15
	note Cs, 3
	note D_, 2
	note Cs, 3
	octave 3
	note As, 15
	note B_, 15
	octave 4
	note D_, 7
	rest 8
	note_type 5, 10, 0
	rest 9
	note_type 1, 10, 0
	rest 15
	rest 15
	note D_, 7
	rest 8
	note E_, 7
	rest 8
	note F_, 15
	note F_, 7
	note E_, 3
	note F_, 2
	note E_, 3
	note D_, 7
	rest 8
	note Cs, 7
	rest 8
	note D_, 7
	rest 8
	octave 3
	note G_, 7
	rest 8
	octave 4
	note G_, 7
	rest 8
	note_type 9, 10, 0
	note F_, 10
	note_type 1, 10, 0
	note F_, 7
	rest 8
	note_type 9, 10, 0
	rest 10
	note_type 1, 10, 0
	note E_, 7
	rest 15
	note E_, 3
	note C_, 2
	note E_, 3
	note C_, 15
	octave 3
	note Gs, 15
	note A_, 7
	rest 8
	note_type 3, 10, 0
	rest 15
	note_type 1, 10, 0
	rest 15
	rest 15
	octave 4
	note E_, 7
	rest 8
	note Fs, 7
	rest 8
	note G_, 15
	note G_, 7
	note Fs, 3
	note G_, 2
	note Fs, 3
	note E_, 7
	rest 8
	note Ds, 7
	rest 8
	note E_, 15
	note C_, 7
	rest 8
	octave 3
	note Gs, 7
	rest 8
	note_type 7, 10, 0
	note Fs, 15
	note_type 9, 10, 0
	rest 10
	note_type 1, 10, 0
	octave 4
	note Cs, 7
	rest 15
	note Cs, 3
	note D_, 2
	note Cs, 3
	octave 3
	note As, 15
	note B_, 15
	octave 4
	note D_, 7
	rest 8
	note_type 5, 10, 0
	rest 9
	note_type 1, 10, 0
	rest 15
	rest 15
	note D_, 7
	rest 8
	note E_, 7
	rest 8
	note F_, 15
	note F_, 7
	note E_, 3
	note F_, 2
	note E_, 3
	note D_, 7
	rest 8
	note Cs, 7
	rest 8
	note D_, 7
	rest 8
	octave 3
	note G_, 7
	rest 8
	octave 4
	note G_, 7
	rest 8
	note_type 9, 10, 0
	note F_, 10
	note_type 1, 10, 0
	note F_, 7
	rest 8
	note_type 9, 10, 0
	rest 10
	octave 3
	note_type 1, 10, 0
	note F_, 7
	rest 8
	note B_, 7
	octave 4
	note C_, 8
	octave 3
	note Gs, 7
	note A_, 8
	note F_, 7
	rest 8
	note B_, 7
	octave 4
	note C_, 8
	octave 3
	note Gs, 7
	note A_, 8
	note_type 3, 10, 0
	note F_, 10
	note_type 1, 10, 0
	note Ds, 7
	rest 8
	note A_, 7
	note As, 8
	note Fs, 7
	note G_, 8
	note Ds, 7
	rest 8
	note A_, 7
	note As, 8
	note Fs, 7
	note G_, 8
	note_type 3, 10, 0
	note Ds, 10
	note_type 1, 10, 0
	note D_, 7
	octave 2
	note A_, 8
	note D_, 7
	note A_, 8
	note D_, 7
	note A_, 8
	octave 3
	note D_, 7
	octave 2
	note A_, 8
	note D_, 7
	note A_, 8
	note D_, 7
	note A_, 8
	octave 3
	note D_, 7
	octave 2
	note A_, 8
	note D_, 7
	note A_, 8
	note D_, 7
	note A_, 8
	octave 3
	note D_, 7
	octave 2
	note A_, 8
	note D_, 7
	note A_, 8
	note D_, 7
	note A_, 8
	octave 3
	note D_, 7
	octave 2
	note A_, 8
	note D_, 7
	note A_, 8
	note_type 3, 10, 0
	note D_, 10
	sound_jump mus_tcg_imakuniblack_2_mainloop1

mus_tcg_imakuniblack_3:
	gbs_switch 2
	note_type 4, 12, 0
	volume_envelope 12, 0
	octave 2
	stereo_panning TRUE, TRUE
	volume_envelope 2, 0
	volume_envelope 2, 1
mus_tcg_imakuniblack_3_mainloop1:
	note_type 3, 2, 1
	note G_, 5
	rest 5
	octave 3
	note_type 1, 2, 1
	note G_, 7
	rest 8
	note_type 3, 2, 1
	note Cs, 5
	note D_, 5
	octave 4
	note_type 1, 2, 1
	note D_, 7
	rest 8
	rest 15
	note D_, 7
	rest 8
	note_type 3, 2, 1
	rest 5
	octave 2
	note G_, 5
	octave 3
	note_type 1, 2, 1
	note G_, 7
	rest 8
	note_type 3, 2, 1
	note Cs, 5
	note D_, 5
	rest 5
	octave 4
	note_type 1, 2, 1
	note D_, 15
	note D_, 7
	octave 5
	note G_, 3
	octave 4
	note G_, 2
	octave 3
	note G_, 3
	note_type 3, 2, 1
	octave 2
	note G_, 5
	rest 5
	octave 3
	note_type 1, 2, 1
	note G_, 7
	rest 8
	note_type 3, 2, 1
	note Cs, 5
	note D_, 5
	octave 4
	note_type 1, 2, 1
	note D_, 7
	rest 8
	rest 15
	note D_, 7
	rest 8
	note_type 3, 2, 1
	rest 5
	octave 2
	note G_, 5
	octave 3
	note_type 1, 2, 1
	note G_, 7
	rest 8
	note_type 3, 2, 1
	note Cs, 5
	note D_, 5
	rest 5
	octave 4
	note D_, 10
	octave 2
	note G_, 5
	rest 5
	octave 3
	note_type 1, 2, 1
	note G_, 7
	rest 8
	note_type 3, 2, 1
	note Cs, 5
	note D_, 5
	octave 4
	note_type 1, 2, 1
	note D_, 7
	rest 8
	rest 15
	note D_, 7
	rest 8
	note_type 3, 2, 1
	rest 5
	octave 2
	note G_, 5
	octave 3
	note_type 1, 2, 1
	note G_, 7
	rest 8
	note_type 3, 2, 1
	note Cs, 5
	note D_, 5
	rest 5
	octave 4
	note D_, 10
	octave 2
	note G_, 5
	rest 5
	octave 3
	note_type 1, 2, 1
	note G_, 7
	rest 8
	note_type 3, 2, 1
	note Cs, 5
	note D_, 5
	octave 4
	note_type 1, 2, 1
	note D_, 7
	rest 8
	rest 15
	note D_, 7
	rest 8
	note_type 3, 2, 1
	rest 5
	octave 2
	note G_, 5
	octave 3
	note_type 1, 2, 1
	note G_, 7
	rest 8
	note_type 3, 2, 1
	note Cs, 5
	note D_, 5
	rest 5
	octave 4
	note D_, 10
	octave 2
	note G_, 5
	rest 5
	octave 3
	note_type 1, 2, 1
	note G_, 7
	rest 8
	note_type 3, 2, 1
	note Cs, 5
	note D_, 5
	octave 4
	note_type 1, 2, 1
	note D_, 7
	rest 8
	rest 15
	note D_, 7
	rest 8
	note_type 3, 2, 1
	rest 5
	octave 2
	note G_, 5
	octave 3
	note_type 1, 2, 1
	note G_, 7
	rest 8
	note_type 3, 2, 1
	note Cs, 5
	note D_, 5
	rest 5
	octave 4
	note D_, 10
	octave 2
	note G_, 5
	rest 5
	octave 3
	note_type 1, 2, 1
	note G_, 7
	rest 8
	note_type 3, 2, 1
	note Cs, 5
	note D_, 5
	octave 4
	note_type 1, 2, 1
	note D_, 7
	rest 8
	rest 15
	note D_, 7
	rest 8
	note_type 3, 2, 1
	rest 5
	octave 2
	note G_, 5
	octave 3
	note_type 1, 2, 1
	note G_, 7
	rest 8
	note_type 3, 2, 1
	note Cs, 5
	note D_, 5
	rest 5
	octave 4
	note D_, 10
	octave 3
	note C_, 5
	rest 5
	octave 4
	note_type 1, 2, 1
	note E_, 7
	rest 8
	octave 3
	note_type 3, 2, 1
	note Gs, 5
	note A_, 5
	octave 4
	note_type 1, 2, 1
	note Ds, 7
	rest 8
	rest 15
	note Ds, 7
	rest 8
	note_type 3, 2, 1
	rest 5
	octave 3
	note C_, 5
	octave 4
	note_type 1, 2, 1
	note E_, 7
	rest 8
	octave 3
	note_type 3, 2, 1
	note Gs, 5
	note A_, 5
	rest 5
	octave 4
	note Ds, 10
	octave 3
	note C_, 5
	rest 5
	octave 4
	note_type 1, 2, 1
	note E_, 7
	rest 8
	octave 3
	note_type 3, 2, 1
	note Gs, 5
	note A_, 5
	octave 4
	note_type 1, 2, 1
	note Ds, 7
	rest 8
	rest 15
	note Ds, 7
	rest 8
	note_type 3, 2, 1
	rest 5
	octave 3
	note C_, 5
	octave 4
	note_type 1, 2, 1
	note E_, 7
	rest 8
	octave 3
	note_type 3, 2, 1
	note Gs, 5
	note A_, 5
	rest 5
	octave 4
	note Ds, 10
	octave 2
	note G_, 5
	rest 5
	octave 3
	note_type 1, 2, 1
	note G_, 7
	rest 8
	note_type 3, 2, 1
	note Cs, 5
	note D_, 5
	octave 4
	note_type 1, 2, 1
	note D_, 7
	rest 8
	rest 15
	note D_, 7
	rest 8
	note_type 3, 2, 1
	rest 5
	octave 2
	note G_, 5
	octave 3
	note_type 1, 2, 1
	note G_, 7
	rest 8
	note_type 3, 2, 1
	note Cs, 5
	note D_, 5
	rest 5
	octave 4
	note D_, 10
	octave 2
	note G_, 5
	rest 5
	octave 3
	note_type 1, 2, 1
	note G_, 7
	rest 8
	note_type 3, 2, 1
	note Cs, 5
	note D_, 5
	octave 4
	note_type 1, 2, 1
	note D_, 7
	rest 8
	rest 15
	note D_, 7
	rest 8
	note_type 3, 2, 1
	rest 5
	octave 2
	note G_, 5
	octave 3
	note_type 1, 2, 1
	note G_, 7
	rest 8
	note_type 3, 2, 1
	note Cs, 5
	note D_, 5
	rest 5
	octave 4
	note D_, 10
	note_type 1, 2, 1
	octave 2
	note F_, 15
	note F_, 7
	octave 3
	note F_, 8
	note Ds, 7
	rest 8
	note F_, 7
	rest 8
	note Gs, 7
	note A_, 8
	note F_, 7
	note Ds, 8
	note_type 3, 2, 1
	note F_, 10
	note_type 1, 2, 1
	octave 2
	note Ds, 15
	note Ds, 7
	octave 3
	note Ds, 8
	note Cs, 7
	rest 8
	note Ds, 7
	rest 8
	note Fs, 7
	note G_, 8
	note Ds, 7
	note Cs, 8
	note_type 3, 2, 1
	note Ds, 10
	note_type 1, 2, 1
	octave 4
	note C_, 7
	rest 8
	octave 2
	note D_, 7
	rest 8
	note D_, 7
	rest 8
	octave 4
	note C_, 7
	rest 8
	octave 2
	note D_, 7
	rest 8
	note D_, 7
	rest 8
	octave 4
	note C_, 7
	rest 8
	octave 2
	note D_, 7
	rest 8
	note D_, 7
	rest 8
	octave 4
	note C_, 7
	rest 8
	octave 2
	note D_, 7
	rest 8
	note D_, 7
	rest 8
	octave 4
	note C_, 7
	rest 8
	octave 2
	note D_, 7
	rest 8
	octave 4
	note C_, 15
	note C_, 7
	octave 5
	note G_, 3
	octave 4
	note G_, 2
	octave 3
	note G_, 3
	note_type 8, 2, 1
	sound_jump mus_tcg_imakuniblack_3_mainloop1

mus_tcg_imakuniblack_4:
	gbs_switch 3
	toggle_noise 0
	note_type 4
	volume_envelope 12, 0
	octave 1
	stereo_panning TRUE, TRUE
	note_type 1
	drum_note 1, 15
	drum_note 7, 7
	drum_note 1, 8
	drum_note 3, 15
	drum_note 1, 15
	drum_note 7, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 7, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 7, 15
	drum_note 1, 15
	drum_note 3, 15
	drum_note 9, 15
	drum_note 1, 7
	drum_note 7, 8
	drum_note 3, 15
	drum_note 3, 15
	drum_note 7, 7
	drum_note 3, 8
	drum_note 1, 15
	drum_note 7, 7
	drum_note 1, 8
	drum_note 3, 15
	drum_note 1, 15
	drum_note 7, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 7, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 7, 15
	drum_note 1, 15
	drum_note 3, 15
	drum_note 9, 15
	drum_note 1, 7
	drum_note 7, 8
	drum_note 3, 15
	drum_note 3, 15
	drum_note 7, 7
	drum_note 3, 8
	drum_note 1, 15
	drum_note 7, 7
	drum_note 1, 8
	drum_note 3, 15
	drum_note 1, 15
	drum_note 7, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 7, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 7, 15
	drum_note 1, 15
	drum_note 3, 15
	drum_note 9, 15
	drum_note 1, 7
	drum_note 7, 8
	drum_note 3, 15
	drum_note 3, 15
	drum_note 7, 7
	drum_note 3, 8
	drum_note 1, 15
	drum_note 7, 7
	drum_note 1, 8
	drum_note 3, 15
	drum_note 1, 15
	drum_note 7, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 7, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 7, 15
	drum_note 1, 15
	drum_note 3, 15
	drum_note 9, 15
	drum_note 1, 7
	drum_note 7, 8
	drum_note 3, 15
	drum_note 3, 15
	drum_note 7, 7
	drum_note 3, 8
	drum_note 1, 15
	drum_note 7, 7
	drum_note 1, 8
	drum_note 3, 15
	drum_note 1, 15
	drum_note 7, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 7, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 7, 15
	drum_note 1, 15
	drum_note 3, 15
	drum_note 9, 15
	drum_note 1, 7
	drum_note 7, 8
	drum_note 3, 15
	drum_note 3, 15
	drum_note 7, 7
	drum_note 3, 8
	drum_note 1, 15
	drum_note 7, 7
	drum_note 1, 8
	drum_note 3, 15
	drum_note 1, 15
	drum_note 7, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 7, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 7, 15
	drum_note 1, 15
	drum_note 3, 15
	drum_note 9, 15
	drum_note 1, 7
	drum_note 7, 8
	drum_note 3, 15
	drum_note 3, 15
	drum_note 7, 7
	drum_note 3, 8
	drum_note 1, 15
	drum_note 7, 7
	drum_note 1, 8
	drum_note 3, 15
	drum_note 1, 15
	drum_note 7, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 7, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 7, 15
	drum_note 1, 15
	drum_note 3, 15
	drum_note 9, 15
	drum_note 1, 7
	drum_note 7, 8
	drum_note 3, 15
	drum_note 3, 15
	drum_note 7, 7
	drum_note 3, 8
	drum_note 1, 15
	drum_note 7, 7
	drum_note 1, 8
	drum_note 3, 15
	drum_note 1, 15
	drum_note 7, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 7, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 7, 15
	drum_note 1, 15
	drum_note 3, 15
	drum_note 9, 15
	drum_note 1, 7
	drum_note 7, 8
	drum_note 3, 15
	drum_note 3, 15
	drum_note 7, 7
	drum_note 3, 8
	drum_note 1, 15
	drum_note 7, 7
	drum_note 1, 8
	drum_note 3, 15
	drum_note 1, 15
	drum_note 7, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 7, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 7, 15
	drum_note 1, 15
	drum_note 3, 15
	drum_note 9, 15
	drum_note 1, 7
	drum_note 7, 8
	drum_note 3, 15
	drum_note 3, 15
	drum_note 7, 7
	drum_note 3, 8
	drum_note 1, 15
	drum_note 7, 7
	drum_note 1, 8
	drum_note 3, 15
	drum_note 1, 15
	drum_note 7, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 7, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 7, 15
	drum_note 1, 15
	drum_note 3, 15
	drum_note 9, 15
	drum_note 1, 7
	drum_note 7, 8
	drum_note 3, 15
	drum_note 3, 15
	drum_note 7, 7
	drum_note 3, 8
	note_type 11
	drum_note 12, 2
	note_type 1
	drum_note 3, 8
	drum_note 3, 15
	drum_note 3, 15
	drum_note 3, 7
	drum_note 3, 8
	drum_note 3, 7
	drum_note 3, 8
	note_type 3
	drum_note 12, 10
	note_type 11
	drum_note 12, 2
	note_type 1
	drum_note 3, 8
	drum_note 3, 15
	drum_note 3, 15
	drum_note 3, 7
	drum_note 3, 8
	drum_note 3, 7
	drum_note 3, 8
	note_type 3
	drum_note 12, 10
	note_type 1
	drum_note 3, 15
	drum_note 7, 7
	drum_note 3, 8
	drum_note 9, 15
	drum_note 3, 15
	drum_note 7, 7
	drum_note 3, 8
	drum_note 9, 15
	drum_note 3, 15
	drum_note 7, 7
	drum_note 3, 8
	drum_note 9, 15
	drum_note 3, 15
	drum_note 7, 7
	drum_note 3, 8
	drum_note 9, 15
	drum_note 3, 15
	drum_note 7, 4
	drum_note 7, 4
	drum_note 3, 7
	drum_note 3, 15
	drum_note 3, 15
	sound_ret

	.align 4
	.global mus_tcg_imakuniblack_Header
mus_tcg_imakuniblack_Header:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte 0	@ Priority
	.byte 0	@ Reverb

	.int voicegroup000

	.int mus_tcg_imakuniblack_1
	.int mus_tcg_imakuniblack_2
	.int mus_tcg_imakuniblack_3
	.int mus_tcg_imakuniblack_4
