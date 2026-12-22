#!/usr/bin/env bash
# Runs one mod, alone or with the mods it checks, until it writes capture/complete, then restores the mod setup.
set -euo pipefail

usage() {
    cat <<'EOF2'
Usage: tools/run_unattended.sh [--game DIR] [--timeout SECONDS] [--no-launch] [--out DIR] [--restore-saves] [--with MOD]... [--keep MOD]... MOD

Installs MOD from mods/, enables it alone (in mods.txt, and by setting aside
other mods' enabled.txt), backs up saves, launches Serpent's Gaze through Steam,
and waits for MOD to write capture/complete. The capture folder and the mod's
log are copied to --out (default: a new folder under $TMPDIR), also when MOD
times out. The previous mods.txt (with MOD disabled), enabled.txt files and any
installed copy of MOD are restored on exit. Exits 1 if MOD times out or reports
a status other than "complete". --no-launch prepares and restores without
launching Steam. --restore-saves waits for the game to exit and puts the
backed-up saves back. The game renders off-screen with no window
(SG_LAUNCH_ARGS), and its GameUserSettings.ini is restored afterwards.
--with MOD installs and enables another mod for the run; repeatable. Each run
mod's folder and gameplay tag file are restored afterwards.
--keep MOD leaves an installed mod (such as one from sgmod dev) enabled for the
run; repeatable.

Environment:
  SG_GAME_DIR       Game folder, used when --game is omitted.
  SG_STEAM_BIN      Steam executable (default: steam).
  SG_STEAM_APP_ID   Steam application id (default: 3069050).
  SG_LAUNCH_ARGS    Arguments passed to the game (default: -RenderOffScreen).
EOF2
}

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
steam_game="$HOME/.steam/steam/steamapps/common/Serpent's Gaze"
game="${SG_GAME_DIR:-$steam_game}"
timeout_seconds=180
launch=1
out=""
mod_name=""
restore_saves=0
with_mods=()
keep_mods=()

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
        --out)
            [[ $# -ge 2 ]] || { echo "error: --out needs a directory" >&2; exit 2; }
            out="$2"
            shift
            ;;
        --with)
            [[ $# -ge 2 ]] || { echo "error: --with needs a mod" >&2; exit 2; }
            with_mods+=("$2")
            shift
            ;;
        --keep)
            [[ $# -ge 2 ]] || { echo "error: --keep needs a mod" >&2; exit 2; }
            keep_mods+=("$2")
            shift
            ;;
        --no-launch) launch=0 ;;
        --restore-saves) restore_saves=1 ;;
        -h | --help)
            usage
            exit 0
            ;;
        -*)
            echo "error: unknown option: $1" >&2
            usage >&2
            exit 2
            ;;
        *)
            [[ -z "$mod_name" ]] || { echo "error: only one mod can run at a time" >&2; exit 2; }
            mod_name="$1"
            ;;
    esac
    shift
done

[[ -n "$mod_name" ]] || { usage >&2; exit 2; }
run_mods=("$mod_name" "${with_mods[@]}")
for run_mod in "${run_mods[@]}"; do
    [[ "$run_mod" =~ ^[A-Za-z0-9_-]+$ ]] || { echo "error: invalid mod name: $run_mod" >&2; exit 2; }
    [[ -d "$repo/mods/$run_mod" ]] || { echo "error: no mod named $run_mod in mods/" >&2; exit 2; }
done
[[ "$timeout_seconds" =~ ^[1-9][0-9]*$ ]] || { echo "error: timeout must be a positive integer" >&2; exit 2; }

win64="$game/NinjaGarden/Binaries/Win64"
[[ -d "$win64" ]] || win64="$game"
ue4ss="$win64/ue4ss"
exe="$win64/NinjaGarden-Win64-Shipping.exe"
mods_directory="$ue4ss/Mods"
mods_txt="$mods_directory/mods.txt"
tags_directory="$win64/../../Config/Tags"
paks_directory="$win64/../../Content/Paks/~mods"
capture="$mods_directory/$mod_name/capture"
steam_bin="${SG_STEAM_BIN:-steam}"
app_id="${SG_STEAM_APP_ID:-3069050}"
read -r -a launch_args <<<"${SG_LAUNCH_ARGS:--RenderOffScreen}"

[[ -f "$exe" ]] || { echo "error: game not found at $game" >&2; exit 1; }
[[ "$app_id" =~ ^[0-9]+$ ]] || { echo "error: SG_STEAM_APP_ID must be numeric" >&2; exit 2; }
[[ -f "$mods_txt" ]] || { echo "error: UE4SS mods.txt not found at $mods_txt" >&2; exit 1; }

