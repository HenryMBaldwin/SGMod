#!/usr/bin/env bash
# Generates the game's LuaLS types through SGTypes and copies them into types/game.
set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
steam_game="$HOME/.steam/steam/steamapps/common/Serpent's Gaze"
game="${SG_GAME_DIR:-$steam_game}"
runner_args=()

while [[ $# -gt 0 ]]; do
    case "$1" in
        --game)
            [[ $# -ge 2 ]] || { echo "error: --game needs a directory" >&2; exit 2; }
            game="$2"
            shift
            ;;
        *) runner_args+=("$1") ;;
    esac
    shift
done

win64="$game/NinjaGarden/Binaries/Win64"
[[ -d "$win64" ]] || win64="$game"
results="$(mktemp -d "${TMPDIR:-/tmp}/sgmod-types.XXXXXX")"
trap 'rm -rf "$results"' EXIT

"$repo/tools/run_unattended.sh" --game "$game" --out "$results" "${runner_args[@]}" SGTypes
[[ -f "$results/complete" ]] || exit 0

game_types="$win64/ue4ss/Mods/shared/types"
[[ -d "$game_types" ]] || { echo "error: UE4SS did not write $game_types" >&2; exit 1; }
rm -rf "$repo/types/game"
mkdir -p "$repo/types/game"
cp -a "$game_types/." "$repo/types/game/"
echo "copied $(find "$repo/types/game" -name '*.lua' | wc -l) type files to types/game"
