	.include "asm/macros/asm.inc"
	.include "asm/macros/gbs.inc"

	.section .rodata
	.align 2

mus_tcg_pokemondome_1:
	gbs_switch 0
	tempo 256
	note_type 4, 12, 0
	volume_envelope 12, 0
	duty_cycle 2
	octave 1
	stereo_panning TRUE, TRUE
	note_type 7, 12, 0
	duty_cycle 0
	volume_envelope 8, 0
	note_type 1, 8, 0
	note B_, 5
	octave 2
	note C_, 5
	note D_, 4
	note E_, 5
	note F_, 5
	note G_, 4
	note E_, 5
	note F_, 5
	note G_, 4
	note A_, 5
	note B_, 5
	octave 3
	note C_, 4
	octave 2
	note A_, 5
	note B_, 5
	octave 3
	note C_, 4
	note D_, 5
	note E_, 5
	note F_, 4
	note D_, 5
	note E_, 5
	note F_, 4
	note G_, 5
	note A_, 5
	note B_, 4
mus_tcg_pokemondome_1_mainloop1:
	duty_cycle 1
	volume_envelope 7, 0
	note E_, 11
	volume_envelope 3, 7
	note E_, 3
	volume_envelope 7, 0
	note E_, 11
	volume_envelope 3, 7
	note E_, 10
	rest 7
	volume_envelope 7, 0
	note E_, 4
	volume_envelope 3, 7
	note E_, 3
	volume_envelope 7, 0
	note E_, 4
	volume_envelope 3, 7
	note E_, 3
	volume_envelope 7, 0
	note E_, 11
	volume_envelope 3, 7
	note E_, 3
	volume_envelope 7, 0
	note E_, 11
	volume_envelope 3, 7
	note E_, 10
	note_type 7, 3, 7
	rest 3
	note_type 1, 3, 7
	volume_envelope 7, 0
	note F_, 11
	volume_envelope 3, 7
	note F_, 3
	volume_envelope 7, 0
	note F_, 11
	volume_envelope 3, 7
	note F_, 10
	rest 7
	volume_envelope 7, 0
	note F_, 4
	volume_envelope 3, 7
	note F_, 3
	volume_envelope 7, 0
	note F_, 4
	volume_envelope 3, 7
	note F_, 3
	volume_envelope 7, 0
	note F_, 11
	volume_envelope 3, 7
	note F_, 3
	volume_envelope 7, 0
	note F_, 11
	volume_envelope 3, 7
	note F_, 3
	note_type 7, 3, 7
	rest 4
	volume_envelope 7, 0
	note_type 1, 7, 0
	note G_, 11
	volume_envelope 3, 7
	note G_, 3
	volume_envelope 7, 0
	note G_, 11
	volume_envelope 3, 7
	note G_, 10
	rest 7
	volume_envelope 7, 0
	note G_, 4
	volume_envelope 3, 7
	note G_, 3
	volume_envelope 7, 0
	note G_, 4
	volume_envelope 3, 7
	note G_, 3
	volume_envelope 7, 0
	note G_, 11
	volume_envelope 3, 7
	note G_, 3
	volume_envelope 7, 0
	note G_, 11
	volume_envelope 3, 7
	note G_, 10
	note_type 7, 3, 7
	rest 3
	note_type 1, 3, 7
	volume_envelope 7, 0
	note F_, 11
	volume_envelope 3, 7
	note F_, 3
	volume_envelope 7, 0
	note F_, 11
	volume_envelope 3, 7
	note F_, 10
	rest 7
	volume_envelope 7, 0
	note F_, 4
	volume_envelope 3, 7
	note F_, 3
	volume_envelope 7, 0
	note F_, 4
	volume_envelope 3, 7
	note F_, 3
	volume_envelope 7, 0
	note F_, 11
	volume_envelope 3, 7
	note F_, 3
	volume_envelope 7, 0
	note F_, 11
	volume_envelope 3, 7
	note F_, 3
	duty_cycle 0
	volume_envelope 8, 0
	octave 2
	note G_, 4
	note A_, 3
	note B_, 4
	octave 3
	note C_, 3
	note D_, 4
	note E_, 3
	note F_, 4
	note Fs, 3
	note_type 7, 8, 0
	note G_, 10
	note F_, 1
	rest 1
	note E_, 1
	volume_envelope 2, 7
	note E_, 1
	rest 1
	volume_envelope 7, 0
	note G_, 1
	note G_, 10
	note A_, 2
	note B_, 2
	note G_, 2
	octave 4
	note C_, 10
	rest 2
	octave 3
	note A_, 3
	rest 1
	note Gs, 10
	note As, 1
	rest 1
	note Gs, 3
	rest 1
	note G_, 8
	octave 4
	note C_, 4
	octave 3
	note E_, 4
	note Fs, 8
	note Fs, 4
	note Fs, 3
	note_type 1, 7, 0
	note Fs, 5
	rest 2
	note_type 7, 7, 0
	note F_, 14
	rest 2
	octave 2
	note G_, 1
	note A_, 1
	note B_, 1
	octave 3
	note C_, 1
	note D_, 1
	octave 2
	note B_, 1
	octave 3
	note C_, 1
	note D_, 1
	note E_, 1
	note C_, 1
	note D_, 1
	note E_, 1
	note F_, 1
	note F_, 1
	note A_, 1
	note B_, 1
	duty_cycle 1
	volume_envelope 7, -7
	note_type 1, 7, -7
	note F_, 5
	note C_, 5
	octave 2
	note A_, 4
	octave 3
	note C_, 5
	octave 2
	note A_, 5
	note F_, 4
	octave 3
	note F_, 5
	note C_, 5
	octave 2
	note A_, 4
	octave 3
	note C_, 5
	octave 2
	note A_, 5
	note F_, 4
	octave 3
	note F_, 5
	note C_, 5
	octave 2
	note A_, 4
	octave 3
	note C_, 5
	octave 2
	note A_, 5
	note F_, 4
	octave 3
	note F_, 5
	note C_, 5
	octave 2
	note A_, 4
	octave 3
	note C_, 5
	octave 2
	note A_, 5
	note F_, 4
	octave 3
	note Gs, 5
	note F_, 5
	note C_, 4
	note F_, 5
	note C_, 5
	octave 2
	note Gs, 4
	octave 3
	note Gs, 5
	note F_, 5
	note C_, 4
	note F_, 5
	note C_, 5
	octave 2
	note Gs, 4
	octave 3
	note Gs, 5
	note F_, 5
	note C_, 4
	note F_, 5
	note C_, 5
	octave 2
	note Gs, 4
	octave 3
	note Gs, 5
	note F_, 5
	note C_, 4
	note F_, 5
	note C_, 5
	octave 2
	note Gs, 4
	octave 3
	octave 4
	note D_, 5
	octave 3
	note B_, 5
	note G_, 4
	note B_, 5
	note G_, 5
	note D_, 4
	octave 4
	note D_, 5
	octave 3
	note B_, 5
	note G_, 4
	note B_, 5
	note G_, 5
	note D_, 4
	octave 4
	note D_, 5
	octave 3
	note B_, 5
	note G_, 4
	note B_, 5
	note G_, 5
	note D_, 4
	octave 4
	note D_, 5
	octave 3
	note B_, 5
	note G_, 4
	note B_, 5
	note G_, 5
	note D_, 4
	octave 4
	note Cs, 5
	octave 3
	note As, 5
	note G_, 4
	note As, 5
	note G_, 5
	note E_, 4
	octave 4
	note Cs, 5
	octave 3
	note As, 5
	note G_, 4
	note As, 5
	note G_, 5
	note E_, 4
	octave 4
	note Cs, 5
	octave 3
	note As, 5
	note G_, 4
	note As, 5
	note G_, 5
	note E_, 4
	octave 4
	note Cs, 5
	octave 3
	note Cs, 5
	note E_, 4
	note G_, 5
	note As, 5
	octave 4
	note Cs, 4
	duty_cycle 0
	volume_envelope 8, 0
	note_type 7, 8, 0
	note C_, 1
	volume_envelope 2, 7
	note C_, 1
	rest 1
	volume_envelope 7, 0
	octave 3
	note F_, 1
	note A_, 8
	octave 4
	note E_, 1
	volume_envelope 2, 7
	note E_, 1
	rest 1
	volume_envelope 7, 0
	note D_, 1
	note C_, 1
	volume_envelope 2, 7
	note C_, 1
	rest 1
	volume_envelope 7, 0
	octave 3
	note F_, 1
	note A_, 8
	octave 4
	note E_, 1
	volume_envelope 2, 7
	note E_, 1
	rest 1
	volume_envelope 7, 0
	note D_, 1
	note C_, 1
	volume_envelope 2, 7
	note C_, 1
	rest 1
	octave 3
	volume_envelope 7, 0
	note F_, 1
	note Gs, 12
	note C_, 1
	octave 2
	note F_, 1
	note Gs, 1
	octave 3
	note C_, 1
	note F_, 1
	octave 2
	note Gs, 1
	octave 3
	note C_, 1
	note F_, 1
	note Gs, 1
	note C_, 1
	note F_, 1
	note Gs, 1
	octave 4
	note C_, 1
	octave 3
	note F_, 1
	note Gs, 1
	note B_, 1
	sound_jump mus_tcg_pokemondome_1_mainloop1

