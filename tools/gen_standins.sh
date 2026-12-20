#!/usr/bin/env bash
# Dumps the game's C++ headers through SGProbeHeaders and rebuilds the ModKit's stand-ins from them.
set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
steam_game="$HOME/.steam/steam/steamapps/common/Serpent's Gaze"
game="${SG_GAME_DIR:-$steam_game}"
engine="${UE_ROOT:-$HOME/UnrealEngine-5.8.1}"
runner_args=()

while [[ $# -gt 0 ]]; do
    case "$1" in
        --game)
            [[ $# -ge 2 ]] || { echo "error: --game needs a directory" >&2; exit 2; }
            game="$2"
            shift
            ;;
        --engine)
            [[ $# -ge 2 ]] || { echo "error: --engine needs a directory" >&2; exit 2; }
            engine="$2"
            shift
            ;;
        *) runner_args+=("$1") ;;
    esac
    shift
done

win64="$game/NinjaGarden/Binaries/Win64"
[[ -d "$win64" ]] || win64="$game"
[[ -d "$engine/Engine" ]] || { echo "error: no Unreal Engine at $engine; pass --engine or set UE_ROOT" >&2; exit 2; }
work="$(mktemp -d "${TMPDIR:-/tmp}/sgmod-standins.XXXXXX")"
trap 'rm -rf "$work"' EXIT

dump="$win64/ue4ss/UHTHeaderDump"
rm -rf "$dump"
"$repo/tools/run_unattended.sh" --game "$game" --out "$work/results" "${runner_args[@]}" SGProbeHeaders
[[ -d "$dump" ]] || { echo "error: UE4SS did not write $dump" >&2; exit 1; }
mv "$dump" "$work/dump"

build="$(sed -n 's/.*game_build = "\([^"]*\)".*/\1/p' "$repo/compat/manifest.lua")"
python3 "$repo/tools/gen_standins.py" --dump "$work/dump" --engine "$engine" --build "$build" --work "$work/build"
