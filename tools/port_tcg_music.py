#!/usr/bin/env python3
"""Convert Pokemon TCG (GBC) RGBDS music to the GBS assembly format.

This mirrors the audio architecture used by PokemonHnS: the songs are kept in
their original Game Boy command style and executed at runtime by a GBS
interpreter (``src/gbs.c``) that drives the GBA CGB/PSG registers.  Nothing is
converted to DirectSound or to native m4a note streams.

The TCG music engine and the GBS interpreter share the same note encoding
(high nibble = pitch, low nibble = length - 1), so a track mostly maps 1:1.
The remaining commands are translated to their GBS equivalents:

    speed N            -> note_type N, <volume>, <fade/wave>
    volume_envelope    -> volume_envelope
    duty               -> duty_cycle
    wave               -> the wave index used as the note_type envelope
    stereo_panning     -> stereo_panning
    preset             -> volume_envelope + duty_cycle
    MainLoop/EndMainLoop -> label + sound_jump
    music_call/ret     -> inlined while expanding
    tie                -> length is kept, envelope simply retriggers
    music_end          -> sound_ret
"""

from __future__ import annotations

import argparse
import re
from dataclasses import dataclass
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
OUT_DIR = ROOT / "sound" / "songs" / "tcg"
SONG_TABLE = ROOT / "sound" / "song_table.inc"

# Canonical 51-track catalogue. Shared TCG1/TCG2 tracks use the TCG2 revision.
TRACKS = [
    ("titlescreen", "poketcg2-en/src/audio/music/titlescreen.asm"),
    ("duelthemeclubmember", "poketcg2-en/src/audio/music/duelthemeclubmember.asm"),
    ("duelthemeclubmaster", "poketcg2-en/src/audio/music/duelthemeclubmaster.asm"),
    ("duelthemegrandmaster", "poketcg2-en/src/audio/music/duelthemegrandmaster.asm"),
    ("pausemenu", "poketcg2-en/src/audio/music/pausemenu.asm"),
    ("pcmainmenu", "poketcg2-en/src/audio/music/pcmainmenu.asm"),
    ("deckmachine", "poketcg2-en/src/audio/music/deckmachine.asm"),
    ("cardpop", "poketcg2-en/src/audio/music/cardpop.asm"),
    ("overworld", "poketcg2-en/src/audio/music/overworld.asm"),
    ("pokemondome", "poketcg2-en/src/audio/music/pokemondome.asm"),
    ("challengehall", "poketcg2-en/src/audio/music/challengehall.asm"),
    ("club1", "poketcg2-en/src/audio/music/club1.asm"),
    ("club2", "poketcg2-en/src/audio/music/club2.asm"),
    ("club3", "poketcg2-en/src/audio/music/club3.asm"),
    ("ronald", "poketcg2-en/src/audio/music/ronald.asm"),
    ("imakuniblack", "poketcg2-en/src/audio/music/imakuniblack.asm"),
    ("hallofhonor", "poketcg2-en/src/audio/music/hallofhonor.asm"),
    ("credits", "poketcg2-en/src/audio/music/credits.asm"),
    ("matchstartmember", "poketcg2-en/src/audio/music/matchstartmember.asm"),
    ("matchstartclubmaster", "poketcg2-en/src/audio/music/matchstartclubmaster.asm"),
    ("matchstartgrandmaster", "poketcg2-en/src/audio/music/matchstartgrandmaster.asm"),
    ("matchvictory", "poketcg2-en/src/audio/music/matchvictory.asm"),
    ("matchloss", "poketcg2-en/src/audio/music/matchloss.asm"),
    ("matchdraw", "poketcg2-en/src/audio/music/matchdraw.asm"),
    ("boosterpack", "poketcg2-en/src/audio/music/boosterpack.asm"),
    ("medal", "poketcg2-en/src/audio/music/medal.asm"),
    ("herecomesgr", "poketcg2-en/src/audio/music/herecomesgr.asm"),
    ("groverworld", "poketcg2-en/src/audio/music/groverworld.asm"),
    ("fort1", "poketcg2-en/src/audio/music/fort1.asm"),
    ("fort2", "poketcg2-en/src/audio/music/fort2.asm"),
    ("fort3", "poketcg2-en/src/audio/music/fort3.asm"),
    ("fort4", "poketcg2-en/src/audio/music/fort4.asm"),
    ("grcastle", "poketcg2-en/src/audio/music/grcastle.asm"),
    ("grchallengecup", "poketcg2-en/src/audio/music/grchallengecup.asm"),
    ("gamecenter", "poketcg2-en/src/audio/music/gamecenter.asm"),
    ("grblimp", "poketcg2-en/src/audio/music/grblimp.asm"),
    ("duelthemegrmember", "poketcg2-en/src/audio/music/duelthemegrmember.asm"),
    ("duelthemegrleader", "poketcg2-en/src/audio/music/duelthemegrleader.asm"),
    ("duelthemegrking", "poketcg2-en/src/audio/music/duelthemegrking.asm"),
    ("ishihara", "poketcg2-en/src/audio/music/ishihara.asm"),
    ("imakunired", "poketcg2-en/src/audio/music/imakunired.asm"),
    ("matchstartgrleader", "poketcg2-en/src/audio/music/matchstartgrleader.asm"),
    ("matchstartgrexecs", "poketcg2-en/src/audio/music/matchstartgrexecs.asm"),
    ("gamecenterpoweron", "poketcg2-en/src/audio/music/gamecenterpoweron.asm"),
    ("fanfare1", "poketcg2-en/src/audio/music/fanfare1.asm"),
    ("fanfare2", "poketcg2-en/src/audio/music/fanfare2.asm"),
    ("grandmastercupchampion", "poketcg2-en/src/audio/music/grandmastercupchampion.asm"),
    ("boop", "poketcg2-en/src/audio/music/boop.asm"),
    ("sting", "poketcg2-en/src/audio/music/sting.asm"),
    # TCG1-only compositions, kept in the catalogue as alternates.
    ("titlescreen_tcg1", "poketcg/src/audio/music/titlescreen.asm"),
    ("credits_tcg1", "poketcg/src/audio/music/credits.asm"),
]

