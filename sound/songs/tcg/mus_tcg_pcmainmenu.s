	.include "asm/macros/asm.inc"
	.include "asm/macros/gbs.inc"

	.section .rodata
	.align 2

mus_tcg_pcmainmenu_1:
	gbs_switch 0
	tempo 256
	note_type 4, 12, 0
	volume_envelope 12, 0
	duty_cycle 2
	octave 1
	stereo_panning TRUE, TRUE
	note_type 7, 12, 0
	octave 3
mus_tcg_pcmainmenu_1_mainloop1:
	octave 4
	rest 4
	duty_cycle 1
	volume_envelope 6, 1
	note D_, 1
	rest 3
	duty_cycle 2
	octave 3
	volume_envelope 8, 4
	note G_, 2
	note B_, 1
	volume_envelope 2, 7
	note B_, 1
	octave 4
	duty_cycle 1
	volume_envelope 6, 1
	note D_, 1
	rest 1
	octave 3
	duty_cycle 2
	volume_envelope 8, 4
	note A_, 1
	volume_envelope 2, 7
	note A_, 1
	rest 4
	octave 4
	duty_cycle 1
	volume_envelope 6, 1
	note C_, 1
	rest 1
	octave 3
	duty_cycle 2
	volume_envelope 8, 4
	note F_, 1
	volume_envelope 2, 7
	note F_, 1
	rest 2
	volume_envelope 8, 4
	note A_, 1
	volume_envelope 2, 7
	note A_, 1
	duty_cycle 1
	volume_envelope 6, 1
	octave 4
	note C_, 1
	rest 1
	octave 3
	duty_cycle 2
	volume_envelope 8, 4
	note G_, 1
	volume_envelope 2, 7
	note G_, 1
	octave 4
	rest 4
	duty_cycle 1
	volume_envelope 6, 1
	note D_, 1
	rest 3
	duty_cycle 2
	octave 3
	volume_envelope 8, 4
	note G_, 2
	note B_, 1
	volume_envelope 2, 7
	note B_, 1
	octave 4
	duty_cycle 1
	volume_envelope 6, 1
	note D_, 1
	rest 1
	octave 3
	duty_cycle 2
	volume_envelope 8, 4
	note A_, 1
	volume_envelope 2, 7
	note A_, 1
	rest 4
	octave 4
	duty_cycle 1
	volume_envelope 6, 1
	note C_, 1
	rest 1
	duty_cycle 2
	volume_envelope 8, 4
	note C_, 1
	volume_envelope 2, 7
	note C_, 1
	rest 2
	octave 3
	volume_envelope 8, 4
	note A_, 1
	volume_envelope 2, 7
	note A_, 1
	duty_cycle 1
	octave 4
	volume_envelope 6, 1
	note C_, 1
	rest 1
	octave 3
	duty_cycle 2
	volume_envelope 8, 4
	note B_, 1
	volume_envelope 2, 7
	note B_, 1
	sound_jump mus_tcg_pcmainmenu_1_mainloop1

mus_tcg_pcmainmenu_2:
	gbs_switch 1
	note_type 4, 12, 0
	volume_envelope 12, 0
	duty_cycle 2
	octave 1
	stereo_panning TRUE, TRUE
	note_type 7, 12, 0
	octave 3
