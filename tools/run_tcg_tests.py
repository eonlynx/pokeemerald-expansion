#!/usr/bin/env python3
"""Unified TCG test runner.

Runs three independent layers and prints one summary:
  1. Native host harness under build/tcg_host_test (real pure TCG modules).
  2. Static audits and deck validation via tools/run_tcg_audits.py.
  3. ROM tests: builds a headless test ELF when stale, patches the test-runner
     arguments in pure Python, and executes each TCG ROM test file directly in
     tools/mgba/mgba-rom-test.exe (no manual ELF patching or hydra needed).

All H4.1-H4.4 layers are expected to be green: native harness, 19 static
audits and every TCG ROM suite (baseline, attack rules, Powers, catalog,
render, invariants, flow and Trainers).
"""

import argparse
import os
import re
import shutil
import struct
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
TOOLS = ROOT / "tools"
HOST_DIR = ROOT / "build/tcg_host_test"
HOST_EXE = HOST_DIR / ("tcg_host_test.exe" if os.name == "nt" else "tcg_host_test")

HOST_SOURCES = [
    "src/tcg_hand.c",
    "src/tcg_turn.c",
    "src/tcg_field.c",
    "src/tcg_trainer_rules.c",
    "src/tcg_trainer_cards.c",
    "src/tcg_flow.c",
    "src/tcg_attack_rules.c",
]

ROM_TEST_SUPPORT = [
    "test/test_runner.c",
    "test/test_runner_args.c",
    "test/test_runner_battle.c",
    "test/test_test_runner.c",
]

# Every TCG ROM suite runs by default; all are expected to be green.
ROM_TEST_FILES = [
    "test/tcg/tcg_render_baseline.c",
    "test/tcg/tcg_invariants.c",
    "test/tcg/tcg_flow.c",
    "test/tcg/tcg_trainers.c",
    "test/tcg/tcg_effects_baseline.c",
    "test/tcg/tcg_effects_attacks.c",
    "test/tcg/tcg_powers.c",
    "test/tcg/tcg_catalog.c",
]

TEST_ELF = ROOT / "pokefirered-test.elf"
ROM_WORK_DIR = ROOT / "build/tcg_rom_tests"


def tool_env():
    env = os.environ.copy()
    if os.name == "nt":
        extra = [
            r"C:\msys64\mingw64\bin",
            r"C:\devkitPro\msys2\mingw64\bin",
            r"C:\devkitPro\devkitARM\bin",
        ]
        current = env.get("PATH", "")
        parts = [p for p in current.split(os.pathsep) if p]
        for entry in reversed(extra):
            if entry.lower() not in [p.lower() for p in parts]:
                parts.insert(0, entry)
        env["PATH"] = os.pathsep.join(parts)
    return env


def find_host_compiler():
    compiler = shutil.which("gcc")
    if compiler:
        return compiler
    candidates = [
        Path(r"C:\msys64\mingw64\bin\gcc.exe"),
        Path(os.environ.get("DEVKITPRO", r"C:\devkitPro")) / "msys2/mingw64/bin/gcc.exe",
        Path(os.environ.get("DEVKITPRO", r"C:\devkitPro")) / "msys2/usr/bin/gcc.exe",
    ]
    for candidate in candidates:
        if candidate.is_file():
            return str(candidate)
    return None


