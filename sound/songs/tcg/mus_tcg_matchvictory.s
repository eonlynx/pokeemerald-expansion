	.include "asm/macros/asm.inc"
	.include "asm/macros/gbs.inc"

	.section .rodata
	.align 2

mus_tcg_matchvictory_1:
	gbs_switch 0
	tempo 256
	note_type 4, 12, 0
	volume_envelope 12, 0
	duty_cycle 2
	octave 1
	stereo_panning TRUE, TRUE
	octave 3
	duty_cycle 0
	volume_envelope 11, 0
	note_type 1, 11, 0
	note F_, 5
	volume_envelope 2, 7
	note F_, 5
	octave 2
	volume_envelope 11, 0
	note A_, 5
	octave 3
	note C_, 5
	note F_, 5
	volume_envelope 2, 7
	note F_, 4
	volume_envelope 11, 0
	note C_, 7
	volume_envelope 2, 7
	note C_, 3
	octave 2
	volume_envelope 11, 0
	note A_, 7
	volume_envelope 2, 7
	note A_, 3
	octave 3
	volume_envelope 11, 0
	note C_, 7
	volume_envelope 2, 7
	note C_, 2
	volume_envelope 11, 0
	note G_, 11
	volume_envelope 2, 7
	note G_, 10
	volume_envelope 11, 0
	note A_, 10
	volume_envelope 2, 7
	note A_, 11
	volume_envelope 11, 0
	note B_, 10
	volume_envelope 2, 7
	note B_, 10
	volume_envelope 11, 0
	note A_, 8
	volume_envelope 2, 7
	note A_, 13
	volume_envelope 11, 0
	note B_, 5
	volume_envelope 2, 7
	note B_, 6
	octave 4
	volume_envelope 11, 0
	note_type 8, 11, 0
	note Cs, 12
	volume_envelope 2, 7
	note Cs, 4
	sound_ret

mus_tcg_matchvictory_2:
	gbs_switch 1
	note_type 4, 12, 0
	volume_envelope 12, 0
	duty_cycle 2
	octave 1
	stereo_panning TRUE, TRUE
	octave 3
	duty_cycle 0
	volume_envelope 11, 0
	note_type 1, 11, 0
	note A_, 15
	note A_, 9
	volume_envelope 2, 7
	note A_, 5
	volume_envelope 11, 0
	note A_, 7
	volume_envelope 2, 7
	note A_, 3
	volume_envelope 11, 0
	note F_, 7
	volume_envelope 2, 7
	note F_, 3
	volume_envelope 11, 0
	note A_, 7
	volume_envelope 2, 7
	note A_, 2
	volume_envelope 11, 0
	note B_, 11
	volume_envelope 2, 7
	note B_, 10
	octave 4
	volume_envelope 11, 0
	note C_, 10
	volume_envelope 2, 7
	note C_, 11
	volume_envelope 11, 0
	note D_, 10
	volume_envelope 2, 7
	note D_, 10
	volume_envelope 11, 0
	note Cs, 8
	volume_envelope 2, 7
	note Cs, 13
	volume_envelope 11, 0
	note D_, 5
	volume_envelope 2, 7
	note D_, 6
	volume_envelope 11, 0
	note_type 8, 11, 0
	note E_, 12
	volume_envelope 2, 7
	note E_, 4
	sound_ret

mus_tcg_matchvictory_3:
	gbs_switch 2
	note_type 4, 12, 0
	volume_envelope 12, 0
	octave 2
	stereo_panning TRUE, TRUE
	volume_envelope 12, 1
	volume_envelope 2, 1
	note_type 1, 2, 1
	note F_, 15
	note F_, 9
	rest 5
	note F_, 7
	rest 3
	note F_, 7
	rest 3
	note F_, 7
	rest 2
	note G_, 11
	rest 10
	note G_, 11
	rest 10
	note G_, 10
	rest 10
	note A_, 8
	rest 13
	note E_, 5
	rest 6
	note_type 8, 2, 1
	note A_, 12
	sound_ret

mus_tcg_matchvictory_4:
	gbs_switch 3
	toggle_noise 0
	note_type 4
	volume_envelope 12, 0
	octave 1
	stereo_panning TRUE, TRUE
	sound_ret

	.align 4
	.global mus_tcg_matchvictory_Header
mus_tcg_matchvictory_Header:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte 0	@ Priority
	.byte 0	@ Reverb

	.int voicegroup000

	.int mus_tcg_matchvictory_1
	.int mus_tcg_matchvictory_2
	.int mus_tcg_matchvictory_3
	.int mus_tcg_matchvictory_4
