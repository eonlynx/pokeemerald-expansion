	.include "asm/macros/asm.inc"
	.include "asm/macros/gbs.inc"

	.section .rodata
	.align 2

mus_tcg_cardpop_1:
	gbs_switch 0
	tempo 256
	note_type 4, 12, 0
	volume_envelope 12, 0
	duty_cycle 2
	octave 1
	stereo_panning TRUE, TRUE
	volume_envelope 6, 0
	octave 2
	note A_, 2
	octave 3
	note A_, 2
	octave 4
	note A_, 2
	octave 3
	note A_, 2
	octave 4
	octave 5
	note A_, 2
	octave 4
	note A_, 2
	octave 3
	note A_, 2
	octave 4
	octave 5
	note A_, 2
	octave 4
	octave 3
	note A_, 2
	octave 2
	note A_, 2
	octave 3
	note A_, 2
	octave 4
	note A_, 2
	octave 5
	note A_, 2
	octave 4
	note A_, 2
	octave 3
	note A_, 2
	octave 4
	octave 5
	note A_, 2
	octave 2
	note A_, 2
	octave 3
	note A_, 2
	octave 4
	note A_, 2
	octave 3
	note A_, 2
	octave 4
	octave 5
	note A_, 2
	octave 4
	note A_, 2
	octave 3
	note A_, 2
	octave 4
	octave 5
	note A_, 2
	octave 4
	octave 3
	note A_, 2
	octave 2
	note A_, 2
	octave 3
	note A_, 2
	octave 4
	note A_, 2
	octave 5
	note A_, 2
	octave 4
	note A_, 2
	octave 3
	note A_, 2
	octave 4
	octave 5
	note A_, 2
	octave 2
	note G_, 2
	octave 3
	note G_, 2
	octave 4
	note G_, 2
	octave 3
	note G_, 2
	octave 4
	octave 5
	note G_, 2
	octave 4
	note G_, 2
	octave 3
	note G_, 2
	octave 4
	octave 5
	note G_, 2
	octave 4
	octave 3
	note G_, 2
	octave 2
	note G_, 2
	octave 3
	note G_, 2
	octave 4
	note G_, 2
	octave 5
	note G_, 2
	octave 4
	note G_, 2
	octave 3
	note G_, 2
	octave 4
	octave 5
	note G_, 2
	octave 2
	note G_, 2
	octave 3
	note G_, 2
	octave 4
	note G_, 2
	octave 3
	note G_, 2
	octave 4
	octave 5
	note G_, 2
	octave 4
	note G_, 2
	octave 3
	note G_, 2
	octave 4
	octave 5
	note G_, 2
	octave 4
	octave 3
	note G_, 2
	octave 2
	note G_, 2
	octave 3
	note G_, 2
	octave 4
	note G_, 2
	octave 5
	note G_, 2
	octave 4
	note G_, 2
	octave 3
	note G_, 2
	octave 4
	octave 5
	note G_, 2
	sound_ret

mus_tcg_cardpop_2:
	gbs_switch 1
	note_type 4, 12, 0
	volume_envelope 12, 0
	duty_cycle 2
	octave 1
	stereo_panning TRUE, TRUE
	volume_envelope 9, 0
