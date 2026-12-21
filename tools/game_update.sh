#!/usr/bin/env bash
# Captures game data through SGGameUpdate, then regenerates the checked-in data.
set -euo pipefail

usage() {
    cat <<'EOF2'
Usage: tools/game_update.sh [--game DIR] [--timeout SECONDS] [--no-launch]

Runs SGGameUpdate through tools/run_unattended.sh, then regenerates paths,
deity data, LuaLS item aliases, and types/game from its capture, then runs
SGCheckRegistration with SGCheckRegistrationItem to check item registration. --no-launch prepares
and restores the update mod without launching Steam.

Environment: as for tools/run_unattended.sh.
EOF2
}

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
steam_game="$HOME/.steam/steam/steamapps/common/Serpent's Gaze"
game="${SG_GAME_DIR:-$steam_game}"
runner_args=()
launch=1

while [[ $# -gt 0 ]]; do
    case "$1" in
        --game)
            [[ $# -ge 2 ]] || { echo "error: --game needs a directory" >&2; exit 2; }
            game="$2"
            shift
            ;;
        --timeout)
            [[ $# -ge 2 ]] || { echo "error: --timeout needs seconds" >&2; exit 2; }
            runner_args+=(--timeout "$2")
            shift
            ;;
        --no-launch)
            launch=0
            runner_args+=(--no-launch)
            ;;
        -h | --help)
            usage
            exit 0
            ;;
        *)
            echo "error: unknown option: $1" >&2
            usage >&2
            exit 2
            ;;
    esac
    shift
done

win64="$game/NinjaGarden/Binaries/Win64"
[[ -d "$win64" ]] || win64="$game"
ue4ss="$win64/ue4ss"
destination="$repo/gamedata/capture"
results="$(mktemp -d "${TMPDIR:-/tmp}/sgmod-game-update.XXXXXX")"
trap 'rm -rf "$results"' EXIT

"$repo/tools/run_unattended.sh" --game "$game" --out "$results" "${runner_args[@]}" SGGameUpdate
[[ $launch -eq 1 ]] || exit 0

for file in item_catalog.tsv available_blessings.tsv player_bones.tsv weapon_stances.tsv report.lua; do
    [[ -f "$results/$file" ]] || { echo "error: capture did not write $file" >&2; exit 1; }
done
mkdir -p "$destination"
cp "$results/item_catalog.tsv" "$results/available_blessings.tsv" "$results/player_bones.tsv" \
    "$results/weapon_stances.tsv" "$results/report.lua" \
    "$destination/"

dump="$ue4ss/UE4SS_ObjectDump.txt"
[[ -f "$dump" ]] || { echo "error: UE4SS did not write $dump" >&2; exit 1; }
SG_GAME_DIR="$(cd "$win64/../../.." && pwd)"
export SG_GAME_DIR
python3 "$repo/tools/gen_paths.py" --dump "$dump"
python3 "$repo/tools/gen_deities.py"
python3 "$repo/tools/gen_bones.py"
python3 "$repo/tools/gen_blueprint_standins.py" --dump "$dump"
python3 "$repo/tools/gen_attributes.py"
python3 "$repo/tools/gen_types.py" --catalog "$destination/item_catalog.tsv"

game_types="$ue4ss/Mods/shared/types"
if [[ -d "$game_types" ]]; then
    rm -rf "$repo/types/game"
    mkdir -p "$repo/types/game"
    cp -a "$game_types/." "$repo/types/game/"
    echo "copied UE4SS game types to types/game"
fi

echo "capture report: $destination/report.lua"
git -C "$repo" diff --stat -- gamedata shared/sgmod/game/generated

registration=0
"$repo/tools/run_unattended.sh" --game "$game" --restore-saves --with SGCheckRegistrationItem SGCheckRegistration || registration=1

if grep -q 'fixture_status = "fail"' "$destination/report.lua"; then
    echo "error: fixture checks failed; see $destination/report.lua" >&2
    exit 1
fi
if [[ $registration -ne 0 ]]; then
    echo "error: the item registration check failed; see the SGCheckRegistration results above" >&2
    exit 1
fi
