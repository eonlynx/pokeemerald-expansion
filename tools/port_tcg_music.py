#!/usr/bin/env python3
"""Convert Pokemon TCG (GBC) RGBDS music channels to GBA m4a assembly.

The converter intentionally emits native m4a data using the CGB voice types
already supported by the engine. It expands loops/calls into a linear event
stream, so the output has no dependency on a GBC interpreter.
"""

from __future__ import annotations

import argparse
import re
from dataclasses import dataclass
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
OUT_DIR = ROOT / "sound" / "songs" / "tcg"
VOICEGROUP_PATH = ROOT / "sound" / "voicegroups" / "tcg_gbc.inc"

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

# Hoenn/Emerald-only families are intentionally never touched.
HOENN_EXCLUDED = [
    "MUS_ROUTE101", "MUS_ROUTE110", "MUS_ROUTE120", "MUS_ROUTE104",
    "MUS_ROUTE119", "MUS_ROUTE113", "MUS_ROUTE122", "MUS_LITTLEROOT",
    "MUS_PETALBURG", "MUS_OLDALE", "MUS_VERDANTURF", "MUS_RUSTBORO",
    "MUS_SLATEPORT", "MUS_MAUVILLE", "MUS_DEWFORD", "MUS_LAVARIDGE",
    "MUS_FALLARBOR", "MUS_LILYCOVE", "MUS_MOSSDEEP", "MUS_SOOTOPOLIS",
    "MUS_EVER_GRANDE", "MUS_PACIFIDLOG", "MUS_VS_AQUA_MAGMA",
    "MUS_VS_AQUA_MAGMA_LEADER", "MUS_VS_WILD", "MUS_VS_TRAINER",
    "MUS_VS_GYM_LEADER", "MUS_VS_ELITE_FOUR", "MUS_VS_CHAMPION",
    "MUS_VS_RIVAL", "MUS_CONTEST", "MUS_CONTEST_LOBBY",
    "MUS_CONTEST_WINNER", "MUS_CONTEST_RESULTS", "MUS_B_FRONTIER",
    "MUS_B_ARENA", "MUS_B_PYRAMID", "MUS_B_PALACE", "MUS_B_TOWER",
    "MUS_B_DOME", "MUS_B_PIKE", "MUS_B_FACTORY",
]

NOTE_NAMES = ["C_", "C#", "D_", "D#", "E_", "F_", "F#", "G_", "G#", "A_", "A#", "B_"]
M4A_NAMES = ["Cn", "Cs", "Dn", "Ds", "En", "Fn", "Fs", "Gn", "Gs", "An", "As", "Bn"]
DRUM_NOTES = {
    "bass": "C_",
    "snare1": "D_",
    "snare2": "E_",
    "snare3": "F_",
    "snare4": "G_",
    "snare5": "B_",
    "noise2": "C_",
    "noise6": "D_",
    "noise8": "E_",
    "noisea": "F_",
    "noiseb": "G_",
}

# Durations for which MPlayDef.s defines Nxx/Wxx constants.
M4A_DURS = list(range(1, 25)) + [28, 30, 32, 36, 40, 42, 44, 48, 52, 54,
                                 56, 60, 64, 66, 68, 72, 76, 78, 80, 84,
                                 88, 90, 92, 96]


def split_duration(dur: int) -> list[int]:
    dur = max(1, dur)
    chunks = []
    while dur > 0:
        chunk = max(d for d in M4A_DURS if d <= dur)
        chunks.append(chunk)
        dur -= chunk
    return chunks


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


def note_name(pitch: str, octave: int) -> str:
    pitch = pitch.replace("♯", "#")
    if pitch not in NOTE_NAMES:
        # TCG uses C#/D#/...; tolerate Cs/Ds forms as well.
        alt = {"Cs": "C#", "Ds": "D#", "Fs": "F#", "Gs": "G#", "As": "A#"}
        pitch = alt.get(pitch, "C_")
    idx = NOTE_NAMES.index(pitch)
    return f"{M4A_NAMES[idx]}{max(0, min(8, octave + 1))}"


