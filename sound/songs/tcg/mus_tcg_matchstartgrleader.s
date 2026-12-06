	.include "asm/macros/asm.inc"
	.include "asm/macros/gbs.inc"

	.section .rodata
	.align 2

mus_tcg_matchstartgrleader_1:
	gbs_switch 0
	tempo 256
	note_type 4, 12, 0
	volume_envelope 12, 0
	duty_cycle 2
	octave 1
	stereo_panning TRUE, TRUE
	duty_cycle 0
	note_type 1, 12, 0
	note G_, 2
	note Gs, 3
	note G_, 3
	note Gs, 3
	note G_, 2
	note Gs, 3
	note G_, 3
	note Gs, 3
	note G_, 2
	note Gs, 3
	note G_, 3
	note Gs, 3
	note G_, 2
	note Gs, 3
	note B_, 3
	octave 2
	note D_, 3
	octave 1
	note B_, 2
	octave 2
	note D_, 3
	octave 1
	note B_, 3
	octave 2
	note D_, 3
	octave 1
	note B_, 2
	octave 2
	note D_, 3
	note E_, 3
	note Gs, 3
	note As, 2
	octave 3
	note D_, 3
	octave 2
	note As, 3
	octave 3
	note D_, 3
	note E_, 2
	note D_, 3
	note E_, 3
	note Gs, 3
	note E_, 2
	note Gs, 3
	note As, 3
	note Gs, 3
	note As, 2
	octave 4
	note D_, 3
	octave 3
	note Gs, 3
	note As, 3
	note As, 2
	octave 4
	note D_, 3
	octave 3
	note Gs, 3
	note As, 3
	note As, 2
	octave 4
	note D_, 3
	octave 3
	note Gs, 3
	note As, 3
	note As, 2
	octave 4
	note D_, 3
	octave 3
	note Gs, 3
	note As, 3
	note As, 2
	octave 4
	note D_, 3
	octave 3
	note Gs, 3
	note As, 3
	sound_ret

mus_tcg_matchstartgrleader_2:
	gbs_switch 1
	note_type 4, 12, 0
	volume_envelope 12, 0
	duty_cycle 2
	octave 1
	stereo_panning TRUE, TRUE
	duty_cycle 0
	note_type 1, 12, 0
	octave 2
	note Ds, 2
	note E_, 3
	note Ds, 3
	note E_, 3
	note Ds, 2
	note E_, 3
	note Ds, 3
	note E_, 3
	note Ds, 2
	note E_, 3
	note Ds, 3
	note E_, 3
	note Ds, 2
	note E_, 3
	note Ds, 3
	note E_, 3
	note F_, 2
	note Gs, 3
	note F_, 3
	note Gs, 3
	note B_, 2
	octave 3
	note D_, 3
	note F_, 3
	note Gs, 3
	note F_, 2
	note Gs, 3
	note B_, 3
	octave 4
	note D_, 3
	note F_, 2
	octave 3
	note B_, 3
	octave 4
	note D_, 3
	note F_, 2
	note Gs, 3
	note B_, 3
	octave 5
	note D_, 3
	octave 4
	note Gs, 2
	note B_, 3
	octave 5
	note D_, 3
	note F_, 3
	octave 4
	note Gs, 2
	note B_, 3
	octave 5
	note D_, 3
	note F_, 3
	octave 4
	note Gs, 2
	note B_, 3
	octave 5
	note D_, 3
	note F_, 3
	octave 4
	note Gs, 2
	note B_, 3
	octave 5
	note D_, 3
	note F_, 3
	octave 4
	note Gs, 2
	note B_, 3
	octave 5
	note D_, 3
	note F_, 3
	sound_ret

mus_tcg_matchstartgrleader_3:
	gbs_switch 2
	note_type 4, 12, 0
	volume_envelope 12, 0
	octave 2
	stereo_panning TRUE, TRUE
	volume_envelope 12, 5
	note_type 1, 12, 5
	stereo_panning FALSE, FALSE
	volume_envelope 2, 5
	note C_, 2
	note Cs, 3
	volume_envelope 4, 5
	note C_, 3
	note Cs, 3
	note C_, 2
	note Cs, 3
	note C_, 3
	note Cs, 3
	note C_, 2
	note Cs, 3
	note C_, 3
	note Cs, 3
	note C_, 2
	note Cs, 3
	note E_, 3
	note G_, 3
	note E_, 2
	note G_, 3
	note As, 3
	volume_envelope 2, 5
	octave 3
	note C_, 3
	octave 2
	note G_, 2
	note As, 3
	octave 3
	note C_, 3
	note E_, 3
	octave 2
	note As, 2
	octave 3
	note C_, 3
	note E_, 3
	note G_, 3
	note C_, 2
	note E_, 3
	note G_, 3
	note As, 3
	note E_, 2
	note G_, 3
	note As, 3
	octave 4
	note C_, 3
	octave 3
	note G_, 2
	note As, 3
	octave 4
	note C_, 3
	note E_, 3
	octave 3
	volume_envelope 4, 5
	note G_, 2
	note As, 3
	octave 4
	note C_, 3
	note E_, 3
	octave 3
	volume_envelope 8, 5
	note G_, 2
	note As, 3
	octave 4
	note C_, 3
	note E_, 3
	sound_ret

mus_tcg_matchstartgrleader_4:
	gbs_switch 3
	toggle_noise 0
	note_type 4
	volume_envelope 12, 0
	octave 1
	stereo_panning TRUE, TRUE
	sound_ret

	.align 4
	.global mus_tcg_matchstartgrleader_Header
mus_tcg_matchstartgrleader_Header:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte 0	@ Priority
	.byte 0	@ Reverb

	.int voicegroup000

	.int mus_tcg_matchstartgrleader_1
	.int mus_tcg_matchstartgrleader_2
	.int mus_tcg_matchstartgrleader_3
	.int mus_tcg_matchstartgrleader_4
