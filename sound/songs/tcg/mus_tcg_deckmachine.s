	.include "asm/macros/asm.inc"
	.include "asm/macros/gbs.inc"

	.section .rodata
	.align 2

mus_tcg_deckmachine_1:
	gbs_switch 0
	tempo 256
	note_type 4, 12, 0
	volume_envelope 12, 0
	duty_cycle 2
	octave 1
	stereo_panning TRUE, TRUE
	duty_cycle 1
mus_tcg_deckmachine_1_mainloop1:
	octave 3
	note_type 1, 12, 0
	rest 15
	volume_envelope 11, 2
	rest 7
	note C_, 8
	volume_envelope 2, 7
	note C_, 8
	rest 7
	volume_envelope 11, 2
	note C_, 7
	volume_envelope 2, 7
	note C_, 8
	rest 7
	volume_envelope 11, 2
	octave 2
	note A_, 8
	volume_envelope 2, 7
	note A_, 8
	rest 7
	octave 3
	volume_envelope 11, 2
	note C_, 7
	volume_envelope 2, 7
	note C_, 8
	rest 15
	rest 15
	volume_envelope 11, 2
	rest 7
	note C_, 8
	volume_envelope 2, 7
	note C_, 8
	rest 7
	volume_envelope 11, 2
	note C_, 7
	volume_envelope 2, 7
	note C_, 8
	rest 7
	volume_envelope 11, 2
	octave 2
	note A_, 8
	volume_envelope 2, 7
	note A_, 8
	rest 7
	octave 3
	volume_envelope 11, 2
	note C_, 7
	volume_envelope 2, 7
	note C_, 8
	rest 15
	rest 15
	volume_envelope 11, 2
	rest 7
	note C_, 8
	volume_envelope 2, 7
	note C_, 8
	rest 7
	volume_envelope 11, 2
	note C_, 7
	volume_envelope 2, 7
	note C_, 8
	rest 7
	volume_envelope 11, 2
	octave 2
	note A_, 8
	volume_envelope 2, 7
	note A_, 8
	rest 7
	octave 3
	volume_envelope 11, 2
	note C_, 7
	volume_envelope 2, 7
	note C_, 8
	rest 15
	rest 15
	volume_envelope 11, 2
	rest 7
	note C_, 8
	volume_envelope 2, 7
	note C_, 8
	rest 7
	volume_envelope 11, 2
	note C_, 7
	volume_envelope 2, 7
	note C_, 8
	rest 7
	volume_envelope 11, 2
	octave 2
	note A_, 8
	volume_envelope 2, 7
	note A_, 8
	rest 7
	octave 3
	volume_envelope 11, 2
	note C_, 7
	volume_envelope 2, 7
	note C_, 8
	rest 15
	rest 15
	volume_envelope 11, 2
	rest 7
	note C_, 8
	volume_envelope 2, 7
	note C_, 8
	rest 7
	volume_envelope 11, 2
	note C_, 7
	volume_envelope 2, 7
	note C_, 8
	rest 7
	volume_envelope 11, 2
	octave 2
	note A_, 8
	volume_envelope 2, 7
	note A_, 8
	rest 7
	octave 3
	volume_envelope 11, 2
	note C_, 7
	volume_envelope 2, 7
	note C_, 8
	rest 15
	rest 15
	volume_envelope 11, 2
	rest 7
	note C_, 8
	volume_envelope 2, 7
	note C_, 8
	rest 7
	volume_envelope 11, 2
	note C_, 7
	volume_envelope 2, 7
	note C_, 8
	rest 7
	volume_envelope 11, 2
	octave 2
	note A_, 8
	volume_envelope 2, 7
	note A_, 8
	rest 7
	octave 3
	volume_envelope 11, 2
	note C_, 7
	volume_envelope 2, 7
	note C_, 8
	rest 15
	rest 15
	volume_envelope 11, 2
	rest 7
	note C_, 8
	volume_envelope 2, 7
	note C_, 8
	rest 7
	volume_envelope 11, 2
	note C_, 7
	volume_envelope 2, 7
	note C_, 8
	rest 7
	volume_envelope 11, 2
	octave 2
	note A_, 8
	volume_envelope 2, 7
	note A_, 8
	rest 7
	octave 3
	volume_envelope 11, 2
	note C_, 7
	volume_envelope 2, 7
	note C_, 8
	rest 15
	rest 15
	volume_envelope 11, 2
	rest 7
	note C_, 8
	volume_envelope 2, 7
	note C_, 8
	rest 7
	volume_envelope 11, 2
	note C_, 7
	volume_envelope 2, 7
	note C_, 8
	rest 7
	volume_envelope 11, 2
	octave 2
	note A_, 8
	volume_envelope 2, 7
	note A_, 8
	rest 7
	octave 3
	volume_envelope 11, 2
	note C_, 7
	volume_envelope 2, 7
	note C_, 8
	rest 15
	rest 15
	volume_envelope 11, 2
	rest 7
	note C_, 8
	volume_envelope 2, 7
	note C_, 8
	rest 7
	volume_envelope 11, 2
	note C_, 7
	volume_envelope 2, 7
	note C_, 8
	rest 7
	volume_envelope 11, 2
	octave 2
	note A_, 8
	volume_envelope 2, 7
	note A_, 8
	rest 7
	octave 3
	volume_envelope 11, 2
	note C_, 7
	volume_envelope 2, 7
	note C_, 8
	rest 15
	volume_envelope 11, 2
	note E_, 7
	volume_envelope 2, 7
	note E_, 8
	rest 15
	note_type 10, 2, 7
	rest 9
	sound_jump mus_tcg_deckmachine_1_mainloop1

