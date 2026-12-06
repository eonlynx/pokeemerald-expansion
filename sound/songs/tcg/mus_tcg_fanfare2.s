	.include "asm/macros/asm.inc"
	.include "asm/macros/gbs.inc"

	.section .rodata
	.align 2

mus_tcg_fanfare2_1:
	gbs_switch 0
	tempo 256
	note_type 4, 12, 0
	volume_envelope 12, 0
	duty_cycle 2
	octave 1
	stereo_panning TRUE, TRUE
	duty_cycle 0
	note_type 1, 12, 0
	stereo_panning FALSE, FALSE
	octave 2
	note B_, 2
	octave 3
	note D_, 3
	note G_, 3
	octave 2
	note B_, 3
	octave 3
	note D_, 2
	note G_, 3
	note B_, 3
	note D_, 3
	note G_, 2
	note B_, 3
	octave 4
	note D_, 3
	octave 3
	note G_, 3
	note B_, 2
	octave 4
	note D_, 3
	note G_, 3
	note B_, 3
	note B_, 3
	sound_ret

mus_tcg_fanfare2_2:
	gbs_switch 1
	note_type 4, 12, 0
	volume_envelope 12, 0
	duty_cycle 2
	octave 1
	stereo_panning TRUE, TRUE
	duty_cycle 0
	note_type 1, 12, 0
	stereo_panning FALSE, FALSE
	octave 3
	note G_, 2
	note B_, 3
	octave 4
	note D_, 3
	note G_, 3
	octave 3
	note B_, 2
	octave 4
	note D_, 3
	note G_, 3
	note B_, 3
	note D_, 2
	note G_, 3
	note B_, 3
	octave 5
	note D_, 3
	octave 4
	note G_, 2
	note B_, 3
	octave 5
	note D_, 3
	note G_, 3
	note G_, 3
	sound_ret

mus_tcg_fanfare2_3:
	gbs_switch 2
	note_type 4, 12, 0
	volume_envelope 12, 0
	octave 2
	stereo_panning TRUE, TRUE
	sound_ret

mus_tcg_fanfare2_4:
	gbs_switch 3
	toggle_noise 0
	note_type 4
	volume_envelope 12, 0
	octave 1
	stereo_panning TRUE, TRUE
	sound_ret

	.align 4
	.global mus_tcg_fanfare2_Header
mus_tcg_fanfare2_Header:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte 0	@ Priority
	.byte 0	@ Reverb

	.int voicegroup000

	.int mus_tcg_fanfare2_1
	.int mus_tcg_fanfare2_2
	.int mus_tcg_fanfare2_3
	.int mus_tcg_fanfare2_4