mus_tcg_pokemondome_2:
	gbs_switch 1
	note_type 4, 12, 0
	volume_envelope 12, 0
	duty_cycle 2
	octave 1
	stereo_panning TRUE, TRUE
	note_type 7, 12, 0
	octave 2
	duty_cycle 0
	volume_envelope 10, 0
	note_type 1, 10, 0
	note G_, 5
	note A_, 5
	note B_, 4
	octave 3
	note C_, 5
	note D_, 5
	note E_, 4
	note C_, 5
	note D_, 5
	note E_, 4
	note F_, 5
	note G_, 5
	note A_, 4
	note F_, 5
	note G_, 5
	note A_, 4
	note B_, 5
	octave 4
	note C_, 5
	note D_, 4
	octave 3
	note B_, 5
	octave 4
	note C_, 5
	note D_, 4
	note E_, 5
	note F_, 5
	note G_, 4
	duty_cycle 1
	volume_envelope 8, 0
	octave 3
	note C_, 11
	volume_envelope 3, 7
	note C_, 3
	volume_envelope 8, 0
	note C_, 11
	volume_envelope 3, 7
	note C_, 10
	rest 7
	volume_envelope 8, 0
	note C_, 4
	volume_envelope 3, 7
	note C_, 3
	volume_envelope 8, 0
	note C_, 4
	volume_envelope 3, 7
	note C_, 3
	volume_envelope 8, 0
	note C_, 11
	volume_envelope 3, 7
	note C_, 3
	volume_envelope 8, 0
	note C_, 11
	volume_envelope 3, 7
	note C_, 10
	note_type 7, 3, 7
	rest 3
	volume_envelope 8, 0
	note_type 1, 8, 0
	note D_, 11
	volume_envelope 3, 7
	note D_, 3
	volume_envelope 8, 0
	note D_, 11
	volume_envelope 3, 7
	note D_, 10
	rest 7
	volume_envelope 8, 0
	note D_, 4
	volume_envelope 3, 7
	note D_, 3
	volume_envelope 8, 0
	note D_, 4
	volume_envelope 3, 7
	note D_, 3
	volume_envelope 8, 0
	note D_, 11
	volume_envelope 3, 7
	note D_, 3
	volume_envelope 8, 0
	note D_, 11
	volume_envelope 3, 7
	note D_, 3
