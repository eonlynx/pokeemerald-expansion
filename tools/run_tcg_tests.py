#!/usr/bin/env python3
"""Unified Phase 0 TCG test runner.

Runs three independent layers and prints one summary:
  1. Native host harness under build/tcg_host_test (real pure TCG modules).
  2. Static audits and deck validation via tools/run_tcg_audits.py.
  3. ROM tests through mgba-rom-test when the tool and a test ROM/ELF exist.

The Phase 0 baseline tests intentionally fail on the still-open H4.1/H4.3/H4.4
bugs; the runner therefore exits non-zero until those phases land.
"""

import argparse
import os
import shutil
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
]


def find_host_compiler():
    compiler = shutil.which("gcc")
    if compiler:
        return compiler
    devkitpro = Path(os.environ.get("DEVKITPRO", r"C:\devkitPro"))
    candidates = [
        devkitpro / "msys2/mingw64/bin/gcc.exe",
        devkitpro / "msys2/usr/bin/gcc.exe",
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
    )
    if HOST_EXE.is_file() and HOST_EXE.stat().st_mtime >= newest_source:
        return True, "native harness is up to date"

    cmd = [
        compiler,
        "-std=gnu17",
        "-O0",
        "-g",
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
    result = subprocess.run(cmd, cwd=ROOT)
    if result.returncode != 0:
        return False, f"native harness build failed (exit {result.returncode})"
    return True, "native harness built"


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


def find_test_rom(explicit):
    if explicit:
        path = Path(explicit)
        if not path.is_absolute():
            path = ROOT / path
        return path if path.is_file() else None
    for name in (
        "pokefirered-test.gba",
        "pokefirered-test.elf",
        "pokefirered-test-headless.gba",
        "pokefirered-test-headless.elf",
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
    parser.add_argument("--rom", help="explicit test ROM/ELF for mgba-rom-test")
    args = parser.parse_args()

    results = []

    if args.skip_native:
        results.append(("native harness", "SKIP", 0, "disabled by --skip-native"))
    else:
        ok, message = build_native_host()
        if not ok:
            results.append(("native harness", "SKIP", 0, message))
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
        rom = find_test_rom(args.rom)
        if tool is None:
            results.append(("ROM tests", "SKIP", 0, "mgba-rom-test not available"))
        elif rom is None:
            results.append(
                (
                    "ROM tests",
                    "SKIP",
                    0,
                    "no test ROM/ELF found (build one or pass --rom)",
                )
            )
        else:
            status, code = run_step("TCG ROM tests", [tool, str(rom)])
            results.append(("ROM tests", status, code, str(rom)))

    print("\n=== TCG test summary ===")
    for label, status, code, detail in results:
        print(f"  {status:4} {label:16} {detail}")

    if any(status == "FAIL" for _, status, _, _ in results):
        print(
            "\nFAIL: at least one layer failed. The Phase 0 native baseline is "
            "expected to stay red until H4.1/H4.3/H4.4 are implemented."
        )
        return 1
    print("\nPASS: every available TCG test layer passed")
    return 0


if __name__ == "__main__":
    sys.exit(main())