def pan_text(left: bool, right: bool) -> str:
    if left and not right:
        return "c_v-32"
    if right and not left:
        return "c_v+32"
    return "c_v+0"


def render_events(track: str, events: list[dict]) -> list[str]:
    lines: list[str] = []
    for ev in events:
        if ev["type"] == "label":
            lines.append(f"{track}_{ev['name']}:")
        elif ev["type"] == "goto":
            lines.append("    .byte GOTO")
            lines.append(f"    .word {track}_{ev['label']}")
        elif ev["type"] == "fine":
            lines.append("    .byte FINE")
        elif ev["type"] == "cmd":
            lines.append(f"    .byte {ev['text']}")
        elif ev["type"] == "note":
            note = ev["note"]
            for chunk in split_duration(ev["dur"]):
                # Deliberately retrigger long notes instead of using TIE/EOT.
                # m4a leaves a channel in tied state until EOT; omitting EOT
                # corrupts subsequent command parsing and can hang the mixer.
                lines.append(f"    .byte N{chunk:02d}, {note}")
        elif ev["type"] == "rest":
            for chunk in split_duration(ev["dur"]):
                lines.append(f"    .byte W{chunk:02d}")
    if not events or events[-1]["type"] not in ("fine", "goto"):
        lines.append("    .byte FINE")
    return lines


def simulate_channel(tokens: list[Token], labels: dict[str, int], channel: int) -> list[dict]:
    events: list[dict] = []
    speed = 4
    octave = 3
    duty = 2
    voice = 0 if channel == 1 else 4 if channel == 2 else 8
    if channel == 4:
        voice = 15
    volume = 12
    pan = "c_v+0"
    pending_tie = False
    mainloop_label = None
    label_seq = 0
    pc = 0
    call_stack: list[int] = []
    loop_stack: list[tuple[int, int]] = []
    steps = 0

    def emit_control(text: str) -> None:
        nonlocal volume, pan, voice
        if text.startswith("VOL "):
            volume = int(text.split()[1])
        elif text.startswith("PAN "):
            pan = text.split(None, 1)[1]
        elif text.startswith("VOICE "):
            voice = int(text.split()[1])
        events.append({"type": "cmd", "text": text})

    while 0 <= pc < len(tokens):
        steps += 1
        if steps > 2_000_000:
            raise RuntimeError("channel expansion exceeded step limit")
        tok = tokens[pc]
        cmd, args = tok.cmd, tok.args
        if cmd == "MainLoop":
            label_seq += 1
            mainloop_label = f"mainloop{label_seq}"
            events.append({"type": "label", "name": mainloop_label})
            pc += 1
        elif cmd == "EndMainLoop":
            if mainloop_label:
                events.append({"type": "goto", "label": mainloop_label})
            else:
                events.append({"type": "fine"})
            return events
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
            events.append({"type": "fine"})
            return events
        elif cmd == "speed":
            speed = max(1, parse_int(args[0] if args else "4", 4))
            pc += 1
        elif cmd == "octave":
            octave = parse_int(args[0] if args else "3", 3)
            pc += 1
        elif cmd == "inc_octave":
            octave += 1
            pc += 1
        elif cmd == "dec_octave":
            octave -= 1
            pc += 1
        elif cmd == "duty":
            duty = max(0, min(3, parse_int(args[0] if args else "2", 2)))
            if channel in (1, 2):
                new_voice = duty if channel == 1 else 4 + duty
                if new_voice != voice:
                    emit_control(f"VOICE, {new_voice}")
            pc += 1
        elif cmd == "wave":
            wave = max(0, min(6, parse_int(args[0] if args else "0", 0)))
            new_voice = 8 + wave
            if new_voice != voice:
                emit_control(f"VOICE, {new_voice}")
            pc += 1
        elif cmd == "volume_envelope":
            vol = max(0, min(15, parse_int(args[0] if args else "12", 12)))
            new_vol = min(127, vol * 8)
            if new_vol != volume:
                emit_control(f"VOL, {new_vol}")
            pc += 1
        elif cmd == "stereo_panning":
            left = (args[0] if args else "TRUE").upper() in ("TRUE", "1")
            right = (args[1] if len(args) > 1 else "TRUE").upper() in ("TRUE", "1")
            new_pan = pan_text(left, right)
            if new_pan != pan:
                emit_control(f"PAN, {new_pan}")
            pc += 1
        elif cmd == "note":
            if len(args) < 2:
                pc += 1
                continue
            pitch, length = args[0], parse_int(args[1], 1)
            dur = max(1, (length + 1) * speed)
            nn = note_name(pitch, octave)
            if pending_tie and events and events[-1]["type"] == "note" and events[-1]["note"] == nn:
                events[-1]["dur"] += dur
            else:
                events.append({"type": "note", "note": nn, "dur": dur})
            pending_tie = False
            pc += 1
        elif cmd == "rest":
            length = parse_int(args[0] if args else "1", 1)
            events.append({"type": "rest", "dur": max(1, (length + 1) * speed)})
            pending_tie = False
            pc += 1
        elif cmd in DRUM_NOTES:
            length = parse_int(args[0] if args else "1", 1)
            dur = max(1, (length + 1) * speed)
            nn = note_name(DRUM_NOTES[cmd], 1)
            events.append({"type": "note", "note": nn, "dur": dur})
            pending_tie = False
            pc += 1
        elif cmd == "tie":
            pending_tie = True
            pc += 1
        elif cmd in ("vibrato_type", "vibrato_delay", "cutoff", "echo",
                     "frequency_offset", "pitch_offset", "preset",
                     "musicf1", "musicf2", "musicf3", "musicee", "musicef",
                     "unknownmusic0xe2", "unknownmusic0xe7", "unknownmusic0xe8"):
            pc += 1
        else:
            # Unknown macro: skip its arguments without treating them as commands.
            pc += 1
    if not events or events[-1]["type"] not in ("fine", "goto"):
        events.append({"type": "fine"})
    return events


