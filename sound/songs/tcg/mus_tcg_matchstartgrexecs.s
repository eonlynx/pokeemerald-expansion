	.include "asm/macros/asm.inc"
	.include "asm/macros/gbs.inc"

	.section .rodata
	.align 2

mus_tcg_matchstartgrexecs_1:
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
	note F_, 4
	octave 1
	note Gs, 4
	note B_, 4
	octave 2
	note D_, 4
	note F_, 4
	note Gs, 4
	note B_, 4
	note D_, 4
	note F_, 4
	note Gs, 4
	note B_, 4
	octave 3
	note D_, 4
	note F_, 4
	octave 2
	note Gs, 4
	note B_, 4
	octave 3
	note D_, 4
	note F_, 4
	note Gs, 4
	note B_, 4
	octave 2
	note B_, 4
	octave 3
	note D_, 4
	note F_, 4
	note Gs, 4
	note A_, 4
	note B_, 4
	octave 4
	note C_, 3
	octave 3
	note B_, 3
	octave 4
	note C_, 3
	octave 3
	note B_, 3
	octave 4
	note C_, 3
	octave 3
	note B_, 3
	octave 4
	note C_, 3
	octave 3
	note B_, 4
	octave 4
	note C_, 3
	octave 3
	note B_, 3
	octave 4
	note C_, 3
	octave 3
	note B_, 3
	octave 4
	note C_, 3
	octave 3
	note B_, 3
	octave 4
	note C_, 3
	octave 3
	note B_, 3
	octave 4
	note C_, 3
	octave 3
	note B_, 4
	octave 4
	note C_, 3
	octave 3
	note B_, 3
	octave 4
	note C_, 3
	octave 3
	note B_, 3
	octave 4
	note C_, 3
	octave 3
	note B_, 3
	octave 4
	note C_, 3
	octave 3
	note B_, 4
	octave 4
	note C_, 3
	sound_ret

mus_tcg_matchstartgrexecs_2:
	gbs_switch 1
	note_type 4, 12, 0
	volume_envelope 12, 0
	duty_cycle 2
	octave 1
	stereo_panning TRUE, TRUE
	duty_cycle 0
	note_type 1, 12, 0
	stereo_panning FALSE, FALSE
	octave 2
	note B_, 5
	note D_, 4
	note F_, 4
	note Gs, 4
	note B_, 4
	octave 3
	note D_, 4
	note F_, 5
	octave 2
	note Gs, 4
	note B_, 4
	octave 3
	note D_, 4
	note F_, 4
	note Gs, 4
	note B_, 5
	note D_, 4
	note F_, 4
	note Gs, 4
	note B_, 4
	octave 4
	note D_, 4
	note F_, 5
	octave 3
	note F_, 4
	note Gs, 4
	note B_, 4
	octave 4
	note D_, 4
	note F_, 4
	note G_, 4
	note Gs, 3
	note G_, 3
	note Gs, 3
	note G_, 3
	note Gs, 3
	note G_, 3
	note Gs, 3
	note G_, 4
	note Gs, 3
	note G_, 3
	note Gs, 3
	note G_, 3
	note Gs, 3
	note G_, 3
	note Gs, 3
	note G_, 3
	note Gs, 3
	note G_, 4
	note Gs, 3
	note G_, 3
	note Gs, 3
	note G_, 3
	note Gs, 3
	note G_, 3
	note Gs, 3
	note G_, 4
	note Gs, 3
	sound_ret

mus_tcg_matchstartgrexecs_3:
	gbs_switch 2
	note_type 4, 12, 0
	volume_envelope 12, 0
	octave 2
	stereo_panning TRUE, TRUE
	volume_envelope 12, 4
	note_type 1, 12, 4
	stereo_panning FALSE, FALSE
	volume_envelope 2, 4
	note G_, 5
	volume_envelope 4, 4
	note G_, 4
	note G_, 4
	note G_, 4
	note G_, 4
	note G_, 4
	note G_, 5
	note G_, 4
	note G_, 4
	note G_, 4
	note G_, 4
	note G_, 4
	volume_envelope 6, 4
	note G_, 5
	note G_, 4
	note G_, 4
	note G_, 4
	note G_, 4
	note G_, 4
	note G_, 5
	note G_, 4
	note G_, 4
	note G_, 4
	volume_envelope 4, 4
	note G_, 4
	note G_, 4
	volume_envelope 2, 4
	note G_, 5
	note G_, 4
	note G_, 4
	note G_, 4
	note G_, 4
	note G_, 4
	volume_envelope 4, 4
	note G_, 5
	note G_, 4
	note G_, 4
	note G_, 4
	note G_, 4
	note G_, 4
	volume_envelope 6, 4
	note G_, 5
	note G_, 4
	note G_, 4
	note G_, 4
	note G_, 4
	note G_, 4
	sound_ret

mus_tcg_matchstartgrexecs_4:
	gbs_switch 3
	toggle_noise 0
	note_type 4
	volume_envelope 12, 0
	octave 1
	stereo_panning TRUE, TRUE
	sound_ret

	.align 4
	.global mus_tcg_matchstartgrexecs_Header
mus_tcg_matchstartgrexecs_Header:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte 0	@ Priority
	.byte 0	@ Reverb

	.int voicegroup000

	.int mus_tcg_matchstartgrexecs_1
	.int mus_tcg_matchstartgrexecs_2
	.int mus_tcg_matchstartgrexecs_3
	.int mus_tcg_matchstartgrexecs_4
