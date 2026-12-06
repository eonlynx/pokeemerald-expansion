	.include "asm/macros/asm.inc"
	.include "asm/macros/gbs.inc"

	.section .rodata
	.align 2

mus_tcg_club1_1:
	gbs_switch 0
	tempo 256
	note_type 4, 12, 0
	volume_envelope 12, 0
	duty_cycle 2
	octave 1
	stereo_panning TRUE, TRUE
	note_type 5, 12, 0
	octave 2
	duty_cycle 0
	volume_envelope 9, 2
	note A_, 2
	note E_, 2
	note A_, 2
	octave 3
	note Cs, 2
	duty_cycle 2
	volume_envelope 5, 0
	note_type 1, 5, 0
	note A_, 8
	rest 2
	octave 4
	note Cs, 8
	rest 2
	note_type 5, 5, 0
	duty_cycle 0
	volume_envelope 9, 2
	octave 3
	octave 2
	note As, 2
	note E_, 2
	note As, 2
	octave 3
	note Cs, 2
	duty_cycle 2
	volume_envelope 5, 0
	note_type 1, 5, 0
	note As, 8
	rest 2
	octave 2
	note_type 5, 5, 0
	duty_cycle 0
	volume_envelope 9, 2
	note G_, 1
	note Gs, 1
	note A_, 2
	note D_, 2
	note Fs, 2
	note A_, 2
	note Fs, 2
	note Gs, 3
	rest 3
	volume_envelope 9, 4
	note B_, 6
	rest 2
mus_tcg_club1_1_mainloop1:
	rest 4
	octave 3
	volume_envelope 9, 3
	note Cs, 5
	rest 7
	note Cs, 4
	rest 2
	note Cs, 2
	rest 4
	octave 2
	note As, 2
	duty_cycle 2
	volume_envelope 5, 0
	octave 5
	note Cs, 1
	note D_, 3
	note Cs, 2
	octave 4
	note As, 4
	octave 3
	duty_cycle 0
	volume_envelope 9, 3
	note E_, 4
	rest 2
	duty_cycle 2
	volume_envelope 5, 0
	octave 5
	note C_, 1
	note Cs, 5
	duty_cycle 0
	volume_envelope 9, 3
	octave 3
	note D_, 2
	duty_cycle 2
	volume_envelope 5, 0
	octave 4
	note A_, 4
	note Fs, 2
	note E_, 4
	note D_, 2
	rest 4
	note E_, 4
	rest 2
	note E_, 2
	rest 4
	note E_, 2
	note Fs, 4
	note A_, 2
	note B_, 4
	note A_, 2
	rest 2
	duty_cycle 0
	volume_envelope 9, 3
	rest 2
	octave 3
	note Cs, 2
	volume_envelope 6, 0
	note Cs, 4
	volume_envelope 3, 7
	note Cs, 4
	rest 2
	volume_envelope 9, 3
	note Cs, 2
	volume_envelope 6, 0
	note Ds, 4
	note E_, 6
	volume_envelope 3, 7
	note E_, 2
	octave 4
	octave 5
	duty_cycle 2
	volume_envelope 5, 0
	note Cs, 1
	note D_, 3
	note Cs, 2
	octave 4
	note As, 4
	note Fs, 2
	rest 4
	octave 5
	note C_, 1
	note Cs, 5
	octave 4
	octave 3
	duty_cycle 0
	volume_envelope 9, 3
	note D_, 2
	duty_cycle 2
	volume_envelope 5, 0
	octave 4
	note A_, 4
	note Fs, 2
	note E_, 4
	note D_, 2
	rest 4
	note Ds, 1
	note E_, 3
	rest 2
	note E_, 2
	note Ds, 4
	note D_, 6
	octave 3
	duty_cycle 0
	volume_envelope 9, 3
	note D_, 4
	rest 2
	octave 2
	note A_, 2
	rest 4
	note A_, 2
	duty_cycle 2
	volume_envelope 5, 0
	octave 3
	octave 4
	note F_, 1
	note Fs, 3
	note D_, 2
	note Cs, 4
	octave 3
	duty_cycle 0
	volume_envelope 9, 3
	note D_, 4
	rest 2
	octave 2
	note A_, 2
	rest 4
	note A_, 2
	octave 3
	octave 4
	duty_cycle 2
	volume_envelope 5, 0
	note E_, 1
	note F_, 3
	note D_, 2
	note Cs, 4
	octave 3
	duty_cycle 0
	volume_envelope 9, 3
	note D_, 4
	rest 2
	octave 2
	note A_, 2
	rest 4
	note B_, 2
	octave 3
	duty_cycle 2
	volume_envelope 5, 0
	note E_, 4
	note Gs, 2
	note B_, 4
	octave 4
	note E_, 2
	rest 4
	octave 3
	duty_cycle 0
	volume_envelope 6, 0
	note As, 2
	volume_envelope 3, 7
	note As, 2
	rest 2
	octave 4
	volume_envelope 6, 0
	note C_, 1
	note Cs, 5
	octave 3
	note B_, 6
	note As, 4
	rest 2
	note Gs, 1
	note A_, 5
	volume_envelope 9, 3
	note D_, 2
	volume_envelope 6, 0
	note Fs, 4
	note D_, 2
	note Fs, 4
	octave 2
	volume_envelope 9, 3
	note A_, 4
	rest 2
	volume_envelope 6, 0
	octave 3
	note Gs, 1
	note A_, 5
	volume_envelope 9, 3
	note D_, 2
	volume_envelope 6, 0
	note Fs, 4
	note D_, 2
	note Fs, 4
	octave 2
	volume_envelope 9, 3
	note A_, 4
	rest 2
	octave 3
	volume_envelope 6, 0
	note Gs, 1
	note A_, 5
	volume_envelope 9, 3
	note D_, 2
	volume_envelope 6, 0
	note A_, 4
	rest 2
	note A_, 4
	octave 2
	volume_envelope 9, 3
	note A_, 2
	octave 3
	volume_envelope 6, 0
	note A_, 4
	note Gs, 12
	octave 2
	volume_envelope 9, 3
	note A_, 4
	rest 2
	note B_, 4
	rest 2
	octave 3
	note D_, 2
	sound_jump mus_tcg_club1_1_mainloop1