mus_tcg_pcmainmenu_2_mainloop1:
	rest 4
	duty_cycle 1
	volume_envelope 6, 1
	note G_, 1
	rest 3
	duty_cycle 2
	volume_envelope 11, 4
	note B_, 2
	octave 4
	note D_, 1
	volume_envelope 2, 7
	note D_, 1
	octave 3
	duty_cycle 1
	volume_envelope 6, 1
	note G_, 1
	rest 1
	octave 4
	duty_cycle 2
	volume_envelope 11, 4
	note C_, 1
	volume_envelope 3, 7
	note C_, 1
	rest 4
	octave 3
	duty_cycle 1
	volume_envelope 6, 1
	note F_, 1
	rest 1
	duty_cycle 2
	volume_envelope 11, 4
	note A_, 1
	volume_envelope 3, 7
	note A_, 1
	rest 2
	octave 4
	volume_envelope 11, 4
	note C_, 1
	volume_envelope 3, 7
	note C_, 1
	octave 3
	duty_cycle 1
	volume_envelope 6, 1
	note F_, 1
	rest 1
	duty_cycle 2
	volume_envelope 11, 4
	note B_, 1
	volume_envelope 3, 7
	note B_, 1
	rest 4
	duty_cycle 1
	volume_envelope 6, 1
	note G_, 1
	rest 3
	duty_cycle 2
	volume_envelope 11, 4
	note B_, 2
	octave 4
	note D_, 1
	volume_envelope 2, 7
	note D_, 1
	octave 3
	duty_cycle 1
	volume_envelope 6, 1
	note G_, 1
	rest 1
	octave 4
	duty_cycle 2
	volume_envelope 11, 4
	note C_, 1
	volume_envelope 3, 7
	note C_, 1
	rest 4
	octave 3
	duty_cycle 1
	volume_envelope 6, 1
	note F_, 1
	rest 1
	octave 4
	duty_cycle 2
	volume_envelope 11, 4
	note E_, 1
	volume_envelope 3, 7
	note E_, 1
	rest 2
	volume_envelope 11, 4
	note C_, 1
	volume_envelope 3, 7
	note C_, 1
	duty_cycle 1
	volume_envelope 6, 1
	octave 3
	note F_, 1
	rest 1
	octave 4
	duty_cycle 2
	volume_envelope 11, 4
	note D_, 1
	volume_envelope 3, 7
	note D_, 1
	sound_jump mus_tcg_pcmainmenu_2_mainloop1

mus_tcg_pcmainmenu_3:
	gbs_switch 2
	note_type 4, 12, 0
	volume_envelope 12, 0
	octave 2
	stereo_panning TRUE, TRUE
	note_type 7, 12, 0
	volume_envelope 2, 0
	volume_envelope 2, 1
mus_tcg_pcmainmenu_3_mainloop1:
	note G_, 1
	rest 1
	note G_, 1
	rest 1
	note_type 1, 2, 1
	note As, 4
	note B_, 3
	note_type 7, 2, 1
	note B_, 1
	rest 1
	octave 3
	note C_, 1
	rest 1
	note C_, 1
	note Cs, 2
	note D_, 2
	octave 2
	note G_, 1
	note Fs, 1
	note F_, 1
	rest 1
	note F_, 1
	rest 1
	note_type 1, 2, 1
	note Gs, 4
	note A_, 3
	note_type 7, 2, 1
	note A_, 1
	rest 1
	note As, 1
	rest 1
	note As, 1
	note B_, 2
	octave 3
	note C_, 2
	octave 2
	note F_, 1
	note Fs, 1
	note G_, 1
	rest 1
	note G_, 1
	rest 1
	note_type 1, 2, 1
	note As, 4
	note B_, 3
	note_type 7, 2, 1
	note B_, 1
	rest 1
	octave 3
	note C_, 1
	rest 1
	note C_, 1
	note Cs, 2
	note D_, 2
	octave 2
	note G_, 1
	note Fs, 1
	note F_, 1
	rest 1
	note F_, 1
	rest 1
	note_type 1, 2, 1
	note B_, 4
	octave 3
	note C_, 3
	note_type 7, 2, 1
	note C_, 1
	rest 1
	note_type 1, 2, 1
	note Fs, 4
	note G_, 3
	note_type 7, 2, 1
	note G_, 1
	note F_, 1
	note C_, 2
	note F_, 2
	note_type 1, 2, 1
	note C_, 3
	octave 2
	note B_, 3
	note As, 3
	note A_, 3
	note Gs, 2
	note_type 7, 2, 1
	sound_jump mus_tcg_pcmainmenu_3_mainloop1