PRESET_FILE = ROOT / "poketcg2-en" / "src" / "audio" / "presets.asm"

# FireRed-only replacement decisions. Anything not listed here keeps its
# original FireRed track.
REPLACEMENTS = {
    # Title, intro and menus
    "MUS_TITLE": "titlescreen",
    "MUS_RG_NEW_GAME_INTRO": "titlescreen",
    "MUS_RG_NEW_GAME_INSTRUCT": "pcmainmenu",
    "MUS_RG_NEW_GAME_EXIT": "pcmainmenu",
    "MUS_RG_SLOW_PALLET": "overworld",
    "MUS_RG_OAK_LAB": "pcmainmenu",
    "MUS_RG_OAK": "ishihara",
    "MUS_RG_DEX_RATING": "medal",
    "MUS_RG_PHOTO": "cardpop",
    "MUS_RG_UNION_ROOM": "pcmainmenu",
    "MUS_RG_NET_CENTER": "pcmainmenu",
    "MUS_RG_MYSTERY_GIFT": "deckmachine",
    "MUS_RG_JIGGLYPUFF": "imakuniblack",
    # Kanto towns, routes and travel
    "MUS_RG_PALLET": "overworld",
    "MUS_RG_PEWTER": "overworld",
    "MUS_RG_CELADON": "club1",
    "MUS_RG_FUCHSIA": "fort1",
    "MUS_RG_VERMILLION": "grblimp",
    "MUS_RG_CINNABAR": "fort3",
    "MUS_RG_LAVENDER": "fort3",
    "MUS_RG_ROUTE1": "overworld",
    "MUS_RG_ROUTE24": "fort1",
    "MUS_RG_ROUTE3": "fort2",
    "MUS_RG_ROUTE11": "fort4",
    "MUS_RG_CYCLING": "grblimp",
    "MUS_RG_SURF": "grblimp",
    "MUS_RG_SS_ANNE": "grblimp",
    "MUS_RG_SEVII_ROUTE": "grblimp",
    "MUS_RG_SEVII_123": "overworld",
    "MUS_RG_SEVII_45": "fort1",
    "MUS_RG_SEVII_67": "fort2",
    # Kanto buildings and dungeons
    "MUS_RG_POKE_CENTER": "club1",
    "MUS_RG_GYM": "club2",
    "MUS_RG_GAME_CORNER": "gamecenter",
    "MUS_GAME_CORNER": "gamecenter",
    "MUS_RG_ROCKET_HIDEOUT": "groverworld",
    "MUS_RG_SILPH": "groverworld",
    "MUS_RG_POKE_TOWER": "fort3",
    "MUS_RG_POKE_MANSION": "grcastle",
    "MUS_RG_VIRIDIAN_FOREST": "fort1",
    "MUS_RG_MT_MOON": "fort2",
    "MUS_RG_SEVII_CAVE": "fort2",
    "MUS_RG_SEVII_DUNGEON": "fort4",
    "MUS_RG_VICTORY_ROAD": "fort4",
    "MUS_RG_TRAINER_TOWER": "pokemondome",
    # Kanto battles and encounters
    "MUS_RG_VS_WILD": "duelthemeclubmember",
    "MUS_RG_VS_TRAINER": "duelthemeclubmaster",
    "MUS_RG_VS_GYM_LEADER": "duelthemegrandmaster",
    "MUS_RG_VS_CHAMPION": "duelthemegrking",
    "MUS_RG_VS_DEOXYS": "duelthemegrking",
    "MUS_RG_VS_LEGEND": "duelthemegrking",
    "MUS_RG_ENCOUNTER_ROCKET": "herecomesgr",
    "MUS_RG_ENCOUNTER_GIRL": "imakuniblack",
    "MUS_RG_ENCOUNTER_BOY": "matchstartmember",
    "MUS_RG_ENCOUNTER_RIVAL": "ronald",
    "MUS_RG_ENCOUNTER_GYM_LEADER": "matchstartgrleader",
    "MUS_RG_ENCOUNTER_DEOXYS": "matchstartgrexecs",
    "MUS_RG_INTRO_FIGHT": "herecomesgr",
    # FireRed victory themes and fanfares
    "MUS_CAUGHT": "fanfare2",
    "MUS_VICTORY_WILD": "matchvictory",
    "MUS_VICTORY_TRAINER": "matchvictory",
    "MUS_VICTORY_GYM_LEADER": "matchvictory",
    "MUS_VICTORY_LEAGUE": "grandmastercupchampion",
    "MUS_LEVEL_UP": "fanfare1",
    "MUS_HEAL": "fanfare1",
    "MUS_OBTAIN_BADGE": "medal",
    "MUS_OBTAIN_ITEM": "boosterpack",
    "MUS_EVOLVED": "fanfare2",
    "MUS_OBTAIN_TMHM": "boosterpack",
    "MUS_EVOLUTION_INTRO": "fanfare1",
    "MUS_MOVE_DELETED": "sting",
    "MUS_OBTAIN_BERRY": "boosterpack",
    "MUS_HALL_OF_FAME": "hallofhonor",
    "MUS_CREDITS": "credits",
    "MUS_END": "credits",
    "MUS_RG_OBTAIN_KEY_ITEM": "boosterpack",
    "MUS_RG_CAUGHT_INTRO": "fanfare2",
    "MUS_SLOTS_JACKPOT": "grandmastercupchampion",
    "MUS_SLOTS_WIN": "fanfare1",
    "MUS_TOO_BAD": "matchloss",
    "MUS_ROULETTE": "gamecenterpoweron",
}