def validate_song(symbol: str, text: str) -> None:
    """Fail generation on structures that can hang or corrupt m4a playback."""
    lines = text.splitlines()
    track_starts = {}
    for i, line in enumerate(lines):
        m = re.match(rf"^{re.escape(symbol)}_([1-4]):$", line.strip())
        if m:
            track_starts[int(m.group(1))] = i
    if sorted(track_starts) != [1, 2, 3, 4]:
        raise ValueError(f"{symbol}: expected tracks 1-4, got {sorted(track_starts)}")

    header_index = next((i for i, line in enumerate(lines) if line.strip() == f"{symbol}:"), None)
    if header_index is None:
        raise ValueError(f"{symbol}: missing song header")
    if ".align 2" not in "\n".join(lines[:min(track_starts.values())]):
        raise ValueError(f"{symbol}: missing .align 2 before track data")
    if ".align 2" not in "\n".join(lines[max(track_starts.values()):header_index]):
        raise ValueError(f"{symbol}: missing .align 2 before song header")

    header = lines[header_index:]
    track_count = next((int(m.group(1)) for line in header for m in [re.match(r"\s*\.byte\s+(\d+)\s*@ NumTrks", line)] if m), None)
    if track_count != 4:
        raise ValueError(f"{symbol}: track count is {track_count}, expected 4")
    pointers = [line.strip().split()[-1] for line in header if line.strip().startswith(".word") and line.strip().endswith(tuple(f"_{n}" for n in range(1, 5)))]
    expected = [f"{symbol}_{n}" for n in range(1, 5)]
    if pointers != expected:
        raise ValueError(f"{symbol}: song header pointers {pointers} != {expected}")

    for ch in range(1, 5):
        start = track_starts[ch]
        end = min([i for i in track_starts.values() if i > start] + [header_index])
        body = lines[start:end]
        name = f"{symbol}_{ch}"
        if not body or not body[0].startswith(f"{name}:"):
            raise ValueError(f"{name}: bad track start")
        cmd_lines = [l.strip() for l in body[1:] if l.strip() and not l.strip().startswith("@")]
        if any(l.startswith(".byte TIE") or l.startswith(".byte EOT") for l in cmd_lines):
            raise ValueError(f"{name}: TIE/EOT is forbidden; long notes must be retriggered")
        if not any(l.startswith(".byte N") or l.startswith(".byte W") for l in cmd_lines) and ".byte FINE" not in cmd_lines:
            raise ValueError(f"{name}: empty track has no FINE")
        if ".byte FINE" not in cmd_lines and ".byte GOTO" not in cmd_lines:
            raise ValueError(f"{name}: track does not end in FINE or GOTO")

        # Normalize into events.
        events = []
        labels = {}
        i = 0
        while i < len(body):
            s = body[i].strip()
            if s.startswith(name + "_mainloop"):
                if not s.endswith(":"):
                    raise ValueError(f"{name}: malformed label {s}")
                label = s[:-1]
                if label in labels:
                    raise ValueError(f"{name}: duplicate label {label}")
                labels[label] = len(events)
                events.append(("label", label))
                i += 1
                continue
            if s.startswith(".byte N"):
                m = re.match(r"\.byte\s+N(\d{2}),\s+([A-G][ns]?\d+)$", s)
                if not m or int(m.group(1)) not in M4A_DURS:
                    raise ValueError(f"{name}: invalid note command {s}")
                events.append(("wait", s))
            elif s.startswith(".byte W"):
                m = re.match(r"\.byte\s+W(\d{2})$", s)
                if not m or int(m.group(1)) not in M4A_DURS:
                    raise ValueError(f"{name}: invalid wait command {s}")
                events.append(("wait", s))
            elif s == ".byte GOTO":
                if i + 1 >= len(body) or not body[i + 1].strip().startswith(".word "):
                    raise ValueError(f"{name}: GOTO without target")
                target = body[i + 1].strip().split()[-1]
                if not target.startswith(name + "_"):
                    raise ValueError(f"{name}: cross-track GOTO to {target}")
                events.append(("goto", target))
                i += 2
                continue
            elif s == ".byte FINE":
                events.append(("fine", s))
            elif s.startswith(".byte VOICE"):
                m = re.match(r"\.byte\s+VOICE,\s*(\d+)$", s)
                if not m or not 0 <= int(m.group(1)) <= 15:
                    raise ValueError(f"{name}: invalid VOICE {s}")
            elif s.startswith(".byte VOL"):
                m = re.match(r"\.byte\s+VOL,\s*(\d+)$", s)
                if not m or not 0 <= int(m.group(1)) <= 127:
                    raise ValueError(f"{name}: invalid VOL {s}")
            elif s.startswith(".byte TEMPO"):
                if ch != 1:
                    raise ValueError(f"{name}: TEMPO must only be on track 1")
                m = re.match(r"\.byte\s+TEMPO,\s*(\d+)$", s)
                if not m or not 1 <= int(m.group(1)) <= 255:
                    raise ValueError(f"{name}: invalid TEMPO {s}")
            elif s.startswith(".byte KEYSH"):
                if not re.match(r"\.byte\s+KEYSH,\s*[A-Za-z0-9_+]+$", s):
                    raise ValueError(f"{name}: invalid KEYSH {s}")
            elif s.startswith(".byte PAN"):
                if not re.match(r"\.byte\s+PAN,\s*c_v[+-]\d+$", s):
                    raise ValueError(f"{name}: invalid PAN {s}")
                val = int(re.search(r"c_v([+-]\d+)", s).group(1))
                if not -64 <= val <= 63:
                    raise ValueError(f"{name}: PAN out of range {s}")
            i += 1

        for idx, ev in enumerate(events):
            if ev[0] != "goto":
                continue
            target = ev[1]
            if target not in labels:
                raise ValueError(f"{name}: GOTO target {target} not found")
            start_idx = labels[target]
            if start_idx >= idx:
                raise ValueError(f"{name}: GOTO target {target} is not a backward loop")
            has_wait = False
            for j in range(start_idx, len(events)):
                typ = events[j][0]
                if typ == "wait":
                    has_wait = True
                    break
                if typ in ("goto", "fine"):
                    break
            if not has_wait:
                raise ValueError(f"{name}: zero-tick GOTO loop at {target}")