def build_native_host():
    main_c = HOST_DIR / "main.c"
    stub_dir = HOST_DIR / "stub"
    if not main_c.is_file() or not stub_dir.is_dir():
        return False, "native harness sources are not provisioned under build/tcg_host_test"
    compiler = find_host_compiler()
    if compiler is None:
        if HOST_EXE.is_file():
            return True, "using existing native harness binary"
        return False, "host gcc not found and no prebuilt native harness binary exists"

    newest_source = max(
        [main_c.stat().st_mtime]
        + [p.stat().st_mtime for p in stub_dir.rglob("*.h")]
        + [(ROOT / src).stat().st_mtime for src in HOST_SOURCES]
        + [(ROOT / path).stat().st_mtime
           for path in ("src/tcg.c", "src/data/tcg_cards.h", "src/data/moves_info.h")
           if (ROOT / path).is_file()]
        + [(ROOT / "include" / header).stat().st_mtime
           for header in ("tcg_flow.h", "tcg_hand.h", "tcg_turn.h", "tcg_field.h",
                          "tcg_trainer_rules.h", "tcg_visual.h", "tcg_message.h",
                          "tcg_attack_rules.h")
           if (ROOT / "include" / header).is_file()]
    )
    if HOST_EXE.is_file() and HOST_EXE.stat().st_mtime >= newest_source:
        return True, "native harness is up to date"

    cmd = [
        compiler,
        "-std=gnu17",
        "-O0",
        "-g",
        "-ffunction-sections",
        "-fdata-sections",
        "-Wl,--gc-sections",
        "-include",
        str(stub_dir / "global.h"),
        "-include",
        str(stub_dir / "battle.h"),
        "-I",
        str(stub_dir),
        "-I",
        str(ROOT / "include"),
        str(main_c),
        *[str(ROOT / src) for src in HOST_SOURCES],
        "-o",
        str(HOST_EXE),
    ]
    print("Building native harness:", " ".join(cmd))
    result = subprocess.run(cmd, cwd=ROOT, env=tool_env())
    if result.returncode != 0:
        return False, f"native harness build failed (exit {result.returncode})"
    return True, "native harness built"


def find_make():
    make = shutil.which("make")
    if make:
        return make
    for candidate in (
        Path(r"C:\msys64\usr\bin\make.exe"),
        Path(r"C:\devkitPro\msys2\usr\bin\make.exe"),
    ):
        if candidate.is_file():
            return str(candidate)
    return None


def test_elf_is_stale():
    if not TEST_ELF.is_file():
        return True
    elf_mtime = TEST_ELF.stat().st_mtime
    watched_roots = [ROOT / "src", ROOT / "include", ROOT / "test/tcg"]
    for root in watched_roots:
        if not root.is_dir():
            continue
        for pattern in ("*.c", "*.h"):
            for path in root.rglob(pattern):
                if path.stat().st_mtime > elf_mtime:
                    return True
    return False


def build_test_elf(force=False):
    """Build the minimal test ELF used by the direct mGBA ROM runner."""
    if not force and not test_elf_is_stale():
        return True, "test ELF is up to date"

    make = find_make()
    if make is None:
        return False, "make not found; cannot build pokefirered-test.elf"

    tcg_tests = sorted(
        str(path.relative_to(ROOT)).replace("\\", "/")
        for path in (ROOT / "test/tcg").glob("*.c")
    )
    test_srcs = " ".join(ROM_TEST_SUPPORT + tcg_tests)
    cmd = [
        make,
        "BUILD=firered",
        "TEST=1",
        f"TEST_SRCS={test_srcs}",
        "CHECK_TOOL_NAMES=",
        "PATCHELF=echo",
        "pokefirered-test.elf",
        "-j12",
    ]
    print("\n=== Building TCG test ELF ===")
    print(" ".join(cmd))
    result = subprocess.run(cmd, cwd=ROOT, env=tool_env())
    if result.returncode != 0:
        return False, f"test ELF build failed (exit {result.returncode})"
    if not TEST_ELF.is_file():
        return False, "test ELF build succeeded but pokefirered-test.elf is missing"
    return True, "test ELF built"


def find_rom_test():
    tool = shutil.which("mgba-rom-test")
    if tool:
        return tool
    candidates = [
        TOOLS / "mgba" / ("mgba-rom-test.exe" if os.name == "nt" else "mgba-rom-test"),
        TOOLS / "mgba" / "mgba-rom-test",
    ]
    for candidate in candidates:
        if candidate.is_file():
            return str(candidate)
    return None


