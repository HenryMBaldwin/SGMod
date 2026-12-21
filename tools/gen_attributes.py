#!/usr/bin/env python3
"""Generate the list of the game's attributes, each with its attribute set, from the game's types."""

import argparse
import re
import sys
from pathlib import Path


REPO = Path(__file__).resolve().parent.parent
DEFAULT_TYPES = REPO / "types/game/NinjaGarden.lua"
DEFAULT_OUTPUT = REPO / "tool/assets/attributes.tsv"
SETS = ["NG_SharedAttributeSet", "NG_PlayerAttributeSet"]


def read_attributes(types):
    rows = []
    for name in SETS:
        body = re.search(rf"^---@class U{name} .*?\n(.*?)^local ", types, re.S | re.M)
        if body is None:
            raise SystemExit(f"error: the game's types have no {name}")
        for attribute in re.findall(r"^---@field (\w+) FGameplayAttributeData$", body.group(1), re.M):
            if not attribute.startswith("META_"):
                rows.append((attribute, name))
    return rows


def render(rows):
    return "".join(f"{attribute}\t{owner}\n" for attribute, owner in rows)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--types", type=Path, default=DEFAULT_TYPES)
    parser.add_argument("--output", type=Path, default=DEFAULT_OUTPUT)
    parser.add_argument("--check", action="store_true", help="fail if the output is out of date")
    arguments = parser.parse_args()
    text = render(read_attributes(arguments.types.read_text(encoding="utf-8")))
    if arguments.check:
        if not arguments.output.is_file() or arguments.output.read_text(encoding="utf-8") != text:
            sys.exit(f"error: {arguments.output} is out of date; run tools/gen_attributes.py")
        return
    arguments.output.write_text(text, encoding="utf-8")
    print(f"wrote {arguments.output}")


if __name__ == "__main__":
    main()