if [[ $launch -eq 1 ]] && pgrep -f '[N]injaGarden-Win64-Shipping\.exe' >/dev/null; then
    echo "error: Serpent's Gaze is already running; close it first" >&2
    exit 1
fi

saves="$game/../../compatdata/$app_id/pfx/drive_c/users/steamuser/AppData/Local/SerpentsGaze/Saved/SaveGames"
save_backup=""
user_settings="$saves/../Config/Windows/GameUserSettings.ini"
settings_backup=""
if [[ $launch -eq 1 && -d "$saves" ]]; then
    save_backup="${XDG_STATE_HOME:-$HOME/.local/state}/sgmod/save-backups/$(date +%Y%m%d-%H%M%S)"
    mkdir -p "$save_backup"
    cp -a "$saves/." "$save_backup/"
    echo "backed up saves to $save_backup"
fi
if [[ $launch -eq 1 && -f "$user_settings" ]]; then
    settings_backup="$(mktemp "${TMPDIR:-/tmp}/sgmod-settings.XXXXXX")"
    cp -a "$user_settings" "$settings_backup"
fi

snapshot="$(mktemp -d "$ue4ss/.sgmod-unattended.XXXXXX")"
mkdir -p "$snapshot/mods" "$snapshot/tags" "$snapshot/paks"
for run_mod in "${run_mods[@]}"; do
    [[ -e "$mods_directory/$run_mod" ]] && cp -a "$mods_directory/$run_mod" "$snapshot/mods/$run_mod"
    [[ -e "$paks_directory/$run_mod" ]] && cp -a "$paks_directory/$run_mod" "$snapshot/paks/$run_mod"
    [[ -e "$tags_directory/SGMod_$run_mod.ini" ]] && cp -a "$tags_directory/SGMod_$run_mod.ini" "$snapshot/tags/"
done
cp -a "$mods_txt" "$snapshot/mods.txt"

# UE4SS also loads any mod whose folder holds enabled.txt; set those aside during the run, except SGMod's loader.
set_aside_suffix=".sgmod-unattended"
set_aside_enabled() {
    local enabled_file folder
    for enabled_file in "$mods_directory"/*/enabled.txt; do
        [[ -f "$enabled_file" ]] || continue
        folder="$(basename "$(dirname "$enabled_file")")"
        [[ " ${run_mods[*]} ${keep_mods[*]} SGModLoader " == *" $folder "* ]] && continue
        mv "$enabled_file" "$enabled_file$set_aside_suffix"
    done
}
restore_enabled() {
    local set_aside
    for set_aside in "$mods_directory"/*/enabled.txt"$set_aside_suffix"; do
        if [[ -f "$set_aside" ]]; then
            mv "$set_aside" "${set_aside%"$set_aside_suffix"}"
        fi
    done
}

