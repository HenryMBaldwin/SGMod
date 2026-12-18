#!/usr/bin/env bash
# Captures game data through SGGameUpdate, then regenerates the checked-in data.
set -euo pipefail

usage() {
    cat <<'EOF'
Usage: tools/game_update.sh [--game DIR] [--timeout SECONDS] [--no-launch] [--mod NAME]

Installs SGGameUpdate, launches Serpent's Gaze through Steam, waits for its
capture marker, then regenerates paths, deity data, and LuaLS item aliases. The
update mod runs in isolation; the previous mods.txt and any existing update mod
are restored when this command exits. --no-launch verifies that installation and
restoration path without launching Steam. --mod runs another unattended mod
from mods/ the same way and copies its capture folder to the scratch path it
prints, without regenerating anything.

Environment:
  SG_GAME_DIR       Game folder, used when --game is omitted.
  SG_STEAM_BIN      Steam executable (default: steam).
  SG_STEAM_APP_ID   Steam application id (default: 3069050).
EOF
}

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
steam_game="$HOME/.steam/steam/steamapps/common/Serpent's Gaze"
game="${SG_GAME_DIR:-$steam_game}"
timeout_seconds=180
launch=1
mod_name=SGGameUpdate

while [[ $# -gt 0 ]]; do
    case "$1" in
        --game)
            [[ $# -ge 2 ]] || { echo "error: --game needs a directory" >&2; exit 2; }
            game="$2"
            shift
            ;;
        --timeout)
            [[ $# -ge 2 ]] || { echo "error: --timeout needs seconds" >&2; exit 2; }
            timeout_seconds="$2"
            shift
            ;;
        --no-launch) launch=0 ;;
        --mod)
            [[ $# -ge 2 && "$2" =~ ^[A-Za-z0-9_-]+$ ]] || { echo "error: --mod needs a mod folder name" >&2; exit 2; }
            mod_name="$2"
            shift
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

[[ "$timeout_seconds" =~ ^[1-9][0-9]*$ ]] || { echo "error: timeout must be a positive integer" >&2; exit 2; }

win64="$game/NinjaGarden/Binaries/Win64"
[[ -d "$win64" ]] || win64="$game"
ue4ss="$win64/ue4ss"
exe="$win64/NinjaGarden-Win64-Shipping.exe"
mods_directory="$ue4ss/Mods"
mods_txt="$mods_directory/mods.txt"
update_mod="$mods_directory/$mod_name"
capture="$update_mod/capture"
steam_bin="${SG_STEAM_BIN:-steam}"
app_id="${SG_STEAM_APP_ID:-3069050}"

[[ -f "$exe" ]] || { echo "error: game not found at $game" >&2; exit 1; }
[[ "$app_id" =~ ^[0-9]+$ ]] || { echo "error: SG_STEAM_APP_ID must be numeric" >&2; exit 2; }
[[ -f "$mods_txt" ]] || { echo "error: UE4SS mods.txt not found at $mods_txt" >&2; exit 1; }

if [[ $launch -eq 1 ]] && pgrep -f '[N]injaGarden-Win64-Shipping\.exe' >/dev/null; then
    echo "error: Serpent's Gaze is already running; close it before game-update" >&2
    exit 1
fi

saves="$game/../../compatdata/$app_id/pfx/drive_c/users/steamuser/AppData/Local/SerpentsGaze/Saved/SaveGames"
save_backup=""
if [[ $launch -eq 1 && -d "$saves" ]]; then
    save_backup="${XDG_STATE_HOME:-$HOME/.local/state}/sgmod/save-backups/$(date +%Y%m%d-%H%M%S)"
    mkdir -p "$save_backup"
    cp -a "$saves/." "$save_backup/"
    echo "backed up saves to $save_backup"
fi

snapshot="$(mktemp -d "$ue4ss/.sgmod-game-update.XXXXXX")"
had_update_mod=0
if [[ -e "$update_mod" ]]; then
    had_update_mod=1
    cp -a "$update_mod" "$snapshot/$mod_name"
fi
cp -a "$mods_txt" "$snapshot/mods.txt"

restore() {
    local restored_mods="$mods_txt.sgmod-restore"
    sed -E "s/^([[:space:]]*$mod_name[[:space:]]*:[[:space:]]*)1([[:space:]]*)\$/\\10\\2/" "$snapshot/mods.txt" >"$restored_mods"
    mv "$restored_mods" "$mods_txt"
    rm -rf "$update_mod"
    if [[ $had_update_mod -eq 1 ]]; then
        mv "$snapshot/$mod_name" "$update_mod"
    fi
    rm -rf "$snapshot"
}
trap restore EXIT

"$repo/tools/install.sh" --game "$game" "$mod_name"
awk -v mod_name="$mod_name" '
    $0 ~ "^[[:space:]]*" mod_name "[[:space:]]*:" {
        sub(/:[[:space:]]*[01][[:space:]]*$/, ": 1")
        print
        next
    }
    /^[[:space:]]*[^;[:space:]][^:]*[[:space:]]*:[[:space:]]*[01][[:space:]]*$/ {
        sub(/[01][[:space:]]*$/, "0")
    }
    { print }
' "$mods_txt" >"$mods_txt.sgmod-update"
mv "$mods_txt.sgmod-update" "$mods_txt"
mkdir -p "$capture"
rm -f "$capture/started" "$capture/complete" "$capture/report.lua" "$capture/item_catalog.tsv" "$capture/available_blessings.tsv"

if [[ $launch -eq 0 ]]; then
    echo "prepared capture: $capture"
    exit 0
fi

echo "launching Steam app $app_id"
"$steam_bin" -applaunch "$app_id"

deadline=$((SECONDS + timeout_seconds))
while [[ ! -f "$capture/complete" && $SECONDS -lt $deadline ]]; do
    sleep 1
done

if [[ ! -f "$capture/complete" ]]; then
    echo "error: $mod_name did not finish within ${timeout_seconds}s" >&2
    pids="$(pgrep -f '[N]injaGarden-Win64-Shipping\.exe' || true)"
    if [[ -n "$pids" ]]; then
        echo "terminating timed-out game process(es): $pids" >&2
        kill $pids || true
    fi
    exit 1
fi

status="$(tr -d '\r\n' <"$capture/complete")"
if [[ "$mod_name" != SGGameUpdate ]]; then
    results="${TMPDIR:-/tmp}/sgmod-$mod_name-$(date +%Y%m%d-%H%M%S)"
    cp -a "$capture" "$results"
    echo "$mod_name finished: $status; results in $results"
    if [[ -n "$save_backup" ]] && ! diff -rq "$save_backup" "$saves" >/dev/null; then
        echo "warning: the game changed its saves during the run; the previous saves are in $save_backup" >&2
    fi
    exit 0
fi
if [[ "$status" != "complete" ]]; then
    echo "error: $mod_name reported $status; see $capture/report.lua" >&2
    exit 1
fi

[[ -f "$capture/item_catalog.tsv" ]] || { echo "error: capture did not write item_catalog.tsv" >&2; exit 1; }
[[ -f "$capture/available_blessings.tsv" ]] || { echo "error: capture did not write available_blessings.tsv" >&2; exit 1; }

destination="$repo/gamedata/capture"
mkdir -p "$destination"
cp "$capture/item_catalog.tsv" "$destination/item_catalog.tsv"
cp "$capture/available_blessings.tsv" "$destination/available_blessings.tsv"
cp "$capture/report.lua" "$destination/report.lua"

dump="$ue4ss/UE4SS_ObjectDump.txt"
[[ -f "$dump" ]] || { echo "error: UE4SS did not write $dump" >&2; exit 1; }
SG_GAME_DIR="$(cd "$win64/../../.." && pwd)"
export SG_GAME_DIR
python3 "$repo/tools/gen_paths.py" --dump "$dump"
python3 "$repo/tools/gen_deities.py"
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

if [[ -n "$save_backup" ]]; then
    if diff -rq "$save_backup" "$saves" >/dev/null; then
        echo "saves unchanged"
    else
        echo "warning: the game changed its saves during the run; the previous saves are in $save_backup" >&2
    fi
fi

if grep -q 'fixture_status = "fail"' "$destination/report.lua"; then
    echo "error: fixture checks failed; see $destination/report.lua" >&2
    exit 1
fi