def convert_track(symbol: str, source: Path) -> str:
    channels = parse_channel_file(source)
    lines = [
        '\t.include "MPlayDef.s"',
        "",
        f"\t.equ {symbol}_grp, voicegroup_tcg_gbc",
        f"\t.equ {symbol}_pri, 0",
        f"\t.equ {symbol}_rev, reverb_set+50",
        f"\t.equ {symbol}_mvl, 80",
        f"\t.equ {symbol}_key, 0",
        f"\t.equ {symbol}_tbs, 1",
        "",
        "\t.section .rodata",
        f"\t.global {symbol}",
        "\t.align 2",
        "",
    ]
    for ch in range(1, 5):
        track = f"{symbol}_{ch}"
        tokens, labels = channels[ch]
        events = simulate_channel(tokens, labels, ch)
        lines.append(f"{track}:")
        lines.append(f"\t.byte KEYSH, {symbol}_key+0")
        if ch == 1:
            lines.append("\t.byte TEMPO, 150")
        lines.append("\t.byte VOL, 96")
        lines.append("\t.byte PAN, c_v+0")
        lines.append(f"\t.byte VOICE, {0 if ch == 1 else 4 if ch == 2 else 8 if ch == 3 else 15}")
        lines.extend(render_events(track, events))
        lines.append("")
    lines.extend([
        "@******************************************************@",
        "\t.align 2",
        "",
        f"{symbol}:",
        "\t.byte 4\t@ NumTrks",
        "\t.byte 0\t@ NumBlks",
        f"\t.byte {symbol}_pri\t@ Priority",
        f"\t.byte {symbol}_rev\t@ Reverb",
        "",
        f"\t.word {symbol}_grp",
        "",
    ])
    for ch in range(1, 5):
        lines.append(f"\t.word {symbol}_{ch}")
    lines.extend(["", "\t.end", ""])
    text = "\n".join(lines)
    validate_song(symbol, text)
    return text