# Explicitly kept for musical/functional reasons. Listed for documentation and
# to make accidental omissions obvious.
KEPT_ORIGINAL = [
    "MUS_RG_GAME_FREAK",
    "MUS_RG_RIVAL_EXIT",
    "MUS_RG_POKE_FLUTE",
    "MUS_RG_POKE_JUMP",
    "MUS_RG_BERRY_PICK",
    "MUS_EVOLUTION",
    "MUS_RG_FOLLOW_ME",
    "MUS_RG_TEACHY_TV_SHOW",
    "MUS_RG_TEACHY_TV_MENU",
    "MUS_RG_TITLE",
    "MUS_RG_HEAL",
    "MUS_RG_HALL_OF_FAME",
    "MUS_RG_CREDITS",
    "MUS_RG_CAUGHT",
    "MUS_RG_VICTORY_TRAINER",
    "MUS_RG_VICTORY_GYM_LEADER",
    "MUS_RG_VICTORY_WILD",
]

NOTE_SYMBOLS = {
    "C_": "C_",
    "C#": "Cs",
    "Cs": "Cs",
    "D_": "D_",
    "D#": "Ds",
    "Ds": "Ds",
    "E_": "E_",
    "F_": "F_",
    "F#": "Fs",
    "Fs": "Fs",
    "G_": "G_",
    "G#": "Gs",
    "Gs": "Gs",
    "A_": "A_",
    "A#": "As",
    "As": "As",
    "B_": "B_",
}