mus_tcg_cardpop_2_mainloop1:
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 14
	octave 5
	note Fs, 1
	note G_, 1
	note Fs, 1
	volume_envelope 3, 7
	note Fs, 1
	volume_envelope 9, 0
	note D_, 1
	volume_envelope 3, 7
	note Fs, 1
	octave 4
	volume_envelope 9, 0
	note A_, 1
	octave 5
	volume_envelope 3, 7
	note D_, 1
	octave 4
	volume_envelope 9, 0
	note G_, 1
	volume_envelope 3, 7
	note A_, 1
	volume_envelope 9, 0
	note Fs, 1
	volume_envelope 3, 7
	note G_, 1
	volume_envelope 9, 0
	note D_, 1
	volume_envelope 3, 7
	note G_, 1
	octave 3
	volume_envelope 9, 0
	note A_, 1
	volume_envelope 3, 7
	octave 4
	note D_, 1
	octave 3
	volume_envelope 9, 0
	note G_, 1
	volume_envelope 3, 7
	note A_, 1
	volume_envelope 9, 0
	note Fs, 1
	volume_envelope 3, 7
	note G_, 1
	rest 1
	note Fs, 1
	rest 12
	rest 16
	rest 14
	octave 5
	volume_envelope 9, 0
	note E_, 1
	note F_, 1
	note E_, 1
	volume_envelope 3, 7
	note E_, 1
	volume_envelope 9, 0
	note C_, 1
	volume_envelope 3, 7
	note E_, 1
	octave 4
	volume_envelope 9, 0
	note G_, 1
	octave 5
	volume_envelope 3, 7
	note C_, 1
	octave 4
	volume_envelope 9, 0
	note F_, 1
	volume_envelope 3, 7
	note G_, 1
	volume_envelope 9, 0
	note E_, 1
	volume_envelope 3, 7
	note F_, 1
	volume_envelope 9, 0
	note C_, 1
	volume_envelope 3, 7
	note E_, 1
	octave 3
	volume_envelope 9, 0
	note G_, 1
	volume_envelope 3, 7
	octave 4
	note C_, 1
	octave 3
	volume_envelope 9, 0
	note F_, 1
	volume_envelope 3, 7
	note G_, 1
	volume_envelope 9, 0
	note E_, 1
	volume_envelope 3, 7
	note F_, 1
	rest 1
	note E_, 1
	rest 12
	rest 16
	volume_envelope 9, 0
	rest 14
	octave 5
	note Fs, 1
	note G_, 1
	note Fs, 1
	volume_envelope 3, 7
	note Fs, 1
	volume_envelope 9, 0
	note D_, 1
	volume_envelope 3, 7
	note Fs, 1
	octave 4
	volume_envelope 9, 0
	note A_, 1
	octave 5
	volume_envelope 3, 7
	note D_, 1
	octave 4
	volume_envelope 9, 0
	note G_, 1
	volume_envelope 3, 7
	note A_, 1
	volume_envelope 9, 0
	note Fs, 1
	volume_envelope 3, 7
	note G_, 1
	volume_envelope 9, 0
	note D_, 1
	volume_envelope 3, 7
	note G_, 1
	octave 3
	volume_envelope 9, 0
	note A_, 1
	volume_envelope 3, 7
	octave 4
	note D_, 1
	octave 3
	volume_envelope 9, 0
	note G_, 1
	volume_envelope 3, 7
	note A_, 1
	volume_envelope 9, 0
	note Fs, 1
	volume_envelope 3, 7
	note G_, 1
	rest 1
	note Fs, 1
	rest 12
	rest 16
	rest 14
	octave 5
	volume_envelope 9, 0
	note E_, 1
	note F_, 1
	note E_, 1
	volume_envelope 3, 7
	note E_, 1
	volume_envelope 9, 0
	note C_, 1
	volume_envelope 3, 7
	note E_, 1
	octave 4
	volume_envelope 9, 0
	note G_, 1
	octave 5
	volume_envelope 3, 7
	note C_, 1
	octave 4
	volume_envelope 9, 0
	note F_, 1
	volume_envelope 3, 7
	note G_, 1
	volume_envelope 9, 0
	note E_, 1
	volume_envelope 3, 7
	note F_, 1
	volume_envelope 9, 0
	note C_, 1
	volume_envelope 3, 7
	note E_, 1
	octave 3
	volume_envelope 9, 0
	note G_, 1
	volume_envelope 3, 7
	octave 4
	note C_, 1
	octave 3
	volume_envelope 9, 0
	note F_, 1
	volume_envelope 3, 7
	note G_, 1
	volume_envelope 9, 0
	note E_, 1
	volume_envelope 3, 7
	note F_, 1
	rest 1
	note E_, 1
	rest 12
	rest 16
	volume_envelope 9, 0
	rest 14
	rest 2
	sound_jump mus_tcg_cardpop_2_mainloop1

mus_tcg_cardpop_3:
	gbs_switch 2
	note_type 4, 12, 0
	volume_envelope 12, 0
	octave 2
	stereo_panning TRUE, TRUE
	volume_envelope 12, 1
	volume_envelope 2, 1
	note D_, 2
	rest 2
	note D_, 4
	octave 3
	note D_, 2
	octave 2
	note D_, 2
	rest 2
	note Fs, 2
	rest 2
	note G_, 2
	rest 2
	note Gs, 2
	rest 2
	note A_, 2
	note C_, 2
	note Cs, 2
	note D_, 2
	rest 2
	note D_, 4
	octave 3
	note D_, 2
	octave 2
	note D_, 2
	rest 2
	note Fs, 2
	rest 2
	note G_, 2
	rest 2
	note Gs, 2
	rest 2
	note A_, 2
	note D_, 2
	note Cs, 2
	note C_, 2
	rest 2
	note C_, 4
	octave 3
	note C_, 2
	octave 2
	note C_, 2
	rest 2
	note E_, 2
	rest 2
	note F_, 2
	rest 2
	note Fs, 2
	rest 2
	note G_, 2
	note D_, 2
	note Cs, 2
	note C_, 2
	rest 2
	note C_, 4
	octave 3
	note C_, 2
	octave 2
	note C_, 2
	rest 2
	note E_, 2
	rest 2
	note F_, 2
	rest 2
	note Fs, 2
	rest 2
	note G_, 2
	note C_, 2
	note Cs, 2
	sound_ret