mus_tcg_club1_2:
	gbs_switch 1
	note_type 4, 12, 0
	volume_envelope 12, 0
	duty_cycle 2
	octave 1
	stereo_panning TRUE, TRUE
	note_type 5, 12, 0
	octave 3
	duty_cycle 0
	volume_envelope 9, 2
	note Cs, 2
	octave 2
	note A_, 2
	octave 3
	note Cs, 2
	note A_, 2
	duty_cycle 2
	volume_envelope 7, 0
	octave 4
	note_type 1, 7, 0
	note Cs, 8
	volume_envelope 2, 7
	note Cs, 2
	volume_envelope 5, -2
	note A_, 4
	volume_envelope 7, 0
	note A_, 4
	volume_envelope 2, 7
	note A_, 2
	octave 3
	duty_cycle 0
	volume_envelope 9, 2
	note_type 5, 9, 2
	note Cs, 2
	octave 2
	note As, 2
	octave 3
	note Cs, 2
	note As, 2
	duty_cycle 2
	volume_envelope 7, 0
	octave 4
	note_type 1, 7, 0
	note Cs, 8
	volume_envelope 2, 7
	note Cs, 2
	note_type 5, 2, 7
	volume_envelope 8, 0
	octave 3
	note B_, 1
	octave 4
	note C_, 1
	note Cs, 4
	octave 3
	note A_, 2
	octave 4
	note Cs, 4
	octave 3
	note B_, 2
	volume_envelope 2, 7
	note B_, 2
	rest 2
	duty_cycle 0
	volume_envelope 9, 4
	note E_, 6
	rest 2