mus_tcg_deckmachine_2:
	gbs_switch 1
	note_type 4, 12, 0
	volume_envelope 12, 0
	duty_cycle 2
	octave 1
	stereo_panning TRUE, TRUE
	duty_cycle 3
mus_tcg_deckmachine_2_mainloop1:
	octave 5
	note_type 1, 12, 0
	volume_envelope 9, 1
	note C_, 7
	volume_envelope 3, 1
	note C_, 8
	volume_envelope 4, 1
	note C_, 8
	volume_envelope 9, 1
	note G_, 7
	volume_envelope 3, 1
	note G_, 8
	volume_envelope 4, 1
	note C_, 7
	volume_envelope 9, 1
	note E_, 7
	volume_envelope 3, 1
	note E_, 8
	volume_envelope 4, 1
	note E_, 8
	volume_envelope 9, 1
	note C_, 7
	volume_envelope 3, 1
	note C_, 8
	volume_envelope 4, 1
	note C_, 7
	volume_envelope 9, 1
	note G_, 7
	volume_envelope 3, 1
	note G_, 8
	volume_envelope 9, 1
	note F_, 7
	volume_envelope 4, 1
	note G_, 8
	volume_envelope 9, 1
	note C_, 7
	volume_envelope 3, 1
	note C_, 8
	volume_envelope 4, 1
	note C_, 8
	volume_envelope 9, 1
	note G_, 7
	volume_envelope 3, 1
	note G_, 8
	volume_envelope 4, 1
	note C_, 7
	volume_envelope 9, 1
	note E_, 7
	volume_envelope 3, 1
	note E_, 8
	volume_envelope 4, 1
	note E_, 8
	volume_envelope 9, 1
	note C_, 7
	volume_envelope 3, 1
	note C_, 8
	volume_envelope 4, 1
	note C_, 7
	volume_envelope 9, 1
	note G_, 7
	volume_envelope 3, 1
	note G_, 8
	volume_envelope 9, 1
	note F_, 7
	volume_envelope 4, 1
	note G_, 8
	volume_envelope 9, 1
	note C_, 7
	volume_envelope 3, 1
	note C_, 8
	volume_envelope 4, 1
	note C_, 8
	volume_envelope 9, 1
	note G_, 7
	volume_envelope 3, 1
	note G_, 8
	volume_envelope 4, 1
	note C_, 7
	volume_envelope 9, 1
	note E_, 7
	volume_envelope 3, 1
	note E_, 8
	volume_envelope 4, 1
	note E_, 8
	volume_envelope 9, 1
	note C_, 7
	volume_envelope 3, 1
	note C_, 8
	volume_envelope 4, 1
	note C_, 7
	volume_envelope 9, 1
	note G_, 7
	volume_envelope 3, 1
	note G_, 8
	volume_envelope 9, 1
	note F_, 7
	volume_envelope 4, 1
	note G_, 8
	volume_envelope 9, 1
	note C_, 7
	volume_envelope 3, 1
	note C_, 8
	volume_envelope 4, 1
	note C_, 8
	volume_envelope 9, 1
	note G_, 7
	volume_envelope 3, 1
	note G_, 8
	volume_envelope 4, 1
	note C_, 7
	volume_envelope 9, 1
	note E_, 7
	volume_envelope 3, 1
	note E_, 8
	volume_envelope 4, 1
	note E_, 8
	volume_envelope 9, 1
	note C_, 7
	volume_envelope 3, 1
	note C_, 8
	volume_envelope 4, 1
	note C_, 7
	volume_envelope 9, 1
	note G_, 7
	volume_envelope 3, 1
	note G_, 8
	volume_envelope 9, 1
	note F_, 7
	volume_envelope 4, 1
	note G_, 8
	volume_envelope 9, 1
	note C_, 7
	volume_envelope 3, 1
	note C_, 8
	volume_envelope 4, 1
	note C_, 8
	volume_envelope 9, 1
	note G_, 7
	volume_envelope 3, 1
	note G_, 8
	volume_envelope 4, 1
	note C_, 7
	volume_envelope 9, 1
	note E_, 7
	volume_envelope 3, 1
	note E_, 8
	volume_envelope 4, 1
	note E_, 8
	volume_envelope 9, 1
	note C_, 7
	volume_envelope 3, 1
	note C_, 8
	volume_envelope 4, 1
	note C_, 7
	volume_envelope 9, 1
	note G_, 7
	volume_envelope 3, 1
	note G_, 8
	volume_envelope 9, 1
	note F_, 7
	volume_envelope 4, 1
	note G_, 8
	volume_envelope 9, 1
	note C_, 7
	volume_envelope 3, 1
	note C_, 8
	volume_envelope 4, 1
	note C_, 8
	volume_envelope 9, 1
	note G_, 7
	volume_envelope 3, 1
	note G_, 8
	volume_envelope 4, 1
	note C_, 7
	volume_envelope 9, 1
	note E_, 7
	volume_envelope 3, 1
	note E_, 8
	volume_envelope 4, 1
	note E_, 8
	volume_envelope 9, 1
	note C_, 7
	volume_envelope 3, 1
	note C_, 8
	volume_envelope 4, 1
	note C_, 7
	volume_envelope 9, 1
	note G_, 7
	volume_envelope 3, 1
	note G_, 8
	volume_envelope 9, 1
	note F_, 7
	volume_envelope 4, 1
	note G_, 8
	volume_envelope 9, 1
	note C_, 7
	volume_envelope 3, 1
	note C_, 8
	volume_envelope 4, 1
	note C_, 8
	volume_envelope 9, 1
	note G_, 7
	volume_envelope 3, 1
	note G_, 8
	volume_envelope 4, 1
	note C_, 7
	volume_envelope 9, 1
	note E_, 7
	volume_envelope 3, 1
	note E_, 8
	volume_envelope 4, 1
	note E_, 8
	volume_envelope 9, 1
	note C_, 7
	volume_envelope 3, 1
	note C_, 8
	volume_envelope 4, 1
	note C_, 7
	volume_envelope 9, 1
	note G_, 7
	volume_envelope 3, 1
	note G_, 8
	volume_envelope 9, 1
	note F_, 7
	volume_envelope 4, 1
	note G_, 8
	volume_envelope 9, 1
	note C_, 7
	volume_envelope 3, 1
	note C_, 8
	volume_envelope 4, 1
	note C_, 8
	volume_envelope 9, 1
	note G_, 7
	volume_envelope 3, 1
	note G_, 8
	volume_envelope 4, 1
	note C_, 7
	volume_envelope 9, 1
	note E_, 7
	volume_envelope 3, 1
	note E_, 8
	volume_envelope 4, 1
	note E_, 8
	volume_envelope 9, 1
	note C_, 7
	volume_envelope 3, 1
	note C_, 8
	volume_envelope 4, 1
	note C_, 7
	volume_envelope 9, 1
	note G_, 7
	volume_envelope 3, 1
	note G_, 8
	volume_envelope 9, 1
	note F_, 7
	volume_envelope 4, 1
	note G_, 8
	volume_envelope 9, 1
	note C_, 7
	volume_envelope 3, 1
	note C_, 8
	volume_envelope 4, 1
	note C_, 8
	volume_envelope 9, 1
	note G_, 7
	volume_envelope 3, 1
	note G_, 8
	volume_envelope 4, 1
	note C_, 7
	volume_envelope 9, 1
	note E_, 7
	volume_envelope 3, 1
	note E_, 8
	volume_envelope 4, 1
	note E_, 8
	volume_envelope 9, 1
	note C_, 7
	volume_envelope 3, 1
	note C_, 8
	volume_envelope 4, 1
	note C_, 7
	volume_envelope 9, 1
	note G_, 7
	volume_envelope 3, 1
	note G_, 8
	volume_envelope 9, 1
	note F_, 7
	volume_envelope 4, 1
	note G_, 8
	volume_envelope 9, 1
	note C_, 7
	volume_envelope 3, 1
	note C_, 8
	volume_envelope 4, 1
	note C_, 15
	note_type 10, 4, 1
	rest 9
	sound_jump mus_tcg_deckmachine_2_mainloop1