def write_voicegroup() -> None:
    out = ["voice_group tcg_gbc"]
    for duty in range(4):
        out.append(f"\tvoice_square_1 60, 0, 0, {duty}, 0, 0, 15, 0")
    for duty in range(4):
        out.append(f"\tvoice_square_2 60, 0, {duty}, 0, 0, 15, 0")
    for wave in range(7):
        out.append(f"\tvoice_programmable_wave 60, 0, TCG_Wave{wave}, 0, 0, 15, 0")
    out.append("\tvoice_noise 60, 0, 0, 0, 0, 15, 0")
    for _ in range(128 - 16):
        out.append("\tvoice_square_1 60, 0, 0, 2, 0, 0, 15, 0")
    out.extend([
        "",
        "\t.align 2",
        "TCG_Wave0:",
        "\t.byte 0x79, 0xBD, 0xFF, 0xFF, 0xFF, 0xFF, 0xFD, 0xB9",
        "\t.byte 0x75, 0x31, 0x00, 0x00, 0x00, 0x00, 0x01, 0x35",
        "TCG_Wave1:",
        "\t.byte 0x01, 0x12, 0x23, 0x34, 0x45, 0x56, 0x67, 0x77",
        "\t.byte 0x88, 0x99, 0xAA, 0xBB, 0xCC, 0xDD, 0xEE, 0xFF",
        "TCG_Wave2:",
        "\t.byte 0x46, 0x8A, 0xCC, 0xCC, 0xCC, 0xCC, 0xCA, 0x86",
        "\t.byte 0x42, 0x11, 0x00, 0x00, 0x00, 0x00, 0x01, 0x12",
        "TCG_Wave3:",
        "\t.byte 0x7A, 0xDF, 0xFF, 0xDA, 0x74, 0x10, 0x00, 0x14",
        "\t.byte 0x7A, 0xDF, 0xFF, 0xDA, 0x74, 0x10, 0x00, 0x14",
        "TCG_Wave4:",
        "\t.byte 0xEE, 0xEE, 0xEE, 0xEE, 0xEE, 0xEE, 0xEE, 0xEE",
        "\t.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00",
        "TCG_Wave5:",
        "\t.byte 0xEE, 0xEE, 0xEE, 0xEE, 0xEE, 0xEE, 0xED, 0xCB",
        "\t.byte 0x21, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00",
        "TCG_Wave6:",
        "\t.byte 0xCC, 0xCC, 0xCC, 0xCC, 0xBC, 0xCC, 0xBC, 0xCC",
        "\t.byte 0xC0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x0B",
        "",
    ])
    VOICEGROUP_PATH.write_text("\n".join(out), encoding="utf-8", newline="\n")