mus_tcg_club1_2_mainloop1:
	volume_envelope 10, 0
	rest 6
	note A_, 4
	note E_, 2
	note A_, 4
	note B_, 2
	octave 4
	note C_, 4
	note Cs, 8
	volume_envelope 4, 7
	note Cs, 4
	volume_envelope 10, 0
	note Cs, 2
	note D_, 4
	note E_, 2
	volume_envelope 4, 7
	note E_, 2
	rest 2
	volume_envelope 10, 0
	note Ds, 1
	note E_, 7
	note D_, 6
	octave 3
	note A_, 4
	note Fs, 2
	volume_envelope 4, 7
	note Fs, 2
	rest 2
	octave 4
	volume_envelope 10, 0
	note C_, 1
	note Cs, 3
	volume_envelope 4, 7
	note Cs, 2
	volume_envelope 10, 0
	note Cs, 2
	note C_, 4
	octave 3
	note B_, 6
	volume_envelope 9, 3
	note D_, 4
	rest 2
	octave 2
	note A_, 2
	duty_cycle 2
	volume_envelope 5, 0
	octave 3
	octave 4
	octave 5
	note C_, 1
	note Cs, 5
	octave 4
	octave 3
	duty_cycle 0
	volume_envelope 10, 0
	note A_, 4
	note E_, 2
	note A_, 4
	note B_, 2
	octave 4
	note C_, 4
	note Cs, 6
	octave 3
	octave 2
	volume_envelope 9, 3
	note As, 1
	rest 5
	octave 3
	octave 4
	volume_envelope 10, 0
	note Cs, 2
	note D_, 4
	note E_, 2
	volume_envelope 4, 7
	note E_, 2
	rest 2
	volume_envelope 10, 0
	note Ds, 1
	note E_, 7
	note D_, 6
	octave 3
	note A_, 4
	note Fs, 2
	volume_envelope 4, 7
	note Fs, 2
	rest 2
	volume_envelope 10, 0
	octave 4
	note C_, 1
	note Cs, 3
	volume_envelope 4, 7
	note Cs, 2
	volume_envelope 10, 0
	note Cs, 2
	note C_, 4
	octave 3
	note B_, 8
	volume_envelope 4, 7
	note B_, 4
	volume_envelope 10, 0
	note E_, 2
	note F_, 1
	note Fs, 5
	note A_, 6
	note B_, 4
	note A_, 2
	volume_envelope 4, 7
	note A_, 2
	rest 2
	volume_envelope 10, 0
	note E_, 1
	note F_, 7
	note A_, 6
	note B_, 4
	note A_, 2
	volume_envelope 4, 7
	note A_, 2
	rest 2
	octave 4
	volume_envelope 10, 0
	note C_, 1
	note Cs, 5
	volume_envelope 4, 7
	note Cs, 2
	volume_envelope 10, 0
	note Cs, 4
	volume_envelope 4, 7
	note Cs, 2
	volume_envelope 10, 0
	note Cs, 4
	note C_, 2
	note Cs, 4
	octave 3
	note Fs, 2
	volume_envelope 4, 7
	note Fs, 2
	rest 2
	octave 4
	volume_envelope 10, 0
	note Ds, 1
	note E_, 5
	note D_, 6
	note Cs, 4
	volume_envelope 4, 7
	note Cs, 2
	volume_envelope 10, 0
	note C_, 1
	note Cs, 7
	octave 3
	note A_, 4
	note Fs, 2
	note A_, 4
	note Fs, 2
	volume_envelope 4, 7
	note Fs, 2
	rest 2
	volume_envelope 10, 0
	octave 4
	note C_, 1
	note Cs, 5
	note D_, 1
	note Cs, 1
	octave 3
	note A_, 4
	note Fs, 2
	note A_, 4
	note Fs, 2
	volume_envelope 4, 7
	note Fs, 2
	rest 2
	octave 4
	volume_envelope 10, 0
	note C_, 1
	note Cs, 5
	volume_envelope 4, 7
	note Cs, 2
	volume_envelope 10, 0
	note Cs, 4
	volume_envelope 4, 7
	note Cs, 2
	volume_envelope 10, 0
	note Cs, 4
	octave 3
	note A_, 2
	octave 4
	note Cs, 4
	octave 3
	note B_, 14
	duty_cycle 2
	volume_envelope 6, 0
	note Gs, 2
	note B_, 1
	volume_envelope 3, 7
	note B_, 1
	octave 4
	volume_envelope 6, 0
	note E_, 1
	volume_envelope 3, 7
	note E_, 1
	volume_envelope 6, 0
	note Gs, 1
	volume_envelope 3, 7
	note Gs, 1
	volume_envelope 6, 0
	note B_, 1
	volume_envelope 3, 7
	note B_, 1
	octave 5
	volume_envelope 6, 0
	note E_, 1
	volume_envelope 3, 7
	note E_, 1
	sound_jump mus_tcg_club1_2_mainloop1

mus_tcg_club1_3:
	gbs_switch 2
	note_type 4, 12, 0
	volume_envelope 12, 0
	octave 2
	stereo_panning TRUE, TRUE
	note_type 5, 12, 0
	volume_envelope 2, 0
	volume_envelope 2, 1
	note A_, 2
	rest 2
	note E_, 2
	note A_, 2
	rest 4
	note As, 2
	rest 2
	note E_, 2
	note As, 2
	rest 4
	note B_, 2
	note B_, 2
	note Fs, 2
	note F_, 2
	octave 3
	note D_, 2
	octave 2
	note E_, 2
	rest 4
	octave 3
	note E_, 6
	octave 2
	note E_, 2