restore() {
    local restored_mods="$mods_txt.sgmod-restore" run_mod
    restore_enabled
    sed -E "s/^([[:space:]]*$mod_name[[:space:]]*:[[:space:]]*)1([[:space:]]*)\$/\\10\\2/" "$snapshot/mods.txt" >"$restored_mods"
    mv "$restored_mods" "$mods_txt"
    for run_mod in "${run_mods[@]}"; do
        rm -rf "$mods_directory/$run_mod"
        [[ -e "$snapshot/mods/$run_mod" ]] && mv "$snapshot/mods/$run_mod" "$mods_directory/$run_mod"
        rm -f "$tags_directory/SGMod_$run_mod.ini"
        [[ -d "$repo/mods/$run_mod/paks" ]] && rm -rf "${paks_directory:?}/$run_mod"
        if [[ -e "$snapshot/paks/$run_mod" ]]; then
            rm -rf "${paks_directory:?}/$run_mod"
            mv "$snapshot/paks/$run_mod" "$paks_directory/$run_mod"
        fi
        [[ -e "$snapshot/tags/SGMod_$run_mod.ini" ]] && mv "$snapshot/tags/SGMod_$run_mod.ini" "$tags_directory/"
    done
    rm -rf "$snapshot"
    [[ $launch -eq 1 ]] || return 0
    local exit_deadline=$((SECONDS + 60))
    while pgrep -f '[N]injaGarden-Win64-Shipping\.exe' >/dev/null && [[ $SECONDS -lt $exit_deadline ]]; do
        sleep 1
    done
    if [[ -n "$settings_backup" ]]; then
        if pgrep -f '[N]injaGarden-Win64-Shipping\.exe' >/dev/null; then
            echo "warning: the game is still running; GameUserSettings.ini not restored; the previous copy is $settings_backup" >&2
        else
            cp -a "$settings_backup" "$user_settings"
            rm -f "$settings_backup"
        fi
    fi
    [[ -n "$save_backup" ]] || return 0
    if diff -rq "$save_backup" "$saves" >/dev/null; then
        echo "saves unchanged"
    elif [[ $restore_saves -eq 1 ]]; then
        if pgrep -f '[N]injaGarden-Win64-Shipping\.exe' >/dev/null; then
            echo "warning: the game is still running; saves not restored; the previous saves are in $save_backup" >&2
        else
            local ledger="Steam/sgmod_unlocks.sav" had_ledger=0
            [[ -e "$saves/$ledger" ]] && had_ledger=1
            local defaults="Steam/sgmod_defaults.sav" had_defaults=0
            [[ -e "$saves/$defaults" ]] && had_defaults=1
            rm -rf "$saves"
            mkdir -p "$saves"
            cp -a "$save_backup/." "$saves/"
            # Steam Cloud keeps whichever copy is newer, so the restored saves get the current time.
            find "$saves" -type f -exec touch {} +
            # Steam Cloud downloads a deleted file again, so a file of SGMod's the run created is emptied instead.
            if [[ $had_ledger -eq 1 && ! -e "$saves/$ledger" && -d "$saves/Steam" ]]; then
                printf 'return {\n    unlocks = {},\n}\n' >"$saves/$ledger"
            fi
            if [[ $had_defaults -eq 1 && ! -e "$saves/$defaults" && -d "$saves/Steam" ]]; then
                printf 'return {\n    defaults = {},\n}\n' >"$saves/$defaults"
            fi
            echo "the game changed its saves; restored them from $save_backup"
        fi
    else
        echo "warning: the game changed its saves during the run; the previous saves are in $save_backup" >&2
    fi
}
trap restore EXIT

"$repo/tools/install.sh" --game "$game" "${run_mods[@]}"
for run_mod in "${run_mods[@]}"; do
    if [[ -d "$repo/mods/$run_mod/paks" ]]; then
        mkdir -p "$paks_directory/$run_mod"
        cp -a "$repo/mods/$run_mod/paks/." "$paks_directory/$run_mod/"
    fi
done
set_aside_enabled
awk -v run_mods="${run_mods[*]}" '
    BEGIN { split(run_mods, names, " "); for (i in names) enabled[names[i]] = 1 }
    {
        name = $0
        sub(/^[[:space:]]*/, "", name)
        sub(/[[:space:]]*:.*$/, "", name)
    }
    (name in enabled) && /:[[:space:]]*[01][[:space:]]*$/ {
        sub(/:[[:space:]]*[01][[:space:]]*$/, ": 1")
        print
        next
    }
    /^[[:space:]]*[^;[:space:]][^:]*[[:space:]]*:[[:space:]]*[01][[:space:]]*$/ {
        sub(/[01][[:space:]]*$/, "0")
    }
    { print }
' "$mods_txt" >"$mods_txt.sgmod-unattended"
mv "$mods_txt.sgmod-unattended" "$mods_txt"
mkdir -p "$capture"
find "$capture" -mindepth 1 ! -name .keep -delete

if [[ $launch -eq 0 ]]; then
    echo "prepared capture: $capture"
    exit 0
fi

echo "launching Steam app $app_id"
"$steam_bin" -applaunch "$app_id" "${launch_args[@]}"

deadline=$((SECONDS + timeout_seconds))
while [[ ! -f "$capture/complete" && $SECONDS -lt $deadline ]]; do
    sleep 1
done

[[ -n "$out" ]] || out="${TMPDIR:-/tmp}/sgmod-$mod_name-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$out"
cp -a "$capture/." "$out/"
cp -a "$mods_directory/$mod_name/$mod_name.log" "$out/" 2>/dev/null || true

if [[ ! -f "$capture/complete" ]]; then
    echo "error: $mod_name did not finish within ${timeout_seconds}s; partial results in $out" >&2
    pids="$(pgrep -f '[N]injaGarden-Win64-Shipping\.exe' || true)"
    if [[ -n "$pids" ]]; then
        echo "terminating timed-out game process(es): $pids" >&2
        kill $pids || true
    fi
    exit 1
fi

status="$(tr -d '\r\n' <"$capture/complete")"
echo "$mod_name finished: $status; results in $out"
[[ "$status" == complete ]]