DRUM_MACROS = {"bass", "noise2", "snare1", "snare2", "noise6", "snare3",
               "noise8", "snare4", "noisea", "noiseb", "snare5"}

# GBS note_type encodes one beat as noteUnitLength * tempo / 256 frames.
# Setting tempo to 256 makes a note of length L last exactly L*speed frames,
# which is the TCG engine's own duration formula.
GBS_TEMPO = 256


@dataclass
class Token:
    cmd: str
    args: list[str]


def split_args(text: str) -> list[str]:
    return [a for a in re.split(r"[\s,]+", text.strip()) if a]


def parse_channel_file(path: Path) -> dict[int, tuple[list[Token], dict[str, int]]]:
    text = path.read_text(encoding="utf-8", errors="ignore")
    channels: dict[int, list[Token]] = {}
    labels: dict[int, dict[str, int]] = {}
    current = None
    for raw in text.splitlines():
        line = raw.split(";", 1)[0].strip()
        if not line:
            continue
        m = re.match(r"^(Music_[A-Za-z0-9_]+)_Ch([1-4]):$", line)
        if m:
            current = int(m.group(2))
            channels.setdefault(current, [])
            labels.setdefault(current, {})
            continue
        if current is None:
            continue
        if line.endswith(":"):
            labels[current][line[:-1]] = len(channels[current])
            continue
        parts = split_args(line)
        if not parts:
            continue
        channels[current].append(Token(parts[0], parts[1:]))
    return {ch: (channels.get(ch, []), labels.get(ch, {})) for ch in range(1, 5)}


def parse_int(value: str, default: int = 0) -> int:
    try:
        return int(value, 0)
    except (TypeError, ValueError):
        return default


def parse_presets() -> dict[int, tuple[int, int]]:
    """Return preset index -> (volume byte, duty byte)."""
    text = PRESET_FILE.read_text(encoding="utf-8", errors="ignore")
    presets: dict[int, tuple[int, int]] = {}
    current = None
    for raw in text.splitlines():
        line = raw.split(";", 1)[0].strip()
        m = re.match(r"^\.preset(\d+)$", line)
        if m:
            current = int(m.group(1))
            continue
        if current is None:
            continue
        m = re.match(r"^db\s+(.*)$", line)
        if m:
            values = [parse_int(v.strip(), 0) for v in m.group(1).split(",")]
            if len(values) >= 2:
                presets[current] = (values[0], values[1])
            current = None
    return presets