mus_tcg_club1_3_mainloop1:
	note A_, 4
	octave 3
	note A_, 2
	octave 2
	note Cs, 6
	note E_, 4
	octave 3
	note A_, 2
	octave 2
	note F_, 4
	octave 3
	note As, 2
	octave 2
	note Fs, 4
	octave 3
	note Fs, 2
	note Cs, 6
	octave 2
	note As, 4
	octave 3
	octave 4
	note Cs, 2
	octave 3
	octave 2
	note Fs, 6
	note B_, 4
	octave 3
	note A_, 2
	octave 2
	note Cs, 6
	note D_, 4
	octave 3
	note Fs, 2
	octave 2
	note Ds, 6
	note E_, 4
	octave 3
	note B_, 2
	octave 2
	note B_, 6
	note Gs, 4
	octave 3
	note B_, 2
	octave 2
	note E_, 4
	octave 3
	note E_, 2
	octave 2
	note A_, 4
	octave 3
	note A_, 2
	octave 2
	note Cs, 6
	note E_, 4
	octave 3
	note A_, 2
	octave 2
	note F_, 4
	octave 3
	octave 4
	note Cs, 2
	octave 3
	octave 2
	note Fs, 4
	octave 3
	note Fs, 2
	note Cs, 6
	octave 2
	note As, 4
	octave 3
	octave 4
	note E_, 2
	octave 3
	octave 2
	note Fs, 6
	note B_, 4
	octave 3
	note A_, 2
	octave 2
	note Cs, 6
	note D_, 4
	octave 3
	note Fs, 2
	octave 2
	note Ds, 6
	note E_, 4
	octave 3
	note B_, 2
	octave 2
	note B_, 6
	note Gs, 4
	octave 3
	note B_, 2
	octave 2
	note E_, 4
	octave 3
	note E_, 2
	octave 2
	note D_, 4
	octave 3
	note Fs, 2
	octave 2
	note D_, 4
	rest 2
	note D_, 4
	octave 3
	note A_, 2
	octave 2
	note D_, 4
	octave 3
	note Fs, 2
	octave 2
	note D_, 4
	octave 3
	note F_, 2
	octave 2
	note D_, 4
	rest 2
	note D_, 4
	octave 3
	note A_, 2
	octave 2
	note D_, 4
	octave 3
	note F_, 2
	octave 2
	note Cs, 4
	octave 3
	note E_, 2
	octave 2
	note Cs, 6
	note E_, 4
	octave 3
	octave 4
	note E_, 2
	octave 3
	octave 2
	note F_, 6
	note Fs, 4
	octave 3
	note As, 2
	note Cs, 6
	octave 2
	note As, 4
	octave 3
	note Fs, 2
	octave 2
	note Fs, 6
	note B_, 4
	octave 3
	note A_, 2
	octave 2
	note Fs, 6
	note A_, 4
	octave 3
	note Fs, 2
	octave 2
	note As, 4
	octave 3
	octave 4
	note D_, 2
	octave 3
	octave 2
	note B_, 4
	octave 3
	note A_, 2
	octave 2
	note Fs, 6
	note D_, 4
	octave 3
	note Fs, 2
	octave 2
	note Fs, 6
	note E_, 4
	octave 3
	note A_, 2
	octave 2
	note E_, 6
	note E_, 4
	octave 3
	note Fs, 2
	octave 2
	note E_, 4
	octave 3
	note Fs, 2
	note E_, 4
	note Gs, 2
	octave 2
	note E_, 4
	octave 3
	note Fs, 2
	octave 2
	note Fs, 4
	octave 3
	note Gs, 2
	octave 2
	note Gs, 4
	octave 3
	note B_, 2
	sound_jump mus_tcg_club1_3_mainloop1

mus_tcg_club1_4:
	gbs_switch 3
	toggle_noise 0
	note_type 4
	volume_envelope 12, 0
	octave 1
	stereo_panning TRUE, TRUE
	note_type 5
	drum_note 1, 2
	rest 2
	drum_note 1, 2
	drum_note 3, 2
	drum_note 7, 2
	drum_note 9, 2
	drum_note 1, 2
	rest 2
	drum_note 1, 2
	drum_note 3, 2
	drum_note 7, 2
	drum_note 9, 2
	drum_note 3, 4
	drum_note 5, 1
	drum_note 5, 1
	drum_note 3, 4
	drum_note 3, 2
	rest 4
	drum_note 5, 1
	drum_note 5, 1
	drum_note 3, 4
	drum_note 3, 2
