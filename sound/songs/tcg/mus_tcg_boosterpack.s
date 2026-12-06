	.include "asm/macros/asm.inc"
	.include "asm/macros/gbs.inc"

	.section .rodata
	.align 2

mus_tcg_boosterpack_1:
	gbs_switch 0
	tempo 256
	note_type 4, 12, 0
	volume_envelope 12, 0
	duty_cycle 2
	octave 1
	stereo_panning TRUE, TRUE
	octave 3
	duty_cycle 1
	note_type 1, 12, 0
	volume_envelope 9, 0
	note As, 5
	volume_envelope 2, 7
	note As, 1
	octave 4
	volume_envelope 9, 0
	note Ds, 5
	volume_envelope 2, 7
	note Ds, 1
	volume_envelope 9, 0
	note G_, 5
	volume_envelope 2, 7
	note G_, 2
	volume_envelope 9, 0
	note C_, 5
	volume_envelope 2, 7
	note C_, 1
	volume_envelope 9, 0
	note F_, 5
	volume_envelope 2, 7
	note F_, 1
	volume_envelope 9, 0
	note A_, 5
	volume_envelope 2, 7
	note A_, 2
	volume_envelope 9, 0
	note G_, 16
	note G_, 16
	note G_, 6
	volume_envelope 2, 7
	note G_, 9
	sound_ret

mus_tcg_boosterpack_2:
	gbs_switch 1
	note_type 4, 12, 0
	volume_envelope 12, 0
	duty_cycle 2
	octave 1
	stereo_panning TRUE, TRUE
	octave 4
	duty_cycle 1
	note_type 1, 12, 0
	volume_envelope 10, 0
	note Ds, 5
	volume_envelope 3, 7
	note Ds, 1
	volume_envelope 10, 0
	note G_, 5
	volume_envelope 3, 7
	note G_, 1
	volume_envelope 10, 0
	note As, 5
	volume_envelope 3, 7
	note As, 2
	volume_envelope 10, 0
	note F_, 5
	volume_envelope 3, 7
	note F_, 1
	volume_envelope 10, 0
	note A_, 5
	volume_envelope 3, 7
	note A_, 1
	octave 5
	volume_envelope 10, 0
	note C_, 5
	volume_envelope 3, 7
	note C_, 2
	octave 4
	volume_envelope 10, 0
	note B_, 16
	note B_, 16
	note B_, 6
	volume_envelope 3, 7
	note B_, 9
	sound_ret

mus_tcg_boosterpack_3:
	gbs_switch 2
	note_type 4, 12, 0
	volume_envelope 12, 0
	octave 2
	stereo_panning TRUE, TRUE
	volume_envelope 12, 1
	volume_envelope 2, 1
	note_type 1, 2, 1
	note Ds, 6
	note As, 6
	octave 3
	note Ds, 7
	octave 2
	note F_, 6
	octave 3
	note C_, 6
	note F_, 7
	octave 2
	note G_, 16
	note G_, 16
	note G_, 6
	sound_ret

mus_tcg_boosterpack_4:
	gbs_switch 3
	toggle_noise 0
	note_type 4
	volume_envelope 12, 0
	octave 1
	stereo_panning TRUE, TRUE
	sound_ret

	.align 4
	.global mus_tcg_boosterpack_Header
mus_tcg_boosterpack_Header:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte 0	@ Priority
	.byte 0	@ Reverb

	.int voicegroup000

	.int mus_tcg_boosterpack_1
	.int mus_tcg_boosterpack_2
	.int mus_tcg_boosterpack_3
	.int mus_tcg_boosterpack_4