def note_symbol(pitch: str) -> str:
    pitch = pitch.replace("\u266f", "#")
    return NOTE_SYMBOLS.get(pitch, "C_")


class ChannelSimulator:
    def __init__(self, tokens: list[Token], labels: dict[str, int], channel: int,
                 presets: dict[int, tuple[int, int]]):
        self.tokens = tokens
        self.labels = labels
        self.channel = channel
        self.presets = presets
        self.events: list[tuple] = []
        self.speed = 4
        self.octave = 1
        self.volume = 12
        self.fade = 0
        self.duty = 2
        self.wave = 0
        self.pan = (True, True)

    def gbs_octave(self) -> int:
        # The TCG wave engine reads its octave table one step higher than the
        # square channels; compensate so the same pitch is produced.
        value = self.octave + (1 if self.channel == 3 else 0)
        return max(1, min(8, value))

    def envelope_nibble(self) -> int:
        # GBS stores the wave pattern in the note_type/envelope low nibble on
        # the wave channel; square/noise channels store the fade rate there.
        return self.wave if self.channel == 3 else self.fade

    def emit_note_type(self) -> None:
        if self.channel == 4:
            self.events.append(("note_type_unit", self.speed))
        else:
            self.events.append(("note_type", self.speed, self.volume, self.envelope_nibble()))

    def emit_volume(self) -> None:
        if self.channel == 4:
            # The TCG noise engine takes its envelope from the noise
            # instrument, not from the track volume command. Keep the track
            # velocity at zero so the instrument envelope byte is used as-is.
            self.events.append(("volume_env", 0, 0))
        else:
            self.events.append(("volume_env", self.volume, self.envelope_nibble()))

    def emit_duty(self) -> None:
        if self.channel in (1, 2):
            self.events.append(("duty", self.duty))

    def emit_octave(self) -> None:
        self.events.append(("octave", self.gbs_octave()))

    def emit_pan(self) -> None:
        self.events.append(("pan", self.pan[0], self.pan[1]))

    def set_volume(self, volume: int, fade: int) -> None:
        if volume != self.volume or fade != self.fade:
            self.volume = volume
            self.fade = fade
            self.emit_volume()

    def set_speed(self, speed: int) -> None:
        speed = max(1, min(255, speed))
        if speed != self.speed:
            self.speed = speed
            self.emit_note_type()

    def set_octave(self, octave: int) -> None:
        octave = max(1, min(8, octave))
        if octave != self.octave:
            self.octave = octave
            self.emit_octave()

    def set_duty(self, duty: int) -> None:
        duty = max(0, min(3, duty))
        if duty != self.duty:
            self.duty = duty
            self.emit_duty()

    def set_wave(self, wave: int) -> None:
        if self.channel != 3:
            return
        wave = max(0, min(6, wave))
        if wave != self.wave:
            self.wave = wave
            self.emit_volume()

    def apply_preset(self, index: int) -> None:
        if index not in self.presets:
            return
        volume_byte, duty_byte = self.presets[index]
        if volume_byte != 0:
            self.set_volume((volume_byte >> 4) & 0xF, volume_byte & 0xF)
        if duty_byte != 0xFF:
            self.set_duty((duty_byte >> 6) & 3)

    def header(self) -> None:
        self.events.append(("gbs_switch", self.channel - 1))
        if self.channel == 1:
            self.events.append(("tempo", GBS_TEMPO))
        if self.channel == 4:
            self.events.append(("toggle_noise", 0))
        self.emit_note_type()
        self.emit_volume()
        self.emit_duty()
        self.emit_octave()
        self.emit_pan()

    def run(self) -> list[tuple]:
        self.header()
        tokens = self.tokens
        labels = self.labels
        mainloop_label = None
        label_seq = 0
        pc = 0
        call_stack: list[int] = []
        loop_stack: list[tuple[int, int]] = []
        steps = 0

        while 0 <= pc < len(tokens):
            steps += 1
            if steps > 3_000_000:
                raise RuntimeError("channel expansion exceeded step limit")
            tok = tokens[pc]
            cmd, args = tok.cmd, tok.args

            if cmd == "MainLoop":
                label_seq += 1
                mainloop_label = f"mainloop{label_seq}"
                self.events.append(("label", mainloop_label))
                pc += 1
            elif cmd == "EndMainLoop":
                if mainloop_label:
                    self.events.append(("jump", mainloop_label))
                else:
                    self.events.append(("end",))
                return self.events
            elif cmd == "Loop":
                count = parse_int(args[0] if args else "1", 1)
                if count == 0:
                    count = 256
                loop_stack.append((pc + 1, count))
                pc += 1
            elif cmd == "EndLoop":
                if not loop_stack:
                    pc += 1
                    continue
                start, count = loop_stack[-1]
                count -= 1
                if count > 0:
                    loop_stack[-1] = (start, count)
                    pc = start
                else:
                    loop_stack.pop()
                    pc += 1
            elif cmd == "music_call":
                if not args or args[0] not in labels:
                    pc += 1
                    continue
                call_stack.append(pc + 1)
                pc = labels[args[0]]
            elif cmd == "music_ret":
                if call_stack:
                    pc = call_stack.pop()
                else:
                    pc += 1
            elif cmd == "music_end":
                self.events.append(("end",))
                return self.events
            elif cmd == "speed":
                self.set_speed(parse_int(args[0] if args else "4", 4))
                pc += 1
            elif cmd == "octave":
                self.set_octave(parse_int(args[0] if args else "1", 1))
                pc += 1
            elif cmd == "inc_octave":
                self.set_octave(self.octave + 1)
                pc += 1
            elif cmd == "dec_octave":
                self.set_octave(self.octave - 1)
                pc += 1
            elif cmd == "duty":
                self.set_duty(parse_int(args[0] if args else "0", 0))
                pc += 1
            elif cmd == "wave":
                self.set_wave(parse_int(args[0] if args else "0", 0))
                pc += 1
            elif cmd == "volume_envelope":
                volume = max(0, min(15, parse_int(args[0] if args else "12", 12)))
                fade = parse_int(args[1] if len(args) > 1 else "0", 0)
                self.set_volume(volume, fade)
                pc += 1
            elif cmd == "stereo_panning":
                left = (args[0] if args else "TRUE").upper() in ("TRUE", "1")
                right = (args[1] if len(args) > 1 else "TRUE").upper() in ("TRUE", "1")
                if (left, right) != self.pan:
                    self.pan = (left, right)
                    self.emit_pan()
                pc += 1
            elif cmd == "preset":
                self.apply_preset(parse_int(args[0] if args else "0", 0))
                pc += 1
            elif cmd == "note":
                if len(args) < 2:
                    pc += 1
                    continue
                pitch = note_symbol(args[0])
                length = max(1, min(16, parse_int(args[1], 1)))
                self.events.append(("note", pitch, length))
                pc += 1
            elif cmd in DRUM_MACROS:
                length = max(1, min(16, parse_int(args[0] if args else "1", 1)))
                # The drum macro name selects the noise instrument index.
                instrument = {
                    "bass": 1, "noise2": 2, "snare1": 3, "snare2": 5,
                    "noise6": 6, "snare3": 7, "noise8": 8, "snare4": 9,
                    "noisea": 10, "noiseb": 11, "snare5": 12,
                }[cmd]
                self.events.append(("drum", instrument, length))
                pc += 1
            elif cmd == "rest":
                length = max(1, min(16, parse_int(args[0] if args else "1", 1)))
                self.events.append(("rest", length))
                pc += 1
            elif cmd == "tie":
                # Keep the following note's length; the envelope restarts but
                # the overall timing matches the original engine.
                self.events.append(("tie",))
                pc += 1
            elif cmd in (
                "vibrato_type", "vibrato_delay", "cutoff", "echo",
                "frequency_offset", "pitch_offset", "musicee", "musicef",
                "musicf1", "musicf2", "musicf3", "sfx_freq", "sfx_env",
                "sfx_duty", "sfx_loop", "sfx_endloop", "sfx_pitch_offset",
                "sfx_wait", "sfx_wave", "sfx_pan", "sfx_sweep_up",
                "sfx_sweep_down", "sfx_end",
            ):
                pc += 1
            else:
                # Unknown macro: skip it without treating its arguments as commands.
                pc += 1

        self.events.append(("end",))
        return self.events