def generate_tracks() -> None:
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    write_voicegroup()
    for name, rel in TRACKS:
        source = ROOT / rel
        symbol = f"mus_tcg_{name}"
        text = convert_track(symbol, source)
        (OUT_DIR / f"{symbol}.s").write_text(text, encoding="utf-8", newline="\n")
        print(f"generated {symbol}.s from {source.relative_to(ROOT)}")


def update_song_table() -> None:
    """Point only the selected FireRed BGM entries at generated TCG symbols."""
    path = ROOT / "sound" / "song_table.inc"
    lines = path.read_text(encoding="utf-8").splitlines(keepends=True)
    changed = 0
    out = []
    pattern = re.compile(r"^(\s*)song\s+(mus_[a-zA-Z0-9_]+),\s*([^,]+),\s*([^,\s]+)(.*)$")
    for line in lines:
        m = pattern.match(line.rstrip("\r\n"))
        if not m:
            out.append(line)
            continue
        indent, label, player, unknown, tail = m.groups()
        mus_name = "MUS_" + label[4:].upper()
        target = REPLACEMENTS.get(mus_name)
        if not target:
            out.append(line)
            continue
        newline = "\n" if line.endswith("\n") else ""
        out.append(f"{indent}song mus_tcg_{target}, {player}, {unknown}{tail}{newline}")
        changed += 1
    if changed == 0 and sum(1 for line in lines if "mus_tcg_" in line) >= len(REPLACEMENTS):
        print("song table already points at the generated TCG tracks")
        return
    if changed != len(REPLACEMENTS):
        raise RuntimeError(
            f"expected {len(REPLACEMENTS)} FireRed song-table replacements, changed {changed}"
        )
    path.write_text("".join(out), encoding="utf-8", newline="")
    print(f"updated {changed} FireRed BGM entries in {path.relative_to(ROOT)}")


def verify_generated() -> None:
    for name, _ in TRACKS:
        symbol = f"mus_tcg_{name}"
        path = OUT_DIR / f"{symbol}.s"
        if not path.exists():
            raise FileNotFoundError(path)
        validate_song(symbol, path.read_text(encoding="utf-8"))
    print(f"validated {len(TRACKS)} generated TCG tracks")


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--no-generate", action="store_true")
    parser.add_argument("--write-table", action="store_true")
    parser.add_argument("--verify", action="store_true")
    args = parser.parse_args()
    if not args.no_generate:
        generate_tracks()
    if args.verify:
        verify_generated()
    if args.write_table:
        update_song_table()


if __name__ == "__main__":
    main()