mus_tcg_pokemondome_2_mainloop1:
	note_type 7, 3, 7
	volume_envelope 10, 4
	octave 2
	note G_, 4
	octave 3
	volume_envelope 8, 0
	note_type 1, 8, 0
	note E_, 11
	volume_envelope 3, 7
	note E_, 3
	volume_envelope 8, 0
	note E_, 11
	volume_envelope 3, 7
	note E_, 10
	rest 7
	volume_envelope 8, 0
	note E_, 4
	volume_envelope 3, 7
	note E_, 3
	volume_envelope 8, 0
	note E_, 4
	volume_envelope 3, 7
	note E_, 3
	volume_envelope 8, 0
	note E_, 11
	volume_envelope 3, 7
	note E_, 3
	volume_envelope 8, 0
	note E_, 11
	volume_envelope 3, 7
	note E_, 10
	note_type 7, 3, 7
	rest 3
	volume_envelope 8, 0
	note_type 1, 8, 0
	note D_, 11
	volume_envelope 3, 7
	note D_, 3
	volume_envelope 8, 0
	note D_, 11
	volume_envelope 3, 7
	note D_, 10
	rest 7
	volume_envelope 8, 0
	note D_, 4
	volume_envelope 3, 7
	note D_, 3
	volume_envelope 8, 0
	note D_, 4
	volume_envelope 3, 7
	note D_, 3
	volume_envelope 8, 0
	note D_, 11
	volume_envelope 3, 7
	note D_, 3
	volume_envelope 8, 0
	note D_, 11
	volume_envelope 3, 7
	note D_, 3
	duty_cycle 0
	volume_envelope 10, 0
	octave 2
	note B_, 4
	octave 3
	note C_, 3
	note D_, 4
	note E_, 3
	note F_, 4
	note G_, 3
	note A_, 4
	note B_, 3
	note_type 7, 10, 0
	octave 4
	note C_, 12
	octave 3
	note G_, 1
	volume_envelope 3, 7
	note G_, 1
	rest 1
	octave 4
	volume_envelope 10, 0
	note C_, 1
	note D_, 10
	volume_envelope 3, 7
	note D_, 2
	volume_envelope 10, 0
	note G_, 3
	volume_envelope 3, 7
	note G_, 1
	volume_envelope 10, 0
	note F_, 10
	volume_envelope 3, 7
	note F_, 2
	volume_envelope 10, 0
	note C_, 3
	volume_envelope 3, 7
	note C_, 1
	volume_envelope 10, 0
	note F_, 10
	note E_, 1
	volume_envelope 3, 7
	note E_, 1
	volume_envelope 10, 0
	note D_, 3
	volume_envelope 3, 7
	note D_, 1
	volume_envelope 10, 0
	note E_, 12
	octave 3
	note G_, 1
	volume_envelope 3, 7
	note G_, 1
	rest 1
	octave 4
	volume_envelope 10, 0
	note C_, 1
	note D_, 8
	octave 3
	note A_, 4
	octave 4
	note D_, 3
	volume_envelope 3, 7
	note D_, 1
	volume_envelope 10, 0
	note C_, 14
	volume_envelope 3, 7
	note C_, 2
	octave 3
	volume_envelope 10, 0
	note B_, 10
	volume_envelope 3, 7
	note B_, 2
	volume_envelope 10, 0
	note G_, 4
	note A_, 12
	note B_, 1
	volume_envelope 3, 7
	note B_, 2
	octave 4
	volume_envelope 10, 0
	note C_, 1
	note D_, 8
	note E_, 4
	note F_, 4
	note G_, 16
	note G_, 8
	volume_envelope 3, 7
	note G_, 2
	volume_envelope 10, 0
	note F_, 2
	note E_, 2
	volume_envelope 3, 7
	note E_, 1
	volume_envelope 10, 0
	note_type 1, 10, 0
	note E_, 5
	volume_envelope 3, 7
	note E_, 2
	note_type 7, 3, 7
	volume_envelope 10, 0
	note E_, 1
	volume_envelope 3, 7
	note E_, 1
	rest 1
	octave 3
	volume_envelope 10, 0
	note A_, 1
	octave 4
	note C_, 8
	note G_, 1
	volume_envelope 3, 7
	note G_, 2
	volume_envelope 10, 0
	note F_, 1
	note E_, 1
	volume_envelope 3, 7
	note E_, 1
	rest 1
	octave 3
	volume_envelope 10, 0
	note A_, 1
	octave 4
	note C_, 8
	note G_, 1
	volume_envelope 3, 7
	note G_, 2
	volume_envelope 10, 0
	note F_, 1
	note E_, 1
	volume_envelope 3, 7
	note E_, 1
	rest 1
	octave 3
	volume_envelope 10, 0
	note Gs, 1
	octave 4
	note C_, 12
	note C_, 8
	note D_, 8
	note C_, 16
	note C_, 12
	sound_jump mus_tcg_pokemondome_2_mainloop1