mus_tcg_deckmachine_3:
	gbs_switch 2
	note_type 4, 12, 0
	volume_envelope 12, 0
	octave 2
	stereo_panning TRUE, TRUE
	volume_envelope 2, 0
	volume_envelope 2, 1
mus_tcg_deckmachine_3_mainloop1:
	octave 3
	note_type 1, 2, 1
	note C_, 7
	rest 8
	note G_, 7
	octave 4
	note G_, 8
	rest 7
	octave 3
	note C_, 8
	octave 4
	note E_, 7
	octave 3
	note C_, 8
	note D_, 7
	octave 4
	note C_, 8
	octave 3
	rest 7
	note A_, 8
	octave 4
	note G_, 7
	octave 3
	octave 2
	note A_, 8
	octave 3
	note D_, 7
	rest 8
	note E_, 7
	rest 8
	note G_, 7
	octave 4
	note G_, 8
	rest 7
	octave 3
	note E_, 8
	octave 4
	note E_, 7
	octave 3
	note C_, 8
	note F_, 7
	octave 4
	note C_, 8
	rest 7
	octave 3
	note F_, 8
	octave 4
	note G_, 7
	octave 3
	note E_, 8
	note D_, 7
	rest 8
	note C_, 7
	rest 8
	note G_, 7
	octave 4
	note G_, 8
	rest 7
	octave 3
	note C_, 8
	octave 4
	note E_, 7
	octave 3
	note C_, 8
	note D_, 7
	octave 4
	note C_, 8
	octave 3
	rest 7
	note A_, 8
	octave 4
	note G_, 7
	octave 3
	octave 2
	note A_, 8
	octave 3
	note D_, 7
	rest 8
	note E_, 7
	rest 8
	note G_, 7
	octave 4
	note G_, 8
	rest 7
	octave 3
	note E_, 8
	octave 4
	note E_, 7
	octave 3
	note C_, 8
	note F_, 7
	octave 4
	note C_, 8
	rest 7
	octave 3
	note F_, 8
	octave 4
	note G_, 7
	octave 3
	note E_, 8
	note D_, 7
	rest 8
	note C_, 7
	rest 8
	note G_, 7
	octave 4
	note G_, 8
	rest 7
	octave 3
	note C_, 8
	octave 4
	note E_, 7
	octave 3
	note C_, 8
	note D_, 7
	octave 4
	note C_, 8
	octave 3
	rest 7
	note A_, 8
	octave 4
	note G_, 7
	octave 3
	octave 2
	note A_, 8
	octave 3
	note D_, 7
	rest 8
	note E_, 7
	rest 8
	note G_, 7
	octave 4
	note G_, 8
	rest 7
	octave 3
	note E_, 8
	octave 4
	note E_, 7
	octave 3
	note C_, 8
	note F_, 7
	octave 4
	note C_, 8
	rest 7
	octave 3
	note F_, 8
	octave 4
	note G_, 7
	octave 3
	note E_, 8
	note D_, 7
	rest 8
	note C_, 7
	rest 8
	note G_, 7
	octave 4
	note G_, 8
	rest 7
	octave 3
	note C_, 8
	octave 4
	note E_, 7
	octave 3
	note C_, 8
	note D_, 7
	octave 4
	note C_, 8
	octave 3
	rest 7
	note A_, 8
	octave 4
	note G_, 7
	octave 3
	octave 2
	note A_, 8
	octave 3
	note D_, 7
	rest 8
	note E_, 7
	rest 8
	note G_, 7
	octave 4
	note G_, 8
	rest 7
	octave 3
	note E_, 8
	octave 4
	note E_, 7
	octave 3
	note C_, 8
	note F_, 7
	octave 4
	note C_, 8
	rest 7
	octave 3
	note F_, 8
	octave 4
	note G_, 7
	octave 3
	note E_, 8
	note D_, 7
	rest 8
	note C_, 7
	rest 8
	note G_, 7
	octave 4
	note G_, 8
	rest 7
	octave 3
	note C_, 8
	octave 4
	note E_, 7
	octave 3
	octave 2
	note G_, 8
	octave 3
	note C_, 7
	octave 4
	note C_, 8
	rest 7
	octave 3
	note F_, 8
	octave 4
	note G_, 7
	octave 3
	note E_, 8
	note D_, 7
	rest 8
	note C_, 15
	rest 15
	note_type 10, 2, 1
	rest 3
	note_type 1, 2, 1
	rest 7
	octave 2
	note G_, 15
	rest 8
	note A_, 7
	rest 8
	note B_, 7
	rest 8
	sound_jump mus_tcg_deckmachine_3_mainloop1

