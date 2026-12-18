#!/usr/bin/env bash
# Installs SGMod and the chosen mods into a Serpent's Gaze install that already has UE4SS.
set -euo pipefail

usage() {
    cat <<'EOF'
Usage: tools/install.sh [--dry-run] [--game DIR] [MOD...]

Installs the SGMod library to ue4ss/Mods/shared/sgmod and each named mod from
mods/ to ue4ss/Mods/<MOD>, adding it to mods.txt. On a supported game build it
also installs the Blueprint-hook signature and enables
HookProcessLocalScriptFunction.

  --dry-run   Show every change without making it.
  --game DIR  The game folder (default: $SG_GAME_DIR, then the Steam default).
EOF
}

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
steam_game="$HOME/.steam/steam/steamapps/common/Serpent's Gaze"
game="${SG_GAME_DIR:-$steam_game}"
dry_run=0
mods=()

while [[ $# -gt 0 ]]; do
    case "$1" in
        --dry-run) dry_run=1 ;;
        --game)
            game="$2"
            shift
            ;;
        -h | --help)
            usage
            exit 0
            ;;
        -*)
            echo "unknown option: $1" >&2
            usage >&2
            exit 2
            ;;
        *) mods+=("$1") ;;
    esac
    shift
done

say() { echo "$@"; }
change() {
    if [[ $dry_run -eq 1 ]]; then
        echo "would: $*"
    else
        echo "$*"
    fi
}
fail() {
    echo "error: $*" >&2
    exit 1
}

win64="$game/NinjaGarden/Binaries/Win64"
[[ -d "$win64" ]] || win64="$game"
ue4ss="$win64/ue4ss"
exe="$win64/NinjaGarden-Win64-Shipping.exe"
settings="$ue4ss/UE4SS-settings.ini"
mods_txt="$ue4ss/Mods/mods.txt"
manifest="$repo/compat/manifest.lua"

[[ -f "$exe" ]] || fail "game not found at $game (pass --game DIR or set SG_GAME_DIR)"
[[ -f "$ue4ss/UE4SS.dll" && -f "$settings" && -f "$mods_txt" ]] || fail "UE4SS is not installed in $win64"

for mod in "${mods[@]}"; do
    [[ -f "$repo/mods/$mod/scripts/main.lua" ]] || fail "no mod named $mod in $repo/mods"
done

manifest_value() {
    sed -nE "s/^[[:space:]]*$1[[:space:]]*=[[:space:]]*\"([^\"]*)\".*/\1/p" "$manifest"
}

setting_value() {
    sed -nE "s/^[[:space:]]*$1[[:space:]]*=[[:space:]]*([0-9]+).*/\1/p" "$settings" | head -n1
}

# Copies a folder, removing files the source no longer has while keeping the player's config, state and logs.
sync_folder() {
    local source="$1" target="$2"
    local itemized
    itemized="$(rsync -a --delete --itemize-changes --dry-run \
        --exclude config.lua --exclude state.lua --exclude '*.log' --exclude .keep \
        "$source/" "$target/")"
    if [[ -z "$itemized" ]]; then
        say "up to date: $target"
        return
    fi
    change "sync $source -> $target ($(wc -l <<<"$itemized") changes)"
    if [[ $dry_run -eq 0 ]]; then
        mkdir -p "$target"
        rsync -a --delete \
            --exclude config.lua --exclude state.lua --exclude '*.log' --exclude .keep \
            "$source/" "$target/"
    fi
}

set_setting() {
    local name="$1" value="$2"
    local current
    current="$(setting_value "$name")"
    if [[ "$current" == "$value" ]]; then
        say "already set: $name = $value"
        return
    fi
    change "set $name = $value in UE4SS-settings.ini (was ${current:-unset})"
    [[ $dry_run -eq 1 ]] && return
    if [[ -n "$current" ]]; then
        sed -i -E "s/^([[:space:]]*$name[[:space:]]*=[[:space:]]*)[0-9]+/\1$value/" "$settings"
    else
        sed -i -E "s/^\[Hooks\][[:space:]]*$/[Hooks]\n$name = $value/" "$settings"
    fi
}

# Adds "Name : 1" above the built-in Keybinds entry, which must stay last. Existing entries are left alone.
add_to_mods_txt() {
    local mod="$1"
    if grep -qE "^[[:space:]]*$mod[[:space:]]*:" "$mods_txt"; then
        say "already in mods.txt: $(grep -E "^[[:space:]]*$mod[[:space:]]*:" "$mods_txt" | head -n1)"
        return
    fi
    change "add '$mod : 1' to mods.txt"
    [[ $dry_run -eq 1 ]] && return
    if grep -qE "^; Built-in keybinds" "$mods_txt"; then
        sed -i -E "0,/^; Built-in keybinds/s//$mod : 1\n\n&/" "$mods_txt"
    else
        printf '%s : 1\n' "$mod" >>"$mods_txt"
    fi
}

[[ $dry_run -eq 1 ]] && say "dry run: nothing will be changed"
say "game: $win64"

exe_hash="$(sha256sum "$exe" | cut -d' ' -f1)"
dll_hash="$(sha256sum "$ue4ss/UE4SS.dll" | cut -d' ' -f1)"
supported_exe="$(manifest_value exe_sha256)"
supported_dll="$(manifest_value ue4ss_dll_sha256)"

if [[ "$dll_hash" != "$supported_dll" ]]; then
    say "warning: UE4SS.dll differs from the tested revision $(manifest_value ue4ss_revision)"
fi

if [[ "$exe_hash" == "$supported_exe" ]]; then
    say "game build $(manifest_value game_build): supported"
    signature_target="$ue4ss/UE4SS_Signatures/ProcessLocalScriptFunction.lua"
    signature_source="$repo/compat/UE4SS_Signatures/ProcessLocalScriptFunction.lua"
    if cmp -s "$signature_source" "$signature_target"; then
        say "up to date: $signature_target"
    else
        change "install Blueprint-hook signature to $signature_target"
        if [[ $dry_run -eq 0 ]]; then
            mkdir -p "$(dirname "$signature_target")"
            cp "$signature_source" "$signature_target"
        fi
    fi
    set_setting HookProcessLocalScriptFunction 1
else
    say "warning: unknown game build (exe sha256 $exe_hash)"
    say "         the Blueprint-hook signature is not installed; Blueprint hooks stay unavailable"
    if [[ "$(setting_value HookProcessLocalScriptFunction)" == "1" &&
        ! -f "$ue4ss/UE4SS_Signatures/ProcessLocalScriptFunction.lua" ]]; then
        say "warning: HookProcessLocalScriptFunction = 1 without a signature uses UE4SS's generic resolver,"
        say "         which crashes this game; set it to 0 in $settings"
    fi
fi

if [[ "$(setting_value HookEngineTick)" != "1" ]]; then
    say "note: HookEngineTick is off; frame timers (sg.timer.*_frames) will not run"
fi

sync_folder "$repo/shared/sgmod" "$ue4ss/Mods/shared/sgmod"

for mod in "${mods[@]}"; do
    sync_folder "$repo/mods/$mod" "$ue4ss/Mods/$mod"
    add_to_mods_txt "$mod"
done

say "done"
