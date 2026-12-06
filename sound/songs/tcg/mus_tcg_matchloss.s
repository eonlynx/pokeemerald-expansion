	.include "asm/macros/asm.inc"
	.include "asm/macros/gbs.inc"

	.section .rodata
	.align 2

mus_tcg_matchloss_1:
	gbs_switch 0
	tempo 256
	note_type 4, 12, 0
	volume_envelope 12, 0
	duty_cycle 2
	octave 1
	stereo_panning TRUE, TRUE
	octave 3
	volume_envelope 9, 0
	note_type 9, 9, 0
	rest 9
	note_type 11, 9, 0
	rest 5
	note_type 1, 9, 0
	rest 8
	note_type 9, 9, 0
	rest 6
	note G_, 12
	volume_envelope 3, 7
	note G_, 2
	sound_ret

mus_tcg_matchloss_2:
	gbs_switch 1
	note_type 4, 12, 0
	volume_envelope 12, 0
	duty_cycle 2
	octave 1
	stereo_panning TRUE, TRUE
	octave 4
	volume_envelope 11, 0
	note_type 1, 11, 0
	note E_, 3
	note F_, 2
	note_type 5, 11, 0
	note F_, 3
	note C_, 1
	volume_envelope 3, 7
	note C_, 3
	octave 3
	volume_envelope 10, 0
	note As, 1
	volume_envelope 3, 7
	note As, 3
	octave 4
	note_type 1, 3, 7
	volume_envelope 10, 0
	note D_, 3
	note Ds, 2
	note Ds, 16
	octave 3
	note As, 6
	volume_envelope 3, 7
	note As, 16
	volume_envelope 10, 0
	note Gs, 6
	volume_envelope 3, 7
	note Gs, 16
	octave 4
	volume_envelope 10, 0
	note C_, 3
	note Cs, 8
	note Cs, 12
	octave 3
	note_type 6, 10, 0
	note Gs, 1
	volume_envelope 3, 7
	note Gs, 3
	volume_envelope 10, 0
	note Fs, 1
	note_type 7, 10, 0
	volume_envelope 3, 7
	note Fs, 3
	note_type 1, 3, 7
	volume_envelope 10, 0
	note B_, 5
	octave 4
	note C_, 4
	note_type 9, 10, 0
	note C_, 11
	volume_envelope 3, 7
	note C_, 2
	sound_ret

mus_tcg_matchloss_3:
	gbs_switch 2
	note_type 4, 12, 0
	volume_envelope 12, 0
	octave 2
	stereo_panning TRUE, TRUE
	volume_envelope 12, 1
	volume_envelope 2, 1
	note_type 5, 2, 1
	note As, 4
	octave 3
	note F_, 4
	note As, 4
	octave 2
	note_type 7, 2, 1
	note Gs, 3
	octave 3
	note_type 2, 2, 1
	note Ds, 11
	note Gs, 11
	octave 2
	note_type 1, 2, 1
	note Fs, 11
	note Fs, 12
	octave 3
	note_type 12, 2, 1
	note Cs, 2
	note_type 2, 2, 1
	note Fs, 13
	octave 2
	note_type 9, 2, 1
	note F_, 12
	sound_ret

mus_tcg_matchloss_4:
	gbs_switch 3
	toggle_noise 0
	note_type 4
	volume_envelope 12, 0
	octave 1
	stereo_panning TRUE, TRUE
	sound_ret

	.align 4
	.global mus_tcg_matchloss_Header
mus_tcg_matchloss_Header:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte 0	@ Priority
	.byte 0	@ Reverb

	.int voicegroup000

	.int mus_tcg_matchloss_1
	.int mus_tcg_matchloss_2
	.int mus_tcg_matchloss_3
	.int mus_tcg_matchloss_4
