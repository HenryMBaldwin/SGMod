#!/usr/bin/env bash
# Rebuilds this mod's container from the game's GE_Seed_BasicCrit.
set -euo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
repo="$(cd "$here/../.." && pwd)"
re_tools="${SG_RE_TOOLS:-$repo/../serpents-gaze-mod/tools/re}"
cache="${SG_BP_CACHE:-$HOME/.cache/sgmod/blueprints}"
"$repo/tools/blueprints/read.sh" GE_Seed_BasicCrit 0 0 >/dev/null
work="$(mktemp -d "${TMPDIR:-/tmp}/sgmod-effect.XXXXXX")"
trap 'rm -rf "$work"' EXIT
folder="$work/legacy/NinjaGarden/Content/Mods/SGProbeEffect"
mkdir -p "$folder"
python3 "$here/make_effect.py" "$cache/decoded/GE_Seed_BasicCrit.json" "$work/effect.json" \
    /Game/Mods/SGProbeEffect/GE_Gale GE_Gale \
    CritChance:Additive:7 MaxHealth:Multiplicitive:1.5 CritMultiplier:MultiplyCompound:2 MovementSpeed:Override:900
dll="$cache/kismet-analyzer/bin/Release/net10.0/kismet-analyzer.dll"
nix-shell -p dotnet-sdk_10 --run \
    "dotnet '$dll' --ue-version VER_UE5_8 -m '$re_tools/game.usmap' from-json '$folder/GE_Gale.uasset' < '$work/effect.json'"
libstdcxx="$(nix-build '<nixpkgs>' -A stdenv.cc.cc.lib --no-out-link 2>/dev/null)/lib"
(cd "$re_tools/retoc" && LD_LIBRARY_PATH="$libstdcxx" ./retoc to-zen --version UE5_7 "$work/legacy" \
    "$here/paks/SGProbeEffect_P.utoc")