mus_tcg_pokemondome_3:
	gbs_switch 2
	note_type 4, 12, 0
	volume_envelope 12, 0
	octave 2
	stereo_panning TRUE, TRUE
	note_type 7, 12, 0
	volume_envelope 2, 0
	volume_envelope 2, 1
	note_type 1, 2, 1
	note G_, 5
	note G_, 5
	note G_, 4
	note G_, 5
	note G_, 5
	note G_, 4
	note G_, 5
	note G_, 5
	note G_, 4
	note G_, 5
	note G_, 5
	note G_, 4
	note G_, 5
	note G_, 5
	note G_, 4
	note G_, 5
	note G_, 5
	note G_, 4
	note G_, 5
	note G_, 5
	note G_, 4
	note G_, 5
	note G_, 5
	note G_, 4
	note_type 7, 2, 1
mus_tcg_pokemondome_3_mainloop1:
	octave 3
	note C_, 2
	note C_, 2
	rest 2
	note C_, 1
	note C_, 1
	note C_, 2
	note C_, 2
	rest 2
	octave 2
	note G_, 2
	octave 3
	note C_, 2
	note C_, 2
	rest 2
	note C_, 1
	note C_, 1
	note C_, 2
	note C_, 2
	octave 2
	note G_, 2
	note G_, 2
	note C_, 2
	octave 3
	note C_, 2
	rest 2
	note C_, 1
	note C_, 1
	note C_, 2
	note C_, 2
	rest 2
	octave 2
	note G_, 2
	octave 3
	note C_, 2
	note C_, 2
	rest 2
	note C_, 1
	note C_, 1
	note C_, 2
	note C_, 2
	octave 2
	note G_, 2
	note G_, 2
	octave 3
	note C_, 2
	note C_, 2
	rest 2
	note C_, 1
	note C_, 1
	note C_, 2
	note C_, 2
	rest 2
	octave 2
	note G_, 2
	note B_, 2
	note B_, 2
	rest 2
	note B_, 1
	note B_, 1
	note B_, 2
	note B_, 2
	rest 2
	note G_, 2
	note A_, 2
	note A_, 2
	rest 2
	note A_, 1
	note A_, 1
	note A_, 2
	note A_, 2
	rest 2
	note F_, 2
	note Gs, 2
	note Gs, 2
	rest 2
	note Gs, 1
	note Gs, 1
	note Gs, 2
	note Gs, 2
	rest 2
	note F_, 2
	note G_, 2
	note G_, 2
	rest 2
	note G_, 1
	note G_, 1
	note G_, 2
	note G_, 2
	rest 2
	note G_, 1
	note G_, 1
	note Fs, 2
	note Fs, 2
	rest 2
	note Fs, 1
	note Fs, 1
	note Fs, 2
	note Fs, 2
	rest 2
	note Fs, 1
	note Fs, 1
	note G_, 2
	note G_, 2
	rest 2
	note G_, 1
	note G_, 1
	note G_, 2
	note G_, 2
	rest 2
	note G_, 1
	note G_, 1
	note G_, 2
	note G_, 2
	rest 2
	note G_, 1
	note G_, 1
	note G_, 2
	note G_, 2
	rest 2
	note G_, 1
	note G_, 1
	note F_, 2
	note F_, 2
	rest 2
	note F_, 1
	note F_, 1
	note F_, 2
	note F_, 2
	rest 2
	note F_, 1
	note F_, 1
	note F_, 2
	note F_, 2
	rest 2
	note F_, 1
	note F_, 1
	note F_, 2
	note F_, 2
	rest 2
	note F_, 1
	note F_, 1
	note E_, 2
	note E_, 2
	rest 2
	note E_, 1
	note E_, 1
	note E_, 2
	note E_, 2
	rest 2
	note E_, 1
	note E_, 1
	note A_, 2
	note A_, 2
	rest 2
	note A_, 1
	note A_, 1
	note A_, 2
	note A_, 2
	rest 2
	note A_, 1
	note A_, 1
	note D_, 2
	note D_, 2
	rest 2
	note D_, 1
	note D_, 1
	note D_, 2
	note D_, 2
	rest 2
	note D_, 1
	note D_, 1
	note D_, 2
	note D_, 2
	rest 2
	note D_, 1
	note D_, 1
	note D_, 2
	note D_, 2
	rest 2
	note D_, 1
	note D_, 1
	note G_, 2
	note G_, 2
	rest 2
	note G_, 1
	note G_, 1
	note G_, 2
	note G_, 2
	rest 2
	note G_, 1
	note G_, 1
	note G_, 2
	note G_, 2
	rest 2
	note G_, 1
	note G_, 1
	note G_, 2
	note G_, 2
	rest 2
	note G_, 1
	note G_, 1
	sound_jump mus_tcg_pokemondome_3_mainloop1