def render_track(symbol: str, channel: int, events: list[tuple]) -> list[str]:
    lines = [f"{symbol}_{channel}:"]
    last_control = None
    for event in events:
        kind = event[0]
        if kind == "gbs_switch":
            lines.append(f"\tgbs_switch {event[1]}")
        elif kind == "tempo":
            lines.append(f"\ttempo {event[1]}")
        elif kind == "toggle_noise":
            lines.append(f"\ttoggle_noise {event[1]}")
        elif kind == "note_type":
            _, unit, volume, fade = event
            lines.append(f"\tnote_type {unit}, {volume}, {fade}")
        elif kind == "note_type_unit":
            lines.append(f"\tnote_type {event[1]}")
        elif kind == "volume_env":
            lines.append(f"\tvolume_envelope {event[1]}, {event[2]}")
        elif kind == "duty":
            lines.append(f"\tduty_cycle {event[1]}")
        elif kind == "octave":
            lines.append(f"\toctave {event[1]}")
        elif kind == "pan":
            left = "TRUE" if event[1] else "FALSE"
            right = "TRUE" if event[2] else "FALSE"
            lines.append(f"\tstereo_panning {left}, {right}")
        elif kind == "note":
            lines.append(f"\tnote {event[1]}, {event[2]}")
        elif kind == "drum":
            lines.append(f"\tdrum_note {event[1]}, {event[2]}")
        elif kind == "rest":
            lines.append(f"\trest {event[1]}")
        elif kind == "tie":
            # No GBS equivalent: the next note simply retriggers.
            continue
        elif kind == "label":
            lines.append(f"{symbol}_{channel}_{event[1]}:")
        elif kind == "jump":
            lines.append(f"\tsound_jump {symbol}_{channel}_{event[1]}")
        elif kind == "end":
            lines.append("\tsound_ret")
        else:
            raise ValueError(f"unknown event {event}")
    if not lines or lines[-1] == f"{symbol}_{channel}:":
        lines.append("\tsound_ret")
    if not any(line.strip() == "sound_ret" or line.strip().startswith("sound_jump")
               for line in lines[1:]):
        lines.append("\tsound_ret")
    return lines