def parse_elf_symbols(data):
    """Return symbol name -> (value, size) from an ELF32 file."""
    if len(data) < 52 or data[:4] != b"\x7fELF" or data[4] != 1:
        raise ValueError("not a 32-bit ELF file")
    e_shoff = struct.unpack_from("<I", data, 32)[0]
    e_shentsize = struct.unpack_from("<H", data, 46)[0]
    e_shnum = struct.unpack_from("<H", data, 48)[0]

    sections = []
    for index in range(e_shnum):
        off = e_shoff + index * e_shentsize
        if off + 40 > len(data):
            break
        _, sh_type, _, _, sh_offset, sh_size, sh_link, _, _, sh_entsize = struct.unpack_from(
            "<IIIIIIIIII", data, off
        )
        sections.append({
            "type": sh_type,
            "offset": sh_offset,
            "size": sh_size,
            "link": sh_link,
            "entsize": sh_entsize,
        })

    symbols = {}
    for section in sections:
        if section["type"] != 2:  # SHT_SYMTAB
            continue
        strtab = sections[section["link"]]
        entsize = section["entsize"] or 16
        count = section["size"] // entsize
        for i in range(count):
            off = section["offset"] + i * entsize
            if off + 16 > len(data):
                break
            st_name, st_value, st_size, _, _, _ = struct.unpack_from("<IIIBBH", data, off)
            if st_name == 0:
                continue
            name_off = strtab["offset"] + st_name
            end = data.find(b"\x00", name_off)
            if end < 0:
                continue
            name = data[name_off:end].decode("ascii", errors="replace")
            symbols[name] = (st_value, st_size)
    return symbols


def patch_test_elf(source_elf, dest_elf, test_filename):
    """Patch the test runner constants on a copy of the test ELF."""
    data = bytearray(Path(source_elf).read_bytes())
    if len(data) < 52 or data[:4] != b"\x7fELF" or data[4] != 1:
        raise ValueError("ROM test source is not a 32-bit ELF file")

    e_phoff = struct.unpack_from("<I", data, 28)[0]
    e_phentsize = struct.unpack_from("<H", data, 42)[0]
    e_phnum = struct.unpack_from("<H", data, 44)[0]
    segments = []
    for i in range(e_phnum):
        off = e_phoff + i * e_phentsize
        p_type, p_offset, p_vaddr, _, p_filesz, _, _, _ = struct.unpack_from("<IIIIIIII", data, off)
        if p_type == 1:  # PT_LOAD
            segments.append((p_vaddr, p_filesz, p_offset))

    def vaddr_to_offset(vaddr):
        for seg_vaddr, seg_size, seg_off in segments:
            if seg_vaddr <= vaddr < seg_vaddr + seg_size:
                return seg_off + (vaddr - seg_vaddr)
        raise ValueError(f"vaddr 0x{vaddr:08x} is outside every PT_LOAD segment")

    symbols = parse_elf_symbols(data)

    def write_symbol(name, blob):
        if name not in symbols:
            raise ValueError(f"symbol {name} not found in test ELF")
        vaddr, size = symbols[name]
        if size != 0 and len(blob) > size:
            raise ValueError(f"patch for {name} ({len(blob)} bytes) exceeds symbol size {size}")
        off = vaddr_to_offset(vaddr)
        data[off:off + len(blob)] = blob

    write_symbol("gTestRunnerHeadless", b"\x01")
    write_symbol("gTestRunnerSkipIsFail", b"\x00")
    write_symbol("gTestRunnerN", b"\x01")
    write_symbol("gTestRunnerI", b"\x00")
    argv = test_filename.encode("ascii") + b"\x00"
    write_symbol("gTestRunnerArgv", argv)

    dest_elf = Path(dest_elf)
    dest_elf.parent.mkdir(parents=True, exist_ok=True)
    dest_elf.write_bytes(data)


def run_rom_test_file(tool, source_elf, test_file):
    ROM_WORK_DIR.mkdir(parents=True, exist_ok=True)
    patched = ROM_WORK_DIR / (Path(test_file).stem + ".elf")
    try:
        patch_test_elf(source_elf, patched, test_file)
    except Exception as exc:
        print(f"ELF patch failed for {test_file}: {exc}")
        return "FAIL", 1

    env = tool_env()

    print(f"\n=== TCG ROM test: {test_file} ===")
    try:
        result = subprocess.run(
            [str(tool), str(patched)],
            cwd=ROOT,
            env=env,
            capture_output=True,
            text=True,
            encoding="utf-8",
            errors="replace",
            timeout=300,
        )
    except subprocess.TimeoutExpired:
        print("TIMEOUT waiting for mgba-rom-test")
        return "FAIL", 124

    combined = (result.stdout or "") + "\n" + (result.stderr or "")
    passed_markers = len(re.findall(r":P", combined))
    failed_markers = len(re.findall(r":(?:F|E|K|A|T)", combined))
    passed = result.returncode == 0 and passed_markers > 0 and failed_markers == 0
    status = "PASS" if passed else "FAIL"
    if passed:
        seen = set()
        for line in combined.splitlines():
            if "GBA Debug:" not in line:
                continue
            if not any(tag in line for tag in (":N", ":P", ":F", "failed", "ASSERT", "TIMEOUT")):
                continue
            if line in seen:
                continue
            seen.add(line)
            print(line)
    else:
        if result.stdout:
            print(result.stdout, end="" if result.stdout.endswith("\n") else "\n")
        if result.stderr:
            print(result.stderr, end="" if result.stderr.endswith("\n") else "\n")
    print(f"=== {test_file}: {status} (exit {result.returncode}, pass markers {passed_markers}, fail markers {failed_markers}) ===")
    return status, 0 if passed else (result.returncode or 1)