mus_tcg_pokemondome_4:
	gbs_switch 3
	toggle_noise 0
	note_type 4
	volume_envelope 12, 0
	octave 1
	stereo_panning TRUE, TRUE
	note_type 7
	drum_note 12, 8
	note_type 1
	drum_note 3, 4
	drum_note 5, 3
	drum_note 5, 4
	drum_note 5, 3
	drum_note 5, 4
	drum_note 5, 3
	drum_note 5, 4
	drum_note 5, 3
	drum_note 5, 4
	drum_note 5, 3
	drum_note 5, 4
	drum_note 5, 3
	drum_note 5, 4
	drum_note 5, 3
	drum_note 5, 4
	drum_note 5, 3
mus_tcg_pokemondome_4_mainloop1:
	note_type 7
	drum_note 3, 2
	drum_note 3, 2
	rest 2
	note_type 1
	drum_note 3, 4
	drum_note 5, 3
	drum_note 5, 4
	drum_note 5, 3
	note_type 7
	drum_note 3, 2
	drum_note 3, 2
	rest 2
	note_type 1
	drum_note 3, 4
	drum_note 5, 3
	drum_note 5, 4
	drum_note 5, 3
	sound_jump mus_tcg_pokemondome_4_mainloop1

	.align 4
	.global mus_tcg_pokemondome_Header
mus_tcg_pokemondome_Header:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte 0	@ Priority
	.byte 0	@ Reverb

	.int voicegroup000

	.int mus_tcg_pokemondome_1
	.int mus_tcg_pokemondome_2
	.int mus_tcg_pokemondome_3
	.int mus_tcg_pokemondome_4