def convert_track(symbol: str, source: Path, presets: dict[int, tuple[int, int]]) -> str:
    channels = parse_channel_file(source)
    lines = [
        '\t.include "asm/macros/asm.inc"',
        '\t.include "asm/macros/gbs.inc"',
        "",
        "\t.section .rodata",
        "\t.align 2",
        "",
    ]
    for ch in range(1, 5):
        tokens, labels = channels[ch]
        sim = ChannelSimulator(tokens, labels, ch, presets)
        events = sim.run()
        lines.extend(render_track(symbol, ch, events))
        lines.append("")

    lines.extend([
        "\t.align 4",
        f"\t.global {symbol}_Header",
        f"{symbol}_Header:",
        "\t.byte 4\t@ NumTrks",
        "\t.byte 0\t@ NumBlks",
        "\t.byte 0\t@ Priority",
        "\t.byte 0\t@ Reverb",
        "",
        "\t.int voicegroup000",
        "",
    ])
    for ch in range(1, 5):
        lines.append(f"\t.int {symbol}_{ch}")
    lines.append("")
    return "\n".join(lines)


def validate_track(symbol: str, text: str) -> None:
    if f"{symbol}_Header:" not in text:
        raise ValueError(f"{symbol}: missing GBS header")
    if "\t.int voicegroup000" not in text:
        raise ValueError(f"{symbol}: header does not reference voicegroup000")
    for ch in range(1, 5):
        if f"{symbol}_{ch}:" not in text:
            raise ValueError(f"{symbol}: missing channel {ch}")
    for line in text.splitlines():
        s = line.strip()
        if s.startswith("note "):
            _, pitch, length = s.split()
            if not 1 <= int(length) <= 16:
                raise ValueError(f"{symbol}: note length out of range: {s}")
        if s.startswith("note_type "):
            unit = int(s.split()[1].rstrip(","))
            if not 1 <= unit <= 255:
                raise ValueError(f"{symbol}: note unit out of range: {s}")