def find_test_rom(explicit):
    if explicit:
        path = Path(explicit)
        if not path.is_absolute():
            path = ROOT / path
        return path if path.is_file() else None
    for name in (
        "pokefirered-test.elf",
        "pokefirered-test.gba",
        "pokefirered-test-headless.elf",
        "pokefirered-test-headless.gba",
    ):
        candidate = ROOT / name
        if candidate.is_file():
            return candidate
    return None


def run_step(label, cmd):
    print(f"\n=== {label} ===")
    result = subprocess.run(cmd, cwd=ROOT)
    status = "PASS" if result.returncode == 0 else "FAIL"
    print(f"=== {label}: {status} (exit {result.returncode}) ===")
    return status, result.returncode


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--skip-native", action="store_true")
    parser.add_argument("--skip-audits", action="store_true")
    parser.add_argument("--skip-rom", action="store_true")
    parser.add_argument("--rebuild-rom", action="store_true",
                        help="force rebuilding pokefirered-test.elf before ROM tests")
    parser.add_argument("--rom", help="explicit test ELF for the ROM layer")
    parser.add_argument("--rom-test", action="append", default=[],
                        help="ROM test source file to run (repeatable); defaults to green suites")
    args = parser.parse_args()

    results = []

    if args.skip_native:
        results.append(("native harness", "SKIP", 0, "disabled by --skip-native"))
    else:
        ok, message = build_native_host()
        if not ok:
            results.append(("native harness", "FAIL", 1, message))
        else:
            status, code = run_step("TCG native host harness", [str(HOST_EXE)])
            results.append(("native harness", status, code, message))

    if args.skip_audits:
        results.append(("static audits", "SKIP", 0, "disabled by --skip-audits"))
    else:
        status, code = run_step(
            "TCG static audits and deck validation",
            [sys.executable, str(TOOLS / "run_tcg_audits.py")],
        )
        results.append(("static audits", status, code, "tools/run_tcg_audits.py"))

    if args.skip_rom:
        results.append(("ROM tests", "SKIP", 0, "disabled by --skip-rom"))
    else:
        tool = find_rom_test()
        if tool is None:
            results.append(("ROM tests", "FAIL", 1, "mgba-rom-test not available"))
        else:
            source_elf = find_test_rom(args.rom)
            if source_elf is None or args.rebuild_rom or args.rom is None:
                ok, message = build_test_elf(force=args.rebuild_rom or source_elf is None)
                if not ok:
                    results.append(("ROM tests", "FAIL", 1, message))
                    source_elf = None
                else:
                    exact = ROOT / "pokefirered-test.elf"
                    source_elf = exact if exact.is_file() else source_elf
            if source_elf is not None:
                test_files = args.rom_test or ROM_TEST_FILES
                if source_elf.suffix.lower() != ".elf":
                    status, code = run_step("TCG ROM tests", [tool, str(source_elf)])
                    results.append(("ROM tests", status, code, str(source_elf)))
                else:
                    for test_file in test_files:
                        status, code = run_rom_test_file(tool, source_elf, test_file)
                        results.append((Path(test_file).stem, status, code, test_file))

    print("\n=== TCG test summary ===")
    for label, status, code, detail in results:
        print(f"  {status:4} {label:22} {detail}")

    if any(status == "FAIL" for _, status, _, _ in results):
        print("\nFAIL: at least one TCG test layer failed.")
        return 1
    print("\nPASS: every available TCG test layer passed")
    return 0


if __name__ == "__main__":
    sys.exit(main())