mus_tcg_pcmainmenu_4:
	gbs_switch 3
	toggle_noise 0
	note_type 4
	volume_envelope 12, 0
	octave 1
	stereo_panning TRUE, TRUE
	note_type 7
mus_tcg_pcmainmenu_4_mainloop1:
	drum_note 1, 2
	drum_note 7, 1
	drum_note 7, 1
	drum_note 3, 2
	drum_note 7, 1
	drum_note 9, 1
	drum_note 1, 1
	drum_note 5, 1
	drum_note 7, 1
	drum_note 1, 1
	drum_note 3, 2
	drum_note 7, 1
	drum_note 9, 1
	drum_note 1, 2
	drum_note 7, 1
	drum_note 7, 1
	drum_note 3, 2
	drum_note 7, 1
	drum_note 9, 1
	drum_note 1, 1
	drum_note 5, 1
	drum_note 7, 1
	drum_note 1, 1
	drum_note 3, 2
	drum_note 7, 1
	drum_note 9, 1
	drum_note 1, 2
	drum_note 7, 1
	drum_note 7, 1
	drum_note 3, 2
	drum_note 7, 1
	drum_note 9, 1
	drum_note 1, 1
	drum_note 5, 1
	drum_note 7, 1
	drum_note 1, 1
	drum_note 3, 2
	drum_note 7, 1
	drum_note 9, 1
	drum_note 1, 2
	drum_note 7, 1
	drum_note 7, 1
	drum_note 3, 2
	drum_note 7, 1
	drum_note 9, 1
	drum_note 1, 1
	drum_note 5, 1
	drum_note 7, 1
	drum_note 1, 1
	drum_note 3, 2
	drum_note 7, 1
	drum_note 9, 1
	drum_note 1, 2
	drum_note 7, 1
	drum_note 7, 1
	drum_note 3, 2
	drum_note 7, 1
	drum_note 9, 1
	drum_note 1, 1
	drum_note 5, 1
	drum_note 7, 1
	drum_note 1, 1
	drum_note 3, 2
	drum_note 7, 1
	drum_note 9, 1
	drum_note 1, 2
	drum_note 7, 1
	drum_note 7, 1
	drum_note 3, 2
	drum_note 7, 1
	drum_note 9, 1
	drum_note 1, 1
	drum_note 5, 1
	drum_note 7, 1
	drum_note 1, 1
	drum_note 3, 2
	drum_note 7, 1
	drum_note 9, 1
	drum_note 1, 2
	drum_note 7, 1
	drum_note 7, 1
	drum_note 3, 2
	drum_note 7, 1
	drum_note 9, 1
	drum_note 1, 1
	drum_note 5, 1
	drum_note 7, 1
	drum_note 1, 1
	drum_note 3, 2
	drum_note 7, 1
	drum_note 9, 1
	drum_note 1, 2
	drum_note 7, 1
	drum_note 7, 1
	drum_note 3, 2
	drum_note 7, 1
	drum_note 9, 1
	drum_note 1, 1
	drum_note 5, 1
	drum_note 9, 1
	note_type 1
	drum_note 5, 4
	drum_note 5, 3
	note_type 7
	drum_note 3, 2
	drum_note 3, 1
	drum_note 3, 1
	sound_jump mus_tcg_pcmainmenu_4_mainloop1

	.align 4
	.global mus_tcg_pcmainmenu_Header
mus_tcg_pcmainmenu_Header:
	.byte 4	@ NumTrks
	.byte 0	@ NumBlks
	.byte 0	@ Priority
	.byte 0	@ Reverb

	.int voicegroup000

	.int mus_tcg_pcmainmenu_1
	.int mus_tcg_pcmainmenu_2
	.int mus_tcg_pcmainmenu_3
	.int mus_tcg_pcmainmenu_4
