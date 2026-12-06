	.include "asm/macros/asm.inc"
	.include "asm/macros/gbs.inc"

	.section .rodata
	.align 2

mus_tcg_matchdraw_1:
	gbs_switch 0
	tempo 256
	note_type 4, 12, 0
	volume_envelope 12, 0
	duty_cycle 2
	octave 1
	stereo_panning TRUE, TRUE
	note_type 3, 12, 0
	octave 3
	duty_cycle 1
	volume_envelope 11, 0
	rest 16
	note C_, 4
	octave 2
	note B_, 2
	note As, 2
	note A_, 2
	note Gs, 2
	note G_, 2
	note Fs, 2
	note F_, 4
	note Fs, 2
	volume_envelope 2, 7
	note Fs, 2
	volume_envelope 11, 0
	note Cs, 4
	note D_, 2
	volume_envelope 2, 7
	note D_, 2
	octave 1
	volume_envelope 11, 0
	note G_, 2
	volume_envelope 2, 7
	note G_, 6
	octave 2
	octave 3
	volume_envelope 11, 0
	note E_, 2
	volume_envelope 2, 7
	note E_, 2
	sound_ret

mus_tcg_matchdraw_2:
	gbs_switch 1
	note_type 4, 12, 0
	volume_envelope 12, 0
	duty_cycle 2
	octave 1
	stereo_panning TRUE, TRUE
	note_type 3, 12, 0
	octave 4
	duty_cycle 1
	volume_envelope 11, 0
	note C_, 4
	octave 3
	note B_, 2
	note As, 2
	note A_, 2
	note Gs, 2
	note G_, 2
	note Fs, 2
	note F_, 4
	note E_, 2
	note Ds, 2
	note D_, 2
	note Cs, 2
	note C_, 2
	octave 2
	note B_, 2
	note As, 4
	note B_, 2
	volume_envelope 2, 7
	note B_, 2
	volume_envelope 11, 0
	note Fs, 4
	note G_, 2
	volume_envelope 2, 7
	note G_, 2
	volume_envelope 11, 0
	note C_, 2
	volume_envelope 2, 7
	note C_, 4
	octave 3
	volume_envelope 11, 0
	note E_, 1
	note G_, 1
	octave 4
	note C_, 2
	volume_envelope 2, 7
	note C_, 2
	sound_ret

mus_tcg_matchdraw_3:
	gbs_switch 2
	note_type 4, 12, 0
	volume_envelope 12, 0
	octave 2
	stereo_panning TRUE, TRUE
	note_type 6, 12, 0
	volume_envelope 12, 1
	volume_envelope 2, 1
	rest 16
	note G_, 2
	note Fs, 1
	rest 1
	note Ds, 2
	note Cs, 1
	rest 1
	note C_, 1
	rest 3
	octave 3
	note C_, 1
	sound_ret

mus_tcg_matchdraw_4:
	gbs_switch 3
	toggle_noise 0
	note_type 4
	volume_envelope 12, 0
	octave 1
	stereo_panning TRUE, TRUE
	sound_ret

	.align 4
	.global mus_tcg_matchdraw_Header
mus_tcg_matchdraw_Header:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte 0	@ Priority
	.byte 0	@ Reverb

	.int voicegroup000

	.int mus_tcg_matchdraw_1
	.int mus_tcg_matchdraw_2
	.int mus_tcg_matchdraw_3
	.int mus_tcg_matchdraw_4
