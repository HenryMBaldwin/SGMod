#!/usr/bin/env python3
"""Build release zips laid out like the game folder: the library, and one per example."""

import argparse
import re
import zipfile
from pathlib import Path

REPO = Path(__file__).resolve().parent.parent
UE4SS = "NinjaGarden/Binaries/Win64/ue4ss"
TAGS = "NinjaGarden/Config/Tags/"
# A fixed timestamp makes the same sources give the same zip.
TIMESTAMP = (2026, 1, 1, 0, 0, 0)
SKIPPED_NAMES = {"config.lua", "state.lua", ".keep"}


def version():
    match = re.search(r'^Sgmod\.VERSION = "([^"]+)"', (REPO / "shared/sgmod/sgmod.lua").read_text(), re.M)
    return match.group(1)


def add_file(archive, name, data):
    info = zipfile.ZipInfo(name, TIMESTAMP)
    info.compress_type = zipfile.ZIP_DEFLATED
    info.external_attr = 0o644 << 16
    archive.writestr(info, data)


def add_directory(archive, name):
    info = zipfile.ZipInfo(name, TIMESTAMP)
    info.external_attr = (0o40755 << 16) | 0x10
    archive.writestr(info, b"")


def add_tree(archive, source, target):
    for path in sorted(source.rglob("*")):
        relative = path.relative_to(source)
        skipped = path.name in SKIPPED_NAMES or path.suffix == ".log" or "capture" in relative.parts
        if path.is_file() and not skipped:
            add_file(archive, f"{target}/{relative.as_posix()}", path.read_bytes())


def build_library(out):
    path = out / f"SGMod-{version()}.zip"
    with zipfile.ZipFile(path, "w") as archive:
        add_tree(archive, REPO / "shared/sgmod", f"{UE4SS}/Mods/shared/sgmod")
        add_file(archive, f"{UE4SS}/Mods/shared/sgmod/meta/UE4SS.lua", (REPO / "types/UE4SS/Types.lua").read_bytes())
        add_file(archive, f"{UE4SS}/Mods/shared/sgmod/meta/UE4SS-LICENSE", (REPO / "types/UE4SS/LICENSE").read_bytes())
        signature = REPO / "compat/UE4SS_Signatures/ProcessLocalScriptFunction.lua"
        add_file(archive, f"{UE4SS}/UE4SS_Signatures/ProcessLocalScriptFunction.lua", signature.read_bytes())
        add_directory(archive, TAGS)
    return path


def build_example(out, example):
    path = out / f"{example.name}-{version()}.zip"
    with zipfile.ZipFile(path, "w") as archive:
        add_tree(archive, example, f"{UE4SS}/Mods/{example.name}")
        add_file(archive, f"{UE4SS}/Mods/{example.name}/enabled.txt", b"")
    return path


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--out", type=Path, default=REPO / "dist", help="output folder (default: dist)")
    arguments = parser.parse_args()
    arguments.out.mkdir(parents=True, exist_ok=True)
    built = [build_library(arguments.out)]
    for example in sorted((REPO / "examples").iterdir()):
        if (example / "scripts/main.lua").is_file():
            built.append(build_example(arguments.out, example))
    for path in built:
        print(f"wrote {path}")


if __name__ == "__main__":
    main()