mus_tcg_deckmachine_4:
	gbs_switch 3
	toggle_noise 0
	note_type 4
	volume_envelope 12, 0
	octave 1
	stereo_panning TRUE, TRUE
	note_type 1
mus_tcg_deckmachine_4_mainloop1:
	drum_note 1, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 3, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 1, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 3, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 1, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 3, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 1, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 3, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 1, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 3, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 1, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 3, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 1, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 3, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 1, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 3, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 1, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 3, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 1, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 3, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 1, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 3, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 1, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 3, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 1, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 3, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 1, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 3, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 1, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 3, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 1, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 3, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 1, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 3, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 1, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 3, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 1, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 3, 7
	drum_note 7, 8
	drum_note 9, 15
	drum_note 1, 7
	drum_note 7, 8
	drum_note 9, 7
	drum_note 5, 4
	drum_note 5, 4
	drum_note 3, 7
	drum_note 3, 8
	drum_note 3, 7
	drum_note 3, 8
	sound_jump mus_tcg_deckmachine_4_mainloop1

	.align 4
	.global mus_tcg_deckmachine_Header
mus_tcg_deckmachine_Header:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte 0	@ Priority
	.byte 0	@ Reverb

	.int voicegroup000

	.int mus_tcg_deckmachine_1
	.int mus_tcg_deckmachine_2
	.int mus_tcg_deckmachine_3
	.int mus_tcg_deckmachine_4