mus_tcg_cardpop_4:
	gbs_switch 3
	toggle_noise 0
	note_type 4
	volume_envelope 12, 0
	octave 1
	stereo_panning TRUE, TRUE
	drum_note 1, 2
	drum_note 7, 2
	drum_note 9, 4
	drum_note 3, 2
	drum_note 7, 2
	drum_note 9, 2
	drum_note 3, 2
	drum_note 1, 2
	drum_note 3, 2
	drum_note 9, 4
	drum_note 3, 2
	drum_note 7, 2
	drum_note 9, 2
	drum_note 3, 2
	drum_note 1, 2
	drum_note 7, 2
	drum_note 9, 4
	drum_note 3, 2
	drum_note 7, 2
	drum_note 9, 2
	drum_note 3, 2
	drum_note 1, 2
	drum_note 3, 2
	drum_note 9, 4
	drum_note 3, 2
	drum_note 7, 2
	drum_note 9, 2
	drum_note 3, 2
	drum_note 1, 2
	drum_note 7, 2
	drum_note 9, 4
	drum_note 3, 2
	drum_note 7, 2
	drum_note 9, 2
	drum_note 3, 2
	drum_note 1, 2
	drum_note 3, 2
	drum_note 9, 4
	drum_note 3, 2
	drum_note 7, 2
	drum_note 9, 2
	drum_note 3, 2
	drum_note 1, 2
	drum_note 7, 2
	drum_note 9, 4
	drum_note 3, 2
	drum_note 7, 2
	drum_note 9, 2
	drum_note 3, 2
	drum_note 1, 2
	drum_note 3, 2
	drum_note 9, 4
	drum_note 3, 2
	drum_note 7, 2
	drum_note 9, 2
	drum_note 3, 2
	drum_note 1, 2
	drum_note 7, 2
	drum_note 9, 4
	drum_note 3, 2
	drum_note 7, 2
	drum_note 9, 2
	drum_note 3, 2
	drum_note 1, 2
	drum_note 3, 2
	drum_note 9, 4
	drum_note 3, 2
	drum_note 7, 2
	drum_note 9, 2
	drum_note 3, 2
	drum_note 1, 2
	drum_note 7, 2
	drum_note 9, 4
	drum_note 3, 2
	drum_note 7, 2
	drum_note 9, 2
	drum_note 3, 2
	drum_note 1, 2
	drum_note 3, 2
	drum_note 9, 4
	drum_note 3, 2
	drum_note 7, 2
	drum_note 9, 2
	drum_note 3, 2
	drum_note 1, 2
	drum_note 7, 2
	drum_note 9, 4
	drum_note 3, 2
	drum_note 7, 2
	drum_note 9, 2
	drum_note 3, 2
	drum_note 1, 2
	drum_note 3, 2
	drum_note 9, 4
	drum_note 3, 2
	drum_note 7, 2
	drum_note 9, 2
	drum_note 3, 2
	drum_note 1, 2
	drum_note 7, 2
	drum_note 9, 4
	drum_note 3, 2
	drum_note 7, 2
	drum_note 9, 2
	drum_note 3, 2
	drum_note 1, 2
	drum_note 3, 2
	drum_note 9, 4
	drum_note 3, 2
	drum_note 7, 2
	drum_note 9, 2
	drum_note 3, 2
	drum_note 1, 2
	drum_note 7, 2
	drum_note 9, 4
	drum_note 3, 2
	drum_note 7, 2
	drum_note 9, 2
	drum_note 3, 2
	drum_note 1, 2
	drum_note 3, 2
	drum_note 9, 4
	drum_note 3, 2
	drum_note 7, 2
	drum_note 9, 2
	drum_note 3, 2
	drum_note 1, 2
	drum_note 7, 2
	drum_note 9, 4
	drum_note 3, 2
	drum_note 7, 2
	drum_note 9, 2
	drum_note 3, 2
	drum_note 1, 2
	drum_note 3, 2
	drum_note 9, 4
	drum_note 3, 2
	drum_note 7, 2
	drum_note 9, 2
	drum_note 3, 2
	drum_note 1, 2
	drum_note 7, 2
	drum_note 9, 4
	drum_note 3, 2
	drum_note 7, 2
	drum_note 9, 2
	drum_note 3, 2
	drum_note 1, 2
	drum_note 3, 2
	drum_note 9, 4
	drum_note 3, 2
	drum_note 7, 2
	drum_note 9, 2
	drum_note 3, 2
	drum_note 1, 2
	drum_note 7, 2
	drum_note 9, 4
	drum_note 3, 2
	drum_note 7, 2
	drum_note 9, 2
	drum_note 3, 2
	drum_note 1, 2
	drum_note 3, 2
	drum_note 9, 2
	drum_note 5, 1
	drum_note 5, 1
	drum_note 3, 2
	drum_note 3, 2
	drum_note 3, 2
	drum_note 3, 2
	sound_ret

	.align 4
	.global mus_tcg_cardpop_Header
mus_tcg_cardpop_Header:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte 0	@ Priority
	.byte 0	@ Reverb

	.int voicegroup000

	.int mus_tcg_cardpop_1
	.int mus_tcg_cardpop_2
	.int mus_tcg_cardpop_3
	.int mus_tcg_cardpop_4