def generate_tracks() -> None:
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    presets = parse_presets()
    for name, rel in TRACKS:
        source = ROOT / rel
        symbol = f"mus_tcg_{name}"
        text = convert_track(symbol, source, presets)
        validate_track(symbol, text)
        (OUT_DIR / f"{symbol}.s").write_text(text, encoding="utf-8", newline="\n")
        print(f"generated {symbol}.s from {source.relative_to(ROOT)}")


def update_song_table() -> None:
    """Register the generated GBS songs in gGBSSongTable.

    gSongTable is left untouched, exactly like PokemonHnS: the GBS table maps a
    song id to a GBS header and is consulted by GetSong().
    """
    lines = SONG_TABLE.read_text(encoding="utf-8").splitlines()
    # Drop a previously generated block so the generator is idempotent.
    for i, line in enumerate(lines):
        if line.strip() == "gGBSSongTable::":
            lines = lines[:i]
            break
    while lines and not lines[-1].strip():
        lines.pop()

    players: dict[str, tuple[str, str]] = {}
    for line in lines:
        m = re.match(r"^\s*song\s+([A-Za-z0-9_]+),\s*([^,]+),\s*([^,\s]+)", line)
        if m:
            players[m.group(1)] = (m.group(2).strip(), m.group(3).strip())

    entries = []
    missing = []
    for mus_id, target in REPLACEMENTS.items():
        label = "mus_" + mus_id[4:].lower()
        if label not in players:
            missing.append(label)
            continue
        music_player, unknown = players[label]
        header = f"mus_tcg_{target}_Header"
        entries.append(f"\tsong_gbs {mus_id}, {header}, {music_player}, {unknown}")

    if missing:
        raise RuntimeError(f"missing original song-table labels: {', '.join(missing)}")

    lines.extend([
        "",
        "\t.align 2",
        "gGBSSongTable::",
        "\t@ GBS songs executed by src/gbs.c on the GBA CGB channels.",
    ])
    lines.extend(entries)
    lines.append("\t.4byte 0xFFFFFFFF")
    SONG_TABLE.write_text("\n".join(lines) + "\n", encoding="utf-8", newline="\n")
    print(f"registered {len(entries)} GBS songs in {SONG_TABLE.relative_to(ROOT)}")


def verify_generated() -> None:
    missing = []
    for name, _ in TRACKS:
        symbol = f"mus_tcg_{name}"
        path = OUT_DIR / f"{symbol}.s"
        if not path.exists():
            missing.append(str(path))
            continue
        validate_track(symbol, path.read_text(encoding="utf-8"))
    if missing:
        raise FileNotFoundError(", ".join(missing))
    print(f"validated {len(TRACKS)} generated TCG tracks")


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--no-generate", action="store_true")
    parser.add_argument("--write-table", action="store_true")
    parser.add_argument("--verify", action="store_true")
    args = parser.parse_args()
    if not args.no_generate:
        generate_tracks()
    if args.write_table:
        update_song_table()
    if args.verify:
        verify_generated()


if __name__ == "__main__":
    main()
