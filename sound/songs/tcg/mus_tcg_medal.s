	.include "asm/macros/asm.inc"
	.include "asm/macros/gbs.inc"

	.section .rodata
	.align 2

mus_tcg_medal_1:
	gbs_switch 0
	tempo 256
	note_type 4, 12, 0
	volume_envelope 12, 0
	duty_cycle 2
	octave 1
	stereo_panning TRUE, TRUE
	duty_cycle 0
	volume_envelope 9, 0
	note_type 1, 9, 0
	note A_, 5
	octave 2
	note Cs, 5
	note E_, 5
	note A_, 5
	octave 3
	note Cs, 5
	note E_, 5
	octave 2
	note Cs, 5
	note E_, 5
	note A_, 5
	octave 3
	note Cs, 5
	note E_, 5
	note A_, 5
	octave 4
	note_type 15, 9, 0
	note C_, 2
	note_type 1, 9, 0
	note C_, 10
	volume_envelope 2, 7
	note C_, 5
	volume_envelope 10, 0
	note C_, 5
	note C_, 5
	note C_, 5
	note D_, 15
	volume_envelope 3, 7
	note D_, 5
	volume_envelope 9, 0
	note D_, 16
	volume_envelope 2, 7
	note D_, 5
	volume_envelope 9, 0
	note D_, 16
	volume_envelope 3, 7
	note D_, 6
	volume_envelope 9, 0
	note_type 9, 9, 0
	note Cs, 13
	note_type 1, 9, 0
	note Cs, 2
	volume_envelope 2, 7
	note Cs, 16
	sound_ret

mus_tcg_medal_2:
	gbs_switch 1
	note_type 4, 12, 0
	volume_envelope 12, 0
	duty_cycle 2
	octave 1
	stereo_panning TRUE, TRUE
	octave 2
	duty_cycle 1
	volume_envelope 10, 0
	note_type 1, 10, 0
	note E_, 5
	note A_, 5
	octave 3
	note Cs, 5
	note E_, 5
	note A_, 5
	octave 4
	note Cs, 5
	octave 3
	octave 2
	note A_, 5
	octave 3
	note Cs, 5
	note E_, 5
	note A_, 5
	octave 4
	note Cs, 5
	note E_, 5
	note_type 15, 10, 0
	note A_, 2
	note_type 1, 10, 0
	note A_, 10
	volume_envelope 3, 7
	note A_, 5
	volume_envelope 10, 0
	note A_, 5
	note A_, 5
	note A_, 5
	note A_, 15
	volume_envelope 3, 7
	note A_, 5
	volume_envelope 10, 0
	note A_, 16
	volume_envelope 3, 7
	note A_, 5
	volume_envelope 10, 0
	note A_, 16
	volume_envelope 3, 7
	note A_, 6
	volume_envelope 10, 0
	note_type 9, 10, 0
	note A_, 13
	note_type 1, 10, 0
	note A_, 2
	volume_envelope 3, 7
	note A_, 16
	sound_ret

mus_tcg_medal_3:
	gbs_switch 2
	note_type 4, 12, 0
	volume_envelope 12, 0
	octave 2
	stereo_panning TRUE, TRUE
	volume_envelope 12, 1
	volume_envelope 2, 1
	note_type 1, 2, 1
	note_type 15, 2, 1
	rest 4
	note F_, 2
	note_type 1, 2, 1
	note F_, 10
	rest 5
	note F_, 5
	note F_, 5
	note F_, 5
	note As, 15
	rest 5
	note As, 16
	rest 5
	note As, 16
	rest 6
	note_type 9, 2, 1
	note A_, 13
	note_type 1, 2, 1
	note A_, 2
	sound_ret

mus_tcg_medal_4:
	gbs_switch 3
	toggle_noise 0
	note_type 4
	volume_envelope 12, 0
	octave 1
	stereo_panning TRUE, TRUE
	sound_ret

	.align 4
	.global mus_tcg_medal_Header
mus_tcg_medal_Header:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte 0	@ Priority
	.byte 0	@ Reverb

	.int voicegroup000

	.int mus_tcg_medal_1
	.int mus_tcg_medal_2
	.int mus_tcg_medal_3
	.int mus_tcg_medal_4
