	.include "asm/macros/asm.inc"
	.include "asm/macros/gbs.inc"

	.section .rodata
	.align 2

mus_tcg_sting_1:
	gbs_switch 0
	tempo 256
	note_type 4, 12, 0
	volume_envelope 12, 0
	duty_cycle 2
	octave 1
	stereo_panning TRUE, TRUE
	volume_envelope 10, 5
	octave 4
	note C_, 4
	sound_ret

mus_tcg_sting_2:
	gbs_switch 1
	note_type 4, 12, 0
	volume_envelope 12, 0
	duty_cycle 2
	octave 1
	stereo_panning TRUE, TRUE
	volume_envelope 10, 5
	octave 3
	note E_, 4
	sound_ret

mus_tcg_sting_3:
	gbs_switch 2
	note_type 4, 12, 0
	volume_envelope 12, 0
	octave 2
	stereo_panning TRUE, TRUE
	volume_envelope 12, 1
	volume_envelope 2, 1
	note C_, 4
	sound_ret

mus_tcg_sting_4:
	gbs_switch 3
	toggle_noise 0
	note_type 4
	volume_envelope 12, 0
	octave 1
	stereo_panning TRUE, TRUE
	drum_note 12, 4
	sound_ret

	.align 4
	.global mus_tcg_sting_Header
mus_tcg_sting_Header:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte 0	@ Priority
	.byte 0	@ Reverb

	.int voicegroup000

	.int mus_tcg_sting_1
	.int mus_tcg_sting_2
	.int mus_tcg_sting_3
	.int mus_tcg_sting_4