mus_tcg_club1_4_mainloop1:
	drum_note 1, 4
	drum_note 7, 2
	drum_note 3, 4
	drum_note 7, 2
	drum_note 1, 4
	drum_note 7, 2
	drum_note 3, 4
	drum_note 7, 2
	drum_note 1, 4
	drum_note 7, 2
	drum_note 3, 4
	drum_note 7, 2
	drum_note 1, 4
	drum_note 7, 2
	drum_note 3, 4
	drum_note 7, 2
	drum_note 1, 4
	drum_note 7, 2
	drum_note 3, 4
	drum_note 7, 2
	drum_note 1, 4
	drum_note 7, 2
	drum_note 3, 4
	drum_note 7, 2
	drum_note 1, 4
	drum_note 7, 2
	drum_note 3, 4
	drum_note 7, 2
	drum_note 1, 4
	drum_note 7, 2
	drum_note 3, 4
	drum_note 7, 2
	drum_note 1, 4
	drum_note 7, 2
	drum_note 3, 4
	drum_note 7, 2
	drum_note 1, 4
	drum_note 7, 2
	drum_note 3, 4
	drum_note 7, 2
	drum_note 1, 4
	drum_note 7, 2
	drum_note 3, 4
	drum_note 7, 2
	drum_note 1, 4
	drum_note 7, 2
	drum_note 3, 4
	drum_note 7, 2
	drum_note 1, 4
	drum_note 7, 2
	drum_note 3, 4
	drum_note 7, 2
	drum_note 1, 4
	drum_note 7, 2
	drum_note 3, 4
	drum_note 7, 2
	drum_note 1, 4
	drum_note 7, 2
	drum_note 3, 4
	drum_note 7, 2
	drum_note 1, 4
	drum_note 3, 2
	drum_note 3, 2
	drum_note 3, 2
	drum_note 3, 2
	drum_note 1, 4
	drum_note 7, 2
	drum_note 3, 4
	drum_note 7, 2
	drum_note 1, 4
	drum_note 7, 2
	drum_note 3, 4
	drum_note 7, 2
	drum_note 1, 4
	drum_note 7, 2
	drum_note 3, 4
	drum_note 7, 2
	drum_note 1, 4
	drum_note 7, 2
	drum_note 3, 4
	drum_note 7, 2
	drum_note 1, 4
	drum_note 7, 2
	drum_note 3, 4
	drum_note 7, 2
	drum_note 1, 4
	drum_note 7, 2
	drum_note 3, 4
	drum_note 7, 2
	drum_note 1, 4
	drum_note 7, 2
	drum_note 3, 4
	drum_note 7, 2
	drum_note 1, 4
	drum_note 7, 2
	drum_note 3, 4
	drum_note 7, 2
	drum_note 1, 4
	drum_note 7, 2
	drum_note 3, 4
	drum_note 7, 2
	drum_note 1, 4
	drum_note 7, 2
	drum_note 3, 4
	drum_note 7, 2
	drum_note 1, 4
	drum_note 7, 2
	drum_note 3, 4
	drum_note 7, 2
	drum_note 1, 4
	drum_note 7, 2
	drum_note 3, 4
	drum_note 7, 2
	drum_note 1, 4
	drum_note 7, 2
	drum_note 3, 4
	drum_note 7, 2
	drum_note 1, 4
	drum_note 7, 2
	drum_note 3, 4
	drum_note 7, 2
	drum_note 1, 4
	drum_note 7, 2
	drum_note 3, 4
	drum_note 7, 2
	drum_note 1, 4
	drum_note 5, 1
	drum_note 5, 1
	drum_note 3, 4
	drum_note 3, 2
	sound_jump mus_tcg_club1_4_mainloop1

	.align 4
	.global mus_tcg_club1_Header
mus_tcg_club1_Header:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte 0	@ Priority
	.byte 0	@ Reverb

	.int voicegroup000

	.int mus_tcg_club1_1
	.int mus_tcg_club1_2
	.int mus_tcg_club1_3
	.int mus_tcg_club1_4
